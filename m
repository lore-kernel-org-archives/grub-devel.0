Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id ED1FDC0015E
	for <grub-devel@archiver.kernel.org>; Sat, 12 Aug 2023 18:05:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qUsyX-0000CZ-Gt; Sat, 12 Aug 2023 14:04:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1qUsyT-0000CC-Dl
 for grub-devel@gnu.org; Sat, 12 Aug 2023 14:04:30 -0400
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1qUsyQ-0005oK-VN
 for grub-devel@gnu.org; Sat, 12 Aug 2023 14:04:29 -0400
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.95) with esmtps (TLS1.3)
 tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1qUsy5-003L5F-At; Sat, 12 Aug 2023 20:04:05 +0200
Received: from p5b13a393.dip0.t-ipconnect.de ([91.19.163.147]
 helo=[192.168.178.81]) by inpost2.zedat.fu-berlin.de (Exim 4.95)
 with esmtpsa (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1qUsy5-003MXI-3Z; Sat, 12 Aug 2023 20:04:05 +0200
Message-ID: <289a65b30aa855ab3131d186149063391248ed0a.camel@physik.fu-berlin.de>
Subject: Re: [PATCH v9 02/11] Unify GUID types
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
To: The development of GNU GRUB <grub-devel@gnu.org>, Oliver Steffen
 <osteffen@redhat.com>
Cc: Gerd Hoffmann <kraxel@redhat.com>, Pedro Miguel Justo
 <pmsjt@texair.net>,  Frank Scheiner <frank.scheiner@web.de>,
 phcoder@gmail.com
Date: Sat, 12 Aug 2023 20:04:04 +0200
In-Reply-To: <20230811153125.zaqel24evn2n7uez@tomti.i.net-space.pl>
References: <20230526113552.555635-1-osteffen@redhat.com>
 <20230526113552.555635-3-osteffen@redhat.com>
 <85b914645481aaa4f2aa7a57a1d62468ee53d667.camel@physik.fu-berlin.de>
 <CA+bRGFoULdFycPnkWOJ_Ye=dJ8stHEfgy0wtiBzZ0GMohKccLA@mail.gmail.com>
 <20230811153125.zaqel24evn2n7uez@tomti.i.net-space.pl>
User-Agent: Evolution 3.48.4 
MIME-Version: 1.0
X-Original-Sender: glaubitz@physik.fu-berlin.de
X-Originating-IP: 91.19.163.147
X-ZEDAT-Hint: PO
Received-SPF: pass client-ip=130.133.4.66;
 envelope-from=glaubitz@zedat.fu-berlin.de; helo=outpost1.zedat.fu-berlin.de
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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

SGkgRGFuaWVsIQoKT24gRnJpLCAyMDIzLTA4LTExIGF0IDE3OjMxICswMjAwLCBEYW5pZWwgS2lw
ZXIgd3JvdGU6Cj4gT24gRnJpLCBBdWcgMTEsIDIwMjMgYXQgMDQ6MTA6MTRBTSAtMDcwMCwgT2xp
dmVyIFN0ZWZmZW4gd3JvdGU6Cj4gPiBRdW90aW5nIEpvaG4gUGF1bCBBZHJpYW4gR2xhdWJpdHog
KDIwMjMtMDgtMTEgMTA6MzI6MTcpCj4gPiA+IEhpIE9saXZlciEKPiA+ID4gCj4gPiA+IE9uIEZy
aSwgMjAyMy0wNS0yNiBhdCAxMzozNSArMDIwMCwgT2xpdmVyIFN0ZWZmZW4gd3JvdGU6Cj4gPiA+
ID4gVGhlcmUgYXJlIDMgaW1wbGVtZW50YXRpb25zIG9mIGEgR1VJRCBpbiBHcnViLiBSZXBsYWNl
IHRoZW0gd2l0aCBhCj4gPiA+ID4gY29tbW9uIG9uZSwgcGxhY2VkIGluIHR5cGVzLmguCj4gPiA+
ID4gCj4gPiA+ID4gSXQgdXNlcyB0aGUgInBhY2tlZCIgZmxhdm9yIG9mIHRoZSBHVUlEIHN0cnVj
dHMsIHRoZSBhbGlnbm1lbnQgYXR0cmlidXRlCj4gPiA+ID4gaXMgZHJvcHBlZCwgc2luY2UgaXQg
aXMgbm90IHJlcXVpcmVkLgo+ID4gPiA+IAo+ID4gPiA+IFNpZ25lZC1vZmYtYnk6IE9saXZlciBT
dGVmZmVuIDxvc3RlZmZlbkByZWRoYXQuY29tPgo+ID4gPiA+IFJldmlld2VkLWJ5OiBEYW5pZWwg
S2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgo+IAo+IFsuLi5dCj4gCj4gPiA+IEFjY29y
ZGluZyB0byBbMV0sIHRoaXMgY2hhbmdlIGJyb2tlIEdSVUIgb24gaWE2NDoKPiA+ID4gCj4gPiA+
IFdlbGNvbWUgdG8gR1JVQiEKPiA+ID4gCj4gPiA+IDcgMCAweDAwMDA2QiAweDAwMDAwMDAwMDAw
MDAwMUUgdW5leHBlY3RlZCB0cmFwCj4gPiA+IDcgMCAweDAwMDA2NiAweDAwMDAwMDAwMDAwMDAw
MUUgdHJhcCB0YWtlbiwgbnVtYmVyIGluIGV4dCBQRQo+ID4gPiA3IDAgMHgwMDAwM0MgMHgwMDAw
MDAwMDAwMDA1QTAwIHRyYXAgdGFrZW4sIG9mZnNldCBpbiBleHQgUEUKPiA+ID4gCj4gPiA+IEkg
YXNzdW1lIHRoaXMgaXMgYmVjYXVzZSBvZiB0aGUgc3RyaWN0IGFsaWdubWVudCByZXF1aXJlbWVu
dHMgb24gaWE2NC4KPiA+ID4gCj4gPiA+IENvdWxkIHlvdSBoYXZlIGEgbG9vaz8KPiA+IAo+ID4g
SSBhbSB2ZXJ5IHNvcnJ5IGZvciB0aGlzIG1pc3Rha2UuCj4gPiBNeSBnb2FsIHdhcyB0byB1bmlm
eSB0aGUgdHdvIEdVSUQgdHlwZXMgd2UgaGFkIGluIGdydWIgYnV0IEkgbWlzc2VkIHRoZQo+ID4g
ZmFjdCB0aGF0IGluIG15ICJzb2x1dGlvbiIgdGhlIGFsaWdubWVudHMgYXJlIG5vdCBjb3JyZWN0
IGluIGFsbCBjYXNlcy4KPiA+IAo+ID4gVGhlIHF1aWNrZXN0IHdheSBvdXQgY291bGQgYmUgdG8g
cmV2ZXJ0IHRoZSBHVUlEIHVuaWZpY2F0aW9uIGFuZCBwcmludGYKPiA+IGZvcm1hdCBzcGVjaWZp
ZXIgY29tbWl0czoKPiA+IAo+ID4gNmFkMTE2ZTVmIGd1aWQ6IE1ha2UgdXNlIG9mIEdVSUQgcHJp
bnRmIGZvcm1hdCBzcGVjaWZpZXIKPiA+IGY4MmRiZjJiZCBrZXJuL21pc2M6IEFkZCBhIGZvcm1h
dCBzcGVjaWZpZXIgR1VJRHMKPiA+IDA2ZWRkNDBkYiBndWlkOiBVbmlmeSBHVUlEIHR5cGVzCj4g
PiAKPiA+IEFuZCB1c2UgdGhlIGV4cGxpY2l0LCBsb25nLXdpbmRlZCBmb3JtYXQgc3RyaW5nIGZv
ciBwcmludGluZyB0aGUgR1VJRAo+ID4gaW4gdGhlIGJsaSBtb2R1bGUgaW5zdGVhZCAoYWRkZWQg
aW4gdGhlIGNvbW1pdHMgZm9sbG93aW5nIHRob3NlKS4KPiA+IAo+ID4gSSBhbSBvcGVuIHRvIHN1
Z2dlc3Rpb25zIC8gY29tbWVudHMuCj4gCj4gQWRyaWFuLCBjb3VsZCB5b3UgY2hlY2sgd2hhdCB3
aWxsIGhhcHBlbiB3aGVuIHlvdSBhZGQgYWxpZ25tZW50IHRvIHRoZQo+IGdydWJfZ3VpZF90IGFz
IGl0IHdhcyBzdWdnZXN0ZWQgYnkgRnJhbmsgaGVyZSBbMl0/Cj4gCj4gUGVyc29uYWxseSBJIHdv
dWxkIGF2b2lkIGFkZGluZyBhbm90aGVyIEdVSUQgdHlwZSB3aXRoIGp1c3QgYWxpZ25tZW50Cj4g
cmVxdWlyZW1lbnQgYXMgdGhlIGRpZmZlcmVuY2UuIE1ha2luZyBvbmUgR1VJRCB0eXBlIHdpdGgg
YWx3YXlzIGVuZm9yY2VkCj4gYWxpZ25tZW50IHNob3VsZCBub3QgY29zdCB1cyBhIGxvdC4gT3Ig
d2UgY2FuIGVuZm9yY2UgYWxpZ25tZW50IG9uIEVGSQo+IHBsYXRmb3JtcyBvbmx5LgoKTXkgSXRh
bml1bSBoYXJkd2FyZSBpcyBub3QgYXZhaWxhYmxlIGZvciBib290bG9hZGVyIHRlc3RzIGF0IHRo
ZSBtb21lbnQsIHNvIEkgd291bGQKbGlrZSB0byBhc2sgUGVkcm8gTWlndWVsIEp1c3RvIG9yIEZy
YW5rIFNjaGVpbmVyIHRvIHRlc3QgdGhlIHByb3Bvc2VkIGZpeC4KClRoYW5rcywKQWRyaWFuCgot
LSAKIC4nJ2AuICBKb2huIFBhdWwgQWRyaWFuIEdsYXViaXR6CjogOicgOiAgRGViaWFuIERldmVs
b3BlcgpgLiBgJyAgIFBoeXNpY2lzdAogIGAtICAgIEdQRzogNjJGRiA4QTc1IDg0RTAgMjk1NiA5
NTQ2ICAwMDA2IDc0MjYgM0IzNyBGNUI1IEY5MTMKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
