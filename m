Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6758DC5AD49
	for <grub-devel@archiver.kernel.org>; Sun,  8 Jun 2025 18:12:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uOKV7-0000Zr-If; Sun, 08 Jun 2025 14:12:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uOKV6-0000ZS-GK
 for grub-devel@gnu.org; Sun, 08 Jun 2025 14:12:08 -0400
Received: from mail-lj1-x233.google.com ([2a00:1450:4864:20::233])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uOKV4-00081m-KZ
 for grub-devel@gnu.org; Sun, 08 Jun 2025 14:12:08 -0400
Received: by mail-lj1-x233.google.com with SMTP id
 38308e7fff4ca-32addf54a00so21961521fa.1
 for <grub-devel@gnu.org>; Sun, 08 Jun 2025 11:12:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1749406323; x=1750011123; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=4MpWhA+2BE488rUctujzwJisO0aIVZqeLJNzWwatFh8=;
 b=DpKpWTIPWbY5epBldf7CphS7otj7xlWhi70TnsI0Ql/466N7QRQCqop3Ftu/OoiS5u
 lrrqBd1dRbYYzz4Rx2uMDxWIdAXyolTqaC/q6MMYOIh0zgVdvH7UHoR37miZxZJuD+BC
 liGzv0wRUaVDvu68XHoIuYk+OwNwWo/Ppx6k3YdyxEdqnAm/PA+Ih1buMp5TGxUfC3W7
 KxlqmVYG7dr/8CqT7Z7PPUbRAuo4agY+96S7COBY5Mr+xaTjUimzpEMrabXEN+jLC3Bf
 atLCZicIdLa0d/o2f8dJBPUW1gBUc0hc9Wq6itrZVrx43WRgtEtrs93wICcIyBHHu+QQ
 eC0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1749406323; x=1750011123;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=4MpWhA+2BE488rUctujzwJisO0aIVZqeLJNzWwatFh8=;
 b=Qb/49tWy60FQlVgwCLG7LCcz8O7RtK/PRm/2Fn8MXLos96uiByksZNJzAjnL8x+skM
 7MUN2CyTdpksMjD6Nj6eoia7Slv2QYpol7RWyMfp1qL9+4oQO/DmY7tKK0/J3LZv9I+E
 lyVhCxrgXine6jiLw0vnwt01Z5sI8RPyJY5EfkBDXVZGKWH7sVCuSrMu4HwPgEMHTj45
 7molQetXDPBBgb3Lr5lrVsWdqtM7nwGbEDmfdu+SSbWOJ3QHh/Apq/LTVMYMwcoL73Zv
 5WJu2rDJYgUsXSUeypWXMGV8DldfP2yd+OWkFyLTCTpqH3XxbbVg3rnQ3eJ/zc0C1pv/
 cLmw==
X-Gm-Message-State: AOJu0Yz5+BS3iYuWODPZeqM6RBAJ7MvPK2I/uiYnjvCKFqsKJOpxISIi
 fxedEwVUtNimn24kfjmU5c9morW4qgyvAeeX8zR1KjX5dM5XkJMqXACnwi16doO9zqMWw2Deydq
 CWPO0LxotmoBhlzBcnE5DBBnhYS6XdG02LQ==
X-Gm-Gg: ASbGncvKU7LXZoIRlyQihX93Uoi5tJg85JueSRiYBpn3Q/ns7hPu4Vn9ykxNVyyXzl/
 rwi3MCugTNS5CAnRyJzg0pgMblA9yc5+eELKuziDgq5eBGbxREVocHCVLecsiGRWCPyEFyzbbcS
 dGr3Y+F8tZiaYzLWsi5NwmARGTT8QvGp3k
X-Google-Smtp-Source: AGHT+IGIiJKFPZkQqtn2wmcsYOrF6G++yvPVoK3ZH+Gj/XTar14c2oPO9y9+2PQGosAze6MASgyzSG0iZVYtPSBdWFY=
X-Received: by 2002:a2e:a9a7:0:b0:32a:7750:a0e1 with SMTP id
 38308e7fff4ca-32adfc0ee43mr28084301fa.26.1749406322940; Sun, 08 Jun 2025
 11:12:02 -0700 (PDT)
