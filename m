Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 107D5CA1005
	for <grub-devel@archiver.kernel.org>; Tue,  2 Sep 2025 07:19:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1utLHf-0001Ww-6s; Tue, 02 Sep 2025 03:18:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1utLHX-0001UA-4b
 for grub-devel@gnu.org; Tue, 02 Sep 2025 03:18:19 -0400
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1utLHU-0005O9-Sh
 for grub-devel@gnu.org; Tue, 02 Sep 2025 03:18:18 -0400
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-3dae49b1293so113584f8f.1
 for <grub-devel@gnu.org>; Tue, 02 Sep 2025 00:18:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1756797494; x=1757402294; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=rFl+7Q3OsKK+slo5RRo1CNfEdmS987PmlPWwu51l9Pw=;
 b=IzN2mcIUomvXAlB8TVEkYBmGO8YtaSMZDCbJUCvw2CPzBsm3XSoi5L2JQT8wbYJs3a
 JmvzRfJI+23IPv7ejGGIvV/tuAgNhZ0HUmGeLBze7A0gmD3Qk8H7ZTTmwXwEAHUi2X8g
 5eJ7iinkmXwhPK5rih1ZCNYr1s4W+poQxte3xJXfnaTkCzuoXoJKwzfk6bqDsN7G+1iA
 Rz5ba0D66gTsYzt2l/t1PVZ2wgS4TQiqxAPAsypihw2SOVJFQhachnUv3SiZjCGP8dz2
 TEeozDlQEoxMXhnFsyJ8hhyWX8Vsw2jDXAxep3nOo/fOgkajZmPTC7fufy18pi2NMN4Y
 xF7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756797494; x=1757402294;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=rFl+7Q3OsKK+slo5RRo1CNfEdmS987PmlPWwu51l9Pw=;
 b=Z6k6r9MXW8osG10g9/U1x8V0RnWVkYfMsc5OcenOivF4c79N03pkPP6MOpmzaV9TS8
 nfJqz/A2heT+BAk2zhmSW7eCNOvVKy8glCbm0KkCTCMjgWTTUbB7rF4KSurleSRnopGG
 iFmZ5NFXy2gp/5/iDNtHY8Bzcura+y9eVQRtk+kg7ZMGXRcmsKsvuqPmmzE1IF2v8RB/
 V1Hajv/pDTHYYEG/uUmRbxUqVHqqB1LGQVza9CzresQf6AiiG6UEcWlv31QeqC4V4TAu
 RHYcrEwHCrAtKK+CKqSHXKzerAhqREf/K7hTYJI/DiyHt4s76nkYUmov+wYKNU96HxcE
 MwEw==
X-Gm-Message-State: AOJu0Ywq5ubcj0I0Lu7VAjiOOJq0fFG5rXcMLtfNv6S3yWnQFt++q3q0
 PCWKd4ow7H8l2Tq3UB7tPKVFDkZlbqToOiucH+XgX6huv6GKVkgbJYQdeFl9b9xeLFZC0PjV/ss
 Xw7+Y
X-Gm-Gg: ASbGncu2pJAbyYOqw5gkeJhSN4ZcRjYKyDuePMhaCSVzYmvB4KzIuHWjdXFrrdnGYUr
 T738KqNbE6uzHddeK+F6bI4TLO+mBiSKo/cN6Glzkvz3yk1D6XJW22HCEEtPrgMiAuh8vibbm8Y
 +stH5Q5czUIwWyd0mKOyopQEtRZWvfT3zK+weKHbynP7Tvp4jLsxzvAITkn1KhZ0CTvJ60gFeJ3
 aAhGhNNc92XXrlEtW7X059KPr5ffxA3mf40tcgtUWQrbPdgy3Ttey1vcjDbyxwFyMwlZ2kNOGlD
 T0ibNPfBWlYUJYnBzCqFTisVjv2Qb/W6HnssrGgu25Qew1p5AxJcIi2HuuTSDwmzNSuwxQAD8KS
 Az8VSYkLxhox00XydvmfaQVylwhWVBCJ9WUWheuSiEhEtKSaNA6Z8
X-Google-Smtp-Source: AGHT+IHqrtsCDwrigydbCPdR74wdGgr72muqBGVvC5hTyXw/y4OgDbhnv1gnhAEt/dHn1dVk/vr+uA==
X-Received: by 2002:a05:6000:2210:b0:3ce:9872:fbc with SMTP id
 ffacd0b85a97d-3d1e08a06a3mr8307983f8f.58.1756797494176; 
 Tue, 02 Sep 2025 00:18:14 -0700 (PDT)
Received: from localhost (111-240-149-209.dynamic-ip.hinet.net.
 [111.240.149.209]) by smtp.gmail.com with UTF8SMTPSA id
 41be03b00d2f7-b4d96829a66sm9781767a12.6.2025.09.02.00.18.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 02 Sep 2025 00:18:13 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v4 02/13] crypto: Update crypto.h for libgcrypt KDF functions
