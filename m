Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9F102CCF9E3
	for <grub-devel@archiver.kernel.org>; Mon, 10 Nov 2025 03:57:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vIJ1b-0006U7-JZ; Sun, 09 Nov 2025 22:57:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vIJ1W-0006Qr-GL
 for grub-devel@gnu.org; Sun, 09 Nov 2025 22:56:58 -0500
Received: from mail-ed1-x530.google.com ([2a00:1450:4864:20::530])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vIJ1V-0003Md-03
 for grub-devel@gnu.org; Sun, 09 Nov 2025 22:56:58 -0500
Received: by mail-ed1-x530.google.com with SMTP id
 4fb4d7f45d1cf-6407e617ad4so4362284a12.0
 for <grub-devel@gnu.org>; Sun, 09 Nov 2025 19:56:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1762747015;
 x=1763351815; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=7qUwN/UAMOfa2WTwxRF11O2MOBN2Hafq+UtOgpYCi3U=;
 b=KXmv/P9wkvTtbGqeDQ4OA+yG5EvuTVYk+1iOO8SOwf9S5cePF//J8DsZkjC144+OHb
 aXJnCzRRK5VWoXMQR3f+niGVlBe7EEn5Q8RtjHH2aHc3CyHiSmuu3zXljtDD5fDCmxsd
 LLGKbzQpKnwlxcBkNjOFIi3vKKuR6BT7qdRGMLR9k9WftAxcamn2APrU2eULYbnCYSYL
 LoB9k+AWDT181bHSqDyWNQ4WTPvB1oN+k8v0lQ4R6aKbvOjY7DESGKd+Zvf8qmoo7YjV
 2ZHSmBX5BcMX7JyGkf9CmAhD/obJjciqdKQHuV9MJEFhYNhm4LGOd7q31wNOt6ISPoHZ
 ZBqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1762747015; x=1763351815;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=7qUwN/UAMOfa2WTwxRF11O2MOBN2Hafq+UtOgpYCi3U=;
 b=oSmD+rRhQipbDf5wgpQVA/opaexkmN4vBfLv0HIj8W02ICk4FkNbnRCOkvWu+jMa0V
 kd3eTs1H4Gd289mwIsdj/2KpRY7CT+HOPiSABa1gaM85wZwQGdkCAH8uAFLLq17veAiF
 toAAtJJhrQptunPBgXAIsuhVhW2n0kwzb75k5LPeFHS9UwqAjG2hnkpGwSESQAWuRyNr
 LHOG1Zg3NEF6njJpHazWVdrciCJf9wjCoH5AeyXL/IG5w17jCt9p/lVdjOv1FQoTbter
 zBaSSsdo+FsS4rG07I71wpI3d8M8D8EDsApJcAl9BceblXHL9M9a+As9QIi/RIHCHVQl
 E43g==
X-Gm-Message-State: AOJu0Ywpt1NHtMlz4S7tUnf736BaIfoXSPfMTRwDIPpcIRQvHaTg8GoJ
 pap+uNjsYN0ylKaytKPoF0Jj4qOMwZ+mVRcRdEcXlKKRz75A0Fjaum0nl5rz0j8tMrM3pocM0Jy
 OVkE=
X-Gm-Gg: ASbGncucSMgeLc7+nLekPaHLdEpQbgr2LBlu+KJVsWJ/EDGiuhW+AB1KMLjtTmaU4hh
 5Reb/Uz4r0yL2EdbzNKFfnICZWbZFgF6JaUD08nEajeuSra8sJSyKKNPSMNtK8R2jOd8NaxY/s8
 3Kp52HtGwY4JMeYuZPjOz98wkAKS9zOnVsLKSSq1xoBil9Fy2ZKnIem8gEYIKEVKts4CMAQz0G7
 bXe/0JCJ+6p+363eRkccN0SRfweF08w9o/Uhm62z8hqhq01s4rJrVxrvfNxXK8ZELeH/ckyAVAb
 9bJnXmy47wMxSBp4PI+ZAGOigpGDgVjiq3pQtkWnGCECb0RlytcYzZmgntUsMWAL6HS/oYxD1vE
 41zT4wRvGDIfY/9yy+Li0SK2J1TDYHq3OeBa8HsIkc5tccX76hijEz4Xz0zZO6+UPJANBruC2Ur
 6Y/ISGTBzV4JageGhpYbwN/fmhcI004cZc5Zc=
X-Google-Smtp-Source: AGHT+IGnQIHjAggpeMWEIfhn0aRkWw3JxSOOQMIr64/zNLyeidFzJCkHhxhETF39gRxH3rH9NInarw==
X-Received: by 2002:a05:6402:518e:b0:641:6b44:75de with SMTP id
 4fb4d7f45d1cf-6416b4480aemr4064706a12.5.1762747014708; 
 Sun, 09 Nov 2025 19:56:54 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6411f862bd0sm10496080a12.26.2025.11.09.19.56.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 09 Nov 2025 19:56:54 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, Leo Sandoval <lsandova@redhat.com>,
 Andrew Hamilton <adhamilt@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v2 4/4] tests/erofs_test: Improve accuracy of FSTIME check
