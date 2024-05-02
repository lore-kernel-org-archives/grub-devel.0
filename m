Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F10CBC4345F
	for <grub-devel@archiver.kernel.org>; Thu,  2 May 2024 16:41:22 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s2ZUG-0002c5-1P; Thu, 02 May 2024 12:40:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <prote@fmi.uni-stuttgart.de>)
 id 1s2ZUA-0002Zh-Ri
 for grub-devel@gnu.org; Thu, 02 May 2024 12:40:43 -0400
Received: from mailgw.informatik.uni-stuttgart.de ([129.69.211.41]
 helo=mx1.informatik.uni-stuttgart.de)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <prote@fmi.uni-stuttgart.de>)
 id 1s2ZU4-00034G-Pi
 for grub-devel@gnu.org; Thu, 02 May 2024 12:40:42 -0400
Received: by mx1.informatik.uni-stuttgart.de (Postfix, from userid 65534)
 id AA0D7D4227; Thu,  2 May 2024 18:40:20 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=informatik.uni-stuttgart.de; i=@informatik.uni-stuttgart.de;
 q=dns/txt; s=mailgw; t=1714668020; h=date : from : to : subject :
 message-id : in-reply-to : references : mime-version : content-type :
 content-transfer-encoding : from;
 bh=oWKqhW5ldVN9xw2zxPGx+XPn0xoQkc8x7mY4n5qZfOM=;
 b=mgjyjPULz/FbmS2vjhXC5KV8etsWqsXUE/M1Dce7BrYM52IDehsPdG1qR9XtgRJvPZc9y
 qJRW4Pg4llirkDBZYo1FTboKni7DyT8tRvTMkyaHFB1NzCUuCXmIy4G3J8MINO1i2LV8S4T
 Xz6OURtMJsxbAYUO7son1QHPwJizjs8=
Received: from theomail.fmi.uni-stuttgart.de
 (theomail.informatik.uni-stuttgart.de [129.69.181.203])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits))
 (No client certificate requested)
 by mx1.informatik.uni-stuttgart.de (Postfix) with ESMTPS id 4DE53D4081
 for <grub-devel@gnu.org>; Thu,  2 May 2024 18:40:17 +0200 (CEST)
Received: from localhost.localdomain (prote.ovpn.informatik.uni-stuttgart.de
 [129.69.186.32])
 by theomail.fmi.uni-stuttgart.de (Postfix) with ESMTPSA id B679E21F698
 for <grub-devel@gnu.org>; Thu,  2 May 2024 18:40:17 +0200 (CEST)
