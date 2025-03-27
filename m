Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 98B35C3600B
	for <grub-devel@archiver.kernel.org>; Thu, 27 Mar 2025 18:12:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1txriB-0004kN-Vd; Thu, 27 Mar 2025 14:12:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1txri1-0004eC-Li
 for grub-devel@gnu.org; Thu, 27 Mar 2025 14:12:10 -0400
Received: from mail-lj1-x230.google.com ([2a00:1450:4864:20::230])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1txrhv-0001ji-VC
 for grub-devel@gnu.org; Thu, 27 Mar 2025 14:12:01 -0400
Received: by mail-lj1-x230.google.com with SMTP id
 38308e7fff4ca-30bf8f5dde5so12069441fa.2
 for <grub-devel@gnu.org>; Thu, 27 Mar 2025 11:11:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1743099116; x=1743703916; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=hyhz6IWwJUaz0Nd7GLO0o4syL/neG1MOdPtIWaovdYM=;
 b=dk1h+Ha1YuC7M3VReLA0DRsITDd55NvBReotO92/of2O3ZNnQopCXWw2J12dRDD8db
 IjZ++phlrPKBLpQ/29siRe4Qm593Gk9LsFccVh47Go1XONinL4OGghj+AU6OBMt8dQt7
 bJqFH9F8XNfGLPar8s9PDpm3Zw5Sh11aMEAeY7I6IM0Ll2NGrzbyzvx/ouQ0UwmRyzr8
 TNTwIV36+bgRVFCb82ia23Xwg3sJUBlLjrn3lqqREDWD7SUetPc1gEdCPVh0taXAPjfn
 wptYrFVh+2e9oVxa5k2zHTgs90z2S3Rz4nLCw5eJJ1unClIdPaxVjf3nEb4FQaAe2iti
 JOog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1743099116; x=1743703916;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=hyhz6IWwJUaz0Nd7GLO0o4syL/neG1MOdPtIWaovdYM=;
 b=PFAnpwqUo+hSgEjt5/eGzpgOV/mrCciZgKzIbC/USpFM0gYKGNF+vARXh05CZn69nU
 xhlattG+QLejDE7wp7lZWjw6Ekwdh6lTZIMfqbdb7r5DQZ3bjznMPu2CEUgmRxdXOdBB
 CMKg7gUlvrj9XwnaInc8KAUkIDz2bhxQgy3QGiO+D6x2N2zawGMuDy+RbAVTDuc24yoE
 2T3O5tyuzCrUb8WEWoPEdNfPvsMNSY5qgCxEQoGG7YoPoz4Kb+K9ZvaBE8YyI3nbikgj
 rbNS/kdtKAeEezZmsAEHU4boF2+UkK0rvcgY7vXQgJ4f1EB6hFmi5K2ZS5nS8EdpWWZH
 6pmQ==
X-Gm-Message-State: AOJu0YxFvDfCn/rtghureIG/fduZ5gNk0gWe8w+d4rBj6rEssuQY8rcZ
 7EnBxBHXBidghOCa/1PgnlNjj+eSOtT8omebzFeXbgs40tdweXvv1Bk04mV+0XtmtcPUMGpqMGM
 8SMYacsabRT9mK9Wmu/zXTwT68cSkHw==
X-Gm-Gg: ASbGncvV4CluXB7+bA6jr7W3n+H/Ir6yr6fWpKC7zGvjiMIpBpG1KW9NE6aANUN+ulr
 TRzNaKfhHPQ6RJO2Ato7Bei3FQchof7BLspUzBRshEacY7Hjir/6p7BuvEqVh5zKutdAVmG6KM8
 14kArwxHVUHEocBE6zR2MCu0ejWA==
X-Google-Smtp-Source: AGHT+IHwax7VeDiROwvi1PBxyodJby/lmZBc8ZbQEW5yoYbMtHUuCwNvAqL38td38ypwG45bH0NQmGl/p6wbFN+g51w=
X-Received: by 2002:a2e:bc05:0:b0:30b:ad2c:dfe4 with SMTP id
 38308e7fff4ca-30dc5eb63famr19439381fa.30.1743099116415; Thu, 27 Mar 2025
 11:11:56 -0700 (PDT)
MIME-Version: 1.0
References: <20250327175635.925615-1-lidong.chen@oracle.com>
 <20250327175635.925615-3-lidong.chen@oracle.com>
In-Reply-To: <20250327175635.925615-3-lidong.chen@oracle.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 27 Mar 2025 21:11:47 +0300
X-Gm-Features: AQ5f1JoQRcyxK1g4CH0ywHBsenyaSrJoHwDPp5gxyQQItEQy6mIaTkRMGmcT9V8
Message-ID: <CAEaD8JMd1dcx4VVia1fMcMpM1DX1W5b33pECQm0jV+eC00Nu_w@mail.gmail.com>
Subject: Re: [PATCH 2/5] lib/reloacator: Fix memory leaks
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Ross Philipson <ross.philipson@oracle.com>, 
 Lidong Chen <lidong.chen@oracle.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::230;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x230.google.com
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
Content-Type: multipart/mixed; boundary="===============2935073362132139432=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============2935073362132139432==
Content-Type: multipart/alternative; boundary="000000000000a471c0063156e326"

