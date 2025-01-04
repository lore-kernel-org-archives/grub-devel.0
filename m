Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E6010E77197
	for <grub-devel@archiver.kernel.org>; Sat,  4 Jan 2025 08:59:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tTzzj-00049h-5B; Sat, 04 Jan 2025 03:58:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tTzzh-00049Y-VH
 for grub-devel@gnu.org; Sat, 04 Jan 2025 03:58:53 -0500
Received: from mail-qt1-x82b.google.com ([2607:f8b0:4864:20::82b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tTzzg-0000Ch-Gu
 for grub-devel@gnu.org; Sat, 04 Jan 2025 03:58:53 -0500
Received: by mail-qt1-x82b.google.com with SMTP id
 d75a77b69052e-4679eacf25cso70053781cf.3
 for <grub-devel@gnu.org>; Sat, 04 Jan 2025 00:58:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1735981130;
 x=1736585930; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=pX7p8QSQ6wTcNZjv3nuK3WQAb6M4GzN0TgKJ/E7Z5Xo=;
 b=mU2nW/RPYwYYnZLxsLD79UjAVu66oVuMRzl4LWh3Dm3sSizDWxksCYa2D27PqG8e/H
 QpRGTgpJZ6lvV8ZziWzy5bKZPoSpK+FKbgKJ0nn3H9LIFKG72eZdJYcM7liINOWgGkgK
 L2jGY+PPbiC3ogdZjFTQ1ECXz8ZxDNAZBwrqytGWp3XtHjhzjCT6ZEsKKguALvZa4JLB
 SuWv/tvSbi3SaQohB7sJl3HJHoaa4MYjw4b//cyzp+McK/8lRaxIfAtieC000US+xPy2
 OutHN2fbDAxIkbCdLcmNiEPhOJHLSw+xFPfPKwT8R4RSihUZ2+/uCMftLw1wGCIxCLYj
 ierA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1735981131; x=1736585931;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=pX7p8QSQ6wTcNZjv3nuK3WQAb6M4GzN0TgKJ/E7Z5Xo=;
 b=ugInnNM7cI0CXMuTy/VnTjaZrGbD/r7VUSchIKum2o3tnHAzmrMa4c3L/Da2iqpkGd
 laI6+3DtYu70KBscQLXbBiMJuNMAV+H3zgBFSJPjykILzGnp+fvfZYbFg9N9mPuULwAI
 2SkGEEovRaW6z9XLTe9y3/GsIgrlo1NFl7TQ2pF8yD9kFs1O5QA0JXNOr4Y6QJaJ8QJr
 8TDMiAp8UfaH6sw+6HL8PWEqEqxzsfhFsS+97cqqZiq6Bv+EHjxNpvLtsCHKsmMxDGRp
 84vrmz4gynypVgk5Y4jlD4a3QHx4n9FPN6ArcSNud1xFMGY5ScmOIF9izmeYcPcnU0PE
 TnZQ==
X-Gm-Message-State: AOJu0YyJ+A1HdmhOHWKM+9TaWJAdOquZXpv/3fGsrwa1eKHjv98rh/l6
 OcYcBD8hji9NqmaqFytEOePzst0AcZmbZEtlLPFUapJ+MixiYNAvYGr9TI9HYkKFhRyGyRAIgac
 =
X-Gm-Gg: ASbGncv5BLNEDtcEuFYVuQG7WxOd1ShGylDgaJltcVKYERpPbpXEdHd+h1AuDU+SMNo
 RD0cKDK72HMOu1mqbZksLpMKa7/Gl6n8SyiJnbaIuXxvY2rmGYuknTMjO9N1RX1eSvTlBWoMQqm
 6MDE6+6dOSn9PVqRq4UDFqB1HJvf+fELN7Tn5BYD4k8HiPAKDUCdEkX1xRSCWXRxyEJ3Ri77mRf
 +AtkDk7WXrWOL+JMpOlSOHb0w09xnUXtGPUhQLTwnrz5JoOf63XsGvGhVg+mTD8P/UqtTGvqoVQ
 Pg==
X-Google-Smtp-Source: AGHT+IFawFnvqFDWzTN/2dGf5XGn/PO6ax9gCCVcNkze+McbrK38k10xL/8mm2Oxcea6kH/whhyIUA==
X-Received: by 2002:ac8:7c4f:0:b0:467:54e5:ceaa with SMTP id
 d75a77b69052e-46a4a8b6c0cmr899050171cf.9.1735981130619; 
 Sat, 04 Jan 2025 00:58:50 -0800 (PST)
Received: from localhost.localdomain ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-46a3e67e461sm153184371cf.24.2025.01.04.00.58.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 04 Jan 2025 00:58:49 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Vladimir Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v3 2/6] commands/ls: Merge print_files_long and print_files
 into print_file
Date: Sat,  4 Jan 2025 02:58:24 -0600
Message-Id: <3192dc2471d0e180c9f89a08b87971254053068e.1735980571.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1735980571.git.development@efficientek.com>
References: <cover.1735980571.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::82b;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82b.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

U2ltcGxpZnkgdGhlIGNvZGUgYnkgcmVtb3ZpbmcgbG9naWMgYXJvdW5kIHdoaWNoIGZpbGUgcHJp
bnRlciB0byBjYWxsLgoKU2lnbmVkLW9mZi1ieTogR2xlbm4gV2FzaGJ1cm4gPGRldmVsb3BtZW50
QGVmZmljaWVudGVrLmNvbT4KLS0tCiBncnViLWNvcmUvY29tbWFuZHMvbHMuYyB8IDM1ICsrKysr
KysrKysrKy0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tCiAxIGZpbGUgY2hhbmdlZCwgMTIgaW5zZXJ0
aW9ucygrKSwgMjMgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRz
L2xzLmMgYi9ncnViLWNvcmUvY29tbWFuZHMvbHMuYwppbmRleCA5ZTY5YjE5MzcxZDUuLjQzZWU2
YWNhMDg1YSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2xzLmMKKysrIGIvZ3J1Yi1j
b3JlL2NvbW1hbmRzL2xzLmMKQEAgLTg5LDI0ICs4OSwxMiBAQCBzdHJ1Y3QgZ3J1Yl9sc19saXN0
X2ZpbGVzX2N0eAogICBjaGFyICpkaXJuYW1lOwogICBpbnQgYWxsOwogICBpbnQgaHVtYW47Cisg
IGludCBsb25nbGlzdDsKIH07CiAKIC8qIEhlbHBlciBmb3IgZ3J1Yl9sc19saXN0X2ZpbGVzLiAg
Ki8KIHN0YXRpYyBpbnQKLXByaW50X2ZpbGVzIChjb25zdCBjaGFyICpmaWxlbmFtZSwgY29uc3Qg
c3RydWN0IGdydWJfZGlyaG9va19pbmZvICppbmZvLAotCSAgICAgdm9pZCAqZGF0YSkKLXsKLSAg
c3RydWN0IGdydWJfbHNfbGlzdF9maWxlc19jdHggKmN0eCA9IGRhdGE7Ci0KLSAgaWYgKGN0eC0+
YWxsIHx8IGZpbGVuYW1lWzBdICE9ICcuJykKLSAgICBncnViX3ByaW50ZiAoIiVzJXMgIiwgZmls
ZW5hbWUsIGluZm8tPmRpciA/ICIvIiA6ICIiKTsKLQotICByZXR1cm4gMDsKLX0KLQotLyogSGVs
cGVyIGZvciBncnViX2xzX2xpc3RfZmlsZXMuICAqLwotc3RhdGljIGludAotcHJpbnRfZmlsZXNf
bG9uZyAoY29uc3QgY2hhciAqZmlsZW5hbWUsIGNvbnN0IHN0cnVjdCBncnViX2Rpcmhvb2tfaW5m
byAqaW5mbywKK3ByaW50X2ZpbGUgKGNvbnN0IGNoYXIgKmZpbGVuYW1lLCBjb25zdCBzdHJ1Y3Qg
Z3J1Yl9kaXJob29rX2luZm8gKmluZm8sCiAJCSAgdm9pZCAqZGF0YSkKIHsKICAgc3RydWN0IGdy
dWJfbHNfbGlzdF9maWxlc19jdHggKmN0eCA9IGRhdGE7CkBAIC0xMTQsNiArMTAyLDEyIEBAIHBy
aW50X2ZpbGVzX2xvbmcgKGNvbnN0IGNoYXIgKmZpbGVuYW1lLCBjb25zdCBzdHJ1Y3QgZ3J1Yl9k
aXJob29rX2luZm8gKmluZm8sCiAgIGlmICgoISBjdHgtPmFsbCkgJiYgKGZpbGVuYW1lWzBdID09
ICcuJykpCiAgICAgcmV0dXJuIDA7CiAKKyAgaWYgKCEgY3R4LT5sb25nbGlzdCkKKyAgICB7Cisg
ICAgICBncnViX3ByaW50ZiAoIiVzJXMgIiwgZmlsZW5hbWUsIGluZm8tPmRpciA/ICIvIiA6ICIi
KTsKKyAgICAgIHJldHVybiAwOworICAgIH0KKwogICBpZiAoISBpbmZvLT5kaXIpCiAgICAgewog
ICAgICAgZ3J1Yl9maWxlX3QgZmlsZTsKQEAgLTIxNywxMyArMjExLDExIEBAIGdydWJfbHNfbGlz
dF9maWxlcyAoY2hhciAqZGlybmFtZSwgaW50IGxvbmdsaXN0LCBpbnQgYWxsLCBpbnQgaHVtYW4p
CiAgICAgICBzdHJ1Y3QgZ3J1Yl9sc19saXN0X2ZpbGVzX2N0eCBjdHggPSB7CiAJLmRpcm5hbWUg
PSBkaXJuYW1lLAogCS5hbGwgPSBhbGwsCi0JLmh1bWFuID0gaHVtYW4KKwkuaHVtYW4gPSBodW1h
biwKKwkubG9uZ2xpc3QgPSBsb25nbGlzdAogICAgICAgfTsKIAotICAgICAgaWYgKGxvbmdsaXN0
KQotCShmcy0+ZnNfZGlyKSAoZGV2LCBwYXRoLCBwcmludF9maWxlc19sb25nLCAmY3R4KTsKLSAg
ICAgIGVsc2UKLQkoZnMtPmZzX2RpcikgKGRldiwgcGF0aCwgcHJpbnRfZmlsZXMsICZjdHgpOwor
ICAgICAgKGZzLT5mc19kaXIpIChkZXYsIHBhdGgsIHByaW50X2ZpbGUsICZjdHgpOwogCiAgICAg
ICBpZiAoZ3J1Yl9lcnJubyA9PSBHUlVCX0VSUl9CQURfRklMRV9UWVBFCiAJICAmJiBwYXRoW2dy
dWJfc3RybGVuIChwYXRoKSAtIDFdICE9ICcvJykKQEAgLTI0NywxMCArMjM5LDcgQEAgZ3J1Yl9s
c19saXN0X2ZpbGVzIChjaGFyICpkaXJuYW1lLCBpbnQgbG9uZ2xpc3QsIGludCBhbGwsIGludCBo
dW1hbikKIAkgICAgZ290byBmYWlsOwogCiAJICBncnViX21lbXNldCAoJmluZm8sIDAsIHNpemVv
ZiAoaW5mbykpOwotCSAgaWYgKGxvbmdsaXN0KQotCSAgICBwcmludF9maWxlc19sb25nIChwLCAm
aW5mbywgJmN0eCk7Ci0JICBlbHNlCi0JICAgIHByaW50X2ZpbGVzIChwLCAmaW5mbywgJmN0eCk7
CisJICBwcmludF9maWxlIChwLCAmaW5mbywgJmN0eCk7CiAKIAkgIGdydWJfZnJlZSAoY3R4LmRp
cm5hbWUpOwogCX0KLS0gCjIuMzQuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
