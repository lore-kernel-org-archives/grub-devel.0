Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9EA3BC54E90
	for <grub-devel@archiver.kernel.org>; Thu, 22 May 2025 18:19:48 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uIAVq-00049E-Qq; Thu, 22 May 2025 14:19:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uIAVj-00048p-O4
 for grub-devel@gnu.org; Thu, 22 May 2025 14:19:20 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uIAVg-0006H5-QD
 for grub-devel@gnu.org; Thu, 22 May 2025 14:19:18 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:42366 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S998131AblEVSTM (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 22 May 2025 20:19:12 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 22 May 2025 20:19:11 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, msuchanek@suse.com, mlewando@redhat.com,
 stefanb@linux.ibm.com, avnish@linux.ibm.com, nayna@linux.ibm.com,
 ltcgcw@linux.vnet.ibm.com, ssrish@linux.ibm.com
Subject: Re: [PATCH v2 03/21] docs/grub: Document signing grub with an
 appended signature
Message-ID: <20250522181911.wocdh6u5liwrugkb@tomti.i.net-space.pl>
References: <20250326193242.703506-1-sudhakar@linux.ibm.com>
 <20250326193242.703506-4-sudhakar@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250326193242.703506-4-sudhakar@linux.ibm.com>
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

T24gVGh1LCBNYXIgMjcsIDIwMjUgYXQgMDE6MDI6MjRBTSArMDUzMCwgU3VkaGFrYXIgS3VwcHVz
YW15IHdyb3RlOgo+IEZyb206IERhbmllbCBBeHRlbnMgPGRqYUBheHRlbnMubmV0Pgo+Cj4gU2ln
bmluZyBncnViIGZvciBmaXJtd2FyZSB0aGF0IHZlcmlmaWVzIGFuIGFwcGVuZGVkIHNpZ25hdHVy
ZSBpcyBhCgpzL2dydWIvR1JVQi8KClRoZSBwcm9qZWN0IG5hbWUgaXMgR1JVQi4gUGxlYXNlIGZp
eCBpdCBldmVyeXdoZXJlLgoKPiBiaXQgZmlkZGx5LiBJIGRvbid0IHdhbnQgcGVvcGxlIHRvIGhh
dmUgdG8gZmlndXJlIGl0IG91dCBmcm9tIHNjcmF0Y2gKPiBzbyBkb2N1bWVudCBpdCBoZXJlLgo+
Cj4gU2lnbmVkLW9mZi1ieTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+Cj4gU2lnbmVk
LW9mZi1ieTogU3VkaGFrYXIgS3VwcHVzYW15IDxzdWRoYWthckBsaW51eC5pYm0uY29tPgo+IFJl
dmlld2VkLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4LmlibS5jb20+Cj4gUmV2aWV3
ZWQtYnk6IEF2bmlzaCBDaG91aGFuIDxhdm5pc2hAbGludXguaWJtLmNvbT4KPiAtLS0KPiAgZG9j
cy9ncnViLnRleGkgfCAzMiArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKwo+ICAxIGZp
bGUgY2hhbmdlZCwgMzIgaW5zZXJ0aW9ucygrKQo+Cj4gZGlmZiAtLWdpdCBhL2RvY3MvZ3J1Yi50
ZXhpIGIvZG9jcy9ncnViLnRleGkKPiBpbmRleCAwZTg3N2UwMjYuLjE5YmJlOWIyYiAxMDA2NDQK
PiAtLS0gYS9kb2NzL2dydWIudGV4aQo+ICsrKyBiL2RvY3MvZ3J1Yi50ZXhpCj4gQEAgLTkyNjIs
NiArOTI2MiwzOCBAQCBpbWFnZSB3b3JrcyB1bmRlciBVRUZJIHNlY3VyZSBib290IGFuZCBjYW4g
bWFpbnRhaW4gdGhlIHNlY3VyZS1ib290IGNoYWluLiBJdAo+ICB3aWxsIGFsc28gYmUgbmVjZXNz
YXJ5IHRvIGVucm9sbCB0aGUgcHVibGljIGtleSB1c2VkIGludG8gYSByZWxldmFudCBmaXJtd2Fy
ZQo+ICBrZXkgZGF0YWJhc2UuCj4KPiArQHNlY3Rpb24gU2lnbmluZyBHUlVCIHdpdGggYW4gYXBw
ZW5kZWQgc2lnbmF0dXJlCj4gK1RoZSBAZmlsZXtjb3JlLmltZ30gaXRzZWxmIGNhbiBiZSBzaWdu
ZWQgd2l0aCBhIExpbnV4IGtlcm5lbCBtb2R1bGUtc3R5bGUKPiArYXBwZW5kZWQgc2lnbmF0dXJl
Lgo+ICtUbyBzdXBwb3J0IElFRUUxMjc1IHBsYXRmb3JtcyB3aGVyZSB0aGUgYm9vdCBpbWFnZSBp
cyBvZnRlbiBsb2FkZWQgZGlyZWN0bHkKPiArZnJvbSBhIGRpc2sgcGFydGl0aW9uIHJhdGhlciB0
aGFuIGZyb20gYSBmaWxlIHN5c3RlbSwgdGhlIEBmaWxle2NvcmUuaW1nfQo+ICtjYW4gc3BlY2lm
eSB0aGUgc2l6ZSBhbmQgbG9jYXRpb24gb2YgdGhlIGFwcGVuZGVkIHNpZ25hdHVyZSB3aXRoIGFu
IEVMRgo+ICtub3RlIGFkZGVkIGJ5IEBjb21tYW5ke2dydWItaW5zdGFsbH0uCj4gK0FuIGltYWdl
IGNhbiBiZSBzaWduZWQgdGhpcyB3YXkgdXNpbmcgdGhlIEBjb21tYW5ke3NpZ24tZmlsZX0gY29t
bWFuZCBmcm9tCj4gK3RoZSBMaW51eCBrZXJuZWw6Cj4gK0BleGFtcGxlCj4gK0Bncm91cAo+ICsj
IGdydWIua2V5IGlzIHlvdXIgcHJpdmF0ZSBrZXkgYW5kIGNlcnRpZmljYXRlLmRlciBpcyB5b3Vy
IHB1YmxpYyBrZXkKPiArIyBEZXRlcm1pbmUgdGhlIHNpemUgb2YgdGhlIGFwcGVuZGVkIHNpZ25h
dHVyZS4gSXQgZGVwZW5kcyBvbiB0aGUgc2lnbmluZwo+ICsjIGNlcnRpZmljYXRlIGFuZCB0aGUg
aGFzaCBhbGdvcml0aG0KPiArdG91Y2ggZW1wdHkKPiArc2lnbi1maWxlIFNIQTI1NiBncnViLmtl
eSBjZXJ0aWZpY2F0ZS5kZXIgZW1wdHkgZW1wdHkuc2lnCgpXb3VsZCBub3Qgc2lnbmluZyAvZGV2
L251bGwgaW5zdGVhZCBvZiBlbXB0eSB3b3JrPwoKPiArU0lHX1NJWkU9YHN0YXQgLWMgJyVzJyBl
bXB0eS5zaWdgCj4gK3JtIGVtcHR5IGVtcHR5LnNpZwo+ICsjIEJ1aWxkIGEgZ3J1YiBpbWFnZSB3
aXRoICRTSUdfU0laRSByZXNlcnZlZCBmb3IgdGhlIHNpZ25hdHVyZQo+ICtncnViLWluc3RhbGwg
LS1hcHBlbmRlZC1zaWduYXR1cmUtc2l6ZSAkU0lHX1NJWkUgLS1tb2R1bGVzPSIuLi4iIC4uLgo+
ICsjIFJlcGxhY2UgdGhlIHJlc2VydmVkIHNpemUgd2l0aCBhIHNpZ25hdHVyZToKPiArIyBjdXQg
b2ZmIHRoZSBsYXN0ICRTSUdfU0laRSBieXRlcyB3aXRoIHRydW5jYXRlJ3MgbWludXMgbW9kaWZp
ZXIKPiArdHJ1bmNhdGUgLXMgLSRTSUdfU0laRSAvYm9vdC9ncnViL3Bvd2VycGMtaWVlZTEyNzUv
Y29yZS5lbGYgY29yZS5lbGYudW5zaWduZWQKClRoaXMgY291bGQgYmUgcG9zc2libHkgZG9uZSBi
eSBncnViLWluc3RhbGwvZ3J1Yi1ta2ltYWdlLiBUaGVuIHlvdSB3b3VsZApoYXZlIG9uZSBzdGVw
IGxlc3MuIE9yIGV2ZW4gYXV0b21hdGUgc2lnbmluZyBwcm9jZXNzIGJ5IGNhbGxpbmcgc2lnbi1m
aWxlCmZyb20gdGhlIEdSVUIgdXRpbHMuCgo+ICsjIHNpZ24gdGhlIHRyaW1tZWQgZmlsZSB3aXRo
IGFuIGFwcGVuZGVkIHNpZ25hdHVyZSwgcmVzdG9yaW5nIHRoZSBjb3JyZWN0IHNpemUKPiArc2ln
bi1maWxlIFNIQTI1NiBncnViLmtleSBjZXJ0aWZpY2F0ZS5kZXIgY29yZS5lbGYudW5zaWduZWQg
Y29yZS5lbGYuc2lnbmVkCj4gKyMgRG9uJ3QgZm9yZ2V0IHRvIGluc3RhbGwgdGhlIHNpZ25lZCBp
bWFnZSBhcyByZXF1aXJlZAo+ICsjIChlLmcuIG9uIHBvd2VycGMtaWVlZTEyNzUsIHRvIHRoZSBQ
UmVQIHBhcnRpdGlvbikKPiArQGVuZCBncm91cAo+ICtAZW5kIGV4YW1wbGUKPiArQXMgd2l0aCBV
RUZJIHNlY3VyZSBib290LCBpdCBpcyBuZWNlc3NhcnkgdG8gYnVpbGQtaW4gdGhlIHJlcXVpcmVk
IG1vZHVsZXMsCj4gK29yIHNpZ24gdGhlbSBzZXBhcmF0ZWx5LgoKRGFuaWVsCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
