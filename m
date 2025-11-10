Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 93043CCFA1A
	for <grub-devel@archiver.kernel.org>; Mon, 10 Nov 2025 03:57:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vIJ1a-0006Sq-Bv; Sun, 09 Nov 2025 22:57:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vIJ1T-0006Ot-BW
 for grub-devel@gnu.org; Sun, 09 Nov 2025 22:56:55 -0500
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vIJ1N-0003Kv-MQ
 for grub-devel@gnu.org; Sun, 09 Nov 2025 22:56:51 -0500
Received: by mail-ej1-x631.google.com with SMTP id
 a640c23a62f3a-b7272012d30so457383366b.2
 for <grub-devel@gnu.org>; Sun, 09 Nov 2025 19:56:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1762747006;
 x=1763351806; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=hR5nx+gP6WcjHOHmxVZ4YlkkuVvpW0Vt9vxMrwKoki8=;
 b=RBUFZB4hwJyAFjXDLKED3b2oRvR9S91zmtLgOq9VDTsW1v+OQib7iBb4J4DnhxVbET
 3ipmnWF/lhmuCjfGWJfyfeuaLNSsCYU2gXx1PjVA+zHemq/sNiiPzDbjftopTWhy4+ny
 u9XwRVGEAQDGiDGxeMzbY8FjBMb+/OYb9DoWEqLTHlkDzdxGLXqpS43VYJ+6aYrx9Az8
 gg23/5EOxBLa8JUA5n6bDlMpwKJxghAkvUqe0b70rqUgIjZyul+em2E1RBYWPP34tyUs
 u6UllZgM1t4RNIyUUjzEB8llGH449RtDvBLogYZHLGfg/wp0ZNTjp6KUEkXxXppD5oO1
 BZNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1762747006; x=1763351806;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=hR5nx+gP6WcjHOHmxVZ4YlkkuVvpW0Vt9vxMrwKoki8=;
 b=akPyHdQrjigrqhzHoShvOUhe10mZSS8NOMm8FxVSTCtsnPjPdBfB/RufINVlHo0SxG
 ZQa36Qlta3RCBO+nrp77PxC9+7cycXkRsa3WYYgWa3E4wiGJnqTUOl3YXnbCPq3puUOk
 LcfpPXTIhEDIVQZ+R79CVhbf9xIZsQ9lfnzwGRcYBWJm0DLMMZCSGLKWevv+EopARfk+
 M3jgeGPjCdozL23FwxTqnuXiqxK3tj1gi/dpxc3FJ+qleXfSRThCEtpuMvwfKLc1BV9v
 uw4l76C+6+TZfrgWsJorufL8+1/f7eRlQPhUPV26zoGL7ZzReHJcWNMjWXjLlnRaukKJ
 gwEg==
X-Gm-Message-State: AOJu0YyCKjkRisIfLMp2CTEhoOk3CQO4Gtbg5Rq67vyiFy2UtQQZ8NX/
 GKq/LcKoBMtTf0ZCSR+m8cH49Yv/Bm1OTcMHFmzIL3KzXV8v6EUl2Dl5BmQ2a42FlgLVgeMuF19
 Ce3s=
X-Gm-Gg: ASbGncs/5e82uAsNX2+Ez2k6PbrxcvrUqteNInvpx0LhfS+F0t10f420mn/z7g4sNzl
 7/MU88N34YYXf5iRHCKrhoi2wQxW0LPhaXdCwZ0o1o9cW2LGZgmGfYgo2sclCQkOpdwcSi6xsJX
 14I31jMr/HOzDGYl+WREek5zoeOmw7kbbP2O22AnzQI0phebwYUv1RKsHS0oj3n2hsPWwxVFraQ
 clvX0nH78M1uT7u0v/WOnu4ZAYMgnYX2B8dM0sz9Yl47AOmaQngcB8FAUgC7jUIE/+sUDggtW5N
 uqq7UevcKS5/a944Mhsc5VDRt+cTNJiuHXBtLH/MWmIvkBZeK/8BmNsMASHPc24ZLUw/pKPEJBX
 UuDosR9Wwx9l6kql8eo+ZADJAzpe2MumCajmypHN7tFsGwH9ShxO0ZyRBVLGEduTSbwicLBBhIA
 N2Tj4sVdfx5XrnRGBHMqqkh9aB