Date: Sun,  9 Nov 2025 21:56:32 -0600
Message-Id: <6575a19aea0bdff64ef51ae32a8fff0a36db7d77.1762746714.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1762746714.git.development@efficientek.com>
References: <cover.1762746714.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::530;
 envelope-from=development@efficientek.com; helo=mail-ed1-x530.google.com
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

T24gcmVzb3VyY2UgY29uc3RyYWluZWQgdGVzdCBydW5zLCB0aGUgbGFzdCBtb2RpZmljYXRpb24g
dGltZSBvbiB0aGUKaW1hZ2UgaXMgYW4gdW5yZWxpYWJsZSBkYXRlIHRvIGNoZWNrIGFnYWluc3Qg
dGhlIGZpbGVzeXN0ZW0gY3JlYXRpb24KdGltZS4gVXNlIGR1bXAuZXJvZnMgdG8gZ2V0IHRoZSBm
aWxlc3lzdGVtIGNyZWF0aW9uIHRpbWUgZnJvbSB0aGUKc3VwZXJibG9jay4gVGhpcyBzaG91bGQg
Z2V0IHRoZSB0aW1lc3RhbXAgYXMgc2hvd24gYnkgR1JVQidzIGxzIC1sLgoKU2lnbmVkLW9mZi1i
eTogR2xlbm4gV2FzaGJ1cm4gPGRldmVsb3BtZW50QGVmZmljaWVudGVrLmNvbT4KLS0tCiB0ZXN0
cy91dGlsL2dydWItZnMtdGVzdGVyLmluIHwgNiArKysrKysKIDEgZmlsZSBjaGFuZ2VkLCA2IGlu
c2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS90ZXN0cy91dGlsL2dydWItZnMtdGVzdGVyLmluIGIv
dGVzdHMvdXRpbC9ncnViLWZzLXRlc3Rlci5pbgppbmRleCAzMjVlMDI1NDYwMDYuLmQ0ZmUzZjAx
NDA4NCAxMDA2NDQKLS0tIGEvdGVzdHMvdXRpbC9ncnViLWZzLXRlc3Rlci5pbgorKysgYi90ZXN0
cy91dGlsL2dydWItZnMtdGVzdGVyLmluCkBAIC0xNDg4LDYgKzE0ODgsMTIgQEAgZm9yIExPR1NF
Q1NJWkUgaW4gJChyYW5nZSAiJE1JTkxPR1NFQ1NJWkUiICIkTUFYTE9HU0VDU0laRSIgMSk7IGRv
CiAJCQkjIFdpdGggc29tZSBhYnN0cmFjdGlvbnMgbGlrZSBtZHJhaWQgZmx1c2hpbmcgdG8gZGlz
awogCQkJIyBtYXkgYmUgZGVsYXllZCBmb3IgYSBsb25nIHRpbWUuCiAJCQlGU1RJTUU9IiRVTU9V
TlRfVElNRSI7OworCQkgICAgeCJlcm9mc18iKikKKwkJCSMgQ3JlYXRpbmcgdGhlIGVyb2ZzIGlt
YWdlIG1heSB0YWtlIG1vcmUgdGhhbiBhIGZldworCQkJIyBzZWNvbmRzLiBVc2UgdGhlIG1vcmUg
YWNjdXJhdGUgdGltZXN0YW1wIGZyb20gdGhlCisJCQkjIHN1cGVyYmxvY2suCisJCQlGU1RJTUU9
IiQoZHVtcC5lcm9mcyAtcyAiJHtGU0lNQUdFUH0wLmltZyIgfCBncmVwIF4iRmlsZXN5c3RlbSBj
cmVhdGVkOiIgfCAocmVhZCBfIF8gUkVTVDsgZWNobyAkUkVTVCkgKSIKKwkJCUZTVElNRT0iJChk
YXRlIC1kICIkRlNUSU1FIiAtdSAnKyVZLSVtLSVkICVIOiVNOiVTJykiOzsKIAkJICAgIHhzcXVh
c2gqKQogCQkJIyBDcmVhdGluZyB0aGUgc3F1YXNoIGltYWdlIG1heSB0YWtlIG1vcmUgdGhhbiBh
IGZldwogCQkJIyBzZWNvbmRzLiBVc2UgdGhlIG1vcmUgYWNjdXJhdGUgdGltZXN0YW1wIGZyb20g
dGhlCi0tIAoyLjM0LjEKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
