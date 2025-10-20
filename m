Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 135CBCCD193
	for <grub-devel@archiver.kernel.org>; Mon, 20 Oct 2025 16:17:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vAsZ9-0001jx-DC; Mon, 20 Oct 2025 12:16:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vAsYx-0001jm-46
 for grub-devel@gnu.org; Mon, 20 Oct 2025 12:16:47 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vAsYv-0000WB-9A
 for grub-devel@gnu.org; Mon, 20 Oct 2025 12:16:46 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:33356 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S206651AblJTQQm (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 20 Oct 2025 18:16:42 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 20 Oct 2025 18:16:40 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Logan Gunthorpe <logang@deltatee.com>
Cc: grub-devel@gnu.org, Alex Burmashev <alexander.burmashev@oracle.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Nagy =?iso-8859-1?Q?Elem=E9r_K=E1roly?= <nagy.elemer.karoly@gmail.com>
Subject: Re: [PATCH 1/4] io: Implement zstdio decompression
Message-ID: <20251020161640.nhqslyfusji6pb3u@tomti.i.net-space.pl>
References: <20251014201421.5279-1-logang@deltatee.com>
 <20251014201421.5279-2-logang@deltatee.com>
 <20251015155238.4laavjqsfjsv2wmn@tomti.i.net-space.pl>
 <55422411-a611-49cb-9653-80348f6eea9c@deltatee.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <55422411-a611-49cb-9653-80348f6eea9c@deltatee.com>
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

T24gRnJpLCBPY3QgMTcsIDIwMjUgYXQgMDU6MjM6NDhQTSAtMDYwMCwgTG9nYW4gR3VudGhvcnBl
IHZpYSBHcnViLWRldmVsIHdyb3RlOgo+IEhpIERhbmllbCwKPgo+IE9uIDIwMjUtMTAtMTUgMDk6
NTIsIERhbmllbCBLaXBlciB3cm90ZToKPiA+IE9uIFR1ZSwgT2N0IDE0LCAyMDI1IGF0IDAyOjE0
OjE4UE0gLTA2MDAsIExvZ2FuIEd1bnRob3JwZSB2aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiA+PiAr
ICB3aGlsZSAobGVuID4gMCkKPiA+PiArICAgIHsKPiA+PiArICAgICAgenN0ZGlvLT5vdXRwdXQu
c2l6ZSA9IGZpbGUtPm9mZnNldCArIHJldCArIGxlbiAtIGN1cnJlbnRfb2Zmc2V0Owo+ID4KPiA+
IElzIHRoZXJlIGFueSBjaGFuY2UgZm9yIG92ZXJmbG93IGhlcmU/IElmIHllcyB0aGVuIHBsZWFz
ZSB1c2Ugc2FmZSBtYXRoCj4gPiBmcm9tIGluY2x1ZGUvZ3J1Yi9zYWZlbWF0aC5oLgo+Cj4gTXkg
cmVhZCBpcyB0aGF0IHVubGVzcyB3ZSBhcmUgZGVhbGluZyB3aXRoIGZpbGVzIGdyZWF0ZXIgdGhh
biB0aGUgdHdvCj4gb2Zmc2V0cyBhcmUgNjRiaXRzIGFuZCB1bmxpa2VseSB0byBldmVyIHNlZSBh
IGZpbGUgdGhhdCBkb2Vzbid0IGZpdC4KCkZpcnN0IG9mIGFsbCwgcGxlYXNlIHJlbWVtYmVyIHRo
YXQgdGhlIEdSVUIgY2FuIGJlIGNvbXBpbGVkIGZvciAzMi1iaXQKdGFyZ2V0cy4gU28sIHpzdGRp
by0+b3V0cHV0LnNpemUgY2FuIGJlIDMyLWJpdC4uLgoKPiBsZW4gaXMgZ29pbmcgdG8gYmUgdGhl
IHNpemUgb2YgYSBtZW1vcnkgYnVmZmVyIGFuZCByZXQgaXMgZ29pbmcgdG8gYmUKPiBsZXNzIHRo
YW4gb3IgZXF1YWwgdG8gcmV0LiBTbyBpdCBkb2Vzbid0IHNlZW0gbGlrZSBhbiBvdmVyZmxvdyBp
cyBwb3NzaWJsZS4KCkkgdGhpbmsgeW91IG1lYW50ICJsZXNzIHRoYW4gb3IgZXF1YWwgdG8gbGVu
Ii4uLgoKPiA+PiArCSAgZ3J1Yl9zaXplX3QgZGVsdGEgPSBuZXdfb2Zmc2V0IC0gKGZpbGUtPm9m
ZnNldCArIHJldCk7Cj4gPj4gKwkgIGdydWJfbWVtbW92ZSAoYnVmLCAoZ3J1Yl91aW50OF90ICop
IHpzdGRpby0+b3V0cHV0LmRzdCArCj4gPj4gKyAgICAgICAgICAgICAgICAgICAgICAgICh6c3Rk
aW8tPm91dHB1dC5wb3MgLSBkZWx0YSksCj4gPgo+ID4gU2FmZSBtYXRoPyBJbiBnZW5lcmFsIHBs
ZWFzZSBjaGVjayBhbGwgbWF0aCBpbiB0aGlzIHBhdGNoIGFuZCB1c2Ugc2FmZQo+ID4gbWF0aCBt
YWNyb3Mgd2hlcmUgbmVlZGVkLgo+Cj4gb3V0cHV0LnBvcyBtdXN0IGJlIGxlc3MgdGhhbiBvdXRz
aXplIHdoaWNoIGlzIGRlZmluZWQgYnkKPiBaU1REX0RTdHJlYW1PdXRTaXplICgpIGFuZCB3aWxs
IGJlIG11Y2ggbGVzcyB0aGFuIGV2ZW4gYSAzMmJpdCB0eXBlLgo+Cj4gZGVsdGEgaXMgYnkgZGVm
aW5pdGlvbiBsZXNzIHRoYW4gcG9zLgo+Cj4gKG5ld19vZmZzZXQgLSBmaWxlLT5vZmZzZXQpIG11
c3QgYmUgbGVzcyB0aGFuIGxlbi4KPgo+IFRoaXMgY29kZSBpcyB2ZXJ5IHNpbWlsYXIgdG8gY29k
ZSBpbiB4emlvLmMgYW5kIGRpZCBub3QgbmVlZCBhbnkgc2FmZQo+IG1hdGggZnVuY3Rpb25zLgoK
SUlSQyBpdCBwcmVkYXRlcyBzYWZlIG1hdGggYW5kIGl0IG1heSBub3QgYmUgKGZ1bGx5KSBjb3Jy
ZWN0Li4KCj4gUGxlYXNlIGxldCBtZSBrbm93IGlmIHlvdSBkaXNhZ3JlZSwgb3RoZXJ3aXNlIEkn
bGwgc2VuZCBhIG5ldyB2ZXJzaW9uCj4gbmV4dCB3ZWVrLgoKSSBhbSBub3Qgc2F5aW5nIEkgZGlz
YWdyZWUuIEkgcmF0aGVyIGhhdmUgc29tZSByZXNlcnZhdGlvbnMuIEhvd2V2ZXIsIGlmCnlvdSBj
b252aW5jZSBtZSBpdCBpcyBub3QgcG9zc2libGUgb3IgaXQgaXMgdmVyeSBkaWZmaWN1bHQgdG8g
YmxvdyB1cAp0aGlzIGNvZGUgdXNpbmcgbWFsZm9ybWVkIHpzdGQgYXJjaGl2ZXMgdGhhbiBJIGFt
IE9LIHdpdGggaXQuCgpEYW5pZWwKClBTIEkgYW0gZ29pbmcgdG8gY3V0IEdSVUIgMi4xNH5yYzEg
aW4gc2Vjb25kIGhhbGYgb2YgdGhlIHdlZWsuIFNvLCBpdAogICB3b3VsZCBiZSBuaWNlIHRvIGhh
dmUgdGhlc2UgcGF0Y2hlcyBiZWZvcmUgdGhhdC4uLgoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
