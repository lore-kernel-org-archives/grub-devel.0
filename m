Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7D207C54E65
	for <grub-devel@archiver.kernel.org>; Thu, 22 May 2025 03:22:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uHwUQ-0001BR-5t; Wed, 21 May 2025 23:21:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uHwUP-0001Ai-8Z
 for grub-devel@gnu.org; Wed, 21 May 2025 23:21:01 -0400
Received: from mail-il1-x12d.google.com ([2607:f8b0:4864:20::12d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uHwUN-000168-6m
 for grub-devel@gnu.org; Wed, 21 May 2025 23:21:00 -0400
Received: by mail-il1-x12d.google.com with SMTP id
 e9e14a558f8ab-3db7b3de375so55827465ab.1
 for <grub-devel@gnu.org>; Wed, 21 May 2025 20:20:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1747884056; x=1748488856; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=7brkkF8E7ymC475HEaELlpgKyC8QfOVWRbpuugkWMY0=;
 b=JdsxhnKsz8KvkHSnLOcZ1sVNWr37GE4fBHfkWfBM5y+bb+w+P1MreqqfhYkI2berNq
 mPZPwSUxc9H/h5oo+ZfcbUYSsqS/AQfawZ8rYNLEq4TSC3uT6qAF34ukOyT4e+W04q03
 Ajf0wFMd7lTrNVfhZocTxqPmps6hJJyMtrMATw6m7uFwXtVV02+Sw4c+eoFYWC3m+qKL
 NuIHP/dei+YmkB9SD9v6dzzC1q7JFtt/mA3Xkq0ysVVBSphPGF1eGex094rOQURpAPX+
 zkOeBM56SoSQxxyNE3+1VImsDhQZIHFdIUdINt5J9B7Osk01OBWcuGhl5ctTkPQxv66s
 cgVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1747884056; x=1748488856;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=7brkkF8E7ymC475HEaELlpgKyC8QfOVWRbpuugkWMY0=;
 b=pCnOdBT0K9k/xk5vL7iFoYlMqIkyZVR1si7hgMcuHNLk6I8gYRaf/poh6gH1BlMzIf
 ua25XJ5J+9Yz3hdh+EBT1Q/BZObVmU1PxtOr9CWctys2YMldtuPmWnqc6x2okYRc+y2D
 tPpl8ycZFwx+c1XDGecgNJLr3fckal0a8a0+Lb+FMv400ZpV8xH/P6yHWxgvEYBoFO3K
 RgWMlmCIa/Y4MBVhFtX/iujBOzx+4UyvoCY8BEpDXYvnn1W9ky8ewKZbNiC1lZTjBdDJ
 PqzGw+oIgSJ5Gue0lCNY6odmHSb/wUODJ0O/aelAcqo0ryFogh40JD5QNu9cnGWJoPrp
 n84w==
X-Gm-Message-State: AOJu0YxoGV5tFkAfIIKUYsdqS8h6MOGsDRDPxLOW/0n27T0y2AerWMMR
 9ZlSkQku0efgVGAJlKbpBEY3ReOpEiknhsBSdLGGolMUC/RdfumTDieB7Nqzc/m1
X-Gm-Gg: ASbGncvKQCyzfJWxXAyRNzibEfI9X4VlEo9DZR1RZRkjnXcSY4q1pShEUJnmyBBWPgf
 F5JUBb4ovMSpSJBkFJDOLdPpOkkTkZjQC52qPDpB4lf/KSnyenqjx9WmrnhsYRx0cQLnjbJSWYc
 lZM4Jun4JACzmKQglrhVNi7+blNGnAZ0ihLXZa3l9/7c0FpubomoctLIbGxyFoIwsgTnXsm39ku
 NnNTIYv0bASDwDio5W4YlPXq/qSxMbOR4OsOYdmcdoe8X1dqCP55Hayj07Lbek2F/sBdF3z9R5V
 HtO2E697aRvJWdBi/F1aZy2mJj2pjcMotsm//AROHVGtmr6YOm9QFr76D3tLD1CTMY8tMVx9SjI
 TmhRDyH3MuR0MuaOTS4U1cO5JCxJ8r3CsB6OLKvmz+CwjxpjqRpw=
X-Google-Smtp-Source: AGHT+IE0l152H75icgxpXqe9PBWXffbeVTeGLRSxP+0EjwJsErtIIKb0SDhJ73npFzv8DZJlbMjW/w==
X-Received: by 2002:a05:6e02:160d:b0:3dc:7bc9:5058 with SMTP id
 e9e14a558f8ab-3dc7bc95214mr96329045ab.7.1747884056259; 
 Wed, 21 May 2025 20:20:56 -0700 (PDT)
Received: from localhost.localdomain
 (204-144-197-247.cgn.imoncommunications.net. [204.144.197.247])
 by smtp.gmail.com with ESMTPSA id
 e9e14a558f8ab-3dc669b21b8sm22303335ab.37.2025.05.21.20.20.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 21 May 2025 20:20:55 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, phcoder@gmail.com, development@efficientek.com,
 Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH v3 4/5] fs/ntfs: Correct possible infinite loops / hangs
Date: Wed, 21 May 2025 22:20:40 -0500
Message-Id: <20250522032041.32043-5-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20250522032041.32043-1-adhamilt@gmail.com>
References: <20250522032041.32043-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::12d;
 envelope-from=adhamilt@gmail.com; helo=mail-il1-x12d.google.com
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

Q29ycmVjdCBzZXZlcmFsIGluZmluaXRlIGxvb3BzIC8gaGFuZ3MgZm91bmQgZHVyaW5nIGZ1enpp
bmcuClRoZSBpc3N1ZXMgZml4ZWQgaGVyZSBjb3VsZCBvY2N1ciBpZiBjZXJ0YWluIHNwZWNpZmlj
IG1hbGZvcm1lZCBOVEZTCmZpbGUgc3lzdGVtcyB3ZXJlIHByZXNlbnRlZCB0byBHUlVCLiBDdXJy
ZW50bHksIEdSVUIgZG9lcyBub3QgYWxsb3cgTlRGUwpmaWxlIHN5c3RlbSBhY2Nlc3Mgd2hlbiBs
b2NrZG93biBtb2RlIGlzIGVuZm9yY2VkLCBzbyB0aGVzZSBzaG91bGQgYmUgb2YKbWluaW1hbCBp
bXBhY3QuCgpUaGUgY2hhbmdlcyBtYWRlIGluIHRoaXMgY29tbWl0IGdlbmVyYWxseSBjb3JyZWN0
IGlzc3VlcyBzdWNoIGFzIGF0dGVtcHRpbmcKdG8gaXRlcmF0ZSB0aHJvdWdoIGEgYnVmZmVyIHVz
aW5nIGEgbGVuZ3RoIHJlYWQgZnJvbSB0aGUgTlRGUyBmaWxlIHN5c3RlbQp3aXRob3V0IGNvbmZp
cm1pbmcgdGhlIGxlbmd0aCBpcyBsYXJnZXIgdGhhbiAwLgoKU2lnbmVkLW9mZi1ieTogQW5kcmV3
IEhhbWlsdG9uIDxhZGhhbWlsdEBnbWFpbC5jb20+Ci0tLQogZ3J1Yi1jb3JlL2ZzL250ZnMuYyB8
IDMzICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrLS0tLQogMSBmaWxlIGNoYW5nZWQsIDI5
IGluc2VydGlvbnMoKyksIDQgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2Zz
L250ZnMuYyBiL2dydWItY29yZS9mcy9udGZzLmMKaW5kZXggNWY3YTFlY2M5Li41YjBhMThmM2Qg
MTAwNjQ0Ci0tLSBhL2dydWItY29yZS9mcy9udGZzLmMKKysrIGIvZ3J1Yi1jb3JlL2ZzL250ZnMu
YwpAQCAtNDI4LDcgKzQyOCw3IEBAIGZpbmRfYXR0ciAoc3RydWN0IGdydWJfbnRmc19hdHRyICph
dCwgZ3J1Yl91aW50OF90IGF0dHIpCiAKICAgICAgIGlmICgqYXQtPmF0dHJfY3VyID09IEdSVUJf
TlRGU19BVF9BVFRSSUJVVEVfTElTVCkKIAlhdC0+YXR0cl9lbmQgPSBhdC0+YXR0cl9jdXI7Ci0g
ICAgICBpZiAoKCphdC0+YXR0cl9jdXIgPT0gYXR0cikgfHwgKGF0dHIgPT0gMCkpCisgICAgICBp
ZiAoKCphdC0+YXR0cl9jdXIgPT0gYXR0cikgfHwgKGF0dHIgPT0gMCkgfHwgKG5zaXplID09IDAp
KQogCXJldHVybiBhdC0+YXR0cl9jdXI7CiAgICAgICBhdC0+YXR0cl9jdXIgPSBhdC0+YXR0cl9u
eHQ7CiAgICAgfQpAQCAtNTYzLDYgKzU2Myw3IEBAIGxvY2F0ZV9hdHRyIChzdHJ1Y3QgZ3J1Yl9u
dGZzX2F0dHIgKmF0LCBzdHJ1Y3QgZ3J1Yl9udGZzX2ZpbGUgKm1mdCwKIAkgICAgIGdydWJfdWlu
dDhfdCBhdHRyKQogewogICBncnViX3VpbnQ4X3QgKnBhOworICBncnViX3VpbnQ4X3QgKmxhc3Rf
cGE7CiAKICAgaWYgKGluaXRfYXR0ciAoYXQsIG1mdCkgIT0gR1JVQl9FUlJfTk9ORSkKICAgICBy
ZXR1cm4gTlVMTDsKQEAgLTU3MiwxMyArNTczLDE2IEBAIGxvY2F0ZV9hdHRyIChzdHJ1Y3QgZ3J1
Yl9udGZzX2F0dHIgKmF0LCBzdHJ1Y3QgZ3J1Yl9udGZzX2ZpbGUgKm1mdCwKICAgICByZXR1cm4g
TlVMTDsKICAgaWYgKChhdC0+ZmxhZ3MgJiBHUlVCX05URlNfQUZfQUxTVCkgPT0gMCkKICAgICB7
CisgICAgICAvKiBVc2VkIHRvIG1ha2Ugc3VyZSB3ZSdyZSBub3Qgc3R1Y2sgaW4gYSBsb29wLiAq
LworICAgICAgbGFzdF9wYSA9IE5VTEw7CiAgICAgICB3aGlsZSAoMSkKIAl7CiAJICBwYSA9IGZp
bmRfYXR0ciAoYXQsIGF0dHIpOwotCSAgaWYgKHBhID09IE5VTEwpCisJICBpZiAocGEgPT0gTlVM
TCB8fCBwYSA9PSBsYXN0X3BhKQogCSAgICBicmVhazsKIAkgIGlmIChhdC0+ZmxhZ3MgJiBHUlVC
X05URlNfQUZfQUxTVCkKIAkgICAgcmV0dXJuIHBhOworCSAgbGFzdF9wYSA9IHBhOwogCX0KICAg
ICAgIGdydWJfZXJybm8gPSBHUlVCX0VSUl9OT05FOwogICAgICAgZnJlZV9hdHRyIChhdCk7CkBA
IC05MDgsNiArOTEyLDcgQEAgbGlzdF9maWxlIChzdHJ1Y3QgZ3J1Yl9udGZzX2ZpbGUgKmRpcm8s
IGdydWJfdWludDhfdCAqcG9zLCBncnViX3VpbnQ4X3QgKmVuZF9wb3MKIHsKICAgZ3J1Yl91aW50
OF90ICpucDsKICAgaW50IG5zOworICBncnViX3VpbnQxNl90IHBvc19pbmNyOwogCiAgIHdoaWxl
ICgxKQogICAgIHsKQEAgLTk3MCw3ICs5NzUsMTIgQEAgbGlzdF9maWxlIChzdHJ1Y3QgZ3J1Yl9u
dGZzX2ZpbGUgKmRpcm8sIGdydWJfdWludDhfdCAqcG9zLCBncnViX3VpbnQ4X3QgKmVuZF9wb3MK
IAogCSAgZ3J1Yl9mcmVlICh1c3RyKTsKIAl9Ci0gICAgICBwb3MgKz0gdTE2YXQgKHBvcywgOCk7
CisJcG9zX2luY3IgPSB1MTZhdCAocG9zLCA4KTsKKwlpZiAocG9zX2luY3IgPiAwKQorCSAgcG9z
ICs9IHBvc19pbmNyOworCWVsc2UKKwkgIHJldHVybiAwOworCiAgICAgfQogICByZXR1cm4gMDsK
IH0KQEAgLTEwODEsNiArMTA5MSw4IEBAIGdydWJfbnRmc19pdGVyYXRlX2RpciAoZ3J1Yl9mc2hl
bHBfbm9kZV90IGRpciwKICAgaW50IHJldCA9IDA7CiAgIGdydWJfc2l6ZV90IGJpdG1hcF9sZW47
CiAgIHN0cnVjdCBncnViX250ZnNfZmlsZSAqbWZ0OworICAvKiBVc2VkIHRvIG1ha2Ugc3VyZSB3
ZSdyZSBub3Qgc3R1Y2sgaW4gYSBsb29wLiAqLworICBncnViX3VpbnQ4X3QgKmxhc3RfcG9zID0g
TlVMTDsKICAgZ3J1Yl91aW50MzJfdCB0bXBfbGVuOwogCiAgIG1mdCA9IChzdHJ1Y3QgZ3J1Yl9u
dGZzX2ZpbGUgKikgZGlyOwpAQCAtMTEwMSwxMSArMTExMywxMiBAQCBncnViX250ZnNfaXRlcmF0
ZV9kaXIgKGdydWJfZnNoZWxwX25vZGVfdCBkaXIsCiAgIHdoaWxlICgxKQogICAgIHsKICAgICAg
IGN1cl9wb3MgPSBmaW5kX2F0dHIgKGF0LCBHUlVCX05URlNfQVRfSU5ERVhfUk9PVCk7Ci0gICAg
ICBpZiAoY3VyX3BvcyA9PSBOVUxMKQorICAgICAgaWYgKGN1cl9wb3MgPT0gTlVMTCB8fCBjdXJf
cG9zID09IGxhc3RfcG9zKQogCXsKIAkgIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9GUywgIm5v
ICRJTkRFWF9ST09UIik7CiAJICBnb3RvIGRvbmU7CiAJfQorICAgICAgbGFzdF9wb3MgPSBjdXJf
cG9zOwogCiAgICAgICAvKiBSZXNpZGVudCwgTmFtZWxlbj00LCBPZmZzZXQ9MHgxOCwgRmxhZ3M9
MHgwMCwgTmFtZT0iJEkzMCIgKi8KICAgICAgIGlmICgodTMyYXQgKGN1cl9wb3MsIDgpICE9IDB4
MTgwNDAwKSB8fApAQCAtMTEzMywxMCArMTE0NiwxOCBAQCBncnViX250ZnNfaXRlcmF0ZV9kaXIg
KGdydWJfZnNoZWxwX25vZGVfdCBkaXIsCiAgIC8qIE5vIG5lZWQgdG8gY2hlY2sgZXJyb3JzIGhl
cmUsIGFzIGl0IHdpbGwgYWxyZWFkeSBiZSBmaW5lICovCiAgIGluaXRfYXR0ciAoYXQsIG1mdCk7
CiAKKyAgbGFzdF9wb3MgPSBOVUxMOwogICB3aGlsZSAoKGN1cl9wb3MgPSBmaW5kX2F0dHIgKGF0
LCBHUlVCX05URlNfQVRfQklUTUFQKSkgIT0gTlVMTCkKICAgICB7CiAgICAgICBpbnQgb2ZzOwog
CisgICAgICBpZiAoY3VyX3BvcyA9PSBsYXN0X3BvcykKKyAgICAgIHsKKyAgICAgICAgZ3J1Yl9l
cnJvciAoR1JVQl9FUlJfQkFEX0ZTLCAiYml0bWFwIGF0dHJpYnV0ZSBsb29wIik7CisgICAgICAg
IGdvdG8gZG9uZTsKKyAgICAgIH0KKyAgICAgIGxhc3RfcG9zID0gY3VyX3BvczsKKwogICAgICAg
b2ZzID0gY3VyX3Bvc1sweEFdOwogICAgICAgLyogTmFtZWxlbj00LCBOYW1lPSIkSTMwIiAqLwog
ICAgICAgaWYgKChjdXJfcG9zWzldID09IDQpICYmCkBAIC0xMjAxLDYgKzEyMjIsNyBAQCBncnVi
X250ZnNfaXRlcmF0ZV9kaXIgKGdydWJfZnNoZWxwX25vZGVfdCBkaXIsCiAgICAgfQogCiAgIGZy
ZWVfYXR0ciAoYXQpOworICBsYXN0X3BvcyA9IE5VTEw7CiAgIGN1cl9wb3MgPSBsb2NhdGVfYXR0
ciAoYXQsIG1mdCwgR1JVQl9OVEZTX0FUX0lOREVYX0FMTE9DQVRJT04pOwogICB3aGlsZSAoY3Vy
X3BvcyAhPSBOVUxMKQogICAgIHsKQEAgLTEyMTAsNiArMTIzMiw5IEBAIGdydWJfbnRmc19pdGVy
YXRlX2RpciAoZ3J1Yl9mc2hlbHBfbm9kZV90IGRpciwKIAkgICh1MzJhdCAoY3VyX3BvcywgMHg0
NCkgPT0gMHgzMDAwMzMpKQogCWJyZWFrOwogICAgICAgY3VyX3BvcyA9IGZpbmRfYXR0ciAoYXQs
IEdSVUJfTlRGU19BVF9JTkRFWF9BTExPQ0FUSU9OKTsKKyAgICAgIGlmIChjdXJfcG9zID09IGxh
c3RfcG9zKQorICAgICAgICBicmVhazsKKyAgICAgIGxhc3RfcG9zID0gY3VyX3BvczsKICAgICB9
CiAKICAgaWYgKCghY3VyX3BvcykgJiYgKGJpdG1hcCkpCi0tIAoyLjM5LjUKCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
