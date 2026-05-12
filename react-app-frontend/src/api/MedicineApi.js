import SERVER from './serverUrl';

const SERVER_URL = `${SERVER}/medicines`;

class MedicineApi {
    static getAllMedicines() {
      return fetch(SERVER_URL).then(response => response.json());
    }

    static saveMedicine(medicine) {
      if (medicine.id) {
        return fetch(`${SERVER_URL}/${medicine.id}`, {
            method: 'put',
            headers: {
                'Content-Type': 'application/json'
            },
            body: JSON.stringify(medicine)
        }).then(response => response.json());
      } else {
        return fetch(SERVER_URL, {
            method: 'post',
            headers: {
                'Content-Type': 'application/json'
            },
            body: JSON.stringify(medicine)
        }).then(response => response.json());
      }
    }

    static deleteMedicine(medicineId) {
        return fetch(`${SERVER_URL}/${medicineId}`, {method:'delete'});
    }


    static getMedicine(medicineId) {
        return fetch(`${SERVER_URL}/${medicineId}`).then(response => response.json());
    }

}

export default MedicineApi;
