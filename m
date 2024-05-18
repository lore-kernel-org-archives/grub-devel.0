Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B534EC25B74
	for <grub-devel@archiver.kernel.org>; Sat, 18 May 2024 09:21:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s8GFS-0003Dz-TK; Sat, 18 May 2024 05:21:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1s8GFR-0003Bw-DJ
 for grub-devel@gnu.org; Sat, 18 May 2024 05:21:01 -0400
Received: from mail-lj1-x232.google.com ([2a00:1450:4864:20::232])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1s8GFP-0003N8-DI
 for grub-devel@gnu.org; Sat, 18 May 2024 05:21:01 -0400
Received: by mail-lj1-x232.google.com with SMTP id
 38308e7fff4ca-2e7144055c7so10115791fa.3
 for <grub-devel@gnu.org>; Sat, 18 May 2024 02:20:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1716024057; x=1716628857; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=VKUkgkbjtoBKe8kJV/TLEUf9XT60v7vamO0A5NFfEN8=;
 b=XHOUzzWFdtNfe61Q9kdWvw7ZLlwknoNwrJb6T3uapbrJJ+JGtRXuCeUC+My0H23THQ
 0+Xk+9eRmsOu03tcOmiVEsEQIRUq2+2VMeEc+U/zlxoHPLJ+gUnezzP2i1uh2E1x7I49
 1DtDZv9RDWU9TXreRnIV4Ijm9kQHzBwCjq1CdWoPMX1m4KCW9drK+0p35EB51WNRDPyh
 vLC3HiuQctTuhCIZ2z2i/WhdGSQC2FrQPooZlXxizNjpzGoCoTORT35toaTVH4hCuFH2
 EON7u/B3It5V6gOxXVoUGtdsVZC0KYXOtGHVjHPRMQBSVTRe2JflvLpUU2bK347RUVmg
 uY5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1716024057; x=1716628857;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=VKUkgkbjtoBKe8kJV/TLEUf9XT60v7vamO0A5NFfEN8=;
 b=fEbwUiaAY9aMdMbRDXA68vkI0N4af3nrwSS/4j3Nq3Ks1NsYnlBug9NcS7ZVQdRzWL
 IjmG7K93YPCoVaO/yRqny8SijzzzgVY1/r7pNG1FqCsiAwK/nKDh5lTI01PNoa6S479V
 9jof15aAoH88WMD2MYVBavfKbjQmIUBXixzxqiPcuKrnALqpKzFm8Rt42wvJSLN6F5eN
 N3XYM9JKbCMehjBfdsBxak0cBhRUEcJn2bq0xLHLmy3Ss9GQ/XI1SJVf8uESv/llZ08v
 8MeXBXdqEX5l6piAwlKuCZb5df5D9qj+wIxjgMg7ZIy+t+ACCcHOxR0xBtTLHvZTf6Wk
 LG+w==
X-Forwarded-Encrypted: i=1;
 AJvYcCV2nfqlhrSGDr5RSDFkbKO189S2KpzKcNJbu28m52x6cE3soBEon9AMgVrF/tKuht2RF1vgtlt9VSCM5tSf/ISHbY0=
X-Gm-Message-State: AOJu0Yyne1E481Nk50Ukurc62bhKojVLc2aN81eumFHWE/xhDYbX7IXa
 jZgdZ4BnDfyqSzAXOmEKi6gxZ75p4g8iuEfZVYVKT/rJXmEKvbyar7mF7lPwXy6hkMXvCTGPcQZ
 timPOD5v83GUBAxGM8nNq2Q21FUyYR3+d92iamw==
X-Google-Smtp-Source: AGHT+IEHa0lHtRxh16KBr5HPIbzC+/tFj/mzKrmRALGoGzGFZRAA7lQ5tqiUMby6m3ST3cuJk3uMrNeye+jzwcef0mc=
X-Received: by 2002:a2e:730b:0:b0:2dd:409:3b25 with SMTP id
 38308e7fff4ca-2e51fd42038mr168051231fa.4.1716024057043; Sat, 18 May 2024
 02:20:57 -0700 (PDT)
