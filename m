Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ciNHU-0004Zc-RA
	for mharc-grub-devel@gnu.org; Mon, 27 Feb 2017 10:32:08 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55439)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ciNHO-0004U2-Sb
	for grub-devel@gnu.org; Mon, 27 Feb 2017 10:32:07 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ciNHN-0003be-JB
	for grub-devel@gnu.org; Mon, 27 Feb 2017 10:32:02 -0500
Received: from mail-ua0-x232.google.com ([2607:f8b0:400c:c08::232]:34917)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1ciNHN-0003bG-EC
	for grub-devel@gnu.org; Mon, 27 Feb 2017 10:32:01 -0500
Received: by mail-ua0-x232.google.com with SMTP id 40so60004437uau.2
	for <grub-devel@gnu.org>; Mon, 27 Feb 2017 07:32:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=RmgVb7Nf+sSMyl4HOgWt3GFTbi4hIVyo9p8B41VeR4I=;
	b=BxZMsP6SBwpVwWDsld+qOereTtkKUnyZKFYkKXEj/LKmVXgSPjU+Oym2gPBi5jv8pY
	279TYACLIpa61AUuyWsda4NPMaU1V/ELx/y23gbmBj1wPuXaUTDSR3VSa/u4i11wCrR5
	YZnJpccecQd2VOecU3umzDbHmMldpJjf6PNtzTb0H+/mjAunok0jIbAhNvkH+7XcV4bd
	ndr0T5HAOZ/zD7uQYydxzsK5+m/Hl+rX4bTvce1BRT1tgOdPr/e08b0aEt5Zm8boR0Bg
	OKCaEy5P3Dath7qwikLJZJ7aE5LGObhr1/57hjts1d48RWsk/WxVjQHZ6iR5xO8nVp/L
	8xcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=RmgVb7Nf+sSMyl4HOgWt3GFTbi4hIVyo9p8B41VeR4I=;
	b=uUETB9la2NY6FhJpv++clnzEG69hLH768dhyeIkRrekee8TRwI61utS8t/C4c13b8j
	PhTO2+vDwhdLPlXU8tfmIM8CJdvEnxLKQnJ+k/torvbvUWHz9U2F7A6aU/w3s/9HzhZs
	VHFc1I0Izkf5iIe2QwV42dVo+00/SDb2muNMUvJWwajZcHiJ50xSJwJenmXrQCZqbsXG
	6VbSIR4OwXIahzLrUd71EbrsvFjpWNRm5bkJTxhCX+MjFtoXfuLhxtZQIrNpBBr83+cP
	wIRORkrMspnHTAFC9KyoK3Tna5qn1EB237tcaagDx9eyeTZYCTkzl28XBCTRdca9o2m9
	PyeA==
X-Gm-Message-State: AMke39nUoVx8thzAsB/UJebJx6jJ9EJnCZLoeIWgNzCTJsnA/Qy+eW7PSPJabBWooBkw4t6DeaE/GPljmC6+Dw==
X-Received: by 10.31.65.17 with SMTP id o17mr4108277vka.33.1488209520610; Mon,
	27 Feb 2017 07:32:00 -0800 (PST)
MIME-Version: 1.0
References: <1736729449.4676062.1487865639993.ref@mail.yahoo.com>
	<1736729449.4676062.1487865639993@mail.yahoo.com>
	<229125734.2281203.1488194973248@mail.yahoo.com>
	<CAA91j0W++RPBGF3f67=8q7W06RqT8p9ox2mLxeRfBMraNCRhcg@mail.gmail.com>
	<CAEaD8JO_-d6v3qKVyQnBAN4bgfxBXF23P9xjMFeGtoBkbzvXLA@mail.gmail.com>
In-Reply-To: <CAEaD8JO_-d6v3qKVyQnBAN4bgfxBXF23P9xjMFeGtoBkbzvXLA@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 27 Feb 2017 15:31:50 +0000
Message-ID: <CAEaD8JMSmJXbn+WkkVEgBUQXin9JiE0AHfYipmcZAZ1fQ1tfww@mail.gmail.com>
Subject: Re: Loading DSDT table using 'acpi' or some memory write command?
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a114db698d3d601054984c75f
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c08::232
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
X-List-Received-Date: Mon, 27 Feb 2017 15:32:07 -0000

--001a114db698d3d601054984c75f
Content-Type: text/plain; charset=UTF-8

On Mon, Feb 27, 2017, 07:13 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
wrote:

> I reproduced the bug. I'm investigating
>
Apparently finish_boot_services rewrites acpi tables. It's possible to
workaround this, possibly by using acpi table protocol. But it's certainely
not for 2.02 at this point.

