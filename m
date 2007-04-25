Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HgaWk-0001Vm-7j
	for mharc-grub-devel@gnu.org; Wed, 25 Apr 2007 01:58:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HgaWf-0001Ux-4u
	for grub-devel@gnu.org; Wed, 25 Apr 2007 01:58:49 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HgaWc-0001UQ-Q1
	for grub-devel@gnu.org; Wed, 25 Apr 2007 01:58:48 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HgaWc-0001UM-DG
	for grub-devel@gnu.org; Wed, 25 Apr 2007 01:58:46 -0400
Received: from wr-out-0506.google.com ([64.233.184.231])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <andrey.warkentin@gmail.com>) id 1HgaQl-0000A3-IN
	for grub-devel@gnu.org; Wed, 25 Apr 2007 01:52:59 -0400
Received: by wr-out-0506.google.com with SMTP id i23so113970wra
	for <grub-devel@gnu.org>; Tue, 24 Apr 2007 22:52:42 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:mime-version:in-reply-to:references:content-type:message-id:from:subject:date:to:x-mailer;
	b=rZsPxMx6CqEY6Qgb1Dh5RSyPe1+Dbeve+bg4EScahp42cfzDaEsYLO0AOCwKHz4U16QPcnNbIXiTnI/CM9kAEVCb/gMc7sNQirUy/EhZsA7v84AY/yfnbIv2hjHCyPAg1fM88ivxPNsyfrdsavRVejKh0OK6g2Yo/fap3S6ut8Y=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:mime-version:in-reply-to:references:content-type:message-id:from:subject:date:to:x-mailer;
	b=npEaTq2ECKxVl/5UNoCjFtzGj1WnEWPEA0o1qAiu2ix+8TPMiw+6uDrz9W+t5MmIVgK++XXeUHvqR2+0s6CCD9CkwukOVzICSJT8kz3zPngI0EQSsg/AgmumLZwDVzy+KITinEkqofObJoiuNcCkUnyaJucuW93iOGYCV/2cHJQ=
Received: by 10.90.34.3 with SMTP id h3mr156172agh.1177480362755;
	Tue, 24 Apr 2007 22:52:42 -0700 (PDT)
Received: from ?71.194.62.97? ( [71.194.62.97])
	by mx.google.com with ESMTP id 35sm345945wra.2007.04.24.22.52.41;
	Tue, 24 Apr 2007 22:52:41 -0700 (PDT)
Mime-Version: 1.0 (Apple Message framework v752.2)
In-Reply-To: <8c0c43de0704242149m4721854bo8f221346aa65111a@mail.gmail.com>
References: <8c0c43de0704210717q3e2cc21wfb2e4c4a23d049be@mail.gmail.com>
	<462E633A.1030802@aon.at>
	<8c0c43de0704242149m4721854bo8f221346aa65111a@mail.gmail.com>
Content-Type: multipart/alternative; boundary=Apple-Mail-1--542816477
Message-Id: <EA60E660-B8B4-44AB-AF28-A443F39F2F91@gmail.com>
From: "Andrei E. Warkentin" <andrey.warkentin@gmail.com>
Date: Wed, 25 Apr 2007 00:52:42 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.752.2)
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: Re: My Summer of Code Project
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
X-List-Received-Date: Wed, 25 Apr 2007 05:58:49 -0000


--Apple-Mail-1--542816477
Content-Transfer-Encoding: 7bit
Content-Type: text/plain;
	charset=US-ASCII;
	delsp=yes;
	format=flowed

I think it's safe to say that IDE is pretty much the same  
anywhere.... on PowerPC there is no dedicated PIO address space, so  
the IDE registers are memory mapped someplace (so don't forget to  
eieio) (read PCI BARs or interpret device tree?).

Andrei Evgenievich Warkentin
andrey.warkentin@gmail.com
Cell: (+1) (847) 321-15-55


On 24.04.2007, at 23:49, Alex Roman wrote:

