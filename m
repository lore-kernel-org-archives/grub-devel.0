Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8085BC83F1B
	for <grub-devel@archiver.kernel.org>; Fri, 11 Jul 2025 13:20:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uaDf1-0005Gn-9J; Fri, 11 Jul 2025 09:19:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uaDez-0005GY-FI
 for grub-devel@gnu.org; Fri, 11 Jul 2025 09:19:29 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uaDex-0003f9-GA
 for grub-devel@gnu.org; Fri, 11 Jul 2025 09:19:29 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:50440 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1911325AblGKNTY (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 11 Jul 2025 15:19:24 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 11 Jul 2025 15:19:23 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Frediano Ziglio <frediano.ziglio@cloud.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2] loader/efi/linux: Return correct size from LoadFile
Message-ID: <20250711131923.tkhhd2lxa4gxypch@tomti.i.net-space.pl>
References: <20250711075952.174504-1-frediano.ziglio@cloud.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250711075952.174504-1-frediano.ziglio@cloud.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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

T24gRnJpLCBKdWwgMTEsIDIwMjUgYXQgMDg6NTk6NTBBTSArMDEwMCwgRnJlZGlhbm8gWmlnbGlv
IHZpYSBHcnViLWRldmVsIHdyb3RlOgo+IEZyb20gVUVGSSBzcGVjaWZpY2F0aW9ucyAyLjEwLCBz
ZWN0aW9uIDEzLjIuMiwKPiAiRUZJX0xPQURfRklMRTJfUFJPVE9DT0wuTG9hZEZpbGUiIChzZWUK
PiBodHRwczovL3VlZmkub3JnL3NwZWNzL1VFRkkvMi4xMC8xM19Qcm90b2NvbHNfTWVkaWFfQWNj
ZXNzLmh0bWwpLAo+IGZvciBCdWZmZXJTaXplOgo+Cj4gICAgIE9uIGlucHV0IHRoZSBzaXplIG9m
IEJ1ZmZlciBpbiBieXRlcy4gT24gb3V0cHV0IHdpdGggYSByZXR1cm4gY29kZQo+ICAgICBvZiBF
RklfU1VDQ0VTUywgdGhlIGFtb3VudCBvZiBkYXRhIHRyYW5zZmVycmVkIHRvIEJ1ZmZlci4gT24g
b3V0cHV0Cj4gICAgIHdpdGggYSByZXR1cm4gY29kZSBvZiBFRklfQlVGRkVSX1RPT19TTUFMTCwg
dGhlIHNpemUgb2YgQnVmZmVyCj4gICAgIHJlcXVpcmVkIHRvIHJldHJpZXZlIHRoZSByZXF1ZXN0
ZWQgZmlsZS4KPgo+IHNvIHNldCAqYnVmZmVyX3NpemUgY29ycmVjdGx5Lgo+Cj4gU2lnbmVkLW9m
Zi1ieTogRnJlZGlhbm8gWmlnbGlvIDxmcmVkaWFuby56aWdsaW9AY2xvdWQuY29tPgo+IC0tLQo+
IENoYW5nZXMgc2luY2UgdjE6Cj4gLSBpbXByb3ZlZCBjb21taXQgbWVzc2FnZQoKVGhhbmsgeW91
IQoKPiAtLS0KPiAgZ3J1Yi1jb3JlL2xvYWRlci9lZmkvbGludXguYyB8IDEgKwo+ICAxIGZpbGUg
Y2hhbmdlZCwgMSBpbnNlcnRpb24oKykKPgo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvbG9hZGVy
L2VmaS9saW51eC5jIGIvZ3J1Yi1jb3JlL2xvYWRlci9lZmkvbGludXguYwo+IGluZGV4IDM2ZGVh
MjkzMS4uY2FlZWJlMWVjIDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4
LmMKPiArKysgYi9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jCj4gQEAgLTM2Myw2ICszNjMs
NyBAQCBncnViX2VmaV9pbml0cmRfbG9hZF9maWxlMiAoZ3J1Yl9lZmlfbG9hZF9maWxlMl90ICp0
aGlzLAo+Cj4gICAgZ3J1Yl9kcHJpbnRmICgibGludXgiLCAiUHJvdmlkaW5nIGluaXRyZCB2aWEg
RUZJX0xPQURfRklMRTJfUFJPVE9DT0xcbiIpOwo+Cj4gKyAgKmJ1ZmZlcl9zaXplID0gaW5pdHJk
X3NpemU7Cj4gICAgaWYgKGdydWJfaW5pdHJkX2xvYWQgKCZpbml0cmRfY3R4LCBidWZmZXIpKQo+
ICAgICAgc3RhdHVzID0gR1JVQl9FRklfREVWSUNFX0VSUk9SOwoKSU1PIGNvZGUgaXMgc3RpbGwg
bm90IGluIGxpbmUgd2l0aCB0aGUgc3BlYy4gSWYgeW91IHRoaW5rIGl0IGlzIGNvcnJlY3QKaXQg
YmVncyBmb3IgYSBjb21tZW50IGluIHRoZSBjb2RlIGFuZCBhIGJsdXJiIGluIGEgY29tbWl0IG1l
c3NhZ2UuCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
