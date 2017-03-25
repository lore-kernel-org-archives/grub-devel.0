Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1crjbE-0008C7-0u
	for mharc-grub-devel@gnu.org; Sat, 25 Mar 2017 07:11:12 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34251)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gailu96@gmail.com>) id 1crjbB-0008C0-Hh
	for grub-devel@gnu.org; Sat, 25 Mar 2017 07:11:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gailu96@gmail.com>) id 1crjbA-0006gS-8A
	for grub-devel@gnu.org; Sat, 25 Mar 2017 07:11:09 -0400
Received: from mail-vk0-x22d.google.com ([2607:f8b0:400c:c05::22d]:32926)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <gailu96@gmail.com>) id 1crjbA-0006gB-0o
	for grub-devel@gnu.org; Sat, 25 Mar 2017 07:11:08 -0400
Received: by mail-vk0-x22d.google.com with SMTP id d188so12351663vka.0
	for <grub-devel@gnu.org>; Sat, 25 Mar 2017 04:11:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to; 
	bh=nPwHoMG8M1lH9UBOGF0rdTS9AiWwMH+LzSmmZXn7EjI=;
	b=mMuzgGneNZtPjZb9hIjp0tXQAJZgT7uh/LcBQ3B5/bCU9s8oIJVUcxrjWjza12vGmE
	S6sfCQLQcBKb33JzkAhwNL3/ARuiDNpIR/JQg5bxecdOE3VZh16ZLmLV1EvHjX1YVtPY
	4WivwIxWmxlFhhykfQ8OrTXOXnXOpzWklz8+PXioR7sQE5lk2GbFur5uaAQm5tLrePeZ
	6duJyUDlL/jZU0vFgPE37IVcfmZIOZ6pH+d6cC/46NPEPXMVX/lipDQEPyR3AixbakJl
	TM4mNe1VsK/tMpvpEDft5sJFGkbOgYbwNCbMGW14CIn46uhrPKmJERb+aKjn0uZll3mh
	jTeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to;
	bh=nPwHoMG8M1lH9UBOGF0rdTS9AiWwMH+LzSmmZXn7EjI=;
	b=BHo3yMbP2YEC9BS9c1XCkD6abK9yHySYQO0Qel7iv6LIjJMFh08HTZ0PyBVcuQ6sy/
	2P0ts+XRd0VXULvcZ9KLrtR5+63OB/2tFqVaysBRtxTloWYRvoBwCL0t6tnRxZb+sY6R
	GvVkrVdIafSbo6CfoAn1Dg+H8xX4JkciUCybrP5PJWB/SocFs04XNYPMZKurIb4jzE8Z
	Hr7AyLJ9icjjgJ0q8jjlZYyLTo9iBf4/ZrCQNT0K6lyZB19rYPTSM5XUtXvEK9cGGcfk
	qIXOaUeQTAc/mjGWcTiEtVJ3nqw7V7OxB5JSwklrry/mrOUWqPGYgS9v6yQ2SyXBq2Lj
	97qw==
X-Gm-Message-State: AFeK/H1LjKX1zkCZ1C6Ker4kUwuIjGHhBkZoinp9GpCEtLQ9uBhLr2BdZVovFpId0v7TlBnP5BfN7oBARlrrrw==
X-Received: by 10.31.10.133 with SMTP id 127mr6023533vkk.5.1490440267048; Sat,
	25 Mar 2017 04:11:07 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.159.54.240 with HTTP; Sat, 25 Mar 2017 04:11:06 -0700 (PDT)
In-Reply-To: <CAEaD8JMGt7g_hhLfAUSnF4KMUULVN4m0OtsSt=BYL2+O5LhtNQ@mail.gmail.com>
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
	<CAEaD8JMGt7g_hhLfAUSnF4KMUULVN4m0OtsSt=BYL2+O5LhtNQ@mail.gmail.com>
From: Gailu Singh <gailu96@gmail.com>
Date: Sat, 25 Mar 2017 16:41:06 +0530
Message-ID: <CAOifn+320rOs-Q167msN2Oja_eCkVH6x8Bd1HvCTJ-XR5DxE1A@mail.gmail.com>
Subject: Re: cbfsdisk not found
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a1144142cad2e8b054b8c2a1f
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c05::22d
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
X-List-Received-Date: Sat, 25 Mar 2017 11:11:11 -0000

