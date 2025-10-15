Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E45B1CCD192
	for <grub-devel@archiver.kernel.org>; Wed, 15 Oct 2025 03:02:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v8rl9-0004or-Po; Tue, 14 Oct 2025 23:01:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1v8rkz-0004nn-Q2
 for grub-devel@gnu.org; Tue, 14 Oct 2025 23:00:53 -0400
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1v8rkp-0007wK-JK
 for grub-devel@gnu.org; Tue, 14 Oct 2025 23:00:51 -0400
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-46e5980471eso32518745e9.2
 for <grub-devel@gnu.org>; Tue, 14 Oct 2025 20:00:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1760497238; x=1761102038; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Ez091kGhsWQIntyxFGFcuUiw0SiITnzODkG4ssUbikw=;
 b=EbO0nNg7HHkI45yd1OqYJzzjQZXpzGcs0h/d12q3tWThMLoohQNEJGy/6aWj8xROLA
 vnAyqWLCKPZyXWbOkkd4N2TCh762ORN19TwOGFUgzmpANOL80Xs2+H5zo8ARRurn1n5S
 2RRA+THNDLDkgzW2AKjXW4k2HqK7rwUmhNIN6vJ+B+i7/Ap5/oaR8wHShVaAOr6vVcjj
 ftECmG7WVezeO5kIzbpaCoZDdo3nvMxZ4sOYB2FxqvUIp24p67103BgcXXXg+Tas4kT0
 5cC+VFn3/cDEfzErvZwfuZIQiIpSkYY6vms5kX8CqgwXoGtbHE9EmBpncRYCewl5emHJ
 7PZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1760497238; x=1761102038;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=Ez091kGhsWQIntyxFGFcuUiw0SiITnzODkG4ssUbikw=;
 b=SnuHOA5KrfafwOUjUYzKHSOaPvHuGMx1dS03f7PugyAo2wrEPwjlGI8kNsQ4a87YQF
 +LnHerH9eo5UbVRxrZXAyZHKUoNv/dVIxloVhLrA6YjgjjYWkbAsJhLjwtY6JTxbV7yS
 cbEx3Qk1Ukv7N7tuKgIYlGKG8brdOJw8R0aM/wCk6n4dyfp7fAdO9m/pu5hIsVPzhiEc
 uUphN4nJninLOYtvjbH6XfVEBH1WJQTMnT7W75CGL0v0WtuqnQMKtKzJZaSvNka6Gq7i
 1GGgsBqZNmLawxM3uTT5qxht1O3ATQhLcvh+ykwMIn0/tjtxCqzxAY/0/R0+xtTYO86Z
 qgNg==
X-Gm-Message-State: AOJu0YxI/hp5kDYQY8JwUhpYu8lKhUIuI7TeCsYBdTUYmVwNyaINyPWQ
 EvfvoxGEAAow1so1zEPDaxLt2wIuCt/t+uxMhsuc/x5E8jy1z8B0dH5h2fCdTisY9Ds5+KQV/YS
 OsJxt
X-Gm-Gg: ASbGncs1U+T4Bsxpui/pzjWNpjwWaS3iDBkgCPMmhMFS+G1SYGQaJTqBjQY9R9OZWG6
 /r18DWRo93Su+4X0mjXHSoboKaZN28AQu+n2Ed+FFBrNrXoSy7OJJTkPYEu+7ETXWSCgG6J5Kpn
 Jjw4g1BGBgcbb/EufzwQ3E7/JR7wItZTHkawqV+2V8ck9t/6RtPwpkx5irg5qCD54z1zZwd9c7p
 NAcyf5/Ss3nAjD60NZmVz7rqvY9PBaCbT7IpT2nUqBaLcTyd2Nte25vJSpOfZ5QC565lVYqtdea
 L82TmcXzmy4hpqookfcDLr65b+PIZSwByscDnuBVYGn/DO1tGuM4wMMW0e8sDhImXIw730ejQv6
 gGE99o9G/YuOhHByOPiE2Y2tTZbd6Wajyqtcrs1+kHEVmJ+fe4u5BCH/y0pO1xZEXGP2rrqA=
