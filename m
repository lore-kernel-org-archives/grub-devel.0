Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 77F3EE81A60
	for <grub-devel@archiver.kernel.org>; Fri, 22 Sep 2023 19:35:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qjlvR-0007HT-S1; Fri, 22 Sep 2023 15:34:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qjlvQ-0007GJ-Nx
 for grub-devel@gnu.org; Fri, 22 Sep 2023 15:34:52 -0400
Received: from mail-yw1-x112a.google.com ([2607:f8b0:4864:20::112a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qjlvP-0005lI-3E
 for grub-devel@gnu.org; Fri, 22 Sep 2023 15:34:52 -0400
Received: by mail-yw1-x112a.google.com with SMTP id
 00721157ae682-59be6605e1dso32625127b3.3
 for <grub-devel@gnu.org>; Fri, 22 Sep 2023 12:34:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1695411289;
 x=1696016089; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=30bDicOACyW3vJyyWa6ED7ofk/6St7GtfdVgktqmAOw=;
 b=p2jE8q0yDKq0fa1PkTvhn6QiRCj/a12yHwgZN3btC+L8nUJ/949DFaEQ60E3O+U5ow
 YEVR65s2e0A9EIiKKemBMmzxm1F5c9PR1siwLdS3YTQO3V8mDv6TRnxahAcjvsJPsSGQ
 vdRgVMYsK7bsXlyieVHdMtDs8W71lMqhP2k8K80DStzCGgjOfKPcJCylp+yhJTu6mxP2
 JmsM0SePomWe5n9T/S5PCAa4o6gSjL1S0Jh+/6VB5AqVNVFD3YWPKwioIacBOGm9TdRS
 r3HBCMnegTsOzZXPQ08beSNsbhUjRctOVX5ElbqPEgjUhV7v/DAI+20KSx69eqAHqcaS
 RlhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1695411289; x=1696016089;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=30bDicOACyW3vJyyWa6ED7ofk/6St7GtfdVgktqmAOw=;
 b=i5baEdIo+xyXP5+mT6JgtQS3MwGf6ISxHMKybijSTBqutsFkaHkUGNYa9fnFWNbviJ
 g9sBg/1teUfO73XtvRr5Vye1ETRx1XL0I/PLbnUguG4o42/OSiEoUu58Aw1f1+DBrUg+
 HZaljlnr+amWddJrcti7IalsWd2HskwfAW9HFc9oeWSqwY2P5xJWwAQqhTeSQXg7lhzS
 hd6gc1Byi/qwZw3HHm4msbLzgHjSBPsythdj/j48mpOx29Ou8/fSUMpW5p/Y2nGkjMUJ
 IakWfJ/X+Ph0jBtnsiZgZ1hRvw+gk4JmvlpmgLM4SPJRhDUyjTL4c3Q3L+ApjSXdILGy
 pIBg==
X-Gm-Message-State: AOJu0YwZy+yplP+NvNFvl1KT0xEpyYrS24brTj2TYYxIm4CRK8rsSmXs
 N7xmF/IlJfR9xwm5tzuNfs1ITP9M7blSSiX9vQI=
X-Google-Smtp-Source: AGHT+IGylg0I2zwLaks9n3hGYbkaQJmEO+sKuFEsV8nKlqWKuNFj0jhJqDmXEk3dif1aHDJvfUkPgg==
X-Received: by 2002:a81:de45:0:b0:57a:cf8:5b4 with SMTP id
 o5-20020a81de45000000b0057a0cf805b4mr580902ywl.51.1695411288823; 
 Fri, 22 Sep 2023 12:34:48 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 p72-20020a0de64b000000b0059beb468cb3sm1050302ywe.32.2023.09.22.12.34.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 22 Sep 2023 12:34:48 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH v2 1/2] util/grub-install-common: Minor improvements to
 printing of grub-mkimage command
Date: Fri, 22 Sep 2023 14:34:17 -0500
Message-Id: <3490714f3546f5b069e29abd13f63ce3dbbc3f71.1695410939.git.development@efficientek.com>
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

VGhpcyBpcyBhIHByZXByYXRvcnkgcGF0Y2ggdG8gbWFrZSB0aGUgZm9sbG93aW5nIHBhdGNoIGxl
c3MgY2x1dHRlcmVkLiBUaGUKb25seSB2aXNpYmxlIGNoYW5nZSBtYWRlIGhlcmUgaXMgdG8gbm90
IHByaW50IGV4dHJhIHNwYWNlcyB3aGVuIGVpdGhlciBvcgpib3RoIC0tbm90ZSBvciAtLWRpc2Fi
bGUtc2hpbS1sb2NrIGFyZSBub3QgZ2l2ZW4gYW5kIHRvIG5vdCBwcmludCBhbiBleHRyYQpzcGFj
ZSBhdCB0aGUgZW5kIG9mIHRoZSBjb21tYW5kLiBUaGUgbGF0dGVyIGlzIGRvbmUgYnkgY29uc3Ry
dWN0aW5nIHRoZQp0cmFpbGluZyBhcmd1bWVudCBzdHJpbmcgd2l0aCBzcGFjZXMgaW4gZnJvbnQg
b2YgZWFjaCBhcmd1bWVudCByYXRoZXIgdGhhbgp0cmFpbGluZy4gVGhlIGFsbG9jYXRpb24gb2Yg
dGhlIGFyZ3VtZW50IHN0cmluZyBpcyBtYWRlIHByZWNpc2UsIHdoaWNoIGhhcwp0aGUgYmVuZWZp
dCBvZiBzYXZpbmcgYSBmZXcgYnl0ZXMsIGJ1dCBtb3JlIGltcG9ydGFudGx5IHNlbGYtZG9jdW1l
bnRpbmcKd2hhdCB0aGUgbmVlZGVkIGFsbG9jYXRlZCBieXRlcyBhcmUuIEFsc28sIHVubmVlZGVk
IGJyYWNlcyBhcmUgcmVtb3ZlZCBmcm9tCmFuIGlmIGJsb2NrLgoKU2lnbmVkLW9mZi1ieTogR2xl
bm4gV2FzaGJ1cm4gPGRldmVsb3BtZW50QGVmZmljaWVudGVrLmNvbT4KLS0tCiB1dGlsL2dydWIt
aW5zdGFsbC1jb21tb24uYyB8IDMyICsrKysrKysrKysrKysrKy0tLS0tLS0tLS0tLS0tLS0tCiAx
IGZpbGUgY2hhbmdlZCwgMTUgaW5zZXJ0aW9ucygrKSwgMTcgZGVsZXRpb25zKC0pCgpkaWZmIC0t
Z2l0IGEvdXRpbC9ncnViLWluc3RhbGwtY29tbW9uLmMgYi91dGlsL2dydWItaW5zdGFsbC1jb21t
b24uYwppbmRleCA1MmEyOWQxY2I4ZTAuLmY5YjkyMDFjODk0ZSAxMDA2NDQKLS0tIGEvdXRpbC9n
cnViLWluc3RhbGwtY29tbW9uLmMKKysrIGIvdXRpbC9ncnViLWluc3RhbGwtY29tbW9uLmMKQEAg
LTYxNyw2MCArNjE3LDU4IEBAIGdydWJfaW5zdGFsbF9tYWtlX2ltYWdlX3dyYXBfZmlsZSAoY29u
c3QgY2hhciAqZGlyLCBjb25zdCBjaGFyICpwcmVmaXgsCiAgIGludCBkYyA9IGRlY29tcHJlc3Nv
cnMgKCk7CiAKICAgaWYgKG1lbWRpc2tfcGF0aCkKLSAgICBzbGVuICs9IDIwICsgZ3J1Yl9zdHJs
ZW4gKG1lbWRpc2tfcGF0aCk7CisgICAgc2xlbiArPSBzaXplb2YgKCIgLS1tZW1kaXNrICcnIikg
KyBncnViX3N0cmxlbiAobWVtZGlza19wYXRoKTsKICAgaWYgKGNvbmZpZ19wYXRoKQotICAgIHNs
ZW4gKz0gMjAgKyBncnViX3N0cmxlbiAoY29uZmlnX3BhdGgpOworICAgIHNsZW4gKz0gc2l6ZW9m
ICgiIC0tY29uZmlnICcnIikgKyBncnViX3N0cmxlbiAoY29uZmlnX3BhdGgpOwogCiAgIGZvciAo
cGsgPSBwdWJrZXlzOyBwayA8IHB1YmtleXMgKyBucHVia2V5czsgcGsrKykKLSAgICBzbGVuICs9
IDIwICsgZ3J1Yl9zdHJsZW4gKCpwayk7CisgICAgc2xlbiArPSBzaXplb2YgKCIgLS1wdWJrZXkg
JyciKSArIGdydWJfc3RybGVuICgqcGspOwogCiAgIGZvciAobWQgPSBtb2R1bGVzLmVudHJpZXM7
ICptZDsgbWQrKykKLSAgICB7Ci0gICAgICBzbGVuICs9IDEwICsgZ3J1Yl9zdHJsZW4gKCptZCk7
Ci0gICAgfQorICAgIHNsZW4gKz0gc2l6ZW9mICgiICcnIikgKyBncnViX3N0cmxlbiAoKm1kKTsK
IAogICBwID0gcyA9IHhtYWxsb2MgKHNsZW4pOwogICBpZiAobWVtZGlza19wYXRoKQogICAgIHsK
KyAgICAgICpwKysgPSAnICc7CiAgICAgICBwID0gZ3J1Yl9zdHBjcHkgKHAsICItLW1lbWRpc2sg
JyIpOwogICAgICAgcCA9IGdydWJfc3RwY3B5IChwLCBtZW1kaXNrX3BhdGgpOwogICAgICAgKnAr
KyA9ICdcJyc7Ci0gICAgICAqcCsrID0gJyAnOwogICAgIH0KICAgaWYgKGNvbmZpZ19wYXRoKQog
ICAgIHsKKyAgICAgICpwKysgPSAnICc7CiAgICAgICBwID0gZ3J1Yl9zdHBjcHkgKHAsICItLWNv
bmZpZyAnIik7CiAgICAgICBwID0gZ3J1Yl9zdHBjcHkgKHAsIGNvbmZpZ19wYXRoKTsKICAgICAg
ICpwKysgPSAnXCcnOwotICAgICAgKnArKyA9ICcgJzsKICAgICB9CiAgIGZvciAocGsgPSBwdWJr
ZXlzOyBwayA8IHB1YmtleXMgKyBucHVia2V5czsgcGsrKykKICAgICB7CisgICAgICAqcCsrID0g
JyAnOwogICAgICAgcCA9IGdydWJfc3RwY3B5IChwLCAiLS1wdWJrZXkgJyIpOwogICAgICAgcCA9
IGdydWJfc3RwY3B5IChwLCAqcGspOwogICAgICAgKnArKyA9ICdcJyc7Ci0gICAgICAqcCsrID0g
JyAnOwogICAgIH0KIAogICBmb3IgKG1kID0gbW9kdWxlcy5lbnRyaWVzOyAqbWQ7IG1kKyspCiAg
ICAgeworICAgICAgKnArKyA9ICcgJzsKICAgICAgICpwKysgPSAnXCcnOwogICAgICAgcCA9IGdy
dWJfc3RwY3B5IChwLCAqbWQpOwogICAgICAgKnArKyA9ICdcJyc7Ci0gICAgICAqcCsrID0gJyAn
OwogICAgIH0KIAogICAqcCA9ICdcMCc7CiAKLSAgZ3J1Yl91dGlsX2luZm8gKCJncnViLW1raW1h
Z2UgLS1kaXJlY3RvcnkgJyVzJyAtLXByZWZpeCAnJXMnIgotCQkgICIgLS1vdXRwdXQgJyVzJyAi
CisgIGdydWJfdXRpbF9pbmZvICgiZ3J1Yi1ta2ltYWdlIC0tZGlyZWN0b3J5ICclcycgLS1wcmVm
aXggJyVzJyAtLW91dHB1dCAnJXMnIgogCQkgICIgLS1kdGIgJyVzJyAiCiAJCSAgIi0tc2JhdCAn
JXMnICIKLQkJICAiLS1mb3JtYXQgJyVzJyAtLWNvbXByZXNzaW9uICclcycgJXMgJXMgJXNcbiIs
Ci0JCSAgZGlyLCBwcmVmaXgsCi0JCSAgb3V0bmFtZSwgZHRiID8gOiAiIiwgc2JhdCA/IDogIiIs
IG1raW1hZ2VfdGFyZ2V0LAotCQkgIGNvbXBuYW1lc1tjb21wcmVzc2lvbl0sIG5vdGUgPyAiLS1u
b3RlIiA6ICIiLAotCQkgIGRpc2FibGVfc2hpbV9sb2NrID8gIi0tZGlzYWJsZS1zaGltLWxvY2si
IDogIiIsIHMpOworCQkgICItLWZvcm1hdCAnJXMnIC0tY29tcHJlc3Npb24gJyVzJyVzJXMlc1xu
IiwKKwkJICBkaXIsIHByZWZpeCwgb3V0bmFtZSwKKwkJICBkdGIgPyA6ICIiLCBzYmF0ID8gOiAi
IiwKKwkJICBta2ltYWdlX3RhcmdldCwgY29tcG5hbWVzW2NvbXByZXNzaW9uXSwKKwkJICBub3Rl
ID8gIiAtLW5vdGUiIDogIiIsCisJCSAgZGlzYWJsZV9zaGltX2xvY2sgPyAiIC0tZGlzYWJsZS1z
aGltLWxvY2siIDogIiIsIHMpOwogICBmcmVlIChzKTsKIAogICB0Z3QgPSBncnViX2luc3RhbGxf
Z2V0X2ltYWdlX3RhcmdldCAobWtpbWFnZV90YXJnZXQpOwotLSAKMi4zNC4xCgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