MIME-Version: 1.0
References: <eme45c44a9-e1b9-432c-8a50-88237cc7aa9f@1f37d83a.com>
In-Reply-To: <eme45c44a9-e1b9-432c-8a50-88237cc7aa9f@1f37d83a.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sun, 8 Jun 2025 21:11:54 +0300
X-Gm-Features: AX0GCFvCkBLSGh8mVyzzRzM5HHFwov7nnjA2BIBB0E7fd3yi69aVTz3WGi1KhUE
Message-ID: <CAEaD8JNyBbznyrKiTnkr910EESUGNm-W09+fQbkcuMMim6cYLA@mail.gmail.com>
Subject: Re: QEMU and Grub.
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::233;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x233.google.com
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
Content-Type: multipart/mixed; boundary="===============7945466306128287475=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============7945466306128287475==
Content-Type: multipart/alternative; boundary="000000000000725f1e0637136611"

--000000000000725f1e0637136611
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

GRUB kernel doesn't have a stable interface. So it's not supported to mix
kernel and modules from different sources. What I do in your case is that I
use upstream kernel and modules with few patches to add blscfg. Those
patches are currently in review upstream

Regards
Vladimir 'phcoder' Serbinenko

Le sam. 7 juin 2025, 03:00, Shaun Reitan <shaun.reitan@ndchost.com> a
=C3=A9crit :

> I've asked this question in the past and just havn't been able to get an
> answer with a solution, or if I can even do what I want to do so I'm goin=
g
> to throw it out here again.
>
> I have a QEMU/KVM environment with flat disk images, no partitioning, no
> MBR, just a ext filesystem. These instances are not all the same and are
> running different OS's (RHEL, Ubuntu, etc). I'm wanting to boot these
> instances using grub, it's configs, and modules from the disk just the wa=
y
> it would if grub was installed onto the disk. So far I've been building
> grub images using grub-mkimage -O i386-pc -o grub.img biosdisk ext2 norma=
l
> -p '(hd0)/boot/grub' and using the -kernel option with QEMU.  This does
> work but not always. There are some situations where i'm seeing errors li=
ke
> this.
>
> unaligned pointer 0x684355af
> Aborted. Press any key to exit.
>
> The reason I want to load grub, it's modules, and config from the disk is
> that distributions like redhat have decided to create modules like blscfg
> that are not part of grubs core and I need my grub image to load those fr=
om
> the disk so that the instance boots correctly.
>
> Can I do what I'm wanting to do? If so, how?  I don't want to have to
> build a bunch of grub versions to match each OS.
>
> --
> Shaun Reitan
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000725f1e0637136611
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>GRUB kernel doesn&#39;t have a stable interface. So =
it&#39;s not supported to mix kernel and modules from different sources. Wh=
at I do in your case is that I use upstream kernel and modules with few pat=
ches to add blscfg. Those patches are currently in review upstream</div><di=
v><br></div><div data-smartmail=3D"gmail_signature">Regards<br>Vladimir &#3=
9;phcoder&#39; Serbinenko<br></div></div><br><div class=3D"gmail_quote gmai=
l_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">Le sam. 7 juin 202=
5, 03:00, Shaun Reitan &lt;<a href=3D"mailto:shaun.reitan@ndchost.com">shau=
n.reitan@ndchost.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=
=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex">



<div>I&#39;ve asked this question in the past and just havn&#39;t been able=
 to get an answer with a solution, or if I can even do what I want to do so=
 I&#39;m going to throw it out here again.<div><br></div><div>I have a QEMU=
/KVM environment with flat disk images, no partitioning, no MBR, just a ext=
 filesystem. These instances are not all the same and are running different=
 OS&#39;s (RHEL, Ubuntu, etc). I&#39;m wanting to boot these instances usin=
g grub, it&#39;s configs, and modules from the disk just the way it would i=
f grub was installed onto the disk. So far I&#39;ve been building grub imag=
es using grub-mkimage -O i386-pc -o grub.img biosdisk ext2 normal -p &#39;(=
hd0)/boot/grub&#39; and using the -kernel option with QEMU.=C2=A0 This does=
 work but not always. There are some situations where i&#39;m seeing errors=
 like this.<br><br>unaligned pointer 0x684355af
</div><div>Aborted. Press any key to exit.
</div><div><br></div><div>The reason I want to load grub, it&#39;s modules,=
 and config from the disk is that distributions like redhat have decided to=
 create modules like blscfg that are not part of grubs core and I need my g=
rub image to load those from the disk so that the instance boots correctly.=
</div><div><br></div><div>Can I do what I&#39;m wanting to do? If so, how?=
=C2=A0 I don&#39;t want to have to build a bunch of grub versions to match =
each OS.</div><div><br></div><div>--</div><div>Shaun Reitan</div><div><br><=
/div><div><br></div><div><div><br></div></div></div>_______________________=
________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--000000000000725f1e0637136611--


--===============7945466306128287475==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============7945466306128287475==--

