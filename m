Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 07CFED3C906
	for <grub-devel@archiver.kernel.org>; Sat, 19 Oct 2024 10:32:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t26l5-0006qh-AG; Sat, 19 Oct 2024 06:32:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1t26l3-0006qX-SV
 for grub-devel@gnu.org; Sat, 19 Oct 2024 06:32:29 -0400
Received: from mail-lj1-x22e.google.com ([2a00:1450:4864:20::22e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1t26l1-00035m-Us
 for grub-devel@gnu.org; Sat, 19 Oct 2024 06:32:29 -0400
Received: by mail-lj1-x22e.google.com with SMTP id
 38308e7fff4ca-2fabb837ddbso42162691fa.1
 for <grub-devel@gnu.org>; Sat, 19 Oct 2024 03:32:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1729333945; x=1729938745; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=g5pWXr/6WxapVpS4nsatFfvjvrz5zRoO0zLZcFxL+bw=;
 b=cGZ8qACjKjjLcXddSWocP96teXAlPtEGG6jfcdEakSMRP0/k7YgdAHY9/2dsKpG9C8
 r4l8ANke1MCgZXpM1c2v4cPFtttYSWaAaBIbRTwP96dwcIQwvRuMMqHClwnEIvat1YzI
 /BGNGVab1g1diDM5xO7iZjjVqoAAI2jQb/irAhXBvc6KYoOcFKDMdY88xN/f7XFPLMLn
 ayBoPm/p968LqhquCp/28sq3WleTP3RzJLZV1GKWAW36/ZViRGevIEGoagoAQk28E/Kv
 O81m7lsrH1Sco2d6wG4FOefI2nU+wZG7wwiZu4JxlOBTaRB7sG7WA4ea6X8qSz1RiJYV
 3ypg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1729333945; x=1729938745;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=g5pWXr/6WxapVpS4nsatFfvjvrz5zRoO0zLZcFxL+bw=;
 b=K98AnN8FPuN5M4XwxeEYH3o5fF4cE6PEkXOO80DPXrMPQmhXTjZ5VKluLWWMiSY14g
 1IFuJPHgMMk+8t17i07/EXUdtvqmQfN3WHEucxbwgvzYnLaeQoDXZMhFPDMsmm+0NG9Y
 4xnvwU2OHnjXQ4+grhTjIkaEUmo2+7oSYlLeEBEiSp1nZckw90ls5rc36BQipqP3jdvT
 kvE7E/xDzrZqK0fbASIdbssqV3neVZu/1g6X3aMqJ95oIsDrtmBTtYDpZDvXEAGRGYW+
 QIolAQkwUhKqSu4Iu8ZXAIpfza7p2Bw7wfOVQNWQxYbJZePKQ+dKdW1mpAKyeE6xk2GC
 yyXw==
X-Gm-Message-State: AOJu0YzZKxxaxxW0hRdJPz1vkWSND3BpFS1WivSBGak8Ef8N1A1iu6dq
 6l2MiAb6JIz84PcEDGuQEQ4RcLkU5MsodJwgRDp18vF0qOgIqObgxwp5Z5CuoMXHflq0V2ta919
 MVJcOaAP5QM6jlPfW4BF/ryQnRtLqzP/L
X-Google-Smtp-Source: AGHT+IEL/RzgV/PswPtbmCDe3uZhwaIhlRwtbOrAf2Slv0/ISrpo8NXn0vgO5rLF4uXTL1Jl4nP1NUgbZvvsxrpK53I=
X-Received: by 2002:a2e:809:0:b0:2f7:5a41:b0b with SMTP id
 38308e7fff4ca-2fb82ebb672mr30790451fa.26.1729333944989; 
 Sat, 19 Oct 2024 03:32:24 -0700 (PDT)
MIME-Version: 1.0
References: <20241014170815.419662-1-lsandova@redhat.com>
 <20241014170815.419662-9-lsandova@redhat.com>
In-Reply-To: <20241014170815.419662-9-lsandova@redhat.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 19 Oct 2024 13:32:12 +0300
Message-ID: <CAEaD8JM4-YTDW3rc-Sy6Y2wOzxFHKqbFLzRbpkn4t33s9qR1sQ@mail.gmail.com>
Subject: Re: [PATCH v3 24/29] btrfs: export btrfs_subvol and btrfs_subvolid
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::22e;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22e.google.com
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
Content-Type: multipart/mixed; boundary="===============0608002237768287515=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============0608002237768287515==
Content-Type: multipart/alternative; boundary="0000000000007d45490624d1ef98"

--0000000000007d45490624d1ef98
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

What if I put /boot and /boot/grub in different sub volumes? How do I set
variables then in order to correctly load additional modules from $prefix
and yet load correct kernels? This convoy is needed in order to load
several linuxes from the same btrfs (think installing v1 then making a
clone and upgrading one of them to v2).

Le lun. 14 oct. 2024, 20:09, Leo Sandoval <lsandova@redhat.com> a =C3=A9cri=
t :

> From: Michael Chang <mchang@suse.com>
>
> We should export btrfs_subvol and btrfs_subvolid to have both visible
> to subsidiary configuration files loaded using configfile.
>
> Signed-off-by: Michael Chang <mchang@suse.com>
> ---
>  grub-core/fs/btrfs.c | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c
> index 8e2b1e9f7..14e38a4df 100644
> --- a/grub-core/fs/btrfs.c
> +++ b/grub-core/fs/btrfs.c
> @@ -2920,6 +2920,8 @@ GRUB_MOD_INIT (btrfs)
>                                 subvol_set_env);
>    grub_register_variable_hook ("btrfs_subvolid", subvolid_get_env,
>                                 subvolid_set_env);
> +  grub_env_export ("btrfs_subvol");
> +  grub_env_export ("btrfs_subvolid");
>  }
>
>  GRUB_MOD_FINI (btrfs)
> --
> 2.46.2
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000007d45490624d1ef98
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">What if I put /boot and /boot/grub in different sub volum=
es? How do I set variables then in order to correctly load additional modul=
es from $prefix and yet load correct kernels? This convoy is needed in orde=
r to load several linuxes from the same btrfs (think installing v1 then mak=
ing a clone and upgrading one of them to v2).</div><br><div class=3D"gmail_=
quote"><div dir=3D"ltr" class=3D"gmail_attr">Le lun. 14 oct. 2024, 20:09, L=
eo Sandoval &lt;<a href=3D"mailto:lsandova@redhat.com">lsandova@redhat.com<=
/a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" styl=
e=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">From: M=
ichael Chang &lt;<a href=3D"mailto:mchang@suse.com" target=3D"_blank" rel=
=3D"noreferrer">mchang@suse.com</a>&gt;<br>
<br>
We should export btrfs_subvol and btrfs_subvolid to have both visible<br>
to subsidiary configuration files loaded using configfile.<br>
<br>
Signed-off-by: Michael Chang &lt;<a href=3D"mailto:mchang@suse.com" target=
=3D"_blank" rel=3D"noreferrer">mchang@suse.com</a>&gt;<br>
---<br>
=C2=A0grub-core/fs/btrfs.c | 2 ++<br>
=C2=A01 file changed, 2 insertions(+)<br>
<br>
diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c<br>
index 8e2b1e9f7..14e38a4df 100644<br>
--- a/grub-core/fs/btrfs.c<br>
+++ b/grub-core/fs/btrfs.c<br>
@@ -2920,6 +2920,8 @@ GRUB_MOD_INIT (btrfs)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 subvol_set_env);<br>
=C2=A0 =C2=A0grub_register_variable_hook (&quot;btrfs_subvolid&quot;, subvo=
lid_get_env,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 subvolid_set_env);<br>
+=C2=A0 grub_env_export (&quot;btrfs_subvol&quot;);<br>
+=C2=A0 grub_env_export (&quot;btrfs_subvolid&quot;);<br>
=C2=A0}<br>
<br>
=C2=A0GRUB_MOD_FINI (btrfs)<br>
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

--0000000000007d45490624d1ef98--


--===============0608002237768287515==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============0608002237768287515==--

