Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 68BCDC61D90
	for <grub-devel@archiver.kernel.org>; Tue, 21 Nov 2023 15:01:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r5SFA-0007Zb-Dx; Tue, 21 Nov 2023 10:00:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r5SF8-0007XE-KV
 for grub-devel@gnu.org; Tue, 21 Nov 2023 10:00:50 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r5SF6-0004gd-VI
 for grub-devel@gnu.org; Tue, 21 Nov 2023 10:00:50 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:44434 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S206971AbjKUPAo (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 21 Nov 2023 16:00:44 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 21 Nov 2023 16:00:35 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Oliver Steffen <osteffen@redhat.com>
Cc: grub-devel@gnu.org, debian-ia64@lists.debian.org,
 Daniel Axtens <dja@axtens.net>, Vladimir Serbinenko <phcoder@gmail.com>,
 Tobias Powalowski <tobias.powalowski@googlemail.com>,
 Frank Scheiner <frank.scheiner@web.de>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 Pedro Miguel Justo <pmsjt@texair.net>
Subject: Re: [PATCH v2 0/3] Bli: fix hidden module dependency
Message-ID: <20231121150035.z2edy5vamkwnwna2@tomti.i.net-space.pl>
References: <20231115200802.563564-1-osteffen@redhat.com>
 <20231116135017.2gr33mlvnp7naypg@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20231116135017.2gr33mlvnp7naypg@tomti.i.net-space.pl>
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

T24gVGh1LCBOb3YgMTYsIDIwMjMgYXQgMDI6NTA6MTdQTSArMDEwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IEFkZGluZyBhIGZldyBmb2xrcyB3aG8gY2FuIGJlIGludGVyZXN0ZWQgaW4gdGhpcyBw
YXRjaCBzZXQuLi4KPgo+IE9uIFdlZCwgTm92IDE1LCAyMDIzIGF0IDA5OjA3OjU5UE0gKzAxMDAs
IE9saXZlciBTdGVmZmVuIHdyb3RlOgo+ID4gVGhlIGJsaSBtb2R1bGUgaGFzIGEgaGlkZGVuL2lt
cGxpY2l0IGRlcGVuZGVuY3kgb24gdGhlIHBhcnRfZ3B0IG1vZHVsZS4KPiA+IFRoZSBwYXJ0X2dw
dCBtb2R1bGUgaGFzIHRvIGJlIGxvYWRlZCBiZWZvcmUgdGhlIGJsaSBtb2R1bGUuCj4gPiBUaGlz
IGRlcGVuZGVuY3kgaXMgbm90IHBpY2tlZCB1cCBhdXRvbWF0aWNhbGx5IGJ5IHRoZSBidWlsZCBz
eXN0ZW0KPiA+IGJlY2F1c2UgdGhlIGJsaSBtb2R1bGUgZG9lcyBub3QgdXNlIGFueSBmdW5jdGlv
biBvZiBwYXJ0X2dwdC4gSXQganVzdAo+ID4gZXhwZWN0cyBHcnViIHRvIGJlIGFibGUgdG8gcGFy
c2UgR1BUIGZvcm1hdHRlZCBkaXNrcy4KPgo+IFBsZWFzZSBiZSBtb3JlIGNvbnNpc3RlbnQgYW5k
IHVzZSBHUlVCIGluc3RlYWQgb2YgR3J1YiBvciBvdGhlciBmb3Jtcwo+IGV2ZXJ5d2hlcmUuCj4K
PiBBZGRpdGlvbmFsbHksIHdlIGFyZSBtaXNzaW5nIGV4dHJhX2RlcHMubHN0IGV4Y2VwdGlvbiBl
bnRyeSBpbiAuZ2l0aWdub3JlLgo+IENvdWxkIHlvdSBhZGQgaXQ/Cj4KPiA+IFRoaXMgc2VyaWVz
IGludHJvZHVjZXMgYSBtZWNoYW5pc20gdGhhdCBhbGxvd3Mgc3BlY2lmeWluZyBtb2R1bGUKPiA+
IGRlcGVuZGVuY2llcyBleHBsaWNpdGx5IGluIGEgbmV3IGZpbGUgY2FsbGVkIGV4dHJhX2RlcHMu
bHN0Lgo+ID4KPiA+IEFuIGV4cGxpY2l0IGRlcGVuZGVuY3kgaXMgdGhlbiBhZGRlZCBmb3IgdGhl
IGJsaSBtb2R1bGUgb24gdGhlIHBhcnRfZ3B0Cj4gPiBtb2R1bGUgYW5kIHRoZSBkb2N1bWVudGF0
aW9uIGlzIGltcHJvdmVkLgo+ID4KPiA+IENoYW5nZXMgc2luY2UgdjEgWzFdOgo+ID4gLSByZW5h
bWUgZXhwbGljaXRfZGVwZW5kZW5jaWVzLmxzdCAtPiBleHRyYV9kZXBzLmxzdAo+ID4gLSBleHBs
YWluIHdoYXQgYmxpIGRvZXMvd2h5IGl0IG5lZWRzIHBhcnRfZ3B0IGluIHRoZSBjb21taXQgbWVz
c2FnZQo+ID4gLSBhbmQgaW4gdGhlIG1vZHVsZSBkb2N1bWVudGF0aW9uIGFzIHdlbGwuCj4gPgo+
ID4gWzFdIGh0dHBzOi8vbWFpbC5nbnUub3JnL2FyY2hpdmUvaHRtbC9ncnViLWRldmVsLzIwMjMt
MTEvbXNnMDAwNzcuaHRtbAo+ID4KPiA+IE9saXZlciBTdGVmZmVuICgzKToKPiA+ICAgQWxsb3cg
ZXhwbGljaXQgbW9kdWxlIGRlcGVuZGVuY2llcwo+ID4gICBibGk6IEFkZCBleHBsaWNpdCBkZXBl
bmRlbmN5IG9uIHRoZSBwYXJ0X2dwdCBtb2R1bGUKPiA+ICAgYmxpOiBJbXByb3ZlIGRvY3VtZW50
YXRpb24KPgo+IE90aGVyd2lzZSBwYXRjaCBzZXQgTEdUTS4uLgo+Cj4gQSBmZXcgZGF5cyBhZ28g
VmxhZGltaXIgcHVzaGVkIGZpeGVzIGZvciBHVUlEIHR5cGVzLiBJIGhvcGUgdG9nZXRoZXIKPiB3
aXRoIHRoaXMgcGF0Y2ggc2V0IGFsbCBrbm93biB4ODZfNjQsIGFhcmNoNjQgYW5kIElBLTY0IEVG
SSBpc3N1ZXMgYXJlCj4gZml4ZWQuIFNvLCBmb2xrcywgaW4gcGFydGljdWxhciBUb2JpYXMsIHBs
ZWFzZSB0ZXN0IHRoZSBsYXRlc3QgR1JVQgo+IHVwc3RyZWFtIG1hc3RlciBicmFuY2ggd2l0aCB0
aGVzZSBwYXRjaGVzIG9uIHRvcC4gRXZlbiBpZiB0aGV5IHJlcXVpcmUKPiBzb21lIG1pbm9yIHBv
bGlzaGluZy4gV2hlbiBldmVyeXRoaW5nIGlzIE9LIHdlIGNhbiBhc3N1bWUgYXQgbGVhc3QgdGhp
cwo+IHJlbGVhc2Ugcm9hZGJsb2NrIGhhcyBiZWVuIGxpZnRlZC4uLgoKVG9iaWFzIGFuZCBvdGhl
ciBmb2xrcywgcGluZz8gSSB3b3VsZCByZWFsbHkgbG92ZSB0byBoZWFyIHNvbWV0aGluZyBmcm9t
CnlvdSBzb29uLi4uCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
