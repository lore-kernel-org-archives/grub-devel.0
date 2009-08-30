Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mhmpj-0001qG-45
	for mharc-grub-devel@gnu.org; Sun, 30 Aug 2009 12:00:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mhmph-0001pl-Bd
	for grub-devel@gnu.org; Sun, 30 Aug 2009 12:00:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mhmpb-0001ob-9w
	for grub-devel@gnu.org; Sun, 30 Aug 2009 12:00:43 -0400
Received: from [199.232.76.173] (port=46015 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MhmpZ-0001oQ-Ta
	for grub-devel@gnu.org; Sun, 30 Aug 2009 12:00:38 -0400
Received: from mail-fx0-f226.google.com ([209.85.220.226]:34056)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MhmpX-0008En-0j
	for grub-devel@gnu.org; Sun, 30 Aug 2009 12:00:36 -0400
Received: by fxm26 with SMTP id 26so234258fxm.42
	for <grub-devel@gnu.org>; Sun, 30 Aug 2009 09:00:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=HLPota50IUc6m2Tr6F157N3NHBvAjECPMluoXpAeMD8=;
	b=p9W0xHU2i7PLGvTqwt+LStwX4JSxWrzQYYRnGI8qVDcGLeF1eLxGfF8kI0gaoRymIn
	D6FY2H3QXA9dNixg1PA1ZFz7uzrye19jUZYON3wz4s6JGeRwClbZo3SHw3M6ozQuXwNY
	zNCIxZBEI2CKejtYEQdTnSxDrHAyoJEcPIr64=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=Z/XXVWUJClmEHtlW3vaUiATL75jtlJ3xpPEeywS37RE17pPq2lgQ36FK8IIKDd/6nL
	svMDH/iO/IIb8bkolx0b3dxSprExhu3kUg9HUjCrEwhRSdVx1xXiGEZ4j5DZK742jcIc
	aPWSpOYvHExFllqTxUSizcYziBRIsV4lJhv8Q=
MIME-Version: 1.0
Received: by 10.204.26.134 with SMTP id e6mr3342037bkc.87.1251648028189; Sun, 
	30 Aug 2009 09:00:28 -0700 (PDT)
In-Reply-To: <20090830155113.GA11236@hall.aurel32.net>
References: <Pine.LNX.4.62.0908301619030.7550@sci.felk.cvut.cz>
	<20090830155113.GA11236@hall.aurel32.net>
Date: Sun, 30 Aug 2009 18:00:28 +0200
Message-ID: <d7ead6de0908300900h650f0f44w727c76bdb1e1806f@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Bug#544305: load of some acpi.ko leads to panic on GNU/kFreeBSD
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
X-List-Received-Date: Sun, 30 Aug 2009 16:00:45 -0000

debugging it

On Sun, Aug 30, 2009 at 5:51 PM, Aurelien Jarno<aurelien@aurel32.net> wrote=
:
> Hi all,
>
> I am forwarding this mail from Petr Salinger about a problem with GRUB 2
> loading acpi.ko (and probably other modules).
>
> In short due to recent changes in the toolchain (not yet identified),
> the modules are not page aligned anymore, and contains a .comment
> section. This does not causes any problem when using the original
> FreeBSD loader, but this causes a kernel panic when used with GRUB 2.
>
> This is reported in Debian as bug#544305 [1].
>
> Don't hesitate to ask if you want more details or tests.
>
> Thanks,
> Aurelien
>
> [1] http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=3D544305
>
>
> On Sun, Aug 30, 2009 at 04:40:33PM +0200, Petr Salinger wrote:
>> Package: grub2
>> User: debian-bsd@lists.debian.org
>> Usertags: kfreebsd
>> X-Debbugs-CC: debian-bsd@lists.debian.org, grub-devel@gnu.org
>>
>>
>> Hello,
>>
>> we have some problems with grub2 and loading acpi.ko for FreeBSD kernel.
>> With some acpi.ko the kernel panics. The same kernel without acpi.ko
>> boots fine. See also thread started by
>> http://lists.debian.org/debian-bsd/2009/08/msg00147.html
>>
>> It is still unclear what the real reason is,
>> so far only acpi enable boots are affected.
>> It looks like the problem lies in interaction
>> between gnu linker and grub bootloader and FreeBSD kernel.
>>
>> Maybe only GRUB 2 based installation are affected,
>> the kfreebsd-loader loads acpi.ko from 7.2-5 fine.
>>
>> There are 3 different version of acpi.ko,
>> compiled by different binutils and/or different linking parameters.
>>
>> a) acpi_725_fail.ko
>> b) acpi_b20090805_fail.ko
>> c) acpi_b20090723_works.ko
>>
>> The only difference between b) and c) is .comment section.
>> After "objcopy --remove-section=3D.comment" it loads also fine.
>>
>> The interesting might be parts of "readelf -l -S",
>> the differences are:
>>
>> Program Headers:
>> a)
>> =A0 Type =A0 =A0 =A0 =A0 =A0 Offset =A0 VirtAddr =A0 PhysAddr =A0 FileSi=
z MemSiz =A0Flg Align
>> =A0 LOAD =A0 =A0 =A0 =A0 =A0 0x000000 0x00000000 0x00000000 0x54248 0x54=
248 R E 0x1000
>> =A0 LOAD =A0 =A0 =A0 =A0 =A0 0x054248 0x00055248 0x00055248 0x02414 0x03=
c84 RW =A00x1000
>> =A0 DYNAMIC =A0 =A0 =A0 =A00x054248 0x00055248 0x00055248 0x00078 0x0007=
8 RW =A00x4
>> =A0 GNU_STACK =A0 =A0 =A00x000000 0x00000000 0x00000000 0x00000 0x00000 =
RWE 0x4
>>
>> b), c)
>> =A0 Type =A0 =A0 =A0 =A0 =A0 Offset =A0 VirtAddr =A0 PhysAddr =A0 FileSi=
z MemSiz =A0Flg Align
>> =A0 LOAD =A0 =A0 =A0 =A0 =A0 0x000000 0x00000000 0x00000000 0x54008 0x54=
008 R E 0x1000
>> =A0 LOAD =A0 =A0 =A0 =A0 =A0 0x055000 0x00055000 0x00055000 0x0241c 0x03=
c8c RW =A00x1000
>> =A0 DYNAMIC =A0 =A0 =A0 =A00x055000 0x00055000 0x00055000 0x00078 0x0007=
8 RW =A00x4
>> =A0 GNU_STACK =A0 =A0 =A00x000000 0x00000000 0x00000000 0x00000 0x00000 =
RWE 0x4
>>
>> Length and attributes of .comment section
>>
>> a) [15] .comment =A0 =A0 =A0 =A0 =A0PROGBITS =A0 =A0 =A0 =A000000000 056=
65c 000cd8 01 =A0MS =A00 =A0 0 =A01
>> b) [15] .comment =A0 =A0 =A0 =A0 =A0PROGBITS =A0 =A0 =A0 =A000000000 057=
41c 000cd8 01 =A0MS =A00 =A0 0 =A01
>> c) [15] .comment =A0 =A0 =A0 =A0 =A0PROGBITS =A0 =A0 =A0 =A000000000 057=
41c 001cef 00 =A0 =A0 =A00 =A0 0 =A01
>>
>> I will try to attach all acpi.ko to the debian BTS later.
>>
>> Petr
>>
>>
>>
>> --
>> To UNSUBSCRIBE, email to debian-bsd-REQUEST@lists.debian.org
>> with a subject of "unsubscribe". Trouble? Contact listmaster@lists.debia=
n.org
>>
>>
>
> --
> Aurelien Jarno =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0GPG: 10=
24D/F1BCDB73
> aurelien@aurel32.net =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 http://www.aurel32.n=
et
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


