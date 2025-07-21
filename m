Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 16665C83F26
	for <grub-devel@archiver.kernel.org>; Mon, 21 Jul 2025 13:50:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1udqu4-0007Va-2b; Mon, 21 Jul 2025 09:50:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1udqu0-0006WV-2n
 for grub-devel@gnu.org; Mon, 21 Jul 2025 09:50:00 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1udqtx-00014b-Jx
 for grub-devel@gnu.org; Mon, 21 Jul 2025 09:49:59 -0400
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com
 [209.85.218.71])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id CE5B83F2C6
 for <grub-devel@gnu.org>; Mon, 21 Jul 2025 13:49:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1753105793;
 bh=M97EB9e0NRQ9hxNfHAgr/ifYoPkG7lKK+EaS/yFAbCI=;
 h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
 To:Content-Type;
 b=bEn3PU8cK+0WufeZud1U//z/nh1WabQp69aZeXCM37SXTuCn+ghD18x/xrtrV8G2N
 sq9Xt+3nNXggS+isu0c5V1y1gdEJK/AUGciDIQ3TnWXGUEDwsmB3cOUboIlEhvXxN7
 NpYi/aqOEUBqw6SIdwQxTGyGRhckaijGDmvLBZQwrpJNu3UCSwrYiHzbogs8Bp1eDP
 QCSkY2h9ESj14dVjjRUXux8SB7cCJAzENEDjCbcC5DWHck1Aqkm372d2ZtQvXNkYED
 33F7BXP0NVTjsd7D2ghjgXmJ19HfIDWCnLcl591dFuFyxcfZswVFfCEJkbnpSRY1Yi
 fKcEYKOI5S0Sg==
Received: by mail-ej1-f71.google.com with SMTP id
 a640c23a62f3a-ae9cd38721aso400841866b.0
 for <grub-devel@gnu.org>; Mon, 21 Jul 2025 06:49:53 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1753105793; x=1753710593;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=M97EB9e0NRQ9hxNfHAgr/ifYoPkG7lKK+EaS/yFAbCI=;
 b=FEdxw+0sgqDEZ0qPMNElErfjCov9GKz76eLthFjit/3F+GPmAb36J4irc0Vgr2oDzJ
 +BWgc0szna7Nw2RKClVerW9QMMd4Ufy1Wz3ggjBZOGqJy5J51zH5PF7giOu/74hhZLWr
 z3T2vqyrwdmWkhk2zvUSS8FUqiHfTNhtzn/2Um26Uo6f6ECrJwkEfN29kN3Zd0IHV4JK
 LFK6pvM8JjbNsLTlmPkNMu/tPT3s70/Zx7C27NOPVRybeKIOlqFHgFurGua9H51rKHkk
 lAT/C2vj4RjfRmvAhHnKHWPpxAhQbZiFvTY49kMX5apw+T7K9u/iN4VB1g9Aaexbdb/1
 WE9Q==
X-Gm-Message-State: AOJu0YyujTQB53S0Ct7xckwyJWjwzom1LTpDPBsC8xZziQrVX1QhzfMm
 x+IPgZmHv5mhtq6fySgpYH7PU/EiDpLttnt2Dol9ct6vTn0B3mKUeUgqF5z6VIHBqzExjK/jqd4
 oqN/OO8LMC/7ck6uLifzuCwZsWmGSEp/Y+8MdG1ibQ7rZvDqZUFxL+oRP4pZQyWT6WqmplcAU2q
 Gh0SiFLNS0iT0f8txlJlvtM9MnmcIjTkJBMHOywMfW1ihJOgvdAAE=
X-Gm-Gg: ASbGncveT9iwV3RNxbIza6GfDptrAxCTeUoHC/aqim2BfTSL/RLORq7UVvqpvGx2yPi
 NB0Ro/wXidEPASzzm4TykiuxPSOzk/lp/3VVnYY4PFzvKlNnihQ+S2cmUwtZOANjmim9Ls/RCo6
 jdiV/pS8KNEmd/r//lqaA1HoTBUQFZ
