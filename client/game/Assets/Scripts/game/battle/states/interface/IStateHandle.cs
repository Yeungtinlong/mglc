public interface IStateHandle
{
    public void doEnter();
    public void doUpdate(int dt);
    public void doExit();
    public void doDispose();
}