Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 11D13D59F6F
	for <grub-devel@archiver.kernel.org>; Sat, 13 Dec 2025 06:22:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vUJ14-0006fl-VX; Sat, 13 Dec 2025 01:22:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1vUGPK-0001PU-On
 for grub-devel@gnu.org; Fri, 12 Dec 2025 22:34:58 -0500
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1vUGPI-0000Ye-3T
 for grub-devel@gnu.org; Fri, 12 Dec 2025 22:34:58 -0500
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 2D6233F520
 for <grub-devel@gnu.org>; Sat, 13 Dec 2025 03:34:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1765596892;
 bh=24gW0dlBK1boqfbs0XXQSEwSDx8BtLtOKCkfu5xAmVI=;
 h=From:To:Cc:Subject:Date:Message-ID:MIME-Version;
 b=IZ/J3eCm2jVFS/UQgW6d0bWz3T5uJ6Hj7ayXWx2poHhsYV857EIKnTjjeC58tsrkN
 LTtptstVsdwH2ReTeX17msuJ5Od6W7hCaMeoLR3L96HkFtw0k8Su+Bch5DhB1QU/JF
 sAVydvkxnbCunfw/k6HkZvB2feZNoe3nKkibaZD9H7sA63iN3LcfoP/wBB1kFEwRUB
 cBFP380KeF9qzWtC3jYTpkdxqsNR2pSjOuuVCRizYxANz1vbRSRVR7JeshMTqkpWL2
 xrTWagkwNDLl/ILxS8XqKtIHU52ZICRf1Lxfuuq0JfQeJt8qmniDhrwszqctzW2+hm
 bClx1KazGA/NLUF81CDF7saaZiMCJ3ren/CkxGurPWrAtPE8E7BDlYsfnTeglHWB9G
 ymnzrBG/7Ogpp/TYGoFEyWCoRNse1MGecBdw+D1CMm3x/HUDGXP2FQEN9nu0uXnh0e
 2n5QBheGbysmo9Y5qXtRBcZh0e8V0E+kfB1jWsnjsseDy8Qi2pJQ+RiCvwpwRgWpQ8
 iL9unCRfZ+evLTir6uc6tkcP+JJzMYfwrHT22Irns0c+/QstTS316llPPyhJBgg7Vz
 0gjJcxzCD1DxGhyaK4ka3WjAaYbslEvAa/aJpcMuYXrpCDNeheo3zw6B55Qbk1B72E
 cVCZAerN6DSssMECZE0oT6js=
Received: by mail-wm1-f69.google.com with SMTP id
 5b1f17b1804b1-477bf8c1413so10545445e9.1
 for <grub-devel@gnu.org>; Fri, 12 Dec 2025 19:34:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1765596891; x=1766201691;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=24gW0dlBK1boqfbs0XXQSEwSDx8BtLtOKCkfu5xAmVI=;
 b=sxWjWnnUXdAqUgdu2L24LT8C8Nou9RsoUMTcOJd7Gf4sx2YxfwYNL4jvKBDqD3ABHj
 IConPsTTPJvYwoiWo7xJxkG6CXJyreBtyiBjH9Ap59nxmQjxxAXsfdTHsG+ira7cnirG
 ChE9SMfZGjOqfBLpKUnOQINVYnFtk5DSsxFLKsfKL3XDgm0sOOC7ZgWQga2uZpSXEsnQ
 MWDkKhNZfqPDm9GuUY3hwqm3o+WOj6shVTlQEhPM5qTD0aW61N0jB+s6+U6LJF+b0VjA
 ES07riz8vpgHF5ubnkEXA04Fo5HIbvlN5jLQjmZR4qhwVjVoZL5Zdyxy6lextctStk1L
 E+nw==
X-Gm-Message-State: AOJu0YwSbP0qRu8c9UwBZfn54/Yh9hv2Qzx9+Kr+pHypTW0EMMnrAmpf
 1DhDsG1/mvjVzyEczVc16oX821Qn8vNnvQnMxME7h6Z2VVWxJ1LwiWWvQ1lDJj9sGjcemlLigSn
 VCYA028ImekA7L8LzEcex1B11k9cVqa9l5O+EPfXylOb6Lk9KfpT0Hf+THfq1ljXY3sxP
