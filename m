Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0BE5D104891E
	for <grub-devel@archiver.kernel.org>; Fri, 27 Feb 2026 21:53:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vw5lj-0005c7-KG; Fri, 27 Feb 2026 16:53:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1vw5li-0005bn-2B
 for grub-devel@gnu.org; Fri, 27 Feb 2026 16:53:06 -0500
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1vw5lf-0002v1-E1
 for grub-devel@gnu.org; Fri, 27 Feb 2026 16:53:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=fu-berlin.de; s=fub01; h=MIME-Version:Content-Transfer-Encoding:
 Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:From:
 Reply-To:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:In-Reply-To:
 References; bh=aP2idLZJVSQGqeS6S1ltBtydF0wV0Mv7/g5V9G6bWSQ=; t=1772229183;
 x=1772833983; b=a92SaxBsJfg4+kngbxfeGCufH/gpney16HwisXW1CrfYFta2loaJ2mNeZM2nG
 qPWFf6mUaTqTnJHMPFswU5twRyZkj13+ve9KNgrbmGZDgWN0U/+882h+gRr2WHCZaTAC9bEbt6Qjo
 kK8WREsMsGGErYathJeZYoVmg9cXbjVcs+d9Jq6msZCKTbJSG5lDNY9h/s1ZeTPHff5WXyfnI9y5g
 vqGJwCZ4CQM59U1Pb/x5YSVoAi4rPgqEdZURHuVnSQfrOiln0v7oX3BTKAjH1j6vpcqUTXVNbtvWj
 szwwiSf1y1FMtI/c16GK6jqPiLRbzI9nRXIkS0DCssoRElctnw==;
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.99) with esmtps (TLS1.3)
 tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1vw5lb-00000002Y0F-3QL4; Fri, 27 Feb 2026 22:52:59 +0100
Received: from dynamic-092-224-175-197.92.224.pool.telefonica.de
 ([92.224.175.197] helo=suse-laptop.fritz.box)
 by inpost2.zedat.fu-berlin.de (Exim 4.99) with esmtpsa (TLS1.3)
 tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1vw5lb-00000000bey-2QjY; Fri, 27 Feb 2026 22:52:59 +0100
Message-ID: <76a3fc19cdc5111f4d0113a76265ad77d9d5f662.camel@physik.fu-berlin.de>
Subject: Re: [PATCH] powerpc_ieee1275: Excluding the PKS for grub-emu on
 32-bit PowerPC
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
To: The development of GNU GRUB <grub-devel@gnu.org>, Sudhakar Kuppusamy
 <sudhakar@linux.ibm.com>
Cc: daniel.kiper@oracle.com, sridharm@linux.ibm.com, ssrish@linux.ibm.com, 
 mlewando@redhat.com, phcoder@gmail.com, stefanb@linux.ibm.com
Date: Fri, 27 Feb 2026 22:52:58 +0100
In-Reply-To: <65d0850d95d712e9b144f325f5d520db52e49c85.camel@physik.fu-berlin.de>
References: <20260227134143.72746-1-sudhakar@linux.ibm.com>
 <65d0850d95d712e9b144f325f5d520db52e49c85.camel@physik.fu-berlin.de>
User-Agent: Evolution 3.58.3 
MIME-Version: 1.0
X-Original-Sender: glaubitz@physik.fu-berlin.de
X-Originating-IP: 92.224.175.197
X-ZEDAT-Hint: PO
Received-SPF: pass client-ip=130.133.4.66;
 envelope-from=glaubitz@zedat.fu-berlin.de; helo=outpost1.zedat.fu-berlin.de
