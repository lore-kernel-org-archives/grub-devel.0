Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 64133CCA476
	for <grub-devel@archiver.kernel.org>; Mon, 13 Oct 2025 11:40:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v8GuF-0002T9-Kh; Mon, 13 Oct 2025 07:39:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v8GuD-0002Sx-OF
 for grub-devel@gnu.org; Mon, 13 Oct 2025 07:39:57 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v8Gu0-0007ds-5D
 for grub-devel@gnu.org; Mon, 13 Oct 2025 07:39:57 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:56238 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2278569AblJMLji (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 13 Oct 2025 13:39:38 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 13 Oct 2025 13:39:37 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <mchang@suse.com>
Cc: grub-devel@gnu.org, Neal Gompa <ngompa13@gmail.com>,
 Marta Lewandowska <mlewando@redhat.com>
Subject: Re: [PATCH v4 04/12] util/grub-editenv: add basic structures and
 probe call for external envblk
Message-ID: <20251013113937.fhtx7y4h2di4vgbe@tomti.i.net-space.pl>
References: <20251009071845.318828-1-mchang@suse.com>
 <20251009071845.318828-5-mchang@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251009071845.318828-5-mchang@suse.com>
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

T24gVGh1LCBPY3QgMDksIDIwMjUgYXQgMDM6MTg6MzdQTSArMDgwMCwgTWljaGFlbCBDaGFuZyB2
aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiBUaGlzIHBhdGNoIHByZXBhcmVzIGZvciB1c2luZyBhbiBl
bnZpcm9ubWVudCBibG9jayBzdG9yZWQgaW4gYSByZXNlcnZlZAo+IGFyZWEgb2YgdGhlIGZpbGVz
eXN0ZW0uIEl0IHVzZXMgY29uc3RhbnQgR1JVQl9FTlZfQlRSRlNfT0ZGU0VUIGF0IDI1Ngo+IEtp
QiBpbiB0aGUgQnRyZnMgaGVhZGVyLiBJdCBhbHNvIGludHJvZHVjZXMgdGhlIGZzX2VudmJsa19z
cGVjIGFuZAo+IGZzX2VudmJsayBzdHJ1Y3R1cmVzIHRvZ2V0aGVyIHdpdGggdGhlIHByb2JlX2Zz
X2VudmJsayBmdW5jdGlvbiB0bwo+IGlkZW50aWZ5IHRoZSByb290IGZpbGVzeXN0ZW0gYW5kIHRv
IGF2b2lkIGNvbmZpZ3VyYXRpb25zIHRoYXQgaW52b2x2ZQo+IGRpc2tmaWx0ZXIgb3IgY3J5cHRv
ZGlzay4KPgo+IFRoZSBwcm9iZSBpcyBvbmx5IGludm9rZWQgd2hlbiBncnViLWVkaXRlbnYgaXMg
d29ya2luZyBvbiB0aGUgZGVmYXVsdAo+IGVudmlyb25tZW50IGZpbGUgcGF0aC4gVGhpcyByZXN0
cmljdGlvbiBlbnN1cmVzIHRoYXQgcHJvYmluZyBhbmQKPiBwb3NzaWJsZSByYXcgZGV2aWNlIGFj
Y2VzcyBhcmUgbm90IHRyaWdnZXJlZCBmb3IgYXJiaXRyYXJ5IHVzZXIgc3VwcGxpZWQKPiBwYXRo
cywgYnV0IG9ubHkgZm9yIHRoZSBzdGFuZGFyZCBncnViZW52IGZpbGUuIEluIHRoYXQgY2FzZSB0
aGUgY29kZQo+IGNoZWNrcyBpZiB0aGUgZmlsZW5hbWUgZXF1YWxzIERFRkFVTFRfRU5WQkxLX1BB
VEggYW5kIHRoZW4gY2FsbHMKPiBwcm9iZV9mc19lbnZibGsgd2l0aCBmc19lbnZibGtfc3BlYy4g
VGhlIHJlc3VsdCBpcyBzdG9yZWQgaW4gdGhlIGdsb2JhbAo+IGZzX2VudmJsayBoYW5kbGUuIEF0
IHRoaXMgc3RhZ2UgdGhlIGV4dGVybmFsIGVudmlyb25tZW50IGJsb2NrIGlzIG9ubHkKPiBkZXRl
Y3RlZCBhbmQgcmVjb3JkZWQsIGFuZCB0aGUgYmVoYXZpb3Igb2YgZ3J1Yi1lZGl0ZW52IGlzIHVu
Y2hhbmdlZC4KPgo+IFNpZ25lZC1vZmYtYnk6IE1pY2hhZWwgQ2hhbmcgPG1jaGFuZ0BzdXNlLmNv
bT4KPiBSZXZpZXdlZC1ieTogTmVhbCBHb21wYSA8bmdvbXBhMTNAZ21haWwuY29tPgo+IFJldmll
d2VkLWJ5OiBBdm5pc2ggQ2hvdWhhbiA8YXZuaXNoQGxpbnV4LmlibS5jb20+Cj4gLS0tCj4gIHV0
aWwvZ3J1Yi1lZGl0ZW52LmMgfCAxNjQgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrKy0KPiAgMSBmaWxlIGNoYW5nZWQsIDE2MyBpbnNlcnRpb25zKCspLCAxIGRlbGV0
aW9uKC0pCj4KPiBkaWZmIC0tZ2l0IGEvdXRpbC9ncnViLWVkaXRlbnYuYyBiL3V0aWwvZ3J1Yi1l
ZGl0ZW52LmMKPiBpbmRleCBkYjZmMTg3Y2MuLmU2NTBjYmNkMCAxMDA2NDQKPiAtLS0gYS91dGls
L2dydWItZWRpdGVudi5jCj4gKysrIGIvdXRpbC9ncnViLWVkaXRlbnYuYwo+IEBAIC0yMyw4ICsy
MywxMSBAQAo+ICAjaW5jbHVkZSA8Z3J1Yi91dGlsL21pc2MuaD4KPiAgI2luY2x1ZGUgPGdydWIv
bGliL2VudmJsay5oPgo+ICAjaW5jbHVkZSA8Z3J1Yi9pMThuLmg+Cj4gLSNpbmNsdWRlIDxncnVi
L2VtdS9ob3N0ZmlsZS5oPgo+ICsjaW5jbHVkZSA8Z3J1Yi9lbXUvaG9zdGRpc2suaD4KPiAgI2lu
Y2x1ZGUgPGdydWIvdXRpbC9pbnN0YWxsLmg+Cj4gKyNpbmNsdWRlIDxncnViL2VtdS9nZXRyb290
Lmg+Cj4gKyNpbmNsdWRlIDxncnViL2ZzLmg+Cj4gKyNpbmNsdWRlIDxncnViL2NyeXB0by5oPgo+
Cj4gICNpbmNsdWRlIDxzdGRpby5oPgo+ICAjaW5jbHVkZSA8dW5pc3RkLmg+Cj4gQEAgLTEyMCw2
ICsxMjMsMzYgQEAgYmxvY2ssIHVzZSBgcm0gJXMnLiIpLAo+ICAgIE5VTEwsIGhlbHBfZmlsdGVy
LCBOVUxMCj4gIH07Cj4KPiArc3RydWN0IGZzX2VudmJsa19zcGVjIHsKPiArICBjb25zdCBjaGFy
ICpmc19uYW1lOwo+ICsgIG9mZl90IG9mZnNldDsKPiArICBzaXplX3Qgc2l6ZTsKPiArfTsKPiAr
dHlwZWRlZiBzdHJ1Y3QgZnNfZW52YmxrX3NwZWMgZnNfZW52YmxrX3NwZWNfdDsKPiArCj4gK3N0
cnVjdCBmc19lbnZibGsgewo+ICsgIGZzX2VudmJsa19zcGVjX3QgKnNwZWM7Cj4gKyAgY29uc3Qg
Y2hhciAqZGV2Owo+ICt9Owo+ICt0eXBlZGVmIHN0cnVjdCBmc19lbnZibGsgKmZzX2VudmJsa190
Owo+ICsKPiArLyoKPiArICogZnNfZW52YmxrX3NwZWMgZGVzY3JpYmVzIHRoZSBmaWxlLXN5c3Rl
bSBzcGVjaWZpYyBsYXlvdXQgb2YgcmVzZXJ2ZWQgcmF3Cj4gKyAqIGJsb2NrcyB1c2VkIGFzIGVu
dmlyb25tZW50IGJsb2Nrcy4gQXQgcHJlc2VudCBvbmx5IEJ0cmZzIGlzIHN1cHBvcnRlZC4gT3Ro
ZXIKPiArICogZmlsZS1zeXN0ZW1zIG1heSBiZSBhZGRlZCBpZiB0aGV5IHByb3ZpZGUgYSBzaW1p
bGFyIGZhY2lsaXR5IGFuZCBhdm9pZCB0aGUKPiArICogbGltaXRhdGlvbiBvZiB3cml0aW5nIHRv
IENPVy4KPiArICoKPiArICogTm90ZTogSWYgdGhpcyB0YWJsZSBpcyBtb2RpZmllZCwgYWxzbyB1
cGRhdGUKPiArICogZ3J1Yi1jb3JlL2ZzL2J0cmZzLmM6OmJ0cmZzX2hlYWQsIHdoaWNoIGRlZmlu
ZXMgdGhlIGxheW91dCBpbiB0aGUgQnRyZnMKPiArICogaGVhZGVyIGFuZCBleHBvcnRzIEdSVUJf
RU5WX0JUUkZTX09GRlNFVCwgc28gdGhhdCBib3RoIHN0YXkgY29uc2lzdGVudC4KPiArICovCj4g
K3N0YXRpYyBmc19lbnZibGtfc3BlY190IGZzX2VudmJsa19zcGVjW10gPSB7Cj4gKyAgeyAiYnRy
ZnMiLCBHUlVCX0VOVl9CVFJGU19PRkZTRVQsIEdSVUJfRElTS19TRUNUT1JfU0laRSB9LAoKQWdh
aW4sIHRoaXMgY2hhbmdlIGRvZXMgbm90IGJlbG9uZyB0byB0aGlzIHBhdGNoLiBJdCBzaG91bGQg
YmUgbWVyZ2VkCndpdGggcGF0Y2ggIzMuIFRoZW4gdGhlbiBwYXRjaCAjMyBzaG91bGQgYmUgbW92
ZWQgYmVoaW5kIHBhdGNoICM5LgoKT3RoZXJ3aXNlIHBhdGNoIExHVE0uLi4KCkRhbmllbAoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
