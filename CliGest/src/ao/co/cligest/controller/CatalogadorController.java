package ao.co.cligest.controller;

import java.io.File;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.Iterator;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.apache.commons.fileupload.FileItem;
import org.apache.commons.fileupload.FileItemFactory;
import org.apache.commons.fileupload.disk.DiskFileItemFactory;
import org.apache.commons.fileupload.servlet.ServletFileUpload;
import org.apache.commons.io.FilenameUtils;

import ao.co.cligest.dao.Formatando;
import ao.co.cligest.dao.FuncionarioDAO;
import ao.co.cligest.entidades.Funcionario;

@WebServlet("/CatalogadorController")
public class CatalogadorController extends HttpServlet{

	private static final long serialVersionUID = 1L;
	private FuncionarioDAO _funcionarioDAO = new FuncionarioDAO();
	private String saveFile = "c:/cligestFile/";
	String arquivo = "";
	Formatando ft = new Formatando();  
	/**
     * @see HttpServlet#HttpServlet()
     */
    public CatalogadorController() {
        super();
        // TODO Auto-generated constructor stub
    }
    
    /**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		response.setContentType("text/html; charset=utf-8"); 
		PrintWriter out = response.getWriter(); 
		HttpSession ss = request.getSession();
		Funcionario fn = new Funcionario();
		String codcatg	= "0";
		try {
			boolean ismultipart = ServletFileUpload.isMultipartContent(request);
			if(ismultipart){
				gerarPasta(saveFile);
				FileItemFactory factory = new DiskFileItemFactory();
				ServletFileUpload upload = new ServletFileUpload(factory);
				List items = null;
				try
				{
					items = upload.parseRequest(request);
				}catch(Exception e){out.print("Errror 1" +e);}
				Iterator itr = items.iterator();
				List<FileItem>  itm = (List<FileItem> ) items;
				try
				{
					// Pegar os Dados no formulario que estejam no Input[text]
					int a = 0;
					String primeironome = itm.get(0).getString("UTF-8"); 
					String dtNascido	= ft.dataToPadrao(itm.get(1).getString("UTF-8"));
					int genero 			= Integer.parseInt(itm.get(2).getString("UTF-8"));
					int estadocvl 		= Integer.parseInt(itm.get(3).getString("UTF-8"));
					String num_doc 		= itm.get(4).getString("UTF-8");								
					 
					long contacto 		= Long.parseLong(itm.get(5).getString("UTF-8"));
					int grupo  		= Integer.parseInt(itm.get(6).getString("UTF-8"));
					String morada 	= itm.get(7).getString("UTF-8");
					codcatg			= 	itm.get(8).getString("UTF-8");

					// Criando objeto usuario
					String ultimonome = primeironome.split(" ")[1];
					String nomeUS = primeironome.split(" ")[0].toLowerCase().trim() + "."+ultimonome.toLowerCase().trim();
					String senha = primeironome.toLowerCase().substring(0,1)+ultimonome.toLowerCase().substring(0,1)+ "123456";
	
					arquivo 			= ft.novoGUID();
					for(FileItem fi : itm)
					{
						
						System.out.println("POS: "+a+" campo: "+fi.getFieldName());
						a++;
					}
					String numFun  	= _funcionarioDAO.getNumCAT();
					fn.setNome(primeironome);
					fn.setNomem("");
					fn.setApelido("");
					fn.setDataNasc(ft.data(dtNascido));
					fn.setGenero(genero);
					fn.setEst_civil(estadocvl);
					fn.setNomeDoc(numFun);
					fn.setTelefone(contacto);
					
					fn.setTipo_doc(1);
					fn.setEmail("teste@cligest.com");
					fn.setEndereco(morada);
					fn.setProfissao(1);
					fn.setNum_doc(num_doc);
					fn.setFuncao(6);
					fn.setEspecialidade(17);
					fn.setNomeArq(arquivo);
					fn.setArquivo(1);
					fn.setNum_ss(num_doc);
					fn.setNif(num_doc);
					fn.setNum_fun(numFun);
					fn.setNumOrdem(num_doc);
					fn.setSalario(0);
					fn.setPais(1);
					fn.setProvincia(1);
					
					fn.setFk_grupo(grupo);
					fn.setSenha(senha);
					fn.setNome_us(nomeUS);
				}
				catch(NumberFormatException er){out.print("Errror 2" +er);} 
				
				while(itr.hasNext()){
					FileItem item = (FileItem)itr.next();
					if(!item.isFormField()){ 
						String itemname = item.getName();
						if((itemname==null) || itemname.equals(""))
						{
							continue;
						}
						String filename = FilenameUtils.getName(itemname);
						fn.setNomeArq(filename);
						if(Exist(filename)){
							File f = checkExist(filename);
							item.write(f);
						}
						break;
					}
				}
				if(codcatg.equals("0"))
					_funcionarioDAO.novoFuncionario(fn);
				else {
					int FK_entidade = Integer.parseInt(codcatg);
					fn.setFK_entidade(FK_entidade);
					_funcionarioDAO.EditFuncionario(fn);
				}
				ss.setAttribute("msgOk", "msgOK");
			}
		} catch (Exception e) {
			e.printStackTrace();
			ss.setAttribute("msgNOK", "msgNOK");
		}
		response.sendRedirect("navegacao?mods=ad&pag=catg");
	}
	
	private File checkExist(String fileName) {
		File f = new File(saveFile+"/"+fileName);	
		if(f.exists()){
			StringBuffer sb = new StringBuffer(fileName);
			sb.replace(0, sb.indexOf("."), arquivo);
			f = new File(saveFile+"/"+sb.toString());
		}
		return f;
	}
	private boolean Exist(String fileName) {	
		boolean existe = true;
		File f = new File(saveFile+"/"+fileName);	
		if(f.exists()){
			existe = false;		
		}
		return existe;
	}
	private  void gerarPasta(String pasta){
		try {
			File dir = new File(pasta);
			if(!dir.isDirectory())
				dir.mkdir();
		}
		catch (Exception e)  
		{
			e.printStackTrace();
		}
	
	}
}
