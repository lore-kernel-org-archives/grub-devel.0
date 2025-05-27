Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A77BFC54ED1
	for <grub-devel@archiver.kernel.org>; Tue, 27 May 2025 12:08:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uJt5Y-000755-B0; Tue, 27 May 2025 08:07:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <projects@jwo.cz>) id 1uJt52-0006wu-AF
 for grub-devel@gnu.org; Tue, 27 May 2025 08:06:55 -0400
Received: from [185.137.144.10] (helo=wolf.jwo.cz)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <projects@jwo.cz>) id 1uJt4y-0005lu-01
 for grub-devel@gnu.org; Tue, 27 May 2025 08:06:52 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=jwo.cz; s=wolf;
 t=1748347582; bh=81hRDMckJx+CZPAY/lnBqotOxI8PgegdTwkFowqDXEY=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=JV0inLi+NX+kl9evgCRWiEzbZQQaYiesTlTJ6h3S49FGgWquAdVdTScUS1WJMnpxw
 POzygAAR82GQ4+/BfLfiutgCUOLaPJ7/mVO5PKRyqy4rrLWWAw6VJbfechl5bJ2QK+
 gGa1lxkacLiFqMMP3AswYYZiKJZIWpJaeDkPqFATl7tmd2cZYD23Nv1va7Cr6qyg3U
 Piuh66y6vdSCF8KdWyGTJM65ALoZecDcMVQ/jwh/Zl785aW4PNdR6TkNvp4Q5QldIC
 dYduKSSa+rpZLsiEkEuKQuiSBNi9SWklRtAeoiNzZOf4qB+2TkBdu17F6V1i8r6cB7
 jzA8CnvAl43Mw==
Received: from [10.42.1.2] (ks.jwo.cz [147.229.206.39])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1))
 (No client certificate requested)
 (Authenticated sender: wolkerj@jwo.cz)
 by wolf.jwo.cz (Postfix) with ESMTPSA id 68C734F4F73;
 Tue, 27 May 2025 12:06:22 +0000 (UTC)
Message-ID: <c86bd39e-37c6-490a-bba5-2bde12d75514@jwo.cz>
Date: Tue, 27 May 2025 14:01:04 +0200
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] Option to set title of submenus
To: Avnish Chouhan <avnish@linux.ibm.com>
References: <mailman.5394.1748289237.3672.grub-devel@gnu.org>
 <88a22fdaedaa4bd56ed4c51fe204600a@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <88a22fdaedaa4bd56ed4c51fe204600a@linux.ibm.com>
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
Cc: =?UTF-8?B?SmnFmcOtICdiaW5kaWZmJyBXb2xrZXI=?= <projects@jwo.cz>,
 grub-devel-request@gnu.org, grub-devel@gnu.org
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

PiBIaSBKacWZw60sCj4gCj4gU29tZXRoaW5nIGxpa2UgdGhpcyBiZWxvdyBtaWdodCBiZSBiZXR0
ZXIgaGVyZSEKPiAKPiBb4oCmIHNvdXJjZSBjb2RlIGZpeGVzIOKApl0KCkhpIEF2bmlzaCwKClRo
YW5rcyBmb3IgeW91IGZpeCBzdWdnZXN0aW9ucy4KCkkgZGlkIG5vdCB3cml0ZSBhbnl0aGluZyBp
biB0aGUgR05VIGNvZGluZyBzdHlsZSBmb3IgYSBsb25nIHRpbWUuIEFsc28sCnVzaW5nIG15IGRl
ZmF1bHQgbWFpbCBjbGllbnQgd2FzIGFic29sdXRlbHkgd3JvbmcgKGFuZCBsYXp5KSBkZWNpc2lv
biDigJMKaXQgZGlkIGNvcnJ1cHQgd2hpdGVzcGFjZSBpbiB0aGUgcGF0Y2hlcy4KCkknbSBzb3Jy
eSBhbmQgSSdsbCBzZW5kIHJldmlld2VkIHBhdGNoZXMgaW4gYSBmZXcgbWludXRlcy4KClRoYW5r
cy4KYmluZGlmZgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
