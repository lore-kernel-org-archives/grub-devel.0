Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MiC0P-0002YQ-5g
	for mharc-grub-devel@gnu.org; Mon, 31 Aug 2009 14:53:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MiC0N-0002Wx-6h
	for grub-devel@gnu.org; Mon, 31 Aug 2009 14:53:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MiC0I-0002SZ-KG
	for grub-devel@gnu.org; Mon, 31 Aug 2009 14:53:26 -0400
Received: from [199.232.76.173] (port=55377 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MiC0I-0002SK-D9
	for grub-devel@gnu.org; Mon, 31 Aug 2009 14:53:22 -0400
Received: from mail-fx0-f226.google.com ([209.85.220.226]:51828)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <richardvoigt@gmail.com>) id 1MiC0H-0007Bi-Vd
	for grub-devel@gnu.org; Mon, 31 Aug 2009 14:53:22 -0400
Received: by fxm26 with SMTP id 26so1005709fxm.42
	for <grub-devel@gnu.org>; Mon, 31 Aug 2009 11:53:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=RCUtwhOL6BGzaON3SEkhvQnnzP4ODujM1hqQZrOvsfg=;
	b=YIbUzy2jxnZKHcKjbgvuHFMrtoQJ+uH+Fyuwaz05QHHKpHtJdfM7p7pu+o6/zmiMrJ
	phpdRGc6QzGGVSSFoxb+luPnPnayaE8y3b7ri7JbcNNyYKCVyPKQlTmolkkAZ8mhQ95h
	p2HYgya/DfaarApLZahde+p1JXoPbXTvsuj0s=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=HOZNEQrJAFSzp6dpAjDLzO6Pg8XH0TTmTx8Sn1DtQhldJS/AGTs42Ft3No4EoDCQc+
	sOnCbAfalilht+/r4Fsd5Hlw8vMEv2dkDz+ibcQgKOlWNFWfiwEqdmWBhr6jNNzA/MT3
	XeaV67BrB+2QyuVK0sx5vcrej/jxMXOeDtnx0=
MIME-Version: 1.0
Received: by 10.239.134.211 with SMTP id a19mr471653hba.53.1251744797486; Mon, 
	31 Aug 2009 11:53:17 -0700 (PDT)
Date: Mon, 31 Aug 2009 13:53:17 -0500
Message-ID: <2e59e6970908311153n2e82308av58998bbdee0dbf6d@mail.gmail.com>
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: possible? load extension ROMs when BIOS doesn't (e.g. laptops)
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
X-List-Received-Date: Mon, 31 Aug 2009 18:53:27 -0000

I searched and couldn't find anything like this in the archives,
apologies if this has already been discussed or is far off-topic.

Many notebook computers can't boot from PCI-express expansion cards
(example ExpressCard SATA controllers) for the simple reason that,
although the card contains an extension BIOS with boot support, the
main BIOS didn't invoke it.

Would it be possible for a bootloader on an internal (recognized by
main BIOS) disk to call these missed extension ROMs so that the
attached disk becomes available for boot?  The only thing hurdle I'm
aware of, (as an experienced programmer of microcontrollers and
user-mode x86, but never x86 boot/kernel code) would be if the main
BIOS has not performed Plug-n-Play configuration of these cards so the
BIOS isn't even mapped into memory yet.  I'm pretty sure that PCI and
PCI-express cards would have been configured, and PCMCIA cards
wouldn't, and I don't know whether ExpressCard would be waiting for
some form of card services.

Does this sound like something that can/should be solved in the bootloader?


