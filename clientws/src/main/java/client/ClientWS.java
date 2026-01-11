package client;

import proxy.BanqueService;
import proxy.BanqueWS;

public class ClientWS {

    public static void main(String[] args) {
        BanqueService proxy = new BanqueWS().getBanqueServicePort();
        var p1 = proxy.conversionEuroToDh(9000);
        var p2 = proxy.consulterCompte(1);
        var p3 = proxy.listComptes();
        System.out.println(p1);
        System.out.println("Le solde du compte 1 est : " + p2.getSolde());
        System.out.println("Les comptes sont : ");
        for (var compte : p3) {
            System.out.println("  Code: " + compte.getCode() + ", Solde: " + compte.getSolde());
        }


    }
}