X-Spam_score_int: -31
X-Spam_score: -3.2
X-Spam_bar: ---
X-Spam_report: (-3.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_MED=-2.3,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.706, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.401,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

SGkgU3VkaGFrYXIsCgpPbiBGcmksIDIwMjYtMDItMjcgYXQgMjI6MjkgKzAxMDAsIEpvaG4gUGF1
bCBBZHJpYW4gR2xhdWJpdHogd3JvdGU6Cj4gT24gRnJpLCAyMDI2LTAyLTI3IGF0IDE5OjExICsw
NTMwLCBTdWRoYWthciBLdXBwdXNhbXkgd3JvdGU6Cj4gPiBDb25maWd1cmluZyB0aGUgYnVpbGQg
d2l0aCAtLXdpdGgtcGxhdGZvcm09ZW11IGZhaWxzIG9uIDMyLWJpdCBQb3dlclBDIHdpdGg6Cj4g
PiAKPiA+IC91c3IvYmluL2xkOiBhcHBlbmRlZHNpZy5tb2R1bGU6IGluIGZ1bmN0aW9uIGBncnVi
X21vZF9pbml0JzoKPiA+IC9ob21lL2dsYXViaXR6L2dydWIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2Fw
cGVuZGVkc2lnL2FwcGVuZGVkc2lnLmM6MTYxNTooLnRleHQrMHgyYWI0KTogdW5kZWZpbmVkIHJl
ZmVyZW5jZSB0byBgZ3J1Yl9wa3NfZ2V0X2tleXN0b3JlJwo+ID4gL3Vzci9iaW4vbGQ6IGFwcGVu
ZGVkc2lnLm1vZHVsZTogaW4gZnVuY3Rpb24gYGNyZWF0ZV9kYnNfZnJvbV9wa3MnOgo+ID4gL2hv
bWUvZ2xhdWJpdHovZ3J1Yi9ncnViLWNvcmUvY29tbWFuZHMvYXBwZW5kZWRzaWcvYXBwZW5kZWRz
aWcuYzoxNDAwOigudGV4dCsweDJjM2MpOiB1bmRlZmluZWQgcmVmZXJlbmNlIHRvIGBncnViX3Br
c19mcmVlX2RhdGEnCj4gPiBjb2xsZWN0MjogZXJyb3I6IGxkIHJldHVybmVkIDEgZXhpdCBzdGF0
dXMKPiA+IAo+ID4gRml4aW5nIHRoaXMgYnkgZXhjbHVkaW5nIHRoZSBQbGF0Zm9ybSBLZXlzdG9y
ZSAoUEtTKSBmb3IgZ3J1Yi1lbXUgb24gMzItYml0IFBvd2VyUEMuCj4gPiAKPiA+IFJlcG9ydGVk
LWJ5OiBKb2huIFBhdWwgQWRyaWFuIEdsYXViaXR6IDxnbGF1Yml0ekBwaHlzaWsuZnUtYmVybGlu
LmRlPgo+ID4gU2lnbmVkLW9mZi1ieTogU3VkaGFrYXIgS3VwcHVzYW15IDxzdWRoYWthckBsaW51
eC5pYm0uY29tPgo+ID4gLS0tCj4gPiAgaW5jbHVkZS9ncnViL3Bvd2VycGMvaWVlZTEyNzUvcGxh
dGZvcm1fa2V5c3RvcmUuaCB8IDIgKy0KPiA+ICAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24o
KyksIDEgZGVsZXRpb24oLSkKPiA+IAo+ID4gZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9wb3dl
cnBjL2llZWUxMjc1L3BsYXRmb3JtX2tleXN0b3JlLmggYi9pbmNsdWRlL2dydWIvcG93ZXJwYy9p
ZWVlMTI3NS9wbGF0Zm9ybV9rZXlzdG9yZS5oCj4gPiBpbmRleCA5MzFhZGEyMjQuLjNiZmI1OTRh
MyAxMDA2NDQKPiA+IC0tLSBhL2luY2x1ZGUvZ3J1Yi9wb3dlcnBjL2llZWUxMjc1L3BsYXRmb3Jt
X2tleXN0b3JlLmgKPiA+ICsrKyBiL2luY2x1ZGUvZ3J1Yi9wb3dlcnBjL2llZWUxMjc1L3BsYXRm
b3JtX2tleXN0b3JlLmgKPiA+IEBAIC05Niw3ICs5Niw3IEBAIHN0cnVjdCBncnViX3Brcwo+ID4g
IH07Cj4gPiAgdHlwZWRlZiBzdHJ1Y3QgZ3J1Yl9wa3MgZ3J1Yl9wa3NfdDsKPiA+ICAKPiA+IC0j
aWYgZGVmaW5lZChfX3Bvd2VycGNfXykKPiA+ICsjaWYgZGVmaW5lZChfX3Bvd2VycGNfXykgJiYg
IShHUlVCX01BQ0hJTkVfRU1VKQo+ID4gIC8qIEluaXRpYWxpemF0aW9uIG9mIHRoZSBQbGF0Zm9y
bSBLZXlzdG9yZS4gKi8KPiA+ICBleHRlcm4gdm9pZAo+ID4gIGdydWJfcGtzX2tleXN0b3JlX2lu
aXQgKHZvaWQpOwo+IAo+IEkgY2FuIGNvbmZpcm0gdGhhdCB0aGlzIHBhdGNoIGZpeGVzIHRoZSBw
cm9ibGVtLCBzbzoKPiAKPiBUZXN0ZWQtYnk6IEpvaG4gUGF1bCBBZHJpYW4gR2xhdWJpdHogPGds
YXViaXR6QHBoeXNpay5mdS1iZXJsaW4uZGU+Cj4gCj4gSG93ZXZlciwgSSdtIHdvbmRlcmluZyB3
aGV0aGVyIHRoZSBjb21taXQgbWVzc2FnZSBpcyBjb3JyZWN0IGFzIF9fcG93ZXJwY19fCj4gaXMg
YWxzbyBkZWZpbmVkIG9uIDY0LWJpdCBQb3dlclBDOgo+IAo+IGdsYXViaXR6QHBlcm90dG86fiQg
ZWNobyB8IGdjYyAtRSAtZE0gLSB8Z3JlcCAtaSBwb3dlcnBjCj4gI2RlZmluZSBfX3Bvd2VycGNf
XyAxCj4gI2RlZmluZSBfX3Bvd2VycGM2NF9fIDEKPiBnbGF1Yml0ekBwZXJvdHRvOn4kCj4gCj4g
U2hvdWxkbid0IHRoZSBjb3JyZWN0IGNvbW1pdCBtZXNzYWdlIGJlOgo+IAo+IAlwb3dlcnBjX2ll
ZWUxMjc1OiBFeGNsdWRlIFBLUyBzdXBwb3J0IGZvciBncnViLWVtdSBvbiBQb3dlclBDCj4gCj4g
Pwo+IAo+IE9yIGFtIEkgbWlzc2luZyBzb21ldGhpbmcgaGVyZT8KCkkganVzdCB0cmllZCB0byBi
dWlsZCAtLXdpdGgtcGxhdGZvcm09aWVlZTEyNzUgd2hpY2ggZmFpbHM6CgpjYyAtREhBVkVfQ09O
RklHX0ggLUkuIC1JLi4vLi4vLi4vZ3J1Yi1jb3JlIC1JLi4gIC1Xbm8tdW51c2VkLWJ1dC1zZXQt
dmFyaWFibGUgLVdhbGwgLVcgIC1ER1JVQl9NQUNISU5FX0lFRUUxMjc1PTEgLURHUlVCX01BQ0hJ
TkU9UE9XRVJQQ19JRUVFMTI3NSAtbTMyIC1tYmlnLWVuZGlhbiAtbm9zdGRpbmMgLWlzeXN0ZW0K
L3Vzci9saWIvZ2NjL3Bvd2VycGMtbGludXgtZ251LzE1L2luY2x1ZGUgLUkuLi8uLi8uLi9pbmNs
dWRlIC1JLi4vaW5jbHVkZSAtREdSVUJfRklMRT1cImtlcm4vcmVzY3VlX3BhcnNlci5jXCIgLUku
IC1JLi4vLi4vLi4vZ3J1Yi1jb3JlIC1JLi4gLUkuLi8uLi8uLiAtSS4uLy4uLy4uL2luY2x1ZGUg
LUkuLi9pbmNsdWRlIC1JLi4vLi4vLi4vZ3J1Yi0KY29yZS9saWIvbGliZ2NyeXB0LWdydWIvc3Jj
LyAgIC1ER1JVQl9LRVJORUw9MSAgLURfRklMRV9PRkZTRVRfQklUUz02NCAtc3RkPWdudTk5IC1m
bm8tY29tbW9uIC1PcyAtbTMyIC1XYWxsIC1XIC1Xc2hhZG93IC1XcG9pbnRlci1hcml0aCAtV3Vu
ZGVmIC1XY2hhci1zdWJzY3JpcHRzIC1XY29tbWVudCAtV2RlcHJlY2F0ZWQtZGVjbGFyYXRpb25z
IC0KV2Rpc2FibGVkLW9wdGltaXphdGlvbiAtV2Rpdi1ieS16ZXJvIC1XZmxvYXQtZXF1YWwgLVdm
b3JtYXQtZXh0cmEtYXJncyAtV2Zvcm1hdC1zZWN1cml0eSAtV2Zvcm1hdC15MmsgLVdpbXBsaWNp
dCAtV2ltcGxpY2l0LWZ1bmN0aW9uLWRlY2xhcmF0aW9uIC1XaW1wbGljaXQtaW50IC1XbWFpbiAt
V21pc3NpbmctYnJhY2VzIC1XbWlzc2luZy0KZm9ybWF0LWF0dHJpYnV0ZSAtV211bHRpY2hhciAt
V3BhcmVudGhlc2VzIC1XcmV0dXJuLXR5cGUgLVdzZXF1ZW5jZS1wb2ludCAtV3NoYWRvdyAtV3Np
Z24tY29tcGFyZSAtV3N3aXRjaCAtV3RyaWdyYXBocyAtV3Vua25vd24tcHJhZ21hcyAtV3VudXNl
ZCAtV3VudXNlZC1mdW5jdGlvbiAtV3VudXNlZC1sYWJlbCAtV3VudXNlZC1wYXJhbWV0ZXIgLQpX
dW51c2VkLXZhbHVlICAtV3VudXNlZC12YXJpYWJsZSAtV3dyaXRlLXN0cmluZ3MgLVduZXN0ZWQt
ZXh0ZXJucyAtV3N0cmljdC1wcm90b3R5cGVzIC1nIC1XcmVkdW5kYW50LWRlY2xzIC1XbWlzc2lu
Zy1wcm90b3R5cGVzIC1XbWlzc2luZy1kZWNsYXJhdGlvbnMgLVdjYXN0LWFsaWduICAtV2V4dHJh
IC1XYXR0cmlidXRlcyAtV2VuZGlmLWxhYmVscwotV2luaXQtc2VsZiAtV2ludC10by1wb2ludGVy
LWNhc3QgLVdpbnZhbGlkLXBjaCAtV21pc3NpbmctZmllbGQtaW5pdGlhbGl6ZXJzIC1Xbm9ubnVs
bCAtV292ZXJmbG93IC1XdmxhIC1XcG9pbnRlci10by1pbnQtY2FzdCAtV3N0cmljdC1hbGlhc2lu
ZyAtV3ZhcmlhZGljLW1hY3JvcyAtV3ZvbGF0aWxlLXJlZ2lzdGVyLXZhciAtV3BvaW50ZXItc2ln
bgotV21pc3NpbmctaW5jbHVkZS1kaXJzIC1XbWlzc2luZy1wcm90b3R5cGVzIC1XbWlzc2luZy1k
ZWNsYXJhdGlvbnMgLVdmb3JtYXQ9MiAtbWJpZy1lbmRpYW4gLWZyZWctc3RydWN0LXJldHVybiAt
bXNvZnQtZmxvYXQgLWZuby1vbWl0LWZyYW1lLXBvaW50ZXIgLWZuby1kd2FyZjItY2ZpLWFzbSAt
Zm5vLWFzeW5jaHJvbm91cy11bndpbmQtdGFibGVzCi1mbm8tdW53aW5kLXRhYmxlcyAtZm5vLWlk
ZW50IC1mbm8tUElFIC1mbm8tcGllIC1mbm8tc3RhY2stcHJvdGVjdG9yIC1XdHJhbXBvbGluZXMg
LVdlcnJvciAgLW1jcHU9cG93ZXJwYyAgLWZmcmVlc3RhbmRpbmcgICAtYyAtbyBrZXJuL2tlcm5l
bF9leGVjLXJlc2N1ZV9wYXJzZXIubyBgdGVzdCAtZiAna2Vybi9yZXNjdWVfcGFyc2VyLmMnIHx8
CmVjaG8gJy4uLy4uLy4uL2dydWItY29yZS8nYGtlcm4vcmVzY3VlX3BhcnNlci5jCkluIGZpbGUg
aW5jbHVkZWQgZnJvbSAuLi8uLi8uLi9ncnViLWNvcmUva2Vybi9wb3dlcnBjL2llZWUxMjc1L3Bs
YXRmb3JtX2tleXN0b3JlLmM6MjY6Ci4uLy4uLy4uL2luY2x1ZGUvZ3J1Yi9wb3dlcnBjL2llZWUx
Mjc1L3BsYXRmb3JtX2tleXN0b3JlLmg6OTk6MzE6IGVycm9yOiAnR1JVQl9NQUNISU5FX0VNVScg
aXMgbm90IGRlZmluZWQsIGV2YWx1YXRlcyB0byAnMCcgWy1XZXJyb3I9dW5kZWZdCiAgIDk5IHwg
I2lmIGRlZmluZWQoX19wb3dlcnBjX18pICYmICEoR1JVQl9NQUNISU5FX0VNVSkKICAgICAgfCAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICBefn5+fn5+fn5+fn5+fn5+CgpVc2luZyAiJiYg
IWRlZmluZWQoR1JVQl9NQUNISU5FX0VNVSkiIGluc3RlYWQgd29ya3MuCgpDYW4geW91IGNoYW5n
ZSB0aGF0PwoKQWRyaWFuCgotLSAKIC4nJ2AuICBKb2huIFBhdWwgQWRyaWFuIEdsYXViaXR6Cjog
OicgOiAgRGViaWFuIERldmVsb3BlcgpgLiBgJyAgIFBoeXNpY2lzdAogIGAtICAgIEdQRzogNjJG
RiA4QTc1IDg0RTAgMjk1NiA5NTQ2ICAwMDA2IDc0MjYgM0IzNyBGNUI1IEY5MTMKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGlu
ZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9s
aXN0aW5mby9ncnViLWRldmVsCg==
