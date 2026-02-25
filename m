Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E9791F55436
	for <grub-devel@archiver.kernel.org>; Wed, 25 Feb 2026 00:50:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vv35w-0005OQ-27; Tue, 24 Feb 2026 19:49:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vv35h-0005MB-OB
 for grub-devel@gnu.org; Tue, 24 Feb 2026 19:49:27 -0500
Received: from mail-qv1-xf2a.google.com ([2607:f8b0:4864:20::f2a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vv35g-0004AA-BQ
 for grub-devel@gnu.org; Tue, 24 Feb 2026 19:49:25 -0500
Received: by mail-qv1-xf2a.google.com with SMTP id
 6a1803df08f44-8947e17968eso66666496d6.0
 for <grub-devel@gnu.org>; Tue, 24 Feb 2026 16:49:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1771980561; x=1772585361; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=7Ji102HwmtVMxyJiLhhWGXbKAY/hbbZQTjSw1oqOCYg=;
 b=PkQ27uzYENLA5qEmfJ2E6uwP1wCHpS3Ic2Z4otJ3YTdLsovgEfkUFitCDho9XCnLm7
 2qWCioN5511SXgUR/MNVyShUaDpJCazfGYG8jeUT0K2OGVnrtP2kRHlVc6JyCQVmKR9f
 Wkqh1+u4I0dPOiX+x6QxcPn96aE/7x+wUfNrejuZ9MpZq8kiYvh9slmMJArYy3RnaAIk
 ecjobwB3S9eW0hkuhs5NfWzlmdQQ1fdSeiukwl1JvI8ddc8ICYIqqncLCEIA8RX8AYgg
 gOT5drikibF8iBosY+V35mSpiprzPiY33Nin42eZj8aWV00iCVf30mYM1lZEHOqQMNfm
 yNLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1771980561; x=1772585361;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=7Ji102HwmtVMxyJiLhhWGXbKAY/hbbZQTjSw1oqOCYg=;
 b=VMUpK9F2WBdlvnNlC81zn0bRTdxC7nqHrzAWJK4Bz/NV4nWTDwhOSKywxomkgJiSTb
 5mO7mDhfmeHozamYWi5jAXpz4IUUxL02SHprX+kB32tKC8WpiXZC0k29n8jUBaW0bN1m
 kq/TRRIxCftp2SZexOheiEn+wBl/+aFLSD61kkjBULCZTcW80wAzZGdbQ7xT/7NvThLL
 FsmSYg/BNaTa4v+/bhAJw0lSFNfeWR4gdEvLI0uqWzwXN+yDjnlRZ1nrlQmSptm1Dtlf
 TfDSSGwrlKAN09DDfAhk+5L1v9Go1W16J7aP7pXVXif6R0imTBS1aU6P7Gll/+MKa71d
 1yFg==
X-Gm-Message-State: AOJu0YwOfP6m535SzyuLAh80lDLeeV5L+VZ+Ihpjh4DWvyHB5WZIS+wz
 8aySnPX1Mt5lwqMeWr4RsFFlrVEmrI4lglWvEbb8efd+ptzMcjilioRVGq/snw==
X-Gm-Gg: ATEYQzyIWzc3xK/nUxJhUT3VCWDQODv+J+Bi8r/dYBVzAmmtMhLrVrUNQkQ8ehu7RAr
 mAw2rMQElftgwRByGEfvsRvZ570pk8gxTmg/DH+5G9uiQ3A2JOY4Vm8mkkvTu+iqDtAL33YJewI
 J9DcRJt4kR+e8eHG6SPKUM2I/fwLsgOLof5NG+NGZj7hx8J3v3oa+v6nloU8CkvCOaIaTj/Gaph
 9TP2KupNX3uQ9M2n2a6m2EcBkw98qw2Xkzef/xi5ZGcaPZmzECY3yamCBs6GxL7scTMpWoZDRzF
 4Z26gWM7JwUUzdBkM0XNqcDJWZT1JM8DfB1lB2N2RPKtAKGNSsDW6ephaqEPzPONGarWbreXbxY
 fTfw8/KcRoYkIDwecwrmwk0zDT7jiAzNcnL3fsOasTPDK5n/x5B56bZQwvhoWWE1YB6La/4rT4u
 Sr+EL47kX2L4/boJcRVmDahfWXzmvhhDGOj0I=
X-Received: by 2002:a05:6214:40d:b0:894:5989:7f7f with SMTP id
 6a1803df08f44-89979e32161mr214727416d6.2.1771980561314; 
 Tue, 24 Feb 2026 16:49:21 -0800 (PST)
Received: from localhost.localdomain ([2602:47:d950:ab00:9e6b:ff:fe52:2d0a])
 by smtp.googlemail.com with ESMTPSA id
 6a1803df08f44-8997c8adf68sm103190396d6.20.2026.02.24.16.49.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 24 Feb 2026 16:49:20 -0800 (PST)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org
Cc: Nicholas Vinson <nvinson234@gmail.com>,
	dkiper@net-space.pl
Subject: [PATCH v2 3/4] util/probe.c: save strrchr() ret val to const data ptr.
Date: Tue, 24 Feb 2026 19:48:41 -0500
Message-ID: <3b48488eb8598e32eb943e03ec34d37a8041363c.1771980262.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1771980262.git.nvinson234@gmail.com>
References: <cover.1771980262.git.nvinson234@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2a;
 envelope-from=nvinson234@gmail.com; helo=mail-qv1-xf2a.google.com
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
