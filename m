Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Pnewd-0001ed-Qa
	for mharc-grub-devel@gnu.org; Thu, 10 Feb 2011 17:24:59 -0500
Received: from [140.186.70.92] (port=52979 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Pnewc-0001eY-Fg
	for grub-devel@gnu.org; Thu, 10 Feb 2011 17:24:59 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <graeme.russ@gmail.com>) id 1Pnewb-0000NH-7Q
	for grub-devel@gnu.org; Thu, 10 Feb 2011 17:24:58 -0500
Received: from mail-pv0-f169.google.com ([74.125.83.169]:35150)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <graeme.russ@gmail.com>) id 1Pnewb-0000NC-1Y
	for grub-devel@gnu.org; Thu, 10 Feb 2011 17:24:57 -0500
Received: by pvc30 with SMTP id 30so405466pvc.0
	for <grub-devel@gnu.org>; Thu, 10 Feb 2011 14:24:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type:content-transfer-encoding;
	bh=lznsmM1jtaqPVBzh110z2IEpEa+GK2UAvnzxc/EgzOw=;
	b=pQnNKAISjDAHRCEf6o8/0+UnN2gUOrWlshcS653MDnRCaywP923F2odGKN3fNsRI8C
	xO0A+Trd0hWtI/b2IqqYHtOessIbQ3jhgw1xweo16jdvDEOQwe6P6yfutu9r/bG8YEBd
	YEqbFL7JWwiiONe8Zz14IUUszt0LL0JihkvB0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=M21IZtlGe108IO6VQVSnRKcrpI8VUTHMiLiMY80XtEMz4BiuGnrK2j3FbhGJpGc52k
	IsfqKKOOWnE69Tis6P9829cFDsMO14iTEFKUJmX8Nz8WnfNTSkMNXmVWNENy6pcuHV0l
	HsVC+xUjMc2xV5auxEMDedeBNxfbIQQwEuqtI=
MIME-Version: 1.0
Received: by 10.142.166.7 with SMTP id o7mr20357218wfe.55.1297376695201; Thu,
	10 Feb 2011 14:24:55 -0800 (PST)
Received: by 10.142.12.14 with HTTP; Thu, 10 Feb 2011 14:24:55 -0800 (PST)
In-Reply-To: <4D545CA9.8040308@gmail.com>
References: <4D53CD6D.7050808@gmail.com>
	<4D545CA9.8040308@gmail.com>
Date: Fri, 11 Feb 2011 09:24:55 +1100
Message-ID: <AANLkTik+Ue=nSyf+72TmdmQAjPoN2=2yrDnF6pQHN-01@mail.gmail.com>
From: Graeme Russ <graeme.russ@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.83.169
Subject: Re: Seeking permission to use GRUB derived code in GPLv2 software
	(U-Boot)
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 10 Feb 2011 22:24:59 -0000

2011/2/11 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> On 02/10/2011 02:35 PM, Graeme Russ wrote:
>> Hello,
>>
>> I am the current maintainer of the x86 port of U-Boot
>> (http://www.denx.de/wiki/U-Boot/WebHome). I have done a lot of work gett=
ing
>> the x86 port up and running after a very long period of neglect and am n=
ow
>> getting stuck into some rather 'interesting' areas. One of which is the
>> Real/Protected mode switching.
>>
>> I came across grub-core/kern/i386/realmode.S which has a really nice
>> Real/Protected mode switching code that fits my needs perfectly. Only
>> problem is, GRUB is GPLv3 and U-Boot is GPLv2 (most is GPLv2+). There ar=
e
>> plans to move U-Boot to GPLv3 so I have two options:
>>
>> 1) Wait on (and work towards) U-Boot becoming GPLv3
>> 2) Humbly ask permission to use the core of the GRUB realmode.S
>>
>>
> <responding quickly>
> Such a permission can be only given by either FSF or by combined
> agreement of all involved authors.

I assumed that would be the case

> In this particular case you can grab r466 from GRUB bzr. It was before
> the migration to 3+. The relevant code is in startup.S. And once you
> migrate U-boot to 3(+) you ill be able to upgrade to current realmode.S
> if necessary.

OK, I'll look into that

> Also I would be interested in better U-Boot and GRUB2 integration on
> platforms supported by both (x86, ppc. Perhaps sparc64 too). As I
> understand U-Boot is a firmware, mostly for embedded devices. In
> particular I think 5 following goals should be reasonable:
> a) Load GRUB2 by U-Boot when GRUB is on HDD
> b) Flash U-Boot+GRUB2 together. Basically a variation on (a) with GRUB
> residing on flash.
> c) Load U-Boot from GRUB2 (I suppose you can make a test version of
> U-boot loadable from disk)
> d) support U-Boot protocols in GRUB2, meaning loading the kernels
> loadable by U-Boot
> e) Look into possibilities of multiboot2, especially adding tags for
> info currently absent from it and allow in this way to reduce number of
> booting formats present around.
> So how would you recommend to proceed and which system would you
> consider as typical for U-Boot? Beagleboard?
> Thanks in advance.

For x86, there is already Coreboot which I assume can load GRUB

a) would be fairly easy - U-Boot already has read-only support for a number
of filesystems, so I would assume it would be fairly trivial to have U-Boot
load GRUB from a filesystem (either in Flash, HDD or even USB)

b) As you say, similar to a) but have GRUB as a raw image in Flash

Note: For both a) and b), GRUB could be compressed to save space (U-Boot
has a compressed image format)

c) I've already thought of this as a way to enabled testing U-Boot on
boards which have a BIOS you want to replace before you burn a permanent
U-Boot onto the boards BIOS chip

d) Not sure what you mean

e) Not familiat with Multiboot2

Two more:

f) Merge GRUB's 'jump straight into Linux kernel's protected mode entry
point' into U-Boot (U-Boot currently does a pointless switch back into
real mode for the kernel's decompression stub to do its work)

g) Have U-Boot setup a data structure representing the hardware (Device
Tree?) and pass this to GRUB - Removes the requirement for GRUB to probe
hardware

Regards,

Graeme

