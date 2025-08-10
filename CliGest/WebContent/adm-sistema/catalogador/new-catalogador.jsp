<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!-- start page content -->
            <div class="page-content-wrapper">
                <div class="page-content">
                    <div class="page-bar">
                        <div class="page-title-breadcrumb">
                            <div class=" pull-left">
                                <div class="page-title">CATALOGADOR</div>
                            </div>
                            <ol class="breadcrumb page-breadcrumb pull-right">
                                <li><i class="fa fa-home"></i>&nbsp;<a class="parent-item" href="">Home</a>&nbsp;<i class="fa fa-angle-right"></i>
                                </li>
                                <li><a class="parent-item" href="">Catalogadores</a>&nbsp;<i class="fa fa-angle-right"></i>
                                </li>
                                <li class="active">Novo Catalogador</li>
                            </ol>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-md-12 col-sm-12">
                            <div class="card card-box">
                                <div class="card-head">
                                    <header>Dados do Catalogador</header>
                                </div>
                                <div class="card-body" id="bar-parent">
                                    <form action="CatalogadorController" id="form_sample_1" class="form-horizontal" method="post" enctype="multipart/form-data">
                                       <div class="form-body">
                                         
                                        <div class="form-group row">
                                                <label class="control-label col-md-3">Nome 
                                                    <span class="required"> * </span>
                                                </label>
                                                <div class="col-md-5">
                                                    <input type="text" name="primeiroNome" data-required="1" placeholder="digite o primeiro nome" class="form-control input-height" /> </div>
                                            </div>
                                             
                                            <div class="form-group row">
                                                <label class="control-label col-md-3">Data de Nascimento 
                                                    <span class="required"> * </span>
                                                </label>
                                                <div class="col-md-5">
                                                    <div class="input-group date form_date " data-date="" data-date-format="dd/MM/yyyy" data-link-field="dtp_input2" data-link-format="dd/MM/yyyy">
		                                                <input name="dtNascido" class="form-control input-height" size="16" placeholder="data de nascimento" type="date" value="">&nbsp;
	                                            	</div>
	                                            </div>
                                            </div>
                                            <input name="genero" value="0" type="hidden" />  
                                            <input name="estadoCvl" value="1" type="hidden" /> 
                                            <div class="form-group row">
                                                <label class="control-label col-md-3">Numero DI.
                                                    <span class="required"> * </span>
                                                </label>
                                                <div class="col-md-5">
                                                    <input name="numero" type="text" placeholder="numero de documeto de Identificação" class="form-control input-height" /> 
                                                </div>
                                            </div>
                                           
                                             
                                            <div class="form-group row">
                                                <label class="control-label col-md-3">Telefone 
                                                    <span class="required"> * </span>
                                                </label>
                                                <div class="col-md-5">
                                                    <input name="contacto" type="text" placeholder="numero para contacto" class="form-control input-height" /> </div>
                                            </div>
                                            
                                            <div class="form-group row">
                                                <label class="control-label col-md-3">Area / Grupo 
                                                    <span class="required"> * </span>
                                                </label>
                                                <div class="col-md-5">
                                                    <select class="form-control input-height" name="grupo">
                                                        <option value="">Selecione...</option>
                                                        <c:forEach items="${lsGrupos}" var="at">
                                                         <option value="${at.id_grupo }">${at.nomgrupo }</option>
                                                        </c:forEach>
                                                    </select>
                                                </div>
                                             </div>
                                             <div class="form-group row">
                                                <label class="control-label col-md-3">Morada 
                                                    <span class="required"> * </span>
                                                </label>
                                                <div class="col-md-5">
                                                    <textarea name="address" placeholder=" morada" class="form-control" rows="3" ></textarea>
                                                </div>
                                            </div>
                                            <input name="codcatg" value="0" type="hidden" />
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
            
    <script src="assets/bootstrap/js/bootstrap.min.js" ></script>
    <script src="assets/bootstrap-switch/js/bootstrap-switch.min.js" ></script>
    <script src="assets/bootstrap-datetimepicker/js/bootstrap-datetimepicker.js"  charset="UTF-8"></script>
    <script src="assets/bootstrap-datetimepicker/js/bootstrap-datetimepicker-init.js"  charset="UTF-8"></script>
