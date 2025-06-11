Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EA67CC677C4
	for <grub-devel@archiver.kernel.org>; Wed, 11 Jun 2025 03:16:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uPBwc-0007cN-6g; Tue, 10 Jun 2025 23:16:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uPBwW-0007bl-35
 for grub-devel@gnu.org; Tue, 10 Jun 2025 23:16:00 -0400
Received: from mail-io1-xd29.google.com ([2607:f8b0:4864:20::d29])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uPBwU-0002Qu-7b
 for grub-devel@gnu.org; Tue, 10 Jun 2025 23:15:59 -0400
Received: by mail-io1-xd29.google.com with SMTP id
 ca18e2360f4ac-86d013c5e79so542041939f.0
 for <grub-devel@gnu.org>; Tue, 10 Jun 2025 20:15:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1749611756; x=1750216556; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=DljmBSy1uLtWlVCHKCmw8awf7HRwKCX+UpxL1U6lbyk=;
 b=NnvB1dwaeLcozI8wB+NMk/mOgl7j6zY0h/K84yQGIly1hC+rurZTqB0i7quj0jBi2G
 AyB9qwA47+dN9vVf4zDqTI6sLYRc3MpsgKq49l6fNP4+pTmgs8mt9s1x3MxeuEyCpJYO
 7koBMpfDTT1902eBLxdkO8ZfJzbpomp8W13sWvUm3Gp1oYuC2GlvKhh6FxLzzPjMbkaR
 2ibhZRSE4ZgPDNhrXlEKn9ZagS3jUOEaRJC48oqnJT53e4+70oBAyrAZtKoWV632c+G0
 wrUXYPZuxM6KvKWhSgbfD/dANWN4laQsarAMtz/EDKoiLD6SQrmHb0MiPf0npK1nIs5q
 yPVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1749611756; x=1750216556;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=DljmBSy1uLtWlVCHKCmw8awf7HRwKCX+UpxL1U6lbyk=;
 b=PgyL2WIBDGhy+l2S+tCboTwG9r6C/BTGd1Dt55nh4gOS7BX5Vh0BKNDBROjd5JKcsy
 UJSIuX0Lh34Sp+SuwxTWzGDYL/xfPLf3ZFwGC9V29q3XMA0sUyXSvNahtyxVp586ljE2
 JtC0ByffF/3RNwv/DXx8eJwC/JwoGYLjIZU6wuzPMSL6/HWQ6qKouJY8ena3SnQjlGjr
 kZuBREWojDebAoVysJXfULCNryp/1SS6DU19Xm9EBY+HphvDYkDcpIKszpHbAD20PPcT
 GgCchI3Zt0itcERK/mDSHjx5A6yEK6mDVelGppjGDvzHv5cS3RJZttOnqCiw9sx7MCh1
 sheg==
X-Gm-Message-State: AOJu0YzaubK3MWsnMcMOkm4ssm2/cTgiRGLJoNW/c35E8JBc2NsTeyM8
 uxR1K+dzgJ7Yd8lGsu9U2MpAXpX8WpExjZ4rQtzbEcT31EZur/3KcH2OlGXzV/Sr
X-Gm-Gg: ASbGnctPTqxM8fChQtulstXeQ6rvNqxp0zNbGRbJqMk3s2ydEiZagu2m+t76XWBrwLp
 DXMkZI/IS3EBSnPKS5AV3mu02DVXCx1CSjwQt0uOBYz5yZMvNDFGttZhf9xteNJlTfPfnD4Ml7y
 9or9GB5BoIem4x+QDBzWA5OVKODh0u3xeENa/KvVL3BsJcusXv7jwaiiGbiDU+9/tNJyG12wl7t
 I+zXsZx9imFs8oSMKWAtZOVDYegxd6NAgvsbABS/Crwz2M/ryeezkRdHpahoEM54BYCr5RqX8Gr
 0z5fA+7HISXLHNLd7YD1xOAZmjw5mvuHVxk/XiVqtXhb/J2gLBHAMG6yx7TNvxf/CV9q2+383u+
 j89PltgvK54Wm411cI+cVVVeSRBzX5xseXBydomC4V6a4RpP1cO4qb6B1eQq3Nw==
