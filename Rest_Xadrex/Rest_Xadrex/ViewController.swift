//
//  ViewController.swift
//  Rest_Xadrex
//
//  Created by Usuário Convidado on 08/09/25.
//

import UIKit

var comic:Comic!=nil
var indice: Int = 0
var urlGeral:String = "https://xkcd.com/info.0.json"

class ViewController: UIViewController {
    
    
    @IBOutlet weak var id: UILabel!
    @IBOutlet weak var data: UILabel!
    @IBOutlet weak var titulo: UILabel!
    @IBOutlet weak var minhaImagem: UIImageView!
    
    @IBOutlet weak var outras: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        loadComic(url: urlGeral)
    }
    
    func loadComic(url: String){
        let jsonUrlString = url
        let url = URL(string: jsonUrlString)
        
        URLSession.shared.dataTask(with: url!){
            data, response, error in
            guard let data = data else {return}
            
            do {
                comic = try JSONDecoder().decode(Comic.self, from: data)
                //print(comic.title)
                let imagem = self.carregarImagem(urlImagem: comic.img)
                DispatchQueue.main.sync{
                    self.titulo.text = comic.title
                    self.id.text = String(comic.num)
                    self.data.text = comic.day + "/" + comic.month + "/" + comic.year
                    self.minhaImagem.image = imagem
                    indice = comic.num
                }
            }catch let jsonError{
                print("Error serialization Json", jsonError)
            }
        }
        .resume()
    }
    
    func carregarImagem(urlImagem:String)->UIImage?{
        guard let url = URL(string: urlImagem) else {
            
            print("Nao foi possivel criar a URL")
            return nil
        }
        var image:UIImage? = nil
        do{
            let data = try Data(contentsOf: url)
            image = UIImage(data: data)
        }catch{
            print(error.localizedDescription)
        }
        return image
    }
    
    
    @IBAction func posteriores(_ sender: Any) {
        
        if(indice <= indice){
           
            indice = indice+1
            let jsonUrlString = "https://xkcd.com/\(indice)/info.0.json"
            loadComic(url: jsonUrlString)
        }
    }
    @IBAction func anteriores(_ sender: Any) {
        indice = indice-1
        let jsonUrlString = "https://xkcd.com/\(indice)/info.0.json"
        loadComic(url: jsonUrlString)
    }
        
    
}

