import 'package:flutter/material.dart';

class UiControls extends StatelessWidget {
  const UiControls({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('UI Controls'),
      ),
      body: _UiControlsView(),
    );
  }
}

class _UiControlsView extends StatefulWidget {
  const _UiControlsView();

  @override
  State<_UiControlsView> createState() => _UiControlsViewState();
}

enum Transportation { car, plane, boat, submarine }

class _UiControlsViewState extends State<_UiControlsView> {
  bool isDeveloper = true;
  Transportation selectedTransportation = Transportation.car;
  bool wantBreakfast = false;
  bool wantLunch = false;
  bool wantDinner = false;

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const ClampingScrollPhysics(),
      children: [
        SwitchListTile(
          title: const Text('Developer mode'),
          subtitle: const Text('Developer mode subtitle'),
          value: isDeveloper,
          onChanged: (value) {
            setState(() {
              isDeveloper = !isDeveloper;
            });
          },
        ),
        ExpansionTile(
          title: const Text('Transportation'),
          subtitle: Text('$selectedTransportation'),
          children: [
            RadioListTile(
              title: Text('Car'),
              subtitle: Text('Car subtitle'),
              value: Transportation.car,
              groupValue: selectedTransportation,
              onChanged: (value) {
                setState(() {
                  selectedTransportation = Transportation.car;
                });
              },
            ),
            RadioListTile(
              title: const Text('Boat'),
              subtitle: const Text('Boat subtitle'),
              value: Transportation.boat,
              groupValue: selectedTransportation,
              onChanged: (value) {
                setState(() {
                  selectedTransportation = Transportation.boat;
                });
              },
            ),
            RadioListTile(
              title: const Text('Plane'),
              subtitle: const Text('Plane subtitle'),
              value: Transportation.plane,
              groupValue: selectedTransportation,
              onChanged: (value) {
                setState(() {
                  selectedTransportation = Transportation.plane;
                });
              },
            ),
            RadioListTile(
              title: const Text('Submarine'),
              subtitle: const Text('Submarine subtitle'),
              value: Transportation.submarine,
              groupValue: selectedTransportation,
              onChanged: (value) {
                setState(() {
                  selectedTransportation = Transportation.submarine;
                });
              },
            ),
          ],
        ),
        CheckboxListTile(
          title: const Text('Want breakfast'),
          subtitle: const Text('Want breakfast subtitle'),
          value: wantBreakfast,
          onChanged: (value) {
            setState(() {
              wantBreakfast = !wantBreakfast;
            });
          },
        ),
        CheckboxListTile(
          title: const Text('Want Lunch'),
          subtitle: const Text('Want Lunch subtitle'),
          value: wantLunch,
          onChanged: (value) {
            setState(() {
              wantLunch = !wantLunch;
            });
          },
        ),
        CheckboxListTile(
          title: const Text('Want Dinner'),
          subtitle: const Text('Want Dinner subtitle'),
          value: wantDinner,
          onChanged: (value) {
            setState(() {
              wantDinner = !wantDinner;
            });
          },
        ),
      ],
    );
  }
}
