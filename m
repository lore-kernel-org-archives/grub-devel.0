Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5C65CCA0FFE
	for <grub-devel@archiver.kernel.org>; Tue,  2 Sep 2025 07:20:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1utLHj-0001ZA-RC; Tue, 02 Sep 2025 03:18:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1utLHi-0001Xq-9N
 for grub-devel@gnu.org; Tue, 02 Sep 2025 03:18:30 -0400
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1utLHf-0005QH-Ds
 for grub-devel@gnu.org; Tue, 02 Sep 2025 03:18:29 -0400
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-3d44d734cabso1548311f8f.3
 for <grub-devel@gnu.org>; Tue, 02 Sep 2025 00:18:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1756797505; x=1757402305; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=x5dts+Ni5amATKmnyEFmnWDk6ZvkzkiYxoWroqs6CIw=;
 b=IHldVF/xaG39ZFkno31ql7CGXrkUxjRyztNXVq+8WbompG7lagIxeooiK26ht1FWdB
 uUIh+EY3u3dHEq7oi2sV81maZgEqNj5nI1UZl8i9eQa8GMaLxVOHRQF5yALzvTskdirf
 GxrtiMb5NxGlHFEIfKfQ9oHuszY4MDzlL7/XXCyhs6dsPQ6d1xs6579ZVRZXIOYs/xtm
 De9gMjuAsLuEURT2X8HkefK0oj2GGoThmX61Cyq+OQDF67Fcpc2i3pCQ7JZCYYbLvd8V
 AQrPh4/feGemoECaQ2XSB+nLYFzHn6DeDAvIESLMaDufe15zlgYOZUxiZBDEYnFOEvsX
 x/Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756797505; x=1757402305;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=x5dts+Ni5amATKmnyEFmnWDk6ZvkzkiYxoWroqs6CIw=;
 b=jEX6wlca+SaOYGXC8oFyp1BDEFxcGKdBHCbR+pUT31YOI5tCj1hYpx8mvwGJ72+r4B
 nCiU+tJA0CJJkuEtHqWohUmBXpzKTfR2EvJ0GXeAmqjgbKXppTbdElwuPnA721hGvNLV
 Rmw+oSnQc12kTTDoicD+yF2zQ9qAhoueJB6/Xzbf1w3fQsCV2P52rN594RE4z0lgItBE
 DpLacAnpQg5xNgeNg3wfvXpE12FVu36z96ovpPg9peJnUi3RFt/X412ZjOm5N0vTCw2S
 32nEKqD53MuS2e5zCTE+7ge2BFV1K8IyPsgcU+7G/g5xFZ5rwo+ntfcgHr1tBPeCQr08
 nHAw==
X-Gm-Message-State: AOJu0YwEmmpJIa4Zv0X9XRd0DL/+j9uVyMGAjizDOoYVQCs+ExTXzG2F
 5Gc3YywkvEjWMTTdbWcYXGz39zMI2KIbtmAhZbqt0bVWhqm2z7Box+FBDLl110pujD1uaez9IXd
 TuPkI
X-Gm-Gg: ASbGncuy8MaZY0Yubilpu3QihR2L6jnA8gvWn2AEZxg7qx87hYmTd+i0cK61rT41xNk
 Djrpv6wTQZqkbCttwVKDl7EmFHnptrAcRdrfSMPuFhjfFR/NYbBqcLVMr+2qGRDkwnScy7t1Nx7
 kXmGcyi8WStkERJLE/s2MBg1BrUu8OYeIKoZ5ZguLkjmblmdWTIjlw1oHhb7lUaUZ5R0nickoFi
 xTQWDEmPfTJJx3x3/dkwzY+9DTA4JFMybOD9wh7s16gm748E0Mg/ObQ2XCNXhDoz2vWb/+496YP
 Tv5L1RsO6cU9d9SZxypxL7yHEhyf95VNEMFIGHVWdBQOAa4pmsDLxZXmhWxor9xNlrqLijHCQwA
 J4xJUCVrEi0aXyAQaZtDBguO2touuWLOuv9CoFOu1DbZNH4gr6wg8cS1Zq+ldEF0=
X-Google-Smtp-Source: AGHT+IEwC63fqdPMQb3VqcZJfYuGGbbQIzkz775o3WfDbl1kKF/KxTms4jMrXz/U0r+wb59vaFNpPQ==
X-Received: by 2002:a05:6000:2082:b0:3db:2567:6c2e with SMTP id
 ffacd0b85a97d-3db2567777bmr286187f8f.63.1756797505442; 
 Tue, 02 Sep 2025 00:18:25 -0700 (PDT)
