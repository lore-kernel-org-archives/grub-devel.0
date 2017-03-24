Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1crU6k-0003Nq-9M
	for mharc-grub-devel@gnu.org; Fri, 24 Mar 2017 14:38:42 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51959)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gailu96@gmail.com>) id 1crU6h-0003NF-Hn
	for grub-devel@gnu.org; Fri, 24 Mar 2017 14:38:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gailu96@gmail.com>) id 1crU6g-0003xh-D1
	for grub-devel@gnu.org; Fri, 24 Mar 2017 14:38:39 -0400
Received: from mail-vk0-x229.google.com ([2607:f8b0:400c:c05::229]:36172)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <gailu96@gmail.com>) id 1crU6g-0003xZ-7L
	for grub-devel@gnu.org; Fri, 24 Mar 2017 14:38:38 -0400
Received: by mail-vk0-x229.google.com with SMTP id s68so12943197vke.3
	for <grub-devel@gnu.org>; Fri, 24 Mar 2017 11:38:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to; 
	bh=vF6bSReJ1H710hkFTrFtgEqJ2+9GBcAw6aq1Z7837vo=;
	b=qYZsKUHnvPtQKzJ7LlhNTx02HoNzti6XQkqW+gC7WP7b6z7viXNdyfxm0RTyIfymT9
	+jW9oETePcvpd+werHsnzpYGlpTPyCtLyLZS5QaIwKRixVMrYDiptyNR28DScY4B/GyS
	Y1CcW2N+Vne3QKzZAKqDbFD3Cc5MCUA2quWxwNFSj11XmCNLBFVnpXt12aUXbD2s9DFi
	Rx4cEbRkd4ud7pDjuU4NlVgpiAm8mNBHXDTVyHQJwWsjxSbSY/8HJaRxO1Y3YN8hzD5j
	FkJmvhOUCHcKgDsO222jN7fIkH+CHGKh3M7gB8SstL5uJtNlL4r4TcGuVIL4bbbboer/
	z2Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to;
	bh=vF6bSReJ1H710hkFTrFtgEqJ2+9GBcAw6aq1Z7837vo=;
	b=oMpqzYOOZj659d3I35RIbgs7Cwu9EWpSqK51gIFZEyZd06ZmKD7FDRrfdHoYgBMmkn
	czaumD0GSGN3GWrTOdfI8PCbR9tdczPNWg4ogN5mYDZfPhEK1CQVQpjwdzz2+4fzhtqn
	cychEqwlLahx3rDA16AW3TkvcSoFSGk1UFrAgObG4xQ7fLra6iBGgIDMT9vZjnJEdxg+
	hh7RcCNlJ4eXCvk2l5xION0Yz+39/3BATROHcMHnHUaqZuWi/qXpSL3t/aB6IDx92PHZ
	Pw/wtsa6dQ7k/kc8IKOK4QIIJWMnKsOv9W2UHj5mMyccyLCoroXAbZ+WCid4MOfeHsY3
	n9Eg==
X-Gm-Message-State: AFeK/H254g8+kUbZyQZHpPsnCW/eXGSwumm9rqLiPYQtcohhWtGeTTBU1YV2JJ64Mw4shCMOTLwyFZ1AvcutFw==
X-Received: by 10.31.183.19 with SMTP id h19mr3971820vkf.110.1490380717362;
	Fri, 24 Mar 2017 11:38:37 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.159.54.240 with HTTP; Fri, 24 Mar 2017 11:38:36 -0700 (PDT)
In-Reply-To: <3ea263ba-ca33-8548-15d3-878e4bd523bc@gmail.com>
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
From: Gailu Singh <gailu96@gmail.com>
Date: Sat, 25 Mar 2017 00:08:36 +0530
Message-ID: <CAOifn+1a_diBz0+2Zyjd9M1oXc7Z2JWW5tybFKSShr2+0feAQw@mail.gmail.com>
Subject: Re: cbfsdisk not found
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a1143a44a3d203b054b7e4dce
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c05::229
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
X-List-Received-Date: Fri, 24 Mar 2017 18:38:41 -0000

--001a1143a44a3d203b054b7e4dce
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

This is how it is calculated in coreboot

https://review.coreboot.org:4430/cgit/coreboot.git/tree/src/lib/cbfs.c?id=
=3Drefs/heads/master#n268

