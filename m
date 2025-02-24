Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4670DC021A4
	for <grub-devel@archiver.kernel.org>; Mon, 24 Feb 2025 16:51:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tmbff-0003mN-Br; Mon, 24 Feb 2025 11:51:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tmbfb-0003k5-65
 for grub-devel@gnu.org; Mon, 24 Feb 2025 11:51:03 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tmbfZ-0001xF-KT
 for grub-devel@gnu.org; Mon, 24 Feb 2025 11:51:02 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:58024 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2205551AblBXQu6 (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 24 Feb 2025 17:50:58 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 24 Feb 2025 17:50:57 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Egor Ignatov <egori@altlinux.org>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 3/3] fs/xfs: Propagate incorrect inode error from
 grub_xfs_read_inode
Message-ID: <20250224165057.5tztvaowqbzpmznw@tomti.i.net-space.pl>
References: <20250123174415.1251915-1-egori@altlinux.org>
 <20250123174415.1251915-4-egori@altlinux.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250123174415.1251915-4-egori@altlinux.org>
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

T24gVGh1LCBKYW4gMjMsIDIwMjUgYXQgMDg6NDQ6MTVQTSArMDMwMCwgRWdvciBJZ25hdG92IHdy
b3RlOgo+IFRoZSBpbmNvcnJlY3QgaW5vZGUgZXJyb3IgZnJvbSBncnViX3hmc19yZWFkX2lub2Rl
IGRpZCBub3QgcHJvcGFnYXRlIGJlY2F1c2UKClNvbWV0aGluZyBpcyBvZmYgaGVyZS4gWW91IGRy
b3AgdHdvIGdydWJfcHJpbnRfZXJyb3IoKSBjYWxscyBidXQgbWVudGlvbgpvbmUgYWZ0ZXIgZ3J1
Yl94ZnNfcmVhZF9pbm9kZSgpIGNhbGwgb25seS4gU28/Cgo+IGdydWJfcHJpbnRfZXJyb3IoKSBy
ZXNldHRlZCBncnViX2Vycm5vLCBhbmQgZ3J1Yl94ZnNfaXRlcmF0ZV9kaXIoKSBkaWQgbm90CgpT
aG91bGQgbm90IHdlIHJlc3RvcmUgZ3J1Yl9lcnJubyBhZnRlciBncnViX3ByaW50X2Vycm9yKCkg
aW5zdGVhZD8KCj4gaGFuZGxlIGl0IGF0IGFsbC4KPgo+IFNpZ25lZC1vZmYtYnk6IEVnb3IgSWdu
YXRvdiA8ZWdvcmlAYWx0bGludXgub3JnPgo+IC0tLQo+ICBncnViLWNvcmUvZnMveGZzLmMgfCAx
NCArKysrKysrKysrKystLQo+ICAxIGZpbGUgY2hhbmdlZCwgMTIgaW5zZXJ0aW9ucygrKSwgMiBk
ZWxldGlvbnMoLSkKPgo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvZnMveGZzLmMgYi9ncnViLWNv
cmUvZnMveGZzLmMKPiBpbmRleCBiYTMxNTU5YzVjLi42MGFiYTFkZDhkIDEwMDY0NAo+IC0tLSBh
L2dydWItY29yZS9mcy94ZnMuYwo+ICsrKyBiL2dydWItY29yZS9mcy94ZnMuYwo+IEBAIC03ODAs
NyArNzgwLDYgQEAgc3RhdGljIGludCBpdGVyYXRlX2Rpcl9jYWxsX2hvb2sgKGdydWJfdWludDY0
X3QgaW5vLCBjb25zdCBjaGFyICpmaWxlbmFtZSwKPiAgICBmZGlybyA9IGdydWJfbWFsbG9jIChn
cnViX3hmc19mc2hlbHBfc2l6ZShjdHgtPmRpcm8tPmRhdGEpICsgMSk7Cj4gICAgaWYgKCFmZGly
bykKPiAgICAgIHsKPiAtICAgICAgZ3J1Yl9wcmludF9lcnJvciAoKTsKPiAgICAgICAgcmV0dXJu
IDA7Cj4gICAgICB9Cj4KPiBAQCAtNzkyLDcgKzc5MSw2IEBAIHN0YXRpYyBpbnQgaXRlcmF0ZV9k
aXJfY2FsbF9ob29rIChncnViX3VpbnQ2NF90IGlubywgY29uc3QgY2hhciAqZmlsZW5hbWUsCj4g
ICAgZXJyID0gZ3J1Yl94ZnNfcmVhZF9pbm9kZSAoY3R4LT5kaXJvLT5kYXRhLCBpbm8sICZmZGly
by0+aW5vZGUpOwo+ICAgIGlmIChlcnIpCj4gICAgICB7Cj4gLSAgICAgIGdydWJfcHJpbnRfZXJy
b3IgKCk7Cj4gICAgICAgIGdydWJfZnJlZSAoZmRpcm8pOwo+ICAgICAgICByZXR1cm4gMDsKPiAg
ICAgIH0KPiBAQCAtODMyLDkgKzgzMCwxMyBAQCBncnViX3hmc19pdGVyYXRlX2RpciAoZ3J1Yl9m
c2hlbHBfbm9kZV90IGRpciwKPiAgCS8qIFN5bnRoZXNpemUgdGhlIGRpcmVudHJpZXMgZm9yIGAu
JyBhbmQgYC4uJy4gICovCj4gIAlpZiAoaXRlcmF0ZV9kaXJfY2FsbF9ob29rIChkaXJvLT5pbm8s
ICIuIiwgJmN0eCkpCj4gIAkgIHJldHVybiAxOwo+ICsJZWxzZSBpZiAoZ3J1Yl9lcnJubykKCmVs
c2UgaWYgKGdydWJfZXJybm8gIT0gR1JVQl9FUlJfTk9ORSkKCj4gKwkgIHJldHVybiAwOwo+Cj4g
IAlpZiAoaXRlcmF0ZV9kaXJfY2FsbF9ob29rIChwYXJlbnQsICIuLiIsICZjdHgpKQo+ICAJICBy
ZXR1cm4gMTsKPiArCWVsc2UgaWYgKGdydWJfZXJybm8pCgpEaXR0byBhbmQgYmVsb3cgcGxlYXNl
Li4uCgo+ICsJICByZXR1cm4gMDsKPgo+ICAJZm9yIChpID0gMDsgaSA8IGhlYWQtPmNvdW50ICYm
Cj4gIAkgICAgIChncnViX3VpbnQ4X3QgKikgZGUgPCAoKGdydWJfdWludDhfdCAqKSBkaXIgKyBn
cnViX3hmc19mc2hlbHBfc2l6ZSAoZGlyLT5kYXRhKSk7IGkrKykKPiBAQCAtODc1LDYgKzg3Nyw5
IEBAIGdydWJfeGZzX2l0ZXJhdGVfZGlyIChncnViX2ZzaGVscF9ub2RlX3QgZGlyLAo+ICAJICAg
ICAgfQo+ICAJICAgIGRlLT5uYW1lW2RlLT5sZW5dID0gYzsKPgo+ICsJICAgIGlmIChncnViX2Vy
cm5vKQo+ICsJICAgICAgcmV0dXJuIDA7Cj4gKwo+ICAJICAgIGRlID0gZ3J1Yl94ZnNfaW5saW5l
X25leHRfZGUoZGlyLT5kYXRhLCBoZWFkLCBkZSk7Cj4gIAkgIH0KPiAgCWJyZWFrOwo+IEBAIC05
ODIsNiArOTg3LDExIEBAIGdydWJfeGZzX2l0ZXJhdGVfZGlyIChncnViX2ZzaGVscF9ub2RlX3Qg
ZGlyLAo+ICAJCSAgICBncnViX2ZyZWUgKGRpcmJsb2NrKTsKPiAgCQkgICAgcmV0dXJuIDE7Cj4g
IAkJICB9Cj4gKwkJZWxzZSBpZiAoZ3J1Yl9lcnJubykKPiArCQkgIHsKPiArCQkgICAgZ3J1Yl9m
cmVlIChkaXJibG9jayk7Cj4gKwkJICAgIHJldHVybiAwOwo+ICsJCSAgfQo+Cj4gIAkJLyoKPiAg
CQkgKiBUaGUgZXhwZWN0ZWQgbnVtYmVyIG9mIGRpcmVjdG9yeSBlbnRyaWVzIGlzIG9ubHkgdHJh
Y2tlZCBmb3IgdGhlCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
