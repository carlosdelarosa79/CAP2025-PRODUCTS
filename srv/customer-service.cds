using {com.logali as logali} from '../db/schema';


// aca expongo el servicio (CustomerSrv) para verlo en el puerto por la ventana del navegador 


service CustomerService {
    entity CustomerSrv as projection on logali.Customer;

}
