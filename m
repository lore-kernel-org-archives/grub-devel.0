Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E0CDFC27C79
	for <grub-devel@archiver.kernel.org>; Fri, 14 Jun 2024 17:29:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sIAkH-0007Ua-61; Fri, 14 Jun 2024 13:29:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sIAkF-0007UF-Vp
 for grub-devel@gnu.org; Fri, 14 Jun 2024 13:29:47 -0400
Received: from mail-lj1-x22a.google.com ([2a00:1450:4864:20::22a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sIAkD-0006SL-QI
 for grub-devel@gnu.org; Fri, 14 Jun 2024 13:29:47 -0400
Received: by mail-lj1-x22a.google.com with SMTP id
 38308e7fff4ca-2ebdfe26217so21993131fa.2
 for <grub-devel@gnu.org>; Fri, 14 Jun 2024 10:29:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1718386183; x=1718990983; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=TKytoOGqyoz+wIvLiMPe9NK/7t/GeNDz4iKcHXAsjPY=;
 b=UJ0RqG93xqrah0VYDb+jGbaLZZjziNsyKkEX55uZx0SQ82D2wLm3pKhN77sLR5Qwkr
 O+qunB0o/WvkECAKTE6qR8FbootIOwxwGG4K6AcBrFP58RSJwfKryDtB7loa3f6WFaCU
 0BlmWp0H0eG1NjgB60SrcCmJV9iONk0AyqHT/X4FZJ6llBdJ1HWRV6PBp4uvTc5FGyNM
 SE6zTLvlNPOhxxYVHhu1TZxc3jem7GMZg+pUD8NBICcThCrB4Ts+h2M51cXQ1IC8Y/rs
 XT3DVYoU7wuSuAWGe3UqV9Um3MRSDTudiLWNSaTqCesKhJdCFftwzFOS2mP6EkX5F/og
 gvaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1718386183; x=1718990983;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=TKytoOGqyoz+wIvLiMPe9NK/7t/GeNDz4iKcHXAsjPY=;
 b=hAaUu/gNNu9OjaxyaTcZAopzTQtTWUDBGhZzq/w8Be0hXARoLIFXXcEFWR2Qlz6QR3
 p0ecPz5+NZJGS2cJkSdAZzgmOc6SjZ/SRUCsIytAwBzfroAFis3aKleE8RFUO0J+Hbtn
 eMbpAacWZ7F1QoHxDj9RR732CGVWAFWaPRvKhdobPdKchetNms+SqbFcweNcFUSUUIhi
 QrxIVU9KarZqpPKeKwcHmM0UFDUd57Zt9KlBND7/vidtm4AiqHHHWLI2NgYkn4PfcUZM
 AtO/8neD71Srgj3h7UK3jN2J5WpivUICLF0AEMtaddW+R/sjsUqugU8cCjeLf3Zuy5Fx
 86CA==
X-Gm-Message-State: AOJu0Yzr3moqr6ZHqxEarJpyOefPxYW8jZgBG3lyOCpPwMGo8zzjXq7r
 deZJ5kWwe4/ujXuqPZMvEnxz5sZfMwoTfRj4TbUT2cfnYqoSDFnUcVbS9KASBxHQ/rnnZr20Hgp
 TXBAGlpwGKgyp1/JgXatAawbwQInefAQFGtQ=
X-Google-Smtp-Source: AGHT+IHVddvRin+5R7fhgfVZuBqRyM2lMrEeG/9S4RwNoh4Ru/4A4+8f9BUlWjOVu36MJ7SyYf9qntcJV3mMShDTgio=
X-Received: by 2002:a05:651c:b0a:b0:2ec:eee:f19d with SMTP id
 38308e7fff4ca-2ec0eeef794mr24527131fa.37.1718386183345; Fri, 14 Jun 2024
 10:29:43 -0700 (PDT)
MIME-Version: 1.0
References: <CAEaD8JNdTJsB_VQQDKueZ8JC9xpp5JVSG0KEsw-pr0v8dakUFg@mail.gmail.com>
 <9414315184721761826@scdbackup.webframe.org>
In-Reply-To: <9414315184721761826@scdbackup.webframe.org>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 14 Jun 2024 19:29:33 +0200
Message-ID: <CAEaD8JMSMS=HLfrHnhrZxvUqfpVsab_TKmZ0h_c8GHXEzN8N_Q@mail.gmail.com>
Subject: Re: [Solved] Re: How to test the git clone without "make install" ?
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::22a;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============5562543527461869651=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============5562543527461869651==
Content-Type: multipart/alternative; boundary="0000000000000ba02c061adcf61e"

--0000000000000ba02c061adcf61e
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le ven. 14 juin 2024, 19:27, Thomas Schmitt via Grub-devel <
grub-devel@gnu.org> a =C3=A9crit :

> Hi,
>
> Maximilian Stendler wrote:
> > to keep the host installation clean, I would probably use a container.
>
> Yes, a virtual machine came to my mind. Easy to clone and to dispose.
> But there must be some better way to test a utility built from git
> independenly of systemwide directories.
>
>
> Vladimir 'phcoder' Serbinenko wrote:
> > Set pkgdatadir environment variable
>
> Ahum ...
>   rm /usr/local/share/grub
>   pkgdatadir=3D. ./grub-mkrescue -o /dvdbuffer/test.iso
> yields indeed an ISO with EFI boot equipment.
>
> But what to do about /usr/local/lib/grub ?
> I found option -d meanwhile. After some forth and back i came to
>
>
>   pkgdatadir=3D. ./grub-mkrescue -o /dvdbuffer/test.iso -d ./grub-core
>
>
> which to my surprise creates an ISO with boot equipment for legacy BIOS:
>
>   $ xorriso -indev /dvdbuffer/test.iso -report_el_torito plain
> -report_system_area plain
>   ...
>   El Torito images   :   N  Pltf  B   Emul  Ld_seg  Hdpt  Ldsiz         L=
BA
>   El Torito boot img :   1  BIOS  y   none  0x0000  0x00      4        13=
97
>   El Torito img path :   1  /boot/grub/i386-pc/eltorito.img
>   El Torito img opts :   1  boot-info-table grub2-boot-info
>   ...
>   System area summary: MBR protective-msdos-label grub2-mbr cyl-align-off
>   ...
>   MBR partition table:   N Status  Type        Start       Blocks
>   MBR partition      :   1   0x80  0xcd            1        13783
>
> While i used the Debian system directories it was EFI:
>
>   El Torito images   :   N  Pltf  B   Emul  Ld_seg  Hdpt  Ldsiz         L=
BA
>   El Torito boot img :   1  UEFI  y   none  0x0000  0x00   5760          =
52
>   El Torito img path :   1  /efi.img
>   ...
>   System area summary: MBR protective-msdos-label cyl-align-off GPT APM
>   ...
>   MBR partition table:   N Status  Type        Start       Blocks
>   MBR partition      :   1   0x00  0xee            1        18015
>   ... and a GPT and an Apple Partition Map for HFS+ ...
>
>
> So i will start a new thread with the question:
>   How do i convince the git clone to produce programs and ISO for 64 bit
>   EFI.
>

./configure --with-platform=3Defi --target=3Dx86_64

>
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

--0000000000000ba02c061adcf61e
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le ven. 14 juin 2024, 19:27, Thomas Schmitt via Grub-d=
evel &lt;<a href=3D"mailto:grub-devel@gnu.org">grub-devel@gnu.org</a>&gt; a=
 =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"marg=
in:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Hi,<br>
<br>
Maximilian Stendler wrote:<br>
&gt; to keep the host installation clean, I would probably use a container.=
<br>
<br>
Yes, a virtual machine came to my mind. Easy to clone and to dispose.<br>
But there must be some better way to test a utility built from git<br>
independenly of systemwide directories.<br>
<br>
<br>
Vladimir &#39;phcoder&#39; Serbinenko wrote:<br>
&gt; Set pkgdatadir environment=C2=A0variable<br>
<br>
Ahum ...<br>
=C2=A0 rm /usr/local/share/grub<br>
=C2=A0 pkgdatadir=3D. ./grub-mkrescue -o /dvdbuffer/test.iso<br>
yields indeed an ISO with EFI boot equipment.<br>
<br>
But what to do about /usr/local/lib/grub ?<br>
I found option -d meanwhile. After some forth and back i came to<br>
<br>
<br>
=C2=A0 pkgdatadir=3D. ./grub-mkrescue -o /dvdbuffer/test.iso -d ./grub-core=
<br>
<br>
<br>
which to my surprise creates an ISO with boot equipment for legacy BIOS:<br=
>
<br>
=C2=A0 $ xorriso -indev /dvdbuffer/test.iso -report_el_torito plain -report=
_system_area plain<br>
=C2=A0 ...<br>
=C2=A0 El Torito images=C2=A0 =C2=A0:=C2=A0 =C2=A0N=C2=A0 Pltf=C2=A0 B=C2=
=A0 =C2=A0Emul=C2=A0 Ld_seg=C2=A0 Hdpt=C2=A0 Ldsiz=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0LBA<br>
=C2=A0 El Torito boot img :=C2=A0 =C2=A01=C2=A0 BIOS=C2=A0 y=C2=A0 =C2=A0no=
ne=C2=A0 0x0000=C2=A0 0x00=C2=A0 =C2=A0 =C2=A0 4=C2=A0 =C2=A0 =C2=A0 =C2=A0=
 1397<br>
=C2=A0 El Torito img path :=C2=A0 =C2=A01=C2=A0 /boot/grub/i386-pc/eltorito=
.img<br>
=C2=A0 El Torito img opts :=C2=A0 =C2=A01=C2=A0 boot-info-table grub2-boot-=
info<br>
=C2=A0 ...<br>
=C2=A0 System area summary: MBR protective-msdos-label grub2-mbr cyl-align-=
off<br>
=C2=A0 ...<br>
=C2=A0 MBR partition table:=C2=A0 =C2=A0N Status=C2=A0 Type=C2=A0 =C2=A0 =
=C2=A0 =C2=A0 Start=C2=A0 =C2=A0 =C2=A0 =C2=A0Blocks<br>
=C2=A0 MBR partition=C2=A0 =C2=A0 =C2=A0 :=C2=A0 =C2=A01=C2=A0 =C2=A00x80=
=C2=A0 0xcd=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 1=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 13783<br>
<br>
While i used the Debian system directories it was EFI:<br>
<br>
=C2=A0 El Torito images=C2=A0 =C2=A0:=C2=A0 =C2=A0N=C2=A0 Pltf=C2=A0 B=C2=
=A0 =C2=A0Emul=C2=A0 Ld_seg=C2=A0 Hdpt=C2=A0 Ldsiz=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0LBA<br>
=C2=A0 El Torito boot img :=C2=A0 =C2=A01=C2=A0 UEFI=C2=A0 y=C2=A0 =C2=A0no=
ne=C2=A0 0x0000=C2=A0 0x00=C2=A0 =C2=A05760=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 52<br>
=C2=A0 El Torito img path :=C2=A0 =C2=A01=C2=A0 /efi.img<br>
=C2=A0 ...<br>
=C2=A0 System area summary: MBR protective-msdos-label cyl-align-off GPT AP=
M<br>
=C2=A0 ...<br>
=C2=A0 MBR partition table:=C2=A0 =C2=A0N Status=C2=A0 Type=C2=A0 =C2=A0 =
=C2=A0 =C2=A0 Start=C2=A0 =C2=A0 =C2=A0 =C2=A0Blocks<br>
=C2=A0 MBR partition=C2=A0 =C2=A0 =C2=A0 :=C2=A0 =C2=A01=C2=A0 =C2=A00x00=
=C2=A0 0xee=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 1=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 18015<br>
=C2=A0 ... and a GPT and an Apple Partition Map for HFS+ ...<br>
<br>
<br>
So i will start a new thread with the question:<br>
=C2=A0 How do i convince the git clone to produce programs and ISO for 64 b=
it<br>
=C2=A0 EFI.<br></blockquote></div></div><div dir=3D"auto"><br></div><div di=
r=3D"auto">./configure --with-platform=3Defi --target=3Dx86_64</div><div di=
r=3D"auto"><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" sty=
le=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br><br>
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

--0000000000000ba02c061adcf61e--


--===============5562543527461869651==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============5562543527461869651==--

