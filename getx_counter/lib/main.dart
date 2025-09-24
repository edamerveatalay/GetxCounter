import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CounterController extends GetxController {
  //GetxControllerdan türeyen counter controller sınıfı oluştruduk

  var count = 0.obs; //0 ile count değişkenini başlattık
  //obs ile değişkeni izlenebilir hale getirdik
  //yani count değeri değiştiğinde ui'da da değişiklik olacak. state management için kullanılan getx sayesinde
  void increment() {
    //increment adında fonksiyo oluşturduk yani artırma adında
    count++; // değişkenimizi bir artıran fonksiyon
  }
}

void main() {
  //uygulamanın başlangıç noktası
  runApp(
    GetMaterialApp(
      home: GetxCounter(),
      debugShowCheckedModeBanner: false,
    ), //üstteki debug mod yazısını kaldırmak için MaterialApp içine yazılır
  ); //GetMaterialApp ile uygulamayı başlattık ve anasayfa olarak GetxCounter'ı verdik
} //GetmaterialApp, GetX'in sunduğu özellikleri kullanabilmemizi sağlar o yüzden MaterialApp yerine kullanıyoruz

class GetxCounter extends StatelessWidget {
  GetxCounter({super.key});
  final CounterController controller = Get.put(
    CounterController(),
  ); //controller'ı oluşturduk ve getx'e ekledik
  //Get.put ile controller'ı getx'e ekliyoruz ve uygulama boyunca erişilebilir hale getiriyoruz

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            const Text('Artırmak için tıklayınız'),
            TextButton.icon(
              onPressed: controller.increment,
              icon: Icon(Icons.add),
              label: Text("Arttır"),
            ),

            const SizedBox(height: 10),

            const SizedBox(height: 10),
            Obx(
              () => Text(
                //obx widget'ı ile count değişkenini izliyoruz
                '${controller.count.value}', //controller'daki count değişkenini ekrana yazdırdık
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
