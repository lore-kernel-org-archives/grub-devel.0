Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VujTd-00049w-Tx
	for mharc-grub-devel@gnu.org; Sun, 22 Dec 2013 08:53:53 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52642)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bensberg@justemail.net>) id 1VufLM-0003Kc-Of
	for grub-devel@gnu.org; Sun, 22 Dec 2013 04:29:09 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bensberg@justemail.net>) id 1VufLI-0005nV-AO
	for grub-devel@gnu.org; Sun, 22 Dec 2013 04:29:04 -0500
Received: from out3-smtp.messagingengine.com ([66.111.4.27]:33966)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bensberg@justemail.net>) id 1VufLI-0005nQ-1g
	for grub-devel@gnu.org; Sun, 22 Dec 2013 04:29:00 -0500
Received: from compute2.internal (compute2.nyi.mail.srv.osa [10.202.2.42])
	by gateway1.nyi.mail.srv.osa (Postfix) with ESMTP id 0520E21F33;
	Sun, 22 Dec 2013 04:28:58 -0500 (EST)
Received: from web6 ([10.202.2.216])
	by compute2.internal (MEProxy); Sun, 22 Dec 2013 04:28:59 -0500
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed/relaxed; d=justemail.net; h=
	message-id:from:to:cc:mime-version:content-transfer-encoding
	:content-type:in-reply-to:references:subject:date; s=mesmtp; bh=
	R0drVE7RO3LUF6ffliKP8jbmQAE=; b=x/VdfNidizFasQ9O9pyN1JFKv5VY2r0/
	lSXyjz54jy8uINcbCmvVUnqW+BbyjgsIm8dSriDs5XZ9HUOcn2JexMH+/d+ffous
	s9SOsq6KrCvxyBBXMNPo8v1q6DRxmJUrmEh9a5yVyGWLnpyD2MmqZVTHfHB6dxwD
	Il4mPSTfzvg=
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed/relaxed; d=
	messagingengine.com; h=message-id:from:to:cc:mime-version
	:content-transfer-encoding:content-type:in-reply-to:references
	:subject:date; s=smtpout; bh=R0drVE7RO3LUF6ffliKP8jbmQAE=; b=ble
	xXkgOs+sLpkP1FNjgV2IzeSOlT/IIFwOO3r30985acuD88sLwULLxFzU53BX+I/J
	C9ff7C5bIff524kbQAKqe22RoIYcWiJIFdPAhglhpstSbIcGmYw9EqD3shedHDrV
	0L9FM0vpgm54xA1mPEB/Z84tcjTBDdMMhH2XK7p0=
Received: by web6.nyi.mail.srv.osa (Postfix, from userid 99)
	id 356C82CA3EF; Sun, 22 Dec 2013 04:28:58 -0500 (EST)
Message-Id: <1387704538.23047.62528545.5BC13083@webmail.messagingengine.com>
X-Sasl-Enc: 2iqIUwZ2WA8tiwcBQ7GKFDgWjaQyrAujy+l+5x5VsNJQ 1387704538
From: Benno Schulenberg <bensberg@justemail.net>
To: =?UTF-8?Q?Vladimir=20'=CF=86-coder/phcoder'=20Serbinenko?=
	<phcoder@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="UTF-8"
X-Mailer: MessagingEngine.com Webmail Interface - html
In-Reply-To: <52B62A82.1010500@gmail.com>
References: <mailman.145169.1387663970.10747.bug-grub@gnu.org>
	<1387665282.17387.62428913.56FD8AA4@webmail.messagingengine.com>
	<52B62A82.1010500@gmail.com>
Subject: Re: please attempt to minimize string changes
Date: Sun, 22 Dec 2013 10:28:58 +0100
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 66.111.4.27
X-Mailman-Approved-At: Sun, 22 Dec 2013 08:53:52 -0500
Cc: The development of GRUB 2 <grub-devel@gnu.org>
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
X-List-Received-Date: Sun, 22 Dec 2013 09:29:09 -0000


On Sun, Dec 22, 2013, at 0:55, Vladimir '=CF=86-coder/phcoder' Serbinenko w=
rote:
> Hello, currently bug-grub is subscriber-only list. I'll think of how to
> change this. Probably it will be changed to moderated or the mail for
> msgid bugs will be changed to another ML (the one I currently
> redirecting you to).

Thanks.  Yes, the devel list would be good, I think.

> > By the way, in grub-core/commands/terminal.c, couldn't
> >   "[--append|--remove] [TERMINAL1] [TERMINAL2] ..."
> > simply be:
> >   "[--append|--remove] [TERMINAL...]"?
>=20
> I find second less clear since it's more difficult to guess that the
> "..." stands for ("[TERMINAL3]",...)

As Andrey pointed out, it is the standard way in Unix manuals,
the dots meaning: "as many more of the preceding as you want".

And the dots are used that way in many other places in grub, and
therefore seeing "[TERMINAL1] [TERMINAL2] ..." confuses me
-- do I have to provdide two terminals? no, the first is optional,
ehm, and the second too, ehm, so why are two mentioned?

> When proofreading Ukrainian and French translations we've found a number
> of unclear msgids. I'll make beta2 tomorrow to reflect those changes.

Okay, thanks.

Regards,

Benno

--=20
http://www.fastmail.fm - The professional email service


