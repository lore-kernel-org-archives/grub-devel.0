Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 397C0C4332F
	for <grub-devel@archiver.kernel.org>; Tue, 14 Nov 2023 04:05:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r2kfx-0005dG-Eh; Mon, 13 Nov 2023 23:05:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dimitri.ledkov@canonical.com>)
 id 1r2kfv-0005d4-QR
 for grub-devel@gnu.org; Mon, 13 Nov 2023 23:05:19 -0500
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dimitri.ledkov@canonical.com>)
 id 1r2kfs-0002fV-P3
 for grub-devel@gnu.org; Mon, 13 Nov 2023 23:05:19 -0500
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 2F8BC40C55
 for <grub-devel@gnu.org>; Tue, 14 Nov 2023 04:05:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1699934713;
 bh=fW1jqRbpgvwRmtxFzvMuOV4RE4kX6uVlu27wLYi7bWA=;
 h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
 To:Cc:Content-Type;
 b=bA16C6O+8HmXeWc+TOBZ2ESk02Pcq4E1geQK9W7U4QPnrcoy9U4rv3FPWcaoKTW7L
 wrjUX8DEPztJ3HTA3RgR5FgcWnSn76xuj8M0720zJgSyWPjJvx1mCrF+nfTjmzyi9J
 Ksufuv2AkvLk3ahzfutC+nILAYUInZ3xYAk4h/FTRho5QtoAwvyBNyANSw2ltBwGtc
 SZZSDg+2fIoNg85dQUMOJUmHLMZySEXiCpREEj8Y0Hq82NrUfTSxm5NsCajCxwG+xx
 2xj/SUZ+9E4062j1j3c4DJsTuXBroV17zPNUC8HbhL8jHTS4SOSeKR8s45NWfSSpaA
 74PqkGCU1UhXg==
Received: by mail-wm1-f69.google.com with SMTP id
 5b1f17b1804b1-4091c9bdb8eso33613435e9.1
 for <grub-devel@gnu.org>; Mon, 13 Nov 2023 20:05:13 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1699934712; x=1700539512;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=fW1jqRbpgvwRmtxFzvMuOV4RE4kX6uVlu27wLYi7bWA=;
 b=S34CODgvCW/nQjrdOpn/Xl+qbfgW6E3vLX/CcM/zszkdu2mcQi1KcH3pJQhroQuZUZ
 taN2O0EpocVOlx3haG8a/Cu0L9PQDoF7e1nsMNN9UqxcdQsg++/lXjDTBD0OX9SaaHo3
 +vKqie2CUiZuV7KE5IUCmsApvBGfQ7LEgCSxCJmrnVIqxHQLjztceaKav0EMI6DVR59d
 CKSvqIvbvmamNe5KgNtr0MmKjbJVur+EFutsM4bx1Jb38u5b4GE3K6bSZJyqGhl1jCwy
 vILnonAkbLMjMcZudP9jsXYRgV4N3PBaMJtzk0mFG6pKrQ5dMo0aEvRDJi5cmDUCIfQw
 Ctqg==
X-Gm-Message-State: AOJu0Yx0971ozRFobYGK9sfqZhWpZ748Nyf8nwcJN9erWZC1Lb1J7zvU
 6J4+KlQUhVXlWbpk5e4nrGD+LU9iY6iFnNzPXoAZ+luElR8/kxtMPzoeLEKQKHo95u6vIINeghZ
 6Pm5Kl3sl7ICMzpJvxilHb712WnbBESP/usF6yFqWFb8Zi7U98Ms4
X-Received: by 2002:a05:6000:1849:b0:32f:995b:41d3 with SMTP id
 c9-20020a056000184900b0032f995b41d3mr1009630wri.32.1699934712427; 
 Mon, 13 Nov 2023 20:05:12 -0800 (PST)
X-Google-Smtp-Source: AGHT+IE+PiDn27y9p3920jADxa4l0XhwJQ57CU2PTXfzxMZ5tVY2H3DwdYlcupYaFxOZTDgrMuXi6iq5bHfZC/8F2mA=
X-Received: by 2002:a05:6000:1849:b0:32f:995b:41d3 with SMTP id
 c9-20020a056000184900b0032f995b41d3mr1009623wri.32.1699934712075; Mon, 13 Nov
 2023 20:05:12 -0800 (PST)
MIME-Version: 1.0
References: <20231112032342.2889770-1-development@efficientek.com>
 <cd0c4bfb-314d-4d6c-a342-1eed700a15a1@gmx.de>
 <20231113161850.ua3m7friwwujv2kl@tomti.i.net-space.pl>
 <20231113211748.0ca1369b@crass-HP-ZBook-15-G2>
In-Reply-To: <20231113211748.0ca1369b@crass-HP-ZBook-15-G2>
From: Dimitri John Ledkov <dimitri.ledkov@canonical.com>
Date: Tue, 14 Nov 2023 04:05:00 +0000
Message-ID: <CADWks+a=BZGgR4yq_SrUK=nuejLxPUR7nm1sdb+L6b4E43jTaw@mail.gmail.com>
Subject: Re: [PATCH] efi: Initialize canary to non-zero value
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <dkiper@net-space.pl>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 Chris Coulson <chris.coulson@canonical.com>
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=dimitri.ledkov@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
Content-Type: multipart/mixed; boundary="===============0937523604364826923=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============0937523604364826923==
Content-Type: multipart/alternative; boundary="000000000000a7b34e060a14e449"

--000000000000a7b34e060a14e449
Content-Type: text/plain; charset="UTF-8"

On Tue, 14 Nov 2023, 03:19 Glenn Washburn, <development@efficientek.com>
wrote:

> On Mon, 13 Nov 2023 17:18:50 +0100
> Daniel Kiper <dkiper@net-space.pl> wrote:
>
> > On Sun, Nov 12, 2023 at 08:22:42AM +0100, Heinrich Schuchardt wrote:
> > > On 11/12/23 04:23, Glenn Washburn wrote:
> > > > The canary, __stack_chk_guard, is in the BSS and so will get
> initialized to
> > > > zero if it is not explicitly initialized. If the UEFI firmware does
> not
> > > > support the RNG protocol, then the canary will not be randomized and
> will
> > > > be used as zero. This seems like a possibly easier value to write by
> an
> > > > attacker. Initialize canary to static random bytes, so that it is
> still
> > > > random when there is not RNG protocol.
>
> Ugh. s/not/no/
>
> > > >
> > > > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > >
> > > Reviewed-by: Heinrich Schuchardt <xypron.glpk@gmx.de>
> >
> > Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> >
> > > > ---
> > > >   grub-core/kern/efi/init.c | 2 +-
> > > >   1 file changed, 1 insertion(+), 1 deletion(-)
> > > >
> > > > diff --git a/grub-core/kern/efi/init.c b/grub-core/kern/efi/init.c
> > > > index 0e28bea17a76..b85d98ca47fd 100644
> > > > --- a/grub-core/kern/efi/init.c
> > > > +++ b/grub-core/kern/efi/init.c
> > > > @@ -41,7 +41,7 @@ static grub_guid_t rng_protocol_guid =
> GRUB_EFI_RNG_PROTOCOL_GUID;
> > > >
> > > >   static grub_efi_uint8_t stack_chk_guard_buf[32];
> > > >
> > > > -grub_addr_t __stack_chk_guard;
> > > > +grub_addr_t __stack_chk_guard = (grub_addr_t) 0x92f2b7e2f193b25c;
>
> Just now reflecting on this I had the idea that perhaps even better is
> to have this randomly generated at build time and inserted as an
> autoconf variable. Then every build would have a different canary.
> I think I'll send a patch for this soon.
>


But please insure it is reproducible (as in reproducible builds initiative).

But also, one already has time and date macros that are unique and
reproducible in most distros. Can you use TIME macro as either the random
value or the seed to make a suitable random number?

https://reproducible-builds.org/docs/source-date-epoch/ and all the ways it
is already available at cpp time.



> >
> > I would add last sentence from the commit message before this line.
> > I can do it for you before push...
>
> Sure. And please remove the 't' mentioned above in the commit message.
>
> Glenn
>
> >
> > > >
> > > >   void __attribute__ ((noreturn))
> > > >   __stack_chk_fail (void)
> >
> > Daniel
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000a7b34e060a14e449
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">On Tue, 14 Nov 2023, 03:19 Glenn Washburn, &lt;<a href=
=3D"mailto:development@efficientek.com">development@efficientek.com</a>&gt;=
 wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8=
ex;border-left:1px #ccc solid;padding-left:1ex">On Mon, 13 Nov 2023 17:18:5=
0 +0100<br>
Daniel Kiper &lt;<a href=3D"mailto:dkiper@net-space.pl" target=3D"_blank" r=
el=3D"noreferrer">dkiper@net-space.pl</a>&gt; wrote:<br>
<br>
&gt; On Sun, Nov 12, 2023 at 08:22:42AM +0100, Heinrich Schuchardt wrote:<b=
r>
&gt; &gt; On 11/12/23 04:23, Glenn Washburn wrote:<br>
&gt; &gt; &gt; The canary, __stack_chk_guard, is in the BSS and so will get=
 initialized to<br>
&gt; &gt; &gt; zero if it is not explicitly initialized. If the UEFI firmwa=
re does not<br>
&gt; &gt; &gt; support the RNG protocol, then the canary will not be random=
ized and will<br>
&gt; &gt; &gt; be used as zero. This seems like a possibly easier value to =
write by an<br>
&gt; &gt; &gt; attacker. Initialize canary to static random bytes, so that =
it is still<br>
&gt; &gt; &gt; random when there is not RNG protocol.<br>
<br>
Ugh. s/not/no/<br>
<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; Signed-off-by: Glenn Washburn &lt;<a href=3D"mailto:developm=
ent@efficientek.com" target=3D"_blank" rel=3D"noreferrer">development@effic=
ientek.com</a>&gt;<br>
&gt; &gt;<br>
&gt; &gt; Reviewed-by: Heinrich Schuchardt &lt;<a href=3D"mailto:xypron.glp=
k@gmx.de" target=3D"_blank" rel=3D"noreferrer">xypron.glpk@gmx.de</a>&gt;<b=
r>
&gt; <br>
&gt; Reviewed-by: Daniel Kiper &lt;<a href=3D"mailto:daniel.kiper@oracle.co=
m" target=3D"_blank" rel=3D"noreferrer">daniel.kiper@oracle.com</a>&gt;<br>
&gt; <br>
&gt; &gt; &gt; ---<br>
&gt; &gt; &gt;=C2=A0 =C2=A0grub-core/kern/efi/init.c | 2 +-<br>
&gt; &gt; &gt;=C2=A0 =C2=A01 file changed, 1 insertion(+), 1 deletion(-)<br=
>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; diff --git a/grub-core/kern/efi/init.c b/grub-core/kern/efi/=
init.c<br>
&gt; &gt; &gt; index 0e28bea17a76..b85d98ca47fd 100644<br>
&gt; &gt; &gt; --- a/grub-core/kern/efi/init.c<br>
&gt; &gt; &gt; +++ b/grub-core/kern/efi/init.c<br>
&gt; &gt; &gt; @@ -41,7 +41,7 @@ static grub_guid_t rng_protocol_guid =3D G=
RUB_EFI_RNG_PROTOCOL_GUID;<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt;=C2=A0 =C2=A0static grub_efi_uint8_t stack_chk_guard_buf[32];=
<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; -grub_addr_t __stack_chk_guard;<br>
&gt; &gt; &gt; +grub_addr_t __stack_chk_guard =3D (grub_addr_t) 0x92f2b7e2f=
193b25c;<br>
<br>
Just now reflecting on this I had the idea that perhaps even better is<br>
to have this randomly generated at build time and inserted as an<br>
autoconf variable. Then every build would have a different canary.<br>
I think I&#39;ll send a patch for this soon.<br></blockquote></div></div><d=
iv dir=3D"auto"><br></div><div dir=3D"auto"><br></div><div dir=3D"auto">But=
 please insure it is reproducible (as in reproducible builds initiative).</=
div><div dir=3D"auto"><br></div><div dir=3D"auto">But also, one already has=
 time and date macros that are unique and reproducible in most distros. Can=
 you use TIME macro as either the random value or the seed to make a suitab=
le random number?</div><div dir=3D"auto"><br></div><div dir=3D"auto"><a hre=
f=3D"https://reproducible-builds.org/docs/source-date-epoch/">https://repro=
ducible-builds.org/docs/source-date-epoch/</a> and all the ways it is alrea=
dy available at cpp time.</div><div dir=3D"auto"><br></div><div dir=3D"auto=
"><br></div><div dir=3D"auto"><div class=3D"gmail_quote"><blockquote class=
=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex">
<br>
&gt; <br>
&gt; I would add last sentence from the commit message before this line.<br=
>
&gt; I can do it for you before push...<br>
<br>
Sure. And please remove the &#39;t&#39; mentioned above in the commit messa=
ge.<br>
<br>
Glenn<br>
<br>
&gt; <br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt;=C2=A0 =C2=A0void __attribute__ ((noreturn))<br>
&gt; &gt; &gt;=C2=A0 =C2=A0__stack_chk_fail (void)<br>
&gt; <br>
&gt; Daniel<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--000000000000a7b34e060a14e449--


--===============0937523604364826923==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============0937523604364826923==--

