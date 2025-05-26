Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6DA54C5AD49
	for <grub-devel@archiver.kernel.org>; Mon, 26 May 2025 17:34:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uJbiE-0005T2-6k; Mon, 26 May 2025 13:34:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <projects@jwo.cz>) id 1uJbhw-0005Rg-Rc
 for grub-devel@gnu.org; Mon, 26 May 2025 13:33:57 -0400
Received: from [185.137.144.10] (helo=wolf.jwo.cz)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <projects@jwo.cz>) id 1uJbhu-0000jT-TM
 for grub-devel@gnu.org; Mon, 26 May 2025 13:33:52 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=jwo.cz; s=wolf;
 t=1748280492; bh=RzRfH5eIsvjR+HCI/MvkQuuJ5WPfDmmER47xf+CC3+8=;
 h=Date:From:Subject:To:From;
 b=e0cADnU9MN8WKRN2nOEm79RfKcDcX2ZSdvokyK/Nb7PeEwMSRqvuURcvvLlb4BAZ3
 sGTrYM9W657EJ1HEE2bg3+p2APfh1gY/LDWEkKe/p6/w9hgiQYr27x+EpFvUjIS6js
 6Kx/wXdfyB/zKObv3SI+83oFNjuiiHSY1M+IgW7ozqfNVgPQi/F5HuAih9FuiER6Wz
 37vc/eULvbwi1y3sq1ftzPaH9x8eOQS1mByjBExbCFxG8WK95xMoG+sQcERH2UznAR
 DNfwuRdMaHIAvQYS7umlh9UUWmBz0dmToBadcU+mxcwo3rNzcxdssJRpvLi75bAXfa
 XTx8Z7PSiSQNg==
Received: from [10.42.1.2] (ks.jwo.cz [147.229.206.39])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 (Authenticated sender: wolkerj@jwo.cz)
 by wolf.jwo.cz (Postfix) with ESMTPSA id F37B74F27B6
 for <grub-devel@gnu.org>; Mon, 26 May 2025 17:28:11 +0000 (UTC)
Message-ID: <66777b0a-952f-4a85-aa44-9cf1de05a575@jwo.cz>
Date: Mon, 26 May 2025 19:22:54 +0200
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: =?UTF-8?Q?=5BPATCH_2/2=5D_Docs_for_the_new_options_of_the_=E2=80=98?=
 =?UTF-8?Q?export=E2=80=99_command?=
Content-Language: en-US
To: grub-devel@gnu.org
X-Host-Lookup-Failed: Reverse DNS lookup failed for 185.137.144.10 (failed)
Received-SPF: pass client-ip=185.137.144.10; envelope-from=projects@jwo.cz;
 helo=wolf.jwo.cz
X-Spam_score_int: -12
X-Spam_score: -1.3
X-Spam_bar: -
X-Spam_report: (-1.3 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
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

VGhpcyBkb2N1bWVudHMgdGhlIG5ldyDigJgtZ+KAmSBhbmQg4oCYLXXigJkgb3B0aW9ucyBhZGRl
ZCB0byB0aGUKY29tbWFuZCB0byBhbGxvdyBleHBvcnRpbmcgdmFyaWFibGVzIHRvIHVwcGVyIHNj
b3BlcyBhbmQKY2FuY2VsbGluZyBleHBvcnQgKHVuLWV4cG9ydGluZykgdGhlIHZhcmlhYmxlcy4K
LS0tCiAgZG9jcy9ncnViLnRleGkgfCAxMCArKysrKysrKystCiAgMSBmaWxlIGNoYW5nZWQsIDkg
aW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2RvY3MvZ3J1Yi50ZXhp
IGIvZG9jcy9ncnViLnRleGkKaW5kZXggMzRiMzQ4NGRjLi45NWVmMjQ3YzcgMTAwNjQ0Ci0tLSBh
L2RvY3MvZ3J1Yi50ZXhpCisrKyBiL2RvY3MvZ3J1Yi50ZXhpCkBAIC02OTgxLDkgKzY5ODEsMTcg
QEAgcmVzdWx0IGFzIHNlcXVlbmNlIG9mIEdSVUIgY29tbWFuZHMuCiAgQG5vZGUgZXhwb3J0CiAg
QHN1YnNlY3Rpb24gZXhwb3J0CiAgLUBkZWZmbiBDb21tYW5kIGV4cG9ydCBlbnZ2YXIKK0BkZWZm
biBDb21tYW5kIGV4cG9ydCBbQG9wdGlvbnstLWdsb2JhbH18QG9wdGlvbnstLXVuZXhwb3J0fV0g
ZW52dmFyLi4uCiAgRXhwb3J0IHRoZSBlbnZpcm9ubWVudCB2YXJpYWJsZSBAdmFye2VudnZhcn0u
IEV4cG9ydGVkIHZhcmlhYmxlcyBhcmUgCnZpc2libGUKICB0byBzdWJzaWRpYXJ5IGNvbmZpZ3Vy
YXRpb24gZmlsZXMgbG9hZGVkIHVzaW5nIEBjb21tYW5ke2NvbmZpZ2ZpbGV9LgorCitJZiB0aGUg
KEBvcHRpb257LXV9LCBAb3B0aW9uey0tdW5leHBvcnR9KSBpcyB1c2VkLCB0aGUgdmFyaWFibGUg
aXMgbWFkZSAKYWdhaW4KK2ludG8gYSBsb2NhbCB2YXJpYWJsZS4gVGhpcyBpcyByZXZlcnNlIG9w
ZXJhdGlvbiBvZiB0aGUgCkBjb21tYW5ke2V4cG9ydH0gd2l0aG91dAorYW55IG9wdGlvbnMuCisK
K1RoZSAoQG9wdGlvbnstZ30sIEBvcHRpb257LS1nbG9iYWx9KSBjYXVzZXMgdGhlIHZhcmlhYmxl
IHRvIGJlY29tZSBleHBvcnRlZAorbm90IG9ubHkgdG8gbmV3bHkgY3JlYXRlZCBzY29wZXMsIGJ1
dCBhbHNvIHRvIHRoZSBvcmlnaW5hbCBzY29wZSBhbmQgCmFsbCBpdHMKK3BhcmVudCBzY29wZXMg
d2hlbiB0aGUgZXhlY3V0aW9uIGxlYXZlcyB0aGUgY3VycmVudCBzY29wZS4KICBAZW5kIGRlZmZu
CiAgIC0tIDIuNDUuMwoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
