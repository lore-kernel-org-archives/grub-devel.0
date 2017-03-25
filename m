Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1crgLI-0007Di-Az
	for mharc-grub-devel@gnu.org; Sat, 25 Mar 2017 03:42:32 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60330)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1crgLF-0007DY-Ki
	for grub-devel@gnu.org; Sat, 25 Mar 2017 03:42:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1crgLE-0004hq-D4
	for grub-devel@gnu.org; Sat, 25 Mar 2017 03:42:29 -0400
Received: from mail-yw0-x232.google.com ([2607:f8b0:4002:c05::232]:33275)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1crgLE-0004hm-7L
	for grub-devel@gnu.org; Sat, 25 Mar 2017 03:42:28 -0400
Received: by mail-yw0-x232.google.com with SMTP id v76so6025765ywg.0
	for <grub-devel@gnu.org>; Sat, 25 Mar 2017 00:42:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=FYthdTf6gPkyorZLdf5wInhF9p3AhqYXLCPFGiH8iAY=;
	b=XI6DYwdEHALjWgqdDwBubfZw62VVTSJmjX40l/BtCxrRWj6yzVxRXuEPenIFMYd8HF
	uW13fsPVnyuDKM/u+aJ1nSe0sCIIrje1d5BF4AjAUqoZxty3smumW6BJd+H6Aa35RUij
	beqxxWJmvGhgrKR+m7ufnDQm8exXDc/DFE4vZaIDnaPYtgdNlaiVMnKvK6vuEpnyFfds
	xTxpqnWseYc9Lu2MeS6Mnm82Py5R2Dcyyj/8WjnFYq9nZyeTKUS13IuzN05/htUW+ALX
	ZgvjWOeugWeYhVXFGaMg/l5L72qU37P2Y53bA57IQ3WzdxkiC1VbWZe+Bk0ZMA/aLbnu
	TlRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=FYthdTf6gPkyorZLdf5wInhF9p3AhqYXLCPFGiH8iAY=;
	b=r+GSRS9kDZZ6wFg8Uz4c2Wf3zcTMxLjQxXh61FJCdi1tv/ynZp9IwvMdXmCredQE/q
	F62elKAYkRYW/0HhjMO9sOjz45goYxQDDPv5YO64ibq3psR2bDtYZZAC6tfo8RRPXMwx
	d/r1+gvUeSow17U9AOgAcdZ5mE1kpFbdAyLyEP3eGRfaSTTr1vcremnafD87iRA75PJ1
	1X58XG82ZUBRvsltiKqGNe/Yl2+SjjINfFT3CbpR9cf9kGT+CEg14NcsUv4smL/SZxoo
	oDnFeP1o6g9BsCUJml9l0rKLDsJWny+s45ZtKGYl651/DVx/EP4R6aF9HGGx/HQOR49W
	P5Bw==
X-Gm-Message-State: AFeK/H299fGhpFrU3qcZ5cAOmWHRB2wbq+ZBhPqmjAr24rGXSXVLcfoZKArrUVJqXfIH1xnZIJsY7gxpXBhKzA==
X-Received: by 10.13.221.19 with SMTP id g19mr8816578ywe.21.1490427747503;
	Sat, 25 Mar 2017 00:42:27 -0700 (PDT)
MIME-Version: 1.0
References: <CAOifn+3JbejQo8i0-tBv2yrpy3DD1Y3hAxqLsed1WpHB+_2f9A@mail.gmail.com>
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
	<CAEaD8JOWBKmq2_6oauWwvy_TcmyZDACx2ciP=+pSsNEnueL4JA@mail.gmail.com>
	<2409fcc3-bfe7-1372-d1dd-fd1203e0a344@gmail.com>
In-Reply-To: <2409fcc3-bfe7-1372-d1dd-fd1203e0a344@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 25 Mar 2017 07:42:16 +0000
Message-ID: <CAEaD8JMGt7g_hhLfAUSnF4KMUULVN4m0OtsSt=BYL2+O5LhtNQ@mail.gmail.com>
Subject: Re: cbfsdisk not found
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=94eb2c064ed274155d054b894069
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4002:c05::232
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
X-List-Received-Date: Sat, 25 Mar 2017 07:42:30 -0000

--94eb2c064ed274155d054b894069
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Sat, Mar 25, 2017, 00:40 Andrei Borzenkov <arvidjaar@gmail.com> wrote:

