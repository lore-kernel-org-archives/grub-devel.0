Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0A7E0C10F1A
	for <grub-devel@archiver.kernel.org>; Sun, 12 May 2024 14:33:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s6AFh-00060V-4o; Sun, 12 May 2024 10:32:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1s6AFe-0005zw-Ub
 for grub-devel@gnu.org; Sun, 12 May 2024 10:32:34 -0400
Received: from mail-pf1-x432.google.com ([2607:f8b0:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1s6AFd-0007Dp-FP
 for grub-devel@gnu.org; Sun, 12 May 2024 10:32:34 -0400
Received: by mail-pf1-x432.google.com with SMTP id
 d2e1a72fcca58-6f4521ad6c0so2924365b3a.0
 for <grub-devel@gnu.org>; Sun, 12 May 2024 07:32:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=axtens.net; s=google; t=1715524351; x=1716129151; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=gHLbvkExK71y6eUOdCEBgsyiRtVIA8WnqyRbldXm4yY=;
 b=cCpZJ29rWQ9RMe8Fn5B5Lg9GGtRGFL9kgYpj5P0H/OFHeSXXb/sAY6EczBTjJMRYxr
 DXVm9Om/GTVh1MNtYM4ErMg8InQ8uRj46SA21Q5XELV7bMbL1VvcReCclueN7fRN3G1g
 zM0wSZdYtTGILbNoJfvVOR1EamCVtXHAnB4rY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1715524351; x=1716129151;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=gHLbvkExK71y6eUOdCEBgsyiRtVIA8WnqyRbldXm4yY=;
 b=TQG/7a1gvs0ui3KQ8F053D0uKRyFcJRbZi2pN2BhxufUbrGpbIYDAw5f64rVa0lLbx
 DZwH+G6BFfaTMXjWghORTb+pE0u7Rv9xn8d97G0WuzXju8DNc4E7o19t16ldoJvEcFcK
 Yhoypj+Wh4/Z2dxoHTe2Io9nPv73jk0rF0frEPLUlTU13dgDANqV8oB8ivs0RKSmj9t+
 6iwFb6n4qURvv7H/RezwJiwlPlF85er/F9onAUtX98Ysj2GezCddrGXROrC5lGsF5Q67
 DrONGORRa6iJA9zKXtDpaXIm7r2OGpS/c3QLz34zYuL52fiY8fBY8iA5oIpSYwAq2x02
 jWGw==
X-Gm-Message-State: AOJu0YwNatLmUGWB8YYmX1b/ltiA4zDF3hy5YtOLuijpPvYUiY1zV0Ck
 KDxZk9T7FtW4TAmddMQdOg2KzWx6NDMQN8GxD+g2OdSvw2Ulx6N3jCwtdoJYC1FBAgkuLFQqUlx
 XfYc=
X-Google-Smtp-Source: AGHT+IFhtFnFXzM2+TnjV1HlfhR8ei7RbSUVqyiSkdoLiYC01hlRAnm4lpmk+Xv+oO2J/wdkDKqJAw==
X-Received: by 2002:a05:6a20:7fa6:b0:1ad:7ff5:cb38 with SMTP id
 adf61e73a8af0-1afde238da3mr7520880637.60.1715524351640; 
 Sun, 12 May 2024 07:32:31 -0700 (PDT)
Received: from localhost.localdomain
 ([2001:4479:e003:4301:a5ea:73b2:5d0a:9dab])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-6340ca9019esm5378612a12.50.2024.05.12.07.32.29
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sun, 12 May 2024 07:32:31 -0700 (PDT)
From: Daniel Axtens <dja@axtens.net>
To: grub-devel@gnu.org
Cc: Daniel Axtens <dja@axtens.net>
Subject: [PATCH 2/2] gzio: Properly init a table
Date: Mon, 13 May 2024 00:32:09 +1000
Message-Id: <20240512143209.44357-3-dja@axtens.net>
X-Mailer: git-send-email 2.39.3 (Apple Git-145)
In-Reply-To: <20240512143209.44357-1-dja@axtens.net>
References: <20240512143209.44357-1-dja@axtens.net>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::432;
 envelope-from=dja@axtens.net; helo=mail-pf1-x432.google.com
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QVJSQVlfU0laRSBpcyB0aGUgY291bnQgb2YgZWxlbWVudHMsIGJ1dCB0aGUgZWxlbWVudCBzaXpl
IGlzIDQgYnl0ZXMsIHNvCnRoaXMgd2FzIG9ubHkgaW5pdGluZyB0aGUgZmlyc3QgMS80dGggb2Yg
dGhlIHRhYmxlLiBEZXRlY3RlZCB3aXRoIHZhbGdyaW5kLgoKVGhpcyBzaG91bGQgb25seSBtYXR0
ZXIgaW4gZXJyb3IgcGF0aHMsIGFuZCBJJ3ZlIG5vdCBiZWVuIGFibGUgdG8gaWRlbnRpZnkKYW55
IGFjdHVhbCBtaXNiZWhhdmlvdXIgdGhhdCByZXN1bHRzIGZyb20gcmVhZGluZyBpbi1ib3VuZHMg
YnV0IHVuaW5pdGVkIGRhdGEuCgotLS0KIGdydWItY29yZS9pby9nemlvLmMgfCAyICstCiAxIGZp
bGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9n
cnViLWNvcmUvaW8vZ3ppby5jIGIvZ3J1Yi1jb3JlL2lvL2d6aW8uYwppbmRleCA4ZjIzYTE3MDUu
LjdmNzk4NTIxNCAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2lvL2d6aW8uYworKysgYi9ncnViLWNv
cmUvaW8vZ3ppby5jCkBAIC01MjIsNyArNTIyLDcgQEAgaHVmdF9idWlsZCAodW5zaWduZWQgKmIs
CS8qIGNvZGUgbGVuZ3RocyBpbiBiaXRzIChhbGwgYXNzdW1lZCA8PSBCTUFYKSAqLwogICAgIH0K
IAogICAvKiBNYWtlIGEgdGFibGUgb2YgdmFsdWVzIGluIG9yZGVyIG9mIGJpdCBsZW5ndGhzICov
Ci0gIGdydWJfbWVtc2V0ICh2LCBOX01BWCwgQVJSQVlfU0laRSAodikpOworICBncnViX21lbXNl
dCAodiwgTl9NQVgsIHNpemVvZiAodikpOwogICBwID0gYjsKICAgaSA9IDA7CiAgIGRvCi0tIAoy
LjM5LjMgKEFwcGxlIEdpdC0xNDUpCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