X-Received: by 2002:a17:906:9fc9:b0:ae3:5e2d:a8bf with SMTP id
 a640c23a62f3a-ae9cddd7bb8mr2048549766b.14.1753105793263; 
 Mon, 21 Jul 2025 06:49:53 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IEiPUSFdFKH8+9AjxsYttBbMhDd10erUjNYIlOfASfwg3NJVZcIl9KEgicHPkll6WjfkHQBLk0HLHykgQbTr0w=
X-Received: by 2002:a17:906:9fc9:b0:ae3:5e2d:a8bf with SMTP id
 a640c23a62f3a-ae9cddd7bb8mr2048546666b.14.1753105792643; Mon, 21 Jul 2025
 06:49:52 -0700 (PDT)
MIME-Version: 1.0
References: <20250123174415.1251915-1-egori@altlinux.org>
In-Reply-To: <20250123174415.1251915-1-egori@altlinux.org>
From: Mate Kukri <mate.kukri@canonical.com>
Date: Mon, 21 Jul 2025 14:49:40 +0100
X-Gm-Features: Ac12FXxrsX5w6YVVhVbF-CKKAMiAK13aqgIrBmL_jnbKLsTuNg-vD_fMjr6jmUc
Message-ID: <CAAfJHtrRt5LEM45R2JZq7vaoShfha--_s-0Vnrad=5WEYXjr6w@mail.gmail.com>
Subject: Re: [PATCH 0/3] XFS error handling fixes
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -52
X-Spam_score: -5.3
X-Spam_bar: -----
X-Spam_report: (-5.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.926,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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

SXQgd291bGQgYmUgZ29vZCBpZiBzb21lb25lIGNpcmNsZWQgYmFjayB0byB0aGUgdHdvIHVubWVy
Z2VkIHBhdGNoZXMKaW4gdGhpcyBzZXJpZXMuCgpPbiBUaHUsIEphbiAyMywgMjAyNSBhdCA1OjQ1
4oCvUE0gRWdvciBJZ25hdG92IDxlZ29yaUBhbHRsaW51eC5vcmc+IHdyb3RlOgo+Cj4gVGhpcyBw
YXRjaHNldCBmaXhlcyBzZXZlcmFsIGlzc3VlcyB3aXRoIGVycm9yIGhhbmRsaW5nIGluIHhmcyBt
b2R1bGUuCj4KPiBFZ29yIElnbmF0b3YgKDMpOgo+ICAgZnMveGZzOiBIYW5kbGUgcm9vdCBpbm9k
ZSByZWFkIGZhaWx1cmUgaW4gZ3J1Yl94ZnNfbW91bnQKPiAgIGZzL3hmczogRml4IGdydWJfeGZz
X2l0ZXJhdGVfZGlyIHJldHVybiB2YWx1ZSBpbiBjYXNlIG9mIGZhaWx1cmUKPiAgIGZzL3hmczog
UHJvcGFnYXRlIGluY29ycmVjdCBpbm9kZSBlcnJvciBmcm9tIGdydWJfeGZzX3JlYWRfaW5vZGUK
Pgo+ICBncnViLWNvcmUvZnMveGZzLmMgfCAyNyArKysrKysrKysrKysrKysrKysrKysrKy0tLS0K
PiAgMSBmaWxlIGNoYW5nZWQsIDIzIGluc2VydGlvbnMoKyksIDQgZGVsZXRpb25zKC0pCj4KPiAt
LQo+IDIuNDIuNAo+Cj4KPiBfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwo+IEdydWItZGV2ZWwgbWFpbGluZyBsaXN0Cj4gR3J1Yi1kZXZlbEBnbnUub3JnCj4g
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWls
aW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2dydWItZGV2ZWwK