X-Google-Smtp-Source: AGHT+IHzEtkIOIHOIsgSkFV4FvWQRJGruP5h0WGayg0+MQ+ylBVDclEvuRfJoowake1N411m/1OyRA==
X-Received: by 2002:a05:6000:2303:b0:3ec:db87:e8fa with SMTP id
 ffacd0b85a97d-4266726da65mr17905263f8f.26.1760497238000; 
 Tue, 14 Oct 2025 20:00:38 -0700 (PDT)
Received: from localhost (111-240-155-173.dynamic-ip.hinet.net.
 [111.240.155.173]) by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-29034e18557sm179541125ad.39.2025.10.14.20.00.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 14 Oct 2025 20:00:37 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v5 02/13] crypto: Update crypto.h for libgcrypt KDF functions
Date: Wed, 15 Oct 2025 11:00:17 +0800
Message-ID: <20251015030028.22451-3-glin@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251015030028.22451-1-glin@suse.com>
References: <20251015030028.22451-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::32a;
 envelope-from=glin@suse.com; helo=mail-wm1-x32a.google.com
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

VGhpcyBjb21taXQgaW50cm9kdWNlcyB0aGUgbmVjZXNzYXJ5IGNoYW5nZXMgdG8gY3J5cHRvLmgg
aW4gcHJlcGFydGlvbgpmb3IgaW1wbGVtZW50aW5nIEFyZ29uMiBzdXBwb3J0IHZpYSB0aGUgZ2Vu
ZXJpYyBLREYgZnVuY3Rpb25zCignX2djcnlfa2RmXyonKS4KCi0gQWRkaW5nIG5ldyBHUEcgZXJy
b3IgdHlwZXMgcmVxdWlyZWQgYnkga2RmLmMKLSBEZWNsYXJpbmcgX2djcnlfZGlnZXN0X3NwZWNf
Ymxha2UyYl81MTIgdG8gZW5hYmxlIEJMQUtFMmItNTEyIGRpZ2VzdAogIGNhbGN1bGF0aW9ucwot
IERlZmluaW5nIHRoZSBnY3J5cHQgS0RGIGFsZ29yaXRobSBJRHMgZm9yIEFyZ29uMgotIEFkZGlu
ZyB0aGUgcHJvdG90eXBlcyBvZiAnX2djcnlfa2RmXyonIGZ1bmN0aW9ucwoKU2lnbmVkLW9mZi1i
eTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+ClJldmlld2VkLWJ5OiBWbGFkaW1pciBTZXJiaW5l
bmtvIDxwaGNvZGVyQGdtYWlsLmNvbT4KUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVs
LmtpcGVyQG9yYWNsZS5jb20+Ci0tLQogaW5jbHVkZS9ncnViL2NyeXB0by5oIHwgNDAgKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKwogMSBmaWxlIGNoYW5nZWQsIDQwIGlu
c2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvY3J5cHRvLmggYi9pbmNsdWRl
L2dydWIvY3J5cHRvLmgKaW5kZXggZTRlMmJkMWE3Li42NzU4YmFlOWEgMTAwNjQ0Ci0tLSBhL2lu
Y2x1ZGUvZ3J1Yi9jcnlwdG8uaAorKysgYi9pbmNsdWRlL2dydWIvY3J5cHRvLmgKQEAgLTM0LDYg
KzM0LDcgQEAgdHlwZWRlZiBlbnVtCiAgICAgR1BHX0VSUl9CQURfTVBJLAogICAgIEdQR19FUlJf
QkFEX1NFQ0tFWSwKICAgICBHUEdfRVJSX0JBRF9TSUdOQVRVUkUsCisgICAgR1BHX0VSUl9DQU5D
RUxFRCwKICAgICBHUEdfRVJSX0NJUEhFUl9BTEdPLAogICAgIEdQR19FUlJfQ09ORkxJQ1QsCiAg
ICAgR1BHX0VSUl9ERUNSWVBUX0ZBSUxFRCwKQEAgLTQ4LDYgKzQ5LDcgQEAgdHlwZWRlZiBlbnVt
CiAgICAgR1BHX0VSUl9JTlZfT1AsCiAgICAgR1BHX0VSUl9JTlZfU0VYUCwKICAgICBHUEdfRVJS
X0lOVl9WQUxVRSwKKyAgICBHUEdfRVJSX01BQ19BTEdPLAogICAgIEdQR19FUlJfTUlTU0lOR19W
QUxVRSwKICAgICBHUEdfRVJSX05PX0VOQ1JZUFRJT05fU0NIRU1FLAogICAgIEdQR19FUlJfTk9f
T0JKLApAQCAtNTksNyArNjEsOSBAQCB0eXBlZGVmIGVudW0KICAgICBHUEdfRVJSX1BVQktFWV9B
TEdPLAogICAgIEdQR19FUlJfU0VMRlRFU1RfRkFJTEVELAogICAgIEdQR19FUlJfVE9PX1NIT1JU
LAorICAgIEdQR19FUlJfVU5LTk9XTl9BTEdPUklUSE0sCiAgICAgR1BHX0VSUl9VTlNVUFBPUlRF
RCwKKyAgICBHUEdfRVJSX1VOU1VQUE9SVEVEX0FMR09SSVRITSwKICAgICBHUEdfRVJSX1dFQUtf
S0VZLAogICAgIEdQR19FUlJfV1JPTkdfS0VZX1VTQUdFLAogICAgIEdQR19FUlJfV1JPTkdfUFVC
S0VZX0FMR08sCkBAIC01MjEsNiArNTI1LDcgQEAgZXh0ZXJuIGdjcnlfbWRfc3BlY190IF9nY3J5
X2RpZ2VzdF9zcGVjX3NoYTI1NjsKIGV4dGVybiBnY3J5X21kX3NwZWNfdCBfZ2NyeV9kaWdlc3Rf
c3BlY19zaGEzODQ7CiBleHRlcm4gZ2NyeV9tZF9zcGVjX3QgX2djcnlfZGlnZXN0X3NwZWNfc2hh
NTEyOwogZXh0ZXJuIGdjcnlfbWRfc3BlY190IF9nY3J5X2RpZ2VzdF9zcGVjX2NyYzMyOworZXh0
ZXJuIGdjcnlfbWRfc3BlY190IF9nY3J5X2RpZ2VzdF9zcGVjX2JsYWtlMmJfNTEyOwogZXh0ZXJu
IGdjcnlfY2lwaGVyX3NwZWNfdCBfZ2NyeV9jaXBoZXJfc3BlY19hZXM7CiAjZGVmaW5lIEdSVUJf
TURfTUQ1ICgoY29uc3QgZ2NyeV9tZF9zcGVjX3QgKikgJl9nY3J5X2RpZ2VzdF9zcGVjX21kNSkK
ICNkZWZpbmUgR1JVQl9NRF9TSEExICgoY29uc3QgZ2NyeV9tZF9zcGVjX3QgKikgJl9nY3J5X2Rp
Z2VzdF9zcGVjX3NoYTEpCkBAIC01MjksNiArNTM0LDQxIEBAIGV4dGVybiBnY3J5X2NpcGhlcl9z
cGVjX3QgX2djcnlfY2lwaGVyX3NwZWNfYWVzOwogI2RlZmluZSBHUlVCX01EX0NSQzMyICgoY29u
c3QgZ2NyeV9tZF9zcGVjX3QgKikgJl9nY3J5X2RpZ2VzdF9zcGVjX2NyYzMyKQogI2RlZmluZSBH
UlVCX0NJUEhFUl9BRVMgKChjb25zdCBnY3J5X2NpcGhlcl9zcGVjX3QgKikgJl9nY3J5X2NpcGhl
cl9zcGVjX2FlcykKIAorLyogQWxnb3JpdGhtIElEcyBmb3IgdGhlIEtERnMuICAqLworZW51bSBn
cnViX2djcnlfa2RmX2FsZ29zCisgIHsKKyAgICBHUlVCX0dDUllfS0RGX05PTkUgPSAwLAorICAg
IEdSVUJfR0NSWV9LREZfQVJHT04yID0gNjQsCisgIH07CisKK2VudW0gZ3J1Yl9nY3J5X2tkZl9z
dWJhbGdvX2FyZ29uMgorICB7CisgICAgR1JVQl9HQ1JZX0tERl9BUkdPTjJEICA9IDAsCisgICAg
R1JVQl9HQ1JZX0tERl9BUkdPTjJJICA9IDEsCisgICAgR1JVQl9HQ1JZX0tERl9BUkdPTjJJRCA9
IDIKKyAgfTsKKwordHlwZWRlZiBzdHJ1Y3QgZ2NyeV9rZGZfaGFuZGxlICpnY3J5X2tkZl9oZF90
Oworc3RydWN0IGdjcnlfa2RmX2hhbmRsZTsKK3N0cnVjdCBnY3J5X2tkZl90aHJlYWRfb3BzOwor
CitncGdfZXJyX2NvZGVfdAorX2djcnlfa2RmX29wZW4gKGdjcnlfa2RmX2hkX3QgKmhkLCBpbnQg
YWxnbywgaW50IHN1YmFsZ28sCisgICAgICAgICAgICAgICAgY29uc3QgdW5zaWduZWQgbG9uZyAq
cGFyYW0sIHVuc2lnbmVkIGludCBwYXJhbWxlbiwKKyAgICAgICAgICAgICAgICBjb25zdCB2b2lk
ICppbnB1dCwgZ3J1Yl9zaXplX3QgaW5wdXRsZW4sCisgICAgICAgICAgICAgICAgY29uc3Qgdm9p
ZCAqc2FsdCwgZ3J1Yl9zaXplX3Qgc2FsdGxlbiwKKyAgICAgICAgICAgICAgICBjb25zdCB2b2lk
ICprZXksIGdydWJfc2l6ZV90IGtleWxlbiwKKyAgICAgICAgICAgICAgICBjb25zdCB2b2lkICph
ZCwgZ3J1Yl9zaXplX3QgYWRsZW4pOworCitncGdfZXJyX2NvZGVfdAorX2djcnlfa2RmX2NvbXB1
dGUgKGdjcnlfa2RmX2hkX3QgaCwgY29uc3Qgc3RydWN0IGdjcnlfa2RmX3RocmVhZF9vcHMgKm9w
cyk7CisKK2dwZ19lcnJfY29kZV90CitfZ2NyeV9rZGZfZmluYWwgKGdjcnlfa2RmX2hkX3QgaCwg
Z3J1Yl9zaXplX3QgcmVzdWx0bGVuLCB2b2lkICpyZXN1bHQpOworCit2b2lkCitfZ2NyeV9rZGZf
Y2xvc2UgKGdjcnlfa2RmX2hkX3QgaCk7CisKIC8qIEltcGxlbWVudCBQS0NTIzUgUEJLREYyIGFz
IHBlciBSRkMgMjg5OC4gIFRoZSBQUkYgdG8gdXNlIGlzIEhNQUMgdmFyaWFudAogICAgb2YgZGln
ZXN0IHN1cHBsaWVkIGJ5IE1ELiAgSW5wdXRzIGFyZSB0aGUgcGFzc3dvcmQgUCBvZiBsZW5ndGgg
UExFTiwKICAgIHRoZSBzYWx0IFMgb2YgbGVuZ3RoIFNMRU4sIHRoZSBpdGVyYXRpb24gY291bnRl
ciBDICg+IDApLCBhbmQgdGhlCi0tIAoyLjUxLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVs
QGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAo=
