Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0E9B5CD37AA
	for <grub-devel@archiver.kernel.org>; Tue,  3 Sep 2024 17:59:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1slXoB-0007dv-4D; Tue, 03 Sep 2024 13:59:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1slXo7-0007dT-JY
 for grub-devel@gnu.org; Tue, 03 Sep 2024 13:59:12 -0400
Received: from mail-lf1-x12f.google.com ([2a00:1450:4864:20::12f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1slXo4-00085N-Sg
 for grub-devel@gnu.org; Tue, 03 Sep 2024 13:59:10 -0400
Received: by mail-lf1-x12f.google.com with SMTP id
 2adb3069b0e04-5353cd18c20so6790804e87.0
 for <grub-devel@gnu.org>; Tue, 03 Sep 2024 10:59:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1725386346; x=1725991146; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=hi60D17FtxawrhNehAJTZMxzDjyr7MFfh7on++MK0tk=;
 b=kRPBA2MazmudqOcXwH76lGbCFm0wliJYqZrVYQI7muTQBmKkXEDLsZhvHUSZGLs6rz
 Jn2FlH/xhkxmp4FbFEjlzXqsmW1OADGqfGRLPWytUTQHdy1MeDQdlTxoJ3VDZB0zkj8u
 7rgGKspNRv8rA/PlCqQMPqFMtUEf0GrA2Wla8Y8LLLBKjwVpI7/0GAe7qyIjhF/2jKT3
 SEvzX+ymfMXC6cpT4iAt2UnldJQGeD5ybB45yPmPJImpft7BPWWFIsZS3gdh7caAeIhM
 Rpz3E+uNFztKW07lHPJXUtlEA/H4qb8JYCky6cBVngYx5bwDI0wKZ5q72mUJ5YUDvFXM
 CxeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1725386346; x=1725991146;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=hi60D17FtxawrhNehAJTZMxzDjyr7MFfh7on++MK0tk=;
 b=IGoTRv6u7s5ytN9eTBitB32lfyKo5jhRSu+LyTBPTbUUBdB7Cnc1+3mCyOVph/1EjZ
 NYbf7ex+nVPrw8sPEJhjixBBF0ZP/ktfmt4ILZbtAyTEOtg+OQscvrTk5Rxc8jApiGvg
 DF+B48zgtFKAzwPF6S7qouTlp1ZBYo3tPeRYDv8RZbvGMDr6KCAmigURDhGi/dszDWo8
 S9xCP3cq69u9YlBIkYrDEaoKiw5iv/LT/2OYoPwuBULFZPGKm4YbnFUKMtz6FepegNol
 FBH3xaLw8yarna5Xq8xw66IF8NMN8Q76M78iu3F4ucJ1bldgRBzK/ZMsFf+Ggg0ysE4g
 oZYg==
X-Gm-Message-State: AOJu0YzCpht0TtkIgPtHnKXC66EB3dxynqUhV8IXDcjDBO1ZYQxDUs74
 K7d52Go4IPPowTxEHHOu4l7Su4m2gZ+nh9+9rszkSqwGUK0hqiAHhjIGm35O+JA=
X-Google-Smtp-Source: AGHT+IHfyD0C7P5xo53HYtu15S78E/b7bovQuCElB8GjxRzO3XTbyEyD6ll/kQzNFwbwP75+nYhaJA==
X-Received: by 2002:a05:6512:3a8d:b0:52f:c0ee:3b5f with SMTP id
 2adb3069b0e04-53546aef1f9mr10126929e87.10.1725386346221; 
 Tue, 03 Sep 2024 10:59:06 -0700 (PDT)
Received: from localhost ([5.166.20.5]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5354084eb16sm2067039e87.274.2024.09.03.10.59.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 03 Sep 2024 10:59:05 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v2 2/7] erofs: Replace 64-bit modulo with bitwise operations
Date: Tue,  3 Sep 2024 20:58:47 +0300
Message-Id: <20240903175852.27019-2-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240903175852.27019-1-phcoder@gmail.com>
References: <20240903175852.27019-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::12f;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x12f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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

T3RoZXJ3aXNlIGRlcGVuZGluZyBvbiBjb21waWxlciB3ZSBlbmQgdXAgd2l0aCB1bW9kZGkzIHJl
ZmVyZW5jZSBhbmQKZmFpbGVkIG1vZHVsZSBkZXBlbmRlbmN5IHJlc29sdXRpb24KClNpZ25lZC1v
ZmYtYnk6IFZsYWRpbWlyIFNlcmJpbmVua28gPHBoY29kZXJAZ21haWwuY29tPgotLS0KIGdydWIt
Y29yZS9mcy9lcm9mcy5jIHwgNCArKy0tCiAxIGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCsp
LCAyIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9mcy9lcm9mcy5jIGIvZ3J1
Yi1jb3JlL2ZzL2Vyb2ZzLmMKaW5kZXggNDZjZmMyZTVjLi5mMmE4MmU5ODggMTAwNjQ0Ci0tLSBh
L2dydWItY29yZS9mcy9lcm9mcy5jCisrKyBiL2dydWItY29yZS9mcy9lcm9mcy5jCkBAIC0zNTcs
MTMgKzM1NywxMyBAQCBlcm9mc19tYXBfYmxvY2tzX2ZsYXRtb2RlIChncnViX2ZzaGVscF9ub2Rl
X3Qgbm9kZSwKICAgICB7CiAgICAgICBpZiAoZ3J1Yl9hZGQgKGVyb2ZzX2lsb2MgKG5vZGUpLCBl
cm9mc19pbm9kZV9zaXplIChub2RlKSwgJm1hcC0+bV9wYSkgfHwKIAkgIGdydWJfYWRkIChtYXAt
Pm1fcGEsIGVyb2ZzX2lub2RlX3hhdHRyX2lib2R5X3NpemUgKG5vZGUpLCAmbWFwLT5tX3BhKSB8
fAotCSAgZ3J1Yl9hZGQgKG1hcC0+bV9wYSwgbWFwLT5tX2xhICUgYmxvY2tzeiwgJm1hcC0+bV9w
YSkpCisJICBncnViX2FkZCAobWFwLT5tX3BhLCBtYXAtPm1fbGEgJiAoYmxvY2tzeiAtIDEpLCAm
bWFwLT5tX3BhKSkKIAlyZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfT1VUX09GX1JBTkdFLCAi
bV9wYSBvdmVyZmxvdyB3aGVuIGhhbmRsaW5nIHRhaWxwYWNraW5nIik7CiAgICAgICBpZiAoZ3J1
Yl9zdWIgKGZpbGVfc2l6ZSwgbWFwLT5tX2xhLCAmbWFwLT5tX3BsZW4pKQogCXJldHVybiBncnVi
X2Vycm9yIChHUlVCX0VSUl9PVVRfT0ZfUkFOR0UsICJtX3BsZW4gb3ZlcmZsb3cgd2hlbiBoYW5k
bGluZyB0YWlscGFja2luZyIpOwogCiAgICAgICAvKiBObyBvdmVyZmxvdyBhcyBtYXAtPm1fcGxl
biA8PSBVSU5UNjRfTUFYIC0gYmxvY2tzeiArIDEuICovCi0gICAgICBpZiAoKChtYXAtPm1fcGEg
JSBibG9ja3N6KSArIG1hcC0+bV9wbGVuKSA+IGJsb2Nrc3opCisgICAgICBpZiAoKChtYXAtPm1f
cGEgJiAoYmxvY2tzeiAtIDEpKSArIG1hcC0+bV9wbGVuKSA+IGJsb2Nrc3opCiAJcmV0dXJuIGdy
dWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9GUywKICAgICAgICAgICAgICAgICAgICAgICAgICAgICJp
bmxpbmUgZGF0YSBjcm9zcyBibG9jayBib3VuZGFyeSBAIGlub2RlICUiIFBSSXVHUlVCX1VJTlQ2
NF9ULAogICAgICAgICAgICAgICAgICAgICAgICAgICAgbm9kZS0+aW5vKTsKLS0gCjIuMzkuMgoK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
