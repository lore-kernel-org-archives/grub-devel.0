Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K27Uf-0002YJ-JU
	for mharc-grub-devel@gnu.org; Fri, 30 May 2008 12:30:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K27Ud-0002Xg-DI
	for grub-devel@gnu.org; Fri, 30 May 2008 12:30:15 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K27Uc-0002Ww-CI
	for grub-devel@gnu.org; Fri, 30 May 2008 12:30:15 -0400
Received: from [199.232.76.173] (port=50626 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K27Uc-0002Wq-68
	for grub-devel@gnu.org; Fri, 30 May 2008 12:30:14 -0400
Received: from mta21.charter.net ([216.33.127.81]:58997)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <id@isaac.cedarswampstudios.org>) id 1K27Ub-0006aB-SN
	for grub-devel@gnu.org; Fri, 30 May 2008 12:30:14 -0400
Received: from aarprv06.charter.net ([10.20.200.76]) by mta21.charter.net
	(InterMail vM.7.08.03.00 201-2186-126-20070710) with ESMTP
	id <20080530163003.PQVZ23078.mta21.charter.net@aarprv06.charter.net>
	for <grub-devel@gnu.org>; Fri, 30 May 2008 12:30:03 -0400
Received: from [192.168.0.102] (really [71.10.234.12])
	by aarprv06.charter.net with ESMTP
	id <20080530163003.MEXP3194.aarprv06.charter.net@[192.168.0.102]>
	for <grub-devel@gnu.org>; Fri, 30 May 2008 12:30:03 -0400
Message-ID: <48402B87.6060201@isaac.cedarswampstudios.org>
Date: Fri, 30 May 2008 12:29:59 -0400
From: Isaac Dupree <id@isaac.cedarswampstudios.org>
User-Agent: Thunderbird 2.0.0.14 (X11/20080505)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <4840123A.5020003@isaac.cedarswampstudios.org>	<20080530151837.GA7529@thorin>	<48402600.8090805@isaac.cedarswampstudios.org>
	<ca0f59980805300917n69ec5010s5c89dd30bf15b9e9@mail.gmail.com>
In-Reply-To: <ca0f59980805300917n69ec5010s5c89dd30bf15b9e9@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Chzlrs: 0
X-detected-kernel: by monty-python.gnu.org: Solaris 10 (1203?)
Subject: Re: macbook EFI experiences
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
X-List-Received-Date: Fri, 30 May 2008 16:30:15 -0000

Bean wrote:
> On Sat, May 31, 2008 at 12:06 AM, Isaac Dupree
> <id@isaac.cedarswampstudios.org> wrote:
>> Robert Millan wrote:
>>> On Fri, May 30, 2008 at 10:42:02AM -0400, Isaac Dupree wrote:
>>>> okay, I just tried a few days ago's grub2 CVS without patches for i386
>>>> efi, because presumably if that doesn't work for me then nothing else will
>>>> either (though it's possible that a working x86-64 would work better for
>>>> this particular EFI firmware, I suppose)
>>> Actually, I think it's better supported via grub-pc.  In BIOS we have a
>>> workaround for the keyboard bug.  Was there any other kind of trouble?
>> No it's not.  I can't use the keyboard on BIOS here, except sometimes for
>> one single keystroke or more if I get lucky (true for linux CD booting, not
>> just grub2); but the keyboard works fine on EFI and always has.  (Or was
>> that workaround you mentioned in grub2 introduced sometime in the last year,
>> in which case I should upgrade my grub2-bios installation?)
> 
> This problem should be gone by now, try the cvs version ?

okay, I guess I will try it

> BTW, I think you should use bios if you can. I remember seeing some
> post about the video driver needs video bios for initialization. In
> pure EFI mode, it will fallback to frame buffer mode which is slower.
> I don't know if this have been fixed by now.

It's fixed now for my hardware, Intel's new video driver in Xorg 7.3 
doesn't need any BIOS hacks or anything, I believe.  Anyway, I'll find 
out if it works just as soon as I manage to actually get into 
linux-kernel under EFI, so *if* it doesn't break, then I can keep using 
that and avoid (1) the unnecessary and potentially buggy CSM, (2) the 
hassles of installing a pc-bios-style bootloader on the header of one of 
my partitions. (and (3) be able to report bugs (in whatever software is 
affected) that happen later on when doing it that way.)  It can't hurt 
to try...

-Isaac


