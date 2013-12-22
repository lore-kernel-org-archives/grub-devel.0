Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VujTd-00049J-NY
	for mharc-grub-devel@gnu.org; Sun, 22 Dec 2013 08:53:53 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51308)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bensberg@justemail.net>) id 1VufB7-0001Ml-9u
	for grub-devel@gnu.org; Sun, 22 Dec 2013 04:18:33 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bensberg@justemail.net>) id 1VufB0-0003J3-Sm
	for grub-devel@gnu.org; Sun, 22 Dec 2013 04:18:29 -0500
Received: from out3-smtp.messagingengine.com ([66.111.4.27]:39308)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bensberg@justemail.net>) id 1VufB0-0003IL-Kx
	for grub-devel@gnu.org; Sun, 22 Dec 2013 04:18:22 -0500
Received: from compute5.internal (compute5.nyi.mail.srv.osa [10.202.2.45])
	by gateway1.nyi.mail.srv.osa (Postfix) with ESMTP id 63FEE20617;
	Sun, 22 Dec 2013 04:18:22 -0500 (EST)
Received: from web6 ([10.202.2.216])
	by compute5.internal (MEProxy); Sun, 22 Dec 2013 04:18:22 -0500
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed/relaxed; d=justemail.net; h=
	message-id:from:to:cc:mime-version:content-transfer-encoding
	:content-type:in-reply-to:references:subject:date; s=mesmtp; bh=
	ZnA4gVTcvkWU8zUr74qgBrkoY4Q=; b=hDCI507aE/NKawk6YBEZSCe2NS3QDeuZ
	TTFcgIeRhxbuZ4ItovIkuWarXBhjQsp098tLxSB8aS5JNlFJbSjqMhLC3s8+J4g+
	jN1hwFhvtKaUvDPADa3NfxUD7DavzT7OX34T/5CbZMGe07/IVG0qs0+k0Ym/P1Uh
	xUQa0LmFZaU=
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed/relaxed; d=
	messagingengine.com; h=message-id:from:to:cc:mime-version
	:content-transfer-encoding:content-type:in-reply-to:references
	:subject:date; s=smtpout; bh=ZnA4gVTcvkWU8zUr74qgBrkoY4Q=; b=Pze
	2orF6Tc8i/LtNr68ltYJLYMhHgJmDtH07saxyJqpb3xUHRjrl6ZIk92RchveObT2
	NWTfTHsH9UiqiXx5Us/nsx3MhZn54hgH/Y7r8cZTXSE1slmUHF9mTZl8hjowZZft
	7NVVBN1yRxISLhQhszYd+jVWugx7HEjVAfvErreA=
Received: by web6.nyi.mail.srv.osa (Postfix, from userid 99)
	id 3FBC62CA3CA; Sun, 22 Dec 2013 04:18:22 -0500 (EST)
Message-Id: <1387703902.20556.62526541.60D1FDDC@webmail.messagingengine.com>
X-Sasl-Enc: 02omeTIrLfViXaiHrihvulHHquv8qpDxE/BB0JInN3ln 1387703902
From: Benno Schulenberg <bensberg@justemail.net>
To: Andrey Borzenkov <arvidjaar@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Type: text/plain
X-Mailer: MessagingEngine.com Webmail Interface - html
In-Reply-To: <1387688151.918.19.camel@opensuse.site>
References: <mailman.145169.1387663970.10747.bug-grub@gnu.org>
	<1387665282.17387.62428913.56FD8AA4@webmail.messagingengine.com>
	<52B62A82.1010500@gmail.com> <1387688151.918.19.camel@opensuse.site>
Subject: Re: please attempt to minimize string changes
Date: Sun, 22 Dec 2013 10:18:22 +0100
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 66.111.4.27
X-Mailman-Approved-At: Sun, 22 Dec 2013 08:53:52 -0500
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
X-List-Received-Date: Sun, 22 Dec 2013 09:18:33 -0000


On Sun, Dec 22, 2013, at 5:55, Andrey Borzenkov wrote:
> Will below patch help? It also removes trailing dot on the first
> paragraph which was not present before.

Thanks, the patch looks good.  Except that the trailing dot needs
to be there: it is a doc string and should end in a period.  The
addition of the dot was an improvement.  :)

The general rule is: when the string starts with a capitalized word,
it wants to be a full sentence and should end in a period.  When the
message starts with a lowercase letter, don't use a period anywhere
in the message; when you need a second sentence, use a semicolon.

> I usually use [TERMINAL ...] (with extra spaces). I find it established
> enough practice at least in UNIX manuals.

Indeed.  Although in most of the man pages I've looked at just now
(df, ls, grep, sed, swapon, gawk), only gawk uses a space before the
dots.  But whatever you choose, please make it consistent across
grub -- I've seen at least one instance without a space before the
dots in grub's messages.

Regards,

Benno

-- 
http://www.fastmail.fm - mmm... Fastmail...


