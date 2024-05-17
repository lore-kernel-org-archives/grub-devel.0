Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 35531C04FFE
	for <grub-devel@archiver.kernel.org>; Fri, 17 May 2024 16:39:08 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s80bc-0004nr-2O; Fri, 17 May 2024 12:38:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1s80ba-0004ba-4I
 for grub-devel@gnu.org; Fri, 17 May 2024 12:38:50 -0400
Received: from mail-lj1-x232.google.com ([2a00:1450:4864:20::232])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1s80bY-0007Bp-8a
 for grub-devel@gnu.org; Fri, 17 May 2024 12:38:49 -0400
Received: by mail-lj1-x232.google.com with SMTP id
 38308e7fff4ca-2e0a34b2899so12108531fa.3
 for <grub-devel@gnu.org>; Fri, 17 May 2024 09:38:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1715963926; x=1716568726; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=POMNA9d47k+BFTZ9K0aP7jAR2G+O5B9wr/ea2xgivnI=;
 b=kzzDUeX3ybIPqkfnjM0B+gTgVtBC7AaSA6QO1Sv/FnwqayXFGTEoi+k+tF4OfrVByv
 KqAs5nCmFEzUFM79C7zOUSFLqptDNgo2sbkQplzhfCUbq/Qf4Lqhon20jzSszxoJ4KvR
 esI5SE6meEbIXaI7qAXV8Ar/yzaODpCiZCJRBLzTkE4zgONLLP2YidPX5u1V4rAj3zAy
 9T/8Ke9QojsD/Ad6zrHz6gX7o7Cfxc7j2xM2/ubwsFUYqcC8lfbZsfGQWWUEAQzTGF3x
 OnjuWjtpgAInt4mcLoKcpVTzuUnBtIcTnKcuwIgMibsexJKQOHBUzr58V4IUbIaJEIyN
 TGrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1715963926; x=1716568726;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=POMNA9d47k+BFTZ9K0aP7jAR2G+O5B9wr/ea2xgivnI=;
 b=Cx3URuIhznLB8LR5Eev6vFywoQsWXImT1gHboE/z5nIYqA4VRnEcgOd8nPW+7dLSXj
 Sk2cvK4U3rfQW/tSOzLWwPUNFfJX1RAZEnl9x9dndyzizf+xt679oxmVYFjbdKP/uHuX
 NAioPdq+8lRxTc6LvDOvQTc2kgz+nzig2uP3obV6+e/HAiQKamVrTNi/QtTyLGOMSAGk
 vyOPGNvHL2O9mcBPkL8Y2fIMC373jyPq9pJG+wubQtJvLWn0Bjo1tlinf6e4GshX0VyW
 viJ/I0W+/Qr6Sd43gKLHvK7wwtZR+x0EL+Rig5nmnjdhEPufIGZFLbTZ53L1IKUxhy5S
 PCiQ==
X-Forwarded-Encrypted: i=1;
 AJvYcCXQy5JGjsfI3c7c+33w2T0KqFLvejH9tFvujv0m9tToRVGjhiUaoZ3gZtW3gJexxfMFIjvZlZZcc3BomHlzM1KDSiU=
X-Gm-Message-State: AOJu0YxDXtRAPeu6bVwBBK0MnfMzjVJBMRPEsPWIc2aMbhqDuOm73zyu
 ogb7FG7W85cv4gGpR6FH83ALM/PLb44Bosx5NDruDynz5U1CwlCjfcXEVwf3jKtARH4POq1/JP2
 Arr2FBdj4YugW1JWStKukVFzqjko=
X-Google-Smtp-Source: AGHT+IF7l0CVrkZP3rdCckZwobtk4d7CzhDUwKItoUmHFN49tiJ4yvEs4oLi2ArhDHmjx5HgJ0OgV7D149LB/4wFpdw=
X-Received: by 2002:a2e:9c47:0:b0:2df:faf0:c5e4 with SMTP id
 38308e7fff4ca-2e51ff5d1b9mr182885811fa.23.1715963926143; Fri, 17 May 2024
 09:38:46 -0700 (PDT)
MIME-Version: 1.0
References: <20240517125641.3346171-1-hsiangkao@linux.alibaba.com>
 <20240517125641.3346171-2-hsiangkao@linux.alibaba.com>
In-Reply-To: <20240517125641.3346171-2-hsiangkao@linux.alibaba.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 17 May 2024 19:38:32 +0300
Message-ID: <CAEaD8JNQWBwoMrVufx1RrVuZ_KiENqQ1TAJB5jDD4H5CH9rktw@mail.gmail.com>
Subject: Re: [PATCH v14 1/3] safemath: Add ALIGN_UP_OVF() that checks for
 {over, under}flow
To: Gao Xiang <hsiangkao@linux.alibaba.com>
Cc: Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>, 
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>, 
 The development of GRUB 2 <grub-devel@gnu.org>,
 Yifan Zhao <zhaoyifan@sjtu.edu.cn>
Received-SPF: pass client-ip=2a00:1450:4864:20::232;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x232.google.com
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
Content-Type: multipart/mixed; boundary="===============8004856276277141055=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============8004856276277141055==
Content-Type: multipart/alternative; boundary="00000000000043e8a90618a8fcdc"

--00000000000043e8a90618a8fcdc
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I think that given that align is a non zero const we can trust it.

Le ven. 17 mai 2024, 15:56, Gao Xiang <hsiangkao@linux.alibaba.com> a
=C3=A9crit :

> The following EROFS patch will use this helper to handle overflow
> ALIGN_UP() cases.
>
> Signed-off-by: Gao Xiang <hsiangkao@linux.alibaba.com>
> ---
>  include/grub/safemath.h | 16 ++++++++++++++++
>  1 file changed, 16 insertions(+)
>
> diff --git a/include/grub/safemath.h b/include/grub/safemath.h
> index fbd9b5925..baaea0ef4 100644
> --- a/include/grub/safemath.h
> +++ b/include/grub/safemath.h
> @@ -32,6 +32,22 @@
>
>  #define grub_cast(a, res)      grub_add ((a), 0, (res))
>
> +#define ALIGN_UP_OVF(v, align, res)                    \
> +({                                                     \
> +  bool __failed;                                       \
> +  typeof(v) a;                                         \
> +                                                       \
> +  __failed =3D grub_sub ((typeof(v))(align), 1, &a);     \
> +  if (__failed =3D=3D false)                               \
> +    {                                                  \
> +    __failed =3D grub_add (v, a, res);                   \
> +    if (__failed =3D=3D false)                             \
> +      {                                                        \
> +        *(res) &=3D ~a;                                  \
> +      }                                                        \
> +    }                                                  \
> +__failed;})
> +
>  #else
>  #error gcc 5.1 or newer or clang 8.0 or newer is required
>  #endif
> --
> 2.39.3
>
>

--00000000000043e8a90618a8fcdc
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: base64

