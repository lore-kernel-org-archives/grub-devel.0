Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AF131C47258
	for <grub-devel@archiver.kernel.org>; Wed, 17 Jan 2024 16:49:19 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rQ95l-0007up-Ra; Wed, 17 Jan 2024 11:48:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rQ95k-0007t6-3v
 for grub-devel@gnu.org; Wed, 17 Jan 2024 11:48:40 -0500
Received: from mail-lj1-x232.google.com ([2a00:1450:4864:20::232])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rQ95h-0002YS-Kw
 for grub-devel@gnu.org; Wed, 17 Jan 2024 11:48:39 -0500
Received: by mail-lj1-x232.google.com with SMTP id
 38308e7fff4ca-2cd853c159eso81857831fa.2
 for <grub-devel@gnu.org>; Wed, 17 Jan 2024 08:48:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1705510115; x=1706114915; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=2xlRH2ZA9PVfQiq6exkHuUFG4UtkPZfE6KB23OaD8G4=;
 b=fGBld8nPxovUkvoG7dRSX9Z3Vg9aHc5j/u4FkUR7rrOs33WfZG/RP9nkbkoVwHLesh
 aYw+eFBtReNtmA87PY+ZexrMMkqcmyZKsWnnGsSaROLINKlwhXr+jfiOus3kcP5X5zHm
 Gi1LQMeuxdZJA30kPTrRHj1KWkjPThwHY3nD0LGGbimha4GBiTHnPStxXivQ1cHlxphQ
 fkPhTinE9OfanO5ZRGVv1fEkLasN/WCif3ZWUz6RI4wQI1AXh5Mp9PNhPOYcaMWNPTHb
 gqRaCS9/0QA7Hg5lj/PL+VvmmUPOTi5Yu2L80F3XDytTegXT2ApJbqUMDQ/SwW226jlT
 ZaFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1705510115; x=1706114915;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=2xlRH2ZA9PVfQiq6exkHuUFG4UtkPZfE6KB23OaD8G4=;
 b=bHqtZaMVMXGxGtXlF7wk49nXXekjUM6dr+Fo35OwiSpRHSXIMCYd5YjWMiFNHv/N9K
 VeRlDcWpNbuHjD8kFb5g1ueEkVg5X8r5Z9OY7XAga9SZ83hRhNQkQAFg6cLAVHWkuPfz
 q1hRna+KaprCQAU6im7/zXEnPbTpoHYNpOihZRgkXYA7JKUJLEG6tbhy3yLqdStvTATK
 PJlNELebA6Y4EAfLgY/zvh4pVz9gFJytsoe4n53IUL+14fNmF1I2xLCOjMSlmdWz4rmj
 cOetudK9bSfyFK50lm6bU1slQMXINHyV8ZgWwsqEjKGCClvalZpiym4+LstymFVph3uY
 WIuA==
X-Gm-Message-State: AOJu0YxhSjR7WCjXCl5oKW3bLM8BqRc0EyNloCtTT2aPymBoTGSNaDal
 bVUVt8MDATL0NDKhCStTXMk5Kb3KnEFo34HiF67PdL1dKkwlig==
X-Google-Smtp-Source: AGHT+IG20RGDUwXmsWxSpdzqMwV6A4GGyHywfnrlSD4ozimNCFvXkHIF0r+SSWJaXpKuCDtCJXKPpILfOpEVjx3NSAA=
X-Received: by 2002:a05:651c:104d:b0:2cd:46c2:774 with SMTP id
 x13-20020a05651c104d00b002cd46c20774mr4798472ljm.97.1705510114629; Wed, 17
 Jan 2024 08:48:34 -0800 (PST)
MIME-Version: 1.0
References: <0bfa8061-1bae-4c30-a746-333919629228@plouf.fr.eu.org>
 <CAEaD8JPkP8OsOKM2-rB5G+Uq0fEFLRr_JvLOn=NXLXc6Ya+dug@mail.gmail.com>
 <160a8964-9c8f-4574-a153-82961f600706@plouf.fr.eu.org>
In-Reply-To: <160a8964-9c8f-4574-a153-82961f600706@plouf.fr.eu.org>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 17 Jan 2024 19:48:22 +0300
Message-ID: <CAEaD8JMJ_6TKYH-C+maV03g6NE25EcpNys8_W=uG2RBYNN4Tcw@mail.gmail.com>
Subject: Re: [PATCH] util/grub.d/30_os-prober.in: Conditionally show or hide
 chain and efi menu entries
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::232;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x232.google.com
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
Content-Type: multipart/mixed; boundary="===============2126441379579288262=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============2126441379579288262==
Content-Type: multipart/alternative; boundary="0000000000008b1a0c060f270464"

--0000000000008b1a0c060f270464
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le mer. 17 janv. 2024, 18:10, Pascal Hambourg <pascal@plouf.fr.eu.org> a
=C3=A9crit :

> On 17/01/2024 at 04:15, Vladimir 'phcoder' Serbinenko wrote:
> >>            onstr=3D"$(gettext_printf "(on %s)" "${DEVICE}")"
> >>          cat << EOF
> >> +if [ "\$grub_platform" !=3D "efi" ]; then
> >
> > This is not the right check. Only "pc" platform supports chainloadin
> > boot sector. All other: coreboot, qemu, emu, ieee1275, xen and
> > non-x86. The only one which might is xen_pvh but this needs to be
> > checked
>
> I expect os-prober to report boot type "chain" only on platforms which
> support chainloading. Isn't it enough ?

Os-prober has no idea how system is booted. And one of my systems can boot
as any of coreboot, multiboot, EFI, PC or xen. Then I can run qemu version
using whole disk. This together means that the same disk can boot in any
way.

> The goal is to hide "chain" menu
> entries when booting in EFI mode, no more.
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000008b1a0c060f270464
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le mer. 17 janv. 2024, 18:10, Pascal Hambourg &lt;<a h=
ref=3D"mailto:pascal@plouf.fr.eu.org">pascal@plouf.fr.eu.org</a>&gt; a =C3=
=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0=
 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On 17/01/2024 at 04:=
15, Vladimir &#39;phcoder&#39; Serbinenko wrote:<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 onstr=3D&quot;$(gettext_p=
rintf &quot;(on %s)&quot; &quot;${DEVICE}&quot;)&quot;<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 cat &lt;&lt; EOF<br>
&gt;&gt; +if [ &quot;\$grub_platform&quot; !=3D &quot;efi&quot; ]; then<br>
&gt; <br>
&gt; This is not the right check. Only &quot;pc&quot; platform supports cha=
inloadin<br>
&gt; boot sector. All other: coreboot, qemu, emu, ieee1275, xen and<br>
&gt; non-x86. The only one which might is xen_pvh but this needs to be<br>
&gt; checked<br>
<br>
I expect os-prober to report boot type &quot;chain&quot; only on platforms =
which <br>
support chainloading. Isn&#39;t it enough ?</blockquote></div></div><div di=
r=3D"auto">Os-prober has no idea how system is booted. And one of my system=
s can boot as any of coreboot, multiboot, EFI, PC or xen. Then I can run qe=
mu version using whole disk. This together means that the same disk can boo=
t in any way.</div><div dir=3D"auto"><div class=3D"gmail_quote"><blockquote=
 class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc soli=
d;padding-left:1ex"> The goal is to hide &quot;chain&quot; menu <br>
entries when booting in EFI mode, no more.<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--0000000000008b1a0c060f270464--


--===============2126441379579288262==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============2126441379579288262==--

