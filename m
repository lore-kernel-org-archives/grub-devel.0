Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 929D9C2BBCA
	for <grub-devel@archiver.kernel.org>; Fri, 28 Jun 2024 08:21:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sN6pY-0004wC-2F; Fri, 28 Jun 2024 04:19:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sN6pV-0004uz-4d
 for grub-devel@gnu.org; Fri, 28 Jun 2024 04:19:37 -0400
Received: from mail-lj1-x231.google.com ([2a00:1450:4864:20::231])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sN6pR-0000Ex-T0
 for grub-devel@gnu.org; Fri, 28 Jun 2024 04:19:36 -0400
Received: by mail-lj1-x231.google.com with SMTP id
 38308e7fff4ca-2ec61eeed8eso3514641fa.0
 for <grub-devel@gnu.org>; Fri, 28 Jun 2024 01:19:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1719562771; x=1720167571; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=nJxqIXra/QV5XMGr4ewLjpeIWiKqk5Ga//9gzrxuIno=;
 b=TLQFUfejX90mLh5L1v5j23j/smf6QfC4/ZOf7CJwI98PwGeRJfXGL+m9ShQU/FoRsY
 9MKkHmZy/ToZwZEkvRn9p8/UbIdLL4catKCtPV96Rk32QCEr5+TZ5OKjY8log2o8XYxT
 AsVD83X7wJOlYglOvAboQC800gR3nKGW7BZA7RRru194PMY060J228iRXD973Z35A8P1
 lIQ/zax6Nq7pWXWofgB8cW12DmBBmkwYMHJj+Or5IlTdoIX0lTPJEwRmeHFbt7K6KR/3
 jmyPFavwjz1P3BLhxjZKFoa96lsTeiBMx94rSCNp8r1uPlBg8ULXE3roe5U73Z5HQUHl
 R+Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1719562771; x=1720167571;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=nJxqIXra/QV5XMGr4ewLjpeIWiKqk5Ga//9gzrxuIno=;
 b=ufwZcX0h06SRtjtA4g7nTixYinC2jf0RoFoDX1+FEeEA+fCeQb4hvP4qxX2KCwNO/R
 tvvbdpMI/etYdcz2gUjjxpmfGOtSAD+BLBDdNqYkjmfzECkJKGnb0EjKyC2A9dNmuJcK
 oWyO9Xtr0mgGq7PQq+GZZGnscUNjap51AI3CrbwypOMcNFr/fEn/ynAXzEwvD9jlNKC6
 gZd0HESvz4SiqW9hWyHUmJotHk9x0ikfjgyYhOB23LP5A4t3VCnia+N7cBjtIY977kJG
 Vi0XXlhlFUdKLHuKKCaD3beTH+X7HvvTjgSZ8XqCZLbEdW59SuisHYfxBs8Vxzi+vjrY
 fndQ==
X-Gm-Message-State: AOJu0YwAts2PRNkwfweoAAeKQPfcD4ANo4XccJY97YcHNfhlCa4OCc7a
 opJ3BOqXgWk2GWsWdX2LnbSAUycjI7mDEcdnwWSaU6HiFgKMn/ILcLmnPbojpDAj/yaXxM2zJ2e
 n
X-Google-Smtp-Source: AGHT+IGnqhCRWnLkJgWzkLZwqEKNgjA7dyPImC0/w1TrxqH3Yqc7REOLAg4IShaWdlfG43jPhxP99w==
X-Received: by 2002:a2e:2e0a:0:b0:2ec:6639:120a with SMTP id
 38308e7fff4ca-2ec6639130cmr76156081fa.10.1719562770823; 
 Fri, 28 Jun 2024 01:19:30 -0700 (PDT)
Received: from localhost (111-240-133-1.dynamic-ip.hinet.net. [111.240.133.1])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-1fac10d1b61sm9730745ad.57.2024.06.28.01.19.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 28 Jun 2024 01:19:30 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v18 06/25] libtasn1: Use grub_divmod64() for division
Date: Fri, 28 Jun 2024 16:18:49 +0800
Message-Id: <20240628081908.32502-7-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240628081908.32502-1-glin@suse.com>
References: <20240628081908.32502-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::231;
 envelope-from=glin@suse.com; helo=mail-lj1-x231.google.com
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
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

