class Event < ActiveRecord::Base
  
  
  belongs_to :user
  belongs_to :partner, class_name: 'User', foreign_key: 'partner_id'

  belongs_to :resource
  
  validates :resource_id, presence: {message: "Укажите корт"}
  
  before_create :before_save
  before_update :before_save #, if: :start_changed_or_end_changed?
  
  before_destroy :check_delete
  
  after_update :send_invitation
  after_create :send_invitation
  
  
  def start_changed_or_end_changed?
     start_changed? || end_changed?
  end
    
  def quantity=(value)
    @quantity = value
  end

  def quantity
    
    if !self.start or !self.end
      @quantity
    else
      ((self.end - self.start)/60).to_i
    end
    
  end

  def day=(value)
    @day = value
  end

  def day
    
    if !self.start
      @day
    else
      self.start.day
    end
    
  end

  def month=(value)
    @month = value
  end

  def month
    
    if !self.start
      @month
    else
      self.start.month
    end
    
  end

  def year=(value)
    @year = value
  end

  def year
    
    if !self.start
      @year
    else
      self.start.year
    end
    
  end

  def hour=(value)
    @hour = value
  end

  def hour
    
    if !self.start
      @hour
    else
      self.start.hour
    end
    
  end

  def minutes=(value)
    @minutes = value
  end

  def minutes
    
    if !self.start
      @minutes
    else
      self.start.min
    end
    
  end

  def check_intersection
    
    myId = self.id
    
    if !myId
      myId = 0;
    end
    
    event = Event
    .where("events.resource_id = ? and events.id <> ? and events.start < ? and events.end > ?",
    self.resource_id,myId, self.end,self.start).take
  
    if event
      self.errors.add(:base,"Обнаружено пересечение c резервом #{event.user.full_name} c #{event.start.strftime('%H:%M')} по #{event.end.strftime('%H:%M')}")
      return false
    end
    
    return true
  end

  def check_rules
    
    if !self.partner_id_was and self.partner_id
      return true
    end
    
    if self.end < Time.zone.now
      if self.id
        self.errors.add(:base,"Невозможно изменить начавшийся резерв")
      else
        self.errors.add(:base,"Невозможно создать резерв задним числом")
      end
      return false
    end
    
    # Для администраторов и тренеоров нет ограничений
    if RequestStore.store[:isadmin] || RequestStore.store[:istrainer]
      return true
    end
    
    minutes_new = (self.end - self.start) / 1.minutes

    if self.end_was
      minutes_was = (self.end_was - self.start_was) / 1.minutes
    else
      minutes_was = 0
    end
    
    if minutes_new > 120
      self.errors.add(:base,"Длительность одного резерва не может быть больше двух часов")
      return false
    end
    
    # Посчитать кол-во резервов по текущему пользователю по текущему дню
    hours_used = Event.where('user_id = ? and start between ? and ?',self.user_id,self.start.beginning_of_day,self.start.end_of_day)
    .sum('TIME_TO_SEC(TIMEDIFF(end,start))/60')
    
    puts 'used ' + hours_used.to_s
    
    if (hours_used + minutes_new - minutes_was) > 120
      self.errors.add(:base,"Длительность резервов в течении дня не может быть больше двух часов")
      return false
    end
    
    # Посчитать кол-во резервов по текущему пользователю по неделе
    hours_used_in_week = Event.where('user_id = ? and start between ? and ?',self.user_id,self.start.beginning_of_day.beginning_of_week,self.start.end_of_week.end_of_day)
    .sum('TIME_TO_SEC(TIMEDIFF(end,start))/60')

    if (hours_used_in_week + minutes_new - minutes_was) > 240
      self.errors.add(:base,"Длительность резервов в течении недели не может быть больше четырех часов")
      return false
    end

    # Резервировать можно неделя в неделю
    
    # В Воскресенье можно резервировать на следующую неделю
    if Time.zone.now.sunday?
      if self.start >= Time.zone.now.beginning_of_week.beginning_of_day and self.start <= Time.zone.now.beginning_of_week.end_of_day + 14.days
      else
        self.errors.add(:base,"Разрешены резервы в пределах текущей недели")
        return false
      end  
    else
      if self.start >= Time.zone.now.beginning_of_week.beginning_of_day and self.start <= Time.zone.now.beginning_of_week.end_of_day + 7.days
      else
        self.errors.add(:base,"Разрешены резервы в пределах текущей недели")
        return false
      end  
    end

    return true
  end

  
  def before_save
    
    if !self.partner_id_was and self.partner_id
      return true
    end

    if @quantity.to_i < 0
      self.errors.add(:base,"Длительность не может быть отрицательной")
      return false
    end
    
    self.start = Time.zone.local(@year.to_i, @month.to_i, @day.to_i, @hour.to_i, @minutes.to_i, 0)
    self.end = self.start + @quantity.to_i.minutes

    return (check_intersection and check_rules)
  end

  def check_delete
    if self.end_was < Time.zone.now
      self.errors.add(:base,"Невозможно удалить завершенный резерв")
      return false
    end
    return true
  end
  
  def send_invitation
    
    # Рассылка уведомлений всем пользователям о приглашении на резерв
    if !self.need_partner_was and self.need_partner and !self.partner_id
      User.where('id <> ?',self.user_id).each{|user|
        NotificationMailer.event_invitation(self,user).deliver_later
      }
    end
    
    if !self.partner_id_was and self.partner_id
      NotificationMailer.invitation_confirmed(self).deliver_later
    end

  end
  
end