X-Google-Smtp-Source: AGHT+IGdWiIY1hYVVItKbD42jrbg8YUmGUS/EQx01XORFeLvjgucYs9TNPLzpg+ZaYUCbr4rM8biew==
X-Received: by 2002:a05:6602:4a0b:b0:875:a617:af93 with SMTP id
 ca18e2360f4ac-875bcbffddbmr166497239f.2.1749611756499; 
 Tue, 10 Jun 2025 20:15:56 -0700 (PDT)
Received: from localhost.localdomain
 (204-144-197-247.cgn.imoncommunications.net. [204.144.197.247])
 by smtp.gmail.com with ESMTPSA id
 ca18e2360f4ac-875bc696063sm19648839f.32.2025.06.10.20.15.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 10 Jun 2025 20:15:55 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, floppym@gentoo.org,
 Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH 1/2] build: remove extra_deps.lst from EXTRA_DIST
Date: Tue, 10 Jun 2025 22:15:45 -0500
Message-Id: <20250611031546.450792-2-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20250611031546.450792-1-adhamilt@gmail.com>
References: <20250611031546.450792-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::d29;
 envelope-from=adhamilt@gmail.com; helo=mail-io1-xd29.google.com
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

VGhpcyBmaWxlIGlzIGF1dG8tZ2VuZXJhdGVkIGJhc2VkIG9uIHRoZSBzZWxlY3RlZCBwbGF0Zm9y
bSBhbmQgc2hvdWxkCm5vdCBiZSBpbmNsdWRlZCBpbiB0aGUgc291cmNlIHRhcmJhbGwuCgpGaXhl
czogNjc0NDg0MGIgKGJ1aWxkOiBUcmFjayBleHBsaWNpdCBtb2R1bGUgZGVwZW5kZW5jaWVzIGlu
IE1ha2VmaWxlLmNvcmUuZGVmKQpTaWduZWQtb2ZmLWJ5OiBNaWtlIEdpbGJlcnQgPGZsb3BweW1A
Z2VudG9vLm9yZz4KU2lnbmVkLW9mZi1ieTogQW5kcmV3IEhhbWlsdG9uIDxhZGhhbWlsdEBnbWFp
bC5jb20+Ci0tLQogY29uZi9NYWtlZmlsZS5leHRyYS1kaXN0IHwgMSAtCiAxIGZpbGUgY2hhbmdl
ZCwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2NvbmYvTWFrZWZpbGUuZXh0cmEtZGlzdCBi
L2NvbmYvTWFrZWZpbGUuZXh0cmEtZGlzdAppbmRleCBkOWUyYjhjYzcuLjVlNzEyNmY5OCAxMDA2
NDQKLS0tIGEvY29uZi9NYWtlZmlsZS5leHRyYS1kaXN0CisrKyBiL2NvbmYvTWFrZWZpbGUuZXh0
cmEtZGlzdApAQCAtMjEsNyArMjEsNiBAQCBFWFRSQV9ESVNUICs9IGNvbmYvaTM4Ni1jeWd3aW4t
aW1nLWxkLnNjCiBFWFRSQV9ESVNUICs9IGdydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZgogRVhU
UkFfRElTVCArPSBncnViLWNvcmUvTWFrZWZpbGUuZ2NyeS5kZWYKIAotRVhUUkFfRElTVCArPSBn
cnViLWNvcmUvZXh0cmFfZGVwcy5sc3QKIEVYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL2dlbm1vZGRl
cC5hd2sKIEVYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL2dlbm1vZC5zaC5pbgogRVhUUkFfRElTVCAr
PSBncnViLWNvcmUvZ2Vuc3ltaW5mby5zaC5pbgotLSAKMi4zOS41CgoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QK
R3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2dydWItZGV2ZWwK