X-Gm-Gg: AY/fxX6MoApRjFxXIB9A+isjj1UVbgEiAbb4j6+On0uUEMVVqewjLXmxmxa3UFxFnaq
 VCyiJgzk3VLpCAJDCYMQH1ZWGvTvCHwdm2pl+lw/oP2+HHExUv1JbqGmEajnrVnxkma9qxsdvzD
 KP0cwxJGjbhgu7Cz8kkBLsMjZ4BLXjiW/hx4KEqUmcjAEtdwNNHsIKnDcXXl0CGCsBFb/3oSe6V
 MDqaiiEbf3Pz7r9LvDqMEHGX9GBJjRaZmJ1uQHKxxMKMD6UtHgHXEkG41paM3BDRq2lHXH73UCM
 5wD6GD9jxFELjja18Rb6ocbPw2Sdk4yJJhnVDxGN7Jftk9VtmMdsnJPyb/015ioXJBU/CxSOX70
 kjg9otRgRcHIbMTvoPoEun2FvMiUHPdmKQi2J2vls/HAemxSYBxLCjA0FkT8KPOULQtPMFnVNae
 aD
X-Received: by 2002:a05:600c:46cb:b0:477:7a78:3016 with SMTP id
 5b1f17b1804b1-47a8f8a7f0fmr42011115e9.8.1765596891638; 
 Fri, 12 Dec 2025 19:34:51 -0800 (PST)
X-Google-Smtp-Source: AGHT+IH8LZECICTYiAt8W/0tjQJaR6BMiHRNB7nIJcOIezGPHpWsCo7jChNIdOS9QHQ0rHh6X/fE/w==
X-Received: by 2002:a05:600c:46cb:b0:477:7a78:3016 with SMTP id
 5b1f17b1804b1-47a8f8a7f0fmr42010985e9.8.1765596891302; 
 Fri, 12 Dec 2025 19:34:51 -0800 (PST)
Received: from workstation5 (ip-005-147-080-091.um06.pools.vodafone-ip.de.
 [5.147.80.91]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-47a8f4f2e8esm63106465e9.9.2025.12.12.19.34.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 12 Dec 2025 19:34:50 -0800 (PST)
To: Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH 1/1] commands/efi/lsefisystab: MEMORY_ATTRIBUTES_TABLE,
 TCG2_FINAL_EVENTS
Date: Sat, 13 Dec 2025 04:33:52 +0100
Message-ID: <20251213033352.190971-1-heinrich.schuchardt@canonical.com>
X-Mailer: git-send-email 2.51.0
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=heinrich.schuchardt@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sat, 13 Dec 2025 01:22:04 -0500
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
From: Heinrich Schuchardt via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>,
 GRUB development <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

