Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6E948CA0EC4
	for <grub-devel@archiver.kernel.org>; Tue, 12 Aug 2025 13:00:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uloc4-00057J-Ub; Tue, 12 Aug 2025 09:00:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uloc0-00056h-LY
 for grub-devel@gnu.org; Tue, 12 Aug 2025 09:00:21 -0400
Received: from mail-lj1-x230.google.com ([2a00:1450:4864:20::230])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1ulobx-00047g-Gr
 for grub-devel@gnu.org; Tue, 12 Aug 2025 09:00:20 -0400
Received: by mail-lj1-x230.google.com with SMTP id
 38308e7fff4ca-3322f5413easo41559671fa.2
 for <grub-devel@gnu.org>; Tue, 12 Aug 2025 06:00:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1755003614; x=1755608414; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=7EOf+Vv2baZS0dHWy2WAdU7+PZV//K4w++xW5x8S2Cw=;
 b=K/+SDJ8pO3K5tgc4dVVOubTUEV+XjfqJFpdIlXiQR74gZfJBjhJgze0ww6qjQgseRF
 wsE1S9XxqQm8xjXS281PQ35XFcLiCwNa0jrIZkMLrzQJuSUgPRJtB5ROy5erVAQy8Z8N
 9NviO2Y+TmAM74S9oupX7VeoehImUSy3Wv6OEfpG9XtKz1F6eR6OKXZcxrK062xVIb91
 YNnXypAP5IpBmPd3DmtYfjdJZngxWNLtROdfxEJzwbm0EiaIkcNZ0Dk/pD5Q6Q0S38g/
 0XesT2D+1+heyyDs8aDf3ptjP+bnyZozY0RkNHjJRw3BQmjZOjxsu7J5GXJdqT9/bfXW
 IpbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1755003614; x=1755608414;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=7EOf+Vv2baZS0dHWy2WAdU7+PZV//K4w++xW5x8S2Cw=;
 b=xFYVq03RmpoI8w/pHuJZmY8ZfK7MRbJFo9yGluCJwm0JSQ9oWUFU/CmEc3rEBO945L
 ji0airuCFqKHorwj4CjtpCu9SPUMk5Azn7ujgOfQS7KpUXWfX4eZYn0Fj1IPeOm4tsO+
 WI2BjszJNUQnf1QuTm5+9dIzj6PA+Eb+ppXnuvS9to8QrWqFjhGxDZVH2u4JrmMRZBMX
 XsIKDu/Icf6s6xro51roMQMY/S7s4a+n1hcPTDOoLgzN4Bwa1ygQ805W3Gw1r/yHs0gg
 zfrSjCXF5wWKiEPhp/dReO9ysO2P+hA4zBjJLzIdD8lUFkPVn1sWbFjPEq3W7lzMA6J9
 EfSA==
X-Gm-Message-State: AOJu0YyVDqFiy6y0vu4dslMOKsf9q9v4cVL00h3gZlHygOgpMh06oVVw
 jh8M9TVtqVXdC6CXgxoPVhY1xBqVEcOj8SpzFZNOrZI0i/96Mkge2VeH+YLRvkiTQB5wxCsTYQf
 Kp5okh/zZ/a70mLjmUV8SFsIOHxiXmxDJwbEhPqU=
X-Gm-Gg: ASbGncsf9eDz4BZfyqh3MwVFEa/T4GcNI4c2ukFBQHu40N3SJsqvbAYAlA/uEegcaOU
 kvn7xKPTuoiDwhoLiYtxp0caOMmPRlR5tx3Xhq9dX2KrVYvOXJW1BuVHQjVIlixmey1ApoHE4y9
 o5cIzu0zpOORS1/LWVlJVV5qotOFZ4dDhhBi8VqKZGznytXtTP7cpmW+uXuJI0qzB0yZ7u6xjkV
 pFmk0I=
X-Google-Smtp-Source: AGHT+IFw0xT+K10xCDSkVN7S9p6zUmmgP58+yhoQ/08kd689GC7OcTrlPLIOLZDmxBv5rbQ7z7p+fIlf04YqONTZOGI=
X-Received: by 2002:a05:651c:1115:b0:332:201e:37d8 with SMTP id
 38308e7fff4ca-333d7d3eb1fmr6870291fa.20.1755003613808; Tue, 12 Aug 2025
 06:00:13 -0700 (PDT)
MIME-Version: 1.0
References: <20250804234816.3d14f53f@kf-m2g5> <20250804234911.3cc3997c@kf-m2g5>
In-Reply-To: <20250804234911.3cc3997c@kf-m2g5>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 12 Aug 2025 16:00:05 +0300
X-Gm-Features: Ac12FXyA0a2los8VvaVf4epKUGrz4UNuwiXbkf-OdvTXDV4Tof98ZJ78uftQtvM
Message-ID: <CAEaD8JPYNYShRKiN2_teyu_PEbYP+pW61H3wKrsmCtxvH31U=A@mail.gmail.com>
Subject: Re: [PATCH v4 1/2] include/xen: Rename MAX_GUEST_CMDLINE to
 GRUB_XEN_MAX_GUEST_CMDLINE