UmVwbGFjZSBhIDY0IGJpdCBkaXZpc2lvbiB3aXRoIGEgY2FsbCB0byBncnViX2Rpdm1vZDY0LCBw
cmV2ZW50aW5nCmNyZWF0aW9uIG9mIF9fdWRpdmRpMyBjYWxscyBvbiAzMiBiaXQgcGxhdGZvcm1z
LgoKU2lnbmVkLW9mZi1ieTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+ClNpZ25lZC1v
ZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgotLS0KIC4uLnRhc24xLVVzZS1ncnViX2Rp
dm1vZDY0LWZvci1kaXZpc2lvbi5wYXRjaCB8IDMwICsrKysrKysrKysrKysrKysrKysKIDEgZmls
ZSBjaGFuZ2VkLCAzMCBpbnNlcnRpb25zKCspCiBjcmVhdGUgbW9kZSAxMDA2NDQgZ3J1Yi1jb3Jl
L2xpYi9saWJ0YXNuMS1wYXRjaGVzLzAwMDQtbGlidGFzbjEtVXNlLWdydWJfZGl2bW9kNjQtZm9y
LWRpdmlzaW9uLnBhdGNoCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1wYXRj
aGVzLzAwMDQtbGlidGFzbjEtVXNlLWdydWJfZGl2bW9kNjQtZm9yLWRpdmlzaW9uLnBhdGNoIGIv
Z3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1wYXRjaGVzLzAwMDQtbGlidGFzbjEtVXNlLWdydWJfZGl2
bW9kNjQtZm9yLWRpdmlzaW9uLnBhdGNoCm5ldyBmaWxlIG1vZGUgMTAwNjQ0CmluZGV4IDAwMDAw
MDAwMC4uYThmNDFjZDc0Ci0tLSAvZGV2L251bGwKKysrIGIvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNu
MS1wYXRjaGVzLzAwMDQtbGlidGFzbjEtVXNlLWdydWJfZGl2bW9kNjQtZm9yLWRpdmlzaW9uLnBh
dGNoCkBAIC0wLDAgKzEsMzAgQEAKK0Zyb20gNTJhZDRmYjZhMDIzZjI3ZmRjZWE0OTBkOGU0OTU2
Y2UzOTU3YjFmOSBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKK0Zyb206IEdhcnkgTGluIDxnbGlu
QHN1c2UuY29tPgorRGF0ZTogVHVlLCAyNSBKdW4gMjAyNCAxNjozMjo1MCArMDgwMAorU3ViamVj
dDogW1BBVENIIDQvNl0gbGlidGFzbjE6IFVzZSBncnViX2Rpdm1vZDY0KCkgZm9yIGRpdmlzaW9u
CisKK1JlcGxhY2UgYSA2NCBiaXQgZGl2aXNpb24gd2l0aCBhIGNhbGwgdG8gZ3J1Yl9kaXZtb2Q2
NCwgcHJldmVudGluZworY3JlYXRpb24gb2YgX191ZGl2ZGkzIGNhbGxzIG9uIDMyIGJpdCBwbGF0
Zm9ybXMuCisKK1NpZ25lZC1vZmYtYnk6IERhbmllbCBBeHRlbnMgPGRqYUBheHRlbnMubmV0Pgor
U2lnbmVkLW9mZi1ieTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+CistLS0KKyBncnViLWNvcmUv
bGliL2xpYnRhc24xLWdydWIvbGliL3BhcnNlcl9hdXguYyB8IDIgKy0KKyAxIGZpbGUgY2hhbmdl
ZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKKworZGlmZiAtLWdpdCBhL2dydWItY29y
ZS9saWIvbGlidGFzbjEtZ3J1Yi9saWIvcGFyc2VyX2F1eC5jIGIvZ3J1Yi1jb3JlL2xpYi9saWJ0
YXNuMS1ncnViL2xpYi9wYXJzZXJfYXV4LmMKK2luZGV4IGMwNWJkMjMzOS4uZTRlNGMwNTU2IDEw
MDY0NAorLS0tIGEvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1ncnViL2xpYi9wYXJzZXJfYXV4LmMK
KysrKyBiL2dydWItY29yZS9saWIvbGlidGFzbjEtZ3J1Yi9saWIvcGFyc2VyX2F1eC5jCitAQCAt
NjMyLDcgKzYzMiw3IEBAIF9hc24xX2x0b3N0ciAoaW50NjRfdCB2LCBjaGFyIHN0cltMVE9TVFJf
TUFYX1NJWkVdKQorICAgY291bnQgPSAwOworICAgZG8KKyAgICAgeworLSAgICAgIGQgPSB2YWwg
LyAxMDsKKysgICAgICBkID0gZ3J1Yl9kaXZtb2Q2NCh2YWwsIDEwLCBOVUxMKTsKKyAgICAgICBy
ID0gdmFsIC0gZCAqIDEwOworICAgICAgIHRlbXBbc3RhcnQgKyBjb3VudF0gPSAnMCcgKyAoY2hh
cikgcjsKKyAgICAgICBjb3VudCsrOworLS0gCisyLjM1LjMKKwotLSAKMi4zNS4zCgoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWls
aW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2dydWItZGV2ZWwK
