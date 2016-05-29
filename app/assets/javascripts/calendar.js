$(function() { // document ready

	$('#calendar').fullCalendar({
		schedulerLicenseKey: 'CC-Attribution-NonCommercial-NoDerivatives',
		defaultView: 'agendaDay',
		editable: false,
		selectable: true,
		eventLimit: true, // allow "more" link when too many events
		allDaySlot: false,
	    customButtons: {
	           newReserve: {
	               text: 'Создать резерв',
	               click: function() {
	                   window.location.href = '/events/new'
	               }
	           }
	    },
		   		
		header: {
			left: 'prev,next today,newReserve',
			center: 'title',
			right: 'agendaDay,agendaSevenDays,month'
		},
		views: {
			agendaSevenDays: {
				type: 'agenda',
				duration: { days: 7 },

				// views that are more than a day will NOT do this behavior by default
				// so, we need to explicitly enable it
				groupByResource: true

				//// uncomment this line to group by day FIRST with resources underneath
				//groupByDateAndResource: true
			}
		},

		//// uncomment this line to hide the all-day slot
		//allDaySlot: false,

		resources: '/resources_feed',
		events: '/events_feed',
		select: function(start, end, jsEvent, view, resource) {
			console.log(
				'select',
				start.format(),
				end.format(),
				resource ? resource.id : '(no resource)'
			);
		},
		dayClick: function(date, jsEvent, view, resource) {
			console.log(
				'dayClick',
				date.format(),
				resource ? resource.id : '(no resource)'
			);
		}
	});

});

