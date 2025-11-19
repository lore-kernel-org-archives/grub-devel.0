Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C52F6CF58DE
	for <grub-devel@archiver.kernel.org>; Wed, 19 Nov 2025 20:09:08 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vLoTw-0002TX-K6; Wed, 19 Nov 2025 15:08:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vLoTt-0002T7-MX
 for grub-devel@gnu.org; Wed, 19 Nov 2025 15:08:46 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vLoTs-0002oc-1V
 for grub-devel@gnu.org; Wed, 19 Nov 2025 15:08:45 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:38334 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2281371AblKSUIk (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 19 Nov 2025 21:08:40 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 19 Nov 2025 21:08:39 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Avnish Chouhan <avnish@linux.ibm.com>, grub-devel@gnu.org
Subject: Re: [PATCH] linux/ofpath: Add missing strdup failure checks
Message-ID: <20251119200839.jna3q7l3s3yvxgoe@tomti.i.net-space.pl>
References: <mailman.57.1763485283.27328.grub-devel@gnu.org>
 <af4acc714c7c5a9b72f7894d06489ece@linux.ibm.com>
 <32521E84-8444-40E9-9A0F-8AA374051B4A@linux.ibm.com>
 <aR2z+z/Y6q4B6QiQ@tomti.i.net-space.pl>
 <BD06EFE1-2E2C-4C2A-9304-1B51929A202B@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <BD06EFE1-2E2C-4C2A-9304-1B51929A202B@linux.ibm.com>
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

T24gV2VkLCBOb3YgMTksIDIwMjUgYXQgMDY6MDI6MzhQTSArMDUzMCwgU3VkaGFrYXIgS3VwcHVz
YW15IHdyb3RlOgo+ID4gT24gMTkgTm92IDIwMjUsIGF0IDU6NDHigK9QTSwgRGFuaWVsIEtpcGVy
IDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4gd3JvdGU6Cj4gPiBPbiBXZWQsIE5vdiAxOSwgMjAy
NSBhdCAwMzoyMzo1M1BNICswNTMwLCBTdWRoYWthciBLdXBwdXNhbXkgd3JvdGU6Cj4gPj4+IE9u
IDE5IE5vdiAyMDI1LCBhdCAyOjI24oCvUE0sIEF2bmlzaCBDaG91aGFuIDxhdm5pc2hAbGludXgu
aWJtLmNvbT4gd3JvdGU6Cj4gPj4+IE9uIDIwMjUtMTEtMTggMjI6MzEsIGdydWItZGV2ZWwtcmVx
dWVzdEBnbnUub3JnIHdyb3RlOgo+ID4+Pj4gTWVzc2FnZTogMgo+ID4+Pj4gRGF0ZTogVHVlLCAx
OCBOb3YgMjAyNSAxOTo1NTozOSArMDUzMAo+ID4+Pj4gRnJvbTogU3VkaGFrYXIgS3VwcHVzYW15
IDxzdWRoYWthckBsaW51eC5pYm0uY29tPgo+ID4+Pj4gVG86IGdydWItZGV2ZWxAZ251Lm9yZwo+
ID4+Pj4gQ2M6IFN1ZGhha2FyIEt1cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4sIHNz
cmlzaEBsaW51eC5pYm0uY29tLAo+ID4+Pj4gc3JpZGhhcm1AbGludXguaWJtLmNvbSwgc3RlZmFu
YkBsaW51eC5pYm0uY29tCj4gPj4+PiBTdWJqZWN0OiBbUEFUQ0hdIGxpbnV4L29mcGF0aDogQWRk
IG1pc3Npbmcgc3RyZHVwIGZhaWx1cmUgY2hlY2tzCj4gPj4+PiBNZXNzYWdlLUlEOiA8MjAyNTEx
MTgxNDI1MzkuMzg0NjctMS1zdWRoYWthckBsaW51eC5pYm0uY29tPgo+ID4+Pj4gU2VnbWVudGF0
aW9uIGZhdWx0cyBvciB1bmRlZmluZWQgYmVoYXZpb3VyIG1heSByZXN1bHQgZnJvbSBhIG51bGwg
cG9pbnRlcgo+ID4+Pj4gZGVyZWZlcmVuY2UgaW4gc3RyaXBfdHJhaWxpbmdfZGlnaXRzIGFuZCBn
cnViX3V0aWxfZGV2bmFtZV90b19vZnBhdGggaWYKPiA+Pj4+IHN0cmR1cCgpIGZhaWxzLiBUaGVy
ZWZvcmUsIEkgYWRkZWQgYSBOVUxMIGNoZWNrIHRvIGZpeCB0aGlzLgo+ID4+Pj4gU2lnbmVkLW9m
Zi1ieTogU3VkaGFrYXIgS3VwcHVzYW15IDxzdWRoYWthckBsaW51eC5pYm0uY29tPgo+ID4+Pj4g
LS0tCj4gPj4+PiBncnViLWNvcmUvb3NkZXAvbGludXgvb2ZwYXRoLmMgfCAxMSArKysrKysrKysr
Kwo+ID4+Pj4gMSBmaWxlIGNoYW5nZWQsIDExIGluc2VydGlvbnMoKykKPiA+Pj4+IGRpZmYgLS1n
aXQgYS9ncnViLWNvcmUvb3NkZXAvbGludXgvb2ZwYXRoLmMgYi9ncnViLWNvcmUvb3NkZXAvbGlu
dXgvb2ZwYXRoLmMKPiA+Pj4+IGluZGV4IGE2MTUzZDM1OS4uYWRlNTIyMGRiIDEwMDY0NAo+ID4+
Pj4gLS0tIGEvZ3J1Yi1jb3JlL29zZGVwL2xpbnV4L29mcGF0aC5jCj4gPj4+PiArKysgYi9ncnVi
LWNvcmUvb3NkZXAvbGludXgvb2ZwYXRoLmMKPiA+Pj4+IEBAIC02OTUsNiArNjk1LDkgQEAgc3Ry
aXBfdHJhaWxpbmdfZGlnaXRzIChjb25zdCBjaGFyICpwKQo+ID4+Pj4gIGNoYXIgKm5ldywgKmVu
ZDsKPiA+Pj4+ICBuZXcgPSBzdHJkdXAgKHApOwo+ID4+Pj4gKyAgaWYgKG5ldyA9PSBOVUxMKQo+
ID4+Pj4gKyAgICByZXR1cm4gTlVMTDsKPiA+Pj4+ICsKPiA+Pj4+ICBlbmQgPSBuZXcgKyBzdHJs
ZW4obmV3KSAtIDE7Cj4gPj4+PiAgd2hpbGUgKGVuZCA+PSBuZXcpCj4gPj4+PiAgICB7Cj4gPj4+
PiBAQCAtNzE1LDcgKzcxOCwxNSBAQCBncnViX3V0aWxfZGV2bmFtZV90b19vZnBhdGggKGNvbnN0
IGNoYXIgKnN5c19kZXZuYW1lKQo+ID4+Pj4gIGRldmljZSA9IGdldF9iYXNlbmFtZSAobmFtZV9i
dWYpOwo+ID4+Pj4gIGRldm5vZGUgPSBzdHJpcF90cmFpbGluZ19kaWdpdHMgKG5hbWVfYnVmKTsK
PiA+Pj4+ICsgIGlmIChkZXZub2RlID09IE5VTEwpCj4gPj4+Cj4gPj4+IEhpIFN1ZGhha2FyLAo+
ID4+Pgo+ID4+PiBUaGlzIGNoYW5nZSB3aWxsIGxlYWQgdG8gYSBtZW1vcnkgbGVhay4gWW91IG5l
ZWQgdG8gYWRkICJmcmVlIChuYW1lX2J1Zik7IiBoZXJlIGJlZm9yZSByZXR1bmluZyEKPiA+Pj4K
PiA+Pj4+ICsgICAgcmV0dXJuIE5VTEw7Cj4gPj4+PiArCj4gPj4+PiAgZGV2aWNlbm9kZSA9IHN0
cmlwX3RyYWlsaW5nX2RpZ2l0cyAoZGV2aWNlKTsKPiA+Pj4+ICsgIGlmIChkZXZpY2Vub2RlID09
IE5VTEwpCj4gPj4+PiArICAgIHsKPiA+Pj4+ICsgICAgICBmcmVlIChkZXZub2RlKTsKPiA+Pj4K
PiA+Pj4gQW5kIGhlcmUgdG9vLCAiZnJlZSAobmFtZV9idWYpOyIuLi4uLi4KPiA+Pj4KPiA+Pgo+
ID4+IFRoYW5rIHlvdSBBdm5pc2ggZm9yIHRoZSByZXZpZXcuIEkgd2lsbCBmaXggaXQgb24gdjEu
Cj4gPgo+ID4gVGhpcyBwYXRjaCBpcyBpbi4gU28sIHBsZWFzZSBwcm92aWRlIGEgZml4IG9uIHRv
cCBvZiBpdC4KPiA+Cj4gPiBEYW5pZWwKPgo+IEhpIERhbmllbCwKPgo+IEkgY291bGQgbm90IHNl
ZSB0aGlzIHBhdGNoIGluIGh0dHBzOi8vY2dpdC5naXQuc2F2YW5uYWguZ251Lm9yZy9jZ2l0L2dy
dWIuZ2l0LwoKRXJyci4uLiBTb3JyeSwgSSBtaXhlZCB1cCB0aGUgcGF0Y2hlcy4gSWdub3JlIG15
IGNvbW1lbnQgdGhlbi4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
