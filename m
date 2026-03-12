Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EEFBB106ACD6
	for <grub-devel@archiver.kernel.org>; Thu, 12 Mar 2026 19:15:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1w0lVI-0005yz-45; Thu, 12 Mar 2026 15:15:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1w0lVE-0005xt-Eq
 for grub-devel@gnu.org; Thu, 12 Mar 2026 15:15:24 -0400
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1w0lV9-0001kZ-5z
 for grub-devel@gnu.org; Thu, 12 Mar 2026 15:15:23 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=fu-berlin.de; s=fub01; h=MIME-Version:Content-Transfer-Encoding:
 Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:From:
 Reply-To:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:In-Reply-To:
 References; bh=6ZtDfz2wflp1APT4p5BJNSGL22Cbca0Z9qB4/8UzqzE=; t=1773342919;
 x=1773947719; b=nwFy3t61wMBP3QALkRYcig33nGw+jVidBo/rn8yTJAYoMQyZay2Egaj82jB04
 gFXI86dQgSp0jCOmtLEvMacmeQtLjVAAVgc95qCuYy4xeabBWpJKggQT5H9FAUi/2VyDIvxohwOXP
 Hy2Soc+FmlcZy/+L+QsOhrt257oy2evT9GDRzoY8QMRN9uFf5gRKEmMfhYBgzF1LD/wrp+xRfhYTn
 ZRsNfJZWSSriweZjNsAzLqfcHnFcRAgCMYeS9TASm55CehImnv2EH3HPNDBYsC3zSyjoyvfO92+5u
 kU4o2Lqw2RUNv5IIKnhD5+DlKAndHOB4JtwFOT9j+EL0mvyJLw==;
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.99) with esmtps (TLS1.3)
 tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1w0lV2-000000040op-2Cww; Thu, 12 Mar 2026 20:15:12 +0100
