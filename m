Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6EA4AC83F38
	for <grub-devel@archiver.kernel.org>; Thu, 31 Aug 2023 17:52:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qblqB-00039D-H5; Thu, 31 Aug 2023 13:52:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qblq9-00038r-My
 for grub-devel@gnu.org; Thu, 31 Aug 2023 13:52:21 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qblq7-0004CW-Jl
 for grub-devel@gnu.org; Thu, 31 Aug 2023 13:52:21 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:46732 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2190589AbjHaRwP (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 31 Aug 2023 19:52:15 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 31 Aug 2023 19:52:14 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Vitaly Kuzmichev <vitaly.kuzmichev@rtsoft.de>
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>,
 "development@efficientek.com" <development@efficientek.com>
Subject: Re: [PATCH v5 04/16] include/grub/misc.h: Fix edge case in
 grub_uuidcasecmp()
Message-ID: <20230831175214.at7lpyn3pox3azz5@tomti.i.net-space.pl>
References: <20230822213924.183321-1-vitaly.kuzmichev@rtsoft.de>
 <20230822213924.183321-5-vitaly.kuzmichev@rtsoft.de>
 <20230831170927.y4ov5v472kpjpo2q@tomti.i.net-space.pl>
 <523d3d31cc476529b5dea35bc9ca30202b6273c0.camel@rtsoft.de>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <523d3d31cc476529b5dea35bc9ca30202b6273c0.camel@rtsoft.de>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

T24gVGh1LCBBdWcgMzEsIDIwMjMgYXQgMDU6MzI6MTRQTSArMDAwMCwgVml0YWx5IEt1em1pY2hl
diB3cm90ZToKPiBIaSBEYW5pZWwsCj4KPiBPbiBUaHUsIDIwMjMtMDgtMzEgYXQgMTk6MDkgKzAy
MDAsIERhbmllbCBLaXBlciB3cm90ZToKPiA+IE9uIFR1ZSwgQXVnIDIyLCAyMDIzIGF0IDExOjM5
OjEyUE0gKzAyMDAsIFZpdGFseSBLdXptaWNoZXYgd3JvdGU6Cj4gPiA+IEZpeCBjb21wYXJpc29u
IG9mIHR3byBpZGVudGljYWwgVVVJRCBzdHJpbmdzIGVuZGluZyB3aXRoIGRhc2ggJy0nLgo+ID4g
Pgo+ID4gPiBJbiB0aGlzIGNhc2UgZ3J1Yl91dWlkY2FzZWNtcCgpIHBhc3NlcyB0aHJvdWdoIHRo
ZSBudWxsIHRlcm1pbmF0b3JzCj4gPiA+IGFuZCBhY3R1YWwgcmVzdWx0IGRlcGVuZHMgb24gd2hh
dGV2ZXIgZ2FyYmFnZSBmb2xsb3dzIHRoZW0uCj4gPiA+Cj4gPiA+IFNvIGJyZWFrIGltbWVkaWF0
ZWx5IHdoZW4gaXQgcmVhY2hlcyB0aGUgZW5kIGluIGFueSBvZiB0aGUgc3RyaW5ncwo+ID4gPiBh
ZnRlciBhIGRhc2ggY2hhcmFjdGVyICctJy4KPiA+ID4KPiA+ID4gU2lnbmVkLW9mZi1ieTogVml0
YWx5IEt1em1pY2hldiA8dml0YWx5Lmt1em1pY2hldkBydHNvZnQuZGU+Cj4gPiA+IC0tLQo+ID4g
PiDCoGluY2x1ZGUvZ3J1Yi9taXNjLmggfCAzICsrLQo+ID4gPiDCoDEgZmlsZSBjaGFuZ2VkLCAy
IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKPiA+ID4KPiA+ID4gZGlmZiAtLWdpdCBhL2lu
Y2x1ZGUvZ3J1Yi9taXNjLmggYi9pbmNsdWRlL2dydWIvbWlzYy5oCj4gPiA+IGluZGV4IDFiMzVh
MTY3Zi4uMTJmYWRlNWRlIDEwMDY0NAo+ID4gPiAtLS0gYS9pbmNsdWRlL2dydWIvbWlzYy5oCj4g
PiA+ICsrKyBiL2luY2x1ZGUvZ3J1Yi9taXNjLmgKPiA+ID4gQEAgLTI2NCw3ICsyNjQsOCBAQCBn
cnViX3V1aWRjYXNlY21wIChjb25zdCBjaGFyICp1dWlkMSwgY29uc3QgY2hhcgo+ID4gPiAqdXVp
ZDIsIGdydWJfc2l6ZV90IG4pCj4gPiA+IMKgwqDCoMKgwqDCoCB3aGlsZSAoJy0nID09ICp1dWlk
MikKPiA+ID4gwqDCoMKgwqDCoMKgwqDCoCArK3V1aWQyOwo+ID4gPgo+ID4gPiAtwqDCoMKgwqDC
oCBpZiAoZ3J1Yl90b2xvd2VyICgoZ3J1Yl91aW50OF90KSAqdXVpZDEpICE9IGdydWJfdG9sb3dl
cgo+ID4gPiAoKGdydWJfdWludDhfdCkgKnV1aWQyKSkKPiA+ID4gK8KgwqDCoMKgwqAgaWYgKCEq
dXVpZDEgfHwgISp1dWlkMiB8fAo+ID4KPiA+IEkgcHJlZmVyCj4gPgo+ID4gwqAgaWYgKCp1dWlk
MSAhPSAnXDAnIHx8ICp1dWlkMiAhPSAnXDAnIHx8IC4uLgo+ID4KPiA+IC4uLiBpZiBpdCBpcyB3
aGF0IHlvdSBtZWFudC4uLgo+Cj4gVGhhbmsgeW91IGZvciByZXZpZXcuCj4KPiBBY3R1YWxseSwg
SSBtZWFudCBlcXVhbGl0eSB0byBudWxsIHRlcm1pbmF0b3I6Cj4gICBpZiAoKnV1aWQxID09ICdc
MCcgfHwgKnV1aWQyID09ICdcMCcgfHwgLi4uCj4KPiBJdCBzaG91bGQgZXhpdCB0aGUgbG9vcCB3
aGVuIGl0IGZpbmRzIG9uZS4KCk5haCwgcmlnaHQuIEkgaW52ZXJ0ZWQgdGhlIGNvbmRpdGlvbnMu
IFNvcnJ5Li4uCgo+IEluIHRoZSBzYW1lIGZ1bmN0aW9uIHdlIGhhdmUgYWxzbyBhIGxvb3Agd2l0
aCBzaW1pbGFyIGNvbmRpdGlvbiB3aXRob3V0Cj4gY29tcGFyaXNvbiBvcGVyYXRvciBhcyB3ZWxs
Ogo+Cj4gICB3aGlsZSAoKnV1aWQxICYmICp1dWlkMiAmJiAtLW4pCj4KPiBBbmQgYWxzbzoKPiAg
IHdoaWxlICgnLScgPT0gKnV1aWQyKQo+Cj4gSWYgSSBjaGFuZ2UgbXkgJ2lmJyB0byB0aGUgdmFy
aWFudCB0aGF0IHlvdSBzdWdnZXN0LCB0aGlzIHdvdWxkIGJlIGEKPiBtaXggb2YgdGhyZWUgZGlm
ZmVyZW50IGNvZGluZyBzdHlsZXMgaW4gdGhlIHNhbWUgZnVuY3Rpb24uCj4KPiBTaG91bGQgSSBm
aXggdGhlbSBhbGwgdG8gbWF0Y2ggeW91ciB0YXN0ZT8KCklmIHlvdSBjb3VsZCBkbyB0aGF0IGl0
IHdvdWxkIGJlIG1vcmUgdGhhbiBwZXJmZWN0LiBPZiBjb3Vyc2UgaW4Kc2VwYXJhdGUgcGF0Y2gu
Li4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
