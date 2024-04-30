# Weather

## Student Information
Name: Patricia Lee

CSE netid: patlee08

email: patlee08@cs.washington.edu

## Resources Used
Cite anything (website or other resource) or anyone that assisted you in creating your solution to this assignment.

Remember to include all online resources (other than information learned in lecture or section and android documentation) such as Stack Overflow, other blogs, students in this class, or TAs and instructors who helped you during Office Hours. If you did not use any such resources, please state so explicitly.

Answer here: 
I learned some new stuff in this project and I didn't know how to implement them at first, so I used these links to see how others might have implemented it in a similar case. I also used some of these links to improve accessibility in the weather app.

- https://api.flutter.dev/flutter/painting/TextStyle-class.html
- https://webaim.org/resources/contrastchecker/
- https://dart.dev/language/branches
- https://api.flutter.dev/flutter/widgets/ClipOval-class.html
- https://suragch.medium.com/how-to-include-images-in-your-flutter-app-863889fc0b29
- https://www.youtube.com/watch?v=-1UtZKsanns
- https://docs.flutter.dev/cookbook/networking/fetch-data
- https://stackoverflow.com/questions/49952901/flutter-timer-issue-during-testing

## Reflection Prompts

### New Learnings
What new tools, techniques, or other skills did you learn while doing this assignment?

How do you think you might use what you learned in the future?

Answer here: 
I learned how to use a provider to simultaneously update the data on all the files. Since it "rebuilds" the program everytime it gets a new update, provider can be used for lots of things, especially for programs that deal with live tracking/live location. This will be used in the Seattle Food Guide app next week. I also learned how to use Timer, which allows me to refresh the data every minute. Again, pairing this with provider allows me to control how often the data should be updated. I also learned how to use ClipOval to make my desired image fit a circle frame.

## Challenges
What was hard about doing this assignment?
What did you learn from working through those challenges?
How could the assignment be improved for future years?

Answer here: 
Learning and using provider was new for me so it was a bit confusing on how to access its element, how to notify its consumers, etc. During my moment of confusion, I looked through the slides and codes that we went through during lecture. From there, I saw examples of provider that helped me to understand and make sense of the code I'm writing. So, I learnt to take time to reason through my code and use past lectures to refresh my memory of the topics we learnt in class since we are using the topics for the assignments. I think that this assignment is quite tame for the second coding assignment and I personally don't think that any improvements need to be made.

### Mistakes
What is one mistake that you made or misunderstanding that you had while you were completing this assignment?

What is something that you learned or will change in the future as a result of this mistake or misunderstanding?

Answer here: 
A misunderstanding that I had while completing this assignment was accessing a provider field. For the last part of the assignment, I needed to make a field in the provider to know whether or not the data has been updated. However, when I called "WeatherProvider.update" in main.dart, it didn't work and I was struggling with it for around half an hour. Then, when I read through the lecture slides, I realized that we need to use "Consumer<WeatherProvider>" to access the provider and its fields. So, I made a getter method and called the field in live_weather.dart which was a consumer. From this mistake, I will now know how to access providers, which will be useful in upcoming assignments.

### Optional Challenges
Tell us about what you did, learned, and struggled with while tackling some of the optional challenges.