Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1crg29-0004Lq-Q1
	for mharc-grub-devel@gnu.org; Sat, 25 Mar 2017 03:22:45 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58065)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1crg26-0004LE-Dx
	for grub-devel@gnu.org; Sat, 25 Mar 2017 03:22:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1crg24-0000Jl-SS
	for grub-devel@gnu.org; Sat, 25 Mar 2017 03:22:42 -0400
Received: from mail-yw0-x22b.google.com ([2607:f8b0:4002:c05::22b]:32862)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1crg24-0000Jh-N7
	for grub-devel@gnu.org; Sat, 25 Mar 2017 03:22:40 -0400
Received: by mail-yw0-x22b.google.com with SMTP id v76so5903635ywg.0
	for <grub-devel@gnu.org>; Sat, 25 Mar 2017 00:22:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=Q1IBkoByzDE3EQ6q5u88K/tWlgkQ2cxftZVA/44GhvU=;
	b=ozXbUVlYKCu29bFT6joQ1GWT2iQm9AOMtjeMcgDy7fnrkbe41thf0HV2cuz9EdOBjo
	MEvD8fWfLEWvw5DgrPDnykqL39UqOrT5Ofem6UpToEOCE5SMGUxnlSS4rQq7h6dsXOOo
	9cxeu+raoARKPXMvj6azMcHxDzJve18ixff9Uc2UPc36klggdujQmBB6W5aFhTkI3wCC
	xJ2+Yw0hZ+/OdbKSiPry8EUsIEsv8KvWjAYPb503P3jGpV4Cxzyoy3s2s/mI8vhpCw6Q
	c7dVXcYA0981W9tE4ZmLPXCyQaOrgPT/t9VJBMf7Hjiy7GMHlszQExI3q3J6oATy4o2k
	gPYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=Q1IBkoByzDE3EQ6q5u88K/tWlgkQ2cxftZVA/44GhvU=;
	b=AbQzKqUXVFvktjiOEv2vm9iwDDMwAqUcsDHmxgG+r8moNRdsAIliICB++XVG0e7EwX
	f8zv6TVlZsXzE06GgT70Vhst60vWb75CAtZZ9Fypn9J9eUFYe62hV/FY2wXqy1oxK9MO
	ABWmZS82oyhXMgtXXNQSGIzNwbMOwizf6cwhIHH45/yQsWRDNrTABY5Q1iibhqgqDPqd
	DLFuNPUHSeLpXcJFsEAy+Va1p5M7E+ZF/QBbyV+DTXzD1fM7H1EQGkVhhXkB26nfGw2H
	Oy5BjY6oi9WaujeIm2RNwTTifGItS+eW94TZ0AaygM576/q7tM9aa85WwFuh7665XBRB
	T9og==
X-Gm-Message-State: AFeK/H2q0Hzfl4zZp+MQZ33f8FNWKdwDaKpZsAtIUQmWyTJlimbf57UNh703iJysITfaD68TqLTTSdqipw4Ntw==
X-Received: by 10.37.170.130 with SMTP id t2mr8905668ybi.182.1490426559849;
	Sat, 25 Mar 2017 00:22:39 -0700 (PDT)
MIME-Version: 1.0
References: <CAOifn+3JbejQo8i0-tBv2yrpy3DD1Y3hAxqLsed1WpHB+_2f9A@mail.gmail.com>
	<CAEaD8JNXAbrPxBVOfTY_f49L5ZmpFVP9N4oqF29j_1wM0=4+KA@mail.gmail.com>
	<CAOifn+3Q-89ZgVpU2kYoss3f1jvQ4_yE_1bLSqs3mJpLNVrYDw@mail.gmail.com>
	<CAEaD8JMus+jtMZmpc1zwjt-EeTOfQpdkyFXwR4bM0_YWRzk6nA@mail.gmail.com>
	<CAOifn+0nZHmqv1J03kw_SV6iBuYEj=vKMuwW8WbT6x1XADPnFA@mail.gmail.com>
	<CAEaD8JNh9KX53NsWixVYbQD-2DXbmEB6dnjBf34585NpF_nSGg@mail.gmail.com>
	<CAOifn+3VAAcYjRK-H7MrEMaG7Vnuas=JzR7CCaCYTBZpN9usYA@mail.gmail.com>
	<CAA91j0UpL5386K=PxxLvL5n9QLfjKLtdTa1YiiaT0-QSHxdRhQ@mail.gmail.com>
	<CAOifn+1Gty=StO881XV+aFXTuzWTr=NXo+AqVJpCsj5bafPyjg@mail.gmail.com>
	<CAOifn+3QQ_ZXsSbfS9XB3Y8GBqTX-dzpHHjvkWjmu2jj0e3ZFQ@mail.gmail.com>
	<CAEaD8JO3_nhinE4cfLYM8vJRSZ141t9syTFKkQn7ZCYtPfLcLg@mail.gmail.com>
	<CAOifn+2XVFQ7G-WurXf-K3oyTZbipUkOVLFfrMmKgjeK9AQRrA@mail.gmail.com>
	<3ea263ba-ca33-8548-15d3-878e4bd523bc@gmail.com>
	<CAOifn+1a_diBz0+2Zyjd9M1oXc7Z2JWW5tybFKSShr2+0feAQw@mail.gmail.com>
	<4ba59bb8-f123-badc-f027-b6d7afe322e1@gmail.com>
In-Reply-To: <4ba59bb8-f123-badc-f027-b6d7afe322e1@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 25 Mar 2017 07:22:29 +0000
Message-ID: <CAEaD8JOWBKmq2_6oauWwvy_TcmyZDACx2ciP=+pSsNEnueL4JA@mail.gmail.com>
Subject: Re: cbfsdisk not found
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=94eb2c18f8a2a9e9fc054b88f9cc
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4002:c05::22b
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
X-List-Received-Date: Sat, 25 Mar 2017 07:22:44 -0000

--94eb2c18f8a2a9e9fc054b88f9cc
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Sat, Mar 25, 2017, 00:16 Andrei Borzenkov <arvidjaar@gmail.com> wrote:

> 24.03.2017 21:38, Gailu Singh =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> > This is how it is calculated in coreboot
> >
> >
> https://review.coreboot.org:4430/cgit/coreboot.git/tree/src/lib/cbfs.c?id=
=3Drefs/heads/master#n268
> >
> > ___FMAP__COREBOOT_BASE and ___FMAP__COREBOOT_SIZE are based on values
> > available in fmd files (depending on 8MB/16Mb coreboot).
> >
> >
> > #grep -r FMAP__COREBOOT_BASE src/lib/cbfs.c: size_t fmap_top =3D
> > ___FMAP__COREBOOT_BASE + ___FMAP__COREBOOT_SIZE;
> > build/fmap_config.h:#define ___FMAP__COREBOOT_BASE 0x300800
> >
> > #grep -r FMAP__COREBOOT_SIZE
> > src/soc/intel/baytrail/romstage/cache_as_ram.inc:#define CODE_CACHE_SIZ=
E
> >  _ALIGN_UP_POW2(___FMAP__COREBOOT_SIZE)
> > src/lib/cbfs.c: size_t fmap_top =3D ___FMAP__COREBOOT_BASE +
> > ___FMAP__COREBOOT_SIZE;
> > build/fmap_config.h:#define ___FMAP__COREBOOT_SIZE 0xc1d800
> >
> > #cat src/mainboard/intel/leafhill/leafhill.16384.fmd
> > FLASH 16M {
> > SI_DESC@0x0 0x1000
> > IFWI@0x1000 0x2ff000
> > FMAP@0x300000 0x800
> > COREBOOT(CBFS)@0x300800 0xc1d800
> > UNIFIED_MRC_CACHE@0xf1e000 0x21000 {
> > RECOVERY_MRC_CACHE@0x0 0x10000
> > RW_MRC_CACHE@0x10000 0x10000
> > RW_VAR_MRC_CACHE@0x20000 0x1000
> > }
> > BIOS_UNUSABLE@0xf3f000 0x40000
> > DEVICE_EXTENSION@0xf7f000 0x7f000
> > UNUSED_HOLE@0xfff000 0x1000
> > }
> >
> >
>
> How does it help us? We have no idea which board grub currently runs on.
> Do you suggest scanning the whole memory for "__FMAP__" signature?
>
I think it ends up at constant offset from the end of ROM