Date: Thu, 2 May 2024 18:40:16 +0200
From: Horst Prote <prote@fmi.uni-stuttgart.de>
To: grub-devel@gnu.org
Subject: Re: bug #61620: Grub2 fails to detect LVM volumes with: error: disk
 `lvmid/*/*' not found
Message-ID: <20240502184016.19058b8d@fmi.uni-stuttgart.de>
In-Reply-To: <20240426182719.5d2d7a1f@crass-HP-ZBook-15-G2>
References: <20240403102359.3904b63c@fmi.uni-stuttgart.de>
 <20240426182719.5d2d7a1f@crass-HP-ZBook-15-G2>
X-Mailer: Claws Mail 4.2.0 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: neutral client-ip=129.69.211.41;
 envelope-from=prote@fmi.uni-stuttgart.de; helo=mx1.informatik.uni-stuttgart.de
X-Spam_score_int: -33
X-Spam_score: -3.4
X-Spam_bar: ---
X-Spam_report: (-3.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H3=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_NEUTRAL=0.779 autolearn=ham autolearn_force=no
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

T24gMjYuMDQuMjAyNCwgR2xlbm4gV2FzaGJ1cm4gd3JvdGU6Cgo+IE9uIFdlZCwgMyBBcHIgMjAy
NCAxMDoyMzo1OSArMDIwMAo+IEhvcnN0IFByb3RlIDxwcm90ZUBmbWkudW5pLXN0dXR0Z2FydC5k
ZT4gd3JvdGU6Cj4gCj4gPiBIaSwKPiA+IAo+ID4gY291bGQgdGhlIHBhdGNoIHN1cHBsaWVkIGlu
IGJ1ZyAjNjE2MjAKPiA+IChodHRwczovL3NhdmFubmFoLmdudS5vcmcvYnVncy8/ZnVuYz1kZXRh
aWxpdGVtJml0ZW1faWQ9NjE2MjApIHBsZWFzZSBiZQo+ID4gcmV2aWV3ZWQgYW5kIGFwcGxpZWQu
ICAKPiAKPiBVbmZvcnR1bmF0ZWx5LCB0aGUgaXNzdWVzIHRyYWNrZXIgaXMgbW9zdGx5IHVudXNl
ZC4gUGF0Y2hlcyBhcmUKPiBleGNsdXNpdmVseSByZXZpZXdlZCBvbiB0aGlzIGxpc3QuIEl0IHdv
dWxkIGJlIG5pY2UgaWYgcGF0Y2hlcwo+IHN1Ym1pdHRlZCBvbiB0aGUgaXNzdWUgdHJhY2tlciB3
ZXJlIGF1dG9tYXRpY2FsbHkgc3VibWl0dGVkIHRvIHRoaXMKPiBsaXN0LCBidXQgYWxhcyB0aGV5
IGFyZSBub3QuIFRoZXJlIHNob3VsZCBiZSByZWFsbHkgYW5ub3lpbmcgYmxpbmtpbmcKPiB0ZXh0
IG9uIHRoZSBpc3N1ZSB0cmFja2VyIHNheWluZyB0aGF0IHBhdGNoZXMgd2lsbCBub3QgYmUgbG9v
a2VkIGF0Cj4gdW5sZXNzIHRoZXkgYXJlIHNlbnQgdG8gdGhpcyBsaXN0IGZvciByZXZpZXcuCj4g
Cj4gV291bGQgeW91IGJlIHdpbGxpbmcgdG8gc3VibWl0IHRoZSBwYXRjaCB0byB0aGUgbGlzdCBz
byBpdCBjYW4gYmUKPiByZXZpZXdlZD8KT0ssIGhlcmUgaXMgdGhlIHBhdGNoIGZyb20gYnVnICM2
MTYyMCBhcyBzdXBwbGllZCBieQpodHRwczovL3NhdmFubmFoLmdudS5vcmcvdXNlcnMvcm9naWVy
Nzc3CgotLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0K
SW5kZXg6IGdydWIyLTIuMDIrZGZzZzEvZ3J1Yi1jb3JlL2Rpc2svbHZtLmMKPT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PQot
LS0gZ3J1YjItMi4wMitkZnNnMS5vcmlnL2dydWItY29yZS9kaXNrL2x2bS5jCisrKyBncnViMi0y
LjAyK2Rmc2cxL2dydWItY29yZS9kaXNrL2x2bS5jCkBAIC0yNTMsNyArMjUzLDcgQEAgZXJyb3Jf
cGFyc2luZ19tZXRhZGF0YToKCiAgIHAgPSBxID0gKGNoYXIgKilwdHI7CgotICBpZiAoZ3J1Yl9h
ZGQgKChncnViX3NpemVfdCltZXRhZGF0YWJ1ZiwgKGdydWJfc2l6ZV90KW1kYV9zaXplLCAmcHRy
KSkKKyAgaWYgKGdydWJfYWRkIChwdHIsIChncnViX3NpemVfdClncnViX2xlX3RvX2NwdTY0IChy
bG9jbi0+c2l6ZSksICZwdHIpKQogICAgIGdvdG8gZXJyb3JfcGFyc2luZ19tZXRhZGF0YTsKCiAg
IG1kYV9lbmQgPSAoY2hhciAqKXB0cjsKLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLQoKPiBHbGVubgpIb3JzdAoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1k
ZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwK
