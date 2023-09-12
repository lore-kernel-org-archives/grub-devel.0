Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F0EFAEE3F0D
	for <grub-devel@archiver.kernel.org>; Tue, 12 Sep 2023 19:07:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qg8jA-00018o-1L; Tue, 12 Sep 2023 15:07:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qg8j9-00018e-DN
 for grub-devel@gnu.org; Tue, 12 Sep 2023 15:07:11 -0400
Received: from mail-vk1-xa30.google.com ([2607:f8b0:4864:20::a30])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qg8j6-0004P0-Lb
 for grub-devel@gnu.org; Tue, 12 Sep 2023 15:07:11 -0400
Received: by mail-vk1-xa30.google.com with SMTP id
 71dfb90a1353d-48feedb90d2so2273099e0c.1
 for <grub-devel@gnu.org>; Tue, 12 Sep 2023 12:07:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1694545627; x=1695150427; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=qdHjuGFPc8Wr2+DgRQGQpUyn2G0rboM90amL6L1B6vw=;
 b=nCl7rumZl8bwC2ABPr0OphuhqKmvUKrH/n31Jjn40zdG5ftDwSrOyEoS+eQjrC1ne2
 a9OOYswndlSZJ6rvIvn0kvrbiyudUIQCtfPFkBppijI4TZ++tDAMuCr8QXIYl0nr1Lw+
 Zfncbh/10IGM114yesJY4H291/35yKHcunqodimyWTsD/C06VL1tY+GKb8RtkdHWs6gk
 LdTaZ9OAbjDy5nS0M4C6pnDUtf25wwMcJHj0WrsQnTULnCW4EM8sKJ8Dbm7Ggp+QH7Ny
 JyZEvERq86qyPvkYPSUIoFaq3JwngqOVkjnHWuNvWvN/maz0QSlLYqyQ7pO6vXalGlUi
 3zUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1694545627; x=1695150427;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=qdHjuGFPc8Wr2+DgRQGQpUyn2G0rboM90amL6L1B6vw=;
 b=PXf5N+Go/N0xKZZO7RiJJpKUNy3O1QbzFzKQrYalD9xem8gZVB3XS4uhTETWdZ6JTd
 pqzIl91KaZDauk1ZSO4tByiHg0xoOoGaOy0WjOpaNXlASIMHaQ4MSDWrEHfsZlM1VcRU
 WtkitPOuS0RWTsoffLqSYaCbctBWXRAmsAIsJykcrD7UT49akjUXOIJb0C+hIukoyjXa
 55IoPSBLXFeR77JF7aKr8ZwvbPKysTy/msuERRp8R/DPgQmpUcPfJgaZgnz0MRdAG6co
 +g5gSs1oydTjsnqIe4+oFRIx02+mijHw0c/7wZoePVvJjiLVyyAB2qG6xVpvo/y9/Yxb
 jCrg==
X-Gm-Message-State: AOJu0YxdZk+/81nbWr1gEztGRw2l+eD9gaZIMCfUn4cjTH1z6JjDBPPQ
 4rHbFFHmRFHuAjsxGlr723DSdoxDzQ5/q9leUU18SxEHGZi1mA==
X-Google-Smtp-Source: AGHT+IFskFaxg9NG8dC0p5vZmhqXyNYe6V8WXZcu/PbTmpqAmw+7GWJHyl4uIqTFTOfNG+xEwwqG7BKeULl2ihUEyKk=
X-Received: by 2002:a1f:e681:0:b0:495:be1c:5be9 with SMTP id
 d123-20020a1fe681000000b00495be1c5be9mr538749vkh.1.1694545626970; Tue, 12 Sep
 2023 12:07:06 -0700 (PDT)
MIME-Version: 1.0
References: <28419e65-2e40-a4a4-b94f-aeacd62715c7@posteo.de>
 <20230911124430.330bc57b.olaf@aepfle.de>
 <e54cbd26-3c11-59ba-1989-769d30990855@posteo.de>
In-Reply-To: <e54cbd26-3c11-59ba-1989-769d30990855@posteo.de>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 12 Sep 2023 21:06:54 +0200
Message-ID: <CAEaD8JNz0MQLRc-QoswQ4FewVKBC89Q--okKpPOnHfcr_ESZ0Q@mail.gmail.com>
Subject: Re: [PATCH] Add support for specifying the boot device by label
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2607:f8b0:4864:20::a30;
 envelope-from=phcoder@gmail.com; helo=mail-vk1-xa30.google.com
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
Content-Type: multipart/mixed; boundary="===============4946512960922454376=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============4946512960922454376==
Content-Type: multipart/alternative; boundary="00000000000026c16306052e266a"

--00000000000026c16306052e266a
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le lun. 11 sept. 2023, 13:16, darkpenguin <darkpenguin@posteo.de> a =C3=A9c=
rit :

> Hmmm, this is actually a good idea. Grub does determine the boot device
> by analyzing fstab, doesn't it?


No it doesn't

Why does it then use either UUIDs or
> device paths, based on a configuration in a separate file, instead of
> simply reusing exactly what it has found specified in fstab? That would
> have been understandable in the past, when maybe Grub did not support
> UUIDs or labels, so the algorithm would have been "find the specified
> device, then find its path and use that". But now we can simply reuse
> exactly what's specified in fstab, can't we? (Though I'm afraid figuring
> out that process is beyond my skill or capacity at the moment.)
>
>
> On 11/09/23 14:44, Olaf Hering wrote:
> > Sun, 10 Sep 2023 09:30:24 +0000 darkpenguin <darkpenguin@posteo.de>:
> >
> >> Specifying the boot device by its label rather than its UUID can be
> >> pretty useful in various situations (e.g. multiple test VMs).
> >
> > Yes, this is very true.
> >
> > It is up to the local admin to decide how the various block devices
> > are supposed to be mounted. The details how it must be done is
> > configured by the local admin via the well establish file /etc/fstab,
> > and of course other block device related configuration files.
> >
> > As you have noted, any such decision is outright ignored by grub2.
> >
> > So instead of adding more to the existing arrogance, please remove
> > the offending code and implement something that respects the local
> > configuration files.
> >
> > Thank you.
> >
> >
> > Olaf
> >
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000026c16306052e266a
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le lun. 11 sept. 2023, 13:16, darkpenguin &lt;<a href=
=3D"mailto:darkpenguin@posteo.de">darkpenguin@posteo.de</a>&gt; a =C3=A9cri=
t=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .=
8ex;border-left:1px #ccc solid;padding-left:1ex">Hmmm, this is actually a g=
ood idea. Grub does determine the boot device<br>
by analyzing fstab, doesn&#39;t it? </blockquote></div></div><div dir=3D"au=
to"><br></div><div dir=3D"auto">No it doesn&#39;t=C2=A0</div><div dir=3D"au=
to"><br></div><div dir=3D"auto"><div class=3D"gmail_quote"><blockquote clas=
s=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;pad=
ding-left:1ex">Why does it then use either UUIDs or<br>
device paths, based on a configuration in a separate file, instead of<br>
simply reusing exactly what it has found specified in fstab? That would<br>
have been understandable in the past, when maybe Grub did not support<br>
UUIDs or labels, so the algorithm would have been &quot;find the specified<=
br>
device, then find its path and use that&quot;. But now we can simply reuse<=
br>
exactly what&#39;s specified in fstab, can&#39;t we? (Though I&#39;m afraid=
 figuring<br>
out that process is beyond my skill or capacity at the moment.)<br>
<br>
<br>
On 11/09/23 14:44, Olaf Hering wrote:<br>
&gt; Sun, 10 Sep 2023 09:30:24 +0000 darkpenguin &lt;<a href=3D"mailto:dark=
penguin@posteo.de" target=3D"_blank" rel=3D"noreferrer">darkpenguin@posteo.=
de</a>&gt;:<br>
&gt; <br>
&gt;&gt; Specifying the boot device by its label rather than its UUID can b=
e<br>
&gt;&gt; pretty useful in various situations (e.g. multiple test VMs).<br>
&gt; <br>
&gt; Yes, this is very true.<br>
&gt; <br>
&gt; It is up to the local admin to decide how the various block devices<br=
>
&gt; are supposed to be mounted. The details how it must be done is<br>
&gt; configured by the local admin via the well establish file /etc/fstab,<=
br>
&gt; and of course other block device related configuration files.<br>
&gt; <br>
&gt; As you have noted, any such decision is outright ignored by grub2.<br>
&gt; <br>
&gt; So instead of adding more to the existing arrogance, please remove<br>
&gt; the offending code and implement something that respects the local<br>
&gt; configuration files.<br>
&gt; <br>
&gt; Thank you.<br>
&gt; <br>
&gt; <br>
&gt; Olaf<br>
&gt; <br>
&gt; <br>
&gt; <br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"norefer=
rer">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"n=
oreferrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listi=
nfo/grub-devel</a><br>
&gt; <br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--00000000000026c16306052e266a--


--===============4946512960922454376==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============4946512960922454376==--

