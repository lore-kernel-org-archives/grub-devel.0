Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 058C2E81A62
	for <grub-devel@archiver.kernel.org>; Fri, 22 Sep 2023 19:35:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qjlvT-0007I8-Ko; Fri, 22 Sep 2023 15:34:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qjlvS-0007Hg-9I
 for grub-devel@gnu.org; Fri, 22 Sep 2023 15:34:54 -0400
Received: from mail-yw1-x112a.google.com ([2607:f8b0:4864:20::112a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qjlvQ-0005lO-7U
 for grub-devel@gnu.org; Fri, 22 Sep 2023 15:34:53 -0400
Received: by mail-yw1-x112a.google.com with SMTP id
 00721157ae682-59e8d963adbso33112347b3.0
 for <grub-devel@gnu.org>; Fri, 22 Sep 2023 12:34:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1695411290;
 x=1696016090; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=cWqwgIcwzp/1iT/yp8JIX6qSO17lta5YD5fqA1QWIzU=;
 b=WUEMo6D1Uwk7jaSPRvxGdx8XXxUkVVY7wFWrXjTxgdSttvAM+PTcvJ4YVukQM+1YOS
 liWa7pXCo5xn8f45JZCnape4fCpQYF8VVVy8k4svG3QWVveYzBmZnYeWiioCNju/WWUU
 w1OIcZgxz/y/JWLXaDVpxriGN0DdPhlPRICMHSgnSR2mtc8pgNnly9oCz5ePLj88pTGh
 AsefVvEkucRmMyeYetxy8aFDS4yeyss531Gaj9vzqCsdFqK2vD6HtnjYjrytUN3P5Cs9
 TWTfMwI5syDDhKLDs/M+/A5E/qU3hclJUkQG0n8euCE9ug99js6FwJFw8YaNWfh37iS8
 pOXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1695411290; x=1696016090;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=cWqwgIcwzp/1iT/yp8JIX6qSO17lta5YD5fqA1QWIzU=;
 b=Qhs7uYWpH+ohlhIJ9e45hgSVB0V7PDiwliwDdi9c3Ix/fTEkSaezcLa3n2ssSlphQV
 bW3ICkVqCg/gFGBbK3LBZVMXHvt9oMs4rBL+nTcIw7k41KkeDaC8yf+3w/AUOjDVMz/a
 mDRpZAyGrYcEi3L7X9ZUS9dq/H5MZ+awEK8gTpMUhEDeOPRixLSh8RvBXihotw4KDHn2
 gvPJLRhxUNMFUAQ0dx+ZfVYfvzMc4sJf6LT0D2rLItqty1IapvVxtokPTS8z3eB+BhEf
 aleA03xsNMtbyg4Zhw0PyQti3KqByBieIPnhJXqFFtlKQYV/fdY27RzssuK2uLm20LS3
 gg9Q==
X-Gm-Message-State: AOJu0YwbSf7krhvUp0uhNASE8VT1oFCVSVkTvka81G3tm3fYGv+tkb+O
 fm88oT8HMlZNhmFqn6pbhLqMoXK54ayvlENeomY=
X-Google-Smtp-Source: AGHT+IGc+Jwb+RjfyUQMy1ElhZNKco1Zc0w2GCpuq++Qch+6F+l0Ssn0rEpixzTh509tJUwP36vh3g==
X-Received: by 2002:a81:4e81:0:b0:59b:5d9a:3139 with SMTP id
 c123-20020a814e81000000b0059b5d9a3139mr606771ywb.33.1695411290423; 
 Fri, 22 Sep 2023 12:34:50 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 p72-20020a0de64b000000b0059beb468cb3sm1050302ywe.32.2023.09.22.12.34.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 22 Sep 2023 12:34:49 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH v2 2/2] util/grub-install-common: Print usable grub-mkimage
 command
Date: Fri, 22 Sep 2023 14:34:18 -0500
Message-Id: <2981e41c38ae00045ebdc67176826999d2a7868a.1695410939.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1695410939.git.development@efficientek.com>
References: <cover.1695410939.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::112a;
 envelope-from=development@efficientek.com; helo=mail-yw1-x112a.google.com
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

V2hlbiBncnViLWluc3RhbGwgaXMgcnVuIHdpdGggdGhlIHZlcmJvc2Ugb3B0aW9uLCBpdCB3aWxs
IHByaW50IGEgbG9nCm1lc3NhZ2UgaW5kaWNhdGluZyB0aGUgZ3J1Yi1ta2ltYWdlIGNvbW1hbmQg
YW5kIGFyZ3VtZW50cyB1c2VkLgpHUlVCIG5vIGxvbmdlciBjYWxscyB0aGUgZ3J1Yi1ta2ltYWdl
IGJpbmFyeSBpbnRlcm5hbGx5LCBob3dldmVyIHRoZQpjb21tYW5kIGxvZ2dlZCBpcyBhIGNvbW1h
bmQgdGhhdCBpZiBydW4gc2hvdWxkIGVmZmVjdGl2ZWx5IGJlIHdoYXQKZ3J1Yi1pbnN0YWxsIHVz
ZWQuIEhvd2V2ZXIsIGFzIHRoaXMgaGFzIGNoYW5nZWQgc29tZSBvZiB0aGUgbmV3ZXIKb3B0aW9u
cyBoYXZlIGJlZW4gaW5jb3JyZWN0bHkgYWRkZWQgc28gdGhhdCB0aGUgcHJpbnRlZCBjb21tYW5k
IGZhaWxzCndoZW4gcnVuIHNlcGFyYXRlbHkuIFRoaXMgY2hhbmdlIG1ha2VzIHRoZSBkaXNwbGF5
ZWQgY29tbWFuZCBydW4gYXMKaW50ZW5kZWQuCgpTaWduZWQtb2ZmLWJ5OiBHbGVubiBXYXNoYnVy
biA8ZGV2ZWxvcG1lbnRAZWZmaWNpZW50ZWsuY29tPgotLS0KIHV0aWwvZ3J1Yi1pbnN0YWxsLWNv
bW1vbi5jIHwgMjMgKysrKysrKysrKysrKysrKysrKy0tLS0KIDEgZmlsZSBjaGFuZ2VkLCAxOSBp
bnNlcnRpb25zKCspLCA0IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi1pbnN0
YWxsLWNvbW1vbi5jIGIvdXRpbC9ncnViLWluc3RhbGwtY29tbW9uLmMKaW5kZXggZjliOTIwMWM4
OTRlLi4wMTQ3NDE5NDVlMTUgMTAwNjQ0Ci0tLSBhL3V0aWwvZ3J1Yi1pbnN0YWxsLWNvbW1vbi5j
CisrKyBiL3V0aWwvZ3J1Yi1pbnN0YWxsLWNvbW1vbi5jCkBAIC02MjAsNiArNjIwLDEwIEBAIGdy
dWJfaW5zdGFsbF9tYWtlX2ltYWdlX3dyYXBfZmlsZSAoY29uc3QgY2hhciAqZGlyLCBjb25zdCBj
aGFyICpwcmVmaXgsCiAgICAgc2xlbiArPSBzaXplb2YgKCIgLS1tZW1kaXNrICcnIikgKyBncnVi
X3N0cmxlbiAobWVtZGlza19wYXRoKTsKICAgaWYgKGNvbmZpZ19wYXRoKQogICAgIHNsZW4gKz0g
c2l6ZW9mICgiIC0tY29uZmlnICcnIikgKyBncnViX3N0cmxlbiAoY29uZmlnX3BhdGgpOworICBp
ZiAoZHRiKQorICAgIHNsZW4gKz0gc2l6ZW9mICgiIC0tZHRiICcnIikgKyBncnViX3N0cmxlbiAo
ZHRiKTsKKyAgaWYgKHNiYXQpCisgICAgc2xlbiArPSBzaXplb2YgKCIgLS1zYmF0ICcnIikgKyBn
cnViX3N0cmxlbiAoc2JhdCk7CiAKICAgZm9yIChwayA9IHB1YmtleXM7IHBrIDwgcHVia2V5cyAr
IG5wdWJrZXlzOyBwaysrKQogICAgIHNsZW4gKz0gc2l6ZW9mICgiIC0tcHVia2V5ICcnIikgKyBn
cnViX3N0cmxlbiAoKnBrKTsKQEAgLTY0Miw2ICs2NDYsMjAgQEAgZ3J1Yl9pbnN0YWxsX21ha2Vf
aW1hZ2Vfd3JhcF9maWxlIChjb25zdCBjaGFyICpkaXIsIGNvbnN0IGNoYXIgKnByZWZpeCwKICAg
ICAgIHAgPSBncnViX3N0cGNweSAocCwgY29uZmlnX3BhdGgpOwogICAgICAgKnArKyA9ICdcJyc7
CiAgICAgfQorICBpZiAoZHRiKQorICAgIHsKKyAgICAgICpwKysgPSAnICc7CisgICAgICBwID0g
Z3J1Yl9zdHBjcHkgKHAsICItLWR0YiAnIik7CisgICAgICBwID0gZ3J1Yl9zdHBjcHkgKHAsIGR0
Yik7CisgICAgICAqcCsrID0gJ1wnJzsKKyAgICB9CisgIGlmIChzYmF0KQorICAgIHsKKyAgICAg
ICpwKysgPSAnICc7CisgICAgICBwID0gZ3J1Yl9zdHBjcHkgKHAsICItLXNiYXQgJyIpOworICAg
ICAgcCA9IGdydWJfc3RwY3B5IChwLCBkdGIpOworICAgICAgKnArKyA9ICdcJyc7CisgICAgfQog
ICBmb3IgKHBrID0gcHVia2V5czsgcGsgPCBwdWJrZXlzICsgbnB1YmtleXM7IHBrKyspCiAgICAg
ewogICAgICAgKnArKyA9ICcgJzsKQEAgLTY2MSwxMSArNjc5LDggQEAgZ3J1Yl9pbnN0YWxsX21h
a2VfaW1hZ2Vfd3JhcF9maWxlIChjb25zdCBjaGFyICpkaXIsIGNvbnN0IGNoYXIgKnByZWZpeCwK
ICAgKnAgPSAnXDAnOwogCiAgIGdydWJfdXRpbF9pbmZvICgiZ3J1Yi1ta2ltYWdlIC0tZGlyZWN0
b3J5ICclcycgLS1wcmVmaXggJyVzJyAtLW91dHB1dCAnJXMnIgotCQkgICIgLS1kdGIgJyVzJyAi
Ci0JCSAgIi0tc2JhdCAnJXMnICIKLQkJICAiLS1mb3JtYXQgJyVzJyAtLWNvbXByZXNzaW9uICcl
cyclcyVzJXNcbiIsCisJCSAgIiAtLWZvcm1hdCAnJXMnIC0tY29tcHJlc3Npb24gJyVzJyVzJXMl
c1xuIiwKIAkJICBkaXIsIHByZWZpeCwgb3V0bmFtZSwKLQkJICBkdGIgPyA6ICIiLCBzYmF0ID8g
OiAiIiwKIAkJICBta2ltYWdlX3RhcmdldCwgY29tcG5hbWVzW2NvbXByZXNzaW9uXSwKIAkJICBu
b3RlID8gIiAtLW5vdGUiIDogIiIsCiAJCSAgZGlzYWJsZV9zaGltX2xvY2sgPyAiIC0tZGlzYWJs
ZS1zaGltLWxvY2siIDogIiIsIHMpOwotLSAKMi4zNC4xCgoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1k
ZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwK
