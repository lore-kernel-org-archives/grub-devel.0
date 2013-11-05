Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VddB9-0005VD-KV
	for mharc-grub-devel@gnu.org; Tue, 05 Nov 2013 04:44:07 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56917)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VddB1-0005Sj-Hh
	for grub-devel@gnu.org; Tue, 05 Nov 2013 04:44:06 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VddAu-00072C-Rb
	for grub-devel@gnu.org; Tue, 05 Nov 2013 04:43:59 -0500
Received: from mail-qa0-x22c.google.com ([2607:f8b0:400d:c00::22c]:58134)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VddAu-000724-Mv
	for grub-devel@gnu.org; Tue, 05 Nov 2013 04:43:52 -0500
Received: by mail-qa0-f44.google.com with SMTP id f11so912960qae.10
	for <grub-devel@gnu.org>; Tue, 05 Nov 2013 01:43:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=mime-version:reply-to:sender:in-reply-to:references:date:message-id
	:subject:from:to:cc:content-type;
	bh=EonmgIRtWG9/3gjS0KxVBbYRaSmGcjf/I3LoPxd+4wQ=;
	b=hfXZWI8fOiGXJZMgZbFoo7W/sddWidNvWbgDApb2OJfX1OgF5U0R9dWS1mga07KTO0
	quJkXZHOY7lrWBWubDKwQFdBxsvV75MpMhbosJKnEC+U4fpTSlhWmZ7vHJJ/LOHBjHT2
	T27xUFZfyxbg6U+3foAKNhKgEx6cX3mNtnAzA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:reply-to:sender:in-reply-to
	:references:date:message-id:subject:from:to:cc:content-type;
	bh=EonmgIRtWG9/3gjS0KxVBbYRaSmGcjf/I3LoPxd+4wQ=;
	b=FI/m6WwrHAL9dndkvB513HSFjj0PjGGjlc0h2RdmVaHZiFWn2MZV50LCBVRbc3cWXe
	9v88AXqYflNBfwiH34Cu5Xr3fmV6njd7+ZhPT+2YxHBGEVlAqKQLnyBKXvl/9cC2SeFj
	kTOaJ1/d3MsJLGlmhZJTd+Pu5DdlS0KQmHyzD6tYb1Y9o2enB74+kUGLUg18c2cLYpVQ
	VggEZ9sEbN4QK9MJ0TPaG0xnS1NMEkdkoxlR+q/51K+lKXraj+EV9BagXhB3NXG8Yvkc
	tn8cUIepPDbZK8cHefQpm4oauSC7blHYSlIfxbqIyJihJTarA7jAzSwkF9mBLS/e54d4
	hJVQ==
X-Gm-Message-State: ALoCoQlPXPgqwzHxrvO9jSU0L9X3tXsKD5FS8vGB44DoAq8Y8MLg0HCQoik6gyIfp5CKPfxxtdac
MIME-Version: 1.0
X-Received: by 10.49.71.131 with SMTP id v3mr8677277qeu.85.1383644632020; Tue,
	05 Nov 2013 01:43:52 -0800 (PST)
Sender: rsb@berentweb.com
Received: by 10.224.42.79 with HTTP; Tue, 5 Nov 2013 01:43:51 -0800 (PST)
X-Originating-IP: [83.66.220.16]
In-Reply-To: <CAPSTskvVoS9h+iD=riJfmOWsZdKw9Y0cx-4UO4ubKKy=X0a4mg@mail.gmail.com>
References: <CAPSTskv1k5OUY3kAP4afLk6srz6p4EayPhbb_n_JrxaTUrv_Sg@mail.gmail.com>
	<CAPSTskvVoS9h+iD=riJfmOWsZdKw9Y0cx-4UO4ubKKy=X0a4mg@mail.gmail.com>
Date: Tue, 5 Nov 2013 11:43:51 +0200
X-Google-Sender-Auth: suRbSj-1AkXH4Pt7XU8gO1yussc
Message-ID: <CAPSTsktsH6STCjmf+ALUZJydk7yhoSMnLjV2A-5tfPwWns5MRg@mail.gmail.com>
Subject: Re: grub2 boot root-on-zfs errors
From: Beeblebrox <zaphod@berentweb.com>
To: Andrey Borzenkov <arvidjaar@gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c00::22c
Cc: The development of GNU GRUB <grub-devel@gnu.org>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 05 Nov 2013 09:44:06 -0000

>> Unrelated. float and double poisoning is OS-independent.

Thank you - I really appreciate that information.
Is there anything you would like me to do re
Supported emulations: elf_x86_64_fbsd elf_i386_fbsd
Or will you be pushing a code revision into trunk?
Regards.

