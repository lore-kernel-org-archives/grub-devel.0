Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 10026C54ED1
	for <grub-devel@archiver.kernel.org>; Tue, 27 May 2025 11:50:05 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uJso2-000669-Hv; Tue, 27 May 2025 07:49:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <projects@jwo.cz>) id 1uJsnz-00065s-Az
 for grub-devel@gnu.org; Tue, 27 May 2025 07:49:15 -0400
Received: from [185.137.144.10] (helo=wolf.jwo.cz)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <projects@jwo.cz>) id 1uJsnq-0003Aj-QT
 for grub-devel@gnu.org; Tue, 27 May 2025 07:49:15 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=jwo.cz; s=wolf;
 t=1748346542; bh=jVY/hm/aGf4ZVfxJMjNJsUvUmEU583LeSCXLjYFWS/U=;
 h=Date:Subject:To:References:From:In-Reply-To:From;
 b=WTAXrvsMLPO9tJ0I2F/O2S6GWG16f6WW5xMj1qoiPRjDvl4Y17yY0PvPPRbM7m4H6
 1dZ82kz6fTIje/9jA7wXSkiL+UQUBifp+inm8mdKXDem9pE3wkUHHOCCyZLfOb/PKW
 E4NpR7rX+6BXQGRH7ArwwnyDdSR/Vp26Nd4R2ca51f+YBaRHaydd4HAHTV6AqZN/iC
 7WzoPeEuN2ZeUwHeHCXCfEQlrsdZ7AA6s4D+ml+pbRDUHYyiWiNW4eV8kROYJ9eVPD
 Lu1phhJ1DGt45xwSloERDwepfoltFbzu/ufcGneJGbRbA7VVnsksnRcW48D6UQlDAP
 /8rZpzI5Hyl0Q==
Received: from [10.42.1.2] (ks.jwo.cz [147.229.206.39])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 (Authenticated sender: wolkerj@jwo.cz)
 by wolf.jwo.cz (Postfix) with ESMTPSA id 2F04C4F4ED3
 for <grub-devel@gnu.org>; Tue, 27 May 2025 11:49:02 +0000 (UTC)
Message-ID: <d8c1144d-5e35-4f42-905d-d7e853a9b15f@jwo.cz>
Date: Tue, 27 May 2025 13:43:43 +0200
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: Add character echo for password input
To: grub-devel@gnu.org
References: <2oc6hir0y51-2oc91edv1sm@nsmail7.0.0--kylin--1>
Content-Language: en-US
In-Reply-To: <2oc6hir0y51-2oc91edv1sm@nsmail7.0.0--kylin--1>
X-Host-Lookup-Failed: Reverse DNS lookup failed for 185.137.144.10 (failed)
Received-SPF: pass client-ip=185.137.144.10; envelope-from=projects@jwo.cz;
 helo=wolf.jwo.cz
X-Spam_score_int: -12
X-Spam_score: -1.3
X-Spam_bar: -
X-Spam_report: (-1.3 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RDNS_NONE=0.793, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
From: =?utf-8?q?Ji=C5=99=C3=AD_=27bindiff=27_Wolker_via_Grub-devel?=
 <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: =?UTF-8?B?SmnFmcOtICdiaW5kaWZmJyBXb2xrZXI=?= <projects@jwo.cz>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

PiBJIGhhdmUgc3VibWl0dGVkIGEgcGF0Y2jCoCB0aXRsZWQgImxpYi1jcnlwdG8tQWRkLWNoYXJh
Y3Rlci1lY2hvLWZvci0gCj4gcGFzc3dwcmQtaW5wdXQucGF0aCIgd2hpY2gKPiAKPiBhZGRyZXNz
ZXMgdGhlIGlzc3VlIG9mIGFkZGluZyBjaGFyYWN0ZXIgZWNobyBmdW5jdGlvbmFsaXR5IGR1cmlu
ZyAKPiBwYXNzd29yZCBpbnB1dCBpbiBHUlVCMi4KPiAKPiBUaGlzIGNoYW5nZSBhaW1zIHRvIGlt
cHJvdmUgdXNlciBleHBlcmllbmNlIGJ5IHByb3ZpZGluZyB2aXN1YWwgZmVlZGJhY2sgCj4gd2hl
biB0eXBpbmcgcGFzc3dvcmRzLgoKQXMgYSBHUlVCIHVzZXIsIEkgd291bGQgZXhwZWN0IHRoaXMg
YmVoYXZpb3IgdG8gYmUgY29uZmlndXJhYmxlLCBzaW5jZSAKc29tZSB1c2VycyBtaWdodCBwcmVm
ZXIgYSBsaXR0bGUgYml0IG1vcmUgb2Ygc2VjdXJpdHkgcHJvdmlkZWQgYnkgbm90IAplY2hvaW5n
IHRoZSBjaGFyYWN0ZXJzLiBDb25zaWRlciBjaGVja2luZyBmb3Igc29tZSBib29sZWFuIGVudmly
b25tZW50IAp2YXJpYWJsZSB1c2luZyDigJhncnViX2Vudl9nZXRfYm9vbCgp4oCZLgoKPiAKPiBU
aGUgY2hhbmdlcyBpbmNsdWRlOgo+IC0gSW1wbGVtZW50YXRpb24gb2YgY2hhcmFjdGVyIGVjaG8g
KCcqJykgZHVyaW5nIHBhc3N3b3JkIGVudHJ5Lgo+IC0gRW5zdXJpbmcgY29tcGF0aWJpbGl0eSB3
aXRoIGV4aXN0aW5nIGZ1bmN0aW9uYWxpdGllcy4KPiAKPiBDb3VsZCB5b3Uga2luZGx5IHJldmll
dyB0aGUgcHJvcG9zZWQgY2hhbmdlcyBhdCB5b3VyIGVhcmxpZXN0IGNvbnZlbmllbmNlPwoKVGhh
bmtzLgpiaW5kaWZmCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
