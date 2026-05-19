import { CanActivateFn, Router } from "@angular/router";
import { inject } from "@angular/core";
import { AuthService } from "./auth.service";

/** Guards routes that only farmers can access */
export const farmerGuard: CanActivateFn = () => {
  const router = inject(Router);
  const auth = inject(AuthService);

  if (!auth.isAuthenticated()) {
    router.navigate(["/login"]);
    return false;
  }

  if (!auth.isFarmer()) {
    // Admin trying to access farmer page → send to admin dashboard
    router.navigate(["/admindashboard"]);
    return false;
  }

  return true;
};
