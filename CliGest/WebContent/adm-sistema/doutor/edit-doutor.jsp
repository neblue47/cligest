<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!-- start page content -->
            <div class="page-content-wrapper">
                <div class="page-content">
                    <div class="page-bar">
                        <div class="page-title-breadcrumb">
                            <div class=" pull-left">
                                <div class="page-title">Editar Dados do Doutor</div>
                            </div>
                            <ol class="breadcrumb page-breadcrumb pull-right">
                                <li><i class="fa fa-home"></i>&nbsp;<a class="parent-item" href="">Home</a>&nbsp;<i class="fa fa-angle-right"></i>
                                </li>
                                <li><a class="parent-item" href="">Doutores</a>&nbsp;<i class="fa fa-angle-right"></i>
                                </li>
                                <li class="active">Editar Doutor</li>
                            </ol>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-md-12 col-sm-12">
                            <div class="card card-box">
                                <div class="card-head">
                                    <header>Dados do Doutor</header>  
                                </div>
                                <div class="card-body" id="bar-parent">
                                     <form action="DoutorEditController" id="form_sample_1" class="form-horizontal" method="post" enctype="multipart/form-data">
                                       
                                        <div class="form-body">
                                        <div class="form-group row">
                                                <label class="control-label col-md-3">Nome  
                                                    <span class="required"> * </span>
                                                </label>
                                                <div class="col-md-5">
                                                    <input type="text" name="primeiroNome" value="${docFun.nome }" data-required="1" placeholder="digite o primeiro e ultimo nome" class="form-control input-height" /> 
                                                 </div>
                                            </div>
                                             
                                            <div class="form-group row">
                                                <label class="control-label col-md-3">Data de Nascimento
                                                    <span class="required"> * </span>
                                                </label>
                                                <div class="col-md-5">
                                                    <div class="input-group date form_date " data-date="" data-date-format="dd/MM/yyyy" data-link-field="dtp_input2" data-link-format="dd/MM/yyyy">
		                                                <input name="dtNascido" class="form-control input-height" size="16" placeholder="data de nascimento" type="date" value="<fmt:formatDate value="${docFun.dataNasc.time}" pattern="yyyy-MM-dd" />">&nbsp;
	                                            	</div>
	                                            </div>
                                            </div>
                                             
                                            <input name="genero" value="0" type="hidden" /> 
                                            <input name="estadoCvl" value="1" type="hidden" />                                              
                                            <div class="form-group row">
                                                <label class="control-label col-md-3">Nr. Documento
                                                    <span class="required"> * </span>
                                                </label>
                                                <div class="col-md-5">
                                                    <input name="numDocumento" type="text" value="${docFun.num_doc }" placeholder="numero do documento" class="form-control input-height" /> 
                                                </div>
                                            </div>
                                             
                                            <div class="form-group row">
                                                <label class="control-label col-md-3">Especialidade
                                                    <span class="required"> * </span>
                                                </label>
                                                <div class="col-md-5">
                                                    <select class="form-control input-height" name="especialidade">
                                                        <option value="">Selecione...</option>
                                                        <c:forEach items="${lsEspm}" var="at">
                                                         <option value="${at.especialidade }" <c:if test="${docFun.especialidade == at.especialidade}"> selected</c:if>>${at.nomeEsp }</option>
                                                        </c:forEach>
                                                    </select>
                                                </div>
                                             </div>
                                             <div class="form-group row">
                                                <label class="control-label col-md-3">Nr. Ordem
                                                    <span class="required"> * </span>
                                                </label>
                                                <div class="col-md-5">
                                                    <input name="numOrdem" type="text" value="${docFun.numOrdem }" placeholder="numero de ordem" class="form-control input-height" /> 
                                                </div>
                                            </div>
                                            <div class="form-group row">
                                                <label class="control-label col-md-3">Telefone
                                                    <span class="required"> * </span>
                                                </label>
                                                <div class="col-md-5">
                                                    <input name="contacto" type="text" value="${docFun.telefone }" placeholder="numero para contacto" class="form-control input-height" /> </div>
                                            </div>
                                            <input name="grupo" value="0" type="hidden" /> 
                                             
                                             <div class="form-group row">
                                                <label class="control-label col-md-3">Morada
                                                    <span class="required"> * </span>
                                                </label>
                                                <div class="col-md-5">
                                                    <textarea name="address" placeholder=" morada" class="form-control" rows="3" >${docFun.endereco }</textarea>
                                                </div>
                                            </div>
                                            <input name="coddoc" value="${docFun.FK_entidade }" type="hidden" /> 
                                            <div class="form-group row">
                                                <label class="control-label col-md-3">Foto
                                                </label>
                                                <div class="compose-editor">
                                                  <input type="file" class="default" multiple>
                                              </div>
                                            </div>
                                             
											<div class="form-actions">
                                            <div class="row">
                                                <div class="offset-md-3 col-md-9">
                                                    <button type="submit" class="btn btn-info">Gravar</button>
                                                    <a  href="navegacao?mods=ad&pag=doc" class="btn btn-default">Cancelar</a>
                                                </div>
                                            	</div>
                                        	</div>
										</div>
                                    </form>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <!-- end page content -->