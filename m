Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 40924CA0EFF
	for <grub-devel@archiver.kernel.org>; Wed, 27 Aug 2025 22:32:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1urOh2-0004cz-JW; Wed, 27 Aug 2025 18:32:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1urOh0-0004cV-3f
 for grub-devel@gnu.org; Wed, 27 Aug 2025 18:32:34 -0400
Received: from mail-io1-xd30.google.com ([2607:f8b0:4864:20::d30])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1urOgy-0003B1-Dj
 for grub-devel@gnu.org; Wed, 27 Aug 2025 18:32:33 -0400
Received: by mail-io1-xd30.google.com with SMTP id
 ca18e2360f4ac-88470af142bso34048139f.0
 for <grub-devel@gnu.org>; Wed, 27 Aug 2025 15:32:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1756333950; x=1756938750; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=U9hVXIDVqheId+xOALFwCMW+zXdfMGjctrs0fKTxwSo=;
 b=Kf9olqjv2+Dc+AqjB/lTy1jput7v8el3vvgKL/1MGBW9mzx+6Yg/sY7y/i2Pe0Wb+m
 Obw/dQBxADjsu0IixWVrLpZNqrij/Ti4bUd8CVdz8NrspSJJbMMO292n4EyWcApBpFVw
 BQbAe+Da0KdsI69letgxP57AprlSzpfKw9UUDQUdWdarpHVmPEw2FGWDPXfE094Attoz
 2WChYNst0H/kz0CFyKpZUR+VRVwJ0Wg5Ejms05qG3bimjTTzXroOHt/qvA5y86pwuwEj
 NYYS314JvVhYt+LJmv/yrxKZgu/TIxxA9Xkl4LEzKqU8F8bBT/7GfLwtlZz9a1YoI75N
 ++jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756333950; x=1756938750;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=U9hVXIDVqheId+xOALFwCMW+zXdfMGjctrs0fKTxwSo=;
 b=lP1DCUUr5D4HPNuolC/aws1b4C40GlPHc81ZDD6bHayeEUgYaJ3EaVY7MfYQoZFoHM
 8AjMrmLfZHRcVQwiET8Uj/h0RND2M9eloalAu0A2T7+OQ+Bn3EjoS960etH3D4vx+bOm
 9HJALo/nhcFOUMTwfv6exfFeHWlEMycNjwZLiwrwb0lH4VVS3u93JHc9fxM+sgdCHGrw
 HRnVWZAWaQ6zeOw2Iku3k2oe4MoaI4nwkkDj/b5Coqg8Fyf371cFVCqG016ANQAaTSp6
 suKkKQ5CWO6d0gTeig0BAjDy0bOCERCbH3FAxxrIU3dxhyVvnirZhJwSt5PuAIim2jNN
 zrJA==
X-Gm-Message-State: AOJu0YzBaPsE5ha21UGOYod44XVNclEVeTyu2hBf4FDYas4iPjyE4Uvu
 WvJ/tCb/ycNQHlHQYmn2ay3QuyUP+pTQ8WDGgdDeMkvpNGvWZs6ItkDbYb+hhBat
X-Gm-Gg: ASbGncsX/XSEUCyeRIOmgAoxo5dsH91ImUr+9at/K2hMDmPs+YJiwD3WJ/NEPl1JI+0
 j0guh38dYZ+HRugU8NbEkAlTzvOwPjTZe4syizOjCY4JjWt2dS8cabM3IjO3nWthy4Q3oaBwgfj
 MiSu5Xuj90Q5YPkI/ZVVXozcz/0GThR71MoQSp2vGyCnQ8CxEGEynrQPTthpBOZcuo5jc33c02u
 gQUceGkQGxnndrTQ5DOE0of2VJfGhflsvMwLzuC5PqloYYLAX9XZdn1Q20sgwqz4NPB7KvIg0eB
 g8zzjsodlzd6mq1EPD5U1S2nJSDGz7Lr1eqJ11ebD3qtwOnZriPQYhWgTHxpq7zDlaptsTXVzEJ
 OMFQlVcAas9ud391EGn0C3uTxQySDp+rW4lWbDuCZ1j2XlP+JuMdnz/lj8Vdbw3Rqq/OH+yc3MD
 yYmsX6gSphDtjH4HZ0tMx2
X-Google-Smtp-Source: AGHT+IF2zEKnTlTLsGZ9qDfcLvuZFXRWV5YTT5hQxJSRN8+H+UsfCt8uae62vsODAMyESwEG6KY1qQ==
X-Received: by 2002:a05:6602:158d:b0:861:d8ca:3587 with SMTP id
 ca18e2360f4ac-886bd14bc73mr3069255639f.4.1756333950225; 
 Wed, 27 Aug 2025 15:32:30 -0700 (PDT)
Received: from a9342.home.local (204-144-198-4.cgn.imoncommunications.net.
 [204.144.198.4]) by smtp.gmail.com with ESMTPSA id
 ca18e2360f4ac-886c8ffdf22sm900154739f.29.2025.08.27.15.32.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 27 Aug 2025 15:32:28 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, masayuki.moriyama@miraclelinux.com,
 andrea.biardi@viavisolutions.com, phcoder@gmail.com,
 Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH v6 0/2] Support dates outside of 1901..2038 range
Date: Wed, 27 Aug 2025 17:32:12 -0500
Message-Id: <20250827223214.31474-1-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::d30;
 envelope-from=adhamilt@gmail.com; helo=mail-io1-xd30.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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

U3VwcG9ydCBkYXRlcyBvdXRzaWRlIG9mIDE5MDEuLjIwMzguCkFkZCB0ZXN0cyBmb3IgZGF0ZXMg
b3V0c2lkZSB0aGlzIHJhbmdlLgpWYXN0IG1ham9yaXR5IG9mIHRoZSB3b3JrIHdhcyBkb25lIGJ5
IFZsYWRpbWlyIFNlcmJpbmVua28KCkZpeGVzOiBodHRwczovL3NhdmFubmFoLmdudS5vcmcvYnVn
cy8/NjM4OTQKRml4ZXM6IGh0dHBzOi8vc2F2YW5uYWguZ251Lm9yZy9idWdzLz82NjMwMQoKVjUg
LT4gVjY6CmRhdGV0aW1lLmM6CiBNb3ZlIGNvbW1lbnQgbGluZSAiVGhlcmUgYXJlIHRocmVlIDEw
MC15ZWFyIHBlcmlvZHMgd29ydGggb2YgbGVhcAogIGRheXMgKDMqMjQpIiBkb3duIG9uZSBsaW5l
LgogQ2hhbmdlIG9yZGVyIG9mIHRlcm1zIGluICdkYXlzJyBjYWxjdWxhdGlvbiB0byBiZSBtb3Jl
IHJlYWRhYmxlLgpkYXRlX3VuaXRfdGVzdC5jOgogQ29ycmVjdCBjb21tZW50IHRvICJMZWFwIHll
YXIsIGFmdGVyIEZlYiIgaW5zdGVhZCBvZiAicHJpb3IgdG8gRmViIgpBZGQgInJldmlld2VkIGJ5
IiBmcm9tIERhbmllbCBLaXBlciBmb3IgcGF0Y2hlcyB3aXRoIHBlcm1pc3Npb24uCgpWNCAtPiBW
NToKZGF0ZXRpbWUuYyAvIGg6CiBSZW5hbWUgdmFyaWFibGVzICJpc19iaXNleHRpbGUiIHRvICJi
aXNleHRpbGUiLgogQ2hhbmdlIHNvbWUgYm9vbGVhbiBhc3NpZ25tZW50cyB0byB1c2UgdGVybmFy
eSBvcGVyYXRvci4KIENvbXBhcmUgYm9vbGVhbnMgdG8gdHJ1ZSBpbnN0ZWFkIG9mIGNoZWNraW5n
ICJpZihib29sZWFuKSIuCmRhdGVfdW5pdF90ZXN0LmM6CiBBZGQgYWRkaXRpb25hbCBjb21tZW50
YXJ5IHRvIHRoZSB0ZXN0cyBhcnJheSBmb3IgbWVhbmluZyBvZiBudW1iZXJzLgogUmV3b3JrIHRl
c3QgcmFuZ2VzIHRvIGNvdmVyIGZyb20geWVhcnMgMDAwMSB0byA5OTk5IGFuZCBhZGQgc3BlY2lm
aWMKIG1pbi9tYXggdGVzdHMgZm9yIG1pbiAwMDAxIGRhdGUgYW5kIG1heCA5OTk5IGRhdGUuCgpW
MyAtPiBWNDogQWRkIGFkZGl0aW9uYWwgY29tbWVudGFyeSBmb3IgYSBmZXcgbWFnaWMgbnVtYmVy
cwogYW5kIGZpeCBzb21lIGNvZGluZyBzdGFuZGFyZCBpc3N1ZXMuCgpWMiAtPiBWMzogQWRkZWQg
YWRkaXRpb25hbCBjb21tZW50YXJ5IHRvIGRhdGV0aW1lLmMgdG8gZGVzY3JpYmUKIHRoZSBvcmln
aW4gb2Ygc29tZSBvZiB0aGUgbnVtYmVycyB1c2VkIGluIGNhbGN1bGF0aW9ucy4KCkFuZHJldyBI
YW1pbHRvbiAoMik6CiAgZGF0ZXRpbWU6IFN1cHBvcnQgZGF0ZXMgb3V0c2lkZSBvZiAxOTAxLi4y
MDM4IHJhbmdlCiAgZGF0ZV91bml0X3Rlc3Q6IHRlc3QgZGF0ZXMgb3V0c2lkZSBvZiAzMi1iaXQg
dW5peCByYW5nZQoKIGdydWItY29yZS9saWIvZGF0ZXRpbWUuYyB8IDY1ICsrKysrKysrKysrKysr
KysrKysrKysrKysrKy0tLS0tLS0KIGluY2x1ZGUvZ3J1Yi9kYXRldGltZS5oICB8IDI4ICsrKysr
KysrKystLS0tLQogdGVzdHMvZGF0ZV91bml0X3Rlc3QuYyAgIHwgNzUgKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKystLS0tLQogMyBmaWxlcyBjaGFuZ2VkLCAxMzkgaW5zZXJ0aW9u
cygrKSwgMjkgZGVsZXRpb25zKC0pCgotLSAKMi4zOS41CgoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1k
ZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwK
