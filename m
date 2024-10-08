Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 69F06CED26B
	for <grub-devel@archiver.kernel.org>; Tue,  8 Oct 2024 05:29:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sy2mi-0000WG-Ja; Tue, 08 Oct 2024 01:29:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sy2mg-0000Vr-A2
 for grub-devel@gnu.org; Tue, 08 Oct 2024 01:29:23 -0400
Received: from mail-lj1-x229.google.com ([2a00:1450:4864:20::229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sy2md-0006hB-3u
 for grub-devel@gnu.org; Tue, 08 Oct 2024 01:29:22 -0400
Received: by mail-lj1-x229.google.com with SMTP id
 38308e7fff4ca-2fad100dd9eso50576891fa.3
 for <grub-devel@gnu.org>; Mon, 07 Oct 2024 22:29:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1728365357; x=1728970157; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=ZvfSmFFeENCRFQWib8DZa7piGhBzsI7QbBgSMb++PEA=;
 b=SHqiW75HMklHkuPTUfV3XxAp/tWkkPjxBpQ/iwOZ+vCuLbbRMeKJ5CJ7FFXWJDLwio
 5o/9FkI7nxBUIDyhMYmxxBkJvfAzchkRSlPpM/YYOh6Ymt7Vgoblr+Xazdkbf222P/7B
 EZ88ErjepyKFZRor0lA7MwthIduZHGGfSnmFCrbzbLGSYReBm9CP5HrBWlBqnAGB0+Jd
 nBHGEbuT5AdkEJsFbSxQYhe4tQVUzUj/x4/qT08SYram2GIU08DPTaQ6i/O3HbbFvIOe
 2dHxrrgbmegkd1jflZqrl4PWayUCDu5AMvcm3x0QI/hRLuvbS3sukDFH4oyPqcMRousU
 AYjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1728365357; x=1728970157;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=ZvfSmFFeENCRFQWib8DZa7piGhBzsI7QbBgSMb++PEA=;
 b=FVVNezj0lOsh5JEj15auO5oXK8nVBG/JXDUyVLes0I5WEhczkdyoWa5KN78Ahhacke
 G+fAV30AlYqdiWnJTkFe0OE34hKigaMo4ndZtmC6r9YAhN5nVg05c3OXQq2SWZiWHtKG
 4lRxE9f4cZVEya5P8tCouMeb/t3pZxjOXxDnt9aYQz/zs59ct7g4lDf0u14kWxVB0rQk
 L03Y9hdXlXKR5gW1vVZGBSVk8xLlUvJyqiW4q+yqidDnP2557x8niFHw9+cXtK5/sGPP
 jgncYakKgjW64fYFvETNyUdvABvDs6YVo7vcWXKSiD8gkSnbzcPNxZhoj3Al/LlUG7kA
 LLdA==
X-Gm-Message-State: AOJu0Ywr7GolbRthoO2Lu1TdIyP5LZJqCeRxmCc9T6EXN0Vl0pj6Wkp2
 n5ZTxbOdwqoBgJWqv0jyPp67EENz1LDrEf9EomWWv2VsHdmo/PXX8K/aKmfR2oe19oJC9/ikA0p
 RtVYUm1AGnxCHBpDPrp2+29x4V+8//jNQ
X-Google-Smtp-Source: AGHT+IHLUGY7brg4ZDTMSTe3hJSm3+eMlLNLFkBtgb8n2iftYXJO8LxnTb/IdXPgZ80mHfBPrKuOGtCH5urK/VUy0t0=
X-Received: by 2002:a05:651c:2211:b0:2fa:c18c:faba with SMTP id
 38308e7fff4ca-2faf3d9d21amr65295741fa.30.1728365356600; Mon, 07 Oct 2024
 22:29:16 -0700 (PDT)
MIME-Version: 1.0
References: <20241007181808.1407978-1-lsandova@redhat.com>
 <20241007181808.1407978-4-lsandova@redhat.com>
In-Reply-To: <20241007181808.1407978-4-lsandova@redhat.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 8 Oct 2024 08:29:07 +0300
Message-ID: <CAEaD8JNpUNt9FDQeChxSdDH3DXJLj+CkYjdgoKtuh7RbAz5TKA@mail.gmail.com>
Subject: Re: [PATCH v2 03/17] ieee1275: Disable GRUB video support for IBM
 power machines
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::229;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x229.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============1839973553694131883=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============1839973553694131883==
Content-Type: multipart/alternative; boundary="0000000000001f5a590623f06b2c"

--0000000000001f5a590623f06b2c
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Can you add a short comment in cmain why it's needed? It should mention
32-bit address truncation. The story in the commit message, on the other
hand, is way too long. It needs to be summarized with a link to full story.

Le lun. 7 oct. 2024, 21:19, Leo Sandoval <lsandova@redhat.com> a =C3=A9crit=
 :

> From: Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>
>
> Disable GRUB Video Support from IBM Power Machines. This patch fixes what
> is describe above and should fix
> https://bugzilla.redhat.com/show_bug.cgi?id=3D973205.
> C&P <https://bugzilla.redhat.com/show_bug.cgi?id=3D973205.C&P> the bz
> problem's description:
>
> Grub crashes if it tries to run in video mode.
>
> I'm currently testing with grub rpm from f18 in a lpar inside a Power 7R2
> machine using a matrox video card attached.
>
> To reproduce you need to redirect the console to the video output.
>
> This will happens:
>
> IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM I=
BM
> IBM IBM IBM IBM IBM IBM                             IBM IBM IBM IBM IBM I=
BM
> IBM IBM IBM IBM IBM IBM     STARTING SOFTWARE       IBM IBM IBM IBM IBM I=
BM
> IBM IBM IBM IBM IBM IBM        PLEASE WAIT...       IBM IBM IBM IBM IBM I=
BM
> IBM IBM IBM IBM IBM IBM                             IBM IBM IBM IBM IBM I=
BM
> IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM I=
BM
> IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM I=
BM
> IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM I=
BM
> IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM I=
BM
> IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM I=
BM
> IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM I=
BM
> IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM I=
BM
> IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM I=
BM
> IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM I=
BM
> IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM I=
BM
> IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM I=
BM
>
> Welcome to GRUB
>
> DEFAULT CATCH!, exception-handler=3Dfff00300
> at   %SRR0: 000000000020ac80   %SRR1: 0000000000003002
> Open Firmware exception handler entered from non-OF code
>
> Client's Fix Pt Regs:
>  00 0000000000780c38 0000000001adfc40 0000000000000000 0000000018000000
>  04 0000000000780850 000000000004afff 00000000001d2bb0 0000000000000000
>  08 0000000018000000 fffffffffffb5000 000000001804b000 0000000001adfc50
>  0c 0000000000000008 0000000000000000 0000000000800050 0000000002000066
>  10 0000000002000065 0000000002000070 000000000200006e 0000000002000067
>  14 0000000002000063 0000000000000001 00000000001a0000 0000000000000002
>  18 0000000000000002 0000000000000000 0000000000780dce 00000000ffff8080
>  1c 0000000000000067 00000000001d3de0 00000000001d2b30 0000000000000002
> Special Regs:
>     %IV: 00000300     %CR: 22002084    %XER: 20000000  %DSISR: 42000000
>   %SRR0: 000000000020ac80   %SRR1: 0000000000003002
>     %LR: 0000000000006584    %CTR: 000000000004b000
>    %DAR: 000000001804afff
> Virtual PID =3D 0
>  ok
> 0 >
>
> In Power, GRUB has video support and works fine with PowerMAC.
>
> Theorically it should works with IBM machines as well but, using a Matrox
> videocard and grub.cfg with the video option enabled, GRUB crashes as we
> saw above.
>
> Using GRUB debug we saw that the crash happens because GRUB tries to
> access the video card address:
>
> video/ieee1275.c:236: IEEE1275: keeping current mode 640x480
> video/ieee1275.c:266: IEEE1275: initialising FB @ 0x18000000 640x480x8
>
> GRUB gets the address from the display card node from openfirmware. The
> property is called "address":
>
> 0 > dev /pci@80000002000000d/pci@0/display@0  ok
> 0 > .properties
> ibm,loc-code            U78AB.001.WZSHS9P-P1-C7-T1
> vendor-id               0000102b
> device-id               00002527
> revision-id             00000001
> class-code              00030000
> interrupts              00000001
> min-grant               00000010
> max-latency             00000020
> subsystem-vendor-id     0000102b
> subsystem-id            00002300
> devsel-speed            00000001
> fast-back-to-back
> built-in
> name                    display
> compatible              MTRX,G550
>                         pci102b,2527
>                         pciclass,030000
>                         display
> reg                     00990000 00000000 00000000  00000000 00000000
>                         02990030 00000000 00000000  00000000 00010000
>                         02990010 00000000 00000000  00000000 04000000
>                         02990014 00000000 00000000  00000000 00800000
>                         02990018 00000000 00000000  00000000 00800000
> fcode-rom-offset        00009000
> device_type             display
> character-set           ISO8859-1
> iso6429-1983-colors
> power-consumption       00000000 00000000 007270e0 007270e0 00000000
> 00000000 007b98a0 007b98a0
> ibm,fw-revision-level   00000100
> assigned-addresses      82990010 00000000 f8000000  00000000 04000000
>                         82990014 00000000 f7000000  00000000 00800000
>                         82990018 00000000 f7800000  00000000 00800000
>                         82990030 00000000 f6fe0000  00000000 00020000
> address                 18000000 17000000
> width                   00000280
> height                  000001e0
> depth                   00000008
> linebytes               00000280
> bios release            01000000
>
>  ok
> 0 >
>
> Kleber Sacilotto sent me the address that linux returned from the probe:
>
> 99:00.0 VGA compatible controller: Matrox Electronics Systems Ltd.
> Millennium G550 (rev 01) (prog-if 00 [VGA controller])
>         Subsystem: Matrox Electronics Systems Ltd. Millennium G550 LP PCI=
E
>         Control: I/O- Mem+ BusMaster- SpecCycle- MemWINV- VGASnoop-
> ParErr- Stepping- SERR- FastB2B- DisINTx-
>         Status: Cap+ 66MHz- UDF- FastB2B+ ParErr- DEVSEL=3Dmedium >TAbort=
-
> <TAbort- <MAbort- >SERR- <PERR- INTx-
>         Interrupt: pin A routed to IRQ 0
>         Region 0: Memory at 3da318000000 (32-bit, prefetchable) [size=3D6=
4M]
>         Region 1: Memory at 3da317000000 (32-bit, non-prefetchable)
> [size=3D8M]
>         Region 2: Memory at 3da317800000 (32-bit, non-prefetchable)
> [size=3D8M]
>         Expansion ROM at 3da316fe0000 [disabled] [size=3D128K]
>         Capabilities: [dc] Power Management version 2
>                 Flags: PMEClk- DSI+ D1- D2- AuxCurrent=3D0mA
> PME(D0-,D1-,D2-,D3hot-,D3cold-)
>                 Status: D0 NoSoftRst- PME-Enable- DSel=3D0 DScale=3D0 PME=
-
>         Capabilities: [f0] AGP version 2.0
>                 Status: RQ=3D32 Iso- ArqSz=3D0 Cal=3D0 SBA+ ITACoh- GART6=
4-
> HTrans- 64bit- FW- AGP3- Rate=3Dx1,x2
>                 Command: RQ=3D1 ArqSz=3D0 Cal=3D0 SBA- AGP- GART64- 64bit=
- FW-
> Rate=3D<none>
>         Kernel driver in use: matroxfb
>
> The address is 64bit and display property in openfirmware was cut because
> it's "encode-int" (32bit):
>
> From linux:
> Region 0: Memory at 3da318000000 (32-bit, prefetchable) [size=3D64M]
> Region 1: Memory at 3da317000000 (32-bit, non-prefetchable) [size=3D8M]
>
> From openfirmware:
> address                 18000000 17000000
>
> David Randall confirmed that the linux address is right after getting the
> full address using other properties from the videocard node.
>
> We talked with Colleen about the address property from the Matrox card an=
d
> she said that the node is generated from a FCode that is inside the card,
> owned by Matrox.
>
> Openfirmware works in 32bit mode so GRUB for Power is hotwired in 32bit,
> even for 64bit machines.
>
> David taught us how to get the full address but, as GRUB is build in 32bi=
t
> and the value is 64 we need to implement an asm helper in order to access
> it.
>
> Marcelo Cerri, from ltc security team, helped me writing an asm help to
> access the address but we still didn't managed to make it work.
>
> We will continue to work in the asm to see if we can access the address.
>
> Besides that, I'm going to implement an address validation in GRUB before
> it tries to access the address. If the address is invalid it will return =
an
> exception and will continue to run in text mode.
>
> Signed-off-by: Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>
> Signed-off-by: Robbie Harwood <rharwood@redhat.com>
> ---
>  grub-core/kern/ieee1275/cmain.c  | 5 ++++-
>  grub-core/video/ieee1275.c       | 9 ++++++---
>  include/grub/ieee1275/ieee1275.h | 2 ++
>  3 files changed, 12 insertions(+), 4 deletions(-)
>
> diff --git a/grub-core/kern/ieee1275/cmain.c
> b/grub-core/kern/ieee1275/cmain.c
> index e74de3248..810a089a9 100644
> --- a/grub-core/kern/ieee1275/cmain.c
> +++ b/grub-core/kern/ieee1275/cmain.c
> @@ -89,7 +89,10 @@ grub_ieee1275_find_options (void)
>    }
>
>    if (rc >=3D 0 && grub_strncmp (tmp, "IBM", 3) =3D=3D 0)
> -    grub_ieee1275_set_flag
> (GRUB_IEEE1275_FLAG_NO_TREE_SCANNING_FOR_DISKS);
> +    {
> +      grub_ieee1275_set_flag
> (GRUB_IEEE1275_FLAG_NO_TREE_SCANNING_FOR_DISKS);
> +      grub_ieee1275_set_flag (GRUB_IEEE1275_FLAG_DISABLE_VIDEO_SUPPORT);
> +    }
>
>    /* Old Macs have no key repeat, newer ones have fully working one.
>       The ones inbetween when repeated key generates an escaoe sequence
> diff --git a/grub-core/video/ieee1275.c b/grub-core/video/ieee1275.c
> index ca3d3c3b2..5592e4bb7 100644
> --- a/grub-core/video/ieee1275.c
> +++ b/grub-core/video/ieee1275.c
> @@ -351,9 +351,12 @@ static struct grub_video_adapter
> grub_video_ieee1275_adapter =3D
>
>  GRUB_MOD_INIT(ieee1275_fb)
>  {
> -  find_display ();
> -  if (display)
> -    grub_video_register (&grub_video_ieee1275_adapter);
> +  if (! grub_ieee1275_test_flag
> (GRUB_IEEE1275_FLAG_DISABLE_VIDEO_SUPPORT))
> +    {
> +      find_display ();
> +      if (display)
> +        grub_video_register (&grub_video_ieee1275_adapter);
> +    }
>  }
>
>  GRUB_MOD_FINI(ieee1275_fb)
> diff --git a/include/grub/ieee1275/ieee1275.h
> b/include/grub/ieee1275/ieee1275.h
> index 4f6e6aaa0..db0ec5f4c 100644
> --- a/include/grub/ieee1275/ieee1275.h
> +++ b/include/grub/ieee1275/ieee1275.h
> @@ -145,6 +145,8 @@ enum grub_ieee1275_flag
>    GRUB_IEEE1275_FLAG_POWER_VM,
>
>    GRUB_IEEE1275_FLAG_POWER_KVM,
> +
> +  GRUB_IEEE1275_FLAG_DISABLE_VIDEO_SUPPORT
>  };
>
>  extern int EXPORT_FUNC(grub_ieee1275_test_flag) (enum grub_ieee1275_flag
> flag);
> --
> 2.46.2
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000001f5a590623f06b2c
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Can you add a short comment in cmain why it&#39;s needed?=
 It should mention 32-bit address truncation. The story in the commit messa=
ge, on the other hand, is way too long. It needs to be summarized with a li=
nk to full story.</div><br><div class=3D"gmail_quote"><div dir=3D"ltr" clas=
s=3D"gmail_attr">Le lun. 7 oct. 2024, 21:19, Leo Sandoval &lt;<a href=3D"ma=
ilto:lsandova@redhat.com">lsandova@redhat.com</a>&gt; a =C3=A9crit=C2=A0:<b=
r></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border=
-left:1px #ccc solid;padding-left:1ex">From: Paulo Flabiano Smorigo &lt;<a =
href=3D"mailto:pfsmorigo@br.ibm.com" target=3D"_blank" rel=3D"noreferrer">p=
fsmorigo@br.ibm.com</a>&gt;<br>
<br>
Disable GRUB Video Support from IBM Power Machines. This patch fixes what<b=
r>
is describe above and should fix <a href=3D"https://bugzilla.redhat.com/sho=
w_bug.cgi?id=3D973205.C&amp;P" rel=3D"noreferrer noreferrer" target=3D"_bla=
nk">https://bugzilla.redhat.com/show_bug.cgi?id=3D973205.<br>
C&amp;P</a> the bz problem&#39;s description:<br>
<br>
Grub crashes if it tries to run in video mode.<br>
<br>
I&#39;m currently testing with grub rpm from f18 in a lpar inside a Power 7=
R2 machine using a matrox video card attached.<br>
<br>
To reproduce you need to redirect the console to the video output.<br>
<br>
This will happens:<br>
<br>
IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM=
<br>
IBM IBM IBM IBM IBM IBM=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0IBM IBM IBM IBM IBM IBM=
<br>
IBM IBM IBM IBM IBM IBM=C2=A0 =C2=A0 =C2=A0STARTING SOFTWARE=C2=A0 =C2=A0 =
=C2=A0 =C2=A0IBM IBM IBM IBM IBM IBM<br>
IBM IBM IBM IBM IBM IBM=C2=A0 =C2=A0 =C2=A0 =C2=A0 PLEASE WAIT...=C2=A0 =C2=
=A0 =C2=A0 =C2=A0IBM IBM IBM IBM IBM IBM<br>
IBM IBM IBM IBM IBM IBM=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0IBM IBM IBM IBM IBM IBM=
<br>
IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM=
<br>
IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM=
<br>
IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM=
<br>
IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM=
<br>
IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM=
<br>
IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM=
<br>
IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM=
<br>
IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM=
<br>
IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM=
<br>
IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM=
<br>
IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM IBM=
<br>
<br>
Welcome to GRUB<br>
<br>
DEFAULT CATCH!, exception-handler=3Dfff00300<br>
at=C2=A0 =C2=A0%SRR0: 000000000020ac80=C2=A0 =C2=A0%SRR1: 0000000000003002<=
br>
Open Firmware exception handler entered from non-OF code<br>
<br>
Client&#39;s Fix Pt Regs:<br>
=C2=A000 0000000000780c38 0000000001adfc40 0000000000000000 000000001800000=
0<br>
=C2=A004 0000000000780850 000000000004afff 00000000001d2bb0 000000000000000=
0<br>
=C2=A008 0000000018000000 fffffffffffb5000 000000001804b000 0000000001adfc5=
0<br>
=C2=A00c 0000000000000008 0000000000000000 0000000000800050 000000000200006=
6<br>
=C2=A010 0000000002000065 0000000002000070 000000000200006e 000000000200006=
7<br>
=C2=A014 0000000002000063 0000000000000001 00000000001a0000 000000000000000=
2<br>
=C2=A018 0000000000000002 0000000000000000 0000000000780dce 00000000ffff808=
0<br>
=C2=A01c 0000000000000067 00000000001d3de0 00000000001d2b30 000000000000000=
2<br>
Special Regs:<br>
=C2=A0 =C2=A0 %IV: 00000300=C2=A0 =C2=A0 =C2=A0%CR: 22002084=C2=A0 =C2=A0 %=
XER: 20000000=C2=A0 %DSISR: 42000000<br>
=C2=A0 %SRR0: 000000000020ac80=C2=A0 =C2=A0%SRR1: 0000000000003002<br>
=C2=A0 =C2=A0 %LR: 0000000000006584=C2=A0 =C2=A0 %CTR: 000000000004b000<br>
=C2=A0 =C2=A0%DAR: 000000001804afff<br>
Virtual PID =3D 0<br>
=C2=A0ok<br>
0 &gt;<br>
<br>
In Power, GRUB has video support and works fine with PowerMAC.<br>
<br>
Theorically it should works with IBM machines as well but, using a Matrox v=
ideocard and grub.cfg with the video option enabled, GRUB crashes as we saw=
 above.<br>
<br>
Using GRUB debug we saw that the crash happens because GRUB tries to access=
 the video card address:<br>
<br>
video/ieee1275.c:236: IEEE1275: keeping current mode 640x480<br>
video/ieee1275.c:266: IEEE1275: initialising FB @ 0x18000000 640x480x8<br>
<br>
GRUB gets the address from the display card node from openfirmware. The pro=
perty is called &quot;address&quot;:<br>
<br>
0 &gt; dev /pci@80000002000000d/pci@0/display@0=C2=A0 ok<br>
0 &gt; .properties<br>
ibm,loc-code=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 U78AB.001.WZSHS9P-P1-=
C7-T1<br>
vendor-id=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A00000102b<br=
>
device-id=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A000002527<br=
>
revision-id=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A000000001<br>
class-code=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 00030000<br>
interrupts=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 00000001<br>
min-grant=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A000000010<br=
>
max-latency=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A000000020<br>
subsystem-vendor-id=C2=A0 =C2=A0 =C2=A00000102b<br>
subsystem-id=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 00002300<br>
devsel-speed=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 00000001<br>
fast-back-to-back<br>
built-in<br>
name=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 d=
isplay<br>
compatible=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 MTRX,G550<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 pci102b,2527<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 pciclass,030000<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 display<br>
reg=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A000990000 00000000 00000000=C2=A0 00000000 00000000<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 02990030 00000000 00000000=C2=A0 00000000 00010000<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 02990010 00000000 00000000=C2=A0 00000000 04000000<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 02990014 00000000 00000000=C2=A0 00000000 00800000<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 02990018 00000000 00000000=C2=A0 00000000 00800000<br>
fcode-rom-offset=C2=A0 =C2=A0 =C2=A0 =C2=A0 00009000<br>
device_type=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0display<br>
character-set=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ISO8859-1<br>
iso6429-1983-colors<br>
power-consumption=C2=A0 =C2=A0 =C2=A0 =C2=A000000000 00000000 007270e0 0072=
70e0 00000000 00000000 007b98a0 007b98a0<br>
ibm,fw-revision-level=C2=A0 =C2=A000000100<br>
assigned-addresses=C2=A0 =C2=A0 =C2=A0 82990010 00000000 f8000000=C2=A0 000=
00000 04000000<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 82990014 00000000 f7000000=C2=A0 00000000 00800000<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 82990018 00000000 f7800000=C2=A0 00000000 00800000<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 82990030 00000000 f6fe0000=C2=A0 00000000 00020000<br>
address=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0180000=
00 17000000<br>
width=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A00=
0000280<br>
height=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 000001=
e0<br>
depth=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A00=
0000008<br>
linebytes=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A000000280<br=
>
bios release=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 01000000<br>
<br>
=C2=A0ok<br>
0 &gt;<br>
<br>
Kleber Sacilotto sent me the address that linux returned from the probe:<br=
>
<br>
99:00.0 VGA compatible controller: Matrox Electronics Systems Ltd. Millenni=
um G550 (rev 01) (prog-if 00 [VGA controller])<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 Subsystem: Matrox Electronics Systems Ltd. Mill=
ennium G550 LP PCIE<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 Control: I/O- Mem+ BusMaster- SpecCycle- MemWIN=
V- VGASnoop- ParErr- Stepping- SERR- FastB2B- DisINTx-<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 Status: Cap+ 66MHz- UDF- FastB2B+ ParErr- DEVSE=
L=3Dmedium &gt;TAbort- &lt;TAbort- &lt;MAbort- &gt;SERR- &lt;PERR- INTx-<br=
>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 Interrupt: pin A routed to IRQ 0<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 Region 0: Memory at 3da318000000 (32-bit, prefe=
tchable) [size=3D64M]<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 Region 1: Memory at 3da317000000 (32-bit, non-p=
refetchable) [size=3D8M]<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 Region 2: Memory at 3da317800000 (32-bit, non-p=
refetchable) [size=3D8M]<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 Expansion ROM at 3da316fe0000 [disabled] [size=
=3D128K]<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 Capabilities: [dc] Power Management version 2<b=
r>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 Flags: PMEClk- DSI+=
 D1- D2- AuxCurrent=3D0mA PME(D0-,D1-,D2-,D3hot-,D3cold-)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 Status: D0 NoSoftRs=
t- PME-Enable- DSel=3D0 DScale=3D0 PME-<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 Capabilities: [f0] AGP version 2.0<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 Status: RQ=3D32 Iso=
- ArqSz=3D0 Cal=3D0 SBA+ ITACoh- GART64- HTrans- 64bit- FW- AGP3- Rate=3Dx1=
,x2<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 Command: RQ=3D1 Arq=
Sz=3D0 Cal=3D0 SBA- AGP- GART64- 64bit- FW- Rate=3D&lt;none&gt;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 Kernel driver in use: matroxfb<br>
<br>
The address is 64bit and display property in openfirmware was cut because i=
t&#39;s &quot;encode-int&quot; (32bit):<br>
<br>
From linux:<br>
Region 0: Memory at 3da318000000 (32-bit, prefetchable) [size=3D64M]<br>
Region 1: Memory at 3da317000000 (32-bit, non-prefetchable) [size=3D8M]<br>
<br>
From openfirmware:<br>
address=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0180000=
00 17000000<br>
<br>
David Randall confirmed that the linux address is right after getting the f=
ull address using other properties from the videocard node.<br>
<br>
We talked with Colleen about the address property from the Matrox card and =
she said that the node is generated from a FCode that is inside the card, o=
wned by Matrox.<br>
<br>
Openfirmware works in 32bit mode so GRUB for Power is hotwired in 32bit, ev=
en for 64bit machines.<br>
<br>
David taught us how to get the full address but, as GRUB is build in 32bit =
and the value is 64 we need to implement an asm helper in order to access i=
t.<br>
<br>
Marcelo Cerri, from ltc security team, helped me writing an asm help to acc=
ess the address but we still didn&#39;t managed to make it work.<br>
<br>
We will continue to work in the asm to see if we can access the address.<br=
>
<br>
Besides that, I&#39;m going to implement an address validation in GRUB befo=
re it tries to access the address. If the address is invalid it will return=
 an exception and will continue to run in text mode.<br>
<br>
Signed-off-by: Paulo Flabiano Smorigo &lt;<a href=3D"mailto:pfsmorigo@br.ib=
m.com" target=3D"_blank" rel=3D"noreferrer">pfsmorigo@br.ibm.com</a>&gt;<br=
>
Signed-off-by: Robbie Harwood &lt;<a href=3D"mailto:rharwood@redhat.com" ta=
rget=3D"_blank" rel=3D"noreferrer">rharwood@redhat.com</a>&gt;<br>
---<br>
=C2=A0grub-core/kern/ieee1275/cmain.c=C2=A0 | 5 ++++-<br>
=C2=A0grub-core/video/ieee1275.c=C2=A0 =C2=A0 =C2=A0 =C2=A0| 9 ++++++---<br=
>
=C2=A0include/grub/ieee1275/ieee1275.h | 2 ++<br>
=C2=A03 files changed, 12 insertions(+), 4 deletions(-)<br>
<br>
diff --git a/grub-core/kern/ieee1275/cmain.c b/grub-core/kern/ieee1275/cmai=
n.c<br>
index e74de3248..810a089a9 100644<br>
--- a/grub-core/kern/ieee1275/cmain.c<br>
+++ b/grub-core/kern/ieee1275/cmain.c<br>
@@ -89,7 +89,10 @@ grub_ieee1275_find_options (void)<br>
=C2=A0 =C2=A0}<br>
<br>
=C2=A0 =C2=A0if (rc &gt;=3D 0 &amp;&amp; grub_strncmp (tmp, &quot;IBM&quot;=
, 3) =3D=3D 0)<br>
-=C2=A0 =C2=A0 grub_ieee1275_set_flag (GRUB_IEEE1275_FLAG_NO_TREE_SCANNING_=
FOR_DISKS);<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_ieee1275_set_flag (GRUB_IEEE1275_FLAG_NO_TREE_SC=
ANNING_FOR_DISKS);<br>
+=C2=A0 =C2=A0 =C2=A0 grub_ieee1275_set_flag (GRUB_IEEE1275_FLAG_DISABLE_VI=
DEO_SUPPORT);<br>
+=C2=A0 =C2=A0 }<br>
<br>
=C2=A0 =C2=A0/* Old Macs have no key repeat, newer ones have fully working =
one.<br>
=C2=A0 =C2=A0 =C2=A0 The ones inbetween when repeated key generates an esca=
oe sequence<br>
diff --git a/grub-core/video/ieee1275.c b/grub-core/video/ieee1275.c<br>
index ca3d3c3b2..5592e4bb7 100644<br>
--- a/grub-core/video/ieee1275.c<br>
+++ b/grub-core/video/ieee1275.c<br>
@@ -351,9 +351,12 @@ static struct grub_video_adapter grub_video_ieee1275_a=
dapter =3D<br>
<br>
=C2=A0GRUB_MOD_INIT(ieee1275_fb)<br>
=C2=A0{<br>
-=C2=A0 find_display ();<br>
-=C2=A0 if (display)<br>
-=C2=A0 =C2=A0 grub_video_register (&amp;grub_video_ieee1275_adapter);<br>
+=C2=A0 if (! grub_ieee1275_test_flag (GRUB_IEEE1275_FLAG_DISABLE_VIDEO_SUP=
PORT))<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 find_display ();<br>
+=C2=A0 =C2=A0 =C2=A0 if (display)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_video_register (&amp;grub_video_ieee1275_=
adapter);<br>
+=C2=A0 =C2=A0 }<br>
=C2=A0}<br>
<br>
=C2=A0GRUB_MOD_FINI(ieee1275_fb)<br>
diff --git a/include/grub/ieee1275/ieee1275.h b/include/grub/ieee1275/ieee1=
275.h<br>
index 4f6e6aaa0..db0ec5f4c 100644<br>
--- a/include/grub/ieee1275/ieee1275.h<br>
+++ b/include/grub/ieee1275/ieee1275.h<br>
@@ -145,6 +145,8 @@ enum grub_ieee1275_flag<br>
=C2=A0 =C2=A0GRUB_IEEE1275_FLAG_POWER_VM,<br>
<br>
=C2=A0 =C2=A0GRUB_IEEE1275_FLAG_POWER_KVM,<br>
+<br>
+=C2=A0 GRUB_IEEE1275_FLAG_DISABLE_VIDEO_SUPPORT<br>
=C2=A0};<br>
<br>
=C2=A0extern int EXPORT_FUNC(grub_ieee1275_test_flag) (enum grub_ieee1275_f=
lag flag);<br>
-- <br>
2.46.2<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--0000000000001f5a590623f06b2c--


--===============1839973553694131883==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============1839973553694131883==--

