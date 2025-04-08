Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 04078C3600C
	for <grub-devel@archiver.kernel.org>; Tue,  8 Apr 2025 13:18:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u28qD-0005Mf-W1; Tue, 08 Apr 2025 09:18:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u28py-0005Hw-Bg
 for grub-devel@gnu.org; Tue, 08 Apr 2025 09:17:59 -0400
Received: from mail-lf1-x133.google.com ([2a00:1450:4864:20::133])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u28pt-0007qs-Ov
 for grub-devel@gnu.org; Tue, 08 Apr 2025 09:17:58 -0400
Received: by mail-lf1-x133.google.com with SMTP id
 2adb3069b0e04-5493b5bc6e8so6928938e87.2
 for <grub-devel@gnu.org>; Tue, 08 Apr 2025 06:17:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1744118270; x=1744723070; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Xq7ZYiJHeDA93eF2ZUIL+8/z5/2vO9wg0XGu+EhIuqU=;
 b=Q999ATTt07/11Aev7PtngjhYtKMoKa2+cHD8rhr2/AlK+z89yRRlWl4C7pTi5y7KZJ
 XoRXk8lzkfTXfDJjEdPDIFMzeetOoDM9zOSjQbKBWDdhLLDex+8D/6pf/SObheeUHPCX
 kUeZG11wtug4GfBtNDS2gS6pZN6aAkpWAJ/wU08cA7cfdbI5b8E6fhtI096sAhFZQrHi
 fJgUocWEWqIAim2p2BpWuat+m4YAJwTTcYrJPvV+rO1u6O7PndqtvfDfYxQRcLIFJS+k
 Nvf9cRHaokuv7ItdwkffbkvXspkUQi0ra30GUvRymbBK0w6w0RLFW+sgJIDxTY09R32l
 VUTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744118270; x=1744723070;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=Xq7ZYiJHeDA93eF2ZUIL+8/z5/2vO9wg0XGu+EhIuqU=;
 b=BdQam0sw7nQ3hQ66jWt4pZ4ZCucvpDUobppPOovZpE4Y9tROBSHBRwn3mLlCC+jVxq
 XTcPxU7kNBahQOvH38uQJIEFaZSHtF5SeuoDB8AIxy35/VY4P5qMzBzEwiJzLrKLNUvh
 dLLeKEJ7pbp38n3cSr7rVUmAaROFyToWMQqATijRyqM9RNjXDWKfj6Fafga3HotKJafP
 z8bzYOlEgraQtn4EShdTcCapdpOGaJLw5ax7npgtSoX0pvK8xJXGY7V4E9aCZ0tlu57E
 tzrVbifvbyr0kFX+iAXz3zY+779MpB4oAE4j+Eiyf3pjYWInTreg0GEyHJZ80lBRHo4c
 0T1w==
X-Gm-Message-State: AOJu0Yz2I7AO0HrEN5luiUusnaGwvAb56oyyAtqtjeuaoiQOMeVW/rbf
 1AK17qKAv0hdX2MGtSWb75DKA9Y18BfKkg0Y7H26alPNXTQ17DHkUcw8H5Vr
X-Gm-Gg: ASbGncs5zFfyM4f4yA3DVMkbMi/cyo/Dtenjb2cfjrZ3oSUOEiTuaVPvgfqdJR9MdY5
 8H25s+GAXcOlsNf4Ap4HKI8k4qABPIt63zXY0MkIB0NAU4YFcFltuF4hvaVTuGxMiPzSbbgubGN
 kNXziqKVHXOUJ4FzsFszvVuwNyQdETPAS/iEFJQap5xHo+pHYytx9y9YAYDcwodOn5HNeN1kcxS
 F0jl+Lg0mSwiTrLKFIECSL0A5xMtJS3Rxrl5fbwjJZ7DCJm8YHNozoPQwJoovHYpOAQyR3tpzM7
 PPaIBV6otCrZcvOuJLtw/XW0XM7RYpQcHJm7XhKM3x2uhm1xhr+g/O+UBRHntgVMKv7ppA==
X-Google-Smtp-Source: AGHT+IE5lZN0MWZjr4t56hsXpgD+PG5LeBk3vgSt844UYCsn5Dd0zIv5MU07cTvNKsy8jDr28meLXA==
X-Received: by 2002:a05:651c:312c:b0:308:eabd:2996 with SMTP id
 38308e7fff4ca-30f0be05e4emr41892421fa.5.1744118269514; 
 Tue, 08 Apr 2025 06:17:49 -0700 (PDT)
Received: from localhost (vds2213055.my-ihor.ru. [94.142.141.192])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-30f031ce793sm19074161fa.107.2025.04.08.06.17.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Apr 2025 06:17:49 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v9 08/11] Remove now unneeded gcrypt compilation flag
Date: Tue,  8 Apr 2025 16:13:13 +0300
Message-ID: <20250408131720.3294860-9-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250408131720.3294860-1-phcoder@gmail.com>
References: <20250408131720.3294860-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::133;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x133.google.com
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
