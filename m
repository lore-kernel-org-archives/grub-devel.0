Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 190DCCA0FFF
	for <grub-devel@archiver.kernel.org>; Sat, 30 Aug 2025 16:06:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1usNNH-0001G9-8C; Sat, 30 Aug 2025 11:20:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <egori@altlinux.org>)
 id 1us0aD-0003WK-Qe
 for grub-devel@gnu.org; Fri, 29 Aug 2025 11:00:05 -0400
Received: from vmicros1.altlinux.org ([194.107.17.57])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <egori@altlinux.org>) id 1us0aB-0002bn-1a
 for grub-devel@gnu.org; Fri, 29 Aug 2025 11:00:05 -0400
Received: from imap.altlinux.org (imap.altlinux.org [194.107.17.38])
 by vmicros1.altlinux.org (Postfix) with ESMTP id 5388B72C8CC;
 Fri, 29 Aug 2025 17:59:57 +0300 (MSK)
Received: from [10.88.129.62] (obninsk.basealt.ru [217.15.195.17])
 by imap.altlinux.org (Postfix) with ESMTPSA id 47A4A36D00D0;
 Fri, 29 Aug 2025 17:59:57 +0300 (MSK)
Message-ID: <fafc76e1-1084-478d-8e61-207cff04c4da@altlinux.org>
Date: Fri, 29 Aug 2025 17:59:56 +0300
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] fs/xfs: Propagate incorrect inode error from
 grub_xfs_read_inode
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <dkiper@net-space.pl>
References: <20250123174415.1251915-1-egori@altlinux.org>
 <20250123174415.1251915-4-egori@altlinux.org>
 <20250224165057.5tztvaowqbzpmznw@tomti.i.net-space.pl>
Content-Language: en-US, ru
From: Egor Ignatov <egori@altlinux.org>
In-Reply-To: <20250224165057.5tztvaowqbzpmznw@tomti.i.net-space.pl>
Received-SPF: pass client-ip=194.107.17.57; envelope-from=egori@altlinux.org;
 helo=vmicros1.altlinux.org
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 29 Aug 2025 12:27:11 -0400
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

