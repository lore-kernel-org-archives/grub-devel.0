Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CE873C36010
	for <grub-devel@archiver.kernel.org>; Tue,  1 Apr 2025 13:00:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tzbDo-0002Vh-Uz; Tue, 01 Apr 2025 09:00:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1tzbDU-0002S3-HS
 for grub-devel@gnu.org; Tue, 01 Apr 2025 08:59:45 -0400
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1tzbDS-0007DJ-QS
 for grub-devel@gnu.org; Tue, 01 Apr 2025 08:59:44 -0400
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-43ce70f9afbso57441615e9.0
 for <grub-devel@gnu.org>; Tue, 01 Apr 2025 05:59:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1743512380; x=1744117180; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=FCumkd/ba4nf2XbvFc7ZqzrOkxtv12/joEpsQsLz8Zg=;
 b=U84C7zVbLbuFrKMaJjDCaq7xMOwjpfOq6qJDZbU4FjyQl+Q+2lv6L5qvcZAVwWHRmJ
 TW61IFTN6AI13OnBB3AHi672dVxr5TEPjs7KyjFCWmVzWcQ4OaKmSvYtDUbZd11FSaAE
 r5MaRnbX475UNwrVE/xLejLl0qkC97hVX9EFyGQ73IpxmqJESKlux0tzR8HAX1erL6nO
 S2TPNQ9NFxlb3QHOzpNi29mLX7fNQLMxfd/R7UyVHhDWUpGEEDna3rsn50Y/7Yr+sb9E
 TYIts/CR9inQOkzicFzzKrZ9D3uMiRKmYgrGBn2LkBLXhbiCA5Sg6D7Opdja6Ec3/FQZ
 +jpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1743512380; x=1744117180;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=FCumkd/ba4nf2XbvFc7ZqzrOkxtv12/joEpsQsLz8Zg=;
 b=s/BcYmuIvLamiYrUXqx/X/KQbZvW0t2d60JATma3GOWrEYC+Wutu/zx/mem7SK+IBu
 FFn+S65aRVLQeYnezJw6tjc8oT7AEGL7JmTbbIqKCwu6QsTnvGU6nL+I5J/8VubhhWQA
 uRp+A/ZQBsQEucjeFbTT+CuH8vy9we43ONkBnCBFJeWwwzap8+8LPt31zv8xpZ2CUfxw
 +0VzigqBaw3ql29s1W2GnNLXK5lJNTVt42juHz3vtwKfpjt3y0fnXITyAvrp4idntLRj
 2GTGBoi4AMX2fWZf2sCyb1tubhu0P6ofaA2ZaN98kqJzUgrpJveftt1yn0ySrtNQe1tF
 +cVA==
X-Gm-Message-State: AOJu0Ywl0nCa3hoDAExbi0bqecC68AoxGiHzqOChflE0vRJAel5DEI48
 90qy4LVaatrAklVPM5N6/jrXqEMu8g6lb8Qc8cNyF55Ik8H4xj0nQ8r0deUz
X-Gm-Gg: ASbGnctqSANMai4BrWscIDHRRXmt033jBzG6rNZOzq7fX9wXIdF9YTNjql2l3j0ibwe
 /4j1EOiuhOTk4WKvAvATlnjbyShkvhAaYImrhITiv+Yt9YJh/KU4xuE6SN1LZJcBhuiGfTeDHYt
 gsO1tliavvKj02tuFTS9dEvwV5Nf6t/QMuAFViS28U0pCNw4P5dI/eTmrNSnUzYfdfXnJgM7WXg
 vxeKTpbVlmvTN0ZKE8evL6xmCSX2zlDADbU1bYdTEQMMSTYOs+z+P6eUox/mjR2/kyiGLAkQasX
 LwDkNAFvvg5Pqlj2DnPMtsIlFTrctTKydzXR
X-Google-Smtp-Source: AGHT+IEiVZPX+SYxP4UBpU7OUc+qJ6yUGZmbtPQSrOKnnJi2SPczdaTlxQYFmisyyLQo3DSuGYBvpw==
X-Received: by 2002:a05:600c:1c9a:b0:43c:fb5b:84d8 with SMTP id
 5b1f17b1804b1-43db6249270mr120493905e9.16.1743512380355; 
 Tue, 01 Apr 2025 05:59:40 -0700 (PDT)
Received: from localhost ([5.166.23.113]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-43d830f5708sm202143065e9.32.2025.04.01.05.59.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Apr 2025 05:59:39 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH 6/7] libgcrypt: Fix coverity warnings
Date: Tue,  1 Apr 2025 15:58:57 +0300
Message-ID: <20250401125921.2794962-6-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250401125921.2794962-1-phcoder@gmail.com>
References: <20250401125921.2794962-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::32c;
 envelope-from=phcoder@gmail.com; helo=mail-wm1-x32c.google.com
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

