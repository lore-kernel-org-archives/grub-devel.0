Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 41C1DEF99EA
	for <grub-devel@archiver.kernel.org>; Sat, 14 Feb 2026 00:19:22 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vr3N8-0000In-HX; Fri, 13 Feb 2026 19:18:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vr3N6-0000If-SF
 for grub-devel@gnu.org; Fri, 13 Feb 2026 19:18:52 -0500
Received: from mail-qt1-x82d.google.com ([2607:f8b0:4864:20::82d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vr3N5-00015a-FP
 for grub-devel@gnu.org; Fri, 13 Feb 2026 19:18:52 -0500
Received: by mail-qt1-x82d.google.com with SMTP id
 d75a77b69052e-501488a12cbso16601981cf.3
 for <grub-devel@gnu.org>; Fri, 13 Feb 2026 16:18:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1771028330; x=1771633130; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=7Ji102HwmtVMxyJiLhhWGXbKAY/hbbZQTjSw1oqOCYg=;
 b=M8FGNEXnffkCRecAK5YeFUJjAybv8RwXpejylMfcSDBdOG08Y3heuvlM2OiV7123Re
 B/7pdt5aW2/+wyPXXSYf0wOvfsCp1pPnpxbozv4LeTARj502+ngVKySyRHjHFY2hoNFN
 qKyA/LdlRKkaxVsJsU9gkOJrEDJZ+BHyktzTsCRZlFbtV2FV4ZjpzIjBrrdefqQDPAKj
 aRmpntgUDMvfBzMxJf+fXMDLwQ3rV2o802xe/9sCi+59kiMBYuxTV+YqHHelxbbqmgiT
 wLqZ8zCwmSPueMF52EUT8m5TCWJ0ZtXAmz8tV8BtA+QKttXqaD7Pi+aq4eL8F/lt8q9S
 KQWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1771028330; x=1771633130;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=7Ji102HwmtVMxyJiLhhWGXbKAY/hbbZQTjSw1oqOCYg=;
 b=W1rx3oMO4/uZh8+fRUptXkRnQtBdirwj44RKhDKsK73TNmOT+HGvcFcAnk0xmW5LDq
 pW4GyIM484Mb23QSg3/I7L7i5qePioVitWGTEZrDy8QrLkwav7rSHBImEgC3Pti8lHCP
 zI0sR06ZqEcG5aYltAzwb+ZnyRr9WhvJyjOwP5aZmpNDqN6vaq8NABSBKvdSqsz1ubMY
 4QSKqWIhQD0Y9fMpvK6zNTHePDCxLY3zExlAoTdu+t/pLUwUrnlo3gmtRe/V0lrsfXmy
 f9bUewfTf3Fwxb5og5c0wSE37ieRRrNrKxlIDb7Y0m0dIR2AflO5WWMOyYlFPT19n4Lb
 QxGw==
X-Gm-Message-State: AOJu0Yw0Xg6LJCGsPTaXRtAOcw5OnoGMVhAQuxt5nNvTITbyhTuK31BP
 mcq7H7BL8uzHxxW611FoMLscwqK6bSELGxKWrmV6dfJYYP4TzvK80P8zb4elxQ==
X-Gm-Gg: AZuq6aJ4g+hrxa7bLNZksNtK6Y7OUF3EbO7qxQ3ndvGP+7/BnAj3Jwyt3ufpICHVMPY
 a5hjFRz/BKl9Any+B4MBkmhnYD8UKfLq0LcFI+aNsW/pN9IF2+myEeAdYkCSj39cPSFH5Y9Nvc9
 OtXVU8FMxEJlHNH9hb/OfA3U9xt09MJMAxb1WV6kgXGnOlZk2jAmbKnHUrJEb+591oF+T/54orc
 isARB0zBCo7rqFdMcxS0ALcWvA1BBMmLoWnCTY132rFj6YLpcyBP7Qxdy4ho8G++4suOxTbPSdB
 2CIAaWWEWvCZbKoaG2sEOifWZjGr1tCStY38baVF8ihY+/axJnAe+KTXcv9RcFKtDzbt+JLvnt8
 Gl3TMPVr5H49A4VzrihNuOhYdWDdZ7OV1zc1sdC9EhF5hrPu9lU52akQQ3W60j56eTbQRcjzU0B
 DPDTDFga9WMmbRkcJbKMcBUkxVAgUZrieG5OI=
X-Received: by 2002:ac8:7d14:0:b0:502:9866:7547 with SMTP id
 d75a77b69052e-506a8329533mr54773441cf.43.1771028330381; 
 Fri, 13 Feb 2026 16:18:50 -0800 (PST)
Received: from localhost.localdomain ([2602:47:d950:ab00:9e6b:ff:fe52:2d0a])
 by smtp.googlemail.com with ESMTPSA id
 d75a77b69052e-50684b6b576sm79224381cf.21.2026.02.13.16.18.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 13 Feb 2026 16:18:48 -0800 (PST)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org,
	dkiper@net-space.pl
Cc: Nicholas Vinson <nvinson234@gmail.com>
Subject: [PATCH 2/3] util/probe.c: save strrchr() ret val to const data ptr.
Date: Fri, 13 Feb 2026 19:18:44 -0500
Message-ID: <8402efc00344f90223b91b7a660e15c064de227c.1771026876.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1771026876.git.nvinson234@gmail.com>
References: <cover.1771026876.git.nvinson234@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::82d;
 envelope-from=nvinson234@gmail.com; helo=mail-qt1-x82d.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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

V2l0aCBnbGliYy0yLjQzIGltcGxlbWVudGluZyB0aGUgQzIzIHN0YW5kYXJkLCBzdHJyY2hyKCkg
bm93IHJldHVybnMKJ2NvbnN0IGNoYXIgKicgd2hlbiBpdHMgZmlyc3QgYWdydW1lbnQgaXMgJ2Nv
bnN0IGNoYXIgKicuCgpUaGUgZml4IGlzIHVwZGF0ZSBhbGwgcG9pbnRlcnMgcmVjZWl2aW5nIHN0
cnJjaHIoKSdzIHJldHVybiB2YWx1ZSBzbwp0aGF0IHRoZXkgYXJlIG5vdyAnY29uc3QgY2hhciAq
JyBpbnN0ZWFkIG9mICdjaGFyIConLgoKU2lnbmVkLW9mZi1ieTogTmljaG9sYXMgVmluc29uIDxu
dmluc29uMjM0QGdtYWlsLmNvbT4KLS0tCiB1dGlsL3Byb2JlLmMgfCA2ICsrKy0tLQogMSBmaWxl
IGNoYW5nZWQsIDMgaW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS91
dGlsL3Byb2JlLmMgYi91dGlsL3Byb2JlLmMKaW5kZXggODFkOTFjZjU5Li5hOTE1OGQ2NDAgMTAw
NjQ0Ci0tLSBhL3V0aWwvcHJvYmUuYworKysgYi91dGlsL3Byb2JlLmMKQEAgLTcwLDcgKzcwLDcg
QEAgY2hhciAqCiBncnViX3V0aWxfZ3Vlc3NfYmlvc19kcml2ZSAoY29uc3QgY2hhciAqb3JpZ19w
YXRoKQogewogICBjaGFyICpjYW5vbjsKLSAgY2hhciAqcHRyOworICBjb25zdCBjaGFyICpwdHI7
CiAgIGNhbm9uID0gZ3J1Yl9jYW5vbmljYWxpemVfZmlsZV9uYW1lIChvcmlnX3BhdGgpOwogICBp
ZiAoIWNhbm9uKQogICAgIHJldHVybiBOVUxMOwpAQCAtOTksNyArOTksNyBAQCBjaGFyICoKIGdy
dWJfdXRpbF9ndWVzc19lZmlfZHJpdmUgKGNvbnN0IGNoYXIgKm9yaWdfcGF0aCkKIHsKICAgY2hh
ciAqY2Fub247Ci0gIGNoYXIgKnB0cjsKKyAgY29uc3QgY2hhciAqcHRyOwogICBjYW5vbiA9IGdy
dWJfY2Fub25pY2FsaXplX2ZpbGVfbmFtZSAob3JpZ19wYXRoKTsKICAgaWYgKCFjYW5vbikKICAg
ICByZXR1cm4gTlVMTDsKQEAgLTEyOCw3ICsxMjgsNyBAQCBjaGFyICoKIGdydWJfdXRpbF9ndWVz
c19iYXJlbWV0YWxfZHJpdmUgKGNvbnN0IGNoYXIgKm9yaWdfcGF0aCkKIHsKICAgY2hhciAqY2Fu
b247Ci0gIGNoYXIgKnB0cjsKKyAgY29uc3QgY2hhciAqcHRyOwogICBjYW5vbiA9IGdydWJfY2Fu
b25pY2FsaXplX2ZpbGVfbmFtZSAob3JpZ19wYXRoKTsKICAgaWYgKCFjYW5vbikKICAgICByZXR1
cm4gTlVMTDsKLS0gCjIuNTMuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
