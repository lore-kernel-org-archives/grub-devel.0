Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A44D7C47422
	for <grub-devel@archiver.kernel.org>; Fri, 26 Jan 2024 17:50:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rTQLN-0007OB-2N; Fri, 26 Jan 2024 12:50:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rTQLK-0007Cr-FX
 for grub-devel@gnu.org; Fri, 26 Jan 2024 12:50:18 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rTQLI-0005Zl-Pn
 for grub-devel@gnu.org; Fri, 26 Jan 2024 12:50:18 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:54148 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1412771AbkAZRuK (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 26 Jan 2024 18:50:10 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 26 Jan 2024 18:50:08 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Nikolaos Chatzikonstantinou <nchatz314@gmail.com>
Cc: phcoder@gmail.com, Patrick Steinhardt <ps@pks.im>,
	grub-devel@gnu.org
Subject: Re: State of Argon2 support
Message-ID: <20240126175008.7nocafpri4ryrcnl@tomti.i.net-space.pl>
References: <CAAQmekeorYnAVfNrHrEVmZrmqpGix57=Zk+Vf5Oko5jm_OzuFg@mail.gmail.com>
 <ZYZXZ5QHcEoEGCKK@dj3ntoo> <ZZMXBae7ZDiHwcN6@framework>
 <CAAQmekcvJ-7N2_VNLDsCpydfO0NM=XdbgVk5NmnLka1npZUzxw@mail.gmail.com>
 <20240123165757.nkjtebueyyqks3b5@tomti.i.net-space.pl>
 <CAAQmekfskS-EbfN9oSapk3eqxVC4zn3DNW0bmzd4KSLCnFYOMg@mail.gmail.com>
 <CAAQmekf+BXHXpAgNaGKPNv2e1uyjizts0GzzGq-pxeH6a-hh+w@mail.gmail.com>
 <CAAQmekfLpgjhqphpW6mZ-YrS1qeAMBsz5oGRTHrDVvKPZEP_Qw@mail.gmail.com>
 <20240125181501.ucw4kxn6g4bx7y2l@tomti.i.net-space.pl>
 <CAAQmekcwvndw_4R19kwZ76agQp+48dweuYMSYos9B-rytw4==w@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAAQmekcwvndw_4R19kwZ76agQp+48dweuYMSYos9B-rytw4==w@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

T24gRnJpLCBKYW4gMjYsIDIwMjQgYXQgMDM6MTg6NTdBTSAtMDUwMCwgTmlrb2xhb3MgQ2hhdHpp
a29uc3RhbnRpbm91IHdyb3RlOgo+IE9uIFRodSwgSmFuIDI1LCAyMDI0IGF0IDE6MTXigK9QTSBE
YW5pZWwgS2lwZXIgPGRraXBlckBuZXQtc3BhY2UucGw+IHdyb3RlOgo+ID4KPiA+IEFkZGluZyBW
bGFkaW1pciB3aG8ga25vd3MgR1JVQiBoaXN0b3J5IGJldHRlciB0aGFuIEkuLi4KPiA+Cj4gPiBP
biBXZWQsIEphbiAyNCwgMjAyNCBhdCAwMToyMzo1NUFNIC0wNTAwLCBOaWtvbGFvcyBDaGF0emlr
b25zdGFudGlub3Ugd3JvdGU6Cj4gPgo+ID4gWy4uLl0KPiA+Cj4gPiA+IE15IGFwb2xvZ2llcyBm
b3IgdGhlIHJlcGVhdGVkIG1lc3NhZ2VzLCBidXQgSSBjYW1lIHVwIHdpdGgganVzdCBvbmUKPiA+
ID4gbW9yZSBxdWVzdGlvbiB0aGF0IEknbSBjdXJpb3VzIGFib3V0LiBUbyBzdW1tYXJpemUgbXkg
cXVlc3Rpb25zOgo+ID4gPgo+ID4gPiAxLiBXaGVyZSBpcyB0aGUgbGliZ2NyeXB0IGJ1bmRsZSBm
cm9tIGdydWIgZnJvbT8gSSB0aGluayBteQo+ID4gPiBpbnZlc3RpZ2F0aW9uIGhhcyBsZWQgbWUg
YXJvdW5kIHZlcnNpb24gMS43LjAgb2YgbGliZ2NyeXB0LCBidXQgaWYgSQo+ID4gPiBjYW4gZ2V0
IGEgcHJlY2lzZSBjb21taXQgb3IgdmVyc2lvbiwgdGhhdCB3b3VsZCBiZSB1c2VmdWwuCj4gPiA+
Cj4gPiA+IC4uLiBhbmQgbm93IHRvIG15IG5ldyBxdWVzdGlvbjoKPiA+Cj4gPiBWbGFkaW1pciwg
Y291bGQgeW91IGhlbHAgd2l0aCB0aGF0Pwo+ID4KPiA+ID4gMi4gV2hhdCBpcyB0aGUgcmVhc29u
IGxpYmdjcnlwdCBpcyBidW5kbGVkIGFzIG9wcG9zZWQgdG8gYSByZWd1bGFyIGRlcGVuZGVuY3k/
Cj4gPgo+ID4gSSBhbSBub3QgZW50aXJlbHkgc3VyZSBJIHVuZGVyc3RhbmQgdGhlIHF1ZXN0aW9u
LiBDb3VsZCB5b3UgZWxhYm9yYXRlPwo+Cj4gQnkgYnVuZGxpbmcsIEkgbWVhbiB0aGF0IHNvbWVv
bmUgY29waWVkIGxpYmdjcnlwdCBmaWxlcyBpbnRvIHRoZSBHUlVCIHByb2plY3QuCj4KPiBUbyBl
bGFib3JhdGUgZnVydGhlciwgcmVndWxhciBwcm9ncmFtcyAobm90IGxpa2UgR1JVQiB3aGljaCBp
cyBhCj4gYm9vdGxvYWRlcikgY2FuIGxpbmsgc3RhdGljYWxseSBvciBkeW5hbWljYWxseSB0byBs
aWJyYXJpZXM7IGJ1dCBhbHNvLAo+IHRoZXJlJ3MgYSB0aGlyZCBvcHRpb24sIHRvIGR1bXAgdGhl
IHNvdXJjZSBjb2RlIG9mIGEgbGlicmFyeSBkaXJlY3RseQo+IGludG8gdGhlIHNvdXJjZSB0cmVl
IG9mIHRoZSBwcm9qZWN0LiBUbyBteSB1bmRlcnN0YW5kaW5nIHRoaXMgdGhpcmQKPiBvcHRpb24g
KHdoaWNoIGlzIG5vdCByZWFsbHkgYSB0aGlyZCBsaW5rZXIgb3B0aW9uIGFzIGl0IGlzIG5vdCBy
ZWxhdGVkCj4gdG8gdGhlIGxpbmtlcikgaXMgY2hvc2VuIHdoZW4gdGhlIHByb2plY3QgbmVlZHMg
dG8gaW5jbHVkZSBpdHMgb3duCj4gcGF0Y2ggc2V0IHRvIHRoZSBsaWJyYXJ5LiBJIGFtIGN1cmlv
dXMgaWYgR1JVQiBoYXMgcGF0Y2hlZCBsaWJnY3J5cHQKPiBmb3Igc29tZSByZWFzb24sIGFuZCBp
cyB0aGF0IHdoeSBsaWJnY3J5cHQgaXMgYnVuZGxlZCB3aXRoIEdSVUI/CgpJIHRoaW5rIFZsYWRp
bWlyIGNvdWxkIHRlbGwgdXMgbW9yZSBoZXJlLi4uCgpBbnl3YXksIEkgdGhpbmsgd2Ugc2hvdWxk
IGF2b2lkIHBhdGNoaW5nIGxpYmdjcnlwdCwgb3IgYW55IGdpdmVuIGxpYnJhcnkKbWVyZ2VkIHdp
dGggR1JVQiBzb3VyY2UsIGFzIG11Y2ggYXMgcG9zc2libGUuCgpEYW5pZWwKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCg==
