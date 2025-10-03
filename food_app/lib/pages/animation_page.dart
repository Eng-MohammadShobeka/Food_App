import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AnimationPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  var animationValue = 0.obs;
  late AnimationController animationController;
  late Animation<Color?> colorAnimation;
  late CurvedAnimation curvedAnimation;

  @override
  void onInit() {
    animationController = AnimationController(
        vsync: this,
        lowerBound: 0,
        upperBound: 1,
        duration: Duration(seconds: 3));
    animationController.addListener(() {
      print(animationController.value);
      update();
    });
    curvedAnimation =
        CurvedAnimation(parent: animationController, curve: Curves.bounceIn);
    colorAnimation = ColorTween(begin: Colors.blue, end: Colors.red)
        .animate(animationController);

    animationController.forward();

    /*animationController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        animationController.reverse();
      } else if (status == AnimationStatus.dismissed) {
        animationController.forward();
      }
    });*/

    super.onInit();
  }
}

class AnimationPage extends StatelessWidget {
  const AnimationPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: AnimationPageController(),
      builder: (controller) {
        return Scaffold(
          backgroundColor: Colors.black,
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FadeTransition(
                  opacity: controller.animationController,
                  child: Text(
                    "Text",
                    style: TextStyle(fontSize: 40, color: Colors.white),
                  ),
                ),
                ElevatedButton(
                    onPressed: () {
                      controller.animationController.reset();
                      controller.animationController.forward();
                    },
                    child: Text("Start animation"))
              ],
            ),
          ),
        );
      },
    );
  }
}

/*
class AnimationPage extends StatefulWidget {
  const AnimationPage({Key? key}) : super(key: key);

  @override
  State<AnimationPage> createState() => _AnimationPageState();
}

class _AnimationPageState extends State<AnimationPage>
    with TickerProviderStateMixin {
  late AnimationController animationController;
  late Animation<Color?> colorAnimation;
  late CurvedAnimation curvedAnimation;

  @override
  void initState() {
    animationController = AnimationController(
        vsync: this,
        lowerBound: 0,
        upperBound: 1,
        duration: Duration(seconds: 3));
    animationController.addListener(() {
      print(animationController.value);
      setState(() {});
    });
    curvedAnimation =
        CurvedAnimation(parent: animationController, curve: Curves.bounceIn);
    colorAnimation = ColorTween(begin: Colors.blue, end: Colors.red)
        .animate(animationController);

    animationController.forward();

    */
/*animationController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        animationController.reverse();
      } else if (status == AnimationStatus.dismissed) {
        animationController.forward();
      }
    });*/ /*

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FadeTransition(
              opacity: animationController,
              child: Text(
                "Text",
                style: TextStyle(fontSize: 40, color: Colors.white),
              ),
            ),
            ElevatedButton(
                onPressed: () {
                  animationController.reset();
                  animationController.forward();
                },
                child: Text("Start animation"))
          ],
        ),
      ),
    );
  }
}
*/
