import { toast } from "sonner"

export function showSuccessToast(description: string): void {
  toast.success("Success!", {
    description,
  })
}

export function showErrorToast(description: string): void {
  toast.error("Something went wrong!", {
    description,
  })
}

export function useCustomToast(): {
  showSuccessToast: (description: string) => void
  showErrorToast: (description: string) => void
} {
  return { showSuccessToast, showErrorToast }
}

export default useCustomToast
