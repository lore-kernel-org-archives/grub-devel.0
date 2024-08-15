Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C2A09C52D7D
	for <grub-devel@archiver.kernel.org>; Thu, 15 Aug 2024 09:53:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1seX9e-0002SZ-CY; Thu, 15 Aug 2024 05:52:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1seX9E-0001I0-E4
 for grub-devel@gnu.org; Thu, 15 Aug 2024 05:52:02 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1seX9B-0000lJ-3c
 for grub-devel@gnu.org; Thu, 15 Aug 2024 05:52:00 -0400
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 959A53F196
 for <grub-devel@gnu.org>; Thu, 15 Aug 2024 09:51:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1723715502;
 bh=lj0aH7FkyG5omoAHkrhQQBoD/bouixDHuA7Ax43U3RI=;
 h=From:To:Cc:Subject:Date:Message-Id:MIME-Version;
 b=BzpD8hoxrwYZswu3PN8F8ZlGDCXRE6sHVzbxKs81KuuP15zYIXTsRuburFWkzE8cA
 pgmgyeBs0s9s1yhnLIZBibjROoPKGLFJojnzpop3/MIP66eeHxmkqG6PqlIMBNwo5M
 fmMz0pJWg1AAsH7On/dpKLOmAKJFLKJq1tUMDzqvIwY3VRoloDSNiUC/IkHda3KfuC
 +alCaf2CgHUPb1GmtEBYtsiY54Ng92dBEaqd6p5cn5AERM+NIMbhgcRGPsz07Jj6LH
 4oZNsduu+ifcESzPXHkuONten9U8TDakQQ+rw4thB6YglMsXCzME5lk1nftGWzepg2
 UZsP4rpLoqXuA==
Received: by mail-wm1-f71.google.com with SMTP id
 5b1f17b1804b1-4281ca9f4dbso4754825e9.0
 for <grub-devel@gnu.org>; Thu, 15 Aug 2024 02:51:42 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1723715502; x=1724320302;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=lj0aH7FkyG5omoAHkrhQQBoD/bouixDHuA7Ax43U3RI=;
 b=SvlgiBS8sEpPcPAVcumke1zMbZUWxYDWeBayjqtHeBBVxAanlpUdG1oiNnv4WqOvQN
 VJzS9UG9f5Mkt2hURiM9/u7ewWnkxTwdhcdmhQwPmFibMeTNumiVyZ1qxV6SmiUsg5iU
 wRWb/s7hiw2zSsxsc3FfpdUwVxc3MCC2gUL4Km2OztFn01RkaKhuRevm4m5S6t0FMpCG
 +V3ansWFROKeUX9HyDDVb5dfK+zsKML8RMquS+RUR2oqoyOIYmE3R1pTDmkE/XD8JYep
 XHR66OW00J3hEtMgihoTDMZVQJ6NfMLr0RpMLziGzIGaeLgLwaWpWiqMz0mutTELkvwI
 h6bw==
X-Gm-Message-State: AOJu0YxabAuwyU3gRD29m9W7kAmazlqBA0uza8Bwi1+dm5zMkyomjqQM
 Tile2KpIXCHTy4wJFOth2Wglg6f7ZNtQQs1+Rzzbz6XFqPnLfbPDyst9ZF8XJb8/gw3yvkatvIp
 CxhgfHSktguC9FumeNBkRYwK4Anha83HmfZUbLmCm8rDW9SiIdPddXKWyowmINBCwq7n0ZsGQ
X-Received: by 2002:a05:600c:3c9f:b0:429:d43e:dbb9 with SMTP id
 5b1f17b1804b1-429dd25f522mr38249705e9.23.1723715502101; 
 Thu, 15 Aug 2024 02:51:42 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IHdowmXjzjC7pX6nKlBLT0GP9HGvTaBwEofTeHnxaL+stejUTPbDa5Fyg9LMWXMV9yNl48TBg==