Date: Tue,  2 Sep 2025 15:17:54 +0800
Message-ID: <20250902071805.2584-3-glin@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20250902071805.2584-1-glin@suse.com>
References: <20250902071805.2584-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42a;
 envelope-from=glin@suse.com; helo=mail-wr1-x42a.google.com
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

QWRkIHRoZSBmb2xsb3dpbmcgaXRlbXMgdG8gY3J5cHRvLmgKLSBtb3JlIEdQRyBlcnJvciB0eXBl
cwotIF9nY3J5X2RpZ2VzdF9zcGVjX2JsYWtlMmJfNTEyIGZvciBBcmdvbjIKLSBLREYgYWxnb3Jp
dGhtIElEcyBmb3IgQXJnb24yCi0gcHJvdG90eXBlcyBvZiAnX2djcnlfa2RmXyonIGZ1bmN0aW9u
cwoKU2lnbmVkLW9mZi1ieTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+ClJldmlld2VkLWJ5OiBW
bGFkaW1pciBTZXJiaW5lbmtvPHBoY29kZXJAZ21haWwuY29tPgotLS0KIGluY2x1ZGUvZ3J1Yi9j
cnlwdG8uaCB8IDQwICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysKIDEg
ZmlsZSBjaGFuZ2VkLCA0MCBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnVi
L2NyeXB0by5oIGIvaW5jbHVkZS9ncnViL2NyeXB0by5oCmluZGV4IGIwZDdhZGQxZC4uZDMyM2Yw
MGNlIDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIvY3J5cHRvLmgKKysrIGIvaW5jbHVkZS9ncnVi
L2NyeXB0by5oCkBAIC0zNCw2ICszNCw3IEBAIHR5cGVkZWYgZW51bQogICAgIEdQR19FUlJfQkFE
X01QSSwKICAgICBHUEdfRVJSX0JBRF9TRUNLRVksCiAgICAgR1BHX0VSUl9CQURfU0lHTkFUVVJF
LAorICAgIEdQR19FUlJfQ0FOQ0VMRUQsCiAgICAgR1BHX0VSUl9DSVBIRVJfQUxHTywKICAgICBH
UEdfRVJSX0NPTkZMSUNULAogICAgIEdQR19FUlJfREVDUllQVF9GQUlMRUQsCkBAIC00OCw2ICs0
OSw3IEBAIHR5cGVkZWYgZW51bQogICAgIEdQR19FUlJfSU5WX09QLAogICAgIEdQR19FUlJfSU5W
X1NFWFAsCiAgICAgR1BHX0VSUl9JTlZfVkFMVUUsCisgICAgR1BHX0VSUl9NQUNfQUxHTywKICAg
ICBHUEdfRVJSX01JU1NJTkdfVkFMVUUsCiAgICAgR1BHX0VSUl9OT19FTkNSWVBUSU9OX1NDSEVN
RSwKICAgICBHUEdfRVJSX05PX09CSiwKQEAgLTU5LDcgKzYxLDkgQEAgdHlwZWRlZiBlbnVtCiAg
ICAgR1BHX0VSUl9QVUJLRVlfQUxHTywKICAgICBHUEdfRVJSX1NFTEZURVNUX0ZBSUxFRCwKICAg
ICBHUEdfRVJSX1RPT19TSE9SVCwKKyAgICBHUEdfRVJSX1VOS05PV05fQUxHT1JJVEhNLAogICAg
IEdQR19FUlJfVU5TVVBQT1JURUQsCisgICAgR1BHX0VSUl9VTlNVUFBPUlRFRF9BTEdPUklUSE0s
CiAgICAgR1BHX0VSUl9XRUFLX0tFWSwKICAgICBHUEdfRVJSX1dST05HX0tFWV9VU0FHRSwKICAg
ICBHUEdfRVJSX1dST05HX1BVQktFWV9BTEdPLApAQCAtNTEyLDYgKzUxNiw3IEBAIGV4dGVybiBn
Y3J5X21kX3NwZWNfdCBfZ2NyeV9kaWdlc3Rfc3BlY19zaGExOwogZXh0ZXJuIGdjcnlfbWRfc3Bl
Y190IF9nY3J5X2RpZ2VzdF9zcGVjX3NoYTI1NjsKIGV4dGVybiBnY3J5X21kX3NwZWNfdCBfZ2Ny
eV9kaWdlc3Rfc3BlY19zaGE1MTI7CiBleHRlcm4gZ2NyeV9tZF9zcGVjX3QgX2djcnlfZGlnZXN0
X3NwZWNfY3JjMzI7CitleHRlcm4gZ2NyeV9tZF9zcGVjX3QgX2djcnlfZGlnZXN0X3NwZWNfYmxh
a2UyYl81MTI7CiBleHRlcm4gZ2NyeV9jaXBoZXJfc3BlY190IF9nY3J5X2NpcGhlcl9zcGVjX2Fl
czsKICNkZWZpbmUgR1JVQl9NRF9NRDUgKChjb25zdCBnY3J5X21kX3NwZWNfdCAqKSAmX2djcnlf
ZGlnZXN0X3NwZWNfbWQ1KQogI2RlZmluZSBHUlVCX01EX1NIQTEgKChjb25zdCBnY3J5X21kX3Nw
ZWNfdCAqKSAmX2djcnlfZGlnZXN0X3NwZWNfc2hhMSkKQEAgLTUyMCw2ICs1MjUsNDEgQEAgZXh0
ZXJuIGdjcnlfY2lwaGVyX3NwZWNfdCBfZ2NyeV9jaXBoZXJfc3BlY19hZXM7CiAjZGVmaW5lIEdS
VUJfTURfQ1JDMzIgKChjb25zdCBnY3J5X21kX3NwZWNfdCAqKSAmX2djcnlfZGlnZXN0X3NwZWNf
Y3JjMzIpCiAjZGVmaW5lIEdSVUJfQ0lQSEVSX0FFUyAoKGNvbnN0IGdjcnlfY2lwaGVyX3NwZWNf
dCAqKSAmX2djcnlfY2lwaGVyX3NwZWNfYWVzKQogCisvKiBBbGdvcml0aG0gSURzIGZvciB0aGUg
S0RGcy4gICovCitlbnVtIGdydWJfZ2NyeV9rZGZfYWxnb3MKKyAgeworICAgIEdSVUJfR0NSWV9L
REZfTk9ORSA9IDAsCisgICAgR1JVQl9HQ1JZX0tERl9BUkdPTjIgPSA2NCwKKyAgfTsKKworZW51
bSBncnViX2djcnlfa2RmX3N1YmFsZ29fYXJnb24yCisgIHsKKyAgICBHUlVCX0dDUllfS0RGX0FS
R09OMkQgID0gMCwKKyAgICBHUlVCX0dDUllfS0RGX0FSR09OMkkgID0gMSwKKyAgICBHUlVCX0dD
UllfS0RGX0FSR09OMklEID0gMgorICB9OworCit0eXBlZGVmIHN0cnVjdCBnY3J5X2tkZl9oYW5k
bGUgKmdjcnlfa2RmX2hkX3Q7CitzdHJ1Y3QgZ2NyeV9rZGZfaGFuZGxlOworc3RydWN0IGdjcnlf
a2RmX3RocmVhZF9vcHM7CisKK2dwZ19lcnJfY29kZV90CitfZ2NyeV9rZGZfb3BlbiAoZ2NyeV9r
ZGZfaGRfdCAqaGQsIGludCBhbGdvLCBpbnQgc3ViYWxnbywKKyAgICAgICAgICAgICAgICBjb25z
dCB1bnNpZ25lZCBsb25nICpwYXJhbSwgdW5zaWduZWQgaW50IHBhcmFtbGVuLAorICAgICAgICAg
ICAgICAgIGNvbnN0IHZvaWQgKmlucHV0LCBncnViX3NpemVfdCBpbnB1dGxlbiwKKyAgICAgICAg
ICAgICAgICBjb25zdCB2b2lkICpzYWx0LCBncnViX3NpemVfdCBzYWx0bGVuLAorICAgICAgICAg
ICAgICAgIGNvbnN0IHZvaWQgKmtleSwgZ3J1Yl9zaXplX3Qga2V5bGVuLAorICAgICAgICAgICAg
ICAgIGNvbnN0IHZvaWQgKmFkLCBncnViX3NpemVfdCBhZGxlbik7CisKK2dwZ19lcnJfY29kZV90
CitfZ2NyeV9rZGZfY29tcHV0ZSAoZ2NyeV9rZGZfaGRfdCBoLCBjb25zdCBzdHJ1Y3QgZ2NyeV9r
ZGZfdGhyZWFkX29wcyAqb3BzKTsKKworZ3BnX2Vycl9jb2RlX3QKK19nY3J5X2tkZl9maW5hbCAo
Z2NyeV9rZGZfaGRfdCBoLCBncnViX3NpemVfdCByZXN1bHRsZW4sIHZvaWQgKnJlc3VsdCk7CisK
K3ZvaWQKK19nY3J5X2tkZl9jbG9zZSAoZ2NyeV9rZGZfaGRfdCBoKTsKKwogLyogSW1wbGVtZW50
IFBLQ1MjNSBQQktERjIgYXMgcGVyIFJGQyAyODk4LiAgVGhlIFBSRiB0byB1c2UgaXMgSE1BQyB2
YXJpYW50CiAgICBvZiBkaWdlc3Qgc3VwcGxpZWQgYnkgTUQuICBJbnB1dHMgYXJlIHRoZSBwYXNz
d29yZCBQIG9mIGxlbmd0aCBQTEVOLAogICAgdGhlIHNhbHQgUyBvZiBsZW5ndGggU0xFTiwgdGhl
IGl0ZXJhdGlvbiBjb3VudGVyIEMgKD4gMCksIGFuZCB0aGUKLS0gCjIuNTEuMAoKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGlu
ZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9s
aXN0aW5mby9ncnViLWRldmVsCg==
