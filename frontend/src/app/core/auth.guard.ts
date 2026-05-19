import { CanActivateFn, Router } from '@angular/router';
import { inject } from '@angular/core';
import { AuthService } from './auth.service';

/**
 * Base authentication guard.
 * Checks that a JWT token exists in localStorage.
 * Role-specific routing is handled by adminGuard and farmerGuard.
 * After login, the login component handles role-based redirect.
 */
export const authGuard: CanActivateFn = () => {
  const router = inject(Router);
  const auth = inject(AuthService);

  if (!auth.isAuthenticated()) {
    localStorage.clear(); // Clear any stale partial data
    router.navigate(['/login']);
    return false;
  }

  return true;
};
