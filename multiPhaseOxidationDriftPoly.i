
[Mesh]
  [./fmg]
    type = FileMeshGenerator
    file = six_grain_poly_gb.msh
    allow_renumbering = False
  []
  [scale_down]
    type = TransformGenerator
    input = fmg
    transform = SCALE
    vector_value = '1.49e-3 1.49e-3 1.49e-3'
  []
[]

[UserObjects]
  [./soln]
    type = SolutionUserObject
    mesh = "gb_normal_stress.e"
    system_variables = stress_hydro
    timestep = 30 
  [../]
[]

[AuxVariables]
  [./grainBoundaryNormalStress]
    order = FIRST
    family = LAGRANGE
  [../]
  [./C_Fe]
    order = CONSTANT
    family = MONOMIAL
    initial_condition = 0.7083
  [../]
  [./C_Cr]
    order = CONSTANT
    family = MONOMIAL
    initial_condition = 0.2
  [../]
  [./C_Si]
    order = CONSTANT
    family = MONOMIAL
    initial_condition = 0.0027
  [../]
  [./C_Cr2O3]
    order = CONSTANT
    family = MONOMIAL
  [../]
  [./C_Fe3O4]
    order = CONSTANT
    family = MONOMIAL
  [../]
  [./C_SiO2]
    order = CONSTANT
    family = MONOMIAL
  [../]
  [./C_FeCr2O4]
    order = CONSTANT
    family = MONOMIAL
  [../]
  [./R_Cr2O3_form]
    order = CONSTANT
    family = MONOMIAL
  [../]
  [./R_Fe3O4_form]
    order = CONSTANT
    family = MONOMIAL
  [../]
  [./R_SiO2_form]
    order = CONSTANT
    family = MONOMIAL
  [../]
  [./R_FeCr2O4_form]
    order = CONSTANT
    family = MONOMIAL
  [../]
  [./R_Fe_consume]
    order = CONSTANT
    family = MONOMIAL
  [../]
  [./R_Cr_consume]
    order = CONSTANT
    family = MONOMIAL
  [../]
  [./R_Si_consume]
    order = CONSTANT
    family = MONOMIAL
  [../]
  [./C_Fe_consume]
    order = CONSTANT
    family = MONOMIAL
  [../]
  [./C_Cr_consume]
    order = CONSTANT
    family = MONOMIAL
  [../]
  [./C_Si_consume]
    order = CONSTANT
    family = MONOMIAL
  [../]
[]

[AuxKernels]
  [./grainBoundaryStress]
    type = SolutionAux
    variable = grainBoundaryNormalStress
    solution = soln
    from_variable = stress_hydro
  [../]
  [./R_Cr2O3_form]
    type = ADMaterialRealAux
    variable = R_Cr2O3_form
    property = "form_rate_Cr2O3"
  [../]
  [./R_Fe3O4_form]
    type = ADMaterialRealAux
    variable = R_Fe3O4_form
    property = "form_rate_Fe3O4"
  [../]
  [./R_SiO2_form]
    type = ADMaterialRealAux
    variable = R_SiO2_form
    property = "form_rate_SiO2"
  [../]
  [./R_FeCr2O4_form]
    type = ADMaterialRealAux
    variable = R_FeCr2O4_form
    property = "form_rate_FeCr2O4"
  [../]
  [./R_Fe_consume]
    type = ADMaterialRealAux
    variable = R_Fe_consume
    property = "consump_rate_Fe"
  [../]
  [./R_Cr_consume]
    type = ADMaterialRealAux
    variable = R_Cr_consume
    property = "consump_rate_Cr"
  [../]
  [./R_Si_consume]
    type = ADMaterialRealAux
    variable = R_Si_consume
    property = "consump_rate_Si"
  [../]
  [./C_Cr2O3_form]
    type = VariableTimeIntegrationAux
    variable_to_integrate = R_Cr2O3_form
    variable = C_Cr2O3
  [../]
  [./C_Fe3O4_form]
    type = VariableTimeIntegrationAux
    variable_to_integrate = R_Fe3O4_form
    variable = C_Fe3O4
  [../]
  [./C_SiO2_form]
    type = VariableTimeIntegrationAux
    variable_to_integrate = R_SiO2_form
    variable = C_SiO2
  [../]
  [./C_FeCr2O4_form]
    type = VariableTimeIntegrationAux
    variable_to_integrate = R_FeCr2O4_form
    variable = C_FeCr2O4
  [../]
  [./C_Fe_consume]
    type = VariableTimeIntegrationAux
    variable_to_integrate = R_Fe_consume
    variable = C_Fe_consume
  [../]
  [./C_Cr_consume]
    type = VariableTimeIntegrationAux
    variable_to_integrate = R_Cr_consume
    variable = C_Cr_consume
  [../]
  [./C_Si_consume]
    type = VariableTimeIntegrationAux
    variable_to_integrate = R_Si_consume
    variable = C_Si_consume
  [../]
  [./C_Fe_update]
    type = ParsedAux
    variable = C_Fe
    coupled_variables = 'C_Fe C_Fe_consume'
    expression = 'if(C_Fe - C_Fe_consume > 0.0, C_Fe - C_Fe_consume, 0.0)'
  [../]
  [./C_Cr_update]
    type = ParsedAux
    variable = C_Cr
    coupled_variables = 'C_Cr C_Cr_consume'
    expression = 'if(C_Cr - C_Cr_consume > 0.0, C_Cr - C_Cr_consume, 0.0)'
  [../]
  [./C_Si_update]
    type = ParsedAux
    variable = C_Si
    coupled_variables = 'C_Si C_Si_consume'
    expression = 'if(C_Si - C_Si_consume > 0.0, C_Si - C_Si_consume, 0.0)'
  [../]