U2lnbmVkLW9mZi1ieTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Ci0t
LQogLi4uL2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8wM19jb3Zlcml0eS5wYXRjaCAgIHwgNDUgKysr
KysrKysrKysrKysrKysrKwogMSBmaWxlIGNoYW5nZWQsIDQ1IGluc2VydGlvbnMoKykKIGNyZWF0
ZSBtb2RlIDEwMDY0NCBncnViLWNvcmUvbGliL2xpYmdjcnlwdC1wYXRjaGVzLzAzX2NvdmVyaXR5
LnBhdGNoCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8wM19j
b3Zlcml0eS5wYXRjaCBiL2dydWItY29yZS9saWIvbGliZ2NyeXB0LXBhdGNoZXMvMDNfY292ZXJp
dHkucGF0Y2gKbmV3IGZpbGUgbW9kZSAxMDA2NDQKaW5kZXggMDAwMDAwMDAwLi41ZjFlY2NjYWMK
LS0tIC9kZXYvbnVsbAorKysgYi9ncnViLWNvcmUvbGliL2xpYmdjcnlwdC1wYXRjaGVzLzAzX2Nv
dmVyaXR5LnBhdGNoCkBAIC0wLDAgKzEsNDUgQEAKK2RpZmYgLS1naXQgYS9ncnViLWNvcmUvbGli
L2xpYmdjcnlwdC9tcGkvbXBpdXRpbC5jIGIvZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQvbXBpL21w
aXV0aWwuYworaW5kZXggM2EzNzIzNzRmLi5kYzUzZGIwOWQgMTAwNjQ0CistLS0gYS9ncnViLWNv
cmUvbGliL2xpYmdjcnlwdC1ncnViL21waS9tcGl1dGlsLmMKKysrKyBiL2dydWItY29yZS9saWIv
bGliZ2NyeXB0LWdydWIvbXBpL21waXV0aWwuYworQEAgLTQ0Myw2ICs0NDMsOSBAQCBfZ2NyeV9t
cGlfYWxsb2NfbGlrZSggZ2NyeV9tcGlfdCBhICkKKyAJaW50IG4gPSAoYS0+c2lnbis3KS84Owor
IAl2b2lkICpwID0gX2djcnlfaXNfc2VjdXJlKGEtPmQpPyB4dHJ5bWFsbG9jX3NlY3VyZSAobikK
KyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICA6IHh0cnltYWxsb2MgKG4p
OworKwlpZiAoICFwICkgeworKyAgICAgICAgICAgIF9nY3J5X2ZhdGFsX2Vycm9yIChHUEdfRVJS
X0VOT01FTSwgTlVMTCk7CisrCX0KKyAJbWVtY3B5KCBwLCBhLT5kLCBuICk7CisgCWIgPSBtcGlf
c2V0X29wYXF1ZSggTlVMTCwgcCwgYS0+c2lnbiApOworICAgICB9CitkaWZmIC0tZ2l0IGEvZ3J1
Yi1jb3JlL2xpYi9saWJnY3J5cHQvc3JjL3NleHAuYyBiL2dydWItY29yZS9saWIvbGliZ2NyeXB0
L3NyYy9zZXhwLmMKK2luZGV4IGQxNWYxYTc5MC4uMjUwNTU5Zjc1IDEwMDY0NAorLS0tIGEvZ3J1
Yi1jb3JlL2xpYi9saWJnY3J5cHQtZ3J1Yi9zcmMvc2V4cC5jCisrKysgYi9ncnViLWNvcmUvbGli
L2xpYmdjcnlwdC1ncnViL3NyYy9zZXhwLmMKK0BAIC0xMTU3LDYgKzExNTcsMTcgQEAgZG9fdnNl
eHBfc3NjYW4gKGdjcnlfc2V4cF90ICpyZXRzZXhwLCBzaXplX3QgKmVycm9mZiwKKyAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICB9ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICBcCisgICAgICAgICAgICAgICAgICAgICAgICB9IHdoaWxlICgwKQorIAorKyNk
ZWZpbmUgTUFLRV9TUEFDRV9FWFRSQV9DTEVBTlVQKG4sIGNsZWFudXApICBkbyB7CQkJCVwKKysg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgZ3BnX2Vycl9jb2RlX3QgX21zX2VyciA9IG1ha2Vf
c3BhY2UgKCZjLCAobikpOyBcCisrICAgICAgICAgICAgICAgICAgICAgICAgICAgIGlmIChfbXNf
ZXJyKSAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgXAorKyAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgIHsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgIFwKKysgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGVyciA9IF9tc19lcnI7ICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICBcCisrICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAqZXJyb2ZmID0gcCAtIGJ1ZmZlcjsgICAgICAgICAgICAgICAgICAgICAgXAorKwkJCQlj
bGVhbnVwOwkJCQkgICBcCisrICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBnb3RvIGxl
YXZlOyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgXAorKyAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgIH0gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
IFwKKysgICAgICAgICAgICAgICAgICAgICAgIH0gd2hpbGUgKDApCisrCisgICAvKiBUaGUgU1RP
UkVfTEVOIG1hY3JvIGlzIHVzZWQgdG8gc3RvcmUgdGhlIGxlbmd0aCBOIGF0IGJ1ZmZlciBQLiAq
LworICNkZWZpbmUgU1RPUkVfTEVOKHAsbikgZG8gewkJCQkJCSAgIFwKKyAJCQkgICAgREFUQUxF
TiBhc2hvcnQgPSAobik7CQkJICAgXAorQEAgLTEzNjgsNyArMTM3OSw3IEBAIGRvX3ZzZXhwX3Nz
Y2FuIChnY3J5X3NleHBfdCAqcmV0c2V4cCwgc2l6ZV90ICplcnJvZmYsCisgICAgICAgICAgICAg
ICAgICAgZ290byBsZWF2ZTsKKyAgICAgICAgICAgICAgICAgfQorIAorLSAgICAgICAgICAgICAg
TUFLRV9TUEFDRSAoZGF0YWxlbik7CisrICAgICAgICAgICAgICBNQUtFX1NQQUNFX0VYVFJBX0NM
RUFOVVAgKGRhdGFsZW4sIHhmcmVlIChiNjRidWYpKTsKKyAgICAgICAgICAgICAgICpjLnBvcysr
ID0gU1RfREFUQTsKKyAgICAgICAgICAgICAgIFNUT1JFX0xFTiAoYy5wb3MsIGRhdGFsZW4pOwor
ICAgICAgICAgICAgICAgZm9yIChpID0gMDsgaSA8IGRhdGFsZW47IGkrKykKLS0gCjIuNDkuMAoK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