> 25.03.2017 10:22, Vladimir 'phcoder' Serbinenko =D0=BF=D0=B8=D1=88=D0=B5=
=D1=82:
> > On Sat, Mar 25, 2017, 00:16 Andrei Borzenkov <arvidjaar@gmail.com>
> wrote:
> >
> >> 24.03.2017 21:38, Gailu Singh =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> >>> This is how it is calculated in coreboot
> >>>
> >>>
> >>
> https://review.coreboot.org:4430/cgit/coreboot.git/tree/src/lib/cbfs.c?id=
=3Drefs/heads/master#n268
> >>>
> >>> ___FMAP__COREBOOT_BASE and ___FMAP__COREBOOT_SIZE are based on values
> >>> available in fmd files (depending on 8MB/16Mb coreboot).
> >>>
> >>>
> >>> #grep -r FMAP__COREBOOT_BASE src/lib/cbfs.c: size_t fmap_top =3D
> >>> ___FMAP__COREBOOT_BASE + ___FMAP__COREBOOT_SIZE;
> >>> build/fmap_config.h:#define ___FMAP__COREBOOT_BASE 0x300800
> >>>
> >>> #grep -r FMAP__COREBOOT_SIZE
> >>> src/soc/intel/baytrail/romstage/cache_as_ram.inc:#define
> CODE_CACHE_SIZE
> >>>  _ALIGN_UP_POW2(___FMAP__COREBOOT_SIZE)
> >>> src/lib/cbfs.c: size_t fmap_top =3D ___FMAP__COREBOOT_BASE +
> >>> ___FMAP__COREBOOT_SIZE;
> >>> build/fmap_config.h:#define ___FMAP__COREBOOT_SIZE 0xc1d800
> >>>
> >>> #cat src/mainboard/intel/leafhill/leafhill.16384.fmd
> >>> FLASH 16M {
> >>> SI_DESC@0x0 0x1000
> >>> IFWI@0x1000 0x2ff000
> >>> FMAP@0x300000 0x800
> >>> COREBOOT(CBFS)@0x300800 0xc1d800
> >>> UNIFIED_MRC_CACHE@0xf1e000 0x21000 {
> >>> RECOVERY_MRC_CACHE@0x0 0x10000
> >>> RW_MRC_CACHE@0x10000 0x10000
> >>> RW_VAR_MRC_CACHE@0x20000 0x1000
> >>> }
> >>> BIOS_UNUSABLE@0xf3f000 0x40000
> >>> DEVICE_EXTENSION@0xf7f000 0x7f000
> >>> UNUSED_HOLE@0xfff000 0x1000
> >>> }
> >>>
> >>>
> >>
> >> How does it help us? We have no idea which board grub currently runs o=
n.
> >> Do you suggest scanning the whole memory for "__FMAP__" signature?
> >>
> > I think it ends up at constant offset from the end of ROM
> >
>
> But we do not know the end of ROM in general case, that is the problem.
>
ROM is an overloaded term in this case. I mean the whole ROM, not just the
BIOS section that contains coreboot and cbfs

>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--94eb2c064ed274155d054b894069
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Sat, Mar 25, 2017, 0=
0:40 Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@=
gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">25.03.20=
17 10:22, Vladimir &#39;phcoder&#39; Serbinenko =D0=BF=D0=B8=D1=88=D0=B5=D1=
=82:<br class=3D"gmail_msg">
&gt; On Sat, Mar 25, 2017, 00:16 Andrei Borzenkov &lt;<a href=3D"mailto:arv=
idjaar@gmail.com" class=3D"gmail_msg" target=3D"_blank">arvidjaar@gmail.com=
</a>&gt; wrote:<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt;&gt; 24.03.2017 21:38, Gailu Singh =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br c=
lass=3D"gmail_msg">
&gt;&gt;&gt; This is how it is calculated in coreboot<br class=3D"gmail_msg=
">
&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; <a href=3D"https://review.coreboot.org:4430/cgit/coreboot.git/tree=
/src/lib/cbfs.c?id=3Drefs/heads/master#n268" rel=3D"noreferrer" class=3D"gm=
ail_msg" target=3D"_blank">https://review.coreboot.org:4430/cgit/coreboot.g=
it/tree/src/lib/cbfs.c?id=3Drefs/heads/master#n268</a><br class=3D"gmail_ms=
g">
&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt; ___FMAP__COREBOOT_BASE and ___FMAP__COREBOOT_SIZE are based on=
 values<br class=3D"gmail_msg">