--001a1144142cad2e8b054b8c2a1f
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Actually we are using bit older version of coreboot (pre fmap
implementation) So  we took intel help and they provided us base location
(in RAM) where coreboot is loaded and then we calculated as follows which
is  working for me.

  ptr =3D *(grub_uint32_t *)(LOADING_BASE + COREBOOT_ROM_SIZE - 4);
  head =3D (struct cbfs_header *) (grub_addr_t) (((COREBOOT_ROM_SIZE + ptr)=
&\
           (COREBOOT_ROM_SIZE -1)) + LOADING_BASE);



On Sat, Mar 25, 2017 at 1:12 PM, Vladimir 'phcoder' Serbinenko <
phcoder@gmail.com> wrote:

>
>
> On Sat, Mar 25, 2017, 00:40 Andrei Borzenkov <arvidjaar@gmail.com> wrote:
>
>> 25.03.2017 10:22, Vladimir 'phcoder' Serbinenko =D0=BF=D0=B8=D1=88=D0=B5=
=D1=82:
>> > On Sat, Mar 25, 2017, 00:16 Andrei Borzenkov <arvidjaar@gmail.com>
>> wrote:
>> >
>> >> 24.03.2017 21:38, Gailu Singh =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>> >>> This is how it is calculated in coreboot
>> >>>
>> >>>
>> >> https://review.coreboot.org:4430/cgit/coreboot.git/tree/
>> src/lib/cbfs.c?id=3Drefs/heads/master#n268
>> >>>
>> >>> ___FMAP__COREBOOT_BASE and ___FMAP__COREBOOT_SIZE are based on value=
s
>> >>> available in fmd files (depending on 8MB/16Mb coreboot).
>> >>>
>> >>>
>> >>> #grep -r FMAP__COREBOOT_BASE src/lib/cbfs.c: size_t fmap_top =3D
>> >>> ___FMAP__COREBOOT_BASE + ___FMAP__COREBOOT_SIZE;
>> >>> build/fmap_config.h:#define ___FMAP__COREBOOT_BASE 0x300800
>> >>>
>> >>> #grep -r FMAP__COREBOOT_SIZE
>> >>> src/soc/intel/baytrail/romstage/cache_as_ram.inc:#define
>> CODE_CACHE_SIZE
>> >>>  _ALIGN_UP_POW2(___FMAP__COREBOOT_SIZE)
>> >>> src/lib/cbfs.c: size_t fmap_top =3D ___FMAP__COREBOOT_BASE +
>> >>> ___FMAP__COREBOOT_SIZE;
>> >>> build/fmap_config.h:#define ___FMAP__COREBOOT_SIZE 0xc1d800
>> >>>
>> >>> #cat src/mainboard/intel/leafhill/leafhill.16384.fmd
>> >>> FLASH 16M {
>> >>> SI_DESC@0x0 0x1000
>> >>> IFWI@0x1000 0x2ff000
>> >>> FMAP@0x300000 0x800
>> >>> COREBOOT(CBFS)@0x300800 0xc1d800
>> >>> UNIFIED_MRC_CACHE@0xf1e000 0x21000 {
>> >>> RECOVERY_MRC_CACHE@0x0 0x10000
>> >>> RW_MRC_CACHE@0x10000 0x10000
>> >>> RW_VAR_MRC_CACHE@0x20000 0x1000
>> >>> }
>> >>> BIOS_UNUSABLE@0xf3f000 0x40000
>> >>> DEVICE_EXTENSION@0xf7f000 0x7f000
>> >>> UNUSED_HOLE@0xfff000 0x1000
>> >>> }
>> >>>
>> >>>
>> >>
>> >> How does it help us? We have no idea which board grub currently runs
>> on.
>> >> Do you suggest scanning the whole memory for "__FMAP__" signature?
>> >>
>> > I think it ends up at constant offset from the end of ROM
>> >
>>
>> But we do not know the end of ROM in general case, that is the problem.
>>
> ROM is an overloaded term in this case. I mean the whole ROM, not just th=
e
> BIOS section that contains coreboot and cbfs
>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--001a1144142cad2e8b054b8c2a1f
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Actually we are using bit older version of coreboot (pre f=
map implementation) So =C2=A0we took intel help and they provided us base l=
ocation (in RAM) where coreboot is loaded and then we calculated as follows=
 which is =C2=A0working for me.<div><br></div><div><div>=C2=A0 ptr =3D *(gr=
ub_uint32_t *)(LOADING_BASE + COREBOOT_ROM_SIZE - 4);</div><div>=C2=A0 head=
 =3D (struct cbfs_header *) (grub_addr_t) (((COREBOOT_ROM_SIZE + ptr)&amp;\=
<br></div><div>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(COREBOOT_ROM_SIZE =
-1)) + LOADING_BASE);</div><div><br></div></div><div><br></div></div><div c=
lass=3D"gmail_extra"><br><div class=3D"gmail_quote">On Sat, Mar 25, 2017 at=
 1:12 PM, Vladimir &#39;phcoder&#39; Serbinenko <span dir=3D"ltr">&lt;<a hr=
