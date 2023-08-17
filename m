Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 43E80C27C7A
	for <grub-devel@archiver.kernel.org>; Thu, 17 Aug 2023 05:49:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qWVsd-0005sH-59; Thu, 17 Aug 2023 01:49:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1qWVsT-0005rs-9Z
 for grub-devel@gnu.org; Thu, 17 Aug 2023 01:49:02 -0400
Received: from mx3.molgen.mpg.de ([141.14.17.11])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1qWVsQ-0003lR-U3
 for grub-devel@gnu.org; Thu, 17 Aug 2023 01:49:01 -0400
Received: from [192.168.0.2] (unknown [95.90.232.56])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id 88E5761E5FE01;
 Thu, 17 Aug 2023 07:48:39 +0200 (CEST)
Message-ID: <7aa92eaf-a430-4c38-81f4-9c459c9ad42f@molgen.mpg.de>
Date: Thu, 17 Aug 2023 07:48:39 +0200
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1] readd build dependency for startup_raw.S
Content-Language: en-US
To: Glenn Washburn <development@efficientek.com>
References: <20230816095501.18368-1-olaf@aepfle.de>
 <20230816143343.324debe3@crass-HP-ZBook-15-G2>
Cc: Olaf Hering <olaf@aepfle.de>, grub-devel@gnu.org
From: Paul Menzel <pmenzel@molgen.mpg.de>
In-Reply-To: <20230816143343.324debe3@crass-HP-ZBook-15-G2>
Received-SPF: pass client-ip=141.14.17.11; envelope-from=pmenzel@molgen.mpg.de;
 helo=mx3.molgen.mpg.de
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

RGVhciBHbGVubiwKCgpBbSAxNi4wOC4yMyB1bSAyMTozMyBzY2hyaWViIEdsZW5uIFdhc2hidXJu
OgoKPiBUaGVyZSdzIGFuIGV4dHJhICdkJyBpbiByZWFkIGluIHRoZSBzdWJqZWN0IGxpbmUuCgpJ
IHRoaW5rIGl04oCZcyBzdXBwb3NlZCB0byBiZSDigJxyZS1hZGTigJ0sIHRoYXQgbWVhbnMgdG8g
YWRkIGl0IGJhY2suCgoKS2luZCByZWdhcmRzLAoKUGF1bAoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1k
ZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwK
