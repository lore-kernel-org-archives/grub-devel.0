Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VfZ9h-0003aX-TI
	for mharc-grub-devel@gnu.org; Sun, 10 Nov 2013 12:50:38 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36170)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VfZ9a-0003Xc-4B
	for grub-devel@gnu.org; Sun, 10 Nov 2013 12:50:35 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VfZ9U-0002QB-Dq
	for grub-devel@gnu.org; Sun, 10 Nov 2013 12:50:30 -0500
Received: from mail-qe0-x231.google.com ([2607:f8b0:400d:c02::231]:39673)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VfZ9U-0002P3-8L
	for grub-devel@gnu.org; Sun, 10 Nov 2013 12:50:24 -0500
Received: by mail-qe0-f49.google.com with SMTP id a11so3669896qen.8
	for <grub-devel@gnu.org>; Sun, 10 Nov 2013 09:50:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=mime-version:reply-to:sender:date:message-id:subject:from:to
	:content-type; bh=UdLy0aPUa+jbA1oOXeh1PoJz3FGAg2+d48uihtsTOfw=;
	b=F2mrmpfNlFDtWgUk3PFxA3NPpG7teCTU0T9ouuh05Au/0vvyw+tswtjFBLILU5PkPV
	ft8yZqIVtu3dGxe8EAOIEPG3Z6+B8F1xRFnwRL3ZD/XZp+TNUmhA0ZlRxKTsDUfrhQXl
	f+TMP56oGUej0Ge1fykXZjgBJwpQ3pLnhggvE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:reply-to:sender:date:message-id
	:subject:from:to:content-type;
	bh=UdLy0aPUa+jbA1oOXeh1PoJz3FGAg2+d48uihtsTOfw=;
	b=gU0nShRc3/nXJqG/cUndTCziUxck/ptir+qImw+kR4S9QYMDPTZZ81T2Dx4lghRIxn
	ygzJ0ODXzit8AajO1NtjIC1TJjSg3eCUBw8kmEff4Ob7YH/kfvG1yZ1LM0Q4Www775a8
	rpqg/xK5+QUKemIDT2f3H7oRP8cNBQSZ/2KnJqb/wJQp4LstesWFd2uh+XIy3otjkLeQ
	qobo3/MFb69BULzJSZMkMfYG2jBcYuvIipQ4Sxr3eur2nej91VsvwoswRe8z5Ncem2lR
	C/AQcGX8bU2i1cgNidN21DJsu+UIN+lVak/aV8jhcmArJLJM7X1oORPB1lxXh9qp0+Wx
	lH+w==
X-Gm-Message-State: ALoCoQmuXW1FPEyn8PEOw9KZ2s9baSDOY/2IwLcsaQut9stNEKVHLa1cSpTYM7UMwZrHYTleLCkd
MIME-Version: 1.0
X-Received: by 10.49.12.111 with SMTP id x15mr40779851qeb.14.1384105822771;
	Sun, 10 Nov 2013 09:50:22 -0800 (PST)
Sender: rsb@berentweb.com
Received: by 10.224.122.19 with HTTP; Sun, 10 Nov 2013 09:50:22 -0800 (PST)
X-Originating-IP: [94.123.97.49]
Date: Sun, 10 Nov 2013 19:50:22 +0200
X-Google-Sender-Auth: PPoQdDgUZUIAAg0JlqijPakgszU
Message-ID: <CAPSTsksnEsjLfhjzT1+mXhFmwc4DpiAEQq4eg6Aiyxevfdua_A@mail.gmail.com>
Subject: Re: grub2 boot root-on-zfs errors
From: Beeblebrox <zaphod@berentweb.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c02::231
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
X-List-Received-Date: Sun, 10 Nov 2013 17:50:36 -0000

@ Vladimir:
>> This is not quite what I asked. Please attach your config.log
Apologies, I did not see that request.

Anyway, I ran per your suggestion:
$ ./autogen.sh --disable-werror --target i386-freebsd
$ ./configure --disable-werror --target i386-freebsd
$ gmake

Compile completed cleanly, and no install errors. I forgot to set
USE_GCC=4.6 in the gmake line, and grub was compiled with clang, as
far as I could tell - thought you might find that interesting.

I am at commit 9612ebc00ef5f186e9084b60ceeb1606d34f1d23
Date:   Sat Nov 9 21:29:11 2013 +0100

Will advise results of testing.

Thanks and Regards.