Received: from localhost (111-240-149-209.dynamic-ip.hinet.net.
 [111.240.149.209]) by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-249066d9b41sm121153195ad.137.2025.09.02.00.18.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 02 Sep 2025 00:18:25 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v4 06/13] libgcrypt/kdf: Fix 64-bit modulus on 32-bit platforms
Date: Tue,  2 Sep 2025 15:17:58 +0800
Message-ID: <20250902071805.2584-7-glin@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20250902071805.2584-1-glin@suse.com>
References: <20250902071805.2584-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42e;
 envelope-from=glin@suse.com; helo=mail-wr1-x42e.google.com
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

VXNlIGdydWJfZGl2bW9kNjQoKSBmb3IgdGhlIDY0LWJpdCBtb2R1bHVzIHRvIHByZXZlbnQgY3Jl
YXRpb24gb2YKc3BlY2lhbCBkaXZpc2lvbiBjYWxscyBzdWNoIGFzIF9fdW1vZGRpMygpIGFuZCBf
X2FlYWJpX3VsZGl2bW9kKCkgb24KMzItYml0IHBsYXRmb3Jtcy4KClNpZ25lZC1vZmYtYnk6IEdh
cnkgTGluIDxnbGluQHN1c2UuY29tPgotLS0KIGNvbmYvTWFrZWZpbGUuZXh0cmEtZGlzdCAgICAg
ICAgICAgICAgICAgICAgICB8ICAxICsKIC4uLi8xMi1rZGYtdXNlLWdydWJfZGl2bW9kNjQucGF0
Y2ggICAgICAgICAgICB8IDc5ICsrKysrKysrKysrKysrKysrKysKIDIgZmlsZXMgY2hhbmdlZCwg
ODAgaW5zZXJ0aW9ucygrKQogY3JlYXRlIG1vZGUgMTAwNjQ0IGdydWItY29yZS9saWIvbGliZ2Ny
eXB0LXBhdGNoZXMvMTIta2RmLXVzZS1ncnViX2Rpdm1vZDY0LnBhdGNoCgpkaWZmIC0tZ2l0IGEv
Y29uZi9NYWtlZmlsZS5leHRyYS1kaXN0IGIvY29uZi9NYWtlZmlsZS5leHRyYS1kaXN0CmluZGV4
IGFiZDQyMjdlNy4uNWQ5ZmY5MWU5IDEwMDY0NAotLS0gYS9jb25mL01ha2VmaWxlLmV4dHJhLWRp
c3QKKysrIGIvY29uZi9NYWtlZmlsZS5leHRyYS1kaXN0CkBAIC00Niw2ICs0Niw3IEBAIEVYVFJB
X0RJU1QgKz0gZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8wOF9zZXhwX2xlYWsucGF0
Y2gKIEVYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8wOS1ibGFr
ZTJiLWhhc2gtYnVmZmVycy5wYXRjaAogRVhUUkFfRElTVCArPSBncnViLWNvcmUvbGliL2xpYmdj
cnlwdC1wYXRjaGVzLzEwLWtkZi11c2UtR1BHLWVycnMucGF0Y2gKIEVYVFJBX0RJU1QgKz0gZ3J1
Yi1jb3JlL2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8xMS1rZGYtcmVtb3ZlLXVuc3VwcG9ydGVkLWtk
ZnMucGF0Y2gKK0VYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8x
Mi1rZGYtdXNlLWdydWJfZGl2bW9kNjQucGF0Y2gKIAogRVhUUkFfRElTVCArPSBncnViLWNvcmUv
bGliL2xpYnRhc24xLXBhdGNoZXMvMDAwMS1saWJ0YXNuMS1kaXNhYmxlLWNvZGUtbm90LW5lZWRl
ZC1pbi1ncnViLnBhdGNoCiBFWFRSQV9ESVNUICs9IGdydWItY29yZS9saWIvbGlidGFzbjEtcGF0
Y2hlcy8wMDAyLWxpYnRhc24xLXJlcGxhY2Utc3RyY2F0LXdpdGgtc3RyY3B5LWluLV9hc24xX3N0
cl9jYXQucGF0Y2gKZGlmZiAtLWdpdCBhL2dydWItY29yZS9saWIvbGliZ2NyeXB0LXBhdGNoZXMv
MTIta2RmLXVzZS1ncnViX2Rpdm1vZDY0LnBhdGNoIGIvZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQt
cGF0Y2hlcy8xMi1rZGYtdXNlLWdydWJfZGl2bW9kNjQucGF0Y2gKbmV3IGZpbGUgbW9kZSAxMDA2
NDQKaW5kZXggMDAwMDAwMDAwLi42NDQ0ODVlYmYKLS0tIC9kZXYvbnVsbAorKysgYi9ncnViLWNv
cmUvbGliL2xpYmdjcnlwdC1wYXRjaGVzLzEyLWtkZi11c2UtZ3J1Yl9kaXZtb2Q2NC5wYXRjaApA
QCAtMCwwICsxLDc5IEBACitGcm9tIDk5MGE1ZjdkZjA3NjIwMGFhMDMxYjFiY2RlNmJjNGIxM2Q0
ZjE5OGUgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCitGcm9tOiBHYXJ5IExpbiA8Z2xpbkBzdXNl
LmNvbT4KK0RhdGU6IE1vbiwgMjUgQXVnIDIwMjUgMTY6MDE6NDUgKzA4MDAKK1N1YmplY3Q6IFtQ
QVRDSCA0LzRdIGxpYmdjcnlwdC9rZGY6IEZpeCA2NC1iaXQgbW9kdWx1cyBvbiAzMi1iaXQgcGxh
dGZvcm1zCisKK1VzZSBncnViX2Rpdm1vZDY0KCkgZm9yIHRoZSA2NC1iaXQgbW9kdWx1cyB0byBw
cmV2ZW50IGNyZWF0aW9uIG9mCitzcGVjaWFsIGRpdmlzaW9uIGNhbGxzIHN1Y2ggYXMgX191bW9k
ZGkzKCkgYW5kIF9fYWVhYmlfdWxkaXZtb2QoKSBvbgorMzItYml0IHBsYXRmb3Jtcy4KKworU2ln
bmVkLW9mZi1ieTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+CistLS0KKyBncnViLWNvcmUvbGli
L2xpYmdjcnlwdC1ncnViL2NpcGhlci9rZGYuYyB8IDE2ICsrKysrKysrKysrKy0tLS0KKyAxIGZp
bGUgY2hhbmdlZCwgMTIgaW5zZXJ0aW9ucygrKSwgNCBkZWxldGlvbnMoLSkKKworZGlmZiAtLWdp
dCBhL2dydWItY29yZS9saWIvbGliZ2NyeXB0LWdydWIvY2lwaGVyL2tkZi5jIGIvZ3J1Yi1jb3Jl
L2xpYi9saWJnY3J5cHQtZ3J1Yi9jaXBoZXIva2RmLmMKK2luZGV4IGM1MWE3MGVmZi4uZjRiYjUx
ODA5IDEwMDY0NAorLS0tIGEvZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtZ3J1Yi9jaXBoZXIva2Rm
LmMKKysrKyBiL2dydWItY29yZS9saWIvbGliZ2NyeXB0LWdydWIvY2lwaGVyL2tkZi5jCitAQCAt
Mzc1LDYgKzM3NSw3IEBAIGluZGV4X2FscGhhIChhcmdvbjJfY3R4X3QgYSwgY29uc3Qgc3RydWN0
IGFyZ29uMl90aHJlYWRfZGF0YSAqdCwKKyAgIHUzMiByZWZlcmVuY2VfYXJlYV9zaXplOworICAg
dTY0IHJlbGF0aXZlX3Bvc2l0aW9uOworICAgdTMyIHN0YXJ0X3Bvc2l0aW9uOworKyAgdTY0IHJl
bWFpbmRlcjsKKyAKKyAgIGlmICh0LT5wYXNzID09IDApCisgICAgIHsKK0BAIC00MTEsNyArNDEy
LDggQEAgaW5kZXhfYWxwaGEgKGFyZ29uMl9jdHhfdCBhLCBjb25zdCBzdHJ1Y3QgYXJnb24yX3Ro
cmVhZF9kYXRhICp0LAorICAgICAgID8gMAorICAgICAgIDogKHQtPnNsaWNlICsgMSkgKiBhLT5z
ZWdtZW50X2xlbmd0aDsKKyAKKy0gIHJldHVybiAoc3RhcnRfcG9zaXRpb24gKyByZWxhdGl2ZV9w
b3NpdGlvbikgJSBhLT5sYW5lX2xlbmd0aDsKKysgIGdydWJfZGl2bW9kNjQgKHN0YXJ0X3Bvc2l0
aW9uICsgcmVsYXRpdmVfcG9zaXRpb24sIGEtPmxhbmVfbGVuZ3RoLCAmcmVtYWluZGVyKTsKKysg
IHJldHVybiByZW1haW5kZXI7CisgfQorIAorIHN0YXRpYyB2b2lkCitAQCAtNDI1LDYgKzQyNyw3
IEBAIGFyZ29uMl9jb21wdXRlX3NlZ21lbnQgKHZvaWQgKnByaXYpCisgICB1NjQgaW5wdXRfYmxv
Y2tbMTAyNC9zaXplb2YgKHU2NCldOworICAgdTY0IGFkZHJlc3NfYmxvY2tbMTAyNC9zaXplb2Yg
KHU2NCldOworICAgdTY0ICpyYW5kb21fYmxvY2sgPSBOVUxMOworKyAgdTY0IHJlbWFpbmRlcjsK
KyAKKyAgIGlmIChhLT5oYXNoX3R5cGUgPT0gR0NSWV9LREZfQVJHT04ySQorICAgICAgIHx8IChh
LT5oYXNoX3R5cGUgPT0gR0NSWV9LREZfQVJHT04ySUQgJiYgdC0+cGFzcyA9PSAwICYmIHQtPnNs
aWNlIDwgMikpCitAQCAtNDQ5LDcgKzQ1Miw4IEBAIGFyZ29uMl9jb21wdXRlX3NlZ21lbnQgKHZv
aWQgKnByaXYpCisgICAgIGkgPSAwOworIAorICAgY3Vycl9vZmZzZXQgPSB0LT5sYW5lICogYS0+
bGFuZV9sZW5ndGggKyB0LT5zbGljZSAqIGEtPnNlZ21lbnRfbGVuZ3RoICsgaTsKKy0gIGlmICgo
Y3Vycl9vZmZzZXQgJSBhLT5sYW5lX2xlbmd0aCkpCisrICBncnViX2Rpdm1vZDY0IChjdXJyX29m
ZnNldCwgYS0+bGFuZV9sZW5ndGgsICZyZW1haW5kZXIpOworKyAgaWYgKHJlbWFpbmRlcikKKyAg
ICAgcHJldl9vZmZzZXQgPSBjdXJyX29mZnNldCAtIDE7CisgICBlbHNlCisgICAgIHByZXZfb2Zm
c2V0ID0gY3Vycl9vZmZzZXQgKyBhLT5sYW5lX2xlbmd0aCAtIDE7CitAQCAtNDU5LDcgKzQ2Myw4
IEBAIGFyZ29uMl9jb21wdXRlX3NlZ21lbnQgKHZvaWQgKnByaXYpCisgICAgICAgdTY0ICpyZWZf
YmxvY2ssICpjdXJyX2Jsb2NrOworICAgICAgIHU2NCByYW5kNjQ7CisgCistICAgICAgaWYgKChj
dXJyX29mZnNldCAlIGEtPmxhbmVfbGVuZ3RoKSA9PSAxKQorKyAgICAgIGdydWJfZGl2bW9kNjQg
KGN1cnJfb2Zmc2V0LCBhLT5sYW5lX2xlbmd0aCwgJnJlbWFpbmRlcik7CisrICAgICAgaWYgKHJl
bWFpbmRlciA9PSAxKQorICAgICAgICAgcHJldl9vZmZzZXQgPSBjdXJyX29mZnNldCAtIDE7Cisg
CisgICAgICAgaWYgKHJhbmRvbV9ibG9jaykKK0BAIC00NzUsNyArNDgwLDEwIEBAIGFyZ29uMl9j
b21wdXRlX3NlZ21lbnQgKHZvaWQgKnByaXYpCisgICAgICAgaWYgKHQtPnBhc3MgPT0gMCAmJiB0
LT5zbGljZSA9PSAwKQorICAgICAgICAgcmVmX2xhbmUgPSB0LT5sYW5lOworICAgICAgIGVsc2UK
Ky0gICAgICAgIHJlZl9sYW5lID0gKHJhbmQ2NCA+PiAzMikgJSBhLT5sYW5lczsKKysJeworKwkg
IGdydWJfZGl2bW9kNjQgKHJhbmQ2NCA+PiAzMiwgYS0+bGFuZXMsICZyZW1haW5kZXIpOworKwkg
IHJlZl9sYW5lID0gcmVtYWluZGVyOworKwl9CisgCisgICAgICAgcmVmX2luZGV4ID0gaW5kZXhf
YWxwaGEgKGEsIHQsIGksIChyYW5kNjQgJiAweGZmZmZmZmZmKSwKKyAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgcmVmX2xhbmUgPT0gdC0+bGFuZSk7CistLSAKKzIuNTEuMAorCi0tIAoy
LjUxLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
