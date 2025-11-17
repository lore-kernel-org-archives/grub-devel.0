Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9751CCEACEF
	for <grub-devel@archiver.kernel.org>; Mon, 17 Nov 2025 17:07:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vL2gk-00088g-SQ; Mon, 17 Nov 2025 12:06:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vL2gX-0007wR-KO
 for grub-devel@gnu.org; Mon, 17 Nov 2025 12:06:43 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vL2gU-0005CJ-Qu
 for grub-devel@gnu.org; Mon, 17 Nov 2025 12:06:36 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:33232 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2281168AblKQRGX (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 17 Nov 2025 18:06:23 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 17 Nov 2025 18:06:22 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <mchang@suse.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2] blsuki: Fix grub_errno leakage in
 blsuki_is_default_entry()
Message-ID: <20251117170622.htqmgvypct6ziajv@tomti.i.net-space.pl>
References: <20251111064920.199446-1-mchang@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251111064920.199446-1-mchang@suse.com>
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

T24gVHVlLCBOb3YgMTEsIDIwMjUgYXQgMDI6NDk6MjBQTSArMDgwMCwgTWljaGFlbCBDaGFuZyB2
aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiBUaGUgZ3J1Yl9zdHJ0b2woKSBjYWxsIGluIGJsc3VraV9p
c19kZWZhdWx0X2VudHJ5KCkgY2FuIHNldCBncnViX2Vycm5vCj4gdG8gZWl0aGVyIEdSVUJfRVJS
X0JBRF9OVU1CRVIgb3IgR1JVQl9FUlJfT1VUX09GX1JBTkdFIGlmIHRoZSBpbnB1dAo+IHN0cmlu
ZyBpcyBpbnZhbGlkIG9yIG91dCBvZiByYW5nZS4KPgo+IFRoaXMgZXJybm8gdmFsdWUgaXMgY3Vy
cmVudGx5IGxlZnQgdW5jbGVhcmVkLCB3aGljaCBjYW4gbGVhZCB0bwo+IHVuZXhwZWN0ZWQgYmVo
YXZpb3IgaW4gc3Vic2VxdWVudCBmdW5jdGlvbnMgdGhhdCByZWx5IG9uIGNoZWNraW5nCj4gY3Vy
cmVudCBzdGF0ZSBvZiBncnViX2Vycm5vLgo+Cj4gQ2xlYXIgZ3J1Yl9lcnJubyBhbmQgcmV0dXJu
IGZhbHNlIHdoZW4gR1JVQl9FUlJfQkFEX05VTUJFUiBvcgo+IEdSVUJfRVJSX09VVF9PRl9SQU5H
RSBpcyBlbmNvdW50ZXJlZC4gVGhpcyBlbnN1cmVzIHRoYXQgdGhlIGVycm9yIGlzCj4gaGFuZGxl
ZCBhcyBmYWxzZSByZXR1cm4gYW5kIG5vIGdydWJfZXJybm8gbGVha2FnZS4KPgo+IFNpZ25lZC1v
ZmYtYnk6IE1pY2hhZWwgQ2hhbmcgPG1jaGFuZ0BzdXNlLmNvbT4KPiBSZXZpZXdlZC1ieTogU3Vk
aGFrYXIgS3VwcHVzYW15IDxzdWRoYWthckBsaW51eC5pYm0uY29tPgo+IFJldmlld2VkLWJ5OiBB
dm5pc2ggQ2hvdWhhbiA8YXZuaXNoQGxpbnV4LmlibS5jb20+Cj4gLS0tCj4gIGdydWItY29yZS9j
b21tYW5kcy9ibHN1a2kuYyB8IDYgKysrKysrCj4gIDEgZmlsZSBjaGFuZ2VkLCA2IGluc2VydGlv
bnMoKykKPgo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvY29tbWFuZHMvYmxzdWtpLmMgYi9ncnVi
LWNvcmUvY29tbWFuZHMvYmxzdWtpLmMKPiBpbmRleCAyMWQ3NjdmMDUuLjhhMzQ0NjMzNiAxMDA2
NDQKPiAtLS0gYS9ncnViLWNvcmUvY29tbWFuZHMvYmxzdWtpLmMKPiArKysgYi9ncnViLWNvcmUv
Y29tbWFuZHMvYmxzdWtpLmMKPiBAQCAtMTUxMCw2ICsxNTEwLDEyIEBAIGJsc3VraV9pc19kZWZh
dWx0X2VudHJ5IChjb25zdCBjaGFyICpkZWZfZW50cnksIGdydWJfYmxzdWtpX2VudHJ5X3QgKmVu
dHJ5LCBpbnQKPiAgICAgIHJldHVybiB0cnVlOwo+Cj4gICAgZGVmX2lkeCA9IGdydWJfc3RydG9s
IChkZWZfZW50cnksICZkZWZfZW50cnlfZW5kLCAwKTsKPiArICBpZiAoZ3J1Yl9lcnJubyA9PSBH
UlVCX0VSUl9CQURfTlVNQkVSIHx8IGdydWJfZXJybm8gPT0gR1JVQl9FUlJfT1VUX09GX1JBTkdF
KQo+ICsgICAgewo+ICsgICAgICBncnViX2Vycm5vID0gR1JVQl9FUlJfTk9ORTsKPiArICAgICAg
cmV0dXJuIGZhbHNlOwo+ICsgICAgfQoKSSB3b3VsZCB1bmNvbmRpdGlvbmFsbHkgcmVzZXQgZ3J1
Yl9lcnJubyB0byBHUlVCX0VSUl9OT05FIGFuZCBiZSBkb25lLgoKPiAgICBpZiAoKmRlZl9lbnRy
eV9lbmQgIT0gJ1wwJyB8fCBkZWZfaWR4IDwgMCB8fCBkZWZfaWR4ID4gR1JVQl9JTlRfTUFYKQo+
ICAgICAgcmV0dXJuIGZhbHNlOwoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdu
dS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