> "
> >
> >
> >
> >
> >
> > On Fri, Mar 24, 2017 at 11:12 PM, Andrei Borzenkov <arvidjaar@gmail.com=
>
> > wrote:
> >
> >> 24.03.2017 20:32, Gailu Singh =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> >>>>> Could you please reference the solution for future users with the
> same
> >>> problem?
> >>> Sure. Infect I should have detailed it without asking. Sorry for that=
.
> >>>
> >>> Solution can be referenced to following thread in coreboot mailing li=
st
> >>> that provide details of memory mapping on the board answered by Adria=
n
> >>>
> >>> https://www.coreboot.org/pipermail/coreboot/2017-March/083681.html
> >>>
> >>
> >> Enters FMAP ... I like the
> >>
> >> "However, you'd have to know where the FMAP is in order to parse thing=
s"
> >>
> >> And how should we know this location?
> >>
> >> _______________________________________________
> >> Grub-devel mailing list
> >> Grub-devel@gnu.org
> >> https://lists.gnu.org/mailman/listinfo/grub-devel
> >>
> >
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--94eb2c18f8a2a9e9fc054b88f9cc
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Sat, Mar 25, 2017, 0=
0:16 Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@=
gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">24.03.20=
17 21:38, Gailu Singh =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br class=3D"gmail_msg=
">
&gt; This is how it is calculated in coreboot<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt; <a href=3D"https://review.coreboot.org:4430/cgit/coreboot.git/tree/src=
/lib/cbfs.c?id=3Drefs/heads/master#n268" rel=3D"noreferrer" class=3D"gmail_=
msg" target=3D"_blank">https://review.coreboot.org:4430/cgit/coreboot.git/t=
ree/src/lib/cbfs.c?id=3Drefs/heads/master#n268</a><br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt; ___FMAP__COREBOOT_BASE and ___FMAP__COREBOOT_SIZE are based on values<=
br class=3D"gmail_msg">
&gt; available in fmd files (depending on 8MB/16Mb coreboot).<br class=3D"g=
mail_msg">
&gt;<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt; #grep -r FMAP__COREBOOT_BASE src/lib/cbfs.c: size_t fmap_top =3D<br cl=
ass=3D"gmail_msg">
&gt; ___FMAP__COREBOOT_BASE + ___FMAP__COREBOOT_SIZE;<br class=3D"gmail_msg=
">
&gt; build/fmap_config.h:#define ___FMAP__COREBOOT_BASE 0x300800<br class=
=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt; #grep -r FMAP__COREBOOT_SIZE<br class=3D"gmail_msg">
&gt; src/soc/intel/baytrail/romstage/cache_as_ram.inc:#define CODE_CACHE_SI=
ZE<br class=3D"gmail_msg">
&gt;=C2=A0 _ALIGN_UP_POW2(___FMAP__COREBOOT_SIZE)<br class=3D"gmail_msg">
&gt; src/lib/cbfs.c: size_t fmap_top =3D ___FMAP__COREBOOT_BASE +<br class=
=3D"gmail_msg">
&gt; ___FMAP__COREBOOT_SIZE;<br class=3D"gmail_msg">
&gt; build/fmap_config.h:#define ___FMAP__COREBOOT_SIZE 0xc1d800<br class=
=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt; #cat src/mainboard/intel/leafhill/leafhill.16384.fmd<br class=3D"gmail=
_msg">
&gt; FLASH 16M {<br class=3D"gmail_msg">
&gt; SI_DESC@0x0 0x1000<br class=3D"gmail_msg">
&gt; IFWI@0x1000 0x2ff000<br class=3D"gmail_msg">
&gt; FMAP@0x300000 0x800<br class=3D"gmail_msg">
&gt; COREBOOT(CBFS)@0x300800 0xc1d800<br class=3D"gmail_msg">
&gt; UNIFIED_MRC_CACHE@0xf1e000 0x21000 {<br class=3D"gmail_msg">
&gt; RECOVERY_MRC_CACHE@0x0 0x10000<br class=3D"gmail_msg">
&gt; RW_MRC_CACHE@0x10000 0x10000<br class=3D"gmail_msg">
&gt; RW_VAR_MRC_CACHE@0x20000 0x1000<br class=3D"gmail_msg">
&gt; }<br class=3D"gmail_msg">
&gt; BIOS_UNUSABLE@0xf3f000 0x40000<br class=3D"gmail_msg">
&gt; DEVICE_EXTENSION@0xf7f000 0x7f000<br class=3D"gmail_msg">
&gt; UNUSED_HOLE@0xfff000 0x1000<br class=3D"gmail_msg">
&gt; }<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
How does it help us? We have no idea which board grub currently runs on.<br=
 class=3D"gmail_msg">
