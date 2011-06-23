Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QZplz-0003vC-Rh
	for mharc-grub-devel@gnu.org; Thu, 23 Jun 2011 15:41:07 -0400
Received: from eggs.gnu.org ([140.186.70.92]:48290)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zepini@gmail.com>) id 1QZplw-0003v0-SF
	for grub-devel@gnu.org; Thu, 23 Jun 2011 15:41:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <zepini@gmail.com>) id 1QZplv-0005El-Qt
	for grub-devel@gnu.org; Thu, 23 Jun 2011 15:41:04 -0400
Received: from mail-vw0-f41.google.com ([209.85.212.41]:41398)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zepini@gmail.com>) id 1QZplv-0005Eb-MI
	for grub-devel@gnu.org; Thu, 23 Jun 2011 15:41:03 -0400
Received: by vws4 with SMTP id 4so2016579vws.0
	for <grub-devel@gnu.org>; Thu, 23 Jun 2011 12:41:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=DKbJekSg4YK8nNqrxfOpb0cg8RBj964Jb7dg1aDZirk=;
	b=wAtfcJrGnM841koxaReObFOLvv22bGMaliKdXkZ6hFt7hDzlaFomOzwiYRxEwAAz5W
	u4TKpm4GrEk1HXOzLEeLRNRX/xDkHGSuZPr0DXGzT+U8AG8lPCTsX0zO+AbYZd84iT+F
	Vbr6O/Go9c+8yTTw5s/EZ3Q45ypVE0sYVk7HY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=iTT4E3jnaZI5YIl5FS+rypGyLrFLTTWeYecl+iFr5p5+yodiaxTWP+Pi0dvwGOoOcd
	B+rqc8LDzG0qinlprEhhQSkBOZ4DSGcIZARtfETyyzNWwLZBui1OioSkS+QVnZ32IJ4H
	x0nfkftDd0v9H2BOO3cTUqLznIUWm//jsxugc=
MIME-Version: 1.0
Received: by 10.220.118.1 with SMTP id t1mr820687vcq.246.1308858062195; Thu,
	23 Jun 2011 12:41:02 -0700 (PDT)
Sender: zepini@gmail.com
Received: by 10.220.83.208 with HTTP; Thu, 23 Jun 2011 12:41:02 -0700 (PDT)
In-Reply-To: <4E035EF8.8050803@gmail.com>
References: <BANLkTikOnfjuu-7z-pYDFQuA-J2gpkUDPg@mail.gmail.com>
	<4E035EF8.8050803@gmail.com>
Date: Thu, 23 Jun 2011 21:41:02 +0200
X-Google-Sender-Auth: -YPRJHzTmcN3StoPK_PSjO6Q00Q
Message-ID: <BANLkTinXi9LyQ81hyQxmgJZd4Y121sqtHg@mail.gmail.com>
Subject: Re: Contribution: a file loading module
From: Pierre-Nicolas Clauss <pini@tuxfamily.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.212.41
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
X-List-Received-Date: Thu, 23 Jun 2011 19:41:06 -0000

Hi,

2011/6/23 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>:
>> As an OS developer enthusiastic, I needed to load a file to memory at
>> a given specific address.
> While such a functionality would be a toy for loader developpers, it's
> completely useless for the end users. If the user has to know any single
> address or any single address figures in grub.cfg it's automatically a
> bad design. Also while it would be possible to write a loader in scripts
> using such kind of commands it's simply a wrong place for it. Loaders
> have to be written in C. Also people who really need such kind of
> functionality (devs) can quickly add such a kludge to the loader they
> are currently developping. As for the user the syntax has to be sth like
> loader_name <file> <args>
> This allows for a much higher flexibility, portability and future-proof.

Ok, I understand your point regarding end-users (which have absolutely
no need for this kind of module).

My use of it is not to write a loader in script: this module is my
loader in its own right.
For now, I'm using it to load my kernel at 1MB and use a chainloader
of mine to jump to it (and do some other things before).

But I agree it'd be better to wrap everything into a single loader command.

>> No command in grub 1.99 was fitting my needs (as my file as no
>> semantic known to grub: it's not a module, it's not an initrd, it's
>> not a multiboot kernel either), so I developed my own module.
>>
> What is it then? I'm willing to consider adding new loading as long as
> they are sane and make sense.

Basically, I wanted to have a small chainloader of mine to load my kernel.
IIRC, I cannot use both the 'kernel' and 'chainloader' commands
together, so I just skipped using a multiboot compliant kernel and
have the chainloader to jump at a given address (1MB).
This module is only intended to load the kernel at this expected
address, so I only rely on the 'chainloader' command.

But again, I'll try to make the whole thing a clean loader.
If I come up with such a loader, do you consider it could be eligible
for inclusion in grub ? Maybe maintaining the loaders for all the
kernel formats of hobbyist like me is not what you wish for...

Anyway, thanks for your lights,

--=20
pini