PGRpdiBkaXI9ImF1dG8iPjxkaXY+SSB0aGluayB0aGF0IGdpdmVuIHRoYXQgYWxpZ24gaXMgYSBu
b24gemVybyBjb25zdCB3ZSBjYW4gdHJ1c3QgaXQuPGJyPjxicj48ZGl2IGNsYXNzPSJnbWFpbF9x
dW90ZSI+PGRpdiBkaXI9Imx0ciIgY2xhc3M9ImdtYWlsX2F0dHIiPkxlIHZlbi4gMTcgbWFpIDIw
MjQsIDE1OjU2LCBHYW8gWGlhbmcgJmx0OzxhIGhyZWY9Im1haWx0bzpoc2lhbmdrYW9AbGludXgu
YWxpYmFiYS5jb20iPmhzaWFuZ2thb0BsaW51eC5hbGliYWJhLmNvbTwvYT4mZ3Q7IGEgw6ljcml0
wqA6PGJyPjwvZGl2PjxibG9ja3F1b3RlIGNsYXNzPSJnbWFpbF9xdW90ZSIgc3R5bGU9Im1hcmdp
bjowIDAgMCAuOGV4O2JvcmRlci1sZWZ0OjFweCAjY2NjIHNvbGlkO3BhZGRpbmctbGVmdDoxZXgi
PlRoZSBmb2xsb3dpbmcgRVJPRlMgcGF0Y2ggd2lsbCB1c2UgdGhpcyBoZWxwZXIgdG8gaGFuZGxl
IG92ZXJmbG93PGJyPg0KQUxJR05fVVAoKSBjYXNlcy48YnI+DQo8YnI+DQpTaWduZWQtb2ZmLWJ5
OiBHYW8gWGlhbmcgJmx0OzxhIGhyZWY9Im1haWx0bzpoc2lhbmdrYW9AbGludXguYWxpYmFiYS5j
b20iIHRhcmdldD0iX2JsYW5rIiByZWw9Im5vcmVmZXJyZXIiPmhzaWFuZ2thb0BsaW51eC5hbGli
YWJhLmNvbTwvYT4mZ3Q7PGJyPg0KLS0tPGJyPg0KwqBpbmNsdWRlL2dydWIvc2FmZW1hdGguaCB8
IDE2ICsrKysrKysrKysrKysrKys8YnI+DQrCoDEgZmlsZSBjaGFuZ2VkLCAxNiBpbnNlcnRpb25z
KCspPGJyPg0KPGJyPg0KZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9zYWZlbWF0aC5oIGIvaW5j
bHVkZS9ncnViL3NhZmVtYXRoLmg8YnI+DQppbmRleCBmYmQ5YjU5MjUuLmJhYWVhMGVmNCAxMDA2
NDQ8YnI+DQotLS0gYS9pbmNsdWRlL2dydWIvc2FmZW1hdGguaDxicj4NCisrKyBiL2luY2x1ZGUv
Z3J1Yi9zYWZlbWF0aC5oPGJyPg0KQEAgLTMyLDYgKzMyLDIyIEBAPGJyPg0KPGJyPg0KwqAjZGVm
aW5lIGdydWJfY2FzdChhLCByZXMpwqAgwqAgwqAgZ3J1Yl9hZGQgKChhKSwgMCwgKHJlcykpPGJy
Pg0KPGJyPg0KKyNkZWZpbmUgQUxJR05fVVBfT1ZGKHYsIGFsaWduLCByZXMpwqAgwqAgwqAgwqAg
wqAgwqAgwqAgwqAgwqAgwqAgXDxicj4NCisoe8KgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKg
IMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgXDxicj4N
CivCoCBib29sIF9fZmFpbGVkO8KgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKg
IMKgIMKgIMKgIMKgIMKgIMKgIMKgXDxicj4NCivCoCB0eXBlb2YodikgYTvCoCDCoCDCoCDCoCDC
oCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoFw8YnI+DQor
wqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAg
wqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqBcPGJyPg0KK8KgIF9fZmFpbGVkID0gZ3J1Yl9zdWIg
KCh0eXBlb2YodikpKGFsaWduKSwgMSwgJmFtcDthKTvCoCDCoCDCoFw8YnI+DQorwqAgaWYgKF9f
ZmFpbGVkID09IGZhbHNlKcKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKg
IMKgIMKgXDxicj4NCivCoCDCoCB7wqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAg
wqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgXDxicj4NCivCoCDCoCBfX2Zh
aWxlZCA9IGdydWJfYWRkICh2LCBhLCByZXMpO8KgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKg
XDxicj4NCivCoCDCoCBpZiAoX19mYWlsZWQgPT0gZmFsc2UpwqAgwqAgwqAgwqAgwqAgwqAgwqAg
wqAgwqAgwqAgwqAgwqAgwqAgwqAgwqBcPGJyPg0KK8KgIMKgIMKgIHvCoCDCoCDCoCDCoCDCoCDC
oCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDC
oCDCoCDCoCDCoCBcPGJyPg0KK8KgIMKgIMKgIMKgICoocmVzKSAmYW1wOz0gfmE7wqAgwqAgwqAg
wqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgXDxicj4NCivCoCDCoCDC
oCB9wqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAg
wqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgXDxicj4NCivCoCDCoCB9wqAgwqAgwqAgwqAg
wqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAg
wqAgwqAgXDxicj4NCitfX2ZhaWxlZDt9KTxicj4NCis8YnI+DQrCoCNlbHNlPGJyPg0KwqAjZXJy
b3IgZ2NjIDUuMSBvciBuZXdlciBvciBjbGFuZyA4LjAgb3IgbmV3ZXIgaXMgcmVxdWlyZWQ8YnI+
DQrCoCNlbmRpZjxicj4NCi0tIDxicj4NCjIuMzkuMzxicj4NCjxicj4NCjwvYmxvY2txdW90ZT48
L2Rpdj48L2Rpdj48L2Rpdj4NCg==
--00000000000043e8a90618a8fcdc--


--===============8004856276277141055==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============8004856276277141055==--

