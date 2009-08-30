Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mhngk-00052y-8W
	for mharc-grub-devel@gnu.org; Sun, 30 Aug 2009 12:55:34 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mhngg-00050y-Mr
	for grub-devel@gnu.org; Sun, 30 Aug 2009 12:55:30 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mhngc-0004we-Uf
	for grub-devel@gnu.org; Sun, 30 Aug 2009 12:55:30 -0400
Received: from [199.232.76.173] (port=50979 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mhngc-0004wS-OZ
	for grub-devel@gnu.org; Sun, 30 Aug 2009 12:55:26 -0400
Received: from mail-fx0-f226.google.com ([209.85.220.226]:37129)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Mhngc-0002EW-4U
	for grub-devel@gnu.org; Sun, 30 Aug 2009 12:55:26 -0400
Received: by fxm26 with SMTP id 26so254610fxm.42
	for <grub-devel@gnu.org>; Sun, 30 Aug 2009 09:55:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=zWJlK0q+Z8aDoM+cEIlWHZswHrcDt2Mb1FtLgWZgj1s=;
	b=icW0qLHnIOsEEUYu1qtmMePRSlyqBPu78onepU/V95lUoQoI2N9Mlq29oweZGmj4VT
	rzH+MsubmwX0+kUwHav7e+6VyA+2SJKQi8du7PUO6lwttIstK2sDjY+z1XLHGo7YKdOd
	+n5raGU6pFfDkUHrBDLE5YxY1NDDU78N+tcsU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=vvy2hgQ5G8hSx15AqXz/ha0tY+28QRJFU7f9RWRHCoDH4ZAL/kUC/6jl1WGk7Rkl+G
	02rBFR/iRezXI2PmpkmoZJDsRrcLetcPJWqKdH6cPeGRiGCH3zxaCN2gU77mfBIbHKP8
	MD2sbhg+jYRsxAB9revGwtOcUCaDYUB/KUc0k=
MIME-Version: 1.0
Received: by 10.204.48.131 with SMTP id r3mr3310510bkf.195.1251651324764; Sun, 
	30 Aug 2009 09:55:24 -0700 (PDT)
In-Reply-To: <20090830155113.GA11236@hall.aurel32.net>
References: <Pine.LNX.4.62.0908301619030.7550@sci.felk.cvut.cz>
	<20090830155113.GA11236@hall.aurel32.net>
Date: Sun, 30 Aug 2009 18:55:24 +0200
Message-ID: <d7ead6de0908300955m4c445e4fof7ef754f388098e0@mail.gmail.com>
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
X-List-Received-Date: Sun, 30 Aug 2009 16:55:31 -0000

diff --git a/ChangeLog b/ChangeLog
index 217a433..9e562a0 100644
--- a/ChangeLog
+++ b/ChangeLog
@@ -1,3 +1,8 @@
+2009-08-30  Vladimir Serbinenko  <phcoder@gmail.com>
+
+	* loader/i386/bsdXX.c (SUFFIX (grub_freebsd_load_elfmodule)): Fix
+	loading of headers in some cases.
+
 2009-08-28  Vladimir Serbinenko  <phcoder@gmail.com>

 	* include/grub/i386/xnu.h: Add license header.
diff --git a/loader/i386/bsdXX.c b/loader/i386/bsdXX.c
index 3f15579..aedc204 100644
--- a/loader/i386/bsdXX.c
+++ b/loader/i386/bsdXX.c
@@ -197,15 +197,15 @@ SUFFIX (grub_freebsd_load_elfmodule)
(grub_file_t file, int argc, char *argv[],
   if (curload < module + sizeof (e))
     curload =3D module + sizeof (e);

-  load (file, UINT_TO_PTR (module + e.e_shoff), e.e_shoff,
+  load (file, UINT_TO_PTR (curload), e.e_shoff,
 	e.e_shnum * e.e_shentsize);
-  if (curload < module + e.e_shoff + e.e_shnum * e.e_shentsize)
-    curload =3D module + e.e_shoff + e.e_shnum * e.e_shentsize;
+  e.e_shoff =3D curload - module;
+  curload +=3D  e.e_shnum * e.e_shentsize;

-  load (file, UINT_TO_PTR (module + e.e_phoff), e.e_phoff,
+  load (file, UINT_TO_PTR (curload), e.e_phoff,
 	e.e_phnum * e.e_phentsize);
-  if (curload < module + e.e_phoff + e.e_phnum * e.e_phentsize)
-    curload =3D module + e.e_phoff + e.e_phnum * e.e_phentsize;
+  e.e_phoff =3D curload - module;
+  curload +=3D  e.e_phnum * e.e_phentsize;

   *kern_end =3D curload;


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


