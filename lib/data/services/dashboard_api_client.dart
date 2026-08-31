/// Stands in for a real backend connection (REST/MQTT). Swap the body of
/// [fetchSnapshot] for an actual `http`/`mqtt_client` call later; callers
/// only depend on this class, not on how the data arrives.
class DashboardApiClient {
  Future<Map<String, dynamic>> fetchSnapshot() async {
    await Future.delayed(const Duration(milliseconds: 300));

    return {
      'userName': 'Pakshep Girdhar',
      'currentLoadKw': 404,
      'currentLoadCost': '₹ 1,176',
      'regionGrid': [
        'g', 'g', 'g', 'g', 'g', 'g', 'g', 'g',
        'g', 'g', 'g', 'g', 'g', 'g', 'g', 'g',
        'g', 'g', 's', 'w', 'c', 'c', 'w', 'g',
        'g', 'g', 's', 'c', 'w', 'g', 'g', 'g',
      ],
      'floors': ['Rooftop', 'Floor 10', 'Floor 9'],
      'alerts': [
        {
          'title': '8F ICU area temp>23\nvalve position<10',
          'severity': 'high',
          'timestamp': 'Today, 3:35 AM',
        },
        {
          'title': 'Cooling Tower 6 Unable to\nModule Asset',
          'severity': 'medium',
          'timestamp': 'Today, 3:35 AM',
        },
      ],
      'buildingAlerts': [
        {
          'kind': 'fire',
          'title': 'Fire Detected – 12th Floor',
        },
        {
          'kind': 'critical',
          'title': 'Critical Alert – Basement',
          'subtitle': 'Chilled water pump stopped working',
        },
      ],
      'equipmentMonitors': [
        {'label': 'HVAC', 'status': 'online'},
        {'label': 'Elevator', 'status': 'online'},
        {'label': 'Fire Pump', 'status': 'alarm'},
        {'label': 'Power', 'status': 'online'},
        {'label': 'Generator', 'status': 'warning'},
        {'label': 'Water Pump', 'status': 'online'},
      ],
      'zoneTemperature': {
        'value': '79°C',
        'percent': 0.79,
        'statusLabel': 'High',
        'subtitle': '12th Floor',
        'detail': 'above threshold',
      },
      'waterReservoir': {
        'percent': 0.68,
        'statusLabel': 'Online',
        'subtitle': 'Chiller Loop B',
        'detail': 'Nominal capacity',
      },
      'automationToggles': [
        {'label': 'Lighting', 'isOn': true},
        {'label': 'HVAC', 'isOn': true},
        {'label': 'Sprinkler System', 'isOn': false},
        {'label': 'Security Lockdown', 'isOn': true},
      ],
    };
  }
}
