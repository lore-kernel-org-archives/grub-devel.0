Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A6631E77186
	for <grub-devel@archiver.kernel.org>; Mon, 16 Dec 2024 08:05:22 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tN65S-0002oA-VE; Mon, 16 Dec 2024 03:04:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1tN65R-0002ne-Nn
 for grub-devel@gnu.org; Mon, 16 Dec 2024 03:04:17 -0500
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1tN65M-0000Ht-Pk
 for grub-devel@gnu.org; Mon, 16 Dec 2024 03:04:17 -0500
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-385eed29d17so1842185f8f.0
 for <grub-devel@gnu.org>; Mon, 16 Dec 2024 00:04:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1734336248; x=1734941048; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to; bh=f45H+oPcaVX+ivFxAGuZ2Z30pxOG+wWo51/ig/yc9ro=;
 b=XRSb+2GeKx7sy8mBmoqqNRkiTe+gd7ZkzqFhJkZYgjVTS6ISAmL2f3UJgxyIUICeIg
 SoOWCBqBdUlxV9LMAbbegsbiu1IXtE3WocqN21VCQMSXRNwfx8E2gg5eTrO1boDlMXBv
 Q0/ZDubeICfw6AvQRQQXouGHPPmXZE4ExKRdZWqEDBgMgy6lqKkQcuZyTBo30I84WUxB
 d4DYTaHx3LOp3f6GkwCP+25PVKXw14SHWT7olLrxPt7g4np1/tB9HOcQLxO0YPz8w+rY
 ipHpXo/yRoRkUhBTkHZN63cL69QhQ9+kolbBAhT33WVq1KNCTcC9hk9t/LVTf2NvUiIh
 Nl7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1734336248; x=1734941048;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=f45H+oPcaVX+ivFxAGuZ2Z30pxOG+wWo51/ig/yc9ro=;
 b=QtVPRDox4yyaBsGl0+UKak81km3wN0pk0kQi6fF1xs3OskV581ZJkgSBkl77D1k/rK
 Fa8ZDh3UzhfXS1lxF7mxQPaYMKkvxUec9ynSR+Js1/HUNJNdRnQD5MNqijmt+qk0SAzg
 FbJCJdH8V5vzPMsHweKyahBhTWkHljHpECxBzftERkDD0p3APbNy0jikgmWTvYsYIbgV
 BRnzwNPrAecgYFwi4QB8mPi4aIZdnSMN9PQOTp7wmYL3kJTqVc+pyVgpkyVcEag15SHK
 C+ViLOWU0AbiQ2usmY+07vXzohJVXm17Cp785uc6meuiHH2VxsBll1EiIYQCnCnSnH9M
 DI+A==
X-Gm-Message-State: AOJu0YzDviMV02cUO9/Zac/7AcKxl/ecT6rnzQnvOKdQtF1t63Bs6HJb
 Wg2uNpesZ/GjDI+EdgVyf72b/5hOc4QSpq6riTzd7rXi8pnDdESuxaveIdIIFYVr/liRiZtS9Bc
 FcqA=
X-Gm-Gg: ASbGncuyBMVKjuwMD3NDVNfdRMCzdfzkASbAnSaSgSaCFtXbyBtHl5R5qX/6fuSoX9E
 kyorsbqx/HCSXXs5ogwhZTVhrmJzBbWNwzaCxqVzz+zU6HnnrpFTFWlL71BOHUCfo6O6FIjirgW
 k7lHZPSej6VGHM4o2a38xbGrFRdkdy/wnmwRjftToArAe+GkjWBbYneN65wxHLT3u8n1Lps5rlC
 PYpsktzXTmNNIeAc9KfKNGVw5cIBDaXUH3Gy4K+nWAb5XfqMqdbp7DSu4r5A13LTGhSl0NhVHiU
 m6w1UgHXg+hgXSlJoTFWga7uSTgBzedhx11J41XUEg2RPDxH
X-Google-Smtp-Source: AGHT+IFJ4cgMAgLzHu/zE6Ic/4lmDlpH8Ww/B5wkncS4gQmKhp21/Rf1B066P15P35E5kpIzPfHr/g==
X-Received: by 2002:a5d:64a1:0:b0:385:f092:e16 with SMTP id
 ffacd0b85a97d-3888e0c07aemr7905694f8f.55.1734336248440; 
 Mon, 16 Dec 2024 00:04:08 -0800 (PST)
