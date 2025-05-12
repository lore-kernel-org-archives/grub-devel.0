Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B9724C3ABBC
	for <grub-devel@archiver.kernel.org>; Mon, 12 May 2025 03:45:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uEK6H-0001rL-27; Sun, 11 May 2025 23:45:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1uEK6C-0001jG-8v
 for grub-devel@gnu.org; Sun, 11 May 2025 23:45:04 -0400
Received: from woodpecker.gentoo.org ([140.211.166.183] helo=smtp.gentoo.org)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1uEK6A-0001jL-9t
 for grub-devel@gnu.org; Sun, 11 May 2025 23:45:03 -0400
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com
 [209.85.218.52])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: floppym)
 by smtp.gentoo.org (Postfix) with ESMTPSA id 1B01C3431AA
 for <grub-devel@gnu.org>; Mon, 12 May 2025 03:44:59 +0000 (UTC)
Received: by mail-ej1-f52.google.com with SMTP id
 a640c23a62f3a-ad212f4030aso533698066b.2
 for <grub-devel@gnu.org>; Sun, 11 May 2025 20:44:59 -0700 (PDT)
X-Gm-Message-State: AOJu0YxHVCeqc6vroFMZ9l78cLnMMKXn9fhjVxNydLMQfanh+7MT+Waa
 2cpVqmcwgJ+AKlbqM1gXs7QWxlf+tPsyRFY6r9Dbcrx3tlw2iczsX0ORnyAVb18K8u4TmOijJq7
 G+ZISc9Dkv1xtvMqjx8YRpBZegnw=
X-Google-Smtp-Source: AGHT+IG+Pb6rtLkbHcOU+IacaVJARqArYiafOplQYAyMrhcZY4/+lbRBfjjahRkxZpywNsuj/O05W4DKX7NZidbf3bs=
X-Received: by 2002:a17:906:af12:b0:ad2:2861:dee7 with SMTP id
 a640c23a62f3a-ad22861e046mr588020266b.34.1747021496385; Sun, 11 May 2025
 20:44:56 -0700 (PDT)
MIME-Version: 1.0
References: <20250327211213.1163805-1-floppym@gentoo.org>
In-Reply-To: <20250327211213.1163805-1-floppym@gentoo.org>
From: Mike Gilbert <floppym@gentoo.org>
Date: Sun, 11 May 2025 23:44:48 -0400
X-Gmail-Original-Message-ID: <CAJ0EP42QG-vwbaPNTo4nureFxO41govTUHhiRsV+tKB9vpOevA@mail.gmail.com>
X-Gm-Features: AX0GCFttzFeP8WMFU7fO6YqQ4n8SeTzgzHEQkv2A23KpFd5Cr8PYopxZbckd-dQ
Message-ID: <CAJ0EP42QG-vwbaPNTo4nureFxO41govTUHhiRsV+tKB9vpOevA@mail.gmail.com>
Subject: Re: [PATCH 1/2] build: remove extra_deps.lst from EXTRA_DIST
To: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>
Received-SPF: pass client-ip=140.211.166.183; envelope-from=floppym@gentoo.org;
 helo=smtp.gentoo.org
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 RCVD_IN_MSPIKE_H3=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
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

T24gVGh1LCBNYXIgMjcsIDIwMjUgYXQgNToxMuKAr1BNIE1pa2UgR2lsYmVydCA8ZmxvcHB5bUBn
ZW50b28ub3JnPiB3cm90ZToKPgo+IFRoaXMgZmlsZSBpcyBhdXRvLWdlbmVyYXRlZCBiYXNlZCBv
biB0aGUgc2VsZWN0ZWQgcGxhdGZvcm0gYW5kIHNob3VsZAo+IG5vdCBiZSBpbmNsdWRlZCBpbiB0
aGUgc291cmNlIHRhcmJhbGwuCgpQSU5HLiBQbGVhc2UgbWVyZ2UgdGhpcyAyLXBhdGNoIHNlcmll
cy4KCkkgYW0gdW5hYmxlIHRvIGdlbmVyYXRlIGEgd29ya2luZyB0YXJiYWxsIHdpdGhvdXQgdGhl
c2UgY2hhbmdlcywgYW5kIEkKd291bGQgcHJlZmVyIG5vdCB0byBiYWNrcG9ydCB0aGUgcmVjZW50
IHNlY3VyaXR5IHBhdGNoZXMgb250byAyLjEyLgoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
