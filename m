Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 63E28CA0EE0
	for <grub-devel@archiver.kernel.org>; Wed, 13 Aug 2025 14:44:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1umChc-0006Gt-8H; Wed, 13 Aug 2025 10:43:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1umCha-0006GW-Cf
 for grub-devel@gnu.org; Wed, 13 Aug 2025 10:43:42 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1umChY-0008NK-8F
 for grub-devel@gnu.org; Wed, 13 Aug 2025 10:43:42 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:46338 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2272824AblHMOne (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 13 Aug 2025 16:43:34 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 13 Aug 2025 16:43:32 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, msuchanek@suse.com, mlewando@redhat.com,
 stefanb@linux.ibm.com, avnish@linux.ibm.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com
Subject: Re: [PATCH v6 15/20] appended signatures: Read default db keys from
 the ELF Note
Message-ID: <20250813144332.ib7ljpksyfcrprmh@tomti.i.net-space.pl>
References: <20250729145156.3522-1-sudhakar@linux.ibm.com>
 <20250729145156.3522-16-sudhakar@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250729145156.3522-16-sudhakar@linux.ibm.com>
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

T24gVHVlLCBKdWwgMjksIDIwMjUgYXQgMDg6MjE6NTFQTSArMDUzMCwgU3VkaGFrYXIgS3VwcHVz
YW15IHdyb3RlOgo+IElmIFNlY3VyZSBCb290IGlzIGVuYWJsZWQgd2l0aCBkeW5hbWljIGtleSBt
YW5hZ2VtZW50IG1vZGUgYW5kIHRoZQo+IHVzZV9zdGF0aWNfa2V5cyBmbGFnIGlzIHNldCwgdGhl
biByZWFkIHRoZSBzdGF0aWMga2V5cyBhcyBhIGRiIGRlZmF1bHQKPiBrZXlzIGZyb20gdGhlIEVM
RiBOb3RlIGFuZCBhZGQgc3RvcmVkIGluIHRoZSBkYiBsaXN0LgoKcy9zdG9yZWQgaW4gdGhlIGRi
IGxpc3QvdGhlbSBpbnRvIHRoZSBkYi8KCj4gU2lnbmVkLW9mZi1ieTogU3VkaGFrYXIgS3VwcHVz
YW15IDxzdWRoYWthckBsaW51eC5pYm0uY29tPgo+IFJldmlld2VkLWJ5OiBTdGVmYW4gQmVyZ2Vy
IDxzdGVmYW5iQGxpbnV4LmlibS5jb20+Cj4gUmV2aWV3ZWQtYnk6IEF2bmlzaCBDaG91aGFuIDxh
dm5pc2hAbGludXguaWJtLmNvbT4KPiAtLS0KPiAgZ3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVuZGVk
c2lnL2FwcGVuZGVkc2lnLmMgfCA1NyArKysrKysrKysrKysrKy0tLS0tLQo+ICAxIGZpbGUgY2hh
bmdlZCwgNDIgaW5zZXJ0aW9ucygrKSwgMTUgZGVsZXRpb25zKC0pCj4KPiBkaWZmIC0tZ2l0IGEv
Z3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVuZGVkc2lnL2FwcGVuZGVkc2lnLmMgYi9ncnViLWNvcmUv
Y29tbWFuZHMvYXBwZW5kZWRzaWcvYXBwZW5kZWRzaWcuYwo+IGluZGV4IGY2OTZlZjQ3Ni4uZmE5
MDhiOTYzIDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9jb21tYW5kcy9hcHBlbmRlZHNpZy9hcHBl
bmRlZHNpZy5jCj4gKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVuZGVkc2lnL2FwcGVuZGVk
c2lnLmMKPiBAQCAtMTA1MSw3ICsxMDUxLDcgQEAgY3JlYXRlX2RieF9saXN0ICh2b2lkKQo+ICAg
KiBwYXJzZSBpdCwgYW5kIGFkZCBpdCB0byB0aGUgZGIgbGlzdC4KPiAgICovCj4gIHN0YXRpYyBn
cnViX2Vycl90Cj4gLWJ1aWxkX3N0YXRpY19kYl9saXN0IChjb25zdCBzdHJ1Y3QgZ3J1Yl9tb2R1
bGVfaGVhZGVyICpoZWFkZXIpCj4gK2J1aWxkX3N0YXRpY19kYl9saXN0IChjb25zdCBzdHJ1Y3Qg
Z3J1Yl9tb2R1bGVfaGVhZGVyICpoZWFkZXIsIGNvbnN0IGJvb2wgaXNfcGtzKQo+ICB7Cj4gICAg
Z3J1Yl9lcnJfdCBlcnI7Cj4gICAgc3RydWN0IGdydWJfZmlsZSBwc2V1ZG9fZmlsZTsKPiBAQCAt
MTA3MCw2ICsxMDcwLDEyIEBAIGJ1aWxkX3N0YXRpY19kYl9saXN0IChjb25zdCBzdHJ1Y3QgZ3J1
Yl9tb2R1bGVfaGVhZGVyICpoZWFkZXIpCj4gICAgaWYgKGVyciAhPSBHUlVCX0VSUl9OT05FKQo+
ICAgICAgcmV0dXJuIGVycjsKPgo+ICsgIGlmIChpc19wa3MgPT0gdHJ1ZSkKPiArICAgIHsKPiAr
ICAgICAgaWYgKGlzX2RieF9jZXJ0X2hhc2ggKGNlcnRfZGF0YSwgY2VydF9kYXRhX3NpemUpID09
IHRydWUpCj4gKyAgICAgICAgcmV0dXJuIEdSVUJfRVJSX0FDQ0VTU19ERU5JRUQ7Cj4gKyAgICB9
Cj4gKwo+ICAgIGVyciA9IGFkZF9jZXJ0aWZpY2F0ZSAoY2VydF9kYXRhLCBjZXJ0X2RhdGFfc2l6
ZSwgJmRiLCB0cnVlKTsKPiAgICBncnViX2ZyZWUgKGNlcnRfZGF0YSk7Cj4KPiBAQCAtMTEyMiw2
ICsxMTI4LDI1IEBAIGZyZWVfZGJ4X2xpc3QgKHZvaWQpCj4gICAgZ3J1Yl9tZW1zZXQgKCZkYngs
IDAsIHNpemVvZiAoZGJ4KSk7Cj4gIH0KPgo+ICtzdGF0aWMgZ3J1Yl9lcnJfdAo+ICtsb2FkX3N0
YXRpY19rZXlzIChjb25zdCBzdHJ1Y3QgZ3J1Yl9tb2R1bGVfaGVhZGVyICpoZWFkZXIsIGNvbnN0
IGJvb2wgaXNfcGtzKQo+ICt7Cj4gKyAgaW50IHJjID0gR1JVQl9FUlJfTk9ORTsKPiArCj4gKyAg
Rk9SX01PRFVMRVMgKGhlYWRlcikKPiArICAgIHsKPiArICAgICAgLyogTm90IGFuIEVMRiBtb2R1
bGUsIHNraXAuICAqLwoKQ29tbWVudCBzYXlzIGRpZmZlcmVudCB0aGluZyB0aGFuIHRoZSAiaWYi
IGJlbG93IGRvZXMuLi4KCj4gKyAgICAgIGlmIChoZWFkZXItPnR5cGUgIT0gT0JKX1RZUEVfWDUw
OV9QVUJLRVkpCj4gKyAgICAgICAgY29udGludWU7Cj4gKwo+ICsgICAgICByYyA9IGJ1aWxkX3N0
YXRpY19kYl9saXN0IChoZWFkZXIsIGlzX3Brcyk7Cj4gKyAgICAgIGlmIChyYyAhPSBHUlVCX0VS
Ul9OT05FKQo+ICsgICAgICAgIHJldHVybiByYzsKPiArICAgIH0KPiArCj4gKyAgcmV0dXJuIHJj
Owo+ICt9Cj4gKwo+ICBHUlVCX01PRF9JTklUIChhcHBlbmRlZHNpZykKPiAgewo+ICAgIGludCBy
YzsKPiBAQCAtMTE0NywyMSArMTE3MiwxNSBAQCBHUlVCX01PRF9JTklUIChhcHBlbmRlZHNpZykK
PiAgICAgKi8KPiAgICBpZiAoZ3J1Yl9wa3NfdXNlX2tleXN0b3JlID09IGZhbHNlICYmIGNoZWNr
X3NpZ3MgPT0gdHJ1ZSkKPiAgICAgIHsKPiAtICAgICAgRk9SX01PRFVMRVMgKGhlYWRlcikKPiAr
ICAgICAgcmMgPSBsb2FkX3N0YXRpY19rZXlzIChoZWFkZXIsIGZhbHNlKTsKPiArICAgICAgaWYg
KHJjICE9IEdSVUJfRVJSX05PTkUpCj4gICAgICAgICAgewo+IC0gICAgICAgICAgLyogTm90IGFu
IEVMRiBtb2R1bGUsIHNraXAuICAqLwo+IC0gICAgICAgICAgaWYgKGhlYWRlci0+dHlwZSAhPSBP
QkpfVFlQRV9YNTA5X1BVQktFWSkKPiAtICAgICAgICAgICAgY29udGludWU7Cj4gLSAgICAgICAg
ICByYyA9IGJ1aWxkX3N0YXRpY19kYl9saXN0IChoZWFkZXIpOwo+IC0gICAgICAgICAgaWYgKHJj
ICE9IEdSVUJfRVJSX05PTkUpCj4gLSAgICAgICAgICAgIHsKPiAtICAgICAgICAgICAgICBmcmVl
X2RiX2xpc3QgKCk7Cj4gLSAgICAgICAgICAgICAgZ3J1Yl9lcnJvciAocmMsICJzdGF0aWMgZGIg
bGlzdCBjcmVhdGlvbiBmYWlsZWQiKTsKPiAtICAgICAgICAgICAgfQo+IC0gICAgICAgICAgZWxz
ZQo+IC0gICAgICAgICAgICBncnViX2RwcmludGYgKCJhcHBlbmRlZHNpZyIsICJ0aGUgZGIgbGlz
dCBub3cgaGFzICUiIFBSSXVHUlVCX1NJWkUgIiBzdGF0aWMga2V5c1xuIiwKPiAtICAgICAgICAg
ICAgICAgICAgICAgICAgICBkYi5jZXJ0X2VudHJpZXMpOwo+ICsgICAgICAgICAgZnJlZV9kYl9s
aXN0ICgpOwoKQWdhaW4sIHlvdSBzaG91bGQgbm90IGZyZWUgcGFydGlhbCBkYiBsaXN0cy4gSSB3
b3VsZCBqdXN0IHByaW50CmEgd2FybmluZyBpbiBjYXNlIG9mIGVycm9yLi4uCgpEYW5pZWwKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