Received: from localhost
 (2001-b011-300c-1872-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:1872:7e57:58ff:fec7:948b])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-72918ac51cesm4153996b3a.39.2024.12.16.00.04.07
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 16 Dec 2024 00:04:07 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH 09/10] kern/efi/efi: Correct endianness in IPv6 device path
Date: Mon, 16 Dec 2024 16:03:38 +0800
Message-ID: <20241216080339.444308-10-mchang@suse.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <20241216080339.444308-1-mchang@suse.com>
References: <20241216080339.444308-1-mchang@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42b;
 envelope-from=mchang@suse.com; helo=mail-wr1-x42b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

U2lnbmVkLW9mZi1ieTogTWljaGFlbCBDaGFuZyA8bWNoYW5nQHN1c2UuY29tPgotLS0KIGdydWIt
Y29yZS9rZXJuL2VmaS9lZmkuYyB8IDMyICsrKysrKysrKysrKysrKystLS0tLS0tLS0tLS0tLS0t
CiAxIGZpbGUgY2hhbmdlZCwgMTYgaW5zZXJ0aW9ucygrKSwgMTYgZGVsZXRpb25zKC0pCgpkaWZm
IC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4vZWZpL2VmaS5jIGIvZ3J1Yi1jb3JlL2tlcm4vZWZpL2Vm
aS5jCmluZGV4IDI5OTdhYjcyMS4uMTIyYWRmMjY3IDEwMDY0NAotLS0gYS9ncnViLWNvcmUva2Vy
bi9lZmkvZWZpLmMKKysrIGIvZ3J1Yi1jb3JlL2tlcm4vZWZpL2VmaS5jCkBAIC03OTAsMjIgKzc5
MCwyMiBAQCBncnViX2VmaV9wcmludF9kZXZpY2VfcGF0aCAoZ3J1Yl9lZmlfZGV2aWNlX3BhdGhf
dCAqZHApCiAJCWdydWJfZWZpX2lwdjZfZGV2aWNlX3BhdGhfdCAqaXB2NgogCQkgID0gKGdydWJf
ZWZpX2lwdjZfZGV2aWNlX3BhdGhfdCAqKSBkcDsKIAkJZ3J1Yl9wcmludGYgKCIvSVB2NigleDol
eDoleDoleDoleDoleDoleDoleCwleDoleDoleDoleDoleDoleDoleDoleCwldSwldSwleCwleCki
LAotCQkJICAgICAodW5zaWduZWQpIGlwdjYtPmxvY2FsX2lwX2FkZHJlc3NbMF0sCi0JCQkgICAg
ICh1bnNpZ25lZCkgaXB2Ni0+bG9jYWxfaXBfYWRkcmVzc1sxXSwKLQkJCSAgICAgKHVuc2lnbmVk
KSBpcHY2LT5sb2NhbF9pcF9hZGRyZXNzWzJdLAotCQkJICAgICAodW5zaWduZWQpIGlwdjYtPmxv
Y2FsX2lwX2FkZHJlc3NbM10sCi0JCQkgICAgICh1bnNpZ25lZCkgaXB2Ni0+bG9jYWxfaXBfYWRk
cmVzc1s0XSwKLQkJCSAgICAgKHVuc2lnbmVkKSBpcHY2LT5sb2NhbF9pcF9hZGRyZXNzWzVdLAot
CQkJICAgICAodW5zaWduZWQpIGlwdjYtPmxvY2FsX2lwX2FkZHJlc3NbNl0sCi0JCQkgICAgICh1
bnNpZ25lZCkgaXB2Ni0+bG9jYWxfaXBfYWRkcmVzc1s3XSwKLQkJCSAgICAgKHVuc2lnbmVkKSBp
cHY2LT5yZW1vdGVfaXBfYWRkcmVzc1swXSwKLQkJCSAgICAgKHVuc2lnbmVkKSBpcHY2LT5yZW1v
dGVfaXBfYWRkcmVzc1sxXSwKLQkJCSAgICAgKHVuc2lnbmVkKSBpcHY2LT5yZW1vdGVfaXBfYWRk
cmVzc1syXSwKLQkJCSAgICAgKHVuc2lnbmVkKSBpcHY2LT5yZW1vdGVfaXBfYWRkcmVzc1szXSwK
LQkJCSAgICAgKHVuc2lnbmVkKSBpcHY2LT5yZW1vdGVfaXBfYWRkcmVzc1s0XSwKLQkJCSAgICAg
KHVuc2lnbmVkKSBpcHY2LT5yZW1vdGVfaXBfYWRkcmVzc1s1XSwKLQkJCSAgICAgKHVuc2lnbmVk
KSBpcHY2LT5yZW1vdGVfaXBfYWRkcmVzc1s2XSwKLQkJCSAgICAgKHVuc2lnbmVkKSBpcHY2LT5y
ZW1vdGVfaXBfYWRkcmVzc1s3XSwKKwkJCSAgICAgKHVuc2lnbmVkKSBncnViX2NwdV90b19iZTE2
IChpcHY2LT5sb2NhbF9pcF9hZGRyZXNzWzBdKSwKKwkJCSAgICAgKHVuc2lnbmVkKSBncnViX2Nw
dV90b19iZTE2IChpcHY2LT5sb2NhbF9pcF9hZGRyZXNzWzFdKSwKKwkJCSAgICAgKHVuc2lnbmVk
KSBncnViX2NwdV90b19iZTE2IChpcHY2LT5sb2NhbF9pcF9hZGRyZXNzWzJdKSwKKwkJCSAgICAg
KHVuc2lnbmVkKSBncnViX2NwdV90b19iZTE2IChpcHY2LT5sb2NhbF9pcF9hZGRyZXNzWzNdKSwK
KwkJCSAgICAgKHVuc2lnbmVkKSBncnViX2NwdV90b19iZTE2IChpcHY2LT5sb2NhbF9pcF9hZGRy
ZXNzWzRdKSwKKwkJCSAgICAgKHVuc2lnbmVkKSBncnViX2NwdV90b19iZTE2IChpcHY2LT5sb2Nh
bF9pcF9hZGRyZXNzWzVdKSwKKwkJCSAgICAgKHVuc2lnbmVkKSBncnViX2NwdV90b19iZTE2IChp
cHY2LT5sb2NhbF9pcF9hZGRyZXNzWzZdKSwKKwkJCSAgICAgKHVuc2lnbmVkKSBncnViX2NwdV90
b19iZTE2IChpcHY2LT5sb2NhbF9pcF9hZGRyZXNzWzddKSwKKwkJCSAgICAgKHVuc2lnbmVkKSBn
cnViX2NwdV90b19iZTE2IChpcHY2LT5yZW1vdGVfaXBfYWRkcmVzc1swXSksCisJCQkgICAgICh1
bnNpZ25lZCkgZ3J1Yl9jcHVfdG9fYmUxNiAoaXB2Ni0+cmVtb3RlX2lwX2FkZHJlc3NbMV0pLAor
CQkJICAgICAodW5zaWduZWQpIGdydWJfY3B1X3RvX2JlMTYgKGlwdjYtPnJlbW90ZV9pcF9hZGRy
ZXNzWzJdKSwKKwkJCSAgICAgKHVuc2lnbmVkKSBncnViX2NwdV90b19iZTE2IChpcHY2LT5yZW1v
dGVfaXBfYWRkcmVzc1szXSksCisJCQkgICAgICh1bnNpZ25lZCkgZ3J1Yl9jcHVfdG9fYmUxNiAo
aXB2Ni0+cmVtb3RlX2lwX2FkZHJlc3NbNF0pLAorCQkJICAgICAodW5zaWduZWQpIGdydWJfY3B1
X3RvX2JlMTYgKGlwdjYtPnJlbW90ZV9pcF9hZGRyZXNzWzVdKSwKKwkJCSAgICAgKHVuc2lnbmVk
KSBncnViX2NwdV90b19iZTE2IChpcHY2LT5yZW1vdGVfaXBfYWRkcmVzc1s2XSksCisJCQkgICAg
ICh1bnNpZ25lZCkgZ3J1Yl9jcHVfdG9fYmUxNiAoaXB2Ni0+cmVtb3RlX2lwX2FkZHJlc3NbN10p
LAogCQkJICAgICAodW5zaWduZWQpIGlwdjYtPmxvY2FsX3BvcnQsCiAJCQkgICAgICh1bnNpZ25l
ZCkgaXB2Ni0+cmVtb3RlX3BvcnQsCiAJCQkgICAgICh1bnNpZ25lZCkgaXB2Ni0+cHJvdG9jb2ws
Ci0tIAoyLjQ3LjEKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
