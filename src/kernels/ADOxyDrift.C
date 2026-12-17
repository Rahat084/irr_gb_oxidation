//* This file is part of the MOOSE framework
//* https://mooseframework.inl.gov
//*
//* All rights reserved, see COPYRIGHT for full restrictions
//* https://github.com/idaholab/moose/blob/master/COPYRIGHT
//*
//* Licensed under LGPL 2.1, please see LICENSE for details
//* https://www.gnu.org/licenses/lgpl-2.1.html

#include "ADOxyDrift.h"

registerMooseObject("irr_gb_oxidationApp", ADOxyDrift);

InputParameters
ADOxyDrift::validParams()
{
  auto params = ADKernelGrad::validParams();
  params.addClassDescription("Same as `Diffusion` in terms of physics/residual, but the Jacobian "
                             "is computed using forward automatic differentiation");
  params.addParam<PostprocessorName>("eff_diff_coef_pp", "effective diffusivity based on effective-medium mixture of oxide phases");
  params.addParam<Real>("Vatom",9.9E-30, "Volume per atom in m3");
  params.addParam<Real>("T",300 , "Temperature");
  params.addParam<Real>("k",1.380649E-23, "Boltzmann Constant m2kgs-2K-1");
  params.addRequiredCoupledVar("grain_boundary_normal_stress",  "Normal Component of the grain boundary Stress");
  return params;
}

ADOxyDrift::ADOxyDrift(const InputParameters & parameters) : ADKernelGrad(parameters),  
        _diff_coef(getPostprocessorValue("eff_diff_coef_pp")),
	_Vatom(getParam<Real>("Vatom")),
	_k(getParam<Real>("k")),
	_T(getParam<Real>("T")),
	_gbNormalStressGradient(coupledGradient("grain_boundary_normal_stress"))
{}

ADRealVectorValue
ADOxyDrift::precomputeQpResidual()
{
  return -_diff_coef * (_Vatom / (_k * _T)) * _u[_qp] * _gbNormalStressGradient[_qp];
}
