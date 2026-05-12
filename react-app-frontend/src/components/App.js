import React from 'react';
import { BrowserRouter as Router, Route, Switch } from 'react-router-dom';

import MedicineListContainer from './medicine/MedicineListContainer'; 
import AddOrEditMedicineContainer from './medicine/AddOrEditMedicineContainer'; 
import AddPharmacistContainer from './pharmacist/AddPharmacistContainer'; 

const App = () => {
    return (
        <div >
            <Router>
                <div>

                    <Switch>
                        <Route exact path="/" component={MedicineListContainer} />
                        <Route exact path="/medicine" component={AddOrEditMedicineContainer} />
                        <Route path="/medicine/:id" component={AddOrEditMedicineContainer} />
                        <Route exact path="/pharmacist" component={AddPharmacistContainer} />
                    </Switch>

                </div>

            </Router>
        </div>
    );
};


export default App;