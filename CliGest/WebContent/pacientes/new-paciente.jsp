<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!-- start page content -->
            <div class="page-content-wrapper">
                <div class="page-content">
                    <div class="page-bar">
                        <div class="page-title-breadcrumb">
                            <div class=" pull-left">
                                <div class="page-title">Novo Paciente</div>
                            </div>
                            <ol class="breadcrumb page-breadcrumb pull-right">
                                <li><i class="fa fa-home"></i>&nbsp;<a class="parent-item" href="">Home</a>&nbsp;<i class="fa fa-angle-right"></i>
                                </li>
                                <li><a class="parent-item" href="">Agendamento</a>&nbsp;<i class="fa fa-angle-right"></i>
                                </li>
                                <li class="active">Pacientes</li>
                            </ol>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-md-12 col-sm-12">
                            <div class="card card-box">
                                <div class="card-head">
                                    <header>Dados do Paciente</header>
                                      
				                         
                                </div>
                                <div class="card-body" id="bar-parent">
                                    <form action="PacienteController" id="form_sample_1" class="form-horizontal" method="post" enctype="multipart/form-data">
                                        <div class="form-body">
                                       	 <div class="form-group row">
                                                <label class="control-label col-md-3"> Nome do Paciente
                                                    <span class="required"> * </span>
                                                </label>
                                                <div class="col-md-5">
                                                    <input type="text" name="primeiroNome" data-required="1" placeholder="Nome Paciente" class="form-control input-height" /> </div>
                                            </div>
                                             
                                            <div class="form-group row">
                                                <label class="control-label col-md-3"> 
                                                    <span class="required"> * </span> Data de Nascimento
                                                </label>
                                                <div class="col-md-5">
                                                    <div class="input-group date form_date " data-date="" data-date-format="dd/MM/yyyy" data-link-field="dtp_input2" data-link-format="dd/MM/yyyy">
		                                                <input name="dtNascido" class="form-control input-height" size="16" placeholder="data de nascimento" type="date" value="">&nbsp;
	                                            	</div>
	                                            </div>
                                            </div>
                                            <div class="form-group row">
                                                <label class="control-label col-md-3"> Genero
                                                    <span class="required"> * </span>
                                                </label>
                                                <div class="col-md-5"> 
                                                  <c:forEach items="${lsGenero }" var="at"> 
                                                         <div class="  icheck-primary d-inline"  >
									                        <input type="radio" value="${at.genero }"   name="genero"    >
									                        <label for="radioPrimary1" class="input-height"> ${at.nomgenero } </label>
									                      </div>
                                                  </c:forEach>
							                    </div> 
                                            </div>
                                            <div class="form-group row">
                                                <label class="control-label col-md-3">Nr. Documento 
                                                    <span class="required"> * </span>
                                                </label>
                                                <div class="col-md-5">
                                                    <input type="text" name="numDocumento" data-required="1" placeholder="numero" class="form-control input-height" /> 
                                                </div>
                                            </div>
                                            <div class="form-group row">
                                                <label class="control-label col-md-3">Telefone 
                                                    <span class="required"> * </span>
                                                </label>
                                                <div class="col-md-5">
                                                    <input name="contacto" type="text" placeholder="numero para contacto" class="form-control input-height" /> </div>
                                            </div>
                                            <!-- Zona de Campos ocultos para reduzir inputs de cadastro de paciente -->
                                            <input name="estadoCvl" value="1" type="hidden" /> 
                                            <input name="gruposag" value="7" type="hidden" /> 
                                            <input name="tpDocumento" value="4" type="hidden" /> 
                                            <input name="email" value="test@test.com" type="hidden" /> 
                                            
                                             
                                             <div class="form-group row">
                                                <label class="control-label col-md-3">Morada 
                                                    <span class="required"> * </span>
                                                </label>
                                                <div class="col-md-5">
                                                    <textarea name="morada" placeholder="morada" class="form-control-textarea" rows="3" ></textarea>
                                                </div>
                                            </div>
                                            
                                             <div class="form-group row">
                                                <label class="control-label col-md-3"> Foto
                                                </label>
                                                <div class="compose-editor">
                                                  <input type="file" class="file-input" name="logotipo" id="foto" accept="image/*" >
                                              </div>
                                            </div>
											<div class="form-actions">
                                            <div class="row">
                                                <div class="offset-md-3 col-md-9">
                                                    <button type="submit" class="btn btn-info">Gravar</button>
                                                    <button type="button" class="btn btn-default">Cancelar</button>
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
  
