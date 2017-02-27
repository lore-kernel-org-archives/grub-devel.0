Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ciMzL-0004aA-6c
	for mharc-grub-devel@gnu.org; Mon, 27 Feb 2017 10:13:23 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49995)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ciMzI-0004Xe-Fn
	for grub-devel@gnu.org; Mon, 27 Feb 2017 10:13:21 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ciMzH-0005fs-6O
	for grub-devel@gnu.org; Mon, 27 Feb 2017 10:13:20 -0500
Received: from mail-ua0-x235.google.com ([2607:f8b0:400c:c08::235]:33599)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1ciMzH-0005fm-0z
	for grub-devel@gnu.org; Mon, 27 Feb 2017 10:13:19 -0500
Received: by mail-ua0-x235.google.com with SMTP id e4so25088814uae.0
	for <grub-devel@gnu.org>; Mon, 27 Feb 2017 07:13:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=tdDHmgU0tKYUS6IwAWxDfqTI35JpBYmSpl8HM2fmx2w=;
	b=tdrQPGMv/fu9LQoAe7pLyBTvobrcfxV6zrIweSTm5/+nBo94PfNCmHMguR6GYy9YsC
	fjRQ4BG7ikPeG7enMwrqqShQtxpZgbjZzNAde2mk+JRl5pGaTVXHMpwHpEKXl19ZXtKl
	wiSlNwSGrEFt8Qw32uagalAhaNE4ygZCe8gaw+A1pBxYXYN0tR4nFo0QxjOw0qMDKMPU
	hUtBdenfWQTa5zpJclUVuuw3reCf5d+x2L2SOBWErRu5o1FehGK803zBYT1alRzaJ+dq
	RUUzZ7Dc7Yi75sqmEjzH9ZtrHBi4qa6KBJs90is85DhdPYl3TKYRAlTVrfZjjvQCJa1A
	OOMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=tdDHmgU0tKYUS6IwAWxDfqTI35JpBYmSpl8HM2fmx2w=;
	b=asmLIyERa5D+Zv1kYDJwpEwdnLwMDlqUl9Z8QqpkmlDLkrqqWlQR4/QxN0Z8rOaLmy
	S4ZksbuKL3VHWRM1VqFl4bvFXaUDSQRCwyo6MBTlbAWxh5Fau1sHdyFuqvtyBeVZq6Xg
	gumtpdHGV/tmposX0BauTigQpNm4hW8Go/cLy+DTLTl/+XLVvCYL5rQBsUtclk8VBFZF
	suHh5cb2x1w2rID/ULfBvxD53UaRdmCSWe9d6SuPcGvI+qZWUt4h1QMPUPVDLdjzPqJh
	iH4Wq4hfZiQM0nROen9PQ39xexCoH2xBwq/PwpjWhTYdGL9nf3yFiUt0kYe3AXmxRrt3
	ERxw==
X-Gm-Message-State: AMke39n5KnZc88HCyUSpUW+vw89WwWurnL/p3P41q5ObblBJHndS1wVMKLQ8Xepp1wNU/+wxowOzmBxJsjHjJg==
X-Received: by 10.31.13.76 with SMTP id 73mr7111876vkn.154.1488208398170; Mon,
	27 Feb 2017 07:13:18 -0800 (PST)
MIME-Version: 1.0
References: <1736729449.4676062.1487865639993.ref@mail.yahoo.com>
	<1736729449.4676062.1487865639993@mail.yahoo.com>
	<229125734.2281203.1488194973248@mail.yahoo.com>
	<CAA91j0W++RPBGF3f67=8q7W06RqT8p9ox2mLxeRfBMraNCRhcg@mail.gmail.com>
In-Reply-To: <CAA91j0W++RPBGF3f67=8q7W06RqT8p9ox2mLxeRfBMraNCRhcg@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 27 Feb 2017 15:13:07 +0000
Message-ID: <CAEaD8JO_-d6v3qKVyQnBAN4bgfxBXF23P9xjMFeGtoBkbzvXLA@mail.gmail.com>
Subject: Re: Loading DSDT table using 'acpi' or some memory write command?
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11440db8eccbbf05498484c5
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c08::235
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
X-List-Received-Date: Mon, 27 Feb 2017 15:13:21 -0000

--001a11440db8eccbbf05498484c5
Content-Type: text/plain; charset=UTF-8

I reproduced the bug. I'm investigating

On Mon, Feb 27, 2017, 05:53 Andrei Borzenkov <arvidjaar@gmail.com> wrote:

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

--001a11440db8eccbbf05498484c5
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

I reproduced the bug. I&#39;m investigating<br><br><div class=3D"gmail_quot=
e"><div dir=3D"ltr">On Mon, Feb 27, 2017, 05:53 Andrei Borzenkov &lt;<a hre=
f=3D"mailto:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt; wrote:<br></di=
v><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:=
1px #ccc solid;padding-left:1ex">On Mon, Feb 27, 2017 at 2:29 PM, Nando Eva=
 &lt;<a href=3D"mailto:nando4eva@ymail.com" class=3D"gmail_msg" target=3D"_=
blank">nando4eva@ymail.com</a>&gt; wrote:<br class=3D"gmail_msg">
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
</blockquote></div>

--001a11440db8eccbbf05498484c5--

