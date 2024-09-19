Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5E17FCF3962
	for <grub-devel@archiver.kernel.org>; Thu, 19 Sep 2024 16:33:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1srK4s-0002Qt-Vf; Thu, 19 Sep 2024 12:32:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1srK4o-00025k-IJ
 for grub-devel@gnu.org; Thu, 19 Sep 2024 12:32:19 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1srK4m-0000KJ-LA
 for grub-devel@gnu.org; Thu, 19 Sep 2024 12:32:18 -0400
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 79C8C40619
 for <grub-devel@gnu.org>; Thu, 19 Sep 2024 16:32:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1726763534;
 bh=l//u7tZ47Uta26qD5FooTQxNouhXT2LFdYQTvxH9mEY=;
 h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
 MIME-Version;
 b=Ts7gXplkjpDY5QIvTxWSlPvpRKEZxdJ1sf2gaPlBJZq4fNKYtmB1grNVKw0UltMlI
 8nEDJ6yn7dvzBjbIwZds9kuh1Q4GuCF93CV2xfnT8XBUHeVOWeVGfALc559EsCjKsQ
 N+8Jc6j5Yd02RfZP/Fz/FMVuIAPWc/gQhTzoPIkQaSmIToEu0cOQjjreA1IuaPTX6v
 A0PZ0UkggD8tNndgN1+ggoDQnWV6fZlYHbJ9r3CK9eq6nUkf6SacVoX0a01EcVynaf
 wiAywAI4xsArgFj/E+rsB7w+I9CVsGpgcbAPPUoN35g8fEYwQ/0XeWT2MklmvUS2lU
 FDMtO8Gdt94GQ==
Received: by mail-wm1-f71.google.com with SMTP id
 5b1f17b1804b1-42cb9e14ab6so6566305e9.3
 for <grub-devel@gnu.org>; Thu, 19 Sep 2024 09:32:14 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1726763532; x=1727368332;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=l//u7tZ47Uta26qD5FooTQxNouhXT2LFdYQTvxH9mEY=;
 b=enQ4YxtePWFcL5AYhZm6ybstCgfghRKJBDXdbFsqTRkc1DLR1Et5oVkcKX0eaFqM8H
 ndz34OKTe2HQKxx2/tzfenpU9VqSdDQ1J11G9t5D8th4/lQQw9xLz8hToDWk6yH5zFkg
 eSsjadifd6+KtWgBxvoLuNHeA/J2BQOaEcXQMhaXz4m9OxXQUbAyzagsje7t9uz8HO5e
 J70BcmECQc1k1M3euwpoljXj/7p4q0ybHTGycTXnAa2ptdMGRJt/zuC6sVsS9PRgEeC2
 fdGELqwP0Uo/DHokCal+dSVzqcYiIZQ2ml0F4K+l5asFB7RtbixaSyVsK7B2/+ZB15tZ
 OJwA==
X-Gm-Message-State: AOJu0YzqEUTXUdIatvaRm4mlAIIqvzWCxNprrN5aHcI10vuRXmtfhB0d
 N3Niw25lvfn9a1lwBhkZkigRChfqSGlxl76dWMRDzV9xhY8CtMPxvCqtLIgXfJADF03m8ccbyyc
 CuZkVrPFGhoy6Fwjnqjmcrhn76Bl9kyaVE86x+SrMNAjwtxSgdKJSFo9MGRtwtQsDh+pMiRAI
X-Received: by 2002:a5d:6610:0:b0:368:3717:10aa with SMTP id
 ffacd0b85a97d-378c2cd5e80mr13304377f8f.11.1726763531714; 
 Thu, 19 Sep 2024 09:32:11 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IEVD01+7mV7f6KggILA0gMiSqbvdZeyhaObUDtjRWxrB5ekbu06nfqNJpNoGMmjw0RyKaACPw==
X-Received: by 2002:a5d:6610:0:b0:368:3717:10aa with SMTP id
 ffacd0b85a97d-378c2cd5e80mr13304361f8f.11.1726763531304; 
 Thu, 19 Sep 2024 09:32:11 -0700 (PDT)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::4668])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-37a4132cb1asm174192f8f.22.2024.09.19.09.32.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 19 Sep 2024 09:32:11 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Mate Kukri <mate.kukri@canonical.com>, Peter Jones <pjones@redhat.com>,
 Robbie Harwood <rharwood@redhat.com>, Laszlo Ersek <lersek@redhat.com>,
 Jan Setje-Eilers <jan.setjeeilers@oracle.com>