___FMAP__COREBOOT_BASE and ___FMAP__COREBOOT_SIZE are based on values
available in fmd files (depending on 8MB/16Mb coreboot).


#grep -r FMAP__COREBOOT_BASE src/lib/cbfs.c: size_t fmap_top =3D
___FMAP__COREBOOT_BASE + ___FMAP__COREBOOT_SIZE;
build/fmap_config.h:#define ___FMAP__COREBOOT_BASE 0x300800

#grep -r FMAP__COREBOOT_SIZE
src/soc/intel/baytrail/romstage/cache_as_ram.inc:#define CODE_CACHE_SIZE
 _ALIGN_UP_POW2(___FMAP__COREBOOT_SIZE)
src/lib/cbfs.c: size_t fmap_top =3D ___FMAP__COREBOOT_BASE +
___FMAP__COREBOOT_SIZE;
build/fmap_config.h:#define ___FMAP__COREBOOT_SIZE 0xc1d800

#cat src/mainboard/intel/leafhill/leafhill.16384.fmd
FLASH 16M {
SI_DESC@0x0 0x1000
IFWI@0x1000 0x2ff000
FMAP@0x300000 0x800
COREBOOT(CBFS)@0x300800 0xc1d800
UNIFIED_MRC_CACHE@0xf1e000 0x21000 {
RECOVERY_MRC_CACHE@0x0 0x10000
RW_MRC_CACHE@0x10000 0x10000
RW_VAR_MRC_CACHE@0x20000 0x1000
}
BIOS_UNUSABLE@0xf3f000 0x40000
DEVICE_EXTENSION@0xf7f000 0x7f000
UNUSED_HOLE@0xfff000 0x1000
}







On Fri, Mar 24, 2017 at 11:12 PM, Andrei Borzenkov <arvidjaar@gmail.com>
wrote:

> 24.03.2017 20:32, Gailu Singh =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> >>> Could you please reference the solution for future users with the sam=
e
> > problem?
> > Sure. Infect I should have detailed it without asking. Sorry for that.
> >
> > Solution can be referenced to following thread in coreboot mailing list
> > that provide details of memory mapping on the board answered by Adrian
> >
> > https://www.coreboot.org/pipermail/coreboot/2017-March/083681.html
> >
>
> Enters FMAP ... I like the
>
> "However, you'd have to know where the FMAP is in order to parse things"
>
> And how should we know this location?
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a1143a44a3d203b054b7e4dce
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>This is how it is calculated in coreboot</div><div><b=
r></div><a href=3D"https://review.coreboot.org:4430/cgit/coreboot.git/tree/=
src/lib/cbfs.c?id=3Drefs/heads/master#n268">https://review.coreboot.org:443=
0/cgit/coreboot.git/tree/src/lib/cbfs.c?id=3Drefs/heads/master#n268</a><div=
><br></div><div><pre style=3D"padding:0px;margin-top:0px;margin-bottom:0px;=
color:rgb(0,0,0);font-size:13.3333px"><code>___FMAP__COREBOOT_BASE and ___F=
MAP__COREBOOT_SIZE are based on values available in fmd files (depending on=
 8MB/16Mb coreboot).</code></pre><pre style=3D"padding:0px;margin-top:0px;m=
argin-bottom:0px;color:rgb(0,0,0);font-size:13.3333px"><code><br></code></p=
re><font color=3D"#000000" face=3D"monospace"><span style=3D"font-size:13.3=
333px;white-space:pre">#grep -r FMAP__COREBOOT_BASE
src/lib/cbfs.c:	size_t fmap_top =3D ___FMAP__COREBOOT_BASE + ___FMAP__COREB=
OOT_SIZE;
build/fmap_config.h:#define ___FMAP__COREBOOT_BASE 0x300800</span></font>=
=C2=A0</div><div><br></div><div><div>#grep -r FMAP__COREBOOT_SIZE</div><div=
>src/soc/intel/baytrail/romstage/cache_as_ram.inc:#define CODE_CACHE_SIZE =
=C2=A0_ALIGN_UP_POW2(___FMAP__COREBOOT_SIZE)</div><div>src/lib/cbfs.c:<span=
 class=3D"gmail-Apple-tab-span" style=3D"white-space:pre">	</span>size_t fm=
