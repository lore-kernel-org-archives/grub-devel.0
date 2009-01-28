Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LSDUP-00046g-PC
	for mharc-grub-devel@gnu.org; Wed, 28 Jan 2009 11:42:09 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LSDUO-00045M-20
	for grub-devel@gnu.org; Wed, 28 Jan 2009 11:42:08 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LSDUL-00043v-Ks
	for grub-devel@gnu.org; Wed, 28 Jan 2009 11:42:07 -0500
Received: from [199.232.76.173] (port=38404 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LSDUL-00043q-Bj
	for grub-devel@gnu.org; Wed, 28 Jan 2009 11:42:05 -0500
Received: from mail-ew0-f20.google.com ([209.85.219.20]:64604)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <florian.idelberger@gmail.com>) id 1LSDUK-00086P-9c
	for grub-devel@gnu.org; Wed, 28 Jan 2009 11:42:05 -0500
Received: by ewy13 with SMTP id 13so3252967ewy.18
	for <grub-devel@gnu.org>; Wed, 28 Jan 2009 08:42:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=KKN2cKKHRorIEW7wMyY1hYQ2FnYY1pEdL4ogyxW8Xh4=;
	b=fqEDKlASBSh8ZI+tUG0QmnRyXSpP5jT6JGtNhWAfwxY4iHz7lMw9Z6T+bwHnmPdXXu
	IFzBwlK50AXJpodaDFYh0UY79DwGCndwTkTPKll03hD/l3Gq+AHTCUH5LGWh4NJwmFnq
	EAbsOj/IgrG7N1OsMEJfmDYKPVGUm0sNEOHJU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:date:x-google-sender-auth:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	b=dwYeaoqjf8SF+KXpj89Tay0rbXW2t7Ad1OhNF1LnPnq46FTZEhWi4rXClrIT6XtKS7
	ov3AZkdWhcCGTVvSYcF2uILGw5PnTip4XvzN0wO9cWZtmATAx4ViW5r6lAfoycFU33/0
	Rn5+WAmyNAiavSt5/C39rOrAQ3n6Wnsmw0gN0=
MIME-Version: 1.0
Sender: florian.idelberger@gmail.com
Received: by 10.86.96.18 with SMTP id t18mr671536fgb.68.1233160921767; Wed, 28 
	Jan 2009 08:42:01 -0800 (PST)
Date: Wed, 28 Jan 2009 17:42:01 +0100
X-Google-Sender-Auth: 58b5bd2a1d35eff5
Message-ID: <acc911d90901280842i517a218ds82c555e5922ac28d@mail.gmail.com>
From: step21 <flo@terrorpop.de>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: grub-efi x86_64 on macbook air?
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
X-List-Received-Date: Wed, 28 Jan 2009 16:42:08 -0000

Hey, while investigating possibilities on how it might be possible to
install/run something "wubi" like on macs (without having windows
installed) I ran into a couple of issues. I post here mainly in hope
that one of the folks that actually wrote the code for this or at
least have experience with it read this, cause most ppl on irc (while
being very helpful) seem to know more about the pure x86/bios/linux
side of things.

Besides some (minor?) issues like that the command line
freezes/becomes unresponsive after a (relatively short) amount of time
and the fact that booting back to OS X (which everyone says should
work 100%) does not work at all (it complains that it can't find the
specified os x *efi, but it is there, and search correctly finds the
right drive) my biggest problem right now is the following:

I got some kerne/initrd combo to boot (2.6.26 from debian lenny
netinstall iirc) but it gets to the language selection screen, first
thing you notice, the keyboard is dead. I supplied "init=/bin/sh" to
be able to read at least the last of the error messages. As it turns
out to me it seems that seemingly everything pci-related is
unavailable. Error messages are as follows:

[time after boot]PCI No IRQ known for interrup pin C of device
0000:00:1a.7. Please Try using pci=biosirq
[time after boot]ehci_hcd 0000:00:1a.7 Found HC with no IRQ. Check
BIOS/PCI 0000:00:1a.7 setup!
[time after boot]ehci_hcd 0000:00:1a.7 fail, -19
(of course time/device ids and pins (A-D) changed, but otherwise they
were the same I think)
I tried supplying pci=biosirq although I didn't think it would work,
and it didn't, or some solution for a similiar issue from the debian
wiki for the macbook (using a usb keyboard) which didn't work either.
The usb keyboard works for refit and grub, but not once booted into
linux. On some other wiki page it was suggested to supply "noapic
acpi=force" and maybe "irqpoll" which I tried in various combinations
without a change.

The machine I use for testing this is a first generation macbook air.
Now while there are numerous reports about people running linux on it
(pretty well actually) by providing it with a legacy bios environment,
I didn't find a report about one running grub-efi on it successfully
to boot linux. The most relevant posts my searches come up with are my
own posts on the ubunutu forums.

So, I'm not sure who is to blame here, or if it's maybe just my own
fault, but I decided that it would be nice to get the
opinion/solutions? of some ppl who might be more intimately familiar
with the workings of the mac boot firmware etc. and maybe know if this
actually has been tested and should work, or not.

Thanks for an help in advance.


