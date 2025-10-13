Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 27D06CCD18D
	for <grub-devel@archiver.kernel.org>; Mon, 13 Oct 2025 15:18:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v8KIx-0005ZA-Eb; Mon, 13 Oct 2025 11:17:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v8KIu-0005Yf-Jr
 for grub-devel@gnu.org; Mon, 13 Oct 2025 11:17:40 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v8KIs-0003SA-3Z
 for grub-devel@gnu.org; Mon, 13 Oct 2025 11:17:40 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:56928 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2279095AblJMPRf (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 13 Oct 2025 17:17:35 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 13 Oct 2025 17:17:33 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Gary Lin <glin@suse.com>
Cc: grub-devel@gnu.org, Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>,
 Michael Chang <mchang@suse.com>, Waldemar Brodkorb <wbx@openadk.org>
Subject: Re: [PATCH v4 13/13] kern/misc: Implement faster grub_memcpy() for
 aligned buffers
Message-ID: <20251013151733.y475hsqzgcosyw63@tomti.i.net-space.pl>
References: <20250902071805.2584-1-glin@suse.com>
 <20250902071805.2584-14-glin@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250902071805.2584-14-glin@suse.com>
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

V2hlbiB5b3UgZml4IG1pbm9yIGlzc3VlcyBmb3IgZWFybGllciBwYXRjaGVzIHRoZW4geW91IGNh
biBhZGQgbXkgUkIgdG8KYWxsIG9mIHRoZW0gZXhjZXB0IHRoaXMgb25lLi4uCgpPbiBUdWUsIFNl
cCAwMiwgMjAyNSBhdCAwMzoxODowNVBNICswODAwLCBHYXJ5IExpbiB2aWEgR3J1Yi1kZXZlbCB3
cm90ZToKPiBXaGVuIGJvdGggImRlc3QiIGFuZCAic3JjIiBhcmUgYWxpZ25lZCwgY29weWluZyB0
aGUgZGF0YSBpbiBjaHVua3MKPiAodW5zaWduZWQgbG9uZykgaXMgbW9yZSBlZmZpY2llbnQgdGhh
biBhIGJ5dGUtYnktYnl0ZSBjb3B5Lgo+Cj4gQWxzbyB0d2VhayAnX19hZWFiaV9tZW1jcHkoKScs
ICdfX2FlYWJpX21lbWNweTQoKScsIGFuZAo+ICdfX2FlYWJpX21lbWNweTgoKScsIHNpbmNlICdn
cnViX21lbWNweSgpJyBpcyBub3QgaW5saW5lIGFueW1vcmUuCj4KPiBTaWduZWQtb2ZmLWJ5OiBH
YXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KPiAtLS0KPiAgZ3J1Yi1jb3JlL2tlcm4vY29tcGlsZXIt
cnQuYyB8ICA4ICsrKystLS0tCj4gIGdydWItY29yZS9rZXJuL21pc2MuYyAgICAgICAgfCAzMCAr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysKPiAgaW5jbHVkZS9ncnViL21pc2MuaCAgICAg
ICAgICB8ICA4ICstLS0tLS0tCj4gIDMgZmlsZXMgY2hhbmdlZCwgMzUgaW5zZXJ0aW9ucygrKSwg
MTEgZGVsZXRpb25zKC0pCj4KPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4vY29tcGlsZXIt
cnQuYyBiL2dydWItY29yZS9rZXJuL2NvbXBpbGVyLXJ0LmMKPiBpbmRleCBlZGE2ODlhMGMuLjhm
Mzg2NWU5NSAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUva2Vybi9jb21waWxlci1ydC5jCj4gKysr
IGIvZ3J1Yi1jb3JlL2tlcm4vY29tcGlsZXItcnQuYwo+IEBAIC0yNCw3ICsyNCw3IEBACj4gIHZv
aWQgKiBHUlVCX0JVSUxUSU5fQVRUUgo+ICBtZW1jcHkgKHZvaWQgKmRlc3QsIGNvbnN0IHZvaWQg
KnNyYywgZ3J1Yl9zaXplX3QgbikKPiAgewo+IC0JcmV0dXJuIGdydWJfbWVtbW92ZSAoZGVzdCwg
c3JjLCBuKTsKPiArCXJldHVybiBncnViX21lbWNweSAoZGVzdCwgc3JjLCBuKTsKPiAgfQo+ICB2
b2lkICogR1JVQl9CVUlMVElOX0FUVFIKPiAgbWVtbW92ZSAodm9pZCAqZGVzdCwgY29uc3Qgdm9p
ZCAqc3JjLCBncnViX3NpemVfdCBuKQo+IEBAIC0zNzIsMTEgKzM3MiwxMSBAQCBncnViX2ludDMy
X3QKPiAgX19hZWFiaV9pZGl2IChncnViX2ludDMyX3QgYSwgZ3J1Yl9pbnQzMl90IGIpCj4gICAg
X19hdHRyaWJ1dGVfXyAoKGFsaWFzICgiX19kaXZzaTMiKSkpOwo+ICB2b2lkICpfX2FlYWJpX21l
bWNweSAodm9pZCAqZGVzdCwgY29uc3Qgdm9pZCAqc3JjLCBncnViX3NpemVfdCBuKQo+IC0gIF9f
YXR0cmlidXRlX18gKChhbGlhcyAoImdydWJfbWVtY3B5IikpKTsKPiArICBfX2F0dHJpYnV0ZV9f
ICgoYWxpYXMgKCJtZW1jcHkiKSkpOwo+ICB2b2lkICpfX2FlYWJpX21lbWNweTQgKHZvaWQgKmRl
c3QsIGNvbnN0IHZvaWQgKnNyYywgZ3J1Yl9zaXplX3QgbikKPiAtICBfX2F0dHJpYnV0ZV9fICgo
YWxpYXMgKCJncnViX21lbWNweSIpKSk7Cj4gKyAgX19hdHRyaWJ1dGVfXyAoKGFsaWFzICgibWVt
Y3B5IikpKTsKPiAgdm9pZCAqX19hZWFiaV9tZW1jcHk4ICh2b2lkICpkZXN0LCBjb25zdCB2b2lk
ICpzcmMsIGdydWJfc2l6ZV90IG4pCj4gLSAgX19hdHRyaWJ1dGVfXyAoKGFsaWFzICgiZ3J1Yl9t
ZW1jcHkiKSkpOwo+ICsgIF9fYXR0cmlidXRlX18gKChhbGlhcyAoIm1lbWNweSIpKSk7Cj4gIHZv
aWQgKl9fYWVhYmlfbWVtc2V0ICh2b2lkICpzLCBpbnQgYywgZ3J1Yl9zaXplX3QgbikKPiAgICBf
X2F0dHJpYnV0ZV9fICgoYWxpYXMgKCJtZW1zZXQiKSkpOwo+Cj4gZGlmZiAtLWdpdCBhL2dydWIt
Y29yZS9rZXJuL21pc2MuYyBiL2dydWItY29yZS9rZXJuL21pc2MuYwo+IGluZGV4IDJiNzkyMjM5
My4uMDE2OTMyNTgzIDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9rZXJuL21pc2MuYwo+ICsrKyBi
L2dydWItY29yZS9rZXJuL21pc2MuYwo+IEBAIC05OSw2ICs5OSwzNiBAQCBncnViX21lbW1vdmUg
KHZvaWQgKmRlc3QsIGNvbnN0IHZvaWQgKnNyYywgZ3J1Yl9zaXplX3QgbikKPiAgICByZXR1cm4g
ZGVzdDsKPiAgfQo+Cj4gK3N0YXRpYyB2b2lkICoKPiArX19tZW1jcHlfYWxpZ25lZCAodm9pZCAq
ZGVzdCwgY29uc3Qgdm9pZCAqc3JjLCBncnViX3NpemVfdCBuKQo+ICt7Cj4gKyAgdW5zaWduZWQg
bG9uZyAqZHcgPSAodW5zaWduZWQgbG9uZyAqKSBkZXN0Owo+ICsgIGNvbnN0IHVuc2lnbmVkIGxv
bmcgKnN3ID0gKGNvbnN0IHVuc2lnbmVkIGxvbmcgKikgc3JjOwoKSSB0aGluayB5b3Ugc2hvdWxk
IHVzZSBncnViX2FkZHJfdCBpbnN0ZWFkIG9mIHVuc2lnbmVkIGxvbmcgaGVyZS4KCj4gKyAgZ3J1
Yl91aW50OF90ICpkOwo+ICsgIGNvbnN0IGdydWJfdWludDhfdCAqczsKPiArCj4gKyAgZm9yICg7
IG4gPj0gc2l6ZW9mICh1bnNpZ25lZCBsb25nKTsgbiAtPSBzaXplb2YgKHVuc2lnbmVkIGxvbmcp
KQoKRGl0dG8uLi4KCj4gKyAgICAqZHcrKyA9ICpzdysrOwo+ICsKPiArICBkID0gKGdydWJfdWlu
dDhfdCAqKSBkdzsKPiArICBzID0gKGNvbnN0IGdydWJfdWludDhfdCAqKSBzdzsKPiArICBmb3Ig
KDsgbiA+IDA7IG4tLSkKPiArICAgICpkKysgPSAqcysrOwo+ICsKPiArICByZXR1cm4gZGVzdDsK
PiArfQo+ICsKPiArdm9pZCAqCj4gK2dydWJfbWVtY3B5ICh2b2lkICpkZXN0LCBjb25zdCB2b2lk
ICpzcmMsIGdydWJfc2l6ZV90IG4pCj4gK3sKCkkgdGhpbmsgaXQgZG9lcyBub3QgbWFrZSBzZW5z
ZSB0byBjYWxsIF9fbWVtY3B5X2FsaWduZWQoKSBmb3IgbiBzbWFsbGVyCnRoYW4gYXQgbGVhc3Qg
c2l6ZW9mKGdydWJfYWRkcl90KS4KCj4gKyAgLyogQ2hlY2sgaWYgJ2Rlc3QnIGFuZCAnc3JjJyBh
cmUgYWxpZ25lZCAqLwo+ICsgIGlmICgoKGdydWJfYWRkcl90KSBkZXN0ICYgKHNpemVvZiAodW5z
aWduZWQgbG9uZykgLSAxKSkgPT0gMCAmJgo+ICsgICAgICAoKGdydWJfYWRkcl90KSBzcmMgJiAo
c2l6ZW9mICh1bnNpZ25lZCBsb25nKSAtIDEpKSA9PSAwKQo+ICsgICAgcmV0dXJuIF9fbWVtY3B5
X2FsaWduZWQgKGRlc3QsIHNyYywgbik7CgpJIHRoaW5rIHRoZXJlIGlzIGEgcGxhY2UgZm9yIGZ1
cnRoZXIgb3B0aW1pemF0aW9uLiBJIGNhbiBpbWFnaW5lIHRoYXQgaWYKdGhlcmUgaXMgdGhlIHNh
bWUgb2Zmc2V0IHggZm9yIHNyYyBhbmQgZGVzdCBmcm9tIGFsaWduZWQgYWRkcmVzc2VzIHRoZW4K
d2UgY2FuIGNvcHkgZGF0YSBpbiBieXRlcyB1cCB0byBhbGlnbmVkIGFkZHJlc3NlcyB0aGFuIHN3
aXRjaCB0bwpzaXplb2YoZ3J1Yl9hZGRyX3QpIGNvcHkgYW5kIGZpbmFsbHksIGlmIG5lZWRlZCwg
Y29weSBkYXRhIGluIGJ5dGVzIHVwCnRvIHRoZSBlbmQuCgpUaGVyZSBpcyBhbHNvIHRoaXJkIGNh
c2Ugd2hlbiBzcmMgYW5kIGRlc3Qgb2Zmc2V0cyBhcmUgZGlmZmVyZW50LiBUaGVuCnByb2JhYmx5
IGl0IHdvdWxkIG1ha2Ugc2Vuc2UgdG8gbWFrZSB1bmFsaWduZWQgcmVhZHMgYW5kIGFsaWduZWQg
d3JpdGVzCih0aGlzIGNhbiBiZSBzdHJvbmdseSBkZXBlbmRlZCBvbiB0YXJnZXRzKS4gSG93ZXZl
ciwgSSBhbSBub3Qgc3VyZSBob3cKdGhpcyB3b3VsZCBwYXkgb2ZmIGJlY2F1c2UgaXQgd2lsbCBt
YWtlIGNvZGUgbW9yZSBjb21wbGljYXRlZC4gVGhvdWdoIGlmCnlvdSBhcmUgaW50ZXJlc3RlZCBp
biBkb2luZyB0aGlzIHRoZW4gSSBzdXBwb3NlIHlvdSBzaG91bGQgdGFrZSBhIGxvb2sKYXQgZnVu
Y3Rpb25zIGZvciB1bmFsaWduZWQgYWNjZXNzZXMgaW4gaW5jbHVkZS9ncnViL3R5cGVzLmguCgo+
ICsgIHJldHVybiBncnViX21lbW1vdmUgKGRlc3QsIHNyYywgbik7Cj4gK30KCkRhbmllbAoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