&gt;&gt;&gt; available in fmd files (depending on 8MB/16Mb coreboot).<br cl=
ass=3D"gmail_msg">
&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt; #grep -r FMAP__COREBOOT_BASE src/lib/cbfs.c: size_t fmap_top =
=3D<br class=3D"gmail_msg">
&gt;&gt;&gt; ___FMAP__COREBOOT_BASE + ___FMAP__COREBOOT_SIZE;<br class=3D"g=
mail_msg">
&gt;&gt;&gt; build/fmap_config.h:#define ___FMAP__COREBOOT_BASE 0x300800<br=
 class=3D"gmail_msg">
&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt; #grep -r FMAP__COREBOOT_SIZE<br class=3D"gmail_msg">
&gt;&gt;&gt; src/soc/intel/baytrail/romstage/cache_as_ram.inc:#define CODE_=
CACHE_SIZE<br class=3D"gmail_msg">
&gt;&gt;&gt;=C2=A0 _ALIGN_UP_POW2(___FMAP__COREBOOT_SIZE)<br class=3D"gmail=
_msg">
&gt;&gt;&gt; src/lib/cbfs.c: size_t fmap_top =3D ___FMAP__COREBOOT_BASE +<b=
r class=3D"gmail_msg">
&gt;&gt;&gt; ___FMAP__COREBOOT_SIZE;<br class=3D"gmail_msg">
&gt;&gt;&gt; build/fmap_config.h:#define ___FMAP__COREBOOT_SIZE 0xc1d800<br=
 class=3D"gmail_msg">
&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt; #cat src/mainboard/intel/leafhill/leafhill.16384.fmd<br class=
=3D"gmail_msg">
&gt;&gt;&gt; FLASH 16M {<br class=3D"gmail_msg">
&gt;&gt;&gt; SI_DESC@0x0 0x1000<br class=3D"gmail_msg">
&gt;&gt;&gt; IFWI@0x1000 0x2ff000<br class=3D"gmail_msg">
&gt;&gt;&gt; FMAP@0x300000 0x800<br class=3D"gmail_msg">
&gt;&gt;&gt; COREBOOT(CBFS)@0x300800 0xc1d800<br class=3D"gmail_msg">
&gt;&gt;&gt; UNIFIED_MRC_CACHE@0xf1e000 0x21000 {<br class=3D"gmail_msg">
&gt;&gt;&gt; RECOVERY_MRC_CACHE@0x0 0x10000<br class=3D"gmail_msg">
&gt;&gt;&gt; RW_MRC_CACHE@0x10000 0x10000<br class=3D"gmail_msg">
&gt;&gt;&gt; RW_VAR_MRC_CACHE@0x20000 0x1000<br class=3D"gmail_msg">
&gt;&gt;&gt; }<br class=3D"gmail_msg">
&gt;&gt;&gt; BIOS_UNUSABLE@0xf3f000 0x40000<br class=3D"gmail_msg">
&gt;&gt;&gt; DEVICE_EXTENSION@0xf7f000 0x7f000<br class=3D"gmail_msg">
&gt;&gt;&gt; UNUSED_HOLE@0xfff000 0x1000<br class=3D"gmail_msg">
&gt;&gt;&gt; }<br class=3D"gmail_msg">
&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; How does it help us? We have no idea which board grub currently ru=
ns on.<br class=3D"gmail_msg">
&gt;&gt; Do you suggest scanning the whole memory for &quot;__FMAP__&quot; =
signature?<br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt; I think it ends up at constant offset from the end of ROM<br class=3D"=
gmail_msg">
&gt;<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
But we do not know the end of ROM in general case, that is the problem.<br =
class=3D"gmail_msg"></blockquote></div><div>ROM is an overloaded term in th=
is case. I mean the whole ROM, not just the BIOS section that contains core=
boot and cbfs</div><div class=3D"gmail_quote"><blockquote class=3D"gmail_qu=
ote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex=
">
<br class=3D"gmail_msg">
_______________________________________________<br class=3D"gmail_msg">
Grub-devel mailing list<br class=3D"gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_blank"=
>Grub-devel@gnu.org</a><br class=3D"gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/l=
istinfo/grub-devel</a><br class=3D"gmail_msg">
</blockquote></div>

--94eb2c064ed274155d054b894069--