ap_top =3D ___FMAP__COREBOOT_BASE + ___FMAP__COREBOOT_SIZE;</div><div>build=
/fmap_config.h:#define ___FMAP__COREBOOT_SIZE 0xc1d800</div><div><br></div>=
<div><div>#cat src/mainboard/intel/leafhill/leafhill.16384.fmd=C2=A0</div><=
div>FLASH 16M {</div><div><span class=3D"gmail-Apple-tab-span" style=3D"whi=
te-space:pre">	</span>SI_DESC@0x0 0x1000</div><div><span class=3D"gmail-App=
le-tab-span" style=3D"white-space:pre">	</span>IFWI@0x1000 0x2ff000</div><d=
iv><span class=3D"gmail-Apple-tab-span" style=3D"white-space:pre">	</span>F=
MAP@0x300000 0x800</div><div><span class=3D"gmail-Apple-tab-span" style=3D"=
white-space:pre">	</span>COREBOOT(CBFS)@0x300800 0xc1d800</div><div><span c=
lass=3D"gmail-Apple-tab-span" style=3D"white-space:pre">	</span>UNIFIED_MRC=
_CACHE@0xf1e000 0x21000 {</div><div><span class=3D"gmail-Apple-tab-span" st=
yle=3D"white-space:pre">		</span>RECOVERY_MRC_CACHE@0x0 0x10000</div><div><=
span class=3D"gmail-Apple-tab-span" style=3D"white-space:pre">		</span>RW_M=
RC_CACHE@0x10000 0x10000</div><div><span class=3D"gmail-Apple-tab-span" sty=
le=3D"white-space:pre">		</span>RW_VAR_MRC_CACHE@0x20000 0x1000</div><div><=
span class=3D"gmail-Apple-tab-span" style=3D"white-space:pre">	</span>}</di=
v><div><span class=3D"gmail-Apple-tab-span" style=3D"white-space:pre">	</sp=
an>BIOS_UNUSABLE@0xf3f000 0x40000</div><div><span class=3D"gmail-Apple-tab-=
span" style=3D"white-space:pre">	</span>DEVICE_EXTENSION@0xf7f000 0x7f000</=
div><div><span class=3D"gmail-Apple-tab-span" style=3D"white-space:pre">	</=
span>UNUSED_HOLE@0xfff000 0x1000</div><div>}</div></div><div><br></div><div=
><br></div><pre style=3D"padding:0px;margin-top:0px;margin-bottom:0px;color=
:rgb(0,0,0);font-size:13.3333px"><code> </code></pre><pre style=3D"padding:=
0px;margin-top:0px;margin-bottom:0px;color:rgb(0,0,0);font-size:13.3333px">=
<code><br></code></pre><pre style=3D"padding:0px;margin-top:0px;margin-bott=
om:0px;color:rgb(0,0,0);font-size:13.3333px"><code><br></code></pre><div><b=
r></div><div><br></div></div></div><div class=3D"gmail_extra"><br><div clas=
s=3D"gmail_quote">On Fri, Mar 24, 2017 at 11:12 PM, Andrei Borzenkov <span =
dir=3D"ltr">&lt;<a href=3D"mailto:arvidjaar@gmail.com" target=3D"_blank">ar=
vidjaar@gmail.com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote=
" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">2=
4.03.2017 20:32, Gailu Singh =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
<span class=3D"">&gt;&gt;&gt; Could you please reference the solution for f=
uture users with the same<br>
&gt; problem?<br>
&gt; Sure. Infect I should have detailed it without asking. Sorry for that.=
<br>
&gt;<br>
&gt; Solution can be referenced to following thread in coreboot mailing lis=
t<br>
&gt; that provide details of memory mapping on the board answered by Adrian=
<br>
&gt;<br>
&gt; <a href=3D"https://www.coreboot.org/pipermail/coreboot/2017-March/0836=
81.html" rel=3D"noreferrer" target=3D"_blank">https://www.coreboot.org/<wbr=
>pipermail/coreboot/2017-March/<wbr>083681.html</a><br>
&gt;<br>
<br>
</span>Enters FMAP ... I like the<br>
<br>
&quot;However, you&#39;d have to know where the FMAP is in order to parse t=
hings&quot;<br>
<br>
And how should we know this location?<br>
<div class=3D"HOEnZb"><div class=3D"h5"><br>
______________________________<wbr>_________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/<wbr>listinfo/grub-de=
vel</a><br>
</div></div></blockquote></div><br></div>

--001a1143a44a3d203b054b7e4dce--