> Interesting piece of code... Yet another example of showing how to
> implement an ATA/IDE controller driver :)
>
> Right now I'm pondering whether it is worth implementing a BIOS calls
> CDROM boot support, or whether I should just go right ahead and do it
> all with the ATA controller.
>
> I'm not sure how IDE controllers work on PPC, since I've unfortunately
> never used the architecture...
>
> Technically, if the ATA/IDE driver is there, implementing the ATAPI
> command set to "talk" to the CDROM and interpreting the El-Torito spec
> shouldn't be that hard.
>
> If CD-ROM drives are ATAPI on all platforms (where they use ATA), and
> the ATA code is there, the ATAPI and El Torito layer should stay
> cross-platform. The interesting bit will be making it so that
> "plugging in" a SCSI driver will require the least amount of code
> change.
>
> Anyways, I'm kind of rambling for now... Until the official "code
> start" day I'll do some more reading and investigating how it would be
> best to tie the code into GRUB2 to give the most elegant solution.
>
>
> Cheers,
> Alex
>
> On 24/04/07, Devils-Hawk <devilshawk@aon.at> wrote:
>> -----BEGIN PGP SIGNED MESSAGE-----
>> Hash: SHA512
>>
>> You should probably have a look at http://www.linuxbios.org/FILO  
>> maybe
>> you can salvage something. FILO supports booting from ElTorito  
>> bootable
>> CD media, uses 32-bit mode, and it is free of bios calls.  
>> Unfortunately
>> its x86 only, although some work has been done to get it running  
>> on PPC.
>>
>> regards DevH
>>
>> Alex Roman wrote:
>> > Hello list,
>> >
>> > My name is Alex Roman and I have been selected as a Summer of Code
>> > student for the GRUB2 project. I thought I'd introduce myself  
>> and my
>> > project. I am a second year student at the University of Waterloo
>> > (just finished 2A, first term of second year). I have experience
>> > developing in low-level environments in C and assembly.
>> >
>> > Now about my project. I will be adding CD-ROM booting  
>> functionality to
>> > GRUB2. The first stage of the project will attempt to use BIOS  
>> calls
>> > to achieve this functionality (which is, of course, dependent on  
>> the
>> > BIOS's capabilities, standards compliance, etc.). The second stage
>> > will involve writing a complete ATA/ATAPI driver which would bypass
>> > the BIOS completely, thus allowing it to work on virtually any  
>> system
>> > out there.
>> >
>> > Unfortunately I only have access to ATAPI CD-ROM drives, so I  
>> won't be
>> > able to work on SCSI and/or USB, however I will try to separate the
>> > system to load the boot image from the driver itself as much as
>> > possible so that future driver developments for SCSI and USB  
>> will just
>> > be sort of drop-in replacements.
>> >
>> > So, just thought I'd talk a bit about what I'll be doing...
>> >
>> > Thank you for your attention and time. I'm sure I'll have lots of
>> > questions in the months to come. :)
>> >
>>
>> -----BEGIN PGP SIGNATURE-----
>> Version: GnuPG v1.4.6 (GNU/Linux)
>>
>> iD8DBQFGLmM6CbmO6P7mspMRCkGqAJ9I6u7BlaiHWjJ1T5qBrwuQ3wyy0QCbBE+Q
>> QsyJ7MVm3zNEfmA8LuVqcGE=
>> =L3H4
>> -----END PGP SIGNATURE-----
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
>
> -- 
> Alex Roman <alex.roman@gmail.com>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


--Apple-Mail-1--542816477
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html;
	charset=ISO-8859-5

<HTML><BODY style=3D"word-wrap: break-word; -khtml-nbsp-mode: space; =
-khtml-line-break: after-white-space; ">I think it's safe to say that =
IDE is pretty much the same anywhere.... on PowerPC there is no =
dedicated PIO address space, so the IDE registers are memory mapped =
someplace (so don't forget to eieio) (read PCI BARs or interpret device =
tree?).=A0<DIV><DIV><BR class=3D"khtml-block-placeholder"><DIV><DIV> =
<SPAN class=3D"Apple-style-span" style=3D"border-collapse: separate; =
border-spacing: 0px 0px; color: rgb(0, 0, 0); font-family: Helvetica; =
font-size: 12px; font-style: normal; font-variant: normal; font-weight: =
normal; letter-spacing: normal; line-height: normal; text-align: auto; =
-khtml-text-decorations-in-effect: none; text-indent: 0px; =
-apple-text-size-adjust: auto; text-transform: none; orphans: 2; =
white-space: normal; widows: 2; word-spacing: 0px; "><DIV>Andrei =
Evgenievich Warkentin</DIV><DIV><A =
href=3D"mailto:andrey.warkentin@gmail.com">andrey.warkentin@gmail.com</A><=
/DIV><DIV>Cell: (+1) (847) 321-15-55</DIV><BR =
class=3D"Apple-interchange-newline"></SPAN> </DIV><BR><DIV><DIV>On =
24.04.2007, at 23:49, Alex Roman wrote:</DIV><BR =
class=3D"Apple-interchange-newline"><BLOCKQUOTE type=3D"cite"><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">Interesting piece of code... Yet another example of =
showing how to</DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; ">implement an ATA/IDE controller =
driver :)</DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; min-height: 14px; "><BR></DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">Right now I'm pondering whether it is worth =
implementing a BIOS calls</DIV><DIV style=3D"margin-top: 0px; =
margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">CDROM boot =
support, or whether I should just go right ahead and do it</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">all with the ATA controller.</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; min-height: 14px; "><BR></DIV><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">I'm not =
sure how IDE controllers work on PPC, since I've unfortunately</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">never used the architecture...</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; min-height: 14px; "><BR></DIV><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; =
">Technically, if the ATA/IDE driver is there, implementing the =
ATAPI</DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; ">command set to "talk" to the =
CDROM and interpreting the El-Torito spec</DIV><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; =
">shouldn't be that hard.</DIV><DIV style=3D"margin-top: 0px; =
margin-right: 0px; margin-bottom: 0px; margin-left: 0px; min-height: =
14px; "><BR></DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; ">If CD-ROM drives are ATAPI on =
all platforms (where they use ATA), and</DIV><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">the ATA =
code is there, the ATAPI and El Torito layer should stay</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">cross-platform. The interesting bit will be making =
it so that</DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; ">"plugging in" a SCSI driver will =
require the least amount of code</DIV><DIV style=3D"margin-top: 0px; =
margin-right: 0px; margin-bottom: 0px; margin-left: 0px; =
">change.</DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; min-height: 14px; "><BR></DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">Anyways, I'm kind of rambling for now... Until the =
official "code</DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; ">start" day I'll do some more =
reading and investigating how it would be</DIV><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">best to =
tie the code into GRUB2 to give the most elegant solution.</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; min-height: 14px; "><BR></DIV><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; =
min-height: 14px; "><BR></DIV><DIV style=3D"margin-top: 0px; =
margin-right: 0px; margin-bottom: 0px; margin-left: 0px; =
">Cheers,</DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; ">Alex</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; min-height: 14px; "><BR></DIV><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">On =
24/04/07, Devils-Hawk &lt;<A =
href=3D"mailto:devilshawk@aon.at">devilshawk@aon.at</A>&gt; wrote:</DIV> =
<BLOCKQUOTE type=3D"cite"><DIV style=3D"margin-top: 0px; margin-right: =
0px; margin-bottom: 0px; margin-left: 0px; ">-----BEGIN PGP SIGNED =
MESSAGE-----</DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; ">Hash: SHA512</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; min-height: 14px; "><BR></DIV><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">You =
should probably have a look at <A =
href=3D"http://www.linuxbios.org/FILO">http://www.linuxbios.org/FILO</A> =
maybe</DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; ">you can salvage something. FILO =
supports booting from ElTorito bootable</DIV><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">CD =
media, uses 32-bit mode, and it is free of bios calls. =
Unfortunately</DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; ">its x86 only, although some work =
has been done to get it running on PPC.</DIV><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; =
min-height: 14px; "><BR></DIV><DIV style=3D"margin-top: 0px; =
margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">regards =
DevH</DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; min-height: 14px; "><BR></DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">Alex Roman wrote:</DIV><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">&gt; =
Hello list,</DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; ">&gt;</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">&gt; My name is Alex Roman and I have been selected =
as a Summer of Code</DIV><DIV style=3D"margin-top: 0px; margin-right: =
0px; margin-bottom: 0px; margin-left: 0px; ">&gt; student for the GRUB2 =
project. I thought I'd introduce myself and my</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">&gt; project. I am a second year student at the =
University of Waterloo</DIV><DIV style=3D"margin-top: 0px; margin-right: =
0px; margin-bottom: 0px; margin-left: 0px; ">&gt; (just finished 2A, =
first term of second year). I have experience</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">&gt; developing in low-level environments in C and =
assembly.</DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; ">&gt;</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">&gt; Now about my project. I will be adding CD-ROM =
booting functionality to</DIV><DIV style=3D"margin-top: 0px; =
margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">&gt; GRUB2. =
The first stage of the project will attempt to use BIOS calls</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">&gt; to achieve this functionality (which is, of =
course, dependent on the</DIV><DIV style=3D"margin-top: 0px; =
margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">&gt; BIOS's =
capabilities, standards compliance, etc.). The second stage</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">&gt; will involve writing a complete ATA/ATAPI =
driver which would bypass</DIV><DIV style=3D"margin-top: 0px; =
margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">&gt; the BIOS =
completely, thus allowing it to work on virtually any system</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">&gt; out there.</DIV><DIV style=3D"margin-top: 0px; =
margin-right: 0px; margin-bottom: 0px; margin-left: 0px; =
">&gt;</DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; ">&gt; Unfortunately I only have =
access to ATAPI CD-ROM drives, so I won't be</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">&gt; able to work on SCSI and/or USB, however I will =
try to separate the</DIV><DIV style=3D"margin-top: 0px; margin-right: =
0px; margin-bottom: 0px; margin-left: 0px; ">&gt; system to load the =
boot image from the driver itself as much as</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">&gt; possible so that future driver developments for =
SCSI and USB will just</DIV><DIV style=3D"margin-top: 0px; margin-right: =
0px; margin-bottom: 0px; margin-left: 0px; ">&gt; be sort of drop-in =
replacements.</DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; ">&gt;</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">&gt; So, just thought I'd talk a bit about what I'll =
be doing...</DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; ">&gt;</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">&gt; Thank you for your attention and time. I'm sure =
I'll have lots of</DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; ">&gt; questions in the months to =
come. :)</DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; ">&gt;</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; min-height: 14px; "><BR></DIV><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; =
">-----BEGIN PGP SIGNATURE-----</DIV><DIV style=3D"margin-top: 0px; =
margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">Version: =
GnuPG v1.4.6 (GNU/Linux)</DIV><DIV style=3D"margin-top: 0px; =
margin-right: 0px; margin-bottom: 0px; margin-left: 0px; min-height: =
14px; "><BR></DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; =
">iD8DBQFGLmM6CbmO6P7mspMRCkGqAJ9I6u7BlaiHWjJ1T5qBrwuQ3wyy0QCbBE+Q</DIV><D=
IV style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">QsyJ7MVm3zNEfmA8LuVqcGE=3D</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">=3DL3H4</DIV><DIV style=3D"margin-top: 0px; =
margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">-----END PGP =
SIGNATURE-----</DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; min-height: 14px; "><BR></DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; min-height: 14px; "><BR></DIV><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; =
">_______________________________________________</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">Grub-devel mailing list</DIV><DIV style=3D"margin-top:=
 0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; "><A =
