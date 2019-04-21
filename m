Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hIGIo-0001EP-Vz
	for mharc-grub-devel@gnu.org; Sun, 21 Apr 2019 13:30:55 -0400
Received: from eggs.gnu.org ([209.51.188.92]:36596)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1hIGIl-0001EG-Uw
	for grub-devel@gnu.org; Sun, 21 Apr 2019 13:30:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1hIGIj-0005Or-DP
	for grub-devel@gnu.org; Sun, 21 Apr 2019 13:30:51 -0400
Received: from mail-ed1-x541.google.com ([2a00:1450:4864:20::541]:43352)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1hIGIi-0005Mo-Kt
	for grub-devel@gnu.org; Sun, 21 Apr 2019 13:30:49 -0400
Received: by mail-ed1-x541.google.com with SMTP id j20so7926854edq.10
	for <grub-devel@gnu.org>; Sun, 21 Apr 2019 10:30:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=zsAW2diSxU/8cC3lX/6zmI4DDGcuGbnqthGd+r8C6f0=;
	b=nZenZ+0ntMiVir+fZzoxSlb0OXL5dZXVYckL6TYKNmL5I36fesq+rEycyvt3UMS7jV
	Jj/U0plzOk0rJgnTJWkYLFluXhs4H8BPZVgBezAQwz7aNEwIUYPk2ixgRw64wSDzwTlx
	Nrz4ezjkxBGNOPCaNu/Z+VRHiT3+uzEpwaj2uL8xgKDkFNC7va71gh/36OzNlGlkpbEK
	itdpjTM16reMwPDt+/xRaolBCb3GeMIelae4M24e6c3e0GlHtVXrB1ocPORL2TyuK6mu
	ssR8XJkVTzaIdO0jzkZx+ur3L1uON5A6EFp3hkmMsaH9JeKTTVUYceoAJfUfpCPbL+N3
	1hAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=zsAW2diSxU/8cC3lX/6zmI4DDGcuGbnqthGd+r8C6f0=;
	b=szAT4OnpHSZw/L+m2/xcepx0qy7jzobaYfVja3hK4d9Z7/vQThAhoREYIQKgMYx92c
	EndrC0vr8a04qsPiywXiFbUTLqYBCosIbl8iQzFSKtxhKF/btab8MOUOIPKI2MiZmlFP
	lq3OHlnGfArBQxetm8ttgCdCyj4yJQMMJ7lw5P2t/OrhkTJcHRoitBCOtdCN2n0/YnzU
	xOklAitGIhflYKJ00DWuzH6yeW2nXxYijQ5POY0Q4rLlGFyGOsxET2KarDBfet/0oYaT
	FxqpWgVSnXyFF9RCVxxo/Q2IlQGJHv/yK60dD9wFs3h9bP/s7g4yuy6jtjJCO8UNGvL5
	yJ8g==
X-Gm-Message-State: APjAAAWAwOEmsm9sPZhAYqNpR1wzc4j+bGDcQb7eirUe0N50BWn3w2JV
	VoE21Se1F35TWsxad6iWAbSxMeSXzUGo6/84pNTpEBgt
X-Google-Smtp-Source: APXvYqyL8ajqV9WTK/OyWd3cB29tqbdvXD72UByrTGDXVnonP0qisgIyp8NVHBoJBpEDDS26WAimUptuTHPA0a4AyxU=
X-Received: by 2002:aa7:d50a:: with SMTP id y10mr9441126edq.261.1555867842488; 
	Sun, 21 Apr 2019 10:30:42 -0700 (PDT)
MIME-Version: 1.0
References: <279296727497321002080@scdbackup.webframe.org>
In-Reply-To: <279296727497321002080@scdbackup.webframe.org>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 22 Apr 2019 05:30:30 +1200
Message-ID: <CAEaD8JN1KMeWmOvxLmM4CEx-6AU8uKJ5gBJxVRUAYPGrJdW2xQ@mail.gmail.com>
Subject: Re: grub-mkrescue: Problem with MBR partition table at start of EFI
	partition
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="00000000000011af2805870db6f2"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::541
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 21 Apr 2019 17:30:53 -0000

--00000000000011af2805870db6f2
Content-Type: text/plain; charset="UTF-8"

On Mon, 22 Apr 2019, 01:42 Thomas Schmitt, <scdbackup@gmx.net> wrote:

