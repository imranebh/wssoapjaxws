package ws;

import metier.Compte;
import jakarta.jws.WebService;
import jakarta.jws.WebMethod;
import jakarta.jws.WebParam;

import java.util.Date;
import java.util.List;
// POJO PLAIN OLD JAVA OBJECT

@WebService(serviceName = "BanqueWS")
public class BanqueService {

    @WebMethod(operationName = "ConversionEuroToDh")
    public double conversion(@WebParam(name = "montant") double mt) {
        return mt * 11;
    }

    @WebMethod(operationName = "ConsulterCompte")
    public Compte getCompte(int code) {
        return new Compte(code, Math.random() * 9722, new Date());

    }


    @WebMethod(operationName = "ListComptes")
    public List<Compte> listCompte() {
        return List.of(
                new Compte(1, Math.random() * 9722, new Date()),
                new Compte(2, Math.random() * 9722, new Date()),
                new Compte(3, Math.random() * 9722, new Date()));
    }

}
