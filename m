Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 09969CCD183
	for <grub-devel@archiver.kernel.org>; Mon, 13 Oct 2025 12:33:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v8HjT-0001ta-7y; Mon, 13 Oct 2025 08:32:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v8HjO-0001sI-5x
 for grub-devel@gnu.org; Mon, 13 Oct 2025 08:32:50 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v8Hj1-0006DQ-JX
 for grub-devel@gnu.org; Mon, 13 Oct 2025 08:32:49 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:56396 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1409137AblJMMcU (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 13 Oct 2025 14:32:20 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 13 Oct 2025 14:32:18 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <mchang@suse.com>
Cc: grub-devel@gnu.org, Neal Gompa <ngompa13@gmail.com>,
 Marta Lewandowska <mlewando@redhat.com>
Subject: Re: [PATCH v4 04/12] util/grub-editenv: add basic structures and
 probe call for external envblk
Message-ID: <20251013123218.3lxvpc223i3m4n2q@tomti.i.net-space.pl>
References: <20251009071845.318828-1-mchang@suse.com>
 <20251009071845.318828-5-mchang@suse.com>
 <20251013113937.fhtx7y4h2di4vgbe@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251013113937.fhtx7y4h2di4vgbe@tomti.i.net-space.pl>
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

T24gTW9uLCBPY3QgMTMsIDIwMjUgYXQgMDE6Mzk6MzdQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIFRodSwgT2N0IDA5LCAyMDI1IGF0IDAzOjE4OjM3UE0gKzA4MDAsIE1pY2hhZWwg
Q2hhbmcgdmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4gPiBUaGlzIHBhdGNoIHByZXBhcmVzIGZvciB1
c2luZyBhbiBlbnZpcm9ubWVudCBibG9jayBzdG9yZWQgaW4gYSByZXNlcnZlZAo+ID4gYXJlYSBv
ZiB0aGUgZmlsZXN5c3RlbS4gSXQgdXNlcyBjb25zdGFudCBHUlVCX0VOVl9CVFJGU19PRkZTRVQg
YXQgMjU2Cj4gPiBLaUIgaW4gdGhlIEJ0cmZzIGhlYWRlci4gSXQgYWxzbyBpbnRyb2R1Y2VzIHRo
ZSBmc19lbnZibGtfc3BlYyBhbmQKPiA+IGZzX2VudmJsayBzdHJ1Y3R1cmVzIHRvZ2V0aGVyIHdp
dGggdGhlIHByb2JlX2ZzX2VudmJsayBmdW5jdGlvbiB0bwo+ID4gaWRlbnRpZnkgdGhlIHJvb3Qg
ZmlsZXN5c3RlbSBhbmQgdG8gYXZvaWQgY29uZmlndXJhdGlvbnMgdGhhdCBpbnZvbHZlCj4gPiBk
aXNrZmlsdGVyIG9yIGNyeXB0b2Rpc2suCj4gPgo+ID4gVGhlIHByb2JlIGlzIG9ubHkgaW52b2tl
ZCB3aGVuIGdydWItZWRpdGVudiBpcyB3b3JraW5nIG9uIHRoZSBkZWZhdWx0Cj4gPiBlbnZpcm9u
bWVudCBmaWxlIHBhdGguIFRoaXMgcmVzdHJpY3Rpb24gZW5zdXJlcyB0aGF0IHByb2JpbmcgYW5k
Cj4gPiBwb3NzaWJsZSByYXcgZGV2aWNlIGFjY2VzcyBhcmUgbm90IHRyaWdnZXJlZCBmb3IgYXJi
aXRyYXJ5IHVzZXIgc3VwcGxpZWQKPiA+IHBhdGhzLCBidXQgb25seSBmb3IgdGhlIHN0YW5kYXJk
IGdydWJlbnYgZmlsZS4gSW4gdGhhdCBjYXNlIHRoZSBjb2RlCj4gPiBjaGVja3MgaWYgdGhlIGZp
bGVuYW1lIGVxdWFscyBERUZBVUxUX0VOVkJMS19QQVRIIGFuZCB0aGVuIGNhbGxzCj4gPiBwcm9i
ZV9mc19lbnZibGsgd2l0aCBmc19lbnZibGtfc3BlYy4gVGhlIHJlc3VsdCBpcyBzdG9yZWQgaW4g
dGhlIGdsb2JhbAo+ID4gZnNfZW52YmxrIGhhbmRsZS4gQXQgdGhpcyBzdGFnZSB0aGUgZXh0ZXJu
YWwgZW52aXJvbm1lbnQgYmxvY2sgaXMgb25seQo+ID4gZGV0ZWN0ZWQgYW5kIHJlY29yZGVkLCBh
bmQgdGhlIGJlaGF2aW9yIG9mIGdydWItZWRpdGVudiBpcyB1bmNoYW5nZWQuCj4gPgo+ID4gU2ln
bmVkLW9mZi1ieTogTWljaGFlbCBDaGFuZyA8bWNoYW5nQHN1c2UuY29tPgo+ID4gUmV2aWV3ZWQt
Ynk6IE5lYWwgR29tcGEgPG5nb21wYTEzQGdtYWlsLmNvbT4KPiA+IFJldmlld2VkLWJ5OiBBdm5p
c2ggQ2hvdWhhbiA8YXZuaXNoQGxpbnV4LmlibS5jb20+Cj4gPiAtLS0KPiA+ICB1dGlsL2dydWIt
ZWRpdGVudi5jIHwgMTY0ICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
KystCj4gPiAgMSBmaWxlIGNoYW5nZWQsIDE2MyBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0p
Cj4gPgo+ID4gZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi1lZGl0ZW52LmMgYi91dGlsL2dydWItZWRp
dGVudi5jCj4gPiBpbmRleCBkYjZmMTg3Y2MuLmU2NTBjYmNkMCAxMDA2NDQKPiA+IC0tLSBhL3V0
aWwvZ3J1Yi1lZGl0ZW52LmMKPiA+ICsrKyBiL3V0aWwvZ3J1Yi1lZGl0ZW52LmMKPiA+IEBAIC0y
Myw4ICsyMywxMSBAQAo+ID4gICNpbmNsdWRlIDxncnViL3V0aWwvbWlzYy5oPgo+ID4gICNpbmNs
dWRlIDxncnViL2xpYi9lbnZibGsuaD4KPiA+ICAjaW5jbHVkZSA8Z3J1Yi9pMThuLmg+Cj4gPiAt
I2luY2x1ZGUgPGdydWIvZW11L2hvc3RmaWxlLmg+Cj4gPiArI2luY2x1ZGUgPGdydWIvZW11L2hv
c3RkaXNrLmg+Cj4gPiAgI2luY2x1ZGUgPGdydWIvdXRpbC9pbnN0YWxsLmg+Cj4gPiArI2luY2x1
ZGUgPGdydWIvZW11L2dldHJvb3QuaD4KPiA+ICsjaW5jbHVkZSA8Z3J1Yi9mcy5oPgo+ID4gKyNp
bmNsdWRlIDxncnViL2NyeXB0by5oPgo+ID4KPiA+ICAjaW5jbHVkZSA8c3RkaW8uaD4KPiA+ICAj
aW5jbHVkZSA8dW5pc3RkLmg+Cj4gPiBAQCAtMTIwLDYgKzEyMywzNiBAQCBibG9jaywgdXNlIGBy
bSAlcycuIiksCj4gPiAgICBOVUxMLCBoZWxwX2ZpbHRlciwgTlVMTAo+ID4gIH07Cj4gPgo+ID4g
K3N0cnVjdCBmc19lbnZibGtfc3BlYyB7Cj4gPiArICBjb25zdCBjaGFyICpmc19uYW1lOwo+ID4g
KyAgb2ZmX3Qgb2Zmc2V0Owo+ID4gKyAgc2l6ZV90IHNpemU7Cj4gPiArfTsKPiA+ICt0eXBlZGVm
IHN0cnVjdCBmc19lbnZibGtfc3BlYyBmc19lbnZibGtfc3BlY190Owo+ID4gKwo+ID4gK3N0cnVj
dCBmc19lbnZibGsgewo+ID4gKyAgZnNfZW52YmxrX3NwZWNfdCAqc3BlYzsKPiA+ICsgIGNvbnN0
IGNoYXIgKmRldjsKPiA+ICt9Owo+ID4gK3R5cGVkZWYgc3RydWN0IGZzX2VudmJsayAqZnNfZW52
YmxrX3Q7Cj4gPiArCj4gPiArLyoKPiA+ICsgKiBmc19lbnZibGtfc3BlYyBkZXNjcmliZXMgdGhl
IGZpbGUtc3lzdGVtIHNwZWNpZmljIGxheW91dCBvZiByZXNlcnZlZCByYXcKPiA+ICsgKiBibG9j
a3MgdXNlZCBhcyBlbnZpcm9ubWVudCBibG9ja3MuIEF0IHByZXNlbnQgb25seSBCdHJmcyBpcyBz
dXBwb3J0ZWQuIE90aGVyCj4gPiArICogZmlsZS1zeXN0ZW1zIG1heSBiZSBhZGRlZCBpZiB0aGV5
IHByb3ZpZGUgYSBzaW1pbGFyIGZhY2lsaXR5IGFuZCBhdm9pZCB0aGUKPiA+ICsgKiBsaW1pdGF0
aW9uIG9mIHdyaXRpbmcgdG8gQ09XLgo+ID4gKyAqCj4gPiArICogTm90ZTogSWYgdGhpcyB0YWJs
ZSBpcyBtb2RpZmllZCwgYWxzbyB1cGRhdGUKPiA+ICsgKiBncnViLWNvcmUvZnMvYnRyZnMuYzo6
YnRyZnNfaGVhZCwgd2hpY2ggZGVmaW5lcyB0aGUgbGF5b3V0IGluIHRoZSBCdHJmcwo+ID4gKyAq
IGhlYWRlciBhbmQgZXhwb3J0cyBHUlVCX0VOVl9CVFJGU19PRkZTRVQsIHNvIHRoYXQgYm90aCBz
dGF5IGNvbnNpc3RlbnQuCj4gPiArICovCj4gPiArc3RhdGljIGZzX2VudmJsa19zcGVjX3QgZnNf
ZW52YmxrX3NwZWNbXSA9IHsKPiA+ICsgIHsgImJ0cmZzIiwgR1JVQl9FTlZfQlRSRlNfT0ZGU0VU
LCBHUlVCX0RJU0tfU0VDVE9SX1NJWkUgfSwKPgo+IEFnYWluLCB0aGlzIGNoYW5nZSBkb2VzIG5v
dCBiZWxvbmcgdG8gdGhpcyBwYXRjaC4gSXQgc2hvdWxkIGJlIG1lcmdlZAo+IHdpdGggcGF0Y2gg
IzMuIFRoZW4gdGhlbiBwYXRjaCAjMyBzaG91bGQgYmUgbW92ZWQgYmVoaW5kIHBhdGNoICM5Lgo+
Cj4gT3RoZXJ3aXNlIHBhdGNoIExHVE0uLi4KCllvdSBjYW4gYWRkIG15IFJCIHRvIGFsbCBwYXRj
aGVzIGV4Y2VwdCAjMyBhbmQgdGhpcyBvbmUuLi4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1
Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dy
dWItZGV2ZWwK
