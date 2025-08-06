Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CDCBDC87FCB
	for <grub-devel@archiver.kernel.org>; Wed,  6 Aug 2025 07:17:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ujYON-00012a-DW; Wed, 06 Aug 2025 03:16:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1ujYO7-00010E-MB
 for grub-devel@gnu.org; Wed, 06 Aug 2025 03:16:39 -0400
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1ujYO5-0001Zb-ND
 for grub-devel@gnu.org; Wed, 06 Aug 2025 03:16:39 -0400
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-3b788feab29so3660047f8f.2
 for <grub-devel@gnu.org>; Wed, 06 Aug 2025 00:16:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1754464596; x=1755069396; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=5c8UPoelXP31zC9jBg/CqQOF6Hod2g2dF2MdshgI8Xs=;
 b=PBV6cEghWkaMEU6xwaxcxYyQCyXaNmx4j6nmJtmvgFx7GCh3uXv3cNY62Ekx4FUdzX
 54BOMHZveS49HKg6ioFFbwybP4NIbt+E56/rWBiVYVSb0ZlLBtAstT0nr+VHZ6ljPNrF
 TPNv/oEbQ+EsqRRZdRl1sCRVxrkmABuG+6oMnCSpsOfVG/FWZP3Br9QWDMeA9zbFP7ny
 u/DslZZeZWuwl2U1xxe9pbCppNgHcl2VAL8pcdqSXsKrVn9KYbAfEreUPdU9VeQ09uUE
 y44gQSNPOCf89A5Zt8Dzy7amBIPwn934rsuAghzuMwF/F8aO0hHW7p6aCC4zgFQfoNkJ
 AEDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1754464596; x=1755069396;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=5c8UPoelXP31zC9jBg/CqQOF6Hod2g2dF2MdshgI8Xs=;
 b=ObqMrXmkzP/vIDSM1yz2uXK0fT2bOl5gzEksxQzI7wGH4qmDH7LLUOQjN9bqHla2xs
 uTTyKQvApR9bg8Co81KG/JXncnaasdp8D8w5gwVEsTRwrTDhgVtBun5PJxEuTcFYHEEn
 lRV2iq9tcTfu0GA2jgdj/26LppIdEjBOlB775BU8vsK/8sWPUQNOHumKZ/grdxrVmce3
 rvjhUyKIXo5HiFBLxmPvL73Ld/F9gmLb/MC5RRwC1msMHwH17NgpOtTxDNrAfZARA9pl
 qE4eNc/SMHGMAkFXCuP15LpYioKE5hnpC2kEuReSn5LUdhxQZa4DlEBVY0Jm06GpDM/i
 phng==
X-Gm-Message-State: AOJu0YwvjMtYhwdY+5+pi5kjIuUXVte/h5e96ZpxMGDYf7NPPdvmSMdU
 dB18IPCMZGYb+N4lOlvaZmAoQocshznv6LqUVBgFx7hHDKS69/cfwzXABE2gA5wFM8zmzFMr/b5
 VxtKW
X-Gm-Gg: ASbGncte11I4tyY7tkXk83iTfnd6BA6fKgKEurtebI2c9EkkZgKd8Bc/TymhyJNndq+
 d1M3EXH84Y3eFH9DhnkjJK3buwuh0+xu88FKduSLc5S8/6gjelEzkLZWntZYnu1Cne3WW0FLZbV
 aXDWe3mWyAXy+lZSZ/slZ4yHPeWQZKJOymdYoxQ1obcz3uKfylFqq57mBNCmfwrAVLHrS6jfpZI
 TeqTkFqQsg2akGgppcIHxvfhHdnEw55Z5C4lsOj7iJmGKHVY/Ip/INq2eoABjRLUe9aKe7EOAzB
 bPisFt7mV/pQvYFEU45XStytB/NEQHLcgs4K/ssA92LJXPWMF5FLyorzOD+cdz+ZFjIFb8Hl7Tb
 Yh+yCbnKx2krBcqGbYWaar79cg43jI0DapX5kx5drde2ep3Bq9Q==
