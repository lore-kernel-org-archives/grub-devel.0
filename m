Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 32164E7718B
	for <grub-devel@archiver.kernel.org>; Fri, 27 Dec 2024 13:51:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tRAkB-0008FN-5h; Fri, 27 Dec 2024 08:51:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <debian@felixdoerre.de>)
 id 1tRAk9-0008Ez-78
 for grub-devel@gnu.org; Fri, 27 Dec 2024 08:51:09 -0500
Received: from dogcraft.de ([2a01:4f9:4b:1948::2])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <debian@felixdoerre.de>)
 id 1tRAk4-0005ZO-SE
 for grub-devel@gnu.org; Fri, 27 Dec 2024 08:51:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=felixdoerre.de; s=gen; h=Content-Transfer-Encoding:Content-Type:In-Reply-To
 :References:To:From:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:Cc:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=oBmQ3VVD+NfEUyy8F7cyUYMqsNKiJlDU2kYCsuQXkw4=; b=0B7RBn7Ud/SO1EvFfruvDbnTJE
 /vMDOi4apWu2G1m3EROQxfqwLF6kbmenOKHpKxIf3as/DXhNLKyerzyObdsip0Dh8Per1j5UWrGTF
 i1CJKCkl2kLL6hXsZftwF5FqfYcgVBKjCbUz8tH7uzYGtFKP5ozQu8yUYcNbABfPKgYEnfe/HJekT
 bm5q/nn62J12X9FI1sUM7c/Bepd9JWuzvrhEM+RUbpsgd3O9qmSWtgCmi10IcZPs0/FvZwje1pusy
 t1kkgYHV3RduiXsh5/5QNh5Fgfmju5YmKY7OCT1PvZnwj4HDUj1tPMBaqZTlviBFEDuHwPujIm/Cd
 jSaJ7Dhw==;
Received: from
 dynamic-2a02-3100-593d-dd00-87f4-59fe-1f0c-16b4.310.pool.telefonica.de
 ([2a02:3100:593d:dd00:87f4:59fe:1f0c:16b4]:42598)
 by dogcraft.de with esmtpsa (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
 (Exim 4.96) (envelope-from <debian@felixdoerre.de>)
 id 1tRAjz-005EvN-1r for grub-devel@gnu.org;
 Fri, 27 Dec 2024 14:51:00 +0100
Message-ID: <f0d36ce9-3acf-4cc4-a143-609c0b4d711c@felixdoerre.de>
Date: Fri, 27 Dec 2024 14:50:58 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] grub-mkconfig/10_linux: fix zfs root pool-name
 identification
To: grub-devel@gnu.org
References: <4c7ecc19-b2f4-4a85-b3f1-b3103d4f2ac2@felixdoerre.de>
Content-Language: en-US
In-Reply-To: <4c7ecc19-b2f4-4a85-b3f1-b3103d4f2ac2@felixdoerre.de>
Received-SPF: pass client-ip=2a01:4f9:4b:1948::2;
 envelope-from=debian@felixdoerre.de; helo=dogcraft.de
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
From: =?utf-8?q?Felix_D=C3=B6rre_via_Grub-devel?= <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: =?UTF-8?Q?Felix_D=C3=B6rre?= <debian@felixdoerre.de>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SSd2ZSBhbHNvIHRha2VuIGEgcXVpY2sgbG9vayBhdCBhIHByZXZpb3VzIHBhdGNoIHN1Ym1pdHRl
ZCBmb3IgdGhpcyBpc3N1ZSBbMF0sIGFwcGxpZWQgdG8gY3VycmVudCBtYXN0ZXIgYW5kIHRlc3Rl
ZCBpdCBsb2NhbGx5LgpSZWdhcmRpbmcgdGhpcyBjb25jZXJuOgoKPiBGb3IgYW4gdW5rbm93biBy
ZWFzb24geGdldHRleHQgaGFuZ3MgZHVyaW5nIGJ1aWxkIGFmdGVyIHRoaXMgcGF0Y2guCj4gQ291
bGQgeW91IGNoZWNrIHdoYXQgaXMgZ29pbmcgb24/CgpUaGUgYnVpbGQgY29tcGxldGVzIHdpdGgg
eGdldHRleHQgKEdOVSBnZXR0ZXh0LXRvb2xzKSAwLjIyLjUgYW5kIGdydWIucG90IGlzIGNyZWF0
ZWQgd2l0aG91dCBtZSBzZWVpbmcgYW55IHByb2JsZW0uCgpJZiB5b3UgcHJlZmVyIHRoYXQgcGF0
Y2gsIGFuZCB0aGUgaXNzdWUgc3RpbGwgcGVyc2lzdHMsIEknZCBiZSBoYXBweSB0byB0cnkgdG8g
c29sdmUgdGhpcyBpc3N1ZSwgaWYgSSdtIGFibGUgdG8gcmVwcm9kdWNlIGl0LgoKLS0gCktpbmQg
cmVnYXJkcywKRmVsaXggRMO2cnJlCgpbMF06IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9hcmNoaXZl
L2h0bWwvZ3J1Yi1kZXZlbC8yMDIwLTEyL21zZzAwMjM5Lmh0bWwKCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