[]

[Variables]
  [C_ox]
    order = FIRST
    family = LAGRANGE
    initial_condition = 0.0
  []
[]

[Kernels]
  [C_Ox_dot]
    type = ADTimeDerivative
    variable = C_ox
  []
  [C_Ox_diffuse]
    type = ADOxyDiffusion
    variable = C_ox
    eff_diff_coef_pp = eff_diff_coef
  []
  [C_Ox_drift]
    type = ADOxyDrift
    variable = C_ox
    eff_diff_coef_pp = eff_diff_coef
    #Vatom = 2.703E-30  # Volume per atom
    #T = 300          # Temperature
    grain_boundary_normal_stress = grainBoundaryNormalStress
  []
  [C_ox_consumption]
    type = ADMatBodyForce
    variable = C_ox
    material_property = 'consump_rate_O'
  []
[]

[ICs]
  [C_Cr2O3_initial]
    type = ConstantIC
    variable = C_Cr2O3
    value = 0.000001
  []
[]

[BCs]
  [O_Source]
    type = DirichletBC
    variable = C_ox
    boundary = 'source'
    value = 1
  []
  [O_Sink]
    type = ADDriftDiffusionFluxBC
    variable = C_ox
    eff_diff_coef_pp = eff_diff_coef
    grain_boundary_normal_stress = grainBoundaryNormalStress
    boundary = 'sink'
  []
[]

[Materials]
  [oxidation_rates]
    type = multiCompOxidationRates
    oxide_phases = 'Cr2O3 Fe3O4 FeCr2O4 SiO2'
    oxidation_rate_coeffs = '6E-4 5E-5 0.0 7E-4'
    oxide_elements = 'O Fe Cr Si'
    stoichometric_coeffs = '3.0 0.0 2.0 0.0; 4.0 3.0 0.0 0.0; 4.0 1.0 2.0 0.0; 2.0 0.0 0.0 1.0' 
    element_concs = 'C_ox C_Fe C_Cr C_Si'
  []
[]

[Postprocessors]
  [C_Cr2O3_avg]
    type = ElementAverageValue  
    variable = C_Cr2O3
  []
  [C_Fe3O4_avg]
    type = ElementAverageValue  
    variable = C_Fe3O4
  []
  [C_SiO2_avg]
    type = ElementAverageValue  
    variable = C_SiO2
  []
  [C_FeCr2O4_avg]
    type = ElementAverageValue  
    variable = C_FeCr2O4
  []
  [eff_diff_coef]
    type = ParsedPostprocessor
    expression = '(D_Cr2O3 * C_Cr2O3 + D_Fe3O4 * C_Fe3O4 + D_SiO2 * C_SiO2 + D_FeCr2O4 * C_FeCr2O4) / (C_Cr2O3 + C_Fe3O4 + C_SiO2 + C_FeCr2O4)'
    pp_names = 'C_Cr2O3_avg C_Fe3O4_avg C_SiO2_avg C_FeCr2O4_avg'
    pp_symbols = 'C_Cr2O3 C_Fe3O4 C_SiO2 C_FeCr2O4'
    constant_names = 'D_Cr2O3 D_Fe3O4 D_SiO2 D_FeCr2O4'
    constant_expressions = '2E-6 5E-4 5E-2 0.0'
  []
[]

[Executioner]
  type = Transient
  solve_type = NEWTON
  start_time = 0.0
  end_time = 1.0
  dt = 0.025
  nl_abs_tol = 1e-8
  nl_rel_tol = 1e-8
[]

[Outputs]
  execute_on = 'timestep_end'
  exodus = true
[]
