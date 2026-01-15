Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6E4B7D3CCA7
	for <grub-devel@archiver.kernel.org>; Thu, 15 Jan 2026 04:05:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vgEaf-00046l-Or; Wed, 14 Jan 2026 23:04:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1vgEaP-00042a-SU
 for grub-devel@gnu.org; Wed, 14 Jan 2026 23:03:56 -0500
Received: from mail-lf1-x130.google.com ([2a00:1450:4864:20::130])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1vgEaO-00041i-7u
 for grub-devel@gnu.org; Wed, 14 Jan 2026 23:03:53 -0500
Received: by mail-lf1-x130.google.com with SMTP id
 2adb3069b0e04-59b855a46d2so450375e87.2
 for <grub-devel@gnu.org>; Wed, 14 Jan 2026 20:03:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1768449829; x=1769054629; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=Zw9CDy5Rd+tH9HfTnCMA+lCWNruoNOnlGBtJ0+D3ucc=;
 b=e7JqZIpCaeCEHukLru2lZ3N+mbD6GloZbRol5DLJfxpLSQcvw4vd6SHlJ8IilrH5Uz
 HPe5WoqCiWPRH/rpv2nOECaYdtPS1o/jvdk8YMsRt0qBwFeYNFAaQ7rFoXIGcLmE7uR1
 IlZACQxTG25+ctDBthI35eDJJMyqPVPMMdG48PPCHQmcOck4MGNWLY6pcGgHiUH18GXC
 njAarNB/7FJfH6ft0dOhm0I59VVuuqFWzzNhAibdHGzvEQXN1QLNdL6ItrTvMPfpl9Ld
 sdh2vmQbvmaWGWgT8EyUN/0kajObPG6otk8UlA3f0gyKBn+kRT77vOtqQMb8HCfKeml/
 t2fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1768449829; x=1769054629;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=Zw9CDy5Rd+tH9HfTnCMA+lCWNruoNOnlGBtJ0+D3ucc=;
 b=b3js6TP1q0c9U4kUEt+EgmdGRc6Wg3/V3LLg66daOoOo2gg4fgvvfHCmbP5VZfXuXv
 akSbqIuCHbbPNVgF5qTaaIeSlusfvGCiYvvSlofUvl2ky4irQTMuiYcC2LCKyo/VbN8/
 CerflJ1FUWIYJi6ESh2GMZoivyiAhVodLDW8wT3Vp05k12H+SKI0+cgzdiaRhyntB/EJ
 LccXmCUEl4pM3K+fLWTYliSjzzb4Y7SC2MaSZq3CV59IwwjCjpm6u/8IQopxgltf1DrX
 5PssBoAtxmsYgTtXdgyfIyIQg1J/VFxt7DSwX6L28R8SFPUKsxI1Ah4ZIZbiL5f6wezS
 yl3g==
X-Gm-Message-State: AOJu0YwbVTxsFZX08tyQsYI1E8+j9vPtx2qwy2MB2rd7vouOq+wll9fO
 x2E4a6iZjcc2B1Gp4ZSXIylBTQNyUw7aD2l4uNjniDF9nH4h6W7Tcr0Rue74P4jsEWdaIzGt2md
 /fmo5AhB91G4TwVyuSUW5Tem39tESng1oGkoO
X-Gm-Gg: AY/fxX5J40FZdAYvUfzxCamXJR7TOndjA431T3x+tV+iExUPPO8IuEBB6GI+iiaL4t6
 grub7GinFM/IzAYTzK4qzp/WUoWjcGPSjlb1RhSYcU4kmgbKxA4HWzHGR4qvqTRmhvVJm1uJDH7
 1o6XdvGl+LvadlF+b5IgJcRP1q6o8QadjuWDKZm+szRWOOzO81+B5t2k1g316Vzx9C8K+DzjmM9
 Qfd3iSw4qi48wfDTksWEon0ncyUirhkq8ki2SYQeme8aK+0ReUlzmT7Os3bjPi0XwlZ7aWZ3sHf
 lQ3rQwILQ1XFTcbZRQ==
X-Received: by 2002:a05:6512:23a5:b0:59b:811f:cfb1 with SMTP id
 2adb3069b0e04-59ba0f81f8bmr1638726e87.34.1768449829077; Wed, 14 Jan 2026
 20:03:49 -0800 (PST)
