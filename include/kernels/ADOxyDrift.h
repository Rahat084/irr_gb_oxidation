//* This file is part of the MOOSE framework
//* https://mooseframework.inl.gov
//*
//* All rights reserved, see COPYRIGHT for full restrictions
//* https://github.com/idaholab/moose/blob/master/COPYRIGHT
//*
//* Licensed under LGPL 2.1, please see LICENSE for details
//* https://www.gnu.org/licenses/lgpl-2.1.html

#pragma once

#include "ADKernelGrad.h"

/**
 * Define the Kernel for a convection operator that looks like:
 *
 * (V . grad(u), test)
 *
 * where V is a given constant velocity field.
 */
class ADOxyDrift : public ADKernelGrad
{
public:
  /**
   * This is the constructor declaration.  This class takes a
   * string and a InputParameters object, just like other
   * Kernel-derived classes.
   */

  ADOxyDrift(const InputParameters & parameters);

  /**
   * validParams returns the parameters that this Kernel accepts / needs
   * The actual body of the function MUST be in the .C file.
   */
  static InputParameters validParams();

protected:

  virtual ADRealVectorValue precomputeQpResidual() override;

private:
  /**
   * A vector object for storing the velocity.  Convenient for
   * computing dot products.
   */
  //RealVectorValue _velocity;
  const PostprocessorValue & _diff_coef;
  const Real _Vatom;
  const Real _k;
  const Real _T;
  const VariableGradient& _gbNormalStressGradient;
};
