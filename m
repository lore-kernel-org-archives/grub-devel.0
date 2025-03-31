Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D25CAC3600B
	for <grub-devel@archiver.kernel.org>; Mon, 31 Mar 2025 16:03:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tzHad-0006TU-19; Mon, 31 Mar 2025 12:02:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1tzHaT-0006Jo-RQ
 for grub-devel@gnu.org; Mon, 31 Mar 2025 12:02:14 -0400
Received: from mail.gentoo.org ([2001:470:ea4a:1:5054:ff:fec7:86e4]
 helo=smtp.gentoo.org)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1tzHaQ-0006QJ-MB
 for grub-devel@gnu.org; Mon, 31 Mar 2025 12:02:09 -0400
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com
 [209.85.208.42])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: floppym)
 by smtp.gentoo.org (Postfix) with ESMTPSA id 108D4335CC2
 for <grub-devel@gnu.org>; Mon, 31 Mar 2025 16:00:07 +0000 (UTC)
Received: by mail-ed1-f42.google.com with SMTP id
 4fb4d7f45d1cf-5e614da8615so4427501a12.1
 for <grub-devel@gnu.org>; Mon, 31 Mar 2025 09:00:06 -0700 (PDT)
X-Gm-Message-State: AOJu0YxsOZDbjI1/VFCveHvdRSA0gKxUe0OGtoj8yyXlkEnGWdNWP80+
 UojQOpuK4jD1sNrhtFxFChjzF3xE4iDw8MerCSNZEU2OIwy1A6wx3J3pKaou/f6rLLvKe4j6yLP
 09ngjdlA/evBAstck+NBuKmZ6aqg=
X-Google-Smtp-Source: AGHT+IH66sqIG7ruEzsGL8aJjqBRhqkacHtSCw8ZO8VVKjugeS1UcbDQ4Iyi0kZfWVNb6+LeBcdUXGxklANVoLwz0oo=
X-Received: by 2002:a05:6402:3592:b0:5e0:6e6c:e2b5 with SMTP id
 4fb4d7f45d1cf-5edc44e827fmr11451860a12.9.1743436804341; Mon, 31 Mar 2025
 09:00:04 -0700 (PDT)
MIME-Version: 1.0
References: <20241130214556.1549529-1-floppym@gentoo.org>
In-Reply-To: <20241130214556.1549529-1-floppym@gentoo.org>
From: Mike Gilbert <floppym@gentoo.org>
Date: Mon, 31 Mar 2025 12:00:46 -0400
X-Gmail-Original-Message-ID: <CAJ0EP40McvmJHpSXJ9YciV__gd2hVeZz6GU5En0p-aeaq-Bu-Q@mail.gmail.com>
X-Gm-Features: AQ5f1JpfnGicfzc467nR9XbxCEsNLNKxdlW31byE7giPgVmuRbAVqFoesggmesc
Message-ID: <CAJ0EP40McvmJHpSXJ9YciV__gd2hVeZz6GU5En0p-aeaq-Bu-Q@mail.gmail.com>
Subject: Re: [PATCH] efi: stub out __grub_efi_api when GRUB_UTIL is defined
To: grub-devel@gnu.org
Cc: ardb@kernel.org
Received-SPF: pass client-ip=2001:470:ea4a:1:5054:ff:fec7:86e4;
 envelope-from=floppym@gentoo.org; helo=smtp.gentoo.org
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

T24gU2F0LCBOb3YgMzAsIDIwMjQgYXQgNDo0NeKAr1BNIE1pa2UgR2lsYmVydCA8ZmxvcHB5bUBn
ZW50b28ub3JnPiB3cm90ZToKPgo+IG1zX2FiaSBpcyBub3QgYSB2YWxpZCBhdHRyaWJ1dGUgb24g
eDMyIChfX3g4Nl82NF9fICYmIF9fSUxQMzJfXykuCj4gVGhpcyBBQkkgc2hvdWxkIGJlIHVubmVj
ZXNzYXJ5IGZvciB1dGlscyBhbnl3YXkuCj4KPiBCdWc6IGh0dHBzOi8vYnVncy5nZW50b28ub3Jn
LzkyNzgyNgo+IFNpZ25lZC1vZmYtYnk6IE1pa2UgR2lsYmVydCA8ZmxvcHB5bUBnZW50b28ub3Jn
Pgo+IC0tLQo+ICBpbmNsdWRlL2dydWIvZWZpL2FwaS5oIHwgNCArKysrCj4gIDEgZmlsZSBjaGFu
Z2VkLCA0IGluc2VydGlvbnMoKykKCkNvdWxkIHdlIHBsZWFzZSBnZXQgdGhpcyBwYXRjaCBtZXJn
ZWQgYmVmb3JlIHRoZSBuZXh0IHJlbGVhc2U/CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdu
dS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
