# Sandbox Test Account - AFT Account Request
# Created for testing AFT account provisioning

module "sandbox_test" {
  source = "./modules/aft-account-request"

  control_tower_parameters = {
    AccountEmail              = "ghogashr+sandboxtest-acc-aft-mgmt@amazon.com"  # UPDATE: Use unique email
    AccountName               = "sandbox-test"
    ManagedOrganizationalUnit = "Ignored"
    SSOUserEmail              = "ghogashr+sandboxtest-acc-aft-mgmt@amazon.com"    # UPDATE: Your SSO email
    SSOUserFirstName          = "Admin"
    SSOUserLastName           = "User"
  }

  account_tags = {
    Environment = "sandbox"
    Purpose     = "testing"
    ManagedBy   = "AFT"
    CostCenter  = "testing"
  }

  change_management_parameters = {
    change_requested_by = "Platform Team"
    change_reason       = "Testing AFT account provisioning"
  }

  custom_fields = {
    team = "platform"
  }

  account_customizations_name = "sandbox-test"
}
