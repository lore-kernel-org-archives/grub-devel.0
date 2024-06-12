Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1E3A5C27C53
	for <grub-devel@archiver.kernel.org>; Wed, 12 Jun 2024 15:57:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sHQLl-0000iq-3a; Wed, 12 Jun 2024 11:57:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sHQLi-0000dA-RJ
 for grub-devel@gnu.org; Wed, 12 Jun 2024 11:57:22 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sHQLg-0000HW-Tq
 for grub-devel@gnu.org; Wed, 12 Jun 2024 11:57:22 -0400
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 65BF13F2A1
 for <grub-devel@gnu.org>; Wed, 12 Jun 2024 15:57:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1718207836;
 bh=2R8O3cJUc5/RZ/8NqfEa705D/Ti3BkcXvCcmL51hXGY=;
 h=From:To:Cc:Subject:Date:Message-Id:MIME-Version;
 b=wQcJJzibNaYBa8ZqzpjCQz212la5VShIYyUwSQD+AdDpugimiIRHHpvrXNmSu/lZl
 j2XliIqo01G7DysULr8yV8pYMDFL68HQ4PYom52rpavSa4r7F1DlfYi++SwlvhxEMV
 u59EzhbPhFbk/O7OsNyIUNTC+bqgogI7Spi4jI7Kr43ueY9SSbfws4/VwxpV5+Avih
 LurGft4a9NSOTYarSV01Zo++xl6MFP4znoXzL6Z0K2Q6qCkJ2xDTL7pSp+YLfXmKk+
 njrG20669AZQCh5PUVTvf8WVBIy5NJGkdn0XN8FrRCyBcfOOHQrXahPzH5kWi3bsuH
 BrBr/IDE7G9lw==
Received: by mail-wm1-f72.google.com with SMTP id
 5b1f17b1804b1-4215b0b1c11so195575e9.3
 for <grub-devel@gnu.org>; Wed, 12 Jun 2024 08:57:16 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1718207836; x=1718812636;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=2R8O3cJUc5/RZ/8NqfEa705D/Ti3BkcXvCcmL51hXGY=;
 b=ZJ33m74bN03cBfBGCrTjVxLGLQvnqZ/9qK6/yFw2OR7+H3mIW8arU5e95ETpkwu5MD
 fzxfRDh+OXmzd97odEzk92DOetM1TVMezDdqyQ6L7Y6wZ37KpVL1KB/q5WXbQMDBHOTZ
 ep0jGhIWHssR6FJw6vC/Nuvuek9rtLwP4SAFAd50XbLQyc/1IdoYiCEB37fBmHPZO2lF
 Gf846sVPTv3HHOOlzy2ZOjbocWs+/qQIs10CNxOdXNkT/qFxStvVe5EqH7urxZgQ+vgU
 9OpDPdrq9i9mUEoho12OC74zwn5x4FQ/+b8m7i3BsblWg4eCMNyE/Gr23b2dBXbZyba1
 RteA==
X-Gm-Message-State: AOJu0YyHfyG2AnsAhx6oxG1kxe9/OStDgVudmYpXefFCBYU79lXnHVpH
 NWJ2LBs2IID0ybcd2BsoRBW2LYcAhRWcYVxLkTAHrIPx3mNMTvgLgVZFm6S2fCzcr7dZdmA5JH5
 UY7LvYi/WIhUVp8/FmMdhlIl0yjLlEGaA7mTEy0DtcO6qH983kQ7JGK1qhh+3wlFKzrsWHHKa
X-Received: by 2002:a05:600c:a46:b0:422:683b:df2a with SMTP id
 5b1f17b1804b1-422862acc15mr21962335e9.13.1718207836062; 
 Wed, 12 Jun 2024 08:57:16 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IGlS0DnNw920Hkv3tXRLFu2szA0YnvbbyVC+dR5Z2OAkT8dGzGr8ZsA1DUJlGzTzTY+dW++Gg==
X-Received: by 2002:a05:600c:a46:b0:422:683b:df2a with SMTP id
 5b1f17b1804b1-422862acc15mr21962165e9.13.1718207835677; 
 Wed, 12 Jun 2024 08:57:15 -0700 (PDT)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::4668])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-35f116540d5sm12640063f8f.15.2024.06.12.08.57.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 12 Jun 2024 08:57:15 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH v4 00/10] UEFI NX support and NX Linux loader using shim
 loader protocol