Subject: [PATCH v6 06/10] nx: set page permissions for loaded modules.
Date: Thu, 19 Sep 2024 17:32:00 +0100
Message-Id: <20240919163204.210016-7-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240919163204.210016-1-mate.kukri@canonical.com>
References: <20240919163204.210016-1-mate.kukri@canonical.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=mate.kukri@canonical.com;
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

Rm9yIE5YLCB3ZSBuZWVkIHRvIHNldCB3cml0ZSBhbmQgZXhlY3V0YWJsZSBwZXJtaXNzaW9ucyBv
biB0aGUgc2VjdGlvbnMKb2YgZ3J1YiBtb2R1bGVzIHdoZW4gd2UgbG9hZCB0aGVtLgoKT24gc2Vj
dGlvbnMgd2l0aCBTSEZfQUxMT0Mgc2V0LCB3aGljaCBpcyB0eXBpY2FsbHkgZXZlcnl0aGluZyBl
eGNlcHQKLm1vZG5hbWUgYW5kIHRoZSBzeW1ib2wgYW5kIHN0cmluZyB0YWJsZXMsIHRoaXMgcGF0
Y2ggY2xlYXJzIHRoZSBSZWFkCk9ubHkgZmxhZyBvbiBzZWN0aW9ucyB0aGF0IGhhdmUgdGhlIEVM
RiBmbGFnIFNIRl9XUklURSBzZXQsIGFuZCBjbGVhcnMKdGhlIE5vIGVYZWN1dGUgZmxhZyBvbiBz
ZWN0aW9ucyB3aXRoIFNIRl9FWEVDSU5TVFIgc2V0LiAgSW4gYWxsIG90aGVyCmNhc2VzIGl0IHNl
dHMgYm90aCBmbGFncy4KClNpZ25lZC1vZmYtYnk6IFBldGVyIEpvbmVzIDxwam9uZXNAcmVkaGF0
LmNvbT4KU2lnbmVkLW9mZi1ieTogUm9iYmllIEhhcndvb2QgPHJoYXJ3b29kQHJlZGhhdC5jb20+
ClNpZ25lZC1vZmYtYnk6IExhc3psbyBFcnNlayA8bGVyc2VrQHJlZGhhdC5jb20+ClNpZ25lZC1v
ZmYtYnk6IEphbiBTZXRqZS1FaWxlcnMgPGphbi5zZXRqZWVpbGVyc0BvcmFjbGUuY29tPgpTaWdu
ZWQtb2ZmLWJ5OiBNYXRlIEt1a3JpIDxtYXRlLmt1a3JpQGNhbm9uaWNhbC5jb20+Ci0tLQogZ3J1
Yi1jb3JlL2tlcm4vZGwuYyB8IDg1ICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrLQogMSBmaWxlIGNoYW5nZWQsIDg0IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24o
LSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUva2Vybi9kbC5jIGIvZ3J1Yi1jb3JlL2tlcm4vZGwu
YwppbmRleCA0NzcwNWY1YWYuLjU0ZGFhN2YzMCAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2tlcm4v
ZGwuYworKysgYi9ncnViLWNvcmUva2Vybi9kbC5jCkBAIC02MzQsNiArNjM0LDg0IEBAIGdydWJf
ZGxfcmVsb2NhdGVfc3ltYm9scyAoZ3J1Yl9kbF90IG1vZCwgdm9pZCAqZWhkcikKICAgcmV0dXJu
IEdSVUJfRVJSX05PTkU7CiB9CiAKKy8qIE9ubHkgZGVmaW5lIHRoaXMgb24gRUZJIHRvIHNhdmUg
c3BhY2UgaW4gY29yZSAqLworI2lmZGVmIEdSVUJfTUFDSElORV9FRkkKK3N0YXRpYyBncnViX2Vy
cl90CitncnViX2RsX3NldF9tZW1fYXR0cnMgKGdydWJfZGxfdCBtb2QsIHZvaWQgKmVoZHIpCit7
CisgIHVuc2lnbmVkIGk7CisgIGNvbnN0IEVsZl9TaGRyICpzOworICBjb25zdCBFbGZfRWhkciAq
ZSA9IGVoZHI7CisgIGdydWJfZXJyX3QgZXJyOworI2lmICFkZWZpbmVkIChfX2kzODZfXykgJiYg
IWRlZmluZWQgKF9feDg2XzY0X18pICYmICFkZWZpbmVkIChfX3Jpc2N2KQorICBncnViX3NpemVf
dCBhcmNoX2FkZHJhbGlnbiA9IEdSVUJfRExfQUxJR047CisgIGdydWJfYWRkcl90IHRnYWRkcjsK
KyAgZ3J1Yl9zaXplX3QgdGdzejsKKyNlbmRpZgorCisgIGZvciAoaSA9IDAsIHMgPSAoY29uc3Qg
RWxmX1NoZHIgKikgKChjb25zdCBjaGFyICopIGUgKyBlLT5lX3Nob2ZmKTsKKyAgICAgICBpIDwg
ZS0+ZV9zaG51bTsKKyAgICAgICBpKyssIHMgPSAoY29uc3QgRWxmX1NoZHIgKikgKChjb25zdCBj
aGFyICopIHMgKyBlLT5lX3NoZW50c2l6ZSkpCisgICAgeworICAgICAgZ3J1Yl9kbF9zZWdtZW50
X3Qgc2VnOworICAgICAgZ3J1Yl91aW50NjRfdCBzZXRfYXR0cnMgPSBHUlVCX01FTV9BVFRSX1I7
CisgICAgICBncnViX3VpbnQ2NF90IGNsZWFyX2F0dHJzID0gR1JVQl9NRU1fQVRUUl9XIHwgR1JV
Ql9NRU1fQVRUUl9YOworCisgICAgICBmb3IgKHNlZyA9IG1vZC0+c2VnbWVudDsgc2VnOyBzZWcg
PSBzZWctPm5leHQpCisJaWYgKHNlZy0+c2VjdGlvbiA9PSBzLT5zaF9pbmZvKQorCSAgYnJlYWs7
CisKKyAgICAgIGlmICghc2VnKQorCWNvbnRpbnVlOworCisgICAgICBpZiAoc2VnLT5zaXplID09
IDAgfHwgIShzLT5zaF9mbGFncyAmIFNIRl9BTExPQykpCisJY29udGludWU7CisKKyAgICAgIGlm
IChzLT5zaF9mbGFncyAmIFNIRl9XUklURSkKKwl7CisJICBzZXRfYXR0cnMgfD0gR1JVQl9NRU1f
QVRUUl9XOworCSAgY2xlYXJfYXR0cnMgJj0gfkdSVUJfTUVNX0FUVFJfVzsKKwl9CisKKyAgICAg
IGlmIChzLT5zaF9mbGFncyAmIFNIRl9FWEVDSU5TVFIpCisJeworCSAgc2V0X2F0dHJzIHw9IEdS
VUJfTUVNX0FUVFJfWDsKKwkgIGNsZWFyX2F0dHJzICY9IH5HUlVCX01FTV9BVFRSX1g7CisJfQor
CisgICAgICBlcnIgPSBncnViX3VwZGF0ZV9tZW1fYXR0cnMgKChncnViX2FkZHJfdCkgc2VnLT5h
ZGRyLCBzZWctPnNpemUsCisJCQkJICAgc2V0X2F0dHJzLCBjbGVhcl9hdHRycyk7CisgICAgICBp
ZiAoZXJyICE9IEdSVUJfRVJSX05PTkUpCisJcmV0dXJuIGVycjsKKyAgICB9CisKKyNpZiAhZGVm
aW5lZCAoX19pMzg2X18pICYmICFkZWZpbmVkIChfX3g4Nl82NF9fKSAmJiAhZGVmaW5lZCAoX19y
aXNjdikKKyAgdGdhZGRyID0gZ3J1Yl9taW4gKChncnViX2FkZHJfdCkgbW9kLT50cmFtcCwgKGdy
dWJfYWRkcl90KSBtb2QtPmdvdCk7CisgIHRnc3ogPSBncnViX21heCAoKGdydWJfYWRkcl90KSBt
b2QtPnRyYW1wcHRyLCAoZ3J1Yl9hZGRyX3QpIG1vZC0+Z290cHRyKSAtIHRnYWRkcjsKKworICBp
ZiAodGdzeikKKyAgICB7CisgICAgICB0Z3N6ID0gQUxJR05fVVAgKHRnc3osIGFyY2hfYWRkcmFs
aWduKTsKKworICAgICAgaWYgKHRnYWRkciA8IChncnViX2FkZHJfdCkgbW9kLT5iYXNlIHx8CisJ
ICB0Z3N6ID4gKGdydWJfYWRkcl90KSAtMSAtIHRnYWRkciB8fAorCSAgdGdhZGRyICsgdGdzeiA+
IChncnViX2FkZHJfdCkgbW9kLT5iYXNlICsgbW9kLT5zeikKKwlyZXR1cm4gZ3J1Yl9lcnJvciAo
R1JVQl9FUlJfQlVHLAorCQkJICAgIkJVRzogdHJ5aW5nIHRvIHByb3RlY3QgcGFnZXMgb3V0c2lk
ZSBvZiBtb2R1bGUgIgorCQkJICAgImFsbG9jYXRpb24gKFwiJXNcIik6IG1vZHVsZSBiYXNlICVw
LCBzaXplIDB4JSIKKwkJCSAgIFBSSXhHUlVCX1NJWkUgIjsgdHJhbXAvR09UIGJhc2UgMHglIiBQ
Ukl4R1JVQl9BRERSCisJCQkgICAiLCBzaXplIDB4JSIgUFJJeEdSVUJfU0laRSwKKwkJCSAgIG1v
ZC0+bmFtZSwgbW9kLT5iYXNlLCBtb2QtPnN6LCB0Z2FkZHIsIHRnc3opOworICAgICAgZXJyID0g
Z3J1Yl91cGRhdGVfbWVtX2F0dHJzICh0Z2FkZHIsIHRnc3osIEdSVUJfTUVNX0FUVFJfUiB8IEdS
VUJfTUVNX0FUVFJfWCwgR1JVQl9NRU1fQVRUUl9XKTsKKyAgICAgIGlmIChlcnIgIT0gR1JVQl9F
UlJfTk9ORSkKKwlyZXR1cm4gZXJyOworICAgIH0KKyNlbmRpZgorCisgIHJldHVybiBHUlVCX0VS
Ul9OT05FOworfQorI2VuZGlmCisKIC8qIExvYWQgYSBtb2R1bGUgZnJvbSBjb3JlIG1lbW9yeS4g
ICovCiBncnViX2RsX3QKIGdydWJfZGxfbG9hZF9jb3JlX25vaW5pdCAodm9pZCAqYWRkciwgZ3J1
Yl9zaXplX3Qgc2l6ZSkKQEAgLTY4MCw3ICs3NTgsMTIgQEAgZ3J1Yl9kbF9sb2FkX2NvcmVfbm9p
bml0ICh2b2lkICphZGRyLCBncnViX3NpemVfdCBzaXplKQogICAgICAgfHwgZ3J1Yl9kbF9yZXNv
bHZlX2RlcGVuZGVuY2llcyAobW9kLCBlKQogICAgICAgfHwgZ3J1Yl9kbF9sb2FkX3NlZ21lbnRz
IChtb2QsIGUpCiAgICAgICB8fCBncnViX2RsX3Jlc29sdmVfc3ltYm9scyAobW9kLCBlKQotICAg
ICAgfHwgZ3J1Yl9kbF9yZWxvY2F0ZV9zeW1ib2xzIChtb2QsIGUpKQorICAgICAgfHwgZ3J1Yl9k
bF9yZWxvY2F0ZV9zeW1ib2xzIChtb2QsIGUpCisjaWZkZWYgR1JVQl9NQUNISU5FX0VGSQorICAg
ICAgfHwgZ3J1Yl9kbF9zZXRfbWVtX2F0dHJzIChtb2QsIGUpKQorI2Vsc2UKKyAgICAgICkKKyNl
bmRpZgogICAgIHsKICAgICAgIG1vZC0+ZmluaSA9IDA7CiAgICAgICBncnViX2RsX3VubG9hZCAo
bW9kKTsKLS0gCjIuMzkuMgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRw
czovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
