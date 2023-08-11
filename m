Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CEAB0EB64DD
	for <grub-devel@archiver.kernel.org>; Fri, 11 Aug 2023 15:31:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qUU70-0005lV-VR; Fri, 11 Aug 2023 11:31:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qUU6z-0005je-DU
 for grub-devel@gnu.org; Fri, 11 Aug 2023 11:31:37 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qUU6w-0001xY-0o
 for grub-devel@gnu.org; Fri, 11 Aug 2023 11:31:37 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:44290 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2138242AbjHKPb0 (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 11 Aug 2023 17:31:26 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 11 Aug 2023 17:31:25 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Oliver Steffen <osteffen@redhat.com>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 Gerd Hoffmann <kraxel@redhat.com>, Pedro Miguel Justo <pmsjt@texair.net>,
 Frank Scheiner <frank.scheiner@web.de>, phcoder@gmail.com,
 grub-devel@gnu.org
Subject: Re: [PATCH v9 02/11] Unify GUID types
Message-ID: <20230811153125.zaqel24evn2n7uez@tomti.i.net-space.pl>
References: <20230526113552.555635-1-osteffen@redhat.com>
 <20230526113552.555635-3-osteffen@redhat.com>
 <85b914645481aaa4f2aa7a57a1d62468ee53d667.camel@physik.fu-berlin.de>
 <CA+bRGFoULdFycPnkWOJ_Ye=dJ8stHEfgy0wtiBzZ0GMohKccLA@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CA+bRGFoULdFycPnkWOJ_Ye=dJ8stHEfgy0wtiBzZ0GMohKccLA@mail.gmail.com>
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

T24gRnJpLCBBdWcgMTEsIDIwMjMgYXQgMDQ6MTA6MTRBTSAtMDcwMCwgT2xpdmVyIFN0ZWZmZW4g
d3JvdGU6Cj4gUXVvdGluZyBKb2huIFBhdWwgQWRyaWFuIEdsYXViaXR6ICgyMDIzLTA4LTExIDEw
OjMyOjE3KQo+ID4gSGkgT2xpdmVyIQo+ID4KPiA+IE9uIEZyaSwgMjAyMy0wNS0yNiBhdCAxMzoz
NSArMDIwMCwgT2xpdmVyIFN0ZWZmZW4gd3JvdGU6Cj4gPiA+IFRoZXJlIGFyZSAzIGltcGxlbWVu
dGF0aW9ucyBvZiBhIEdVSUQgaW4gR3J1Yi4gUmVwbGFjZSB0aGVtIHdpdGggYQo+ID4gPiBjb21t
b24gb25lLCBwbGFjZWQgaW4gdHlwZXMuaC4KPiA+ID4KPiA+ID4gSXQgdXNlcyB0aGUgInBhY2tl
ZCIgZmxhdm9yIG9mIHRoZSBHVUlEIHN0cnVjdHMsIHRoZSBhbGlnbm1lbnQgYXR0cmlidXRlCj4g
PiA+IGlzIGRyb3BwZWQsIHNpbmNlIGl0IGlzIG5vdCByZXF1aXJlZC4KPiA+ID4KPiA+ID4gU2ln
bmVkLW9mZi1ieTogT2xpdmVyIFN0ZWZmZW4gPG9zdGVmZmVuQHJlZGhhdC5jb20+Cj4gPiA+IFJl
dmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgoKWy4uLl0K
Cj4gPiBBY2NvcmRpbmcgdG8gWzFdLCB0aGlzIGNoYW5nZSBicm9rZSBHUlVCIG9uIGlhNjQ6Cj4g
Pgo+ID4gV2VsY29tZSB0byBHUlVCIQo+ID4KPiA+IDcgMCAweDAwMDA2QiAweDAwMDAwMDAwMDAw
MDAwMUUgdW5leHBlY3RlZCB0cmFwCj4gPiA3IDAgMHgwMDAwNjYgMHgwMDAwMDAwMDAwMDAwMDFF
IHRyYXAgdGFrZW4sIG51bWJlciBpbiBleHQgUEUKPiA+IDcgMCAweDAwMDAzQyAweDAwMDAwMDAw
MDAwMDVBMDAgdHJhcCB0YWtlbiwgb2Zmc2V0IGluIGV4dCBQRQo+ID4KPiA+IEkgYXNzdW1lIHRo
aXMgaXMgYmVjYXVzZSBvZiB0aGUgc3RyaWN0IGFsaWdubWVudCByZXF1aXJlbWVudHMgb24gaWE2
NC4KPiA+Cj4gPiBDb3VsZCB5b3UgaGF2ZSBhIGxvb2s/Cj4KPiBJIGFtIHZlcnkgc29ycnkgZm9y
IHRoaXMgbWlzdGFrZS4KPiBNeSBnb2FsIHdhcyB0byB1bmlmeSB0aGUgdHdvIEdVSUQgdHlwZXMg
d2UgaGFkIGluIGdydWIgYnV0IEkgbWlzc2VkIHRoZQo+IGZhY3QgdGhhdCBpbiBteSAic29sdXRp
b24iIHRoZSBhbGlnbm1lbnRzIGFyZSBub3QgY29ycmVjdCBpbiBhbGwgY2FzZXMuCj4KPiBUaGUg
cXVpY2tlc3Qgd2F5IG91dCBjb3VsZCBiZSB0byByZXZlcnQgdGhlIEdVSUQgdW5pZmljYXRpb24g
YW5kIHByaW50Zgo+IGZvcm1hdCBzcGVjaWZpZXIgY29tbWl0czoKPgo+IDZhZDExNmU1ZiBndWlk
OiBNYWtlIHVzZSBvZiBHVUlEIHByaW50ZiBmb3JtYXQgc3BlY2lmaWVyCj4gZjgyZGJmMmJkIGtl
cm4vbWlzYzogQWRkIGEgZm9ybWF0IHNwZWNpZmllciBHVUlEcwo+IDA2ZWRkNDBkYiBndWlkOiBV
bmlmeSBHVUlEIHR5cGVzCj4KPiBBbmQgdXNlIHRoZSBleHBsaWNpdCwgbG9uZy13aW5kZWQgZm9y
bWF0IHN0cmluZyBmb3IgcHJpbnRpbmcgdGhlIEdVSUQKPiBpbiB0aGUgYmxpIG1vZHVsZSBpbnN0
ZWFkIChhZGRlZCBpbiB0aGUgY29tbWl0cyBmb2xsb3dpbmcgdGhvc2UpLgo+Cj4gSSBhbSBvcGVu
IHRvIHN1Z2dlc3Rpb25zIC8gY29tbWVudHMuCgpBZHJpYW4sIGNvdWxkIHlvdSBjaGVjayB3aGF0
IHdpbGwgaGFwcGVuIHdoZW4geW91IGFkZCBhbGlnbm1lbnQgdG8gdGhlCmdydWJfZ3VpZF90IGFz
IGl0IHdhcyBzdWdnZXN0ZWQgYnkgRnJhbmsgaGVyZSBbMl0/CgpQZXJzb25hbGx5IEkgd291bGQg
YXZvaWQgYWRkaW5nIGFub3RoZXIgR1VJRCB0eXBlIHdpdGgganVzdCBhbGlnbm1lbnQKcmVxdWly
ZW1lbnQgYXMgdGhlIGRpZmZlcmVuY2UuIE1ha2luZyBvbmUgR1VJRCB0eXBlIHdpdGggYWx3YXlz
IGVuZm9yY2VkCmFsaWdubWVudCBzaG91bGQgbm90IGNvc3QgdXMgYSBsb3QuIE9yIHdlIGNhbiBl
bmZvcmNlIGFsaWdubWVudCBvbiBFRkkKcGxhdGZvcm1zIG9ubHkuCgpEYW5pZWwKCj4gPiA+IFsx
XSBodHRwczovL2xpc3RzLmdudS5vcmcvYXJjaGl2ZS9odG1sL2dydWItZGV2ZWwvMjAyMy0wOC9t
c2cwMDAxNi5odG1sCgpbMl0gaHR0cHM6Ly9saXN0cy5nbnUub3JnL2FyY2hpdmUvaHRtbC9ncnVi
LWRldmVsLzIwMjMtMDgvbXNnMDAwMjAuaHRtbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
