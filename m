Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C8171C83F21
	for <grub-devel@archiver.kernel.org>; Tue, 15 Jul 2025 13:09:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ubfOc-0002XM-DC; Tue, 15 Jul 2025 09:08:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ubeum-0003Z5-Bk
 for grub-devel@gnu.org; Tue, 15 Jul 2025 08:38:08 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ubeuj-0001ko-PL
 for grub-devel@gnu.org; Tue, 15 Jul 2025 08:37:43 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:59114 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S998730AblGOMhe (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 15 Jul 2025 14:37:34 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 15 Jul 2025 14:37:33 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Frediano Ziglio <frediano.ziglio@cloud.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v3] loader/efi/linux: Return correct size from LoadFile
Message-ID: <20250715123733.vkmir52vzbkniztc@tomti.i.net-space.pl>
References: <20250714080859.621875-1-frediano.ziglio@cloud.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250714080859.621875-1-frediano.ziglio@cloud.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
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

T24gTW9uLCBKdWwgMTQsIDIwMjUgYXQgMDk6MDg6NDhBTSArMDEwMCwgRnJlZGlhbm8gWmlnbGlv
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
IENoYW5nZXMgc2luY2UgdjE6Cj4gLSBpbXByb3ZlZCBjb21taXQgbWVzc2FnZQo+Cj4gQ2hhbmdl
cyBzaW5jZSB2MjoKPiAtIHJldHVybiBzaXplIG9ubHkgZm9yIEVGSV9TVUNDRVNTLgo+IC0tLQo+
ICBncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jIHwgMiArKwo+ICAxIGZpbGUgY2hhbmdlZCwg
MiBpbnNlcnRpb25zKCspCj4KPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xvYWRlci9lZmkvbGlu
dXguYyBiL2dydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMKPiBpbmRleCAzNmRlYTI5MzEuLjMz
NDE1Njc0YyAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jCj4gKysr
IGIvZ3J1Yi1jb3JlL2xvYWRlci9lZmkvbGludXguYwo+IEBAIC0zNjUsNiArMzY1LDggQEAgZ3J1
Yl9lZmlfaW5pdHJkX2xvYWRfZmlsZTIgKGdydWJfZWZpX2xvYWRfZmlsZTJfdCAqdGhpcywKPgo+
ICAgIGlmIChncnViX2luaXRyZF9sb2FkICgmaW5pdHJkX2N0eCwgYnVmZmVyKSkKPiAgICAgIHN0
YXR1cyA9IEdSVUJfRUZJX0RFVklDRV9FUlJPUjsKPiArICBpZiAoc3RhdHVzID09IEdSVUJfRUZJ
X1NVQ0NFU1MpCgoiZWxzZSIgc2hvdWxkIGJlIGVub3VnaCBoZXJlLi4uCgo+ICsgICAgKmJ1ZmZl
cl9zaXplID0gaW5pdHJkX3NpemU7CgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
