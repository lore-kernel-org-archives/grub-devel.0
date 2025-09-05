Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 17072CA0FED
	for <grub-devel@archiver.kernel.org>; Fri,  5 Sep 2025 20:17:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uucrY-0000Jx-Jd; Fri, 05 Sep 2025 16:16:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uucqu-0000DX-FN
 for grub-devel@gnu.org; Fri, 05 Sep 2025 16:16:15 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uucql-000485-Bs
 for grub-devel@gnu.org; Fri, 05 Sep 2025 16:16:07 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:58020 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2274982AblIEUPt (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 5 Sep 2025 22:15:49 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 5 Sep 2025 22:15:48 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <mchang@suse.com>
Cc: grub-devel@gnu.org, Neal Gompa <ngompa13@gmail.com>,
 Marta Lewandowska <mlewando@redhat.com>
Subject: Re: [PATCH 3/8] util/grub-editenv: add fs_envblk write helper
Message-ID: <20250905201548.t4ttufh53txmnfpj@tomti.i.net-space.pl>
References: <20250902064605.206895-1-mchang@suse.com>
 <20250902064605.206895-4-mchang@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250902064605.206895-4-mchang@suse.com>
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

T24gVHVlLCBTZXAgMDIsIDIwMjUgYXQgMDI6NDU6NTlQTSArMDgwMCwgTWljaGFlbCBDaGFuZyB2
aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiBUaGlzIHBhdGNoIGFkZHMgdGhlIGZ1bmN0aW9uIGZzX2Vu
dmJsa193cml0ZSB0byB1cGRhdGUgdGhlIHJlc2VydmVkCj4gZW52aXJvbm1lbnQgYmxvY2sgb24g
ZGlzay4gVGhlIGhlbHBlciB0YWtlcyBhbiBpbiBtZW1vcnkgZW52YmxrIGJ1ZmZlcgo+IGFuZCB3
cml0ZXMgaXQgYmFjayB0byB0aGUgZGV2aWNlIGF0IHRoZSBsb2NhdGlvbiBkZWZpbmVkIGJ5IHRo
ZQo+IGZzX2VudmJsayBzcGVjaWZpY2F0aW9uLiBJdCBwZXJmb3JtcyBzaXplIGNoZWNrcyBhbmQg
dXNlcyBmaWxlIHN5bmMgdG8KPiBlbnN1cmUgdGhhdCB0aGUgdXBkYXRlZCBkYXRhIGlzIGZsdXNo
ZWQuCj4KPiBUaGUgaGVscGVyIGlzIGFsc28gYWRkZWQgaW50byB0aGUgZnNfZW52YmxrIG9wcyB0
YWJsZSwgdG9nZXRoZXIgd2l0aCB0aGUKPiBvcGVuIGhlbHBlciBmcm9tIHRoZSBwcmV2aW91cyBw
YXRjaC4gV2l0aCB0aGlzIGNoYW5nZSB0aGUgYmFzaWMgaW5wdXQKPiBhbmQgb3V0cHV0IHBhdGgg
Zm9yIGFuIGV4dGVybmFsIGVudmlyb25tZW50IGJsb2NrIGlzIGNvbXBsZXRlLiBUaGUKPiBjaG9p
Y2Ugb2Ygd2hpY2ggdmFyaWFibGVzIHNob3VsZCBiZSB3cml0dGVuIGV4dGVybmFsbHkgd2lsbCBi
ZSBoYW5kbGVkCj4gYnkgbGF0ZXIgcGF0Y2hlcy4KPgo+IFNpZ25lZC1vZmYtYnk6IE1pY2hhZWwg
Q2hhbmcgPG1jaGFuZ0BzdXNlLmNvbT4KPiBSZXZpZXdlZC1ieTogTmVhbCBHb21wYSA8bmdvbXBh
MTNAZ21haWwuY29tPgo+IC0tLQo+ICB1dGlsL2dydWItZWRpdGVudi5jIHwgMzcgKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrLQo+ICAxIGZpbGUgY2hhbmdlZCwgMzYgaW5zZXJ0
aW9ucygrKSwgMSBkZWxldGlvbigtKQo+Cj4gZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi1lZGl0ZW52
LmMgYi91dGlsL2dydWItZWRpdGVudi5jCj4gaW5kZXggN2JjODcyZGM3Li5hMzE5ZDAxYjcgMTAw
NjQ0Cj4gLS0tIGEvdXRpbC9ncnViLWVkaXRlbnYuYwo+ICsrKyBiL3V0aWwvZ3J1Yi1lZGl0ZW52
LmMKPiBAQCAtMTMzLDExICsxMzMsMTQgQEAgc3RydWN0IGZzX2VudmJsa19zcGVjIHsKPiAgfTsK
Pgo+ICBzdGF0aWMgZ3J1Yl9lbnZibGtfdCBmc19lbnZibGtfb3BlbiAoZ3J1Yl9lbnZibGtfdCBl
bnZibGspOwo+ICtzdGF0aWMgdm9pZCBmc19lbnZibGtfd3JpdGUgKGdydWJfZW52YmxrX3QgZW52
YmxrKTsKPgo+ICBzdHJ1Y3QgZnNfZW52YmxrX29wcyB7Cj4gICAgZ3J1Yl9lbnZibGtfdCAoKm9w
ZW4pIChncnViX2VudmJsa190KTsKPiArICB2b2lkICgqd3JpdGUpIChncnViX2VudmJsa190KTsK
PiAgfSBmc19lbnZibGtfb3BzID0gewo+IC0gIC5vcGVuID0gZnNfZW52YmxrX29wZW4KPiArICAu
b3BlbiA9IGZzX2VudmJsa19vcGVuLAo+ICsgIC53cml0ZSA9IGZzX2VudmJsa193cml0ZQo+ICB9
Owo+Cj4gIHN0cnVjdCBmc19lbnZibGsgewo+IEBAIC0zNTYsNiArMzU5LDM4IEBAIHdyaXRlX2Vu
dmJsayAoY29uc3QgY2hhciAqbmFtZSwgZ3J1Yl9lbnZibGtfdCBlbnZibGspCj4gICAgZmNsb3Nl
IChmcCk7Cj4gIH0KPgo+ICtzdGF0aWMgdm9pZAo+ICtmc19lbnZibGtfd3JpdGUgKGdydWJfZW52
YmxrX3QgZW52YmxrKQo+ICt7Cj4gKyAgRklMRSAqZnA7Cj4gKyAgY29uc3QgY2hhciAqZGV2aWNl
Owo+ICsgIGludCBvZmZzZXQsIHNpemU7CgpBZ2FpbiwgcGxlYXNlIHVzZSBwcm9wZXIgdHlwZXMg
Zm9yIG9mZnNldCBhbmQgc2l6ZS4KCj4gKyAgaWYgKGVudmJsayA9PSBOVUxMKQo+ICsgICAgcmV0
dXJuOwo+ICsKPiArICBkZXZpY2UgPSBmc19lbnZibGstPmRldjsKPiArICBvZmZzZXQgPSBmc19l
bnZibGstPnNwZWMtPm9mZnNldDsKPiArICBzaXplID0gZnNfZW52YmxrLT5zcGVjLT5zaXplOwo+
ICsKPiArICBpZiAoZ3J1Yl9lbnZibGtfc2l6ZSAoZW52YmxrKSA+IHNpemUpCj4gKyAgICBncnVi
X3V0aWxfZXJyb3IgKCIlcyIsIF8oImVudmlyb25tZW50IGJsb2NrIHRvbyBzbWFsbCIpKTsKPiAr
Cj4gKyAgZnAgPSBncnViX3V0aWxfZm9wZW4gKGRldmljZSwgInIrYiIpOwoKV2h5IGRvIHlvdSB1
c2UgImIiIGhlcmU/IEVudmlyb25tZW50IGJsb2NrIGlzIG5vdCBhIGJpbmFyeSAoZmlsZSkuLi4K
CkFuZCBzL3IrL3crLz8KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
