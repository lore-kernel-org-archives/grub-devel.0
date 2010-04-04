Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NyXaM-0007ba-T7
	for mharc-grub-devel@gnu.org; Sun, 04 Apr 2010 17:42:26 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NyXaK-0007b8-LE
	for grub-devel@gnu.org; Sun, 04 Apr 2010 17:42:24 -0400
Received: from [140.186.70.92] (port=59374 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NyXaI-0007b0-F3
	for grub-devel@gnu.org; Sun, 04 Apr 2010 17:42:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <richardvoigt@gmail.com>) id 1NyXaG-0004b8-Qb
	for grub-devel@gnu.org; Sun, 04 Apr 2010 17:42:22 -0400
Received: from mail-vw0-f41.google.com ([209.85.212.41]:65251)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <richardvoigt@gmail.com>) id 1NyXaG-0004ax-NZ
	for grub-devel@gnu.org; Sun, 04 Apr 2010 17:42:20 -0400
Received: by vws4 with SMTP id 4so1914039vws.0
	for <grub-devel@gnu.org>; Sun, 04 Apr 2010 14:42:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:received:message-id:subject:from:to:content-type;
	bh=z5vMYIu9FdOSKRsl++Fgyely/SWJaLRUnQqMwpzEXMs=;
	b=MJHZS4FsCs72+6fdUArkAVyGFvFGZewq6zN/UKbWm1cbZnuSQB0fKmQCN8JVBxdVwL
	lX72NLn5q6ugXJCt8ZXV5IoecYqGv/a31sSZpHzZEOpVwasSSeoxk6QT70acWs3hp/Ad
	/n5lFH//+s0CtJW+h4/46eTuVrzyrURCtnbII=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=rw/VDqYFZCHM1BtHqxdzY1vBVIFD7w5XTk8eOTjwKn0Fl2rTkMd07CUkqRV4hnbdPV
	RCb8W3xT/KzJA35KDByFEcgUOXaB/qQtVlhtY9e8Zr5MIvoAq4Wqs3/D+d6sZugXmo23
	TpZBwfJgFSkmuYGe1MRnYlLxFhmxZO6s9w6js=
MIME-Version: 1.0
Received: by 10.220.124.42 with HTTP; Sun, 4 Apr 2010 14:42:19 -0700 (PDT)
In-Reply-To: <x2yb1ebdcad1004040057r5563b731k826da5abcdc12f2b@mail.gmail.com>
References: <b1ebdcad1003282019y48cede03u97a40b6ade1009e4@mail.gmail.com>
	<4BB73D72.6080806@gmail.com>
	<x2yb1ebdcad1004040057r5563b731k826da5abcdc12f2b@mail.gmail.com>
Date: Sun, 4 Apr 2010 16:42:19 -0500
Received: by 10.220.126.166 with SMTP id c38mr2188101vcs.49.1270417339310; 
	Sun, 04 Apr 2010 14:42:19 -0700 (PDT)
Message-ID: <m2r2e59e6971004041442va78721cbwd0a76bdb56812469@mail.gmail.com>
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Multiboot2 Suggestions
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 04 Apr 2010 21:42:24 -0000

>>> 8) Any RAM that is not immediately usable by the OS should not be
>>> reported as "usable RAM" in the memory map. An example of this is the
>>> "ACPI reclaimable" area (which is RAM that isn't usable until the OS
>>> has finished using the ACPI tables). RAM used to store the multi-boot
>>> information, RAM used to store the "kernel" and RAM used to store any
>>> modules should be treated in the same way. I suggest using "area type
>>> 0xFFFFFFFE = RAM used for multi-boot information" and "area type
>>> 0xFFFFFFFD = RAM used for kernel/modules". This makes it much easier
>>> to write a kernel's early initialisation code, because it can use RAM
>>> without worrying about trashing data that is needed by the kernel/OS
>>> later.
>>>
>> kernel should know itself what it asked bootloader to do. MBI now is a
>> single chunk. Further than that there are only elf section tag and
>> module tags which refer to external memory. I think it should be easily
>> trackable now.
>
> Unfortunately a lot of OSs are written by C programmers who do the
> absolute minimum to setup paging in a small piece of startup code
> written in assembly, before jumping to their "main()". This means they
> allocate RAM for page tables, etc before they've parsed or checked
> anything; usually by searching the memory map for the first "usable"
> area and using the first pages of that area.
>
> Unfortunately I'm often the person that needs to explain to them that
> "usable" doesn't mean usable; and that their code only works by
> accident (and their initialisation code could overwrite things needed
> by the OS later if it's booted by a different multi-boot compliant
> boot loader; including future versions of GRUB and not excluding
> non-GRUB boot loaders); and that the only memory they can safely use
> before determining what is usable and what isn't is the space in their
> ".bss", which usually happens to be linked to a virtual address (e.g.
> above 0xC00000000) and not the address it's actually loaded at.The
> other alternative is for the initialisation code to copy everything
> from the "usable" areas into their ".bss" so that they can assume that
> "usable" means usable (but there's no maximum size for the multi-boot
> information and no way to know how big "big enough" is, and this won't
> work if there's any extra modules).
>
> Basically, regardless of how the OS handles the problem, the "small
> piece of startup code written in assembly" ends up being an ugly mess.
>
> If multi-boot guaranteed that "usable" actually did mean usable then
> the problem goes away. Alternatively you could rename it, so that
> "type 1 = potentially usable maybe" so that beginners realise they're
> screwed before they write their dodgy code... ;-)

This does sound like there ought to be different codes for "usable -
unused" vs "usable - valid".  I think the original objection may have
been to enumerating all the different kinds of "usable - valid"
regions which could snowball into a very large number of IDs.