> Hi,
>
> this is about how exactly to solve a diagnosed and worked-around problem.
>
> Guix is one of the few distros which make their installation ISOs by
> help of grub-mkrescue. The EFI boot manager of an old Macbook got stuck
> when such an ISO was presented on USB stick. I.e. it not only did not
> boot the ISO but showed no other EFI partitions either.
>
> A Debian Live 9 ISO does not impose such a problem.
> The same Guix ISO on DVD rather than USB stick works well, too.
>
> The owner of the machine is Florian Pelz (Cc'ed). He characterizes it as:
>   MacBook Pro (13-inch, Mid 2010)
> MacOS Yosemite reports:
>   Model Name:            MacBook Pro
>   Model Identifier:      MacBookPro7,1
>   Boot ROM Version:      MBP71.003F.B00
>   SMC Version (system):  1.62f7
>
> During a longish bug hunt it turned out that the decisive difference
> is the first block of the FAT filesystem image which Debian creates by
> mkfs.fat whereas grub-mkrescue creates it by mformat.
>
> The mformat-made image has an MBR partition table entry which claims the
> whole image as partition 1:
>
>   Device            Boot Start   End Sectors  Size Id Type
>   /mnt/iso/efi.img1 *        0  2879    2880  1.4M  1 FAT12
>
> If this partition entry is zeroed, then the EFI boot manager works even
> when the USB stick with this modified ISO is plugged in.
>
> Actually it suffices to change the start LBA from 0 to 1, so that the
> partition does not start by the partition table. (I count this as proof
> of an endless loop in EFI while it is exploring something like
> extended partitions. Strange is that the main MBR partition 1 of the
> Debian ISO points to that main MBR, too. So it seems to harm only in
> sub partition tables. We repacked the Guix ISO to MBR rather than GPT.
> Still stuck.)
>
> The EFI FAT image in Debian Live 9 has no partition table entry in block 0.
>
> Production of the partition entry can be suppressed by mformat option -k.
> But then block 0 of the result is not marked as MBR and also causes
> program "file" to give out a very sparse characterization:
>
>   DOS floppy 2880k
>
> Here is the "file" report about an image made without -k:
>
>   DOS/MBR boot sector, code offset 0x3c+2, OEM-ID "MTOO4018",
>   sectors/cluster 2, root entries 240, sectors 5760 (volumes <=32 MB) ,
>   sectors/FAT 9, sectors/track 36,
>   serial number 0x6c528b1f, unlabeled, FAT (12 bit), followed by FAT
>
> An image made by a modified grub-mkrescue with mformat option -k
> worked well for Florian Pelz.
>
> ---------------------------------------------------------------------------
>
> Questions:
>
> 1: Is there any use for the partition entry in the EFI partition of a
>    grub-mkrescue ISO ?
>
Nope. An artefact of mformat that we don't really want. I just didn't know
about -k (or maybe it didn't exist back then)

>
> 2: Is there any use for the information which mformat does not insert
>    if option -k is set ?
>
Probably no

>
> If the partition entry is not needed but the other MBR-like bytes are
> needed:
>
> 3: Is there a good example in GRUB util sources about how to open a file,
>    seek to its byte 446, and write 16 zero bytes starting there ?
>    (I'd like to propose a patch for grub-mkrescue.c which zeros the
>     partition entry directly after the mformat run.)
>
I don't think so.

>
> ---------------------------------------------------------------------------
>
>
> Have a nice day :)
>
> Thomas
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000011af2805870db6f2
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">On Mon, 22 Apr 2019, 01:42 Thomas Schmitt, &lt;<a href=
=3D"mailto:scdbackup@gmx.net">scdbackup@gmx.net</a>&gt; wrote:<br></div><bl=
ockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #=
ccc solid;padding-left:1ex">Hi,<br>
<br>
this is about how exactly to solve a diagnosed and worked-around problem.<b=
r>
<br>
Guix is one of the few distros which make their installation ISOs by<br>
help of grub-mkrescue. The EFI boot manager of an old Macbook got stuck<br>
when such an ISO was presented on USB stick. I.e. it not only did not<br>
boot the ISO but showed no other EFI partitions either.<br>
<br>
A Debian Live 9 ISO does not impose such a problem.<br>
The same Guix ISO on DVD rather than USB stick works well, too.<br>
<br>
The owner of the machine is Florian Pelz (Cc&#39;ed). He characterizes it a=
s:<br>
=C2=A0 MacBook Pro (13-inch, Mid 2010)<br>
MacOS Yosemite reports:<br>
=C2=A0 Model Name:=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 MacBook Pro<br>
=C2=A0 Model Identifier:=C2=A0 =C2=A0 =C2=A0 MacBookPro7,1<br>
=C2=A0 Boot ROM Version:=C2=A0 =C2=A0 =C2=A0 MBP71.003F.B00<br>
=C2=A0 SMC Version (system):=C2=A0 1.62f7<br>
<br>
During a longish bug hunt it turned out that the decisive difference<br>
is the first block of the FAT filesystem image which Debian creates by<br>
mkfs.fat whereas grub-mkrescue creates it by mformat.<br>
<br>
The mformat-made image has an MBR partition table entry which claims the<br=
>
whole image as partition 1:<br>
<br>
=C2=A0 Device=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 Boot Start=C2=A0 =C2=
=A0End Sectors=C2=A0 Size Id Type<br>
=C2=A0 /mnt/iso/efi.img1 *=C2=A0 =C2=A0 =C2=A0 =C2=A0 0=C2=A0 2879=C2=A0 =
=C2=A0 2880=C2=A0 1.4M=C2=A0 1 FAT12<br>
<br>
If this partition entry is zeroed, then the EFI boot manager works even<br>
when the USB stick with this modified ISO is plugged in.<br>
<br>
Actually it suffices to change the start LBA from 0 to 1, so that the<br>
partition does not start by the partition table. (I count this as proof<br>
of an endless loop in EFI while it is exploring something like<br>
extended partitions. Strange is that the main MBR partition 1 of the<br>
Debian ISO points to that main MBR, too. So it seems to harm only in<br>
sub partition tables. We repacked the Guix ISO to MBR rather than GPT.<br>
Still stuck.)<br>
<br>
The EFI FAT image in Debian Live 9 has no partition table entry in block 0.=
<br>
<br>
Production of the partition entry can be suppressed by mformat option -k.<b=
r>
But then block 0 of the result is not marked as MBR and also causes<br>
program &quot;file&quot; to give out a very sparse characterization:<br>
<br>
=C2=A0 DOS floppy 2880k<br>
<br>
Here is the &quot;file&quot; report about an image made without -k:<br>
<br>
=C2=A0 DOS/MBR boot sector, code offset 0x3c+2, OEM-ID &quot;MTOO4018&quot;=
,<br>
=C2=A0 sectors/cluster 2, root entries 240, sectors 5760 (volumes &lt;=3D32=
 MB) ,<br>
=C2=A0 sectors/FAT 9, sectors/track 36,<br>
=C2=A0 serial number 0x6c528b1f, unlabeled, FAT (12 bit), followed by FAT<b=
r>
<br>
An image made by a modified grub-mkrescue with mformat option -k<br>
worked well for Florian Pelz.<br>
<br>
---------------------------------------------------------------------------=
<br>
<br>
Questions:<br>
<br>
1: Is there any use for the partition entry in the EFI partition of a<br>
=C2=A0 =C2=A0grub-mkrescue ISO ?<br></blockquote></div></div><div dir=3D"au=
to">Nope. An artefact of mformat that we don&#39;t really want. I just didn=
&#39;t know about -k (or maybe it didn&#39;t exist back then)</div><div dir=
=3D"auto"><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" styl=
e=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
2: Is there any use for the information which mformat does not insert<br>
=C2=A0 =C2=A0if option -k is set ?<br></blockquote></div></div><div dir=3D"=
auto">Probably no</div><div dir=3D"auto"><div class=3D"gmail_quote"><blockq=
uote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc =
solid;padding-left:1ex">
<br>
If the partition entry is not needed but the other MBR-like bytes are<br>
needed:<br>
<br>
3: Is there a good example in GRUB util sources about how to open a file,<b=
r>
=C2=A0 =C2=A0seek to its byte 446, and write 16 zero bytes starting there ?=
<br>
=C2=A0 =C2=A0(I&#39;d like to propose a patch for grub-mkrescue.c which zer=
os the<br>
=C2=A0 =C2=A0 partition entry directly after the mformat run.)<br></blockqu=
ote></div></div><div dir=3D"auto">I don&#39;t think so.</div><div dir=3D"au=
to"><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"m=
argin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
---------------------------------------------------------------------------=
<br>
<br>
<br>
Have a nice day :)<br>
<br>
Thomas<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--00000000000011af2805870db6f2--

