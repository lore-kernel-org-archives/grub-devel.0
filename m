Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E6DC6C87FCF
	for <grub-devel@archiver.kernel.org>; Thu, 14 Aug 2025 01:38:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1umMuH-000560-1l; Wed, 13 Aug 2025 21:37:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <arraybolt3@gmail.com>)
 id 1umMu9-00050i-PI
 for grub-devel@gnu.org; Wed, 13 Aug 2025 21:37:22 -0400
Received: from mail-io1-xd2f.google.com ([2607:f8b0:4864:20::d2f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <arraybolt3@gmail.com>)
 id 1umMtx-0007B0-QK
 for grub-devel@gnu.org; Wed, 13 Aug 2025 21:37:21 -0400
Received: by mail-io1-xd2f.google.com with SMTP id
 ca18e2360f4ac-88432ec03fcso967139f.3
 for <grub-devel@gnu.org>; Wed, 13 Aug 2025 18:37:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1755135421; x=1755740221; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=YhWcxECTsyvnQsJ7LChw0cYe53xNGGE4aZqEdFjnPwo=;
 b=kXTIIb9CQ2a3e18yaezsstDQsN4ATNEyDgr9SOpkEPZN4AOYBWPUfd0Hj0V9aFkjYo
 zYKiIluTFd/+u0MH+PzUS7aoUH1lq2m0JmferdR84XYcXbf+w0TrvRyrm7iauQ1oW43X
 kGYYDIDyC14EUQYOnsO9wgcbevmHSFs4kGYQ8mis/8BKtG7jOfef5LHq4kb8XB4AsrQr
 4LhezwkKZYmfsD+HhAMypUvG6au60rPcc0cHP00wrhW9IRAzSag66Ud99BSYci2VSd/J
 ZMH5ifMkiTdR2cZiZDiRwQSMCQr30QeMAXIgjCDLYV0+c2dkufAzNOjvK2w51nPCH20T
 SoDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1755135421; x=1755740221;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=YhWcxECTsyvnQsJ7LChw0cYe53xNGGE4aZqEdFjnPwo=;
 b=iVqvRxnMttRksmQDpxVBuX33CzE51tF2U0ywyEXyUAXbKQzqdQRASZ3lvOZPRkASOa
 JQqXp59eePqHSrEggV0SpLF+KAQEMlaQvLQHWS7pQXERaPjO2FDEjbxSKQ9yvSDPwDMP
 El6XFclfPPSbO2pCjFB4QEWdYwlNhkiasKkbFozfr2n6RNtrK2AwuEK6FqSLgrQVCvGD
 1a/o8oQ2gmRos0kWFFhr9tMd+hMWEqYab/oRPCb2MJHHIGOSG0NijLRnCnPt83mnwnzJ
 DaYXvZ5z+ULGjlBWqFMKN/yaUnGA8NPx3m5LS/Quff4lyN6eeTjOXeMnlN7JKJDSrGzh
 bytA==
X-Gm-Message-State: AOJu0YzHj6h9auFYP9kCL+s/7/r592rcwaNaedcqc4cgIx4AAD5GR6Ff
 UnaNO8pIEIx8I2ynLTR41cpEoLt4Eacd8JPRQSLja8dG6kLd+sZxjjAK4a3QhRP5
X-Gm-Gg: ASbGnctrCLZX7/VXw6V9XqbsU2vshQCCh+b20EK4UnMR1PMyQvBeaq4B7grTYyze+wl
 GdunvGI9TVErzRsmoiQeL4MeNXa7GhHBDfS3aA7787ObTbs0DCDfbkjj1IpHluCuFDsqndKULc5
 Rfxb+vBD03Q3A0eE4lX9NltVMmR27TCiZq1EExf0G6H8x2yVFIU+tJHgXR5Fji30hroLhkWi6l7
 /m5b3A2d6NPIesxoqrVK8SEV6G5OhJ0AcOULfC327O2SxLfhMgw5VvUOt2jInp/WFi/nBO/FyC4
 cJidnZTte2ugS2WYMBQKc3LL6SVNyXc7kLLElpgwrmEAvtZe/dKDg4+VuYQPB+Zk06ngvx1wxyH
 +CzgwBQhdf0YT2Vfu7nbJ+A==
X-Google-Smtp-Source: AGHT+IFQkAP33m52LBfGZ7HHZAwhTRI7DuDKvGYk0rFli5FQhFa6aMbNAaPUt+2gf8/I9y3OTzEiVg==
X-Received: by 2002:a05:6602:6d18:b0:87c:2f2e:7ddf with SMTP id
 ca18e2360f4ac-884334ea275mr79870439f.0.1755135421314; 
 Wed, 13 Aug 2025 18:37:01 -0700 (PDT)
Received: from kf-m2g5.. ([2607:fb91:1183:972:ee53:76c5:e875:9619])
 by smtp.gmail.com with ESMTPSA id
 ca18e2360f4ac-883f198db02sm467297239f.16.2025.08.13.18.36.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 13 Aug 2025 18:37:00 -0700 (PDT)
From: arraybolt3@gmail.com
To: grub-devel@gnu.org,
	xen-devel@lists.xenproject.org
Cc: Aaron Rainbolt <arraybolt3@gmail.com>
Subject: [PATCH v5 0/3] kern/xen: Add Xen command line parsing
Date: Wed, 13 Aug 2025 20:36:42 -0500
Message-ID: <20250814013645.2488043-1-arraybolt3@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::d2f;
 envelope-from=arraybolt3@gmail.com; helo=mail-io1-xd2f.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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

RnJvbTogQWFyb24gUmFpbmJvbHQgPGFycmF5Ym9sdDNAZ21haWwuY29tPgoKVGhlIHB1cnBvc2Ug
b2YgdGhpcyBwYXRjaCBpcyB0byBhbGxvdyB0aGUgWGVuIGh5cGVydmlzb3IgdG8gcGFzcyBleHRy
YQpkYXRhIHRvIEdSVUIgaW4gdGhlIGZvcm0gb2YgYSBrZXJuZWwgY29tbWFuZCBsaW5lLCBhbGxv
d2luZyB0aGUgaG9zdCB0bwpjdXN0b21pemUgdGhlIGJvb3QgcHJvY2VzcyBvZiB0aGUgZ3Vlc3Qu
IFRoZSBjb21tYW5kIGxpbmUgZnJvbSBYZW4gaXMKcGFyc2VkLCBhbmQgYW55IHZhcmlhYmxlcyB3
aXRoaW4gdGhhdCBzdGFydCB3aXRoIHRoZSBzdHJpbmcKYHhlbl9ncnViX2Vudl9gIGFyZSBleHBv
c2VkIGFzIGVudmlyb25tZW50IHZhcmlhYmxlcy4gVGhlIGdydWIuY2ZnCnNjcmlwdCBjYW4gdGhl
biB1c2UgdGhvc2UgZW52aXJvbm1lbnQgdmFyaWFibGVzIGFzIGl0IHNlZXMgZml0LgoKVGhlIG1h
aW4gcmVhc29uIGZvciBkb2luZyB0aGlzIGlzIHRvIGFsbG93IGltcGxlbWVudGluZyBib290IG1v
ZGVzIGluClF1YmVzIE9TIHdoaWxlIGFsc28gdXNpbmcgaW4tVk0ga2VybmVscy4gRm9yIG1vcmUg
Y29udGV4dCBvbiBRdWJlcyBib290Cm1vZGVzLCBzZWUgWzFdLiBJbiBvcmRlciBmb3IgdGhpcyB0
byB3b3JrIHdpdGggaW4tVk0ga2VybmVscywgaXQgaXMKbmVjZXNzYXJ5IGZvciBkb20wIHRvIHBh
c3Mga2VybmVsIHBhcmFtZXRlcnMgdG8gdGhlIGd1ZXN0IHdpdGhvdXQKbW9kaWZ5aW5nIHRoZSBn
dWVzdCdzIGdydWIuY2ZnIG1hbnVhbGx5LiBUaGlzIHBhdGNoIGFsbG93cyB0aGlzIHRvIGJlCmRv
bmUsIGJ5IGFsbG93aW5nIGRvbTAgdG8gcGFzcyBrZXJuZWwgcGFyYW1ldGVycyB0byBHUlVCLCB3
aGljaCB0aGVuCnByb3ZpZGVzIHRoZW0gdG8gZ3J1Yi5jZmcgYXMgYW4gZW52aXJvbm1lbnQgdmFy
aWFibGUuIFRoZSBncnViLmNmZwpzY3JpcHQgd2l0aGluIHRoZSBWTSBjYW4gdGhlbiBhcHBlbmQg
dGhvc2UgcGFyYW1ldGVycyB0byB0aGUga2VybmVsCmNvbW1hbmQgbGluZS4KCkFsbCBvZiB0aGUg
Y2hhbmdlcyBmcm9tIHZlcnNpb24gNCBvZiB0aGUgcGF0Y2ggYXJlIHNpbXBseSByZWZpbmVtZW50
cwphZnRlciByZXZpZXcgZnJvbSBEYW5pZWwgS2lwZXIuIFRoZSBwYXRjaCdzIGZ1bmN0aW9uYWxp
dHkgaXMgdW5jaGFuZ2VkLgoKU2luY2UgdGhlcmUgYXJlIHN1YnN0YW50aWFsIGNoYW5nZXMgc2lu
Y2UgdmVyc2lvbiA0LCBJJ3ZlIHJlLXJ1biB0aGUKZW50aXJlIGJhdHRlcnkgb2YgdGVzdHMgdGhh
dCB3ZXJlIHVzZWQgYWdhaW5zdCB0aGUgdjQgcGF0Y2guIEFsbCB0ZXN0cwpwYXNzLiBBcyBwcmV2
aW91c2x5LCB0aGUgdGVzdHMgd2VyZSBkb25lIGJ5IGJvb3RpbmcgYSBwYXRjaGVkIEdSVUIgaW4K
WGVuIHdpdGggdmFyaW91cyBkaWZmZXJlbnQgcGFyYW1ldGVycyBwYXNzZWQgdG8gaXQgdmlhIHRo
ZSBYZW4tcHJvdmlkZWQKa2VybmVsIGNvbW1hbmQgbGluZS4gVGhlIGVmZmVjdHMgb2YgdGhlc2Ug
cGFyYW1ldGVycyBvbiB0aGUKYm9vdGxvYWRlcidzIGVudmlyb25tZW50IHdlcmUgdGhlbiB0ZXN0
ZWQsIGFuZCB0aGVuIGFuIEFyY2ggTGludXggaW1hZ2UKd2FzIGJvb3RlZCB0byBlbnN1cmUgdGhh
dCBib290IHN0aWxsIHdvcmtlZC4KClsxXSBodHRwczovL2dpdGh1Yi5jb20vUXViZXNPUy9xdWJl
cy1saW51eC1wdmdydWIyL3B1bGwvMTYKCkFhcm9uIFJhaW5ib2x0ICgzKToKICBpbmNsdWRlL3hl
bjogUmVuYW1lIE1BWF9HVUVTVF9DTURMSU5FIHRvIEdSVUJfWEVOX01BWF9HVUVTVF9DTURMSU5F
CiAgaW5jbHVkZS94ZW46IEFkZCB3YXJuaW5nIGNvbW1lbnQgZm9yIGNtZF9saW5lCiAga2Vybi94
ZW46IEFkZCBYZW4gY29tbWFuZCBsaW5lIHBhcnNpbmcKCiBkb2NzL2dydWIudGV4aSAgICAgICAg
ICAgICAgICB8ICA1MiArKysrKwogZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmICAgfCAgIDIg
KwogZ3J1Yi1jb3JlL2tlcm4vaTM4Ni94ZW4vcHZoLmMgfCAgIDQgKwogZ3J1Yi1jb3JlL2tlcm4v
eGVuL2NtZGxpbmUuYyAgfCAzNjEgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKwog
Z3J1Yi1jb3JlL2tlcm4veGVuL2luaXQuYyAgICAgfCAgIDIgKwogaW5jbHVkZS9ncnViL3hlbi5o
ICAgICAgICAgICAgfCAgIDIgKwogaW5jbHVkZS94ZW4veGVuLmggICAgICAgICAgICAgfCAgIDkg
Ky0KIDcgZmlsZXMgY2hhbmdlZCwgNDMwIGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCiBj
cmVhdGUgbW9kZSAxMDA2NDQgZ3J1Yi1jb3JlL2tlcm4veGVuL2NtZGxpbmUuYwoKLS0KMi41MC4x
CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
