//* This file is part of the MOOSE framework
//* https://mooseframework.inl.gov
//*
//* All rights reserved, see COPYRIGHT for full restrictions
//* https://github.com/idaholab/moose/blob/master/COPYRIGHT
//*
//* Licensed under LGPL 2.1, please see LICENSE for details
//* https://www.gnu.org/licenses/lgpl-2.1.html

#include "ADDriftDiffusionFluxBC.h"

registerMooseObject("irr_gb_oxidationApp", ADDriftDiffusionFluxBC);

InputParameters
ADDriftDiffusionFluxBC::validParams()
{
  InputParameters params = ADIntegratedBC::validParams();
  params.addClassDescription(
      "Computes a boundary residual contribution consistent with the Diffusion Kernel. "
      "Does not impose a boundary condition; instead computes the boundary "
      "contribution corresponding to the current value of grad(u) and accumulates "
      "it in the residual vector.");
  params.addParam<PostprocessorName>("eff_diff_coef_pp", "effective diffusivity based on effective-medium mixture of oxide phases");
  params.addParam<Real>("Vatom",9.9E-30, "Volume per atom in m3");
  params.addParam<Real>("T",300, "Temperature");
  params.addParam<Real>("k",1.380649E-23, "Boltzmann Constant m2kgs-2K-1");
  params.addCoupledVar("grain_boundary_normal_stress", 0.0, "Normal Component of the grain boundary Stress");
  return params;
}

ADDriftDiffusionFluxBC::ADDriftDiffusionFluxBC(const InputParameters & parameters) : 
    ADIntegratedBC(parameters),
    _diff_coef(getPostprocessorValue("eff_diff_coef_pp")),
    _Vatom(getParam<Real>("Vatom")),
    _k(getParam<Real>("k")),
    _T(getParam<Real>("T")),
    _gbNormalStressGradient(coupledGradient("grain_boundary_normal_stress"))
{}

ADReal
ADDriftDiffusionFluxBC::computeQpResidual()
{
    // Outward flux (-J.n) is treated as a positive residual contribution
  return  -_diff_coef *_normals[_qp] * _test[_i][_qp] * (-_grad_u[_qp]   + _Vatom/(_k * _T) * _u[_qp] * _gbNormalStressGradient[_qp]);
}

