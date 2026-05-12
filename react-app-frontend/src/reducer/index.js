import {combineReducers} from 'redux';
import {reducer as formReducer} from 'redux-form';
import medicinesReducer from './medicinesReducer';
import selectedMedicineReducer from './selectedMedicineReducer';
import pharmacistReducer from './pharmacistReducer';
import apiReducer from './apiReducer';

export default combineReducers({
    medicinesReducer,
    selectedMedicineReducer,
    pharmacistReducer,
    apiReducer,
    form: formReducer    
});