ef=3D"mailto:phcoder@gmail.com" target=3D"_blank">phcoder@gmail.com</a>&gt;=
</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .=
8ex;border-left:1px #ccc solid;padding-left:1ex"><div class=3D"HOEnZb"><div=
 class=3D"h5"><br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Sat, M=
ar 25, 2017, 00:40 Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gmail.c=
om" target=3D"_blank">arvidjaar@gmail.com</a>&gt; wrote:<br></div><blockquo=
te class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc so=
lid;padding-left:1ex">25.03.2017 10:22, Vladimir &#39;phcoder&#39; Serbinen=
ko =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br class=3D"m_4622103086263512913gmail_m=
sg">
&gt; On Sat, Mar 25, 2017, 00:16 Andrei Borzenkov &lt;<a href=3D"mailto:arv=
idjaar@gmail.com" class=3D"m_4622103086263512913gmail_msg" target=3D"_blank=
">arvidjaar@gmail.com</a>&gt; wrote:<br class=3D"m_4622103086263512913gmail=
_msg">
&gt;<br class=3D"m_4622103086263512913gmail_msg">
&gt;&gt; 24.03.2017 21:38, Gailu Singh =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br c=
lass=3D"m_4622103086263512913gmail_msg">
&gt;&gt;&gt; This is how it is calculated in coreboot<br class=3D"m_4622103=
086263512913gmail_msg">
&gt;&gt;&gt;<br class=3D"m_4622103086263512913gmail_msg">
&gt;&gt;&gt;<br class=3D"m_4622103086263512913gmail_msg">
&gt;&gt; <a href=3D"https://review.coreboot.org:4430/cgit/coreboot.git/tree=
/src/lib/cbfs.c?id=3Drefs/heads/master#n268" rel=3D"noreferrer" class=3D"m_=
4622103086263512913gmail_msg" target=3D"_blank">https://review.coreboot.org=
:<wbr>4430/cgit/coreboot.git/tree/<wbr>src/lib/cbfs.c?id=3Drefs/heads/<wbr>=
master#n268</a><br class=3D"m_4622103086263512913gmail_msg">
&gt;&gt;&gt;<br class=3D"m_4622103086263512913gmail_msg">
&gt;&gt;&gt; ___FMAP__COREBOOT_BASE and ___FMAP__COREBOOT_SIZE are based on=
 values<br class=3D"m_4622103086263512913gmail_msg">
&gt;&gt;&gt; available in fmd files (depending on 8MB/16Mb coreboot).<br cl=
ass=3D"m_4622103086263512913gmail_msg">
&gt;&gt;&gt;<br class=3D"m_4622103086263512913gmail_msg">
&gt;&gt;&gt;<br class=3D"m_4622103086263512913gmail_msg">
&gt;&gt;&gt; #grep -r FMAP__COREBOOT_BASE src/lib/cbfs.c: size_t fmap_top =
=3D<br class=3D"m_4622103086263512913gmail_msg">
&gt;&gt;&gt; ___FMAP__COREBOOT_BASE + ___FMAP__COREBOOT_SIZE;<br class=3D"m=
_4622103086263512913gmail_msg">
&gt;&gt;&gt; build/fmap_config.h:#define ___FMAP__COREBOOT_BASE 0x300800<br=
 class=3D"m_4622103086263512913gmail_msg">
&gt;&gt;&gt;<br class=3D"m_4622103086263512913gmail_msg">
&gt;&gt;&gt; #grep -r FMAP__COREBOOT_SIZE<br class=3D"m_4622103086263512913=
gmail_msg">
&gt;&gt;&gt; src/soc/intel/baytrail/<wbr>romstage/cache_as_ram.inc:#<wbr>de=
fine CODE_CACHE_SIZE<br class=3D"m_4622103086263512913gmail_msg">
&gt;&gt;&gt;=C2=A0 _ALIGN_UP_POW2(___FMAP__<wbr>COREBOOT_SIZE)<br class=3D"=
m_4622103086263512913gmail_msg">
&gt;&gt;&gt; src/lib/cbfs.c: size_t fmap_top =3D ___FMAP__COREBOOT_BASE +<b=
r class=3D"m_4622103086263512913gmail_msg">
&gt;&gt;&gt; ___FMAP__COREBOOT_SIZE;<br class=3D"m_4622103086263512913gmail=
_msg">
&gt;&gt;&gt; build/fmap_config.h:#define ___FMAP__COREBOOT_SIZE 0xc1d800<br=
 class=3D"m_4622103086263512913gmail_msg">
