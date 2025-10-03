public interface State {
    public void insertMoney();
    public void selectProduct();
    public void dispenseProduct();
    public void refillProduct();
}
//the concrete states


public class ReadyToServe implements State {
    private VendingMachine vendingMachine;

    public ReadyToServe(VendingMachine vendingMachine) {
        this.vendingMachine = vendingMachine;
    }

    @Override
    public void insertMoney() {
        // Transition to waiting for product selection state
        System.out.println("Money inserted. Please select a product.");
        vendingMachine.setState(vendingMachine.getWaitingForProductSelectionState());
    }

    
}

public class WaitingForProductSelection implements State {
    private VendingMachine vendingMachine;

    public WaitingForProductSelection(VendingMachine vendingMachine) {
        this.vendingMachine = vendingMachine;
    }

    @Override
    public void selectProduct() {
        // Transition to processing payment state
        System.out.println("Product selected. Processing payment...");
        vendingMachine.setState(vendingMachine.getProcessingPaymentState());
    }

   
}

//VendingMachine class


public class VendingMachine {
    private State readyToServeState;
    private State waitingForProductSelectionState;
    private State processingPaymentState;
    private State outOfStockState;
    private State currentState;

    public VendingMachine() {
        readyToServeState = new ReadyToServe(this);
        waitingForProductSelectionState = new WaitingForProductSelection(this);
        processingPaymentState = new ProcessingPayment(this);
        outOfStockState = new OutOfStock(this);

        currentState = readyToServeState;
    }

    public void insertMoney() {
        currentState.insertMoney();
    }

    public void selectProduct() {
        currentState.selectProduct();
    }

    public void dispenseProduct() {
        currentState.dispenseProduct();
    }

    public void refillProduct() {
        currentState.refillProduct();
    }

    // Getters and setters for states...
}