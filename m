Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8B91BC8303C
	for <grub-devel@archiver.kernel.org>; Tue,  8 Jul 2025 21:39:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uZG11-00060A-8H; Tue, 08 Jul 2025 17:38:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uZEmA-0001Go-Ma
 for grub-devel@gnu.org; Tue, 08 Jul 2025 16:18:50 -0400
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uZEm8-0006fX-Q4
 for grub-devel@gnu.org; Tue, 08 Jul 2025 16:18:50 -0400
Received: by mail-ej1-x632.google.com with SMTP id
 a640c23a62f3a-ae401ebcbc4so798901166b.1
 for <grub-devel@gnu.org>; Tue, 08 Jul 2025 13:18:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cloud.com; s=cloud; t=1752005926; x=1752610726; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=PNLQdehTOVt6l48NAT3LD7DDsHjvJdkO3O3269LYYuY=;
 b=kKO5X0cOR/4vK/ATB3WuXpOgLdrGEy5KG8BXMvjaNlVNbQZRdSvRIQJYJNprrMWnNc
 KJBXyeNX2rgXV5+JbSfkF+sTQqF0RxeFa9xDAafoo1bIOlNQ4Zp3zsZje2fx8PZ6+uKr
 331iwDdU/3AQM9cFy/WRl+J5fSdB9eRYpyZhw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1752005926; x=1752610726;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=PNLQdehTOVt6l48NAT3LD7DDsHjvJdkO3O3269LYYuY=;
 b=haDpxJOzKJ4XiR5r2ssvn+N21etC8bc/sLXvvVKTsSd/V0ZW0xhNjCnr1fjWRU15EE
 Kdy7OHVBB157PYLA+4IVJEFf3dpcRHuOp1g1OpQ5eWJTXtBf1NW4JJLtQ6gzxs+cO5Ll
 HfGT8mBPBDxmYDoZQaZqp9G4U2ibTH0NRYqBXAKAqTrnChH51kDpjqOCD22b4IFmc3TF
 nUMgaqaZG9iilFpeDqHTrdFse9DL08B5jH09ON2LUW+4G+O4obcYLeYmVyJ30h18+meU
 5b2o8yxcIwlHc8AiJFaiEfECLEWXHcAqCAAtQvijDz32Nz/VW2fZ1nrd5q1XScvPRKAV
 +4Vg==
X-Gm-Message-State: AOJu0Yx80r2FhPvFeEnlfW5DqmxhtJ6TJ1EMkZba25l8M6Xk3YYwBvqO
 1N59e/k1erT2n//C+nb2HSy3KiOwL2RTktmeSwVhadqYVGX2DVh0Wk2sXFX17kp8Jkj+PEi41Ey
 m2pc7qwhSDg==
X-Gm-Gg: ASbGncvmz2kVQNspXdBDAXzXqr4wEZPceZeOw3gIFXiwFAZYPB46dE/5bYZcv2GMAy3
 dxeLnVjaN9HRVv/cfIAj6lUkdSE5uVq51gI2kLPE3ukU9vqIqmxaOZBJPW7xlNatIldqP1tucAr
 O3FnwbgFMZGcaANN3sDYCs7kO0NBRfb356ViqZpFnyunG5UOz2F7+PVp6uhMuImuPBXJ3mF4/mm
 UPYLvpinFtZJKQnsrA5sjDOsB5hOfK/uFlTCrmCEaWBVuI3ksNl/5pYCfcv1PkfkeBMrp+11nYU
 wj0gqyCKLzQKbeghfxLLPhz0A5p1o0IV1ijTSDDNh0qKKJeCJ4oeZjGJ0gdseKKUJ+W7Z41lKNl
 DH4K8jZkkAmwkb3lzyItB6v/N/uju+A==
X-Google-Smtp-Source: AGHT+IFD9flGhLZIzipzGvL2EE/H6Stj0fsRUXDoikFOH0kiegKFbpRsXUYWuYILD6VdBjIvBn7KaQ==
X-Received: by 2002:a05:600c:1d8d:b0:440:9b1a:cd78 with SMTP id
 5b1f17b1804b1-454ccc7ffc5mr40921065e9.10.1751971431959; 
 Tue, 08 Jul 2025 03:43:51 -0700 (PDT)