--000000000000a471c0063156e326
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Reviewed-By : Vladimir Serbinenko<phcoder@gmail.com>

Le jeu. 27 mars 2025, 20:57, Lidong Chen via Grub-devel <grub-devel@gnu.org=
>
a =C3=A9crit :

> Fix memory leaks in grub_relocator_alloc_chunk_align().
>
> Fixes: CID 473844
>
> Signed-off-by: Lidong Chen <lidong.chen@oracle.com>
> ---
>  grub-core/lib/relocator.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/grub-core/lib/relocator.c b/grub-core/lib/relocator.c
> index e0478ae5b..3306a1bb7 100644
> --- a/grub-core/lib/relocator.c
> +++ b/grub-core/lib/relocator.c
> @@ -1440,6 +1440,7 @@ grub_relocator_alloc_chunk_align (struct
> grub_relocator *rel,
>           break;
>         }
>
> +      grub_free (ctx.chunk);
>        return grub_error (GRUB_ERR_OUT_OF_MEMORY, N_("out of memory"));
>      }
>    while (0);
> @@ -1456,7 +1457,10 @@ grub_relocator_alloc_chunk_align (struct
> grub_relocator *rel,
>      grub_mmap_iterate (grub_relocator_alloc_chunk_align_iter, &ctx);
>  #endif
>      if (!ctx.found)
> -      return grub_error (GRUB_ERR_BAD_OS, "couldn't find suitable memory
> target");
> +      {
> +       grub_free (ctx.chunk);
> +       return grub_error (GRUB_ERR_BAD_OS, "couldn't find suitable memor=
y
> target");
> +      }
>    }
>    while (1)
>      {
> --
> 2.34.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000a471c0063156e326
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Reviewed-By : Vladimir Serbinenko&lt;<a href=3D"mailto:ph=
coder@gmail.com">phcoder@gmail.com</a>&gt;</div><br><div class=3D"gmail_quo=
te gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">Le jeu. 27 =
mars 2025, 20:57, Lidong Chen via Grub-devel &lt;<a href=3D"mailto:grub-dev=
el@gnu.org">grub-devel@gnu.org</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockq=
uote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc =
solid;padding-left:1ex">Fix memory leaks in grub_relocator_alloc_chunk_alig=
n().<br>
<br>
Fixes: CID 473844<br>
<br>
Signed-off-by: Lidong Chen &lt;<a href=3D"mailto:lidong.chen@oracle.com" ta=
rget=3D"_blank" rel=3D"noreferrer">lidong.chen@oracle.com</a>&gt;<br>
---<br>
=C2=A0grub-core/lib/relocator.c | 6 +++++-<br>
=C2=A01 file changed, 5 insertions(+), 1 deletion(-)<br>
<br>
diff --git a/grub-core/lib/relocator.c b/grub-core/lib/relocator.c<br>
index e0478ae5b..3306a1bb7 100644<br>
--- a/grub-core/lib/relocator.c<br>
+++ b/grub-core/lib/relocator.c<br>
@@ -1440,6 +1440,7 @@ grub_relocator_alloc_chunk_align (struct grub_relocat=
or *rel,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
<br>
+=C2=A0 =C2=A0 =C2=A0 grub_free (ctx.chunk);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0return grub_error (GRUB_ERR_OUT_OF_MEMORY, N_(&q=
uot;out of memory&quot;));<br>
=C2=A0 =C2=A0 =C2=A0}<br>
=C2=A0 =C2=A0while (0);<br>
@@ -1456,7 +1457,10 @@ grub_relocator_alloc_chunk_align (struct grub_reloca=
tor *rel,<br>
=C2=A0 =C2=A0 =C2=A0grub_mmap_iterate (grub_relocator_alloc_chunk_align_ite=
r, &amp;ctx);<br>
=C2=A0#endif<br>
=C2=A0 =C2=A0 =C2=A0if (!ctx.found)<br>
-=C2=A0 =C2=A0 =C2=A0 return grub_error (GRUB_ERR_BAD_OS, &quot;couldn&#39;=
t find suitable memory target&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free (ctx.chunk);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return grub_error (GRUB_ERR_BAD_OS, &quot;could=
n&#39;t find suitable memory target&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0}<br>
=C2=A0 =C2=A0while (1)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
-- <br>
2.34.1<br>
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

--000000000000a471c0063156e326--


--===============2935073362132139432==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============2935073362132139432==--