MIME-Version: 1.0
References: <20240517125641.3346171-1-hsiangkao@linux.alibaba.com>
 <20240517125641.3346171-2-hsiangkao@linux.alibaba.com>
 <CAEaD8JNQWBwoMrVufx1RrVuZ_KiENqQ1TAJB5jDD4H5CH9rktw@mail.gmail.com>
 <8659b068-896b-4127-9da9-eda629c9c4d2@linux.alibaba.com>
In-Reply-To: <8659b068-896b-4127-9da9-eda629c9c4d2@linux.alibaba.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 18 May 2024 12:20:47 +0300
Message-ID: <CAEaD8JNwa8W=3LvaVeDG0hByz10+XHEDwCsV8TQe5md_13s2jg@mail.gmail.com>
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
Content-Type: multipart/mixed; boundary="===============0550043460774139519=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============0550043460774139519==
Content-Type: multipart/alternative; boundary="00000000000058a11b0618b6fc78"

--00000000000058a11b0618b6fc78
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le ven. 17 mai 2024, 21:26, Gao Xiang <hsiangkao@linux.alibaba.com> a
=C3=A9crit :

> Hi Vladimir,
>
> On 2024/5/18 00:38, Vladimir 'phcoder' Serbinenko wrote:
> > I think that given that align is a non zero const we can trust it.
>
>  From the EROFS specific cases, they are always non-zero values,
> So I agree with you on this..
>
> Yet Daniel said ".. Be careful with underflows too." in
> https://lore.kernel.org/r/Zkcv7G7MJBg8sKiE@tomti.i.net-space.pl
> although I'm not quite sure but I guess like this.
>
> Also as a generic helper, I think `align` could be zero if it's
> a variable..
>

It's rare for align to be a variable and then additional checks are needed
that align is a power of 2. And power of 2 is never zero. This check is
better done on the caller side. You just need a comment specify that it's
caller responsibility to check it.

>
> Anyway, either way works for EROFS.   I just try my best to do
> what I could do for this first series for upstreaming and we
> could move forward to the next step..
>
> Thanks,
> Gao Xiang
>
> >
> > Le ven. 17 mai 2024, 15:56, Gao Xiang <hsiangkao@linux.alibaba.com
> <mailto:hsiangkao@linux.alibaba.com>> a =C3=A9crit :
> >
> >     The following EROFS patch will use this helper to handle overflow
> >     ALIGN_UP() cases.
> >
> >     Signed-off-by: Gao Xiang <hsiangkao@linux.alibaba.com <mailto:
> hsiangkao@linux.alibaba.com>>
> >     ---
> >       include/grub/safemath.h | 16 ++++++++++++++++
> >       1 file changed, 16 insertions(+)
> >
> >     diff --git a/include/grub/safemath.h b/include/grub/safemath.h
> >     index fbd9b5925..baaea0ef4 100644
> >     --- a/include/grub/safemath.h
> >     +++ b/include/grub/safemath.h
> >     @@ -32,6 +32,22 @@
> >
> >       #define grub_cast(a, res)      grub_add ((a), 0, (res))
> >
> >     +#define ALIGN_UP_OVF(v, align, res)                    \
> >     +({                                                     \
> >     +  bool __failed;                                       \
> >     +  typeof(v) a;                                         \
> >     +                                                       \
> >     +  __failed =3D grub_sub ((typeof(v))(align), 1, &a);     \
> >     +  if (__failed =3D=3D false)                               \
> >     +    {                                                  \
> >     +    __failed =3D grub_add (v, a, res);                   \
> >     +    if (__failed =3D=3D false)                             \
> >     +      {                                                        \
> >     +        *(res) &=3D ~a;                                  \
> >     +      }                                                        \
> >     +    }                                                  \
> >     +__failed;})
> >     +
> >       #else
> >       #error gcc 5.1 or newer or clang 8.0 or newer is required
> >       #endif
> >     --
> >     2.39.3
> >
>

--00000000000058a11b0618b6fc78
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: base64

PGRpdiBkaXI9ImF1dG8iPjxkaXY+PGJyPjxicj48ZGl2IGNsYXNzPSJnbWFpbF9xdW90ZSI+PGRp
diBkaXI9Imx0ciIgY2xhc3M9ImdtYWlsX2F0dHIiPkxlIHZlbi4gMTcgbWFpIDIwMjQsIDIxOjI2
LCBHYW8gWGlhbmcgJmx0OzxhIGhyZWY9Im1haWx0bzpoc2lhbmdrYW9AbGludXguYWxpYmFiYS5j
b20iPmhzaWFuZ2thb0BsaW51eC5hbGliYWJhLmNvbTwvYT4mZ3Q7IGEgw6ljcml0wqA6PGJyPjwv
ZGl2PjxibG9ja3F1b3RlIGNsYXNzPSJnbWFpbF9xdW90ZSIgc3R5bGU9Im1hcmdpbjowIDAgMCAu
OGV4O2JvcmRlci1sZWZ0OjFweCAjY2NjIHNvbGlkO3BhZGRpbmctbGVmdDoxZXgiPkhpIFZsYWRp
bWlyLDxicj4NCjxicj4NCk9uIDIwMjQvNS8xOCAwMDozOCwgVmxhZGltaXIgJiMzOTtwaGNvZGVy
JiMzOTsgU2VyYmluZW5rbyB3cm90ZTo8YnI+DQomZ3Q7IEkgdGhpbmsgdGhhdCBnaXZlbiB0aGF0
IGFsaWduIGlzIGEgbm9uIHplcm8gY29uc3Qgd2UgY2FuIHRydXN0IGl0Ljxicj4NCjxicj4NCsKg
RnJvbSB0aGUgRVJPRlMgc3BlY2lmaWMgY2FzZXMsIHRoZXkgYXJlIGFsd2F5cyBub24temVybyB2
YWx1ZXMsPGJyPg0KU28gSSBhZ3JlZSB3aXRoIHlvdSBvbiB0aGlzLi48YnI+DQo8YnI+DQpZZXQg
RGFuaWVsIHNhaWQgJnF1b3Q7Li4gQmUgY2FyZWZ1bCB3aXRoIHVuZGVyZmxvd3MgdG9vLiZxdW90
OyBpbjxicj4NCjxhIGhyZWY9Imh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL3IvWmtjdjdHN01KQmc4
c0tpRUB0b210aS5pLm5ldC1zcGFjZS5wbCIgcmVsPSJub3JlZmVycmVyIG5vcmVmZXJyZXIiIHRh
cmdldD0iX2JsYW5rIj5odHRwczovL2xvcmUua2VybmVsLm9yZy9yL1prY3Y3RzdNSkJnOHNLaUVA
dG9tdGkuaS5uZXQtc3BhY2UucGw8L2E+PGJyPg0KYWx0aG91Z2ggSSYjMzk7bSBub3QgcXVpdGUg
c3VyZSBidXQgSSBndWVzcyBsaWtlIHRoaXMuPGJyPg0KPGJyPg0KQWxzbyBhcyBhIGdlbmVyaWMg
aGVscGVyLCBJIHRoaW5rIGBhbGlnbmAgY291bGQgYmUgemVybyBpZiBpdCYjMzk7czxicj4NCmEg
dmFyaWFibGUuLjxicj48L2Jsb2NrcXVvdGU+PC9kaXY+PC9kaXY+PGRpdiBkaXI9ImF1dG8iPjxi
cj48L2Rpdj48ZGl2IGRpcj0iYXV0byI+SXQmIzM5O3MgcmFyZSBmb3IgYWxpZ24gdG8gYmUgYSB2
YXJpYWJsZSBhbmQgdGhlbiBhZGRpdGlvbmFsIGNoZWNrcyBhcmUgbmVlZGVkIHRoYXQgYWxpZ24g
aXMgYSBwb3dlciBvZiAyLiBBbmQgcG93ZXIgb2YgMiBpcyBuZXZlciB6ZXJvLiBUaGlzIGNoZWNr
IGlzIGJldHRlciBkb25lIG9uIHRoZSBjYWxsZXIgc2lkZS4gWW91IGp1c3QgbmVlZCBhIGNvbW1l
bnQgc3BlY2lmeSB0aGF0IGl0JiMzOTtzIGNhbGxlciByZXNwb25zaWJpbGl0eSB0byBjaGVjayBp
dC48L2Rpdj48ZGl2IGRpcj0iYXV0byI+PGRpdiBjbGFzcz0iZ21haWxfcXVvdGUiPjxibG9ja3F1
b3RlIGNsYXNzPSJnbWFpbF9xdW90ZSIgc3R5bGU9Im1hcmdpbjowIDAgMCAuOGV4O2JvcmRlci1s
ZWZ0OjFweCAjY2NjIHNvbGlkO3BhZGRpbmctbGVmdDoxZXgiPg0KPGJyPg0KQW55d2F5LCBlaXRo
ZXIgd2F5IHdvcmtzIGZvciBFUk9GUy7CoCDCoEkganVzdCB0cnkgbXkgYmVzdCB0byBkbzxicj4N
CndoYXQgSSBjb3VsZCBkbyBmb3IgdGhpcyBmaXJzdCBzZXJpZXMgZm9yIHVwc3RyZWFtaW5nIGFu
ZCB3ZTxicj4NCmNvdWxkIG1vdmUgZm9yd2FyZCB0byB0aGUgbmV4dCBzdGVwLi48YnI+DQo8YnI+
DQpUaGFua3MsPGJyPg0KR2FvIFhpYW5nPGJyPg0KPGJyPg0KJmd0OyA8YnI+DQomZ3Q7IExlIHZl
bi4gMTcgbWFpIDIwMjQsIDE1OjU2LCBHYW8gWGlhbmcgJmx0OzxhIGhyZWY9Im1haWx0bzpoc2lh
bmdrYW9AbGludXguYWxpYmFiYS5jb20iIHRhcmdldD0iX2JsYW5rIiByZWw9Im5vcmVmZXJyZXIi
PmhzaWFuZ2thb0BsaW51eC5hbGliYWJhLmNvbTwvYT4gJmx0O21haWx0bzo8YSBocmVmPSJtYWls
dG86aHNpYW5na2FvQGxpbnV4LmFsaWJhYmEuY29tIiB0YXJnZXQ9Il9ibGFuayIgcmVsPSJub3Jl
ZmVycmVyIj5oc2lhbmdrYW9AbGludXguYWxpYmFiYS5jb208L2E+Jmd0OyZndDsgYSDDqWNyaXTC
oDo8YnI+DQomZ3Q7IDxicj4NCiZndDvCoCDCoCDCoFRoZSBmb2xsb3dpbmcgRVJPRlMgcGF0Y2gg
d2lsbCB1c2UgdGhpcyBoZWxwZXIgdG8gaGFuZGxlIG92ZXJmbG93PGJyPg0KJmd0O8KgIMKgIMKg
QUxJR05fVVAoKSBjYXNlcy48YnI+DQomZ3Q7IDxicj4NCiZndDvCoCDCoCDCoFNpZ25lZC1vZmYt
Ynk6IEdhbyBYaWFuZyAmbHQ7PGEgaHJlZj0ibWFpbHRvOmhzaWFuZ2thb0BsaW51eC5hbGliYWJh
LmNvbSIgdGFyZ2V0PSJfYmxhbmsiIHJlbD0ibm9yZWZlcnJlciI+aHNpYW5na2FvQGxpbnV4LmFs
aWJhYmEuY29tPC9hPiAmbHQ7bWFpbHRvOjxhIGhyZWY9Im1haWx0bzpoc2lhbmdrYW9AbGludXgu
YWxpYmFiYS5jb20iIHRhcmdldD0iX2JsYW5rIiByZWw9Im5vcmVmZXJyZXIiPmhzaWFuZ2thb0Bs
aW51eC5hbGliYWJhLmNvbTwvYT4mZ3Q7Jmd0Ozxicj4NCiZndDvCoCDCoCDCoC0tLTxicj4NCiZn
dDvCoCDCoCDCoCDCoGluY2x1ZGUvZ3J1Yi9zYWZlbWF0aC5oIHwgMTYgKysrKysrKysrKysrKysr
Kzxicj4NCiZndDvCoCDCoCDCoCDCoDEgZmlsZSBjaGFuZ2VkLCAxNiBpbnNlcnRpb25zKCspPGJy
Pg0KJmd0OyA8YnI+DQomZ3Q7wqAgwqAgwqBkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL3NhZmVt
YXRoLmggYi9pbmNsdWRlL2dydWIvc2FmZW1hdGguaDxicj4NCiZndDvCoCDCoCDCoGluZGV4IGZi
ZDliNTkyNS4uYmFhZWEwZWY0IDEwMDY0NDxicj4NCiZndDvCoCDCoCDCoC0tLSBhL2luY2x1ZGUv
Z3J1Yi9zYWZlbWF0aC5oPGJyPg0KJmd0O8KgIMKgIMKgKysrIGIvaW5jbHVkZS9ncnViL3NhZmVt
YXRoLmg8YnI+DQomZ3Q7wqAgwqAgwqBAQCAtMzIsNiArMzIsMjIgQEA8YnI+DQomZ3Q7IDxicj4N
CiZndDvCoCDCoCDCoCDCoCNkZWZpbmUgZ3J1Yl9jYXN0KGEsIHJlcynCoCDCoCDCoCBncnViX2Fk
ZCAoKGEpLCAwLCAocmVzKSk8YnI+DQomZ3Q7IDxicj4NCiZndDvCoCDCoCDCoCsjZGVmaW5lIEFM
SUdOX1VQX09WRih2LCBhbGlnbiwgcmVzKcKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIFw8
YnI+DQomZ3Q7wqAgwqAgwqArKHvCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDC
oCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoFw8YnI+DQomZ3Q7wqAg
wqAgwqArwqAgYm9vbCBfX2ZhaWxlZDvCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDC
oCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoFw8YnI+DQomZ3Q7wqAgwqAgwqArwqAgdHlwZW9mKHYp
IGE7wqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAg
wqAgwqAgwqBcPGJyPg0KJmd0O8KgIMKgIMKgK8KgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKg
IMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgXDxi
cj4NCiZndDvCoCDCoCDCoCvCoCBfX2ZhaWxlZCA9IGdydWJfc3ViICgodHlwZW9mKHYpKShhbGln
biksIDEsICZhbXA7YSk7wqAgwqAgwqBcPGJyPg0KJmd0O8KgIMKgIMKgK8KgIGlmIChfX2ZhaWxl
ZCA9PSBmYWxzZSnCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDC
oFw8YnI+DQomZ3Q7wqAgwqAgwqArwqAgwqAge8KgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKg
IMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIFw8YnI+DQomZ3Q7
wqAgwqAgwqArwqAgwqAgX19mYWlsZWQgPSBncnViX2FkZCAodiwgYSwgcmVzKTvCoCDCoCDCoCDC
oCDCoCDCoCDCoCDCoCDCoCDCoFw8YnI+DQomZ3Q7wqAgwqAgwqArwqAgwqAgaWYgKF9fZmFpbGVk
ID09IGZhbHNlKcKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgXDxi
cj4NCiZndDvCoCDCoCDCoCvCoCDCoCDCoCB7wqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAg
wqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgXDxi
cj4NCiZndDvCoCDCoCDCoCvCoCDCoCDCoCDCoCAqKHJlcykgJmFtcDs9IH5hO8KgIMKgIMKgIMKg
IMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIFw8YnI+DQomZ3Q7wqAgwqAg
wqArwqAgwqAgwqAgfcKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKg
IMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIFw8YnI+DQomZ3Q7wqAgwqAg
wqArwqAgwqAgfcKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKg
IMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIFw8YnI+DQomZ3Q7wqAgwqAgwqArX19mYWlsZWQ7
fSk8YnI+DQomZ3Q7wqAgwqAgwqArPGJyPg0KJmd0O8KgIMKgIMKgIMKgI2Vsc2U8YnI+DQomZ3Q7
wqAgwqAgwqAgwqAjZXJyb3IgZ2NjIDUuMSBvciBuZXdlciBvciBjbGFuZyA4LjAgb3IgbmV3ZXIg
aXMgcmVxdWlyZWQ8YnI+DQomZ3Q7wqAgwqAgwqAgwqAjZW5kaWY8YnI+DQomZ3Q7wqAgwqAgwqAt
LSA8YnI+DQomZ3Q7wqAgwqAgwqAyLjM5LjM8YnI+DQomZ3Q7IDxicj4NCjwvYmxvY2txdW90ZT48
L2Rpdj48L2Rpdj48L2Rpdj4NCg==
--00000000000058a11b0618b6fc78--


--===============0550043460774139519==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============0550043460774139519==--

