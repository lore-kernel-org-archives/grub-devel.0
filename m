Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MLbp2-0006e0-Rm
	for mharc-grub-devel@gnu.org; Tue, 30 Jun 2009 07:48:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MLbp1-0006bs-7z
	for grub-devel@gnu.org; Tue, 30 Jun 2009 07:48:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MLbp0-0006Zm-2Z
	for grub-devel@gnu.org; Tue, 30 Jun 2009 07:48:22 -0400
Received: from [199.232.76.173] (port=36612 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MLboz-0006ZS-QA
	for grub-devel@gnu.org; Tue, 30 Jun 2009 07:48:21 -0400
Received: from ey-out-1920.google.com ([74.125.78.145]:27510)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MLboz-0002xo-8Q
	for grub-devel@gnu.org; Tue, 30 Jun 2009 07:48:21 -0400
Received: by ey-out-1920.google.com with SMTP id 3so18552eyh.36
	for <grub-devel@gnu.org>; Tue, 30 Jun 2009 04:48:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	bh=0RQNyo2KbSG7pMlAKXin608/rKTJY+idqlKz+uNfRbM=;
	b=nGiHS//QissdzfGphTq85af8ppRqx0l4eZK+QCyq4weHARaAY/2qtgwXRIISKMVjGk
	Kj9wCZOYYGRZyOaCwaOONbsIukN6yrj447guNZbQl4bx9sDRgUT7JBuzRHtsb3UXonVd
	zlc83dp/una8NAHFhJd/XxM7+5CjCKPmXWM2Y=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	b=XMLs/YXYUkjEfyvvnvYOCt1G/OQzuoTZWNdQRq9GJFbRHloP2bHNeJarqoyniM6Alk
	jPxIyeRrKN8Ru4Hg5uy4L2ahV0cI4bkI8/9OlQapoxPQTgOF/JdGqMrdNtbfT4TEABYu
	khaXGcSzjKyWoqqspxMa2M2kpZpZYK2jDRJ/M=
MIME-Version: 1.0
Received: by 10.210.105.3 with SMTP id d3mr27808ebc.12.1246362499963; Tue, 30 
	Jun 2009 04:48:19 -0700 (PDT)
In-Reply-To: <4A495D6C.8080605@sun.com>
References: <4A02FB58.7060508@osunix.org>
	<alpine.GSO.2.00.0905080433520.362362@oretfbsg.Jrfg.Fha.PBZ>
	<4A041A8A.4070700@osunix.org> <4A0478E1.7050608@sun.com>
	<4A04AD21.7060402@sun.com> <4A451D6E.4070201@osunix.org>
	<4A48E0FD.50709@opensolaris.org> <4A490BF8.8090704@sun.com>
	<d7ead6de0906291247t654ba61fr3ad9ba00895d0ff@mail.gmail.com>
	<4A495D6C.8080605@sun.com>
Date: Tue, 30 Jun 2009 13:48:19 +0200
Message-ID: <d7ead6de0906300448h70d54d19m3b4cef4383d6b088@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: Jan Setje-Eilers <setje@sun.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
	Enrico <Enrico.Perla@sun.com>, Darren J Moffat <darrenm@opensolaris.org>,
	Dan Mick <Dan.Mick@sun.com>, Seth Goldberg <Seth.Goldberg@sun.com>,
	=?ISO-8859-1?B?Qy4gQmVyZ3N0cvZt?= <codestr0m@osunix.org>
Subject: Re: Anyone willing to sponsor an ARC case for grub2?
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
X-List-Received-Date: Tue, 30 Jun 2009 11:48:23 -0000

>
> =A0There's much that should be improved with respect to how zfs integrate=
s
> with GRUB.
>
Ok. If you have time you can look at zfs and nestpart branches in my
repo (for grub2). I added the things like ls -l support and tab
completion. Comments are welcome
>
> =A0I've never had any love for $ZFS-BOOTFS. I was however unable to sell
> anyone on extending or abusing the multiboot structure to pass this up.
I thought of implementing something like $ZFS-BOOTFS but in a way to
use grub2 variable support
In would be sth like:
zfsinfo --solaris -s ZFS-BOOTFS (LABEL=3Drpool)/ROOT@/
multiboot ... $ZFS-BOOTFS
In this case zfsinfo can give back other useful info about zfs e.g.
Or
zfsinfo --objnum -s OBJNUM (LABEL=3Drpool)/ROOT@/
Currently normal way to specify root device is to do so on command
line. The fields in multiboot structure were defined as based on BIOS
and as such not easily usable by Operating System. Additionally grub2
can access the disks directly with ata.mod so it may not know about
BIOS disk numbering at all. Also on non-BIOS this data simply doesn't
exist at all. The command line has an advantage of being easily
user-modifiable. If you can propose a reliable unambiguous OS- and
booter-independent way to pass root device from grub to OS I would be
interested
Perhaps one can pass a command-line parameter like
root=3Dpoolname/fsname@snapshot ?
This way it's clear and uses the same syntax as zfs mount.
>
> =A0Are you using a newer version of the structure?
I use the multiboot structure as defined in the latest multiboot specificat=
ion
>
>>> =A0Since the menu changes significantly this will basically break all t=
he
>>> legacy installers/upgraders and kill nevada for x86.
>>
>> We now have a scripting support both for lua and sh. Both advance now
>> and with proposed patches lua scripting would be able to create menu
>> on runtime listing all installed OSes.
>
> =A0If you're not familiar with the Solaris legacy installers, it's largel=
y an
> organizational hair-ball due to the transition to opensolaris. At the mom=
ent
> no one is tasked with maintaining the code, we're not allowed to, or at
> least discouraged from touching it and we're not allowed to break it :) .
> However the clock is running out on them and I feel fairly confident that=
 we
> can ignore this problem toward the end of year time-frame.
>
GRUB2 has a possibility of multiple scripting engines. Currenly they
are sh and lua. Legacy compatibility mode can be implemented the same
way then you will just need to add a "#!legacy" to the top of menu.lst
and make a symlink to it from grub.cfg (my zfs branch already supports
symlinks on zfs) but the price of such move is that you can't use
grub2 scripting and I feel like implementing legacy compatibility mode
is a waste of time. If you put autoscanning to grub.cfg then grub2
will simply ignore menu.lst and find installed OS itself. However I
don't know which organisational problems these approaches may be on
your side.
>>> I'm at peace with that,
>>> but this project can't be the one that drives that, so I'd suggest timi=
ng
>>> integration accordingly (this should roughly line up correctly if
>>> EFI drags GRUB 2 in).
>>
>> I think multiboot standard could be extended to pass SMBIOS/RSDP
>> pointer to payload. It would allow kernel to stay unaware if it runs
>> on EFI, BIOS or Coreboot. We're also creating multiboot2 standard
>> which is meant to be portable. We have sparc64 grub port and in my git
>> grub2 already parses big-endian volumes.
>
> =A0We've looked at GRUB 2 on SPARC/OBP, and since it can't eliminate OBP
I'm not sparc expert but if hardware drivers are similar to x86-pc,
hardware initialisation not difficult and we have documantation on it
grub2 can be made into firmware. As example you can look at Robert
Milan's i386-qemu port. We also started a yeelong port which in
perspective will be a firmware port. But I suppose this would be a
completely different ARC case



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


