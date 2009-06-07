Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MDPNW-0002Hz-6v
	for mharc-grub-devel@gnu.org; Sun, 07 Jun 2009 16:54:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MDPNU-0002HI-TQ
	for grub-devel@gnu.org; Sun, 07 Jun 2009 16:54:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MDPNQ-0002Gb-AP
	for grub-devel@gnu.org; Sun, 07 Jun 2009 16:54:04 -0400
Received: from [199.232.76.173] (port=42424 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MDPNQ-0002GY-6i
	for grub-devel@gnu.org; Sun, 07 Jun 2009 16:54:00 -0400
Received: from mail-ew0-f210.google.com ([209.85.219.210]:45499)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <oliver.henshaw@gmail.com>) id 1MDPNP-0002ej-PQ
	for grub-devel@gnu.org; Sun, 07 Jun 2009 16:54:00 -0400
Received: by ewy6 with SMTP id 6so5653667ewy.42
	for <grub-devel@gnu.org>; Sun, 07 Jun 2009 13:53:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=CN72VAMsQER6+MRRGMWncLI6++E+W0Mf5PQJSIhx8lc=;
	b=dvKg0JejMXqGMogSdRAMb3xO9K1Yqcyod+Tr1ukJjJdd5fUSCwh/1jpymFZKr6q7Nc
	ClA/Du+U8r4SjTY/ATfRW9Y6LP1y9RwfyeMdzQuo0RqMfNeoQb2rvPejUGslNTbaqvDf
	uyG1OujPyiKHRqWMTWtlUyg3iG83LWlIRD5Lg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=g6tTr/+wXHCEUKdi9VzFWZvfP/oWE2RCeZpIquSsZZPB/6zExTvuz1VRYRMY5ZJ4HH
	i7wZDoKdZdhpMy3IHWhD/yxfBSWH0HWNQ1ovZAKAlzSMQdD/26HkNrMNIKT7qsfNTnYJ
	FCG0vsbaEnYTxovK8sJLuhGpo8aDrXbRXqKOc=
MIME-Version: 1.0
Received: by 10.216.72.209 with SMTP id t59mr2116585wed.27.1244408038268; Sun, 
	07 Jun 2009 13:53:58 -0700 (PDT)
In-Reply-To: <6d6c12960906071204o52b3fec1o73667f2d5f3bf83e@mail.gmail.com>
References: <6d6c12960906071204o52b3fec1o73667f2d5f3bf83e@mail.gmail.com>
Date: Sun, 7 Jun 2009 21:53:58 +0100
Message-ID: <6d6c12960906071353i79789be5q178daa17b9a2cd@mail.gmail.com>
From: Oliver Henshaw <oliver.henshaw@gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: insmod ohci fails to register usb ports
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 07 Jun 2009 20:54:05 -0000

2009/6/7 Oliver Henshaw <oliver.henshaw@gmail.com>:
> Even with the fixes mentioned previously, grub fails with an OHCI
> controller (NEC ohci/ehci chipset on a PCI card). It seems to successfully initialise the
> controller, but fails to enumerate the ports. The same output is seen with a mouse
> attached as with no devices attached.

I forgot to mention what I've tried so far.
* I read the Host Controller initialisation part of the OHCI spec and
checked whether the controller is initially under SMI or BIOS control
- but it's not.
* I then took a look at the freebsd[1] usb controller drivers and
tried out the quirks and workarounds they use - but they didn't make
any difference.

What I haven't done is put any effort into figuring out what more
needs to be done to make sure all queue-related registers are
correctly set. It doesn't look like everything suggested in the OHCI
spec is implemented. Also, it looks like the freebsd driver does still
more than the spec recommends.


Oliver

[1] For some reason, the usb drivers in FreeBSD 7 are still
BSD+Advertising license. Luckily, the drivers in svn head are not.