&gt;&gt;&gt;<br class=3D"m_4622103086263512913gmail_msg">
&gt;&gt;&gt; #cat src/mainboard/intel/leafhill/<wbr>leafhill.16384.fmd<br c=
lass=3D"m_4622103086263512913gmail_msg">
&gt;&gt;&gt; FLASH 16M {<br class=3D"m_4622103086263512913gmail_msg">
&gt;&gt;&gt; SI_DESC@0x0 0x1000<br class=3D"m_4622103086263512913gmail_msg"=
>
&gt;&gt;&gt; IFWI@0x1000 0x2ff000<br class=3D"m_4622103086263512913gmail_ms=
g">
&gt;&gt;&gt; FMAP@0x300000 0x800<br class=3D"m_4622103086263512913gmail_msg=
">
&gt;&gt;&gt; COREBOOT(CBFS)@0x300800 0xc1d800<br class=3D"m_462210308626351=
2913gmail_msg">
&gt;&gt;&gt; UNIFIED_MRC_CACHE@0xf1e000 0x21000 {<br class=3D"m_46221030862=
63512913gmail_msg">
&gt;&gt;&gt; RECOVERY_MRC_CACHE@0x0 0x10000<br class=3D"m_46221030862635129=
13gmail_msg">
&gt;&gt;&gt; RW_MRC_CACHE@0x10000 0x10000<br class=3D"m_4622103086263512913=
gmail_msg">
&gt;&gt;&gt; RW_VAR_MRC_CACHE@0x20000 0x1000<br class=3D"m_4622103086263512=
913gmail_msg">
&gt;&gt;&gt; }<br class=3D"m_4622103086263512913gmail_msg">
&gt;&gt;&gt; BIOS_UNUSABLE@0xf3f000 0x40000<br class=3D"m_46221030862635129=
13gmail_msg">
&gt;&gt;&gt; DEVICE_EXTENSION@0xf7f000 0x7f000<br class=3D"m_46221030862635=
12913gmail_msg">
&gt;&gt;&gt; UNUSED_HOLE@0xfff000 0x1000<br class=3D"m_4622103086263512913g=
mail_msg">
&gt;&gt;&gt; }<br class=3D"m_4622103086263512913gmail_msg">
&gt;&gt;&gt;<br class=3D"m_4622103086263512913gmail_msg">
&gt;&gt;&gt;<br class=3D"m_4622103086263512913gmail_msg">
&gt;&gt;<br class=3D"m_4622103086263512913gmail_msg">
&gt;&gt; How does it help us? We have no idea which board grub currently ru=
ns on.<br class=3D"m_4622103086263512913gmail_msg">
&gt;&gt; Do you suggest scanning the whole memory for &quot;__FMAP__&quot; =
signature?<br class=3D"m_4622103086263512913gmail_msg">
&gt;&gt;<br class=3D"m_4622103086263512913gmail_msg">
&gt; I think it ends up at constant offset from the end of ROM<br class=3D"=
m_4622103086263512913gmail_msg">
&gt;<br class=3D"m_4622103086263512913gmail_msg">
<br class=3D"m_4622103086263512913gmail_msg">
But we do not know the end of ROM in general case, that is the problem.<br =
class=3D"m_4622103086263512913gmail_msg"></blockquote></div></div></div><di=
v>ROM is an overloaded term in this case. I mean the whole ROM, not just th=
e BIOS section that contains coreboot and cbfs</div><div class=3D"HOEnZb"><=
div class=3D"h5"><div class=3D"gmail_quote"><blockquote class=3D"gmail_quot=
e" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br class=3D"m_4622103086263512913gmail_msg">
______________________________<wbr>_________________<br class=3D"m_46221030=
86263512913gmail_msg">
Grub-devel mailing list<br class=3D"m_4622103086263512913gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"m_4622103086263512913gmail_m=
sg" target=3D"_blank">Grub-devel@gnu.org</a><br class=3D"m_4622103086263512=
913gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"m_4622103086263512913gmail_msg" target=3D"_blank">https://li=
sts.gnu.org/mailman/<wbr>listinfo/grub-devel</a><br class=3D"m_462210308626=
3512913gmail_msg">
</blockquote></div>
</div></div><br>______________________________<wbr>_________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/<wbr>listinfo/grub-de=
vel</a><br>
<br></blockquote></div><br></div>

--001a1144142cad2e8b054b8c2a1f--

