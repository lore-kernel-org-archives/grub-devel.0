Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CF0D8C4345F
	for <grub-devel@archiver.kernel.org>; Sun, 28 Apr 2024 00:11:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s0s7V-00066R-VV; Sat, 27 Apr 2024 20:10:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <forestix@nom.one>) id 1s0s7R-000665-Gi
 for grub-devel@gnu.org; Sat, 27 Apr 2024 20:10:14 -0400
Received: from c.mail.sonic.net ([64.142.111.80])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <forestix@nom.one>) id 1s0s7J-0007Dj-CW
 for grub-devel@gnu.org; Sat, 27 Apr 2024 20:10:09 -0400
Received: from 192-184-191-122.static.sonic.net
 (192-184-191-122.static.sonic.net [192.184.191.122])
 (authenticated bits=0)
 by c.mail.sonic.net (8.16.1/8.16.1) with ESMTPA id 43S0A0wq019064;
 Sat, 27 Apr 2024 17:10:00 -0700
From: Forest <forestix@nom.one>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Glenn Washburn <development@efficientek.com>
Subject: Re: [PATCH v2] cryptodisk: allow the user to retry failed passphrases
Date: Sat, 27 Apr 2024 17:10:00 -0700
Message-ID: <v64r2j53177u0r8ka9ooqolgsg8l5a6esp@sonic.net>
References: <97561jd84or7mmdeugqh05lkdq168be1s5@sonic.net>
 <20240427041556.23bcb35b@crass-HP-ZBook-15-G2>
In-Reply-To: <20240427041556.23bcb35b@crass-HP-ZBook-15-G2>
MIME-Version: 1.0
X-Sonic-CAuth: UmFuZG9tSVZ6CNq64AUwssZ6wnQqdwOWod6+WcIYX2OIn5pQzlSD1rnSFydwIQS0Kdr3uozXfDbfvkjHmAXywwVnEwJ50QgF
X-Sonic-ID: C;cJF3p/ME7xGf6oQfwL7DjQ== M;pBCNp/ME7xGf6oQfwL7DjQ==
X-Sonic-Spam-Details: 0.0/5.0 by cerberusd
Received-SPF: pass client-ip=64.142.111.80; envelope-from=forestix@nom.one;
 helo=c.mail.sonic.net
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_LOW=-0.7,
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gU2F0LCAyNyBBcHIgMjAyNCAwNDoxODoyOSAtMDUwMCwgR2xlbm4gV2FzaGJ1cm4gd3JvdGU6
Cgo+SXRzIGFsc28gYSBnb29kIGlkZWEgdG8gYWx3YXlzIENDIERhbmllbCBvbiBwYXRjaGVzLiBU
aGV5IG1heSBtb3JlIGVhc2lseQo+Z2V0IGRyb3BwZWQgb3RoZXJ3aXNlLgoKVGhhbmtzLiBXaWxs
IGRvLgoKPlRoaXMgZG9lcyBub3QgYWNjb3VudCBmb3IgdHJpZXNfZW52IG5vdCBiZWluZyBhIG51
bWVyaWMgdmFsdWUgd2l0aCBubwo+Z2FyYmFnZSBhdCB0aGUgZW5kIG9yIHRoZSBlbXB0eSBzdHJp
bmcuIEkgdGhpbmsgdGhlIGFib3ZlIGxpbmUgc2hvdWxkIGJlCj5yZXBsYWNlZCB3aXRoOgo+Cj5p
ZiAodHJpZXNfZW52ICE9IE5VTEwgJiYgdHJpZXNfZW52WzBdICE9ICdcMCcpCj4gIHsKPiAgICBj
b25zdCBjaGFyICpwID0gTlVMTDsKPiAgICB0cmllcyA9IGdydWJfc3RydG91bCAodHJpZXNfZW52
LCAmcCwgMCk7Cj4KPiAgICBpZiAoKnAgIT0gJ1wwJykKPiAgICAgIHsKPglncnViX2Vycm9yIChn
cnViX2Vycm5vLAo+CQkgICAgTl8oIm5vbi1udW1lcmljIG9yIGludmFsaWQgdmFsdWUgZm9yIGNy
eXB0b2Rpc2tfcGFzc3BocmFzZV90cmllczogYCVzJyIpLAo+CQkgICAgdHJpZXNfZW52KTsKPgln
b3RvIGVycm9yOwo+ICAgICAgfQo+ICB9CgpUaGlzIGRvZXNuJ3QgYWNjb3VudCBmb3IgZ3J1Yl9z
dHJ0b3VsKCkgaWdub3JpbmcgdHJhaWxpbmcgdGV4dCwgc28gaXQKZ2VuZXJhdGVzIGFuIGVycm9y
IHdpdGggYSBwb3RlbnRpYWxseSBzdGFsZS9taXNsZWFkaW5nIGdydWJfZXJybm8gdmFsdWUuCgpN
eSBuZXh0IHJldiB3aWxsIGluY2x1ZGUgeW91ciBzdWdnZXN0aW9uIHdpdGggYSBmaXggZm9yIHRo
YXQgY2FzZS4KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
