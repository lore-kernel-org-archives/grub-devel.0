Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 58149C369B5
	for <grub-devel@archiver.kernel.org>; Tue, 15 Apr 2025 10:38:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u4dg9-0008UQ-5N; Tue, 15 Apr 2025 06:38:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u4dfg-0008Fv-Dg
 for grub-devel@gnu.org; Tue, 15 Apr 2025 06:37:42 -0400
Received: from mail-lf1-x12b.google.com ([2a00:1450:4864:20::12b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u4dfe-0002YR-H7
 for grub-devel@gnu.org; Tue, 15 Apr 2025 06:37:39 -0400
Received: by mail-lf1-x12b.google.com with SMTP id
 2adb3069b0e04-5499614d3d2so6168726e87.3
 for <grub-devel@gnu.org>; Tue, 15 Apr 2025 03:37:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1744713455; x=1745318255; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Xq7ZYiJHeDA93eF2ZUIL+8/z5/2vO9wg0XGu+EhIuqU=;
 b=GXIy69fBLtKaDPdZ/9h2AACa6XGyswV6REabTihhpZSf7e3zG87S8hfhk8d0wVUOA5
 jYxmhy/H6g7vU696fW22tzhJdYG0Y0iM07VA9G6XbDOR8STaLJZo7k/8otmGxkjEZhqX
 EQtnsgwR5VMN/FwNjV/cLlvDcVwUgnZchGjgSHdjijTHyUfug5etgLSJ5oZ0G4blzFgj
 w647mon4KsgFwgSzzesc6+0fqSDyPAbFGyAz5JI3fOodsRJ8NkJMGRMB7Eedc6fCzuUC
 NmtYrarMg7hSSridWbhAn/J8VuJoKbvZU1BhdUvYAqfCQBTZ9t0dT3SIuPpaRziCeCHs
 2ExQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744713455; x=1745318255;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=Xq7ZYiJHeDA93eF2ZUIL+8/z5/2vO9wg0XGu+EhIuqU=;
 b=CI0f5fjI138KkZ+uNPnvlO2csTu766C1fu6xaL80CGLUxAv7nJGXzLKce0Tw9gkJFB
 OlRN9iFy6yVmLcptaC9GfNusuSAJakNNyqpY8o8kdMlosB5A2eie3xt3yB/XZhyQ/PFS
 lwPF3H6+rBXDTVR/CF5iIkVpXu+kar5wB9yCXrBH6lHNghOnH0dpMqwFn5ii/N9iYQGx
 hxkdwiSuJaerHfYTIJfuscRBczaWT8rQW8fazM6LooxK5xFKSGiW053x/WQTNIdRlhxK
 Vg9QT83bDcR8h/qRFoyU5YyVTQ9r1HGI9a4SztVrHxBG41AsJhEIHUCreit5aTv9cvtV
 Q3lA==
X-Gm-Message-State: AOJu0YwbdARkHxxa2MwRJFDjXGighaJxB6hMomwAfgvTI3twsRxpqy1n
 8tIWieR3fj8iOOItQgHMVU5cOYxn7wL+XhOcRpBeQ+F3LBSE5JyAwieIb1pA
X-Gm-Gg: ASbGncu1qcJR/hH7TsJTbvxY9QF72ziW62XbwpR0V25CiOFWdyNVzEMwOGFTddFLC9U
 wmvsAkjlkFglK8DUTxqZgC87zLwQQeoIvYOKkQsdKEOynOG2RW+4AvuFVo92CxdVU0lipv4fHHr
 Ooo6e7/d9oj2og1yzgtremLpT8IkuBsSl6yOfs+Y7vjq8vgBqI+LbP9aJoOpWqLLMgECFxPWVja
 qQf4w+bcQriAP2Crvv4ltkOVZIibHazrB33S3kdbqjRV4hPCy0yaySETyEnmqt2k75xFFIIImFY
 tQDksK7DIkdkrmXgg+YJYlzME5pI6kr+kJ4NdLq2AR2M7K30lyBXttc=
X-Google-Smtp-Source: AGHT+IFavgHftK3P9V9oSSvX1h+QTzJZxR/ARHbHhrCHWs0aiE7Acoiswe+MOcZprPCwWoZlFQPWbg==
X-Received: by 2002:a05:6512:3f2a:b0:545:c7d:1796 with SMTP id
 2adb3069b0e04-54d452c9cd5mr4647883e87.43.1744713455532; 
 Tue, 15 Apr 2025 03:37:35 -0700 (PDT)
Received: from localhost (vds2213055.my-ihor.ru. [94.142.141.192])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-54d3d5205e7sm1375641e87.252.2025.04.15.03.37.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Apr 2025 03:37:35 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v11 08/14] Remove now unneeded gcrypt compilation flag
Date: Tue, 15 Apr 2025 10:35:42 +0000
Message-ID: <20250415103710.116109-9-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250415103710.116109-1-phcoder@gmail.com>
References: <20250415103710.116109-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::12b;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x12b.google.com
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

SEFWRV9TVFJUT1VMIGlzIG5vdyBkZWZpbmVkIGluIHN0ZGxpYi5oLiBJbmNsdWRlIGl0IGluIGcx
MGxpYi5oIHJhdGhlciB0aGFuCmRlZmluaW5nIG9uIGNvbW1hbmQgbGluZQoKU2lnbmVkLW9mZi1i
eTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Ci0tLQogY29uZi9NYWtl
ZmlsZS5jb21tb24gfCAyICstCiB1dGlsL2ltcG9ydF9nY3J5LnB5ICB8IDEgKwogMiBmaWxlcyBj
aGFuZ2VkLCAyIGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9jb25m
L01ha2VmaWxlLmNvbW1vbiBiL2NvbmYvTWFrZWZpbGUuY29tbW9uCmluZGV4IDVjYWRhNDU2OC4u
MGRmNGQ2ZTdhIDEwMDY0NAotLS0gYS9jb25mL01ha2VmaWxlLmNvbW1vbgorKysgYi9jb25mL01h
a2VmaWxlLmNvbW1vbgpAQCAtODIsNyArODIsNyBAQCBDRkxBR1NfUE9TSVggPSAtZm5vLWJ1aWx0
aW4KIENQUEZMQUdTX1BPU0lYID0gLUkkKHRvcF9zcmNkaXIpL2dydWItY29yZS9saWIvcG9zaXhf
d3JhcAogCiBDRkxBR1NfR0NSWSA9IC1Xbm8tZXJyb3I9c2lnbi1jb21wYXJlIC1Xbm8tbWlzc2lu
Zy1maWVsZC1pbml0aWFsaXplcnMgLVduby1yZWR1bmRhbnQtZGVjbHMgLVduby11bmRlZiAkKENG
TEFHU19QT1NJWCkKLUNQUEZMQUdTX0dDUlkgPSAtSSQodG9wX3NyY2RpcikvZ3J1Yi1jb3JlL2xp
Yi9saWJnY3J5cHRfd3JhcCAkKENQUEZMQUdTX1BPU0lYKSAtRF9HQ1JZUFRfSU5fTElCR0NSWVBU
PTEgLURfR0NSWVBUX0NPTkZJR19IX0lOQ0xVREVEPTEgLURIQVZFX1NUUlRPVUw9MSAtSSQodG9w
X3NyY2RpcikvaW5jbHVkZS9ncnViL2djcnlwdAorQ1BQRkxBR1NfR0NSWSA9IC1JJCh0b3Bfc3Jj
ZGlyKS9ncnViLWNvcmUvbGliL2xpYmdjcnlwdF93cmFwICQoQ1BQRkxBR1NfUE9TSVgpIC1EX0dD
UllQVF9JTl9MSUJHQ1JZUFQ9MSAtRF9HQ1JZUFRfQ09ORklHX0hfSU5DTFVERUQ9MSAtSSQodG9w
X3NyY2RpcikvaW5jbHVkZS9ncnViL2djcnlwdAogCiBDUFBGTEFHU19FRklFTVUgPSAtSSQodG9w
X3NyY2RpcikvZ3J1Yi1jb3JlL2VmaWVtdS9ydW50aW1lCiAKZGlmZiAtLWdpdCBhL3V0aWwvaW1w
b3J0X2djcnkucHkgYi91dGlsL2ltcG9ydF9nY3J5LnB5CmluZGV4IDQ4OTM1NmQzNy4uMWJlMThj
ZjkxIDEwMDY0NAotLS0gYS91dGlsL2ltcG9ydF9nY3J5LnB5CisrKyBiL3V0aWwvaW1wb3J0X2dj
cnkucHkKQEAgLTYxNyw2ICs2MTcsNyBAQCBmb3Igc3JjIGluIHNvcnRlZCAob3MubGlzdGRpciAo
b3MucGF0aC5qb2luIChpbmRpciwgInNyYyIpKSk6CiAgICAgaWYgc3JjID09ICJnMTBsaWIuaCI6
CiAgICAgICAgIGZ3LndyaXRlKCIjaW5jbHVkZSA8Y2lwaGVyX3dyYXAuaD5cbiIpCiAgICAgICAg
IGZ3LndyaXRlKCIjaW5jbHVkZSA8Z3J1Yi9jcnlwdG8uaD5cbiIpCisgICAgICAgIGZ3LndyaXRl
KCIjaW5jbHVkZSA8c3RkbGliLmg+XG4iKQogICAgICAgICBmdy53cml0ZSAoZi5yZWFkICgpLnJl
cGxhY2UgKCIocHJpbnRmLGYsYSkiLCAiKF9fcHJpbnRmX18sZixhKSIpLnJlcGxhY2UgKCIjaW5j
bHVkZSBcIi4uL2NvbXBhdC9saWJjb21wYXQuaFwiIiwgIiIpLnJlcGxhY2UoIiNkZWZpbmUgTl8o
YSkgKGEpIiwgIiIpKQogICAgICAgICBmLmNsb3NlICgpCiAgICAgICAgIGZ3LmNsb3NlICgpCi0t
IAoyLjQ5LjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
