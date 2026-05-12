import SERVER from './serverUrl';

const SERVER_URL = `${SERVER}/pharmacists`;

class PharmacistApi {
  static getAllPharmacists() {
    return fetch(SERVER_URL).then(response => response.json());
  }

  static savePharmacist(pharmacist) {
    return fetch(SERVER_URL, {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json'
      },
      body: JSON.stringify(pharmacist)
    }).then(response => response.json());
  }
}

export default PharmacistApi;
