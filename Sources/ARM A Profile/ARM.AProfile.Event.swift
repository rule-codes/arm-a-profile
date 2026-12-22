extension ARM.AProfile {

    public enum Event {}
}

extension ARM.AProfile.Event {

    public static var wait: Wait { Wait() }

    public static var send: Send { Send() }
}
