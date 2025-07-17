Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 01CCFC83F1A
	for <grub-devel@archiver.kernel.org>; Thu, 17 Jul 2025 18:31:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ucTNI-0004ld-Gc; Thu, 17 Jul 2025 14:30:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ucQjh-0000Fw-Ms
 for grub-devel@gnu.org; Thu, 17 Jul 2025 11:41:43 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ucQjP-00072d-Qs
 for grub-devel@gnu.org; Thu, 17 Jul 2025 11:41:15 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:34736 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2269893AblGQPlI (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 17 Jul 2025 17:41:08 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 17 Jul 2025 17:41:07 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, msuchanek@suse.com, mlewando@redhat.com,
 stefanb@linux.ibm.com, avnish@linux.ibm.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com
Subject: Re: [PATCH v5 19/21] appendedsig: Read default DB keys from the ELF
 Note
Message-ID: <20250717154107.pni7vlkfsej2xqpa@tomti.i.net-space.pl>
References: <20250714173513.68324-1-sudhakar@linux.ibm.com>
 <20250714173513.68324-20-sudhakar@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250714173513.68324-20-sudhakar@linux.ibm.com>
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

T24gTW9uLCBKdWwgMTQsIDIwMjUgYXQgMTE6MDU6MTFQTSArMDUzMCwgU3VkaGFrYXIgS3VwcHVz
YW15IHdyb3RlOgo+IElmIFNlY3VyZSBCb290IGlzIGVuYWJsZWQgd2l0aCBQS1MgYW5kIHRoZSB1
c2Vfc3RhdGljX2tleXMgZmxhZyBpcyBzZXQsCj4gdGhlbiByZWFkIHRoZSBzdGF0aWMga2V5cyBh
cyBhIERCIGRlZmF1bHQga2V5cyBmcm9tIHRoZSBFTEYgbm90ZSBhbmQKCkJ5IGNvbnZlbnRpb24g
VUVGSSB1c2VzIGxvd2VyY2FzZSAiZGIiLiBIb3dldmVyLCBhcyBJIGNhbiBzZWUgeW91IG1peApj
YXNlcyBvciBldmVuIHByZWZlciBEQi4gSSBzdWdnZXN0IHRvIHN0aWNrIHRvIFVFRkkgY29udmVu
dGlvbiBhbmQgdXNlCmRiLCBkYngsIC4uLiBQbGVhc2UgZml4IHRoaXMgaW4gYWxsIHBhdGNoZXMu
Cgo+IGFkZCBzdG9yZWQgaW4gdGhlIGRiIGxpc3QuCj4KPiBTaWduZWQtb2ZmLWJ5OiBTdWRoYWth
ciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+Cj4gUmV2aWV3ZWQtYnk6IFN0ZWZh
biBCZXJnZXIgPHN0ZWZhbmJAbGludXguaWJtLmNvbT4KPiBSZXZpZXdlZC1ieTogQXZuaXNoIENo
b3VoYW4gPGF2bmlzaEBsaW51eC5pYm0uY29tPgo+IC0tLQo+ICBncnViLWNvcmUvY29tbWFuZHMv
YXBwZW5kZWRzaWcvYXBwZW5kZWRzaWcuYyB8IDU5ICsrKysrKysrKysrKysrLS0tLS0tCj4gIDEg
ZmlsZSBjaGFuZ2VkLCA0MyBpbnNlcnRpb25zKCspLCAxNiBkZWxldGlvbnMoLSkKPgo+IGRpZmYg
LS1naXQgYS9ncnViLWNvcmUvY29tbWFuZHMvYXBwZW5kZWRzaWcvYXBwZW5kZWRzaWcuYyBiL2dy
dWItY29yZS9jb21tYW5kcy9hcHBlbmRlZHNpZy9hcHBlbmRlZHNpZy5jCj4gaW5kZXggZmIyMTE5
ODQ0Li4xMzU2YmFiYWYgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVuZGVk
c2lnL2FwcGVuZGVkc2lnLmMKPiArKysgYi9ncnViLWNvcmUvY29tbWFuZHMvYXBwZW5kZWRzaWcv
YXBwZW5kZWRzaWcuYwo+IEBAIC0xMDA2LDcgKzEwMDYsNyBAQCBjcmVhdGVfZGJ4X2xpc3QgKHZv
aWQpCj4gICAqIHBhcnNlIGl0LCBhbmQgYWRkIGl0IHRvIHRoZSBkYiBsaXN0Lgo+ICAgKi8KPiAg
c3RhdGljIGdydWJfZXJyX3QKPiAtYnVpbGRfc3RhdGljX2RiX2xpc3QgKGNvbnN0IHN0cnVjdCBn
cnViX21vZHVsZV9oZWFkZXIgKmhlYWRlcikKPiArYnVpbGRfc3RhdGljX2RiX2xpc3QgKGNvbnN0
IHN0cnVjdCBncnViX21vZHVsZV9oZWFkZXIgKmhlYWRlciwgY29uc3QgYm9vbCBpc19wa3MpCj4g
IHsKPiAgICBncnViX2Vycl90IGVycjsKPiAgICBzdHJ1Y3QgZ3J1Yl9maWxlIHBzZXVkb19maWxl
Owo+IEBAIC0xMDI1LDYgKzEwMjUsMTIgQEAgYnVpbGRfc3RhdGljX2RiX2xpc3QgKGNvbnN0IHN0
cnVjdCBncnViX21vZHVsZV9oZWFkZXIgKmhlYWRlcikKPiAgICBpZiAoZXJyICE9IEdSVUJfRVJS
X05PTkUpCj4gICAgICByZXR1cm4gZXJyOwo+Cj4gKyAgaWYgKGlzX3BrcyA9PSB0cnVlKQo+ICsg
ICAgewo+ICsgICAgICBpZiAoaXNfZGJ4X2NlcnRfaGFzaCAoY2VydF9kYXRhLCBjZXJ0X2RhdGFf
c2l6ZSkgPT0gdHJ1ZSkKPiArICAgICAgICByZXR1cm4gR1JVQl9FUlJfQUNDRVNTX0RFTklFRDsK
PiArICAgIH0KPiArCj4gICAgZXJyID0gYWRkX2NlcnRpZmljYXRlIChjZXJ0X2RhdGEsIGNlcnRf
ZGF0YV9zaXplLCAmZGIsIHRydWUpOwo+ICAgIGdydWJfZnJlZSAoY2VydF9kYXRhKTsKPgo+IEBA
IC0xMDc3LDYgKzEwODMsMjUgQEAgZnJlZV9kYnhfbGlzdCAodm9pZCkKPiAgICBncnViX21lbXNl
dCAoJmRieCwgMCwgc2l6ZW9mIChkYngpKTsKPiAgfQo+Cj4gK3N0YXRpYyBncnViX2Vycl90Cj4g
K2xvYWRfc3RhdGljX2tleXMgKGNvbnN0IHN0cnVjdCBncnViX21vZHVsZV9oZWFkZXIgKmhlYWRl
ciwgY29uc3QgYm9vbCBpc19wa3MpCj4gK3sKPiArICBpbnQgcmMgPSBHUlVCX0VSUl9OT05FOwo+
ICsKPiArICBGT1JfTU9EVUxFUyAoaGVhZGVyKQo+ICsgICAgewo+ICsgICAgICAvKiBOb3QgYW4g
RUxGIG1vZHVsZSwgc2tpcC4gICovCj4gKyAgICAgIGlmIChoZWFkZXItPnR5cGUgIT0gT0JKX1RZ
UEVfWDUwOV9QVUJLRVkpCj4gKyAgICAgICAgY29udGludWU7Cj4gKwo+ICsgICAgICByYyA9IGJ1
aWxkX3N0YXRpY19kYl9saXN0IChoZWFkZXIsIGlzX3Brcyk7Cj4gKyAgICAgIGlmIChyYyAhPSBH
UlVCX0VSUl9OT05FKQo+ICsgICAgICAgIHJldHVybiByYzsKPiArICAgIH0KPiArCj4gKyAgcmV0
dXJuIHJjOwo+ICt9Cj4gKwo+ICBHUlVCX01PRF9JTklUIChhcHBlbmRlZHNpZykKPiAgewo+ICAg
IGludCByYzsKPiBAQCAtMTA5NSwyNiArMTEyMCwyOCBAQCBHUlVCX01PRF9JTklUIChhcHBlbmRl
ZHNpZykKPgo+ICAgIGlmICghZ3J1Yl9wa3NfdXNlX2tleXN0b3JlICYmIGNoZWNrX3NpZ3MgPT0g
Q0hFQ0tfU0lHU19GT1JDRUQpCgpBZ2FpbiwgdGhpcyBzaG93cyB0aGF0IGFsbW9zdCBjZXJ0YWlu
bHkgZ3J1Yl9wa3NfdXNlX2tleXN0b3JlIGlzIGEgZmxhZy4KU28sIGl0IHNob3VsZCBiZSBkZWZp
bmVkIGFzIGJvb2wuLi4KCkFkZGl0aW9uYWxseSwgYWZ0ZXIgY2xvc2VyIGxvb2tpbmcgYXQgdGhl
IGNvZGUgaXQgc2VlbXMgdG8gbWUgY2hlY2tfc2lncwpjb3VsZCBiZSBkZWZpbmVkIGFzIGJvb2wg
dG9vLiBPbmx5IENIRUNLX1NJR1NfTk8gYW5kIENIRUNLX1NJR1NfRk9SQ0VECnNlZW1zIHRvIGhh
dmUgbWVhbmluZ2Z1bCB1c2FnZSBhbmQgQ0hFQ0tfU0lHU19FTkZPUkNFIGlzIHVzZWQgb25seQpp
biBkZWZpbml0aW9uIGFuZCBvbmUgYmFyZWx5IG1lYW5pbmdmdWwgcGxhY2UuCgpEYW5pZWwKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