Do you suggest scanning the whole memory for &quot;__FMAP__&quot; signature=
?<br class=3D"gmail_msg"></blockquote></div><div>I think it ends up at cons=
tant offset from the end of ROM</div><div class=3D"gmail_quote"><blockquote=
 class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc soli=
d;padding-left:1ex">
&quot;<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt; On Fri, Mar 24, 2017 at 11:12 PM, Andrei Borzenkov &lt;<a href=3D"mail=
to:arvidjaar@gmail.com" class=3D"gmail_msg" target=3D"_blank">arvidjaar@gma=
il.com</a>&gt;<br class=3D"gmail_msg">
&gt; wrote:<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt;&gt; 24.03.2017 20:32, Gailu Singh =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br c=
lass=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt; Could you please reference the solution for future use=
rs with the same<br class=3D"gmail_msg">
&gt;&gt;&gt; problem?<br class=3D"gmail_msg">
&gt;&gt;&gt; Sure. Infect I should have detailed it without asking. Sorry f=
or that.<br class=3D"gmail_msg">
&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt; Solution can be referenced to following thread in coreboot mai=
ling list<br class=3D"gmail_msg">
&gt;&gt;&gt; that provide details of memory mapping on the board answered b=
y Adrian<br class=3D"gmail_msg">
&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt; <a href=3D"https://www.coreboot.org/pipermail/coreboot/2017-Ma=
rch/083681.html" rel=3D"noreferrer" class=3D"gmail_msg" target=3D"_blank">h=
ttps://www.coreboot.org/pipermail/coreboot/2017-March/083681.html</a><br cl=
ass=3D"gmail_msg">
&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; Enters FMAP ... I like the<br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; &quot;However, you&#39;d have to know where the FMAP is in order t=
o parse things&quot;<br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; And how should we know this location?<br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; _______________________________________________<br class=3D"gmail_=
msg">
&gt;&gt; Grub-devel mailing list<br class=3D"gmail_msg">
&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=
=3D"_blank">Grub-devel@gnu.org</a><br class=3D"gmail_msg">
&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=
=3D"noreferrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org=
/mailman/listinfo/grub-devel</a><br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt; _______________________________________________<br class=3D"gmail_msg"=
>
&gt; Grub-devel mailing list<br class=3D"gmail_msg">
&gt; <a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_b=
lank">Grub-devel@gnu.org</a><br class=3D"gmail_msg">
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"n=
oreferrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mail=
man/listinfo/grub-devel</a><br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
_______________________________________________<br class=3D"gmail_msg">
Grub-devel mailing list<br class=3D"gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_blank"=
>Grub-devel@gnu.org</a><br class=3D"gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/l=
istinfo/grub-devel</a><br class=3D"gmail_msg">
</blockquote></div>

--94eb2c18f8a2a9e9fc054b88f9cc--