Received: from localhost.localdomain (253.226.6.51.dyn.plus.net.
 [51.6.226.253]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-3b470caa1a2sm12440085f8f.42.2025.07.08.03.43.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Jul 2025 03:43:51 -0700 (PDT)
To: grub-devel@gnu.org
Subject: [RFC PATCH 3/5] arm64/xen: Allows to use xen_hypervisor and
 xen_module on x86_64-efi
Date: Tue,  8 Jul 2025 11:43:35 +0100
Message-ID: <20250708104340.20020-4-frediano.ziglio@cloud.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20250708104340.20020-1-frediano.ziglio@cloud.com>
References: <20250708104340.20020-1-frediano.ziglio@cloud.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::632;
 envelope-from=frediano.ziglio@cloud.com; helo=mail-ej1-x632.google.com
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
From: Frediano Ziglio via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Frediano Ziglio <frediano.ziglio@cloud.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Q29tcGlsZSBmb3IgeDg2XzY0IEVGSSBhcmNoaXRlY3R1cmUuCkRvIG5vdCBmaWxsIGRldmljZSB0
cmVlLCBub3QgcHJlc2VudCBmb3IgdGhpcyBhcmNoaXRlY3R1cmUuCgpTaWduZWQtb2ZmLWJ5OiBG
cmVkaWFubyBaaWdsaW8gPGZyZWRpYW5vLnppZ2xpb0BjbG91ZC5jb20+Ci0tLQogZ3J1Yi1jb3Jl
L01ha2VmaWxlLmNvcmUuZGVmICAgICAgIHwgIDIgKysKIGdydWItY29yZS9sb2FkZXIvYXJtNjQv
eGVuX2Jvb3QuYyB8IDEzICsrKysrKysrKysrKysKIDIgZmlsZXMgY2hhbmdlZCwgMTUgaW5zZXJ0
aW9ucygrKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZiBiL2dydWIt
Y29yZS9NYWtlZmlsZS5jb3JlLmRlZgppbmRleCAyNGU4Yzg0MzcuLmJiMDkxZTU0OSAxMDA2NDQK
LS0tIGEvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCisrKyBiL2dydWItY29yZS9NYWtlZmls
ZS5jb3JlLmRlZgpAQCAtMTg0OCw3ICsxODQ4LDkgQEAgbW9kdWxlID0gewogbW9kdWxlID0gewog
ICBuYW1lID0geGVuX2Jvb3Q7CiAgIGFybTY0ID0gbG9hZGVyL2FybTY0L3hlbl9ib290LmM7Cisg
IHg4Nl82NF9lZmkgPSBsb2FkZXIvYXJtNjQveGVuX2Jvb3QuYzsKICAgZW5hYmxlID0gYXJtNjQ7
CisgIGVuYWJsZSA9IHg4Nl82NF9lZmk7CiB9OwogCiBtb2R1bGUgPSB7CmRpZmYgLS1naXQgYS9n
cnViLWNvcmUvbG9hZGVyL2FybTY0L3hlbl9ib290LmMgYi9ncnViLWNvcmUvbG9hZGVyL2FybTY0
L3hlbl9ib290LmMKaW5kZXggMGQ1M2JjN2ZlLi4yOTc1YTU0NmUgMTAwNjQ0Ci0tLSBhL2dydWIt
Y29yZS9sb2FkZXIvYXJtNjQveGVuX2Jvb3QuYworKysgYi9ncnViLWNvcmUvbG9hZGVyL2FybTY0
L3hlbl9ib290LmMKQEAgLTQ2LDYgKzQ2LDExIEBAIEdSVUJfTU9EX0xJQ0VOU0UgKCJHUEx2Mysi
KTsKICAqLwogI2RlZmluZSBGRFRfTk9ERV9OQU1FX01BWF9TSVpFICAoNDkpCiAKKyN1bmRlZiBV
U0VfREVWSUNFX1RSRUUKKyNpZiBkZWZpbmVkIChfX2FhcmNoNjRfXykgfHwgZGVmaW5lZCAoX19h
cm1fXykKKyNkZWZpbmUgVVNFX0RFVklDRV9UUkVFIDEKKyNlbmRpZgorCiBzdHJ1Y3QgY29tcGF0
X3N0cmluZ19zdHJ1Y3QKIHsKICAgZ3J1Yl9zaXplX3Qgc2l6ZTsKQEAgLTkwLDYgKzk1LDcgQEAg
eGVuX2Jvb3RfYWRkcmVzc19hbGlnbiAoZ3J1Yl9hZGRyX3Qgc3RhcnQsIGdydWJfc2l6ZV90IGFs
aWduKQogICByZXR1cm4gKGFsaWduID8gKEFMSUdOX1VQIChzdGFydCwgYWxpZ24pKSA6IHN0YXJ0
KTsKIH0KIAorI2lmZGVmIFVTRV9ERVZJQ0VfVFJFRQogc3RhdGljIGdydWJfZXJyX3QKIHByZXBh
cmVfeGVuX2h5cGVydmlzb3JfcGFyYW1zICh2b2lkICp4ZW5fYm9vdF9mZHQpCiB7CkBAIC0xODUs
MTAgKzE5MSwxMiBAQCBwcmVwYXJlX3hlbl9tb2R1bGVfcGFyYW1zIChzdHJ1Y3QgeGVuX2Jvb3Rf
YmluYXJ5ICptb2R1bGUsIHZvaWQgKnhlbl9ib290X2ZkdCkKIAogICByZXR1cm4gR1JVQl9FUlJf
Tk9ORTsKIH0KKyNlbmRpZgogCiBzdGF0aWMgZ3J1Yl9lcnJfdAogZmluYWxpemVfcGFyYW1zX3hl
bl9ib290ICh2b2lkKQogeworI2lmZGVmIFVTRV9ERVZJQ0VfVFJFRQogICBzdHJ1Y3QgeGVuX2Jv
b3RfYmluYXJ5ICptb2R1bGU7CiAgIHZvaWQgKnhlbl9ib290X2ZkdDsKICAgZ3J1Yl9zaXplX3Qg
YWRkaXRpb25hbF9zaXplID0gMHgxMDAwOwpAQCAtMjQxLDYgKzI0OSw5IEBAIGZhaWw6CiAgIGdy
dWJfZmR0X3VubG9hZCAoKTsKIAogICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfSU8sICJm
YWlsZWQgdG8gaW5zdGFsbC91cGRhdGUgRkRUIik7CisjZWxzZQorICByZXR1cm4gR1JVQl9FUlJf
Tk9ORTsKKyNlbmRpZgogfQogCiAKQEAgLTMxMCw3ICszMjEsOSBAQCB4ZW5fdW5sb2FkICh2b2lk
KQogewogICBsb2FkZWQgPSBmYWxzZTsKICAgYWxsX2JpbmFyaWVzX3VubG9hZCAoKTsKKyNpZmRl
ZiBVU0VfREVWSUNFX1RSRUUKICAgZ3J1Yl9mZHRfdW5sb2FkICgpOworI2VuZGlmCiAgIGdydWJf
ZGxfdW5yZWYgKG15X21vZCk7CiAKICAgcmV0dXJuIEdSVUJfRVJSX05PTkU7Ci0tIAoyLjQzLjAK
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
