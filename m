Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7F9C0D1D47D
	for <grub-devel@archiver.kernel.org>; Thu,  8 Jan 2026 15:50:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vdsGy-0005Qj-VK; Thu, 08 Jan 2026 10:50:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vdsGs-0005Dq-4H
 for grub-devel@gnu.org; Thu, 08 Jan 2026 10:49:59 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vdsGp-000631-Hh
 for grub-devel@gnu.org; Thu, 08 Jan 2026 10:49:56 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:43428 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2230092AbmAHPtu (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 8 Jan 2026 16:49:50 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 8 Jan 2026 16:49:47 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Avnish Chouhan <avnish@linux.ibm.com>
Cc: grub-devel@gnu.org, alec.r.brown@oracle.com
Subject: Re: [PATCH v2] ieee1275 : Add a check for invalid partition number
Message-ID: <20260108154947.j5n72gw4xcnnuvbo@tomti.i.net-space.pl>
References: <20251202125944.74874-1-avnish@linux.ibm.com>
 <20251220133447.2xfvrzfvujksmd6j@tomti.i.net-space.pl>
 <daa4fb792fd2d34a16b365cf46b94af5@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <daa4fb792fd2d34a16b365cf46b94af5@linux.ibm.com>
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

T24gRnJpLCBKYW4gMDIsIDIwMjYgYXQgMDc6MjA6MDZQTSArMDUzMCwgQXZuaXNoIENob3VoYW4g
d3JvdGU6Cj4gT24gMjAyNS0xMi0yMCAxOTowNCwgRGFuaWVsIEtpcGVyIHdyb3RlOgo+ID4gT24g
VHVlLCBEZWMgMDIsIDIwMjUgYXQgMDY6Mjk6NDRQTSArMDUzMCwgQXZuaXNoIENob3VoYW4gd3Jv
dGU6Cj4gPiA+IEFkZGluZyBhIGNoZWNrIGZvciBpbnZhbGlkIHBhcnRpdGlvbiBudW1iZXIuIGdy
dWJfc3RydG91bCgpIGNhbiBmYWlsCj4gPiA+IGluIHNldmVyYWwgc2NlbmFyaW9zIGxpa2UgaW52
YWxpZCBpbnB1dCwgb3ZlcmZsb3csIGV0YyB3aWxsIHJlc3VsdCBpbgo+ID4gPiBhbiBpbnZhbGlk
IHBhcnRpdGlvbiBudW1iZXIgd2hpY2ggY291bGQgbGVhZCB0byBhbiB1bmRlZmluZWQgYmVoYXZp
b3IuCj4gPiA+Cj4gPiA+IFNpZ25lZC1vZmYtYnk6IEF2bmlzaCBDaG91aGFuIDxhdm5pc2hAbGlu
dXguaWJtLmNvbT4KPiA+ID4gLS0tCj4gPiA+ICBncnViLWNvcmUva2Vybi9pZWVlMTI3NS9vcGVu
ZncuYyB8IDEzICsrKysrKysrKysrKy0KPiA+ID4gIDEgZmlsZSBjaGFuZ2VkLCAxMiBpbnNlcnRp
b25zKCspLCAxIGRlbGV0aW9uKC0pCj4gPiA+Cj4gPiA+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUv
a2Vybi9pZWVlMTI3NS9vcGVuZncuYwo+ID4gPiBiL2dydWItY29yZS9rZXJuL2llZWUxMjc1L29w
ZW5mdy5jCj4gPiA+IGluZGV4IDNiNDkyZGQuLmU4MmRjMzQgMTAwNjQ0Cj4gPiA+IC0tLSBhL2dy
dWItY29yZS9rZXJuL2llZWUxMjc1L29wZW5mdy5jCj4gPiA+ICsrKyBiL2dydWItY29yZS9rZXJu
L2llZWUxMjc1L29wZW5mdy5jCj4gPiA+IEBAIC01MTIsNyArNTEyLDE4IEBAIGdydWJfaWVlZTEy
NzVfZW5jb2RlX2Rldm5hbWUgKGNvbnN0IGNoYXIgKnBhdGgpCj4gPiA+ICAgICAgfQo+ID4gPiAg
ICBpZiAocGFydGl0aW9uICYmIHBhcnRpdGlvblswXSkKPiA+ID4gICAgICB7Cj4gPiA+IC0gICAg
ICB1bnNpZ25lZCBpbnQgcGFydG5vID0gZ3J1Yl9zdHJ0b3VsIChwYXJ0aXRpb24sIDAsIDApOwo+
ID4gPiArICAgICAgY2hhciAqZW5kcHRyOwo+ID4gPiArICAgICAgZ3J1Yl9lcnJubyA9IEdSVUJf
RVJSX05PTkU7Cj4gPgo+ID4gWW91IHNob3VsZCBkbyB0aGlzIHJlc2V0IGFmdGVyIGdydWJfc3Ry
dG91bCgpIGNhbGwuIFRoZSBjb21taXQgNTMzY2Q0ZDY4Cj4gPiAoYmxzdWtpOiBGaXggZ3J1Yl9l
cnJubyBsZWFrYWdlIGluIGJsc3VraV9pc19kZWZhdWx0X2VudHJ5KCkpIGV4cGxhaW5zCj4gPiB3
aHkuCj4KPiBIaSBEYW5pZWwsCj4gVGhhbmsgeW91IHNvIG11Y2ggZm9yIHJldmlld2luZyB0aGUg
cGF0Y2ghCgpZb3UgYXJlIHdlbGNvbWUhCgo+IFRoaXMgSSBoYXZlIGFkZGVkIHNvIHRoYXQgd2Un
bGwgbm90IGNhdGNoIGFueSBlYXJsaWVyIGVycm9ycy4KPiBJIHdpbGwgcmVzZXQgZ3J1Yl9lcnJu
byBhZnRlciB3ZSB2ZXJpZnkgdGhlIGdydWJfc3RydG91bCBhcyB5b3Ugc3VnZ2VzdGVkLgoKQ29v
bCEKCj4gPiA+ICsgICAgICB1bnNpZ25lZCBpbnQgcGFydG5vID0gZ3J1Yl9zdHJ0b3VsIChwYXJ0
aXRpb24sICZlbmRwdHIsIDApOwo+ID4KPiA+IERvIG5vdCBjYXN0IHJlc3VsdCBpbW1lZGlhdGVs
eSB0byBzaG9ydGVyIHR5cGUuIFlvdSBhcmUgbm90IGFibGUgdG8KPiA+IGRldGVjdCBvdmVyZmxv
dyB0aGVuLiBGaXJzdCBhc3NpZ24gcmVzdWx0IHRvIHR5cGUgc2l6ZSBlcXVhbCB0byB0eXBlCj4g
PiByZXR1cm5lZCBieSB0aGUgZ3J1Yl9zdHJ0b3VsKCkgZnVuY3Rpb24gYW5kIHRoZW4gY2hlY2sg
Zm9yIG92ZXJmbG93cwo+ID4gcHJvcGVybHkuCj4gPgo+Cj4gU3VyZS4gSSdsbCB1c2UgdW5zaWdu
ZWQgbG9uZyEKCkdyZWF0IQoKPiA+ID4gKyAgICAgIGlmIChncnViX2Vycm5vICE9IEdSVUJfRVJS
X05PTkUgfHwgKmVuZHB0ciAhPSAnXDAnKQo+ID4KPiA+IFRoaXMgY2hlY2sgaXMgbm90IHJlbGlh
YmxlLiBQbGVhc2UgdGFrZSBhIGxvb2sgYXQgdGhlIGNvbW1pdCBhYzhhMzdkZGEKPiA+IChuZXQv
aHR0cDogQWxsb3cgdXNlIG9mIG5vbi1zdGFuZGFyZCBUQ1AvSVAgcG9ydHMpLiBJdCBzaG93cyBo
b3cgaXQKPiA+IHNob3VsZCBiZSBkb25lIGNvcnJlY3RseS4gRXZlbiBpdCBpcyByZXZlcnRlZCBu
b3cuCj4gPgo+Cj4gVGhpcyBJIGhhdmUgYWRkZWQgYmFzZWQgb24gdGhlIEFsZWMncyBzdWdnZXN0
aW9uIGluIHYxLCBzYW1lIGFzIHlvdQo+IHN1Z2dlc3RlZC4gSSBoYXZlIHVzZWQgdGhlIHNhbWUg
Y2hlY2sgYXMgaW4gdGhlIGNvbW1pdCBhYzhhMzdkZGEsIGp1c3QKPiBza2lwcGluZyB0aGUgcmFu
Z2UgY2hlY2sgZHVlIHRvIHVzZSBvZiAiZ3J1Yl9lcnJubyAhPSBHUlVCX0VSUl9OT05FIgo+IGNv
bmRpdGlvbi4KPiBXb3VsZCB5b3UgbGlrZSBtZSB0byBhZGQgcmFuZ2UgY2hlY2sgaGVyZT8KClBs
ZWFzZSBjaGVjayByYW5nZSBhbmQgZHJvcCAiZ3J1Yl9lcnJubyAhPSBHUlVCX0VSUl9OT05FIiBj
aGVjay4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