SGkgRGFuaWVsLAoKU29ycnkgZm9yIHRoZSB2ZXJ5IGxhdGUgcmVwbHksIGFuZCB0aGFua3MgZm9y
IHRoZSByZXZpZXcuCgpPbiAyLzI0LzI1IDc6NTAgUE0sIERhbmllbCBLaXBlciB3cm90ZToKPiBP
biBUaHUsIEphbiAyMywgMjAyNSBhdCAwODo0NDoxNVBNICswMzAwLCBFZ29yIElnbmF0b3Ygd3Jv
dGU6Cj4+IFRoZSBpbmNvcnJlY3QgaW5vZGUgZXJyb3IgZnJvbSBncnViX3hmc19yZWFkX2lub2Rl
IGRpZCBub3QgcHJvcGFnYXRlIGJlY2F1c2UKPiAKPiBTb21ldGhpbmcgaXMgb2ZmIGhlcmUuIFlv
dSBkcm9wIHR3byBncnViX3ByaW50X2Vycm9yKCkgY2FsbHMgYnV0IG1lbnRpb24KPiBvbmUgYWZ0
ZXIgZ3J1Yl94ZnNfcmVhZF9pbm9kZSgpIGNhbGwgb25seS4gU28/CgpBZ3JlZSwgbmVlZHMgY2xh
cmlmaWNhdGlvbi4KCj4+IGdydWJfcHJpbnRfZXJyb3IoKSByZXNldHRlZCBncnViX2Vycm5vLCBh
bmQgZ3J1Yl94ZnNfaXRlcmF0ZV9kaXIoKSBkaWQgbm90Cj4gCj4gU2hvdWxkIG5vdCB3ZSByZXN0
b3JlIGdydWJfZXJybm8gYWZ0ZXIgZ3J1Yl9wcmludF9lcnJvcigpIGluc3RlYWQ/CgpJIHJlbW92
ZWQgdGhlIGdydWJfcHJpbnRfZXJyb3IoKSBjYWxscyBiZWNhdXNlIHdpdGggdGhlbSBhbmQgcHJv
cGVyIAplcnJvciBwcm9wYWdhdGlvbiB0aGUgc2FtZSBlcnJvciBtZXNzYWdlIGVuZGVkIHVwIGJl
aW5nIHByaW50ZWQgdHdpY2UuIApUaGF0J3Mgd2h5IEkgdGhpbmsgdGhhdCBncnViX3ByaW50X2Vy
cm9yKCkgaXMgcmVkdW5kYW50IGluIAppdGVyYXRlX2Rpcl9jYWxsX2hvb2soKSBpbiBnZW5lcmFs
LiBNYXkgYmUgdGhlIGJldHRlciBhcHByb2FjaCB3b3VsZCBiZSAKdG8gc3BsaXQgdGhpcyBjaGFu
Z2VzIGludG8gdHdvIHBhdGNocy4KCkkgd291bGQgYmUgZ2xhZCB0byBoZWFyIHlvdXIgb3Bpbmlv
biBvbiB0aGlzIGFuZCBJJ20gcmVhZHkgdG8gc2VuZCBhIHYyIAp3aXRoIHlvdXIgc3VnZ2VzdGVk
IGNoYW5nZXMuCgo+PiBoYW5kbGUgaXQgYXQgYWxsLgo+Pgo+PiBTaWduZWQtb2ZmLWJ5OiBFZ29y
IElnbmF0b3YgPGVnb3JpQGFsdGxpbnV4Lm9yZz4KPj4gLS0tCj4+ICAgZ3J1Yi1jb3JlL2ZzL3hm
cy5jIHwgMTQgKysrKysrKysrKysrLS0KPj4gICAxIGZpbGUgY2hhbmdlZCwgMTIgaW5zZXJ0aW9u
cygrKSwgMiBkZWxldGlvbnMoLSkKPj4KPj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9mcy94ZnMu
YyBiL2dydWItY29yZS9mcy94ZnMuYwo+PiBpbmRleCBiYTMxNTU5YzVjLi42MGFiYTFkZDhkIDEw
MDY0NAo+PiAtLS0gYS9ncnViLWNvcmUvZnMveGZzLmMKPj4gKysrIGIvZ3J1Yi1jb3JlL2ZzL3hm
cy5jCj4+IEBAIC03ODAsNyArNzgwLDYgQEAgc3RhdGljIGludCBpdGVyYXRlX2Rpcl9jYWxsX2hv
b2sgKGdydWJfdWludDY0X3QgaW5vLCBjb25zdCBjaGFyICpmaWxlbmFtZSwKPj4gICAgIGZkaXJv
ID0gZ3J1Yl9tYWxsb2MgKGdydWJfeGZzX2ZzaGVscF9zaXplKGN0eC0+ZGlyby0+ZGF0YSkgKyAx
KTsKPj4gICAgIGlmICghZmRpcm8pCj4+ICAgICAgIHsKPj4gLSAgICAgIGdydWJfcHJpbnRfZXJy
b3IgKCk7Cj4+ICAgICAgICAgcmV0dXJuIDA7Cj4+ICAgICAgIH0KPj4KPj4gQEAgLTc5Miw3ICs3
OTEsNiBAQCBzdGF0aWMgaW50IGl0ZXJhdGVfZGlyX2NhbGxfaG9vayAoZ3J1Yl91aW50NjRfdCBp
bm8sIGNvbnN0IGNoYXIgKmZpbGVuYW1lLAo+PiAgICAgZXJyID0gZ3J1Yl94ZnNfcmVhZF9pbm9k
ZSAoY3R4LT5kaXJvLT5kYXRhLCBpbm8sICZmZGlyby0+aW5vZGUpOwo+PiAgICAgaWYgKGVycikK
Pj4gICAgICAgewo+PiAtICAgICAgZ3J1Yl9wcmludF9lcnJvciAoKTsKPj4gICAgICAgICBncnVi
X2ZyZWUgKGZkaXJvKTsKPj4gICAgICAgICByZXR1cm4gMDsKPj4gICAgICAgfQo+PiBAQCAtODMy
LDkgKzgzMCwxMyBAQCBncnViX3hmc19pdGVyYXRlX2RpciAoZ3J1Yl9mc2hlbHBfbm9kZV90IGRp
ciwKPj4gICAJLyogU3ludGhlc2l6ZSB0aGUgZGlyZW50cmllcyBmb3IgYC4nIGFuZCBgLi4nLiAg
Ki8KPj4gICAJaWYgKGl0ZXJhdGVfZGlyX2NhbGxfaG9vayAoZGlyby0+aW5vLCAiLiIsICZjdHgp
KQo+PiAgIAkgIHJldHVybiAxOwo+PiArCWVsc2UgaWYgKGdydWJfZXJybm8pCj4gCj4gZWxzZSBp
ZiAoZ3J1Yl9lcnJubyAhPSBHUlVCX0VSUl9OT05FKQo+IAo+PiArCSAgcmV0dXJuIDA7Cj4+Cj4+
ICAgCWlmIChpdGVyYXRlX2Rpcl9jYWxsX2hvb2sgKHBhcmVudCwgIi4uIiwgJmN0eCkpCj4+ICAg
CSAgcmV0dXJuIDE7Cj4+ICsJZWxzZSBpZiAoZ3J1Yl9lcnJubykKPiAKPiBEaXR0byBhbmQgYmVs
b3cgcGxlYXNlLi4uCj4gCj4+ICsJICByZXR1cm4gMDsKPj4KPj4gICAJZm9yIChpID0gMDsgaSA8
IGhlYWQtPmNvdW50ICYmCj4+ICAgCSAgICAgKGdydWJfdWludDhfdCAqKSBkZSA8ICgoZ3J1Yl91
aW50OF90ICopIGRpciArIGdydWJfeGZzX2ZzaGVscF9zaXplIChkaXItPmRhdGEpKTsgaSsrKQo+
PiBAQCAtODc1LDYgKzg3Nyw5IEBAIGdydWJfeGZzX2l0ZXJhdGVfZGlyIChncnViX2ZzaGVscF9u
b2RlX3QgZGlyLAo+PiAgIAkgICAgICB9Cj4+ICAgCSAgICBkZS0+bmFtZVtkZS0+bGVuXSA9IGM7
Cj4+Cj4+ICsJICAgIGlmIChncnViX2Vycm5vKQo+PiArCSAgICAgIHJldHVybiAwOwo+PiArCj4+
ICAgCSAgICBkZSA9IGdydWJfeGZzX2lubGluZV9uZXh0X2RlKGRpci0+ZGF0YSwgaGVhZCwgZGUp
Owo+PiAgIAkgIH0KPj4gICAJYnJlYWs7Cj4+IEBAIC05ODIsNiArOTg3LDExIEBAIGdydWJfeGZz
X2l0ZXJhdGVfZGlyIChncnViX2ZzaGVscF9ub2RlX3QgZGlyLAo+PiAgIAkJICAgIGdydWJfZnJl
ZSAoZGlyYmxvY2spOwo+PiAgIAkJICAgIHJldHVybiAxOwo+PiAgIAkJICB9Cj4+ICsJCWVsc2Ug
aWYgKGdydWJfZXJybm8pCj4+ICsJCSAgewo+PiArCQkgICAgZ3J1Yl9mcmVlIChkaXJibG9jayk7
Cj4+ICsJCSAgICByZXR1cm4gMDsKPj4gKwkJICB9Cj4+Cj4+ICAgCQkvKgo+PiAgIAkJICogVGhl
IGV4cGVjdGVkIG51bWJlciBvZiBkaXJlY3RvcnkgZW50cmllcyBpcyBvbmx5IHRyYWNrZWQgZm9y
IHRoZQo+IAo+IERhbmllbAo+IAo+IF9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCj4gR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKPiBHcnViLWRldmVsQGdudS5v
cmcKPiBodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCgot
LSAKRWdvciBJZ25hdG92CkFMVCBMaW51eCBUZWFtCgoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