To: The development of GNU GRUB <grub-devel@gnu.org>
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
Content-Type: multipart/mixed; boundary="===============0236378971072611371=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============0236378971072611371==
Content-Type: multipart/alternative; boundary="000000000000fb3dee063c2a9e11"

--000000000000fb3dee063c2a9e11
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I believe this file is copied from xen as-is. That's why it's under xen/
and not grub/. Did you encounter actual conflicts? What does a new version
of xen.h from xen says?

Regards
Vladimir 'phcoder' Serbinenko

Le mar. 5 ao=C3=BBt 2025, 07:49, Aaron Rainbolt <arraybolt3@gmail.com> a =
=C3=A9crit :

> The xen.h header was using an overly generic name to refer to the
> maximum length of the command line passed from Xen to a guest. Rename it
> to avoid confusion or conflicts in the future.
>
> Signed-off-by: Aaron Rainbolt <arraybolt3@gmail.com>
> ---
>  include/xen/xen.h | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/include/xen/xen.h b/include/xen/xen.h
> index 692f97a..fdf0fc4 100644
> --- a/include/xen/xen.h
> +++ b/include/xen/xen.h
> @@ -823,8 +823,8 @@ struct start_info {
>                                  /* (PFN of pre-loaded module if
>  */
>                                  /*  SIF_MOD_START_PFN set in flags).
> */
>      unsigned long mod_len;      /* Size (bytes) of pre-loaded module.
>  */
> -#define MAX_GUEST_CMDLINE 1024
> -    int8_t cmd_line[MAX_GUEST_CMDLINE];
> +#define GRUB_XEN_MAX_GUEST_CMDLINE 1024
> +    int8_t cmd_line[GRUB_XEN_MAX_GUEST_CMDLINE];
>      /* The pfn range here covers both page table and p->m table frames.
>  */
>      unsigned long first_p2m_pfn;/* 1st pfn forming initial P->M table.
> */
>      unsigned long nr_p2m_frames;/* # of pfns forming initial P->M table.
> */
> --
> 2.50.1
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000fb3dee063c2a9e11
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>I believe this file is copied from xen as-is. That&#=
39;s why it&#39;s under xen/ and not grub/. Did you encounter actual confli=
cts? What does a new version of xen.h from xen says?</div><div><br></div><d=
iv data-smartmail=3D"gmail_signature">Regards<br>Vladimir &#39;phcoder&#39;=
 Serbinenko<br></div></div><br><div class=3D"gmail_quote gmail_quote_contai=
ner"><div dir=3D"ltr" class=3D"gmail_attr">Le mar. 5 ao=C3=BBt 2025, 07:49,=
 Aaron Rainbolt &lt;<a href=3D"mailto:arraybolt3@gmail.com">arraybolt3@gmai=
l.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote=
" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">T=
he xen.h header was using an overly generic name to refer to the<br>
maximum length of the command line passed from Xen to a guest. Rename it<br=
>
to avoid confusion or conflicts in the future.<br>
<br>
Signed-off-by: Aaron Rainbolt &lt;<a href=3D"mailto:arraybolt3@gmail.com" t=
arget=3D"_blank" rel=3D"noreferrer">arraybolt3@gmail.com</a>&gt;<br>
---<br>
=C2=A0include/xen/xen.h | 4 ++--<br>
=C2=A01 file changed, 2 insertions(+), 2 deletions(-)<br>
<br>
diff --git a/include/xen/xen.h b/include/xen/xen.h<br>
index 692f97a..fdf0fc4 100644<br>
--- a/include/xen/xen.h<br>
+++ b/include/xen/xen.h<br>
@@ -823,8 +823,8 @@ struct start_info {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* (PFN of pre-loaded module i=
f=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*/<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/*=C2=A0 SIF_MOD_START_PFN set=
 in flags).=C2=A0 =C2=A0 =C2=A0 */<br>
=C2=A0 =C2=A0 =C2=A0unsigned long mod_len;=C2=A0 =C2=A0 =C2=A0 /* Size (byt=
es) of pre-loaded module.=C2=A0 =C2=A0 =C2=A0*/<br>
-#define MAX_GUEST_CMDLINE 1024<br>
-=C2=A0 =C2=A0 int8_t cmd_line[MAX_GUEST_CMDLINE];<br>
+#define GRUB_XEN_MAX_GUEST_CMDLINE 1024<br>
+=C2=A0 =C2=A0 int8_t cmd_line[GRUB_XEN_MAX_GUEST_CMDLINE];<br>
=C2=A0 =C2=A0 =C2=A0/* The pfn range here covers both page table and p-&gt;=
m table frames.=C2=A0 =C2=A0*/<br>
=C2=A0 =C2=A0 =C2=A0unsigned long first_p2m_pfn;/* 1st pfn forming initial =
P-&gt;M table.=C2=A0 =C2=A0 */<br>
=C2=A0 =C2=A0 =C2=A0unsigned long nr_p2m_frames;/* # of pfns forming initia=
l P-&gt;M table.=C2=A0 */<br>
-- <br>
2.50.1<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--000000000000fb3dee063c2a9e11--


--===============0236378971072611371==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============0236378971072611371==--