Date: Wed, 12 Jun 2024 16:57:03 +0100
Message-Id: <20240612155713.2195958-1-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -45
X-Spam_score: -4.6
X-Spam_bar: ----
X-Spam_report: (-4.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.143,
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

Q3VycmVudGx5IHRoZSBwYXRjaHNldCBjb25zaXN0cyBvZjoKLSBSZXdvcmtlZCBGZWRvcmEgTlgg
cGF0Y2hlcyB0byBtYWtlIEdSVUIgaXRzZWxmIHdvcmsgdW5kZXIgTlguCi0gSnVsaWFuIEFuZHJl
cyBLbG9kZSdzIGxvYWRlciBmcmFtZXdvcmsgcGF0Y2ggKHVzZWQgaW4gRGViaWFuIGFuZCBVYnVu
dHUgZm9yIAp0aGUgZG93bnN0cmVhbSBsb2FkZXIpLgotIEltcGxlbWVudGVkIHNoaW0gbG9hZGVy
IHByb3RvY29sIHN1cHBvcnQgdXNpbmcgdGhlIGFib3ZlIGxvYWRlciBmcmFtZXdvcmsuCi0gQWRk
ZWQgcGF0Y2ggdG8gZGlzYWxsb3cgdXNpbmcgdGhlIGxlZ2FjeSBMaW51eCBsb2FkZXIgd2hlbiBO
WCBpcyByZXF1aXJlZC4KCkZ1dHVyZSB3b3JrOgotIEltcGxlbWVudCBOWCBpbiBub24tTGludXgg
bG9hZGVycyB3aGVyZSBhcHBsaWNhYmxlLgogIChOb3RlIHRoYXQgdGhpcyBpcyBub24tY3J0aXRp
Y2FsIGZvciBzZWN1cml0eSwgYXMgbm9uLVVFRkkvTGludXggbG9hZGVycyBhcmUgCmRpc2FibGVk
CiAgIGJ5IFNCIGxvY2tkb3duLCBidXQgd291bGQgYmUgbmljZSB0byBhdm9pZCBjcmFzaGVzIGZv
ciB1bnN1c3BlY3RpbmcgdXNlcnMgb24gCmZ1dHVyZQogICBoYXJkd2FyZSkuCgpKdWxpYW4gQW5k
cmVzIEtsb2RlICgxKToKICBlZmk6IFByb3ZpZGUgd3JhcHBlcnMgZm9yIGxvYWRfaW1hZ2UsIHN0
YXJ0X2ltYWdlLCB1bmxvYWRfaW1hZ2UKCk1hdGUgS3VrcmkgKDYpOgogIG1vZHVsZXM6IGxvYWQg
bW9kdWxlIHNlY3Rpb25zIGF0IHBhZ2UtYWxpZ25lZCBhZGRyZXNzZXMKICBueDogYWRkIG1lbW9y
eSBhdHRyaWJ1dGUgZ2V0L3NldCBBUEkKICBueDogc2V0IHBhZ2UgcGVybWlzc2lvbnMgZm9yIGxv
YWRlZCBtb2R1bGVzLgogIG54OiBzZXQgdGhlIG54IGNvbXBhdGlibGUgZmxhZyBpbiBFRkkgZ3J1
YiBpbWFnZXMKICBlZmk6IFVzZSBzaGltJ3MgbG9hZGVyIHByb3RvY29sIGZvciBFRkkgaW1hZ2Ug
dmVyaWZpY2F0aW9uIGFuZCBsb2FkaW5nCiAgZWZpOiBEaXNhbGxvdyBmYWxsYmFjayB0byBsZWdh
Y3kgTGludXggbG9hZGVyIHdoZW4gc2hpbSBzYXlzIE5YIGlzCiAgICByZXF1aXJlZC4KClBldGVy
IEpvbmVzICgzKToKICBtb2R1bGVzOiBtYWtlIC5tb2R1bGVfbGljZW5zZSByZWFkLW9ubHkKICBt
b2R1bGVzOiBzdHJpcCAubGx2bV9hZGRyc2lnIHNlY3Rpb25zIGFuZCBzaW1pbGFyLgogIG1vZHVs
ZXM6IERvbid0IGFsbG9jYXRlIHNwYWNlIGZvciBub24tYWxsb2NhYmxlIHNlY3Rpb25zLgoKIGRv
Y3MvZ3J1Yi1kZXYudGV4aSAgICAgICAgICAgICAgICAgfCAgIDYgKy0KIGdydWItY29yZS9nZW5t
b2Quc2guaW4gICAgICAgICAgICAgfCAgIDUgKy0KIGdydWItY29yZS9rZXJuL2FybS9kbC5jICAg
ICAgICAgICAgfCAgMTMgKysrCiBncnViLWNvcmUva2Vybi9hcm02NC9kbC5jICAgICAgICAgIHwg
IDEzICsrKwogZ3J1Yi1jb3JlL2tlcm4vZGwuYyAgICAgICAgICAgICAgICB8IDE2MCArKysrKysr
KysrKysrKysrKysrKysrKy0tLS0tLQogZ3J1Yi1jb3JlL2tlcm4vZWZpL2VmaS5jICAgICAgICAg
ICB8ICA1NyArKysrKysrKysrCiBncnViLWNvcmUva2Vybi9lZmkvbW0uYyAgICAgICAgICAgIHwg
MTI3ICsrKysrKysrKysrKysrKysrKysrKysrCiBncnViLWNvcmUva2Vybi9lZmkvc2IuYyAgICAg
ICAgICAgIHwgIDYxICsrKysrKystLS0tCiBncnViLWNvcmUva2Vybi9lbXUvZnVsbC5jICAgICAg
ICAgIHwgIDEzICsrKwogZ3J1Yi1jb3JlL2tlcm4vaTM4Ni9kbC5jICAgICAgICAgICB8ICAxMyAr
KysKIGdydWItY29yZS9rZXJuL2lhNjQvZGwuYyAgICAgICAgICAgfCAgIDkgKysKIGdydWItY29y
ZS9rZXJuL21pcHMvZGwuYyAgICAgICAgICAgfCAgIDggKysKIGdydWItY29yZS9rZXJuL3Bvd2Vy
cGMvZGwuYyAgICAgICAgfCAgIDkgKysKIGdydWItY29yZS9rZXJuL3Jpc2N2L2RsLmMgICAgICAg
ICAgfCAgMTMgKysrCiBncnViLWNvcmUva2Vybi9zcGFyYzY0L2RsLmMgICAgICAgIHwgICA5ICsr
CiBncnViLWNvcmUva2Vybi94ODZfNjQvZGwuYyAgICAgICAgIHwgIDEzICsrKwogZ3J1Yi1jb3Jl
L2xvYWRlci9lZmkvY2hhaW5sb2FkZXIuYyB8ICAxMyArLS0KIGdydWItY29yZS9sb2FkZXIvZWZp
L2xpbnV4LmMgICAgICAgfCAgNDAgKysrLS0tLS0KIGluY2x1ZGUvZ3J1Yi9kbC5oICAgICAgICAg
ICAgICAgICAgfCAgNTAgKysrKysrKystCiBpbmNsdWRlL2dydWIvZWZpL2FwaS5oICAgICAgICAg
ICAgIHwgIDMyICsrKysrKwogaW5jbHVkZS9ncnViL2VmaS9lZmkuaCAgICAgICAgICAgICB8ICA0
MiArKysrKysrKwogaW5jbHVkZS9ncnViL2VmaS9wZTMyLmggICAgICAgICAgICB8ICAgMiArCiBp
bmNsdWRlL2dydWIvZWZpL3NiLmggICAgICAgICAgICAgIHwgICA1ICstCiBpbmNsdWRlL2dydWIv
bW0uaCAgICAgICAgICAgICAgICAgIHwgIDMzICsrKysrKwogdXRpbC9ta2ltYWdlLmMgICAgICAg
ICAgICAgICAgICAgICB8ICAgMSArCiAyNSBmaWxlcyBjaGFuZ2VkLCA2NTIgaW5zZXJ0aW9ucygr
KSwgOTUgZGVsZXRpb25zKC0pCgotLSAKMi4zOS4yCgoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