X-Google-Smtp-Source: AGHT+IHPnZBBEOX0vozNef4vcnEe0ddZLyVIwqLJbf7mcjzTC6IC6MJoGLWpdxyrrbalWPYBA+yQug==
X-Received: by 2002:a05:6000:2211:b0:3b7:9dde:2c2 with SMTP id
 ffacd0b85a97d-3b8f41d390bmr1319399f8f.48.1754464596016; 
 Wed, 06 Aug 2025 00:16:36 -0700 (PDT)
Received: from localhost (111-240-130-25.dynamic-ip.hinet.net.
 [111.240.130.25]) by smtp.gmail.com with UTF8SMTPSA id
 41be03b00d2f7-b422bb0be58sm12408110a12.57.2025.08.06.00.16.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 06 Aug 2025 00:16:35 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v2 1/9] util/import_gcry: Import kdf.c for Argon2
Date: Wed,  6 Aug 2025 15:16:22 +0800
Message-ID: <20250806071630.23984-2-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20250806071630.23984-1-glin@suse.com>
References: <20250806071630.23984-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::431;
 envelope-from=glin@suse.com; helo=mail-wr1-x431.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>, Michael Chang <mchang@suse.com>,
 Waldemar Brodkorb <wbx@openadk.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhlIGltcG9ydF9nY3J5LnB5IHNjcmlwdCBub3cgaW1wb3J0cyBrZGYuYyBmcm9tIGxpYmdjcnlw