href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</A></DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; "><A =
href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel">http://lists.gnu=
.org/mailman/listinfo/grub-devel</A></DIV><DIV style=3D"margin-top: 0px; =
margin-right: 0px; margin-bottom: 0px; margin-left: 0px; min-height: =
14px; "><BR></DIV> </BLOCKQUOTE><DIV style=3D"margin-top: 0px; =
margin-right: 0px; margin-bottom: 0px; margin-left: 0px; min-height: =
14px; "><BR></DIV><DIV style=3D"margin-top: 0px; margin-right: 0px; =
margin-bottom: 0px; margin-left: 0px; min-height: 14px; "><BR></DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">--<SPAN =
class=3D"Apple-converted-space">=A0</SPAN></DIV><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; ">Alex =
Roman &lt;<A =
href=3D"mailto:alex.roman@gmail.com">alex.roman@gmail.com</A>&gt;</DIV><DI=
V style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; min-height: 14px; "><BR></DIV><DIV style=3D"margin-top: =
0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; =
min-height: 14px; "><BR></DIV><DIV style=3D"margin-top: 0px; =
margin-right: 0px; margin-bottom: 0px; margin-left: 0px; =
">_______________________________________________</DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; ">Grub-devel mailing list</DIV><DIV style=3D"margin-top:=
 0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; "><A =
href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</A></DIV><DIV =
style=3D"margin-top: 0px; margin-right: 0px; margin-bottom: 0px; =
margin-left: 0px; "><A =
href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel">http://lists.gnu=
.org/mailman/listinfo/grub-devel</A></DIV> =
</BLOCKQUOTE></DIV><BR></DIV></DIV></DIV></BODY></HTML>=

--Apple-Mail-1--542816477--