MIME-Version: 1.0
References: <4cc24526-8cbd-4b32-a68b-63982fc0058c@phinode.net>
In-Reply-To: <4cc24526-8cbd-4b32-a68b-63982fc0058c@phinode.net>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 15 Jan 2026 07:03:37 +0300
X-Gm-Features: AZwV_Qg5S1jTY4e9vrsOYv4NCCcqLNxmYJYS6Iy4TDNxIsTW8mVPOoYPVQ5Erm8
Message-ID: <CAEaD8JPhfk6yFjGWo5bE=64c9oPX29MKS_dPr2f3tdu=DfWQmA@mail.gmail.com>
Subject: Re: [PATCH] mmap/mmap: Fix integer overflow in binary search
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::130;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x130.google.com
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
Content-Type: multipart/mixed; boundary="===============2399994508347361627=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============2399994508347361627==
Content-Type: multipart/alternative; boundary="000000000000dd88500648654fe4"

--000000000000dd88500648654fe4
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Reviewed-By: Vladimir Serbinenko <phcoder@gmail.com>

Regards
Vladimir 'phcoder' Serbinenko

Le jeu. 15 janv. 2026, 04:19, Wanda Phinode <wanda@phinode.net> a =C3=A9cri=
t :

> The integer overflow triggered for simple masks in the "badram"
> command, such as "badram 0x0000000012340000,0xfffffffffffffff8".
> This resulted in an infinite loop, locking up the machine.
>
> Signed-off-by: Wanda Phinode <wanda@phinode.net>
> ---
> It seems this one has been known for a while: see eg.
>
> https://unix.stackexchange.com/questions/746164/grub-hangs-itself-with-64=
bit-memtest86-badram-pattern
>
>   grub-core/mmap/mmap.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/grub-core/mmap/mmap.c b/grub-core/mmap/mmap.c
> index 7c7d3911c..d348f3e0d 100644
> --- a/grub-core/mmap/mmap.c
> +++ b/grub-core/mmap/mmap.c
> @@ -409,7 +409,7 @@ badram_iter (grub_uint64_t addr, grub_uint64_t size,
>         */
>         while (high - low > 1)
>          {
> -         cur =3D (low + high) / 2;
> +         cur =3D low + (high - low) / 2;
>            if (fill_mask (entry, cur) >=3D addr)
>              high =3D cur;
>            else
> --
> 2.52.0
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000dd88500648654fe4
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>Reviewed-By: Vladimir Serbinenko &lt;<a href=3D"mail=
to:phcoder@gmail.com">phcoder@gmail.com</a>&gt;</div><div><br></div><div da=
ta-smartmail=3D"gmail_signature">Regards<br>Vladimir &#39;phcoder&#39; Serb=
inenko<br></div></div><br><div class=3D"gmail_quote gmail_quote_container">=
<div dir=3D"ltr" class=3D"gmail_attr">Le jeu. 15 janv. 2026, 04:19, Wanda P=
hinode &lt;<a href=3D"mailto:wanda@phinode.net">wanda@phinode.net</a>&gt; a=
 =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"marg=
in:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">The integer over=
flow triggered for simple masks in the &quot;badram&quot;<br>
command, such as &quot;badram 0x0000000012340000,0xfffffffffffffff8&quot;.<=
br>
This resulted in an infinite loop, locking up the machine.<br>
<br>
Signed-off-by: Wanda Phinode &lt;<a href=3D"mailto:wanda@phinode.net" targe=
t=3D"_blank" rel=3D"noreferrer">wanda@phinode.net</a>&gt;<br>
---<br>
It seems this one has been known for a while: see eg.<br>
<a href=3D"https://unix.stackexchange.com/questions/746164/grub-hangs-itsel=
f-with-64bit-memtest86-badram-pattern" rel=3D"noreferrer noreferrer" target=
=3D"_blank">https://unix.stackexchange.com/questions/746164/grub-hangs-itse=
lf-with-64bit-memtest86-badram-pattern</a><br>
<br>
=C2=A0=C2=A0grub-core/mmap/mmap.c | 2 +-<br>
=C2=A0=C2=A01 file changed, 1 insertion(+), 1 deletion(-)<br>
<br>
diff --git a/grub-core/mmap/mmap.c b/grub-core/mmap/mmap.c<br>
index 7c7d3911c..d348f3e0d 100644<br>
--- a/grub-core/mmap/mmap.c<br>
+++ b/grub-core/mmap/mmap.c<br>
@@ -409,7 +409,7 @@ badram_iter (grub_uint64_t addr, grub_uint64_t size,<br=
>
=C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0*/<br>
=C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0while (high - low &gt; 1)<br>
=C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0cur =3D (low + high) / 2;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0cur =3D low + (high - low) / 2;<br>
=C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (fill_mask (entry, cur) &gt;=3D=
 addr)<br>
=C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 high =3D cur;<br>
=C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 else<br>
-- <br>
2.52.0<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--000000000000dd88500648654fe4--


--===============2399994508347361627==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============2399994508347361627==--

