Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 66AF5E87835
	for <grub-devel@archiver.kernel.org>; Tue,  3 Feb 2026 14:15:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vnHBT-0006dy-4l; Tue, 03 Feb 2026 09:15:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vnHBR-0006cP-CB
 for grub-devel@gnu.org; Tue, 03 Feb 2026 09:15:13 -0500
Received: from mail-qk1-x731.google.com ([2607:f8b0:4864:20::731])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vnHBQ-0007xy-0N
 for grub-devel@gnu.org; Tue, 03 Feb 2026 09:15:13 -0500
Received: by mail-qk1-x731.google.com with SMTP id
 af79cd13be357-8c6ac42b91eso701456285a.3
 for <grub-devel@gnu.org>; Tue, 03 Feb 2026 06:15:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1770128111; x=1770732911; darn=gnu.org;
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to;
 bh=C4qDnBp9xxhzI6J7TEYC25uiZULPRneQxN9FhczewF8=;
 b=ZMGiiM+R2vl/HjvDxanXTTW8azDxTNa6+fzoni8olpm+ah+g7sLfhYxFJ4JIkpmXUc
 /qhNeboAlwTbudNLxvN2D3ASsxDe4gZ5B5NMIEFpQFadHdjTvF6danBPMFWw/6+fpYkR
 ZOK70o8L8hifTK27uOGJP63TS4PednwpnJRXlylDKk61ATlMmCq8qC1CPtN9RSEzmglT
 dT26/rElBFUl2YFH6U4JivHXrFiDP4hyuBVecvkfs57XZFZbK4mw3igryJBkyZcjpjJG
 wgXaZB9VH0SOW/owvniaRLJtv1HDKF4OqPoJY3SL47ECblCOVzd2megarDR7uzfKyA08
 fDQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1770128111; x=1770732911;
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=C4qDnBp9xxhzI6J7TEYC25uiZULPRneQxN9FhczewF8=;
 b=kOVdVMKRl08Z+q9+DAe3l1vYK6a37szOXccaVrQDvsZOrKfSO5WBya0WAcGbFVk8VD
 dknm/ZuXoKB73hjpbJYX6GmqPHXTiN+ShIexCTlbZZSIFVBdN0e2wqISckc+ldiCtqgO
 ODTqhe8g4FO2UXKhWd+Vex31wrIo0B4DuS5hzCBitxurOxoOxJer0XgjCKzDhcO+xDrz
 F5TYcjUa6/j5ZzetDKuOMRu7Hx07QgtrXE3sU7hPTo69B1qRC20ZC92S67rleOQ/G31e
 tyNtSf70uDErY9XO1tsJkNwaDEOY8+AMne80r07Jnr/7m+fnMhSqAeMc8X2ZItnqGK7D
 AszA==
X-Gm-Message-State: AOJu0YxDQoglMPyk6KsNAD+kjo+d3pc2Go9IYhshy1qVPao8JbUWm5C5
 1ysLwVNP0PsRzOiYl7DoxilPvhOl9HLX3j3I2QkYsSt31KxABfYfElI+ofJyAA==
X-Gm-Gg: AZuq6aKZhvAsY2ANNDakgPbViDN9vCd4XbRL5qOH65CWCUBR2ApQmm7NBtxMK7uCeeU
 oy6wr3MxKoJihAyKbqynfIyFCeqzfUEF7v7lMrd3iUlBTU2MNVGuuBS3CQjo1L+JqPePyBHnxxM
 phMgBKzu3dZ4GYbVf78zs+YYUlmUFbfglgfG4+Nd8FZQDjIdSnPMWZ7yZsaK61UjYkkp/2MEYAv
 MN9b0rU5ufmV9Nn+qGbwtQNmGMzrYRXm+boAj6bNla6LRmU4vYQJJ+0IZidSfZbnsLiKV0tFPvl
 SUxt3XLM5ofOFVIeSw9e/L9ABFVcaZvBJKBVjhUMXbTpbuqLtH0tTTHZ7YrLOheL/WxF9A6EDkg
 Adg9t7Go3Sg8l4AOoIHpJCgkJwvX77ssrzsih4/o078+OS0aMTVdCqeAlJx0Pe0u1ORzitfadUu
 hEoDXI5Pb6U5gxhavNXAowjbsZL+E985J0At3pzvMs9ZN0NaSnieDNOQI=
X-Received: by 2002:a05:620a:bd5:b0:8c7:1ade:29b1 with SMTP id
 af79cd13be357-8c9eb26c227mr1939128985a.35.1770128110576; 
 Tue, 03 Feb 2026 06:15:10 -0800 (PST)
Received: from ?IPV6:2602:47:d950:ab00:99dc:b0a5:1b57:eee8?
 ([2602:47:d950:ab00:99dc:b0a5:1b57:eee8])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-8c711d40139sm1436696285a.37.2026.02.03.06.15.09
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 03 Feb 2026 06:15:10 -0800 (PST)
Message-ID: <7c1f9877-a902-426a-8594-5e060349a5d7@gmail.com>
Date: Tue, 3 Feb 2026 09:15:09 -0500
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/5] Revert "configure: Check linker for --image-base
 support"
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, floppym@gentoo.org
References: <cover.1769419912.git.nvinson234@gmail.com>
 <469e1d445de3f4ae4730288f015bd09e86f31aa0.1769419912.git.nvinson234@gmail.com>
 <20260127163656.3awbwqgicquyd5oj@tomti.i.net-space.pl>
Content-Language: en-US
From: Nicholas Vinson <nvinson234@gmail.com>
In-Reply-To: <20260127163656.3awbwqgicquyd5oj@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2607:f8b0:4864:20::731;
 envelope-from=nvinson234@gmail.com; helo=mail-qk1-x731.google.com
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

CgpPbiAxLzI3LzI2IDExOjM2LCBEYW5pZWwgS2lwZXIgd3JvdGU6Cj4gT24gTW9uLCBKYW4gMjYs
IDIwMjYgYXQgMDY6NTk6MzVBTSAtMDUwMCwgTmljaG9sYXMgVmluc29uIHdyb3RlOgo+PiBUaGlz
IHJldmVydHMgY29tbWl0IDFhNTQxN2YzOWEwY2NlZmNkZDU0NDBmMmE2N2Y4NGQyZDJlMjY5NjAu
Cj4+Cj4+IFNpZ25lZC1vZmYtYnk6IE5pY2hvbGFzIFZpbnNvbiA8bnZpbnNvbjIzNEBnbWFpbC5j
b20+Cj4gCj4gUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5j
b20+Cj4gCj4gLi4uIGFuZCBjb21taXQgM2M5YzJhNjI5IChJTlNUQUxMOiBBZGQgbm90ZSB0aGF0
IHRoZSBHTlUgQXV0b2NvbmYKPiBBcmNoaXZlIG1heSBiZSBuZWVkZWQpIGhhcyB0byBiZSByZXZl
cnRlZCBhcyB3ZWxsLi4uCgpkb25lLgoKPiAKPiBEYW5pZWwKCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnVi
LWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1
Yi1kZXZlbAo=
