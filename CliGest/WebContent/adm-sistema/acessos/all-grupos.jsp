<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<style>
.modall {
  position: absolute;
  top: 50%;
  left: 50%;
  transform: translate(-50%, -50%);
}
</style>
<!-- start page content -->
            <div class="page-content-wrapper">
                <div class="page-content">
                <jsp:include page="../../shared/mensagem-acessos.jsp" />	
                    <div class="page-bar">
                        <div class="page-title-breadcrumb">
                            <div class=" pull-left">
                                <div class="page-title">Grupos de Privilégios</div>
                            </div>
                            <ol class="breadcrumb page-breadcrumb pull-right">
                                <li><i class="fa fa-home"></i>&nbsp;<a class="parent-item" href="navegacao?mods=ng">Home</a>&nbsp;<i class="fa fa-angle-right"></i>
                                </li>
                                <li><a class="parent-item" href="">Acessos</a>&nbsp;<i class="fa fa-angle-right"></i>
                                </li>
                                <li class="active">Lista  de Grupos</li>
                            </ol>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-md-12">
                                <div class="tab-content">
                                    <div class="tab-pane active fontawesome-demo" id="tab1" >
                                        <div class="row">
					                        <div class="col-md-12">
					                            <div class="card card-topline-red">
					                                <div class="card-head">
					                                    <header></header>
					                                    <div class=" " style="float: right;">
					                                        <div class="">
					                                            <div class="btn-group btn-sm">
					                                                <a href="navegacao?mods=ad&pag=novousersgrp" id="addRow" class="btn btn-info">
					                                                     <i class="fa fa-plus"></i> Novo
					                                                </a>
					                                            </div>
					                                        </div>
					                                    </div>
					                                </div>
					                                <div class="card-body ">
					                                    <div class="row">
					                                        
					                                   
					                                    </div>
					                                    <table class="table display" id="example1" style="width:100%;" data-page-length="5">
					                                        <thead>
					                                            <tr>
					                                                <th style="width: 75%"> Descrição </th>
					                                                <th class="center"> Opções </th>
					                                            </tr>
					                                        </thead>
					                                        <tbody>
					                                        <c:forEach items="${lsGrupos }" var="at">
					                                        <tr class="odd gradeX">
																	<td  style="width: 75%">${at.nomgrupo }</td>
																	<td class="center">
																		<a href="navegacao?mods=ad&pag=usersprv&codgr=${at.id_grupo }" class="btn btn-success btn-xs">
																			<i class="fa fa-pencil"></i>
																		</a>
																		<a data-toggle="modal" class="btn btn-primary btn-xs" onclick=viewGrupoFuncionalidades(${at.id_grupo })>
																			<i class="fa fa-eye"></i>
																		</a>
																		<button class="btn btn-danger btn-xs"> 
																			<i class="fa fa-trash-o "></i>
																		</button>
																	</td>
																</tr>
					                                        </c:forEach>
															</tbody>
					                                    </table>
					                                </div>
					                            </div>
					                        </div>
					                    </div>
                                    </div>
                                    
                                </div>
                          
                        </div>
                    </div>
                </div>
            </div>
            <div class="modal fade" id="modal-lg">
		        <div class="modal-dialog modal-lg">
		          <div class="modal-content">
		            <div class="modal-header">
		              <h4 class="modal-title">Grupo de Privilégios :: CATALOGADORES ::</h4>
		              <button type="button" class="close" data-dismiss="modal" aria-label="Close">
		                <span aria-hidden="true">&times;</span>
		              </button>
		            </div>
		            <div class="modal-body">
		              <div class="card card-topline-red"> 
		              				 
                                 <table class="table2 display" id="example2" style="width:100%;" data-page-length="5">
                                     <thead>
                                         <tr>
                                             <th class="left"> MODULO </th>
                                             <th class="left"> FUNCIONALIDADE </th>
                                         </tr>
                                     </thead>
                                     <tbody>
										
									</tbody>
                                 </table>
                           
                         </div>
		            </div>
		            <div class="modal-footer justify-content-between">
		              <button type="button" class="btn btn-default" data-dismiss="modal">Fechar</button>
		            </div>
		          </div>
		          <!-- /.modal-content -->
		        </div>
		        <!-- /.modal-dialog -->
		      </div>
            <!-- end page content -->
            <!-- start js include path -->
    <script src="assets/jquery.min.js" ></script>
    <!-- data tables -->
    <script src="assets/datatables/jquery.dataTables.min.js" ></script>
 	<script src="assets/datatables/plugins/bootstrap/dataTables.bootstrap4.min.js" ></script>
    <script src="assets/table_data.js" ></script>
    <script>
    function viewGrupoFuncionalidades(grupo)
    {
    	$('#modal-lg').modal('show');
   	 $.ajax({
   			type: 'GET',
   			url : 'AjaxAgendaController',
   			data: 'modal=Ok&grupo='+grupo,
   			success: function (dados){
   				$("#example3 tbody tr").remove();
   				var pegados = dados.split(";");
   				if(dados!='')
   				{
   					
   					for(var i=0;i<pegados.length-1;i++)
   					{
   						$("#example2 tbody")
   						    .append("<tr class='odd gradeX'>"+
   	                                    "<td class='left'><div>"+pegados[i].split("|")[0]+"</div></td> "+
   	                                    
   	                                    "<td class='left'><div> "+pegados[i].split("|")[1]+"</div></td>"+
   	                                 "</tr>");
   					}
   					 
   			    }
   				
   			}
   		});
    }
    </script>
     
    
    