Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F27D9C47422
	for <grub-devel@archiver.kernel.org>; Fri, 26 Jan 2024 18:00:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rTQVE-00034n-4c; Fri, 26 Jan 2024 13:00:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rTQV9-00031z-BU
 for grub-devel@gnu.org; Fri, 26 Jan 2024 13:00:27 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rTQV7-0008Lj-6z
 for grub-devel@gnu.org; Fri, 26 Jan 2024 13:00:27 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:54212 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2212126AbkAZSAV (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 26 Jan 2024 19:00:21 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 26 Jan 2024 19:00:20 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Patrick Steinhardt <ps@pks.im>
Cc: Nikolaos Chatzikonstantinou <nchatz314@gmail.com>,
 phcoder@gmail.com, grub-devel@gnu.org
Subject: Re: State of Argon2 support
Message-ID: <20240126180020.jftpfupm2tzhchqw@tomti.i.net-space.pl>
References: <ZYZXZ5QHcEoEGCKK@dj3ntoo> <ZZMXBae7ZDiHwcN6@framework>
 <CAAQmekcvJ-7N2_VNLDsCpydfO0NM=XdbgVk5NmnLka1npZUzxw@mail.gmail.com>
 <20240123165757.nkjtebueyyqks3b5@tomti.i.net-space.pl>
 <CAAQmekfskS-EbfN9oSapk3eqxVC4zn3DNW0bmzd4KSLCnFYOMg@mail.gmail.com>
 <CAAQmekf+BXHXpAgNaGKPNv2e1uyjizts0GzzGq-pxeH6a-hh+w@mail.gmail.com>
 <CAAQmekfLpgjhqphpW6mZ-YrS1qeAMBsz5oGRTHrDVvKPZEP_Qw@mail.gmail.com>
 <20240125181501.ucw4kxn6g4bx7y2l@tomti.i.net-space.pl>
 <CAAQmekcwvndw_4R19kwZ76agQp+48dweuYMSYos9B-rytw4==w@mail.gmail.com>
 <ZbOBieptvmaxL13p@tanuki>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ZbOBieptvmaxL13p@tanuki>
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

T24gRnJpLCBKYW4gMjYsIDIwMjQgYXQgMTA6NTU6MjFBTSArMDEwMCwgUGF0cmljayBTdGVpbmhh
cmR0IHdyb3RlOgo+IE9uIEZyaSwgSmFuIDI2LCAyMDI0IGF0IDAzOjE4OjU3QU0gLTA1MDAsIE5p
a29sYW9zIENoYXR6aWtvbnN0YW50aW5vdSB3cm90ZToKPiA+IE9uIFRodSwgSmFuIDI1LCAyMDI0
IGF0IDE6MTXigK9QTSBEYW5pZWwgS2lwZXIgPGRraXBlckBuZXQtc3BhY2UucGw+IHdyb3RlOgo+
ID4gPgo+ID4gPiBBZGRpbmcgVmxhZGltaXIgd2hvIGtub3dzIEdSVUIgaGlzdG9yeSBiZXR0ZXIg
dGhhbiBJLi4uCj4gPiA+Cj4gPiA+IE9uIFdlZCwgSmFuIDI0LCAyMDI0IGF0IDAxOjIzOjU1QU0g
LTA1MDAsIE5pa29sYW9zIENoYXR6aWtvbnN0YW50aW5vdSB3cm90ZToKPiA+ID4KPiA+ID4gWy4u
Ll0KPiA+ID4KPiA+ID4gPiBNeSBhcG9sb2dpZXMgZm9yIHRoZSByZXBlYXRlZCBtZXNzYWdlcywg
YnV0IEkgY2FtZSB1cCB3aXRoIGp1c3Qgb25lCj4gPiA+ID4gbW9yZSBxdWVzdGlvbiB0aGF0IEkn
bSBjdXJpb3VzIGFib3V0LiBUbyBzdW1tYXJpemUgbXkgcXVlc3Rpb25zOgo+ID4gPiA+Cj4gPiA+
ID4gMS4gV2hlcmUgaXMgdGhlIGxpYmdjcnlwdCBidW5kbGUgZnJvbSBncnViIGZyb20/IEkgdGhp
bmsgbXkKPiA+ID4gPiBpbnZlc3RpZ2F0aW9uIGhhcyBsZWQgbWUgYXJvdW5kIHZlcnNpb24gMS43
LjAgb2YgbGliZ2NyeXB0LCBidXQgaWYgSQo+ID4gPiA+IGNhbiBnZXQgYSBwcmVjaXNlIGNvbW1p
dCBvciB2ZXJzaW9uLCB0aGF0IHdvdWxkIGJlIHVzZWZ1bC4KPiA+ID4gPgo+ID4gPiA+IC4uLiBh
bmQgbm93IHRvIG15IG5ldyBxdWVzdGlvbjoKPiA+ID4KPiA+ID4gVmxhZGltaXIsIGNvdWxkIHlv
dSBoZWxwIHdpdGggdGhhdD8KPiA+ID4KPiA+ID4gPiAyLiBXaGF0IGlzIHRoZSByZWFzb24gbGli
Z2NyeXB0IGlzIGJ1bmRsZWQgYXMgb3Bwb3NlZCB0byBhIHJlZ3VsYXIgZGVwZW5kZW5jeT8KPiA+
ID4KPiA+ID4gSSBhbSBub3QgZW50aXJlbHkgc3VyZSBJIHVuZGVyc3RhbmQgdGhlIHF1ZXN0aW9u
LiBDb3VsZCB5b3UgZWxhYm9yYXRlPwo+ID4KPiA+IEJ5IGJ1bmRsaW5nLCBJIG1lYW4gdGhhdCBz
b21lb25lIGNvcGllZCBsaWJnY3J5cHQgZmlsZXMgaW50byB0aGUgR1JVQiBwcm9qZWN0Lgo+ID4K
PiA+IFRvIGVsYWJvcmF0ZSBmdXJ0aGVyLCByZWd1bGFyIHByb2dyYW1zIChub3QgbGlrZSBHUlVC
IHdoaWNoIGlzIGEKPiA+IGJvb3Rsb2FkZXIpIGNhbiBsaW5rIHN0YXRpY2FsbHkgb3IgZHluYW1p
Y2FsbHkgdG8gbGlicmFyaWVzOyBidXQgYWxzbywKPiA+IHRoZXJlJ3MgYSB0aGlyZCBvcHRpb24s
IHRvIGR1bXAgdGhlIHNvdXJjZSBjb2RlIG9mIGEgbGlicmFyeSBkaXJlY3RseQo+ID4gaW50byB0
aGUgc291cmNlIHRyZWUgb2YgdGhlIHByb2plY3QuIFRvIG15IHVuZGVyc3RhbmRpbmcgdGhpcyB0
aGlyZAo+ID4gb3B0aW9uICh3aGljaCBpcyBub3QgcmVhbGx5IGEgdGhpcmQgbGlua2VyIG9wdGlv
biBhcyBpdCBpcyBub3QgcmVsYXRlZAo+ID4gdG8gdGhlIGxpbmtlcikgaXMgY2hvc2VuIHdoZW4g
dGhlIHByb2plY3QgbmVlZHMgdG8gaW5jbHVkZSBpdHMgb3duCj4gPiBwYXRjaCBzZXQgdG8gdGhl
IGxpYnJhcnkuIEkgYW0gY3VyaW91cyBpZiBHUlVCIGhhcyBwYXRjaGVkIGxpYmdjcnlwdAo+ID4g
Zm9yIHNvbWUgcmVhc29uLCBhbmQgaXMgdGhhdCB3aHkgbGliZ2NyeXB0IGlzIGJ1bmRsZWQgd2l0
aCBHUlVCPwo+Cj4gWWVhaCwgdGhlIGxpYmdjcnlwdCB2ZXJzaW9uIGNhcnJpZWQgYnkgR1JVQiBp
cyBoZWF2aWx5IHBhdGNoZWQgc28gdGhhdAo+IGl0IGNvbXBpbGVzIHdpdGhpbiB0aGUgbm9uLWxp
YmMgZW52aXJvbm1lbnQgdGhhdCBHUlVCIHVzZXMuIFRoYXQgaXMgdGhlCj4gd2hvbGUgY3J1eCBv
ZiB0aGlzIHRvcGljIC0tIGlmIGxpYmdjcnlwdCB3YXMgc2ltcGx5IGEgdmFuaWxsYSB2ZXJzaW9u
Cj4gdGhlbiBpdCBzaG91bGRuJ3QgYmUgYWxsIHRoYXQgaGFyZCB0byB1cGRhdGUuCj4KPiBJIHRo
aW5rIGluIHRoZSBsb25nIHRlcm0gaXQgd291bGQgYmUgZ3JlYXQgaW5kZWVkIGlmIHdlIGNvdWxk
IHJlZnJhaW4KPiBmcm9tIHBhdGNoaW5nIGxpYmdjcnlwdCB0byB0aGUgd2lkZXN0IGV4dGVudCBw
b3NzaWJsZSBzbyB0aGF0IGZ1dHVyZQo+IHVwZGF0ZXMgYmVjb21lIGVhc2llci4gSSBndWVzcyB0
aGF0IHdvdWxkIHJlcXVpcmUgc29tZXRoaW5nIG9mIGEgInNoaW0iCj4gaGVhZGVyIHRoYXQgbWFr
ZXMgYXZhaWxhYmxlIGFsbCBvZiB0aGUgcHJlcmVxdWlzaXRlcyB0aGF0IGFyZSBjdXJyZW50bHkK
PiBtaXNzaW5nIGZvciBsaWJnY3J5cHQgdG8gY29tcGlsZS4KCkkgY29uY3VyISBIb3dldmVyLCBp
dCB3b3VsZCBiZSBuaWNlIHRvIGhhdmUgc2ltcGxlIG1lY2hhbmlzbSB3aGljaCBhbGxvdwp1cyB0
byBkaXNhYmxlIHVudXNlZCBmZWF0dXJlcy4gSSBhbSBub3Qgc3VyZSBpdCB3aWxsIGJlIHBvc3Np
YmxlIHdpdGhvdXQKcGF0Y2hpbmcgbGliZ2NyeXB0IGhlYXZpbHkuCgpEYW5pZWwKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGlu
ZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9s
aXN0aW5mby9ncnViLWRldmVsCg==