X-Received: by 2002:a05:600c:3c9f:b0:429:d43e:dbb9 with SMTP id
 5b1f17b1804b1-429dd25f522mr38249585e9.23.1723715501572; 
 Thu, 15 Aug 2024 02:51:41 -0700 (PDT)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::4668])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-429ded71ef0sm43314075e9.36.2024.08.15.02.51.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 15 Aug 2024 02:51:41 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH v5 00/10] UEFI NX support and NX Linux loader using shim
 loader protocol
Date: Thu, 15 Aug 2024 10:51:25 +0100
Message-Id: <20240815095135.185868-1-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -44
X-Spam_score: -4.5
X-Spam_bar: ----
X-Spam_report: (-4.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.135,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

VGhpcyBjb25zaXN0cyBvZjoKLSBEZXJpdmF0aXZlIG9mIEZlZG9yYSBOWCBwYXRjaGVzIHRvIG1h
a2UgR1JVQiBpdHNlbGYgd29yayB1bmRlciBOWC4KLSBKdWxpYW4gQW5kcmVzIEtsb2RlJ3MgbG9h
ZGVyIGZyYW1ld29yayBwYXRjaCAodXNlZCBpbiBEZWJpYW4gYW5kIFVidW50dSBmb3IgCnRoZSBk
b3duc3RyZWFtIGxvYWRlcikuCi0gU2hpbSBsb2FkZXIgcHJvdG9jb2wgaW50ZWdyYXRpb24gdXNp
bmcgdGhlIGFib3ZlIGxvYWRlciBmcmFtZXdvcmsuCi0gQ2hlY2sgdG8gZGlzYWxsb3cgdXNpbmcg
dGhlIGxlZ2FjeSBMaW51eCBsb2FkZXIgd2hlbiBOWCBpcyByZXF1aXJlZC4KCkp1bGlhbiBBbmRy
ZXMgS2xvZGUgKDEpOgogIGVmaTogUHJvdmlkZSB3cmFwcGVycyBmb3IgbG9hZF9pbWFnZSwgc3Rh
cnRfaW1hZ2UsIHVubG9hZF9pbWFnZQoKTWF0ZSBLdWtyaSAoNik6CiAgbW9kdWxlczogbG9hZCBt
b2R1bGUgc2VjdGlvbnMgYXQgcGFnZS1hbGlnbmVkIGFkZHJlc3NlcwogIG54OiBhZGQgbWVtb3J5
IGF0dHJpYnV0ZSBnZXQvc2V0IEFQSQogIG54OiBzZXQgcGFnZSBwZXJtaXNzaW9ucyBmb3IgbG9h
ZGVkIG1vZHVsZXMuCiAgbng6IHNldCB0aGUgbnggY29tcGF0aWJsZSBmbGFnIGluIEVGSSBHUlVC
IGltYWdlcwogIGVmaTogVXNlIHNoaW0ncyBsb2FkZXIgcHJvdG9jb2wgZm9yIEVGSSBpbWFnZSB2
ZXJpZmljYXRpb24gYW5kIGxvYWRpbmcKICBlZmk6IERpc2FsbG93IGZhbGxiYWNrIHRvIGxlZ2Fj
eSBMaW51eCBsb2FkZXIgd2hlbiBzaGltIHNheXMgTlggaXMKICAgIHJlcXVpcmVkLgoKUGV0ZXIg
Sm9uZXMgKDMpOgogIG1vZHVsZXM6IG1ha2UgLm1vZHVsZV9saWNlbnNlIHJlYWQtb25seQogIG1v
ZHVsZXM6IHN0cmlwIC5sbHZtX2FkZHJzaWcgc2VjdGlvbnMgYW5kIHNpbWlsYXIuCiAgbW9kdWxl
czogRG9uJ3QgYWxsb2NhdGUgc3BhY2UgZm9yIG5vbi1hbGxvY2FibGUgc2VjdGlvbnMuCgogZG9j
cy9ncnViLWRldi50ZXhpICAgICAgICAgICAgICAgICB8ICAgNiArLQogZ3J1Yi1jb3JlL2dlbm1v
ZC5zaC5pbiAgICAgICAgICAgICB8ICAgNSArLQogZ3J1Yi1jb3JlL2tlcm4vYXJtL2RsLmMgICAg
ICAgICAgICB8ICAxNCArKysKIGdydWItY29yZS9rZXJuL2FybTY0L2RsLmMgICAgICAgICAgfCAg
MTQgKysrCiBncnViLWNvcmUva2Vybi9kbC5jICAgICAgICAgICAgICAgIHwgMTU5ICsrKysrKysr
KysrKysrKysrKysrKysrLS0tLS0tCiBncnViLWNvcmUva2Vybi9lZmkvZWZpLmMgICAgICAgICAg
IHwgIDU3ICsrKysrKysrKysrCiBncnViLWNvcmUva2Vybi9lZmkvbW0uYyAgICAgICAgICAgIHwg
MTI3ICsrKysrKysrKysrKysrKysrKysrKysrCiBncnViLWNvcmUva2Vybi9lZmkvc2IuYyAgICAg
ICAgICAgIHwgIDYxICsrKysrKystLS0tCiBncnViLWNvcmUva2Vybi9lbXUvZnVsbC5jICAgICAg
ICAgIHwgIDE0ICsrKwogZ3J1Yi1jb3JlL2tlcm4vaTM4Ni9kbC5jICAgICAgICAgICB8ICAxNCAr
KysKIGdydWItY29yZS9rZXJuL2lhNjQvZGwuYyAgICAgICAgICAgfCAgIDkgKysKIGdydWItY29y
ZS9rZXJuL21pcHMvZGwuYyAgICAgICAgICAgfCAgIDggKysKIGdydWItY29yZS9rZXJuL3Bvd2Vy
cGMvZGwuYyAgICAgICAgfCAgIDkgKysKIGdydWItY29yZS9rZXJuL3Jpc2N2L2RsLmMgICAgICAg
ICAgfCAgMTQgKysrCiBncnViLWNvcmUva2Vybi9zcGFyYzY0L2RsLmMgICAgICAgIHwgICA5ICsr
CiBncnViLWNvcmUva2Vybi94ODZfNjQvZGwuYyAgICAgICAgIHwgIDE0ICsrKwogZ3J1Yi1jb3Jl
L2xvYWRlci9lZmkvY2hhaW5sb2FkZXIuYyB8ICAxMyArLS0KIGdydWItY29yZS9sb2FkZXIvZWZp
L2xpbnV4LmMgICAgICAgfCAgNDAgKysrLS0tLS0KIGluY2x1ZGUvZ3J1Yi9kbC5oICAgICAgICAg
ICAgICAgICAgfCAgNTIgKysrKysrKysrLQogaW5jbHVkZS9ncnViL2VmaS9hcGkuaCAgICAgICAg
ICAgICB8ICAzMiArKysrKysKIGluY2x1ZGUvZ3J1Yi9lZmkvZWZpLmggICAgICAgICAgICAgfCAg
NDIgKysrKysrKysKIGluY2x1ZGUvZ3J1Yi9lZmkvbWVtb3J5LmggICAgICAgICAgfCAgIDIgKwog
aW5jbHVkZS9ncnViL2VmaS9wZTMyLmggICAgICAgICAgICB8ICAgMiArCiBpbmNsdWRlL2dydWIv
ZWZpL3NiLmggICAgICAgICAgICAgIHwgICA1ICstCiBpbmNsdWRlL2dydWIvbW0uaCAgICAgICAg
ICAgICAgICAgIHwgIDMzICsrKysrKwogdXRpbC9ta2ltYWdlLmMgICAgICAgICAgICAgICAgICAg
ICB8ICAgMSArCiAyNiBmaWxlcyBjaGFuZ2VkLCA2NjEgaW5zZXJ0aW9ucygrKSwgOTUgZGVsZXRp
b25zKC0pCgotLSAKMi4zOS4yCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0
dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
