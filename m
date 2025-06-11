Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1BC35C677C4
	for <grub-devel@archiver.kernel.org>; Wed, 11 Jun 2025 03:16:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uPBwf-0007d3-Mv; Tue, 10 Jun 2025 23:16:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uPBwZ-0007cD-Io
 for grub-devel@gnu.org; Tue, 10 Jun 2025 23:16:04 -0400
Received: from mail-io1-xd35.google.com ([2607:f8b0:4864:20::d35])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uPBwY-0002RU-10
 for grub-devel@gnu.org; Tue, 10 Jun 2025 23:16:03 -0400
Received: by mail-io1-xd35.google.com with SMTP id
 ca18e2360f4ac-86d0c5981b3so209138439f.3
 for <grub-devel@gnu.org>; Tue, 10 Jun 2025 20:16:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1749611759; x=1750216559; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=6eLzl3SFTZy4Bd5yxHmbpMLBv9t4rAYmWVzqesjopTE=;
 b=ceEwNZWRSCWlrd0Iwzm6NYCOuC88ktE9JI6xBTvEwGFRGw6g2LmwoiC4rrhYkBXDIC
 4ycs2M7znPxplPlhQ/15Txp6Q3y69YsIiu1fdBM8nH1Lm2ThKqsy4tnBcvMei741GG7r
 J80oGbklcYaloaUluYp5eZcHBVuI5x7RnrWTQSMLK40UmD0Y9o6XrW/2jKIOtsLyouWt
 AiJpr4FhuHDQ+5+UyizV4H+5s1o/IUStf3j+vTR+JDzAfopbECmA4OG3NuN+TXaw7C11
 BDEK6b1IWeui4CctoNQP13x7Tc2gZR7i/ePKbuFghKWOOxJqwBktlvLGCmrDM0aJVubU
 qb1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1749611759; x=1750216559;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=6eLzl3SFTZy4Bd5yxHmbpMLBv9t4rAYmWVzqesjopTE=;
 b=uCin1LeiPRucuw4mJTD5nb0j4kAVayv9OQAY8hSonaEDnBbgK0VN1aLcm1MTbskSqs
 6rx4dXZIyoAS6GBXGsSMf5pS4563A116KaFNJF9sviFWpVmIfx/NccsCbcyzSg5ZPzad
 CgoQTRGY3pHpHrE++s/qEPXBUFKhBYhvBzv1bFJ5RFQxiaaOxV+yk0DzWLym8zJdnVC5
 Fzf4tbC1VIuYLAdIINjWZi5MDeTTYXMdHHMltou7MBgEgQk0aQsCDpQfiY0O1nfWavc2
 m5jYAhz2Ks4v2TWAQ8RCgiccsDdj8jT9MhJjWBPGuNjEGo/XvrOPE+JpIaY5r5Y+06Rn
 xT0g==
X-Gm-Message-State: AOJu0YzO7rSPN6kB5be+rEDf8fuVqBADrMKxkPrfIaoMFY6dyEtx78Kl
 IZRW5I7bmyoY4yIhOdc7/Zg5KXAKhb4XCccnRgByoQ5jZEpEHukIliH7GQNXZ3nH
X-Gm-Gg: ASbGnctzFbe7ahnnF8O1eYCyGqt7HHXXw0P7qlxo9N6wIjJ//bm64vkFu4qwZNH5jEL
 L68CK1C4JIK9Excpcc5Rn+8CHOkggbjUiRA7TGI8Lgx4laO2EX1ki7xPadF+1JWsnwbiYeBDM9H
 tXZSJ5Aalkp0LZgTxFlpnDOBee5zI3Pz7coO+lIFpqedpBmXJYH0iugIv3Ab/cxpb7sl6PXfnvy
 Exrc/NBPmertXAlhPMcJyl02I8VwWGNK7S87SnsCz5Pzh1ZXMyrru2xKWxB0qywUB8WzFom9Bbj
 772T4GwlpDPildIWkQ5NmGZ7G4/QHWVBv1PEf25Ns+rN//NePDBywTTE102yK3e4lMkBsvjYWOr
 qCa0Ax88ue9a6TH63AlkpaNMJfJYXL3/9IENSvvgXPGWvf/DvNJpsmU0BlIVWUA==
X-Google-Smtp-Source: AGHT+IF9azuGteXhEWwVcz4oHBfNZRyteGG6SViijNn8EubS/lu6q1WMAdkqc73H+Ycwf9mTeoL3Ig==
X-Received: by 2002:a05:6602:4a0a:b0:85b:538e:1fad with SMTP id
 ca18e2360f4ac-875bcc33648mr185371139f.6.1749611759071; 
 Tue, 10 Jun 2025 20:15:59 -0700 (PDT)
Received: from localhost.localdomain
 (204-144-197-247.cgn.imoncommunications.net. [204.144.197.247])
 by smtp.gmail.com with ESMTPSA id
 ca18e2360f4ac-875bc696063sm19648839f.32.2025.06.10.20.15.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 10 Jun 2025 20:15:57 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, floppym@gentoo.org,
 Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH 2/2] build: Add new header files to dist to allow building
 from tar
Date: Tue, 10 Jun 2025 22:15:46 -0500
Message-Id: <20250611031546.450792-3-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20250611031546.450792-1-adhamilt@gmail.com>
References: <20250611031546.450792-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::d35;
 envelope-from=adhamilt@gmail.com; helo=mail-io1-xd35.google.com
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

U2V2ZXJhbCBuZXcgaGVhZGVyIGZpbGVzIGhhdmUgYmVlbiBhZGRlZCB0byBHUlVCIHdoaWNoIG5l
ZWQKdG8gYmUgbWFudWFsbHkgYWRkZWQgdG8gdGhlIGRpc3QgYXJjaGl2ZS4gVGhpcyBhbGxvd3Mg
YnVpbGRpbmcKZnJvbSB0aGUgdGFyIGFyY2hpdmUgY3JlYXRlZCBieSAnbWFrZSBkaXN0Jy4KClNp
Z25lZC1vZmYtYnk6IEFuZHJldyBIYW1pbHRvbiA8YWRoYW1pbHRAZ21haWwuY29tPgotLS0KIGNv
bmYvTWFrZWZpbGUuZXh0cmEtZGlzdCB8IDMgKysrCiAxIGZpbGUgY2hhbmdlZCwgMyBpbnNlcnRp
b25zKCspCgpkaWZmIC0tZ2l0IGEvY29uZi9NYWtlZmlsZS5leHRyYS1kaXN0IGIvY29uZi9NYWtl
ZmlsZS5leHRyYS1kaXN0CmluZGV4IDVlNzEyNmY5OC4uYjYxMDUyYTE4IDEwMDY0NAotLS0gYS9j
b25mL01ha2VmaWxlLmV4dHJhLWRpc3QKKysrIGIvY29uZi9NYWtlZmlsZS5leHRyYS1kaXN0CkBA
IC0zNSw2ICszNSw5IEBAIEVYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtZ3J1
Yi9tcGkvZ2VuZXJpYwogRVhUUkFfRElTVCArPSAkKHNoZWxsIGZpbmQgJCh0b3Bfc3JjZGlyKS9p
bmNsdWRlIC1uYW1lICcqLmgnKQogRVhUUkFfRElTVCArPSAkKHNoZWxsIGZpbmQgJCh0b3Bfc3Jj
ZGlyKS9ncnViLWNvcmUvbGliIC1uYW1lICcqLmgnKQogRVhUUkFfRElTVCArPSBncnViLWNvcmUv
ZWZpZW11L3J1bnRpbWUvY29uZmlnLmgKK0VYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL3Rlc3RzL2Fz
bjEvYXNuMV90ZXN0LmgKK0VYVFJBX0RJU1QgKz0gJChzaGVsbCBmaW5kICQodG9wX3NyY2Rpcikv
Z3J1Yi1jb3JlL3Rlc3RzL2FzbjEvdGVzdHMgLW5hbWUgJyouaCcpCitFWFRSQV9ESVNUICs9ICQo
c2hlbGwgZmluZCAkKHRvcF9zcmNkaXIpL2dydWItY29yZS9jb21tYW5kcy90cG0yX2tleV9wcm90
ZWN0b3IgLW5hbWUgJyouaCcpCiAKIEVYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL2xpYi9Mem1hRGVj
LmMKIAotLSAKMi4zOS41CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
