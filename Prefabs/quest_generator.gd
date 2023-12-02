extends Node

@export var indicators: Indicators
@export var quests_categories: Array[Quests]

func init():
	print("Data loaded, now time to create quests...")
	var requests_dict = GlobalVariable.data_dict
	for request in requests_dict:
		var quest = Quest.new()
		quest.description = request.request
		
		for i in range(1, request.choices + 1):
			var choice = Choice.new()
			choice.description = request[str("label", i)]
			if i == 1:
				choice.type = Choice.CHOICE.YES
			elif i == 2:
				choice.type = Choice.CHOICE.NO
			else:
				choice.type = Choice.CHOICE.OTHER
			
			for outcome_name in request[str("positive", i)]:
				var consequence = Consequence.new()
				consequence.indicator = indicators.get_indicator(outcome_name)
				if consequence.indicator == null:
					print("Didn't find indicator for : ", outcome_name)
					continue
				consequence.amount = 10
				# consequence.function = ???  maybe add a handler with the yes/no complex request
				choice.consequences.append(consequence)
			
			for outcome_name in request[str("negative", i)]:
				var consequence = Consequence.new()
				consequence.indicator = indicators.get_indicator(outcome_name)
				if consequence.indicator == null:
					print("Didn't find indicator for : ", outcome_name)
					continue
				consequence.amount = -10
				# consequence.function = ???  maybe add a handler with the yes/no complex request
				choice.consequences.append(consequence)
			
			quest.choices.append(choice)
		
		for quests_category in quests_categories:
			if request.faction == quests_category.faction.name:
				quests_category.quests.append(quest)
				#print("Implemented quest from faction : ", request.faction)
	
	print("Creation finished.")	