>
> On Mon, Feb 27, 2017, 05:53 Andrei Borzenkov <arvidjaar@gmail.com> wrote:
>
> On Mon, Feb 27, 2017 at 2:29 PM, Nando Eva <nando4eva@ymail.com> wrote:
> > @Andrei Borzenkov, I've confirmed that any of the following do not alter
> the
> > Win10 DSDT table across numerous Macbooks and my Dell E6540.
> >
> > acpi dsdt.aml
> > acpi --load-only dsdt dsdt.aml
> > acpi -2 dsdt.aml
> >
> > Followed by:
> > chainloader /efi/Microsoft/Boot/bootmgfw.efi
> >
> > Clover has a DSDT override function and using it works on my Dell E6540.
> > However it does it by writing to the UEFI firmware volume, which for
> > Macbooks, has had one test instance of bricking the system.
> >
> > Any chance of a simple  'load_dsdt [file]' command that acquires the
> > in-memory DSDT table address, checks it's size, then overwrites it with
> the
> > file name specified if it's the same size or smaller?
> >
>
> That's more or less what grub tries to do. We cannot really overwrite
> ACPI tables because they may be located in read-only memory, but it
> attempts to create EBDA and place new RSDP there and update EBDA
> address as well as update RSDP pointer in EFI system table. I would
> suggest trying to load something else (like Linux) and check whether
> it sees new or old table.
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--001a114db698d3d601054984c75f
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Mon, Feb 27, 2017, 0=
7:13 Vladimir &#39;phcoder&#39; Serbinenko &lt;<a href=3D"mailto:phcoder@gm=
ail.com">phcoder@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gma=
il_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-lef=
t:1ex">I reproduced the bug. I&#39;m investigating<br class=3D"gmail_msg"><=
/blockquote></div><div>Apparently finish_boot_services rewrites acpi tables=
. It&#39;s possible to workaround this, possibly by using acpi table protoc=
ol. But it&#39;s certainely not for 2.02 at this point.</div><div class=3D"=
gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;b=
order-left:1px #ccc solid;padding-left:1ex"><br class=3D"gmail_msg"><div cl=
ass=3D"gmail_quote gmail_msg"><div dir=3D"ltr" class=3D"gmail_msg">On Mon, =
Feb 27, 2017, 05:53 Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gmail.=
com" class=3D"gmail_msg" target=3D"_blank">arvidjaar@gmail.com</a>&gt; wrot=
e:<br class=3D"gmail_msg"></div><blockquote class=3D"gmail_quote gmail_msg"=
 style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On=
 Mon, Feb 27, 2017 at 2:29 PM, Nando Eva &lt;<a href=3D"mailto:nando4eva@ym=
ail.com" class=3D"gmail_msg" target=3D"_blank">nando4eva@ymail.com</a>&gt; =
wrote:<br class=3D"gmail_msg">
&gt; @Andrei Borzenkov, I&#39;ve confirmed that any of the following do not=
 alter the<br class=3D"gmail_msg">
&gt; Win10 DSDT table across numerous Macbooks and my Dell E6540.<br class=
=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt; acpi dsdt.aml<br class=3D"gmail_msg">
&gt; acpi --load-only dsdt dsdt.aml<br class=3D"gmail_msg">
&gt; acpi -2 dsdt.aml<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt; Followed by:<br class=3D"gmail_msg">
&gt; chainloader /efi/Microsoft/Boot/bootmgfw.efi<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt; Clover has a DSDT override function and using it works on my Dell E654=
0.<br class=3D"gmail_msg">
&gt; However it does it by writing to the UEFI firmware volume, which for<b=
r class=3D"gmail_msg">
&gt; Macbooks, has had one test instance of bricking the system.<br class=
=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt; Any chance of a simple=C2=A0 &#39;load_dsdt [file]&#39; command that a=
cquires the<br class=3D"gmail_msg">
&gt; in-memory DSDT table address, checks it&#39;s size, then overwrites it=
 with the<br class=3D"gmail_msg">
&gt; file name specified if it&#39;s the same size or smaller?<br class=3D"=
gmail_msg">
&gt;<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
That&#39;s more or less what grub tries to do. We cannot really overwrite<b=
r class=3D"gmail_msg">
ACPI tables because they may be located in read-only memory, but it<br clas=
s=3D"gmail_msg">
attempts to create EBDA and place new RSDP there and update EBDA<br class=
=3D"gmail_msg">
address as well as update RSDP pointer in EFI system table. I would<br clas=
s=3D"gmail_msg">
suggest trying to load something else (like Linux) and check whether<br cla=
ss=3D"gmail_msg">
it sees new or old table.<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
_______________________________________________<br class=3D"gmail_msg">
Grub-devel mailing list<br class=3D"gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_blank"=
>Grub-devel@gnu.org</a><br class=3D"gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/l=
istinfo/grub-devel</a><br class=3D"gmail_msg">
</blockquote></div></blockquote></div>

--001a114db698d3d601054984c75f--