X-Google-Smtp-Source: AGHT+IEKfRvpiHJJLwQeNCSiOpXixOWquI6MUxMkU36KnSqEfILfHw/NFbKnYbTl7+f8aDHFOpayOQ==
X-Received: by 2002:a17:906:4fd0:b0:b6d:5f02:51de with SMTP id
 a640c23a62f3a-b72e028a924mr627727666b.2.1762747006622; 
 Sun, 09 Nov 2025 19:56:46 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6411f862bd0sm10496080a12.26.2025.11.09.19.56.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 09 Nov 2025 19:56:45 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, Leo Sandoval <lsandova@redhat.com>,
 Andrew Hamilton <adhamilt@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v2 1/4] tests/erofs_test: Fix mkfs.erofs version test to not
 use process substitution bashism
Date: Sun,  9 Nov 2025 21:56:29 -0600
Message-Id: <803ca170fdee889b0a1127e25a4aa99455575cec.1762746714.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1762746714.git.development@efficientek.com>
References: <cover.1762746714.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::631;
 envelope-from=development@efficientek.com; helo=mail-ej1-x631.google.com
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

VGhlIHNoZWxsIHVzZWQgdG8gcnVuIHRoZSB0ZXN0cyBpcyBnZW5lcmFsbHkgL2Jpbi9zaCwgd2hp
Y2ggZG9lcyBub3QKc3VwcG9ydCBwcm9jZXNzIHN1YnN0aXR1dGlvbi4KCkZpeGVzOiBiOTkwZGYw
YmVmOWUgKHRlc3RzL3V0aWwvZ3J1Yi1mcy10ZXN0ZXI6IEZpeCBFUk9GUyBsYWJlbCB0ZXN0cyBp
biBncnViLWZzLXRlc3RlcikKU2lnbmVkLW9mZi1ieTogR2xlbm4gV2FzaGJ1cm4gPGRldmVsb3Bt
ZW50QGVmZmljaWVudGVrLmNvbT4KLS0tCiB0ZXN0cy91dGlsL2dydWItZnMtdGVzdGVyLmluIHwg
OCArKysrLS0tLQogMSBmaWxlIGNoYW5nZWQsIDQgaW5zZXJ0aW9ucygrKSwgNCBkZWxldGlvbnMo
LSkKCmRpZmYgLS1naXQgYS90ZXN0cy91dGlsL2dydWItZnMtdGVzdGVyLmluIGIvdGVzdHMvdXRp
bC9ncnViLWZzLXRlc3Rlci5pbgppbmRleCBjYWM1OGRhZmE4YWQuLjEwNmVkZmE4YTBmNCAxMDA2
NDQKLS0tIGEvdGVzdHMvdXRpbC9ncnViLWZzLXRlc3Rlci5pbgorKysgYi90ZXN0cy91dGlsL2dy
dWItZnMtdGVzdGVyLmluCkBAIC01OTYsMTEgKzU5NiwxMSBAQCBmb3IgTE9HU0VDU0laRSBpbiAk
KHJhbmdlICIkTUlOTE9HU0VDU0laRSIgIiRNQVhMT0dTRUNTSVpFIiAxKTsgZG8KIAkJICAgIHwg
eCJtaW5peDMiIHwgeHJlaXNlcmZzX29sZCkKIAkJICAgIE5PRlNMQUJFTD15OzsKIAkJeCJlcm9m
c18iKikKLQkJICAgIE1LRlNfRVJPRlNfVkVSU0lPTj0kKG1rZnMuZXJvZnMgLVYgMj4vZGV2L251
bGwgfCB0ciAnICcgJ1xuJyB8IGdyZXAgJ15bMC05XScpCi0JCSAgICAjIGNoZWNrIGlmIHRoZSB2
ZXJzaW9uIGlzIGF0IGxlYXN0IDEuNgotCQkgICAgaWYgWyAkKHNvcnQgLVYgPChlY2hvICIkTUtG
U19FUk9GU19WRVJTSU9OIikgPChlY2hvICIxLjYiKSB8IGhlYWQgLW4gMSkgIT0gIjEuNiIgXTsg
dGhlbgorCQkgICAgVkVSPSQobWtmcy5lcm9mcyAyPi9kZXYvbnVsbCB8IGhlYWQgLW4xIHwgKHJl
YWQgXyBWOyBlY2hvICRWKSkKKwkJICAgIGlmIFsgIiQoZWNobyAtZSAiJHtWRVJ9XG4xLjYiIHwg
c29ydCAtViB8IGhlYWQgLW4xKSIgIT0gIjEuNiIgXTsgdGhlbgogCQkJTk9GU0xBQkVMPXkKLQkJ
ICAgIGZpCisJCQl1bnNldCBGU0xBQkVMCisJCSAgICBmaTs7CiAJICAgIGVzYWMKIAogCSAgICBQ
RElSQ09NUE5VTT0yMTAKLS0gCjIuMzQuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251
Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
