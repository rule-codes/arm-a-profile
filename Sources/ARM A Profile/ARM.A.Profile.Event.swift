extension ARM.A.Profile {

    public enum Event {}
}

extension ARM.A.Profile.Event {

    public static var wait: Wait { Wait() }

    public static var send: Send { Send() }
}