Received: from p5dc55f29.dip0.t-ipconnect.de ([93.197.95.41]
 helo=[192.168.178.61]) by inpost2.zedat.fu-berlin.de (Exim 4.99)
 with esmtpsa (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1w0lV2-00000002Y41-1CQk; Thu, 12 Mar 2026 20:15:12 +0100
Message-ID: <ba439178cce77e958bc2179612d4ef194d7c203a.camel@physik.fu-berlin.de>
Subject: Re: [PATCH v2] appendedsig: Exclude PKS support for grub-emu
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: daniel.kiper@oracle.com, sridharm@linux.ibm.com, ssrish@linux.ibm.com, 
 mlewando@redhat.com, phcoder@gmail.com, Sudhakar Kuppusamy
 <sudhakar@linux.ibm.com>, 	stefanb@linux.ibm.com
Date: Thu, 12 Mar 2026 20:15:11 +0100
In-Reply-To: <b6a44c91f4fd2e3a618f7d2f38b7c78ed30111de.camel@physik.fu-berlin.de>
References: <20260303151515.98524-1-sudhakar@linux.ibm.com>
 <b6a44c91f4fd2e3a618f7d2f38b7c78ed30111de.camel@physik.fu-berlin.de>
User-Agent: Evolution 3.58.3 
MIME-Version: 1.0
X-Original-Sender: glaubitz@physik.fu-berlin.de
X-Originating-IP: 93.197.95.41
X-ZEDAT-Hint: PO
Received-SPF: pass client-ip=130.133.4.66;
 envelope-from=glaubitz@zedat.fu-berlin.de; helo=outpost1.zedat.fu-berlin.de
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_MED=-2.3,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.819, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.903,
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

SGksCgpPbiBXZWQsIDIwMjYtMDMtMDQgYXQgMDk6NDQgKzAxMDAsIEpvaG4gUGF1bCBBZHJpYW4g
R2xhdWJpdHogd3JvdGU6Cj4gT24gVHVlLCAyMDI2LTAzLTAzIGF0IDIwOjQ1ICswNTMwLCBTdWRo
YWthciBLdXBwdXNhbXkgd3JvdGU6Cj4gPiBDb25maWd1cmluZyB0aGUgYnVpbGQgd2l0aCAtLXdp
dGgtcGxhdGZvcm09ZW11IGZhaWxzIG9uIDMyLWJpdCBQb3dlclBDIHdpdGg6Cj4gPiAKPiA+IC91
c3IvYmluL2xkOiBhcHBlbmRlZHNpZy5tb2R1bGU6IGluIGZ1bmN0aW9uIGBncnViX21vZF9pbml0
JzoKPiA+IC9ob21lL2dsYXViaXR6L2dydWIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVuZGVkc2ln
L2FwcGVuZGVkc2lnLmM6MTYxNTooLnRleHQrMHgyYWI0KTogdW5kZWZpbmVkIHJlZmVyZW5jZSB0
byBgZ3J1Yl9wa3NfZ2V0X2tleXN0b3JlJwo+ID4gL3Vzci9iaW4vbGQ6IGFwcGVuZGVkc2lnLm1v
ZHVsZTogaW4gZnVuY3Rpb24gYGNyZWF0ZV9kYnNfZnJvbV9wa3MnOgo+ID4gL2hvbWUvZ2xhdWJp
dHovZ3J1Yi9ncnViLWNvcmUvY29tbWFuZHMvYXBwZW5kZWRzaWcvYXBwZW5kZWRzaWcuYzoxNDAw
OigudGV4dCsweDJjM2MpOiB1bmRlZmluZWQgcmVmZXJlbmNlIHRvIGBncnViX3Brc19mcmVlX2Rh
dGEnCj4gPiBjb2xsZWN0MjogZXJyb3I6IGxkIHJldHVybmVkIDEgZXhpdCBzdGF0dXMKPiA+IAo+
ID4gRml4aW5nIHRoaXMgYnkgZXhjbHVkaW5nIHRoZSBQbGF0Zm9ybSBLZXlzdG9yZSAoUEtTKSBm
b3IgZ3J1Yi1lbXUuCj4gPiAKPiA+IFJlcG9ydGVkLWJ5OiBKb2huIFBhdWwgQWRyaWFuIEdsYXVi
aXR6IDxnbGF1Yml0ekBwaHlzaWsuZnUtYmVybGluLmRlPgo+ID4gU2lnbmVkLW9mZi1ieTogU3Vk
aGFrYXIgS3VwcHVzYW15IDxzdWRoYWthckBsaW51eC5pYm0uY29tPgo+ID4gLS0tCj4gPiB2MTog
aHR0cHM6Ly9saXN0cy5nbnUub3JnL2FyY2hpdmUvaHRtbC9ncnViLWRldmVsLzIwMjYtMDIvbXNn
MDAwOTQuaHRtbAo+ID4gVGhhbmsgeW91LCBKb2huIFBhdWwgQWRyaWFuIEdsYXViaXR6IGFuZCBW
bGFkaW1pciAncGhjb2RlcicgU2VyYmluZW5rbywKPiA+IGZvciB5b3VyIGZlZWRiYWNrIG9uIHYx
Lgo+ID4gCj4gPiB2MjogQXZvaWRlZCB0aGUgaW5jbHVzaW9uIG9mIHRoZSBwb3dlcnBjL2llZWUx
Mjc1L3BsYXRmb3JtX2tleXN0b3JlLmggYW5kCj4gPiAgICAgUEtTIHN1cHBvcnQgaW4gZW11Lgo+
ID4gLS0tCj4gPiAgZ3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVuZGVkc2lnL2FwcGVuZGVkc2lnLmMg
ICAgICB8IDEyICsrKysrKysrKysrKwo+ID4gIGluY2x1ZGUvZ3J1Yi9wb3dlcnBjL2llZWUxMjc1
L3BsYXRmb3JtX2tleXN0b3JlLmggfCAxMyAtLS0tLS0tLS0tLS0tCj4gPiAgMiBmaWxlcyBjaGFu
Z2VkLCAxMiBpbnNlcnRpb25zKCspLCAxMyBkZWxldGlvbnMoLSkKPiA+IAo+ID4gZGlmZiAtLWdp
dCBhL2dydWItY29yZS9jb21tYW5kcy9hcHBlbmRlZHNpZy9hcHBlbmRlZHNpZy5jIGIvZ3J1Yi1j
b3JlL2NvbW1hbmRzL2FwcGVuZGVkc2lnL2FwcGVuZGVkc2lnLmMKPiA+IGluZGV4IDVjNTNmNjM0
Yy4uNjVlYzEzNGMwIDEwMDY0NAo+ID4gLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVuZGVk
c2lnL2FwcGVuZGVkc2lnLmMKPiA+ICsrKyBiL2dydWItY29yZS9jb21tYW5kcy9hcHBlbmRlZHNp
Zy9hcHBlbmRlZHNpZy5jCj4gPiBAQCAtMzMsNyArMzMsOSBAQAo+ID4gICNpbmNsdWRlIDxsaWJ0
YXNuMS5oPgo+ID4gICNpbmNsdWRlIDxncnViL2Vudi5oPgo+ID4gICNpbmNsdWRlIDxncnViL2xv
Y2tkb3duLmg+Cj4gPiArI2lmICFkZWZpbmVkKEdSVUJfTUFDSElORV9FTVUpCj4gPiAgI2luY2x1
ZGUgPGdydWIvcG93ZXJwYy9pZWVlMTI3NS9wbGF0Zm9ybV9rZXlzdG9yZS5oPgo+ID4gKyNlbmRp
Zgo+ID4gICNpbmNsdWRlIDxncnViL2VmaS9wa3MuaD4KPiA+ICAKPiA+ICAjaW5jbHVkZSAiYXBw
ZW5kZWRzaWcuaCIKPiA+IEBAIC0xMjMsOCArMTI1LDEwIEBAIHN0YXRpYyBib29sIGNoZWNrX3Np
Z3MgPSBmYWxzZTsKPiA+ICAgKi8KPiA+ICBzdGF0aWMgYm9vbCBhcHBlbmRfa2V5X21nbXQgPSBm
YWxzZTsKPiA+ICAKPiA+ICsjaWYgIWRlZmluZWQoR1JVQl9NQUNISU5FX0VNVSkKPiA+ICAvKiBQ
bGF0Zm9ybSBLZXlTdG9yZSBkYiBhbmQgZGJ4LiAqLwo+ID4gIHN0YXRpYyBncnViX3Brc190ICpw
a3Nfa2V5c3RvcmU7Cj4gPiArI2VuZGlmCj4gPiAgCj4gPiAgLyogQXBwZW5kZWQgc2lnbmF0dXJl
IHNpemUuICovCj4gPiAgc3RhdGljIGdydWJfc2l6ZV90IGFwcGVuZF9zaWdfbGVuID0gMDsKPiA+
IEBAIC0zNDQsNiArMzQ4LDcgQEAgYWRkX2hhc2ggKGdydWJfdWludDhfdCAqY29uc3QgZGF0YSwg
Y29uc3QgZ3J1Yl9zaXplX3QgZGF0YV9zaXplLCBzYl9kYXRhYmFzZV90ICoKPiA+ICAgIHJldHVy
biBHUlVCX0VSUl9OT05FOwo+ID4gIH0KPiA+ICAKPiA+ICsjaWYgIWRlZmluZWQoR1JVQl9NQUNI
SU5FX0VNVSkKPiA+ICBzdGF0aWMgYm9vbAo+ID4gIGlzX2hhc2ggKGNvbnN0IGdydWJfcGFja2Vk
X2d1aWRfdCAqZ3VpZCkKPiA+ICB7Cj4gPiBAQCAtMzcwLDYgKzM3NSw3IEBAIGlzX3g1MDkgKGNv
bnN0IGdydWJfcGFja2VkX2d1aWRfdCAqZ3VpZCkKPiA+ICAKPiA+ICAgIHJldHVybiBmYWxzZTsK
PiA+ICB9Cj4gPiArI2VuZGlmCj4gPiAgCj4gPiAgc3RhdGljIGJvb2wKPiA+ICBpc19jZXJ0X21h
dGNoIChjb25zdCBncnViX3g1MDlfY2VydF90ICpjZXJ0MSwgY29uc3QgZ3J1Yl94NTA5X2NlcnRf
dCAqY2VydDIpCj4gPiBAQCAtMTI2OSw2ICsxMjc1LDcgQEAgZ3J1Yl9jbWRfYWRkX2RieF9oYXNo
IChncnViX2V4dGNtZF9jb250ZXh0X3QgY3R4dCwgaW50IGFyZ2MgX19hdHRyaWJ1dGVfXyAoKHVu
dXMKPiA+ICAgIHJldHVybiByYzsKPiA+ICB9Cj4gPiAgCj4gPiArI2lmICFkZWZpbmVkKEdSVUJf
TUFDSElORV9FTVUpCj4gPiAgLyogQWRkIHRoZSBYLjUwOSBjZXJ0aWZpY2F0ZXMvYmluYXJ5IGhh
c2ggdG8gdGhlIGRiIGxpc3QgZnJvbSBQS1MuICovCj4gPiAgc3RhdGljIGdydWJfZXJyX3QKPiA+
ICBsb2FkX3BrczJkYiAodm9pZCkKPiA+IEBAIC0xMzMwLDYgKzEzMzcsNyBAQCBsb2FkX3BrczJk
YnggKHZvaWQpCj4gPiAgCj4gPiAgICByZXR1cm4gR1JVQl9FUlJfTk9ORTsKPiA+ICB9Cj4gPiAr
I2VuZGlmCj4gPiAgCj4gPiAgLyoKPiA+ICAgKiBFeHRyYWN0IHRoZSBYLjUwOSBjZXJ0aWZpY2F0
ZXMgZnJvbSB0aGUgRUxGIE5vdGUgaGVhZGVyLCBwYXJzZSBpdCwgYW5kIGFkZAo+ID4gQEAgLTEz
NzgsNiArMTM4Niw3IEBAIGxvYWRfZWxmMmRiICh2b2lkKQo+ID4gIHN0YXRpYyB2b2lkCj4gPiAg
Y3JlYXRlX2Ric19mcm9tX3BrcyAodm9pZCkKPiA+ICB7Cj4gPiArI2lmICFkZWZpbmVkKEdSVUJf
TUFDSElORV9FTVUpCj4gPiAgICBncnViX2Vycl90IGVycjsKPiA+ICAKPiA+ICAgIGVyciA9IGxv
YWRfcGtzMmRieCAoKTsKPiA+IEBAIC0xNDAyLDYgKzE0MTEsNyBAQCBjcmVhdGVfZGJzX2Zyb21f
cGtzICh2b2lkKQo+ID4gICAgICAgICAgICAgICAgICAidGhlIGRieCBsaXN0IG5vdyBoYXMgJXUg
a2V5c1xuIiwKPiA+ICAgICAgICAgICAgICAgICAgZGIuaGFzaF9lbnRyaWVzICsgZGIuY2VydF9l
bnRyaWVzLAo+ID4gICAgICAgICAgICAgICAgICBkYnguaGFzaF9lbnRyaWVzICsgZGJ4LmNlcnRf
ZW50cmllcyk7Cj4gPiArI2VuZGlmCj4gPiAgfQo+ID4gIAo+ID4gIC8qIEZyZWUgZGIgbGlzdCBt
ZW1vcnkgKi8KPiA+IEBAIC0xNjExLDEwICsxNjIxLDEyIEBAIEdSVUJfTU9EX0lOSVQgKGFwcGVu
ZGVkc2lnKQo+ID4gICAgaWYgKGdydWJfaXNfbG9ja2Rvd24gKCkgPT0gR1JVQl9MT0NLRE9XTl9F
TkFCTEVEKQo+ID4gICAgICBjaGVja19zaWdzID0gdHJ1ZTsKPiA+ICAKPiA+ICsjaWYgIWRlZmlu
ZWQoR1JVQl9NQUNISU5FX0VNVSkKPiA+ICAgIC8qIElmIFBLUyBrZXlzdG9yZSBpcyBhdmFpbGFi
bGUsIHVzZSBkeW5hbWljIGtleSBtYW5hZ2VtZW50LiAqLwo+ID4gICAgcGtzX2tleXN0b3JlID0g
Z3J1Yl9wa3NfZ2V0X2tleXN0b3JlICgpOwo+ID4gICAgaWYgKHBrc19rZXlzdG9yZSAhPSBOVUxM
KQo+ID4gICAgICBhcHBlbmRfa2V5X21nbXQgPSB0cnVlOwo+ID4gKyNlbmRpZgo+ID4gIAo+ID4g
ICAgLyoKPiA+ICAgICAqIFRoaXMgaXMgYXBwZW5kZWQgc2lnbmF0dXJlIHZlcmlmaWNhdGlvbiBl
bnZpcm9ubWVudCB2YXJpYWJsZS4gSXQgaXMKPiA+IGRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIv
cG93ZXJwYy9pZWVlMTI3NS9wbGF0Zm9ybV9rZXlzdG9yZS5oIGIvaW5jbHVkZS9ncnViL3Bvd2Vy
cGMvaWVlZTEyNzUvcGxhdGZvcm1fa2V5c3RvcmUuaAo+ID4gaW5kZXggOTMxYWRhMjI0Li5lZGIz
NDJhYWUgMTAwNjQ0Cj4gPiAtLS0gYS9pbmNsdWRlL2dydWIvcG93ZXJwYy9pZWVlMTI3NS9wbGF0
Zm9ybV9rZXlzdG9yZS5oCj4gPiArKysgYi9pbmNsdWRlL2dydWIvcG93ZXJwYy9pZWVlMTI3NS9w
bGF0Zm9ybV9rZXlzdG9yZS5oCj4gPiBAQCAtOTYsNyArOTYsNiBAQCBzdHJ1Y3QgZ3J1Yl9wa3MK
PiA+ICB9Owo+ID4gIHR5cGVkZWYgc3RydWN0IGdydWJfcGtzIGdydWJfcGtzX3Q7Cj4gPiAgCj4g
PiAtI2lmIGRlZmluZWQoX19wb3dlcnBjX18pCj4gPiAgLyogSW5pdGlhbGl6YXRpb24gb2YgdGhl
IFBsYXRmb3JtIEtleXN0b3JlLiAqLwo+ID4gIGV4dGVybiB2b2lkCj4gPiAgZ3J1Yl9wa3Nfa2V5
c3RvcmVfaW5pdCAodm9pZCk7Cj4gPiBAQCAtMTA4LDE2ICsxMDcsNCBAQCBFWFBPUlRfRlVOQyAo
Z3J1Yl9wa3NfZ2V0X2tleXN0b3JlKSAodm9pZCk7Cj4gPiAgLyogRnJlZSBhbGxvY2F0ZWQgbWVt
b3J5LiAqLwo+ID4gIGV4dGVybiB2b2lkCj4gPiAgRVhQT1JUX0ZVTkMgKGdydWJfcGtzX2ZyZWVf
ZGF0YSkgKHZvaWQpOwo+ID4gLSNlbHNlCj4gPiAtc3RhdGljIGlubGluZSBncnViX3Brc190ICoK
PiA+IC1ncnViX3Brc19nZXRfa2V5c3RvcmUgKHZvaWQpCj4gPiAtewo+ID4gLSAgcmV0dXJuIE5V
TEw7Cj4gPiAtfQo+ID4gLQo+ID4gLXN0YXRpYyBpbmxpbmUgdm9pZAo+ID4gLWdydWJfcGtzX2Zy
ZWVfZGF0YSAodm9pZCkKPiA+IC17Cj4gPiAtfQo+ID4gLSNlbmRpZiAvKiBfX3Bvd2VycGNfXyAq
Lwo+ID4gICNlbmRpZgo+IAo+IFRoaXMgZml4ZXMgdGhlIGlzc3VlIGZvciBtZS4KPiAKPiBUZXN0
ZWQtYnk6IEpvaG4gUGF1bCBBZHJpYW4gR2xhdWJpdHogPGdsYXViaXR6QHBoeXNpay5mdS1iZXJs
aW4uZGU+CgpBbnkgY2hhbmNlIHdlIGNhbiBtb3ZlIGZvcndhcmQgd2l0aCB0aGlzIGZpeCBvciBh
biBhbHRlcm5hdGl2ZSBvbmU/CgpUaGFua3MsCkFkcmlhbgoKLS0gCiAuJydgLiAgSm9obiBQYXVs
IEFkcmlhbiBHbGF1Yml0ego6IDonIDogIERlYmlhbiBEZXZlbG9wZXIKYC4gYCcgICBQaHlzaWNp
c3QKICBgLSAgICBHUEc6IDYyRkYgOEE3NSA4NEUwIDI5NTYgOTU0NiAgMDAwNiA3NDI2IDNCMzcg
RjVCNSBGOTEzCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
