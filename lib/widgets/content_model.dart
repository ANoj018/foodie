class UnboardingContent {
  String image;
  String title;
  String description;

  UnboardingContent({
    required this.description,
    required this.image,
    required this.title,
  });
}

List<UnboardingContent> contents = [
  UnboardingContent(
    description: 'Pick your food from our menu \n          More than 35 times',
    image: 'assets/images/screen1.png',
    title: 'Select from Our Best \n                 Menu',
  ),
  UnboardingContent(
    description:
        'You can pay on cash on delivery and card \n                  payment is available ',
    image: 'assets/images/screen2.png',
    title: 'Easy and Online payment',
  ),

  UnboardingContent(
    description: 'Deliver your food at your \n              Doorstep',
    image: 'assets/images/screen3.png',
    title: 'QuickDelivery at your \n           DoorSteps',
  ),
];
