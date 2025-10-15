Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5C056CCD18E
	for <grub-devel@archiver.kernel.org>; Wed, 15 Oct 2025 13:52:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v91ul-0001wv-Nl; Wed, 15 Oct 2025 09:51:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v91ui-0001vn-1x
 for grub-devel@gnu.org; Wed, 15 Oct 2025 09:51:36 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v91ue-0007bQ-1E
 for grub-devel@gnu.org; Wed, 15 Oct 2025 09:51:35 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:45978 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2148895AblJONvZ (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 15 Oct 2025 15:51:25 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 15 Oct 2025 15:51:24 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Gary Lin <glin@suse.com>
Cc: grub-devel@gnu.org, Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>,
 Michael Chang <mchang@suse.com>, Waldemar Brodkorb <wbx@openadk.org>
Subject: Re: [PATCH v5 13/13] kern/misc: Implement faster grub_memcpy() for
 aligned buffers
Message-ID: <20251015135124.zd7cyksdihsfaniz@tomti.i.net-space.pl>
References: <20251015030028.22451-1-glin@suse.com>
 <20251015030028.22451-14-glin@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251015030028.22451-14-glin@suse.com>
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

T24gV2VkLCBPY3QgMTUsIDIwMjUgYXQgMTE6MDA6MjhBTSArMDgwMCwgR2FyeSBMaW4gdmlhIEdy
dWItZGV2ZWwgd3JvdGU6Cj4gV2hlbiBib3RoICJkZXN0IiBhbmQgInNyYyIgYXJlIGFsaWduZWQs
IGNvcHlpbmcgdGhlIGRhdGEgaW4gY2h1bmtzCj4gKGdydWJfYWRkcl90KSBpcyBtb3JlIGVmZmlj
aWVudCB0aGFuIGEgYnl0ZS1ieS1ieXRlIGNvcHkuCj4KPiBBbHNvIHR3ZWFrICdfX2FlYWJpX21l
bWNweSgpJywgJ19fYWVhYmlfbWVtY3B5NCgpJywgYW5kCj4gJ19fYWVhYmlfbWVtY3B5OCgpJywg
c2luY2UgJ2dydWJfbWVtY3B5KCknIGlzIG5vdCBpbmxpbmUgYW55bW9yZS4KPgo+IE9wdGltaXph
dGlvbiBmb3IgdW5hbGlnbmVkIGJ1ZmZlcnMgd2FzIG9taXR0ZWQgdG8gbWFpbnRhaW4gY29kZQo+
IHNpbXBsaWNpdHkgYW5kIHJlYWRhYmlsaXR5LiBUaGUgY3VycmVudCBjaHVuay1jb3B5IG9wdGlt
aXphdGlvbgo+IGZvciBhbGlnbmVkIGJ1ZmZlcnMgYWxyZWFkeSBwcm92aWRlcyBhIG5vdGljZWFi
bGUgcGVyZm9ybWFuY2UKPiBpbXByb3ZlbWVudCgqKSBmb3IgQXJnb24yIGtleXNsb3QgZGVjcnlw
dGlvbi4KPgo+ICgqKSBPbiBteSBzeXN0ZW0sIGZvciBhIExVS1MyIGtleXNsb3QgY29uZmlndXJl
ZCB3aXRoIGEgMSBHQiBBcmdvbjIKPiAgICAgbWVtb3J5IHJlcXVpcmVtZW50LCB0aGlzIHBhdGNo
IHJlZHVjZXMgdGhlIGRlY3J5cHRpb24gdGltZSBmcm9tIDIyCj4gICAgIHNlY29uZHMgdG8gMTIg
c2Vjb25kcy4KPgo+IFNpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgoKUmV2
aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+CgpCdXQgYSBu
aXQgYmVsb3cuLi4KCj4gLS0tCj4gIGdydWItY29yZS9rZXJuL2NvbXBpbGVyLXJ0LmMgfCAgOCAr
KysrLS0tLQo+ICBncnViLWNvcmUva2Vybi9taXNjLmMgICAgICAgIHwgMzEgKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKwo+ICBpbmNsdWRlL2dydWIvbWlzYy5oICAgICAgICAgIHwgIDgg
Ky0tLS0tLS0KPiAgMyBmaWxlcyBjaGFuZ2VkLCAzNiBpbnNlcnRpb25zKCspLCAxMSBkZWxldGlv
bnMoLSkKPgo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUva2Vybi9jb21waWxlci1ydC5jIGIvZ3J1
Yi1jb3JlL2tlcm4vY29tcGlsZXItcnQuYwo+IGluZGV4IGVkYTY4OWEwYy4uOGYzODY1ZTk1IDEw
MDY0NAo+IC0tLSBhL2dydWItY29yZS9rZXJuL2NvbXBpbGVyLXJ0LmMKPiArKysgYi9ncnViLWNv
cmUva2Vybi9jb21waWxlci1ydC5jCj4gQEAgLTI0LDcgKzI0LDcgQEAKPiAgdm9pZCAqIEdSVUJf
QlVJTFRJTl9BVFRSCj4gIG1lbWNweSAodm9pZCAqZGVzdCwgY29uc3Qgdm9pZCAqc3JjLCBncnVi
X3NpemVfdCBuKQo+ICB7Cj4gLQlyZXR1cm4gZ3J1Yl9tZW1tb3ZlIChkZXN0LCBzcmMsIG4pOwo+
ICsJcmV0dXJuIGdydWJfbWVtY3B5IChkZXN0LCBzcmMsIG4pOwo+ICB9Cj4gIHZvaWQgKiBHUlVC
X0JVSUxUSU5fQVRUUgo+ICBtZW1tb3ZlICh2b2lkICpkZXN0LCBjb25zdCB2b2lkICpzcmMsIGdy
dWJfc2l6ZV90IG4pCj4gQEAgLTM3MiwxMSArMzcyLDExIEBAIGdydWJfaW50MzJfdAo+ICBfX2Fl
YWJpX2lkaXYgKGdydWJfaW50MzJfdCBhLCBncnViX2ludDMyX3QgYikKPiAgICBfX2F0dHJpYnV0
ZV9fICgoYWxpYXMgKCJfX2RpdnNpMyIpKSk7Cj4gIHZvaWQgKl9fYWVhYmlfbWVtY3B5ICh2b2lk
ICpkZXN0LCBjb25zdCB2b2lkICpzcmMsIGdydWJfc2l6ZV90IG4pCj4gLSAgX19hdHRyaWJ1dGVf
XyAoKGFsaWFzICgiZ3J1Yl9tZW1jcHkiKSkpOwo+ICsgIF9fYXR0cmlidXRlX18gKChhbGlhcyAo
Im1lbWNweSIpKSk7Cj4gIHZvaWQgKl9fYWVhYmlfbWVtY3B5NCAodm9pZCAqZGVzdCwgY29uc3Qg
dm9pZCAqc3JjLCBncnViX3NpemVfdCBuKQo+IC0gIF9fYXR0cmlidXRlX18gKChhbGlhcyAoImdy
dWJfbWVtY3B5IikpKTsKPiArICBfX2F0dHJpYnV0ZV9fICgoYWxpYXMgKCJtZW1jcHkiKSkpOwo+
ICB2b2lkICpfX2FlYWJpX21lbWNweTggKHZvaWQgKmRlc3QsIGNvbnN0IHZvaWQgKnNyYywgZ3J1
Yl9zaXplX3QgbikKPiAtICBfX2F0dHJpYnV0ZV9fICgoYWxpYXMgKCJncnViX21lbWNweSIpKSk7
Cj4gKyAgX19hdHRyaWJ1dGVfXyAoKGFsaWFzICgibWVtY3B5IikpKTsKPiAgdm9pZCAqX19hZWFi
aV9tZW1zZXQgKHZvaWQgKnMsIGludCBjLCBncnViX3NpemVfdCBuKQo+ICAgIF9fYXR0cmlidXRl
X18gKChhbGlhcyAoIm1lbXNldCIpKSk7Cj4KPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4v
bWlzYy5jIGIvZ3J1Yi1jb3JlL2tlcm4vbWlzYy5jCj4gaW5kZXggYjlhYzg2YzE4Li5kYjk2MjMy
MjQgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL2tlcm4vbWlzYy5jCj4gKysrIGIvZ3J1Yi1jb3Jl
L2tlcm4vbWlzYy5jCj4gQEAgLTk5LDYgKzk5LDM3IEBAIGdydWJfbWVtbW92ZSAodm9pZCAqZGVz
dCwgY29uc3Qgdm9pZCAqc3JjLCBncnViX3NpemVfdCBuKQo+ICAgIHJldHVybiBkZXN0Owo+ICB9
Cj4KPiArc3RhdGljIHZvaWQgKgo+ICtfX21lbWNweV9hbGlnbmVkICh2b2lkICpkZXN0LCBjb25z
dCB2b2lkICpzcmMsIGdydWJfc2l6ZV90IG4pCj4gK3sKPiArICBncnViX2FkZHJfdCAqZHcgPSAo
Z3J1Yl9hZGRyX3QgKikgZGVzdDsKPiArICBjb25zdCBncnViX2FkZHJfdCAqc3cgPSAoY29uc3Qg
Z3J1Yl9hZGRyX3QgKikgc3JjOwo+ICsgIGdydWJfdWludDhfdCAqZDsKPiArICBjb25zdCBncnVi
X3VpbnQ4X3QgKnM7Cj4gKwo+ICsgIGZvciAoOyBuID49IHNpemVvZiAoZ3J1Yl9hZGRyX3QpOyBu
IC09IHNpemVvZiAoZ3J1Yl9hZGRyX3QpKQo+ICsgICAgKmR3KysgPSAqc3crKzsKPiArCj4gKyAg
ZCA9IChncnViX3VpbnQ4X3QgKikgZHc7Cj4gKyAgcyA9IChjb25zdCBncnViX3VpbnQ4X3QgKikg
c3c7Cj4gKyAgZm9yICg7IG4gPiAwOyBuLS0pCj4gKyAgICAqZCsrID0gKnMrKzsKPiArCj4gKyAg
cmV0dXJuIGRlc3Q7Cj4gK30KPiArCj4gK3ZvaWQgKgo+ICtncnViX21lbWNweSAodm9pZCAqZGVz
dCwgY29uc3Qgdm9pZCAqc3JjLCBncnViX3NpemVfdCBuKQo+ICt7Cj4gKyAgLyogQ2hlY2sgaWYg
J2Rlc3QnIGFuZCAnc3JjJyBhcmUgYWxpZ25lZCAqLwoKLi4uIGFuZCBuID49IHNpemVvZiAoZ3J1
Yl9hZGRyX3QpLgoKSSB3aWxsIGZpeCBpdCBmb3IgeW91Li4uCgo+ICsgIGlmICgoKGdydWJfYWRk
cl90KSBkZXN0ICYgKHNpemVvZiAoZ3J1Yl9hZGRyX3QpIC0gMSkpID09IDAgJiYKPiArICAgICAg
KChncnViX2FkZHJfdCkgc3JjICYgKHNpemVvZiAoZ3J1Yl9hZGRyX3QpIC0gMSkpID09IDAgJiYK
PiArICAgICAgbiA+PSBzaXplb2YgKGdydWJfYWRkcl90KSkKPiArICAgIHJldHVybiBfX21lbWNw
eV9hbGlnbmVkIChkZXN0LCBzcmMsIG4pOwo+ICsKPiArICByZXR1cm4gZ3J1Yl9tZW1tb3ZlIChk
ZXN0LCBzcmMsIG4pOwo+ICt9CgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251
Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