dC4gVG8gaXNvbGF0ZQp0aGUgQXJnb24yIGltcGxlbWVudGF0aW9uLCBhbGwgdW5yZWxhdGVkIGZ1
bmN0aW9ucyBoYXZlIGJlZW4gcmVtb3ZlZC4KClNpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGlu
QHN1c2UuY29tPgotLS0KIHV0aWwvaW1wb3J0X2djcnkucHkgfCAyOCArKysrKysrKysrKysrKysr
KysrKysrKysrKy0tCiAxIGZpbGUgY2hhbmdlZCwgMjYgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlv
bnMoLSkKCmRpZmYgLS1naXQgYS91dGlsL2ltcG9ydF9nY3J5LnB5IGIvdXRpbC9pbXBvcnRfZ2Ny
eS5weQppbmRleCAwODZiZGU3N2MuLjViMjRlNDA0MSAxMDA2NDQKLS0tIGEvdXRpbC9pbXBvcnRf
Z2NyeS5weQorKysgYi91dGlsL2ltcG9ydF9nY3J5LnB5CkBAIC0xNDYsNyArMTQ2LDcgQEAgd2l0
aCBjb2RlY3Mub3BlbiAob3MucGF0aC5qb2luIChjaXBoZXJfZGlyX291dCwgImNyeXB0by5sc3Qi
KSwgInciLCAidXRmLTgiKSBhcwogICAgICAgICAgICAgY2hsb2cgPSAiJXMlczogUmVtb3ZlZFxu
IiAlIChjaGxvZywgY2hsb2duZXcpCiAgICAgICAgICAgICBjb250aW51ZQogICAgICAgICAjIFRP
RE86IFN1cHBvcnQgS0RGCi0gICAgICAgIGlmIHJlLm1hdGNoIChyIihrZGZcLmN8c2NyeXB0XC5j
KSQiLCBjaXBoZXJfZmlsZSk6CisgICAgICAgIGlmIHJlLm1hdGNoIChyIihzY3J5cHRcLmMpJCIs
IGNpcGhlcl9maWxlKToKICAgICAgICAgICAgIGNobG9nID0gIiVzJXM6IFJlbW92ZWRcbiIgJSAo
Y2hsb2csIGNobG9nbmV3KQogICAgICAgICAgICAgY29udGludWUKICAgICAgICAgIyBUT0RPOiBT
dXBwb3J0IGNoYWNoYTIwIGFuZCBwb2x5MTMwNQpAQCAtMzEzLDYgKzMxMywxNiBAQCB3aXRoIGNv
ZGVjcy5vcGVuIChvcy5wYXRoLmpvaW4gKGNpcGhlcl9kaXJfb3V0LCAiY3J5cHRvLmxzdCIpLCAi
dyIsICJ1dGYtOCIpIGFzCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGNobG9nbmV3
ID0gIiVzICVzIiAlIChjaGxvZ25ldywgY2htc2cpCiAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgIG5jaCA9IFRydWUKICAgICAgICAgICAgICAgICAgICAgICAgICAgICBjb250aW51ZQor
ICAgICAgICAgICAgICAgICAgICAgICAgZWxpZiByZS5tYXRjaCAoIl9nY3J5X2tkZl9zZWxmdGVz
dHxjaGVja19vbmV8X2djcnlfa2RmX3BrZGYyfF9nY3J5X2tkZl9kZXJpdmV8b3BlbnBncF9zMmt8
YmFsbG9uX2NvbnRleHRfc2l6ZXxiYWxsb29uXyp8cHJuZ19hZXNfKnxvbmVzdGVwX2tkZl8qfGhr
ZGZfKnx4OTYzX2tkZl8qIiwgbGluZSkgaXMgbm90IE5vbmUgYW5kIGNpcGhlcl9maWxlID09ICJr
ZGYuYyI6CisgICAgICAgICAgICAgICAgICAgICAgICAgICAgc2tpcCA9IDEKKyAgICAgICAgICAg
ICAgICAgICAgICAgICAgICBmbmFtZSA9IHJlLm1hdGNoICgiW2EtekEtWjAtOV9dKiIsIGxpbmUp
Lmdyb3VwICgpCisgICAgICAgICAgICAgICAgICAgICAgICAgICAgY2htc2cgPSAiKCVzKTogUmVt
b3ZlZC4iICUgZm5hbWUKKyAgICAgICAgICAgICAgICAgICAgICAgICAgICBpZiBuY2g6CisgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgIGNobG9nbmV3ID0gIiVzXG4JJXMiICUgKGNobG9n
bmV3LCBjaG1zZykKKyAgICAgICAgICAgICAgICAgICAgICAgICAgICBlbHNlOgorICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICBjaGxvZ25ldyA9ICIlcyAlcyIgJSAoY2hsb2duZXcsIGNo
bXNnKQorICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBuY2ggPSBUcnVlCisgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgY29udGludWUKICAgICAgICAgICAgICAgICAgICAgICAgIGVs
c2U6CiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgZncud3JpdGUgKGhvbGRsaW5lKQogICAg
ICAgICAgICAgICAgICAgICBtID0gcmUubWF0Y2ggKCIjICppbmNsdWRlIDwoLiopPiIsIGxpbmUp
CkBAIC00MzksNyArNDQ5LDcgQEAgd2l0aCBjb2RlY3Mub3BlbiAob3MucGF0aC5qb2luIChjaXBo
ZXJfZGlyX291dCwgImNyeXB0by5sc3QiKSwgInciLCAidXRmLTgiKSBhcwogICAgICAgICAgICAg
ICAgICAgICAgICAgICAgIG5jaCA9IFRydWUKICAgICAgICAgICAgICAgICAgICAgICAgIGNvbnRp
bnVlCiAKLSAgICAgICAgICAgICAgICAgICAgbSA9IHJlLm1hdGNoIChyIigoc3RhdGljICk/Y29u
c3QgY2hhciggfClcKnxzdGF0aWMgY29uc3QgZ2NyeV9tZF9zcGVjX3QgXCp8KHN0YXRpYyApP2dw
Z19lcnJfY29kZV90fGdwZ19lcnJvcl90fHZvaWR8KHN0YXRpYyApP2ludHwoc3RhdGljICk/dW5z
aWduZWQgaW50fChzdGF0aWMgKT9nY3J5X2Vycl9jb2RlX3R8c3RhdGljIGdjcnlfbXBpX3R8c3Rh
dGljIHZvaWR8dm9pZHxzdGF0aWMgZWxsaXB0aWNfY3VydmVfdCkgKiQiLCBsaW5lKQorICAgICAg
ICAgICAgICAgICAgICBtID0gcmUubWF0Y2ggKHIiKChzdGF0aWMgKT9jb25zdCBjaGFyKCB8KVwq
fHN0YXRpYyBjb25zdCBnY3J5X21kX3NwZWNfdCBcKnwoc3RhdGljICk/Z3BnX2Vycl9jb2RlX3R8
Z3BnX2Vycm9yX3R8dm9pZHwoc3RhdGljICk/aW50fChzdGF0aWMgKT91bnNpZ25lZCBpbnR8KHN0
YXRpYyApP2djcnlfZXJyX2NvZGVfdHxzdGF0aWMgZ2NyeV9tcGlfdHxzdGF0aWMgdm9pZHx2b2lk
fHN0YXRpYyBlbGxpcHRpY19jdXJ2ZV90fHN0YXRpYyB1NjR8c3RhdGljIHNpemVfdCkgKiQiLCBs
aW5lKQogICAgICAgICAgICAgICAgICAgICBpZiBub3QgbSBpcyBOb25lOgogICAgICAgICAgICAg
ICAgICAgICAgICAgaG9sZCA9IFRydWUKICAgICAgICAgICAgICAgICAgICAgICAgIGhvbGRsaW5l
ID0gbGluZQpAQCAtNTc1LDYgKzU4NSwyMCBAQCB3aXRoIGNvZGVjcy5vcGVuIChvcy5wYXRoLmpv
aW4gKGNpcGhlcl9kaXJfb3V0LCAiY3J5cHRvLmxzdCIpLCAidyIsICJ1dGYtOCIpIGFzCiAgICAg
ICAgICAgICAgICAgICAgIGNvbmYud3JpdGUgKCJ9O1xuXG4iKQogICAgICAgICAgICAgICAgICAg
ICBpZiBuY2g6CiAgICAgICAgICAgICAgICAgICAgICAgICBjaGxvZyA9ICIlcyVzXG4iICUgKGNo
bG9nLCBjaGxvZ25ldykKKyAgICAgICAgICAgICAgICBlbGlmIGNpcGhlcl9maWxlID09ICJrZGYu
YyI6CisgICAgICAgICAgICAgICAgICAgIG1vZGZpbGVzID0gWyJrZGYuYyJdCisgICAgICAgICAg
ICAgICAgICAgIGlmIG1vZG5hbWUgaW4gZXh0cmFfZmlsZXM6CisgICAgICAgICAgICAgICAgICAg
ICAgICBtb2RmaWxlcyArPSBleHRyYV9maWxlc1ttb2RuYW1lXQorICAgICAgICAgICAgICAgICAg
ICBjb25mLndyaXRlICgibW9kdWxlID0ge1xuIikKKyAgICAgICAgICAgICAgICAgICAgY29uZi53
cml0ZSAoIiAgbmFtZSA9ICVzO1xuIiAlIG1vZG5hbWUpCisgICAgICAgICAgICAgICAgICAgIGZv
ciBzcmMgaW4gbW9kZmlsZXM6CisgICAgICAgICAgICAgICAgICAgICAgICBjb25mLndyaXRlICgi
ICBjb21tb24gPSBsaWIvbGliZ2NyeXB0LWdydWIvY2lwaGVyLyVzO1xuIiAlIHNyYykKKyAgICAg
ICAgICAgICAgICAgICAgICAgIGNvbmZ1dGlsLndyaXRlICgiICBjb21tb24gPSBncnViLWNvcmUv
bGliL2xpYmdjcnlwdC1ncnViL2NpcGhlci8lcztcbiIgJSBzcmMpCisgICAgICAgICAgICAgICAg
ICAgIGNvbmYud3JpdGUgKCIgIGNmbGFncyA9ICckKENGTEFHU19HQ1JZKSc7XG4iKQorICAgICAg
ICAgICAgICAgICAgICBjb25mLndyaXRlICgiICBjcHBmbGFncyA9ICckKENQUEZMQUdTX0dDUlkp
JztcbiIpCisgICAgICAgICAgICAgICAgICAgIGNvbmYud3JpdGUgKCJ9O1xuXG4iKQorICAgICAg
ICAgICAgICAgICAgICBpZiBuY2g6CisgICAgICAgICAgICAgICAgICAgICAgICBjaGxvZyA9ICIl
cyVzXG4iICUgKGNobG9nLCBjaGxvZ25ldykKICAgICAgICAgICAgICAgICBlbGlmIGlzYyBhbmQg
Y2lwaGVyX2ZpbGUgbm90IGluIGV4dHJhX2ZpbGVzX2xpc3Q6CiAgICAgICAgICAgICAgICAgICAg
IHByaW50ICgiV0FSTklORzogQyBmaWxlIGlzbid0IGEgbW9kdWxlOiAlcyIgJSBjaXBoZXJfZmls
ZSkKICAgICAgICAgICAgICAgICAgICAgb3MucmVtb3ZlIChvdXRmaWxlKQotLSAKMi40My4wCgoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