TGV0IHRoZSBsc2VmaXN5c3RhYiBjb21tYW5kIHJlY29nbml6ZSB0aGUgZm9sbG93aW5nIHRhYmxl
IEdVSURzOgoKKiBFRklfTUVNT1JZX0FUVFJJQlVURVNfVEFCTEVfR1VJRAoqIEVGSV9UQ0cyX0ZJ
TkFMX0VWRU5UU19UQUJMRV9HVUlECgpTaWduZWQtb2ZmLWJ5OiBIZWlucmljaCBTY2h1Y2hhcmR0
IDxoZWlucmljaC5zY2h1Y2hhcmR0QGNhbm9uaWNhbC5jb20+Ci0tLQogZ3J1Yi1jb3JlL2NvbW1h
bmRzL2VmaS9sc2VmaXN5c3RhYi5jIHwgIDIgKysKIGluY2x1ZGUvZ3J1Yi9lZmkvYXBpLmggICAg
ICAgICAgICAgICB8IDEwICsrKysrKysrKysKIDIgZmlsZXMgY2hhbmdlZCwgMTIgaW5zZXJ0aW9u
cygrKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy9lZmkvbHNlZmlzeXN0YWIuYyBi
L2dydWItY29yZS9jb21tYW5kcy9lZmkvbHNlZmlzeXN0YWIuYwppbmRleCBmZmIyNGZjM2IuLjAx
NWQzNmZlMCAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS9sc2VmaXN5c3RhYi5j
CisrKyBiL2dydWItY29yZS9jb21tYW5kcy9lZmkvbHNlZmlzeXN0YWIuYwpAQCAtNDcsNiArNDcs
NyBAQCBzdGF0aWMgY29uc3Qgc3RydWN0IGd1aWRfbWFwcGluZyBndWlkX21hcHBpbmdzW10gPQog
ICAgIHsgR1JVQl9FRklfSE9CX0xJU1RfR1VJRCwgIkhPQiBMSVNUIn0sCiAgICAgeyBHUlVCX0VG
SV9JTUFHRV9TRUNVUklUWV9EQVRBQkFTRV9HVUlELCAiSU1BR0UgRVhFQ1VUSU9OIElORk9STUFU
SU9OIn0sCiAgICAgeyBHUlVCX0VGSV9MWk1BX0NVU1RPTV9ERUNPTVBSRVNTX0dVSUQsICJMWk1B
IENVU1RPTSBERUNPTVBSRVNTIn0sCisgICAgeyBHUlVCX0VGSV9NRU1PUllfQVRUUklCVVRFU19U
QUJMRV9HVUlELCAiTUVNT1JZIEFUVFJJQlVURVMgVEFCTEUifSwKICAgICB7IEdSVUJfRUZJX01F
TU9SWV9UWVBFX0lORk9STUFUSU9OX0dVSUQsICJNRU1PUlkgVFlQRSBJTkZPIn0sCiAgICAgeyBH
UlVCX0VGSV9NUFNfVEFCTEVfR1VJRCwgIk1QUyJ9LAogICAgIHsgR1JVQl9FRklfUlRfUFJPUEVS
VElFU19UQUJMRV9HVUlELCAiUlQgUFJPUEVSVElFUyJ9LApAQCAtNTQsNiArNTUsNyBAQCBzdGF0
aWMgY29uc3Qgc3RydWN0IGd1aWRfbWFwcGluZyBndWlkX21hcHBpbmdzW10gPQogICAgIHsgR1JV
Ql9FRklfU01CSU9TX1RBQkxFX0dVSUQsICJTTUJJT1MifSwKICAgICB7IEdSVUJfRUZJX1NNQklP
UzNfVEFCTEVfR1VJRCwgIlNNQklPUzMifSwKICAgICB7IEdSVUJfRUZJX1NZU1RFTV9SRVNPVVJD
RV9UQUJMRV9HVUlELCAiU1lTVEVNIFJFU09VUkNFIFRBQkxFIn0sCisgICAgeyBHUlVCX0VGSV9U
Q0cyX0ZJTkFMX0VWRU5UU19UQUJMRV9HVUlELCAiVENHMiBGSU5BTCBFVkVOVFMgVEFCTEUifSwK
ICAgICB7IEdSVUJfRUZJX1RJQU5PX0NVU1RPTV9ERUNPTVBSRVNTX0dVSUQsICJUSUFOTyBDVVNU
T00gREVDT01QUkVTUyJ9LAogICAgIHsgR1JVQl9FRklfVFNDX0ZSRVFVRU5DWV9HVUlELCAiVFND
IEZSRVFVRU5DWSJ9LAogICB9OwpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL2VmaS9hcGkuaCBi
L2luY2x1ZGUvZ3J1Yi9lZmkvYXBpLmgKaW5kZXggOWFlOTA4NzI5Li5mN2U5YzQ2YTUgMTAwNjQ0
Ci0tLSBhL2luY2x1ZGUvZ3J1Yi9lZmkvYXBpLmgKKysrIGIvaW5jbHVkZS9ncnViL2VmaS9hcGku
aApAQCAtMzg5LDYgKzM4OSwxNiBAQAogICAgIHsgMHhhMSwgMHg5MiwgMHhiZiwgMHgxZCwgMHg1
NywgMHhkMCwgMHhiMSwgMHg4OSB9IFwKICAgfQogCisjZGVmaW5lIEdSVUJfRUZJX01FTU9SWV9B
VFRSSUJVVEVTX1RBQkxFX0dVSUQgXAorICB7IDB4ZGNmYTkxMWQsIDB4MjZlYiwgMHg0NjlmLCBc
CisgICAgeyAweGEyLCAweDIwLCAweDM4LCAweGI3LCAweGRjLCAweDQ2LCAweDEyLCAweDIwIH0g
XAorICB9CisKKyNkZWZpbmUgR1JVQl9FRklfVENHMl9GSU5BTF9FVkVOVFNfVEFCTEVfR1VJRCBc
CisgIHsgMHgxZTJlZDA5NiwgMHgzMGUyLCAweDQyNTQsIFwKKyAgICB7IDB4YmQsIDB4ODksIDB4
ODYsIDB4M2IsIDB4YmUsIDB4ZjgsIDB4MjMsIDB4MjUgfSBcCisgIH0KKwogc3RydWN0IGdydWJf
ZWZpX3NhbF9zeXN0ZW1fdGFibGUKIHsKICAgZ3J1Yl91aW50MzJfdCBzaWduYXR1cmU7Ci0tIAoy
LjUxLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
