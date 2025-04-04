Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6436CC36010
	for <grub-devel@archiver.kernel.org>; Fri,  4 Apr 2025 13:45:05 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u0hLg-0004Ax-Sn; Fri, 04 Apr 2025 09:44:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1u0hLf-0004Ak-2W
 for grub-devel@gnu.org; Fri, 04 Apr 2025 09:44:43 -0400
Received: from mail-ej1-x62c.google.com ([2a00:1450:4864:20::62c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1u0hLd-0001y4-06
 for grub-devel@gnu.org; Fri, 04 Apr 2025 09:44:42 -0400
Received: by mail-ej1-x62c.google.com with SMTP id
 a640c23a62f3a-ac298c8fa50so344112466b.1
 for <grub-devel@gnu.org>; Fri, 04 Apr 2025 06:44:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1743774279; x=1744379079; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=zhpKYpx2lS+xNU9W4XYDm9DzX6PL7h9KJ60oUyOIQNw=;
 b=Km/eD9CUB+pUJeuYxiwB/X8ndy/NQskR8gInWRkePk5sHwWsXTwD9p0J5tNuhLqaz9
 xUh/TfAeD48hBbyDCbxfBZ14M3pihPCn9GBqEdksQqKDse53DWBD12S0N/1Q5z/qqY+h
 mLk6MXRctzlpH83noV369CSmv0dvLGPS3iu7PbrIy5ZF5nXedOoWME9a0fxQ18q9ufjQ
 czQV2+PrAItogFkUAzphlj445d+ifclUQQsC8fppCn/rJBkUaYxcUhgf5JByGliTvOJd
 sjl0D0L4Vk9dKrjuLrMJdkp0ucH+jOePXUJi47cvp9Rw/VXCumtqaemqGtANGLzSnlJc
 5Ikw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1743774279; x=1744379079;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=zhpKYpx2lS+xNU9W4XYDm9DzX6PL7h9KJ60oUyOIQNw=;
 b=XeMcpiNtDdnzHQDA7FFtyapo+zFX5APo7E55Toey3FJquV8/a/9bPTtvwk8uYbfscN
 pb+49Uo1jlYf7ydgaf21EFOvwxgaFoXJfhxHGiv/ABZsGgiZbhAFK2fizGkB1qahAzCO
 6I7A5dhiEHSi5bxFDamK4vEAZkbIU5QW+HwXm0NgX+BntidrhsECVbd8mkV1RUEeFCK8
 J9li1rQtnR6nUki2gzNbAmQ9qv3dcwtgrnrgO36t4xZEVTQA1dKVmyp93cwP6Naqtz+7
 VUCfUw5k1m3kHa3xnEsd7GpoGA7kdLJz1IuKqBkdkMMZ8Y3fq25dqK/NVoLw+bIaF26p
 5z4w==
X-Gm-Message-State: AOJu0Yw7fA47RnTcZGEl6Xb4OJpx0bzGYLGzgyrFvlcpTf1kfVYTLj7G
 WttmH7OiTgZlnPgRHi5oj0H2jD3WIs9SdFP76RP+2AwboFmlkGTYJFtHCo3jJN8kvaJ2gTTQ48X
 xDEH3tY30DChACUJ2RYUo3U4+CwkFTS6D
X-Gm-Gg: ASbGncvJzpvKcKKA0NzKYex/lYavE8Ua01mQLhRIN+5FLbvp8Mt1GVyPuF5KMSdV8lq
 gtmUnEZMT/SPufQ56vhjrnkvbLtsRoM0pmOT9lX+H1pwtMRFUgfipGQoykZk0xmMhG+1Vcg/m0w
 kN62LAx1KtHh4mBnuhUHAGU+2s
X-Google-Smtp-Source: AGHT+IH4bttSw7fvpmJuFpGFLfXnj2A5s3dKNpfmJPI2QIdB0IzEujpslfg8GmXQxTNPDVyAkbu2mIkvQ0tbIsxgNk8=
X-Received: by 2002:a17:907:948c:b0:abf:7636:3cab with SMTP id
 a640c23a62f3a-ac7d17d874dmr306721766b.29.1743774278619; Fri, 04 Apr 2025
 06:44:38 -0700 (PDT)
MIME-Version: 1.0
From: khaliid caliy <khaliidcaliy@gmail.com>
Date: Fri, 4 Apr 2025 16:44:26 +0300
X-Gm-Features: ATxdqUEI6E8IYtCPmwPVW3nzKIDyFECL-DXIiiA1M3g8HIAN5Ws4tmMkiiScT30
Message-ID: <CADnyKV-9PHiqssfLDSZwTxHdxt-hL-aGRuCS71=SsR9yTgYT-A@mail.gmail.com>
Subject: [PATCH] kern/x86_64/efi/startup: Suggestion in the startup code
To: grub-devel@gnu.org
Received-SPF: pass client-ip=2a00:1450:4864:20::62c;
 envelope-from=khaliidcaliy@gmail.com; helo=mail-ej1-x62c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SnVzdCBzaW1wbGUgc3VnZ2VzdGlvbiwgaSBzdGlsbCBkb24ndCBrbm93IHRoZSByZWFzb24gYmVo
aW5kIGl0LiBTbwpwbGVhc2UgaWYgaXNuJ3QgaWRlYWwsIGkgYXBvbG9naWVzCgpNeSBzdWdnZXN0
aW9uIGlzIHNpbmNlIHRoZSBgZ3J1Yl9tYWluYCBkb2Vzbid0IHJldHVybiB0byB0aGUgbG93IGxl
dmVsCmFzc2VtYmx5IGNvZGUsIHdoeSBkaWRuJ3QgZ2V0IHVzZWQgYGptcGAgaW5zdHJ1Y3Rpb24g
aW5zdGVhZCBvZgpgY2FsbGAuIEkgdGhpbmsgaW4gdGhpcyBjb250ZXh0IGptcCBpcyBzbGlnaHRs
eSBiZXR0ZXIgdGhhbiBjYWxsLAphYm91dCAyIGN5Y2xlcyBmYXN0ZXIuIFdoaWxlIHRoaXMgaXNu
J3QgbWF0Y2gsICBidXQgaXQgd2lsbCBhdCBsZWFzdApyZXNvbHZlIHNvbWUgY29uZnVzaW9uLiBP
dGhlciB0aGFuIHRoYXQgdGhlIGJvb3QgcHJvY2VzcyBpcyBmaW5lIGFuZApubyBpc3N1ZXMuCgpQ
YXRjaApkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4veDg2XzY0L2VmaS9zdGFydHVwLlMKYi9n
cnViLWNvcmUva2Vybi94ODZfNjQvZWZpL3N0YXJ0dXAuUwppbmRleCA5MzU3ZTVjNWQuLmE1MWIw
NzQyNyAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2tlcm4veDg2XzY0L2VmaS9zdGFydHVwLlMKKysr
IGIvZ3J1Yi1jb3JlL2tlcm4veDg2XzY0L2VmaS9zdGFydHVwLlMKQEAgLTMxLDUgKzMxLDQgQEAg
X3N0YXJ0OgogICAgICAgbW92cSAgICAlcmR4LCBFWFRfQyhncnViX2VmaV9zeXN0ZW1fdGFibGUp
KCVyaXApCgogICAgICAgYW5kcSAgICAkfjB4ZiwgJXJzcAotICAgICAgIGNhbGwgICAgRVhUX0Mo
Z3J1Yl9tYWluKQotICAgICAgIC8qIERvZXNuJ3QgcmV0dXJuLiAgKi8KKyAgICAgICBqbXAgICAg
IEVYVF9DKGdydWJfbWFpbikKCklmIHRoZXJlIGlzIGEgcmVhc29uIG90aGVyIHRoYW4gdGhhdCBp
IG1lbnRpb25lZCBhYm92ZSwgdGhlbiBwbGVhc2UgbGV0IG1lIGtub3cuCgpCZXN0IFJlZ2FyZHMK
a2hhYWxpZCBjYWxpCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
