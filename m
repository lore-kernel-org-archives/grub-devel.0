Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3322BCA0EC4
	for <grub-devel@archiver.kernel.org>; Mon, 11 Aug 2025 16:25:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ulVKc-0008Lx-KP; Mon, 11 Aug 2025 12:25:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ulVKX-0008IH-SE
 for grub-devel@gnu.org; Mon, 11 Aug 2025 12:25:01 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ulVKT-0002cu-Ax
 for grub-devel@gnu.org; Mon, 11 Aug 2025 12:25:01 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:59774 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2272558AblHKQYw (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 11 Aug 2025 18:24:52 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 11 Aug 2025 18:24:50 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, msuchanek@suse.com, mlewando@redhat.com,
 stefanb@linux.ibm.com, avnish@linux.ibm.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com
Subject: Re: [PATCH v6 11/20] powerpc_ieee1275: Read the db and dbx secure
 boot variables
Message-ID: <20250811162450.p4bpusjpzeyf22ex@tomti.i.net-space.pl>
References: <20250729145156.3522-1-sudhakar@linux.ibm.com>
 <20250729145156.3522-12-sudhakar@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250729145156.3522-12-sudhakar@linux.ibm.com>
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

T24gVHVlLCBKdWwgMjksIDIwMjUgYXQgMDg6MjE6NDdQTSArMDUzMCwgU3VkaGFrYXIgS3VwcHVz
YW15IHdyb3RlOgo+IEVuaGFuY2luZyB0aGUgaW5mcmFzdHJ1Y3R1cmUgdG8gZW5hYmxlIHRoZSBQ
bGF0Zm9ybSBLZXlzdG9yZSAoUEtTKSBmZWF0dXJlLAo+IHdoaWNoIHByb3ZpZGVzIGFjY2VzcyB0
byB0aGUgU0JfVkVSU0lPTiwgZGIsIGFuZCBkYnggc2VjdXJlIGJvb3QgdmFyaWFibGVzCj4gZnJv
bSBQS1MuCj4KPiBJZiBzZWN1cmUgYm9vdCBpcyBlbmFibGVkIHdpdGggZHluYW1pYyBrZXkgbWFu
YWdlbWVudCBtb2RlLCBpdCB3aWxsIHJlYWQKPiBzZWN1cmUgYm9vdCB2YXJpYWJsZXMgc3VjaCBh
cyBkYiBhbmQgZGJ4IGZyb20gUEtTIGFuZCBleHRyYWN0Cj4gRUZJIFNpZ25hdHVyZSBMaXN0IChF
U0wpIGZyb20gaXQuIFRoZSBFU0xzIHdvdWxkIGJlIHNhdmVkIGluIHRoZQo+IFBsYXRmb3JtIEtl
eXN0b3JlIGJ1ZmZlciwgYW5kIHRoZSBhcHBlbmRlZHNpZyBtb2R1bGUgd291bGQgcmVhZCBpdCBs
YXRlcgo+IHRvIGV4dHJhY3QgdGhlIGNlcnRpZmljYXRlJ3MgZGV0YWlscyBmcm9tIEVTTC4KPgo+
IEluIHRoZSBmb2xsb3dpbmcgc2NlbmFyaW9zLCBzdGF0aWMga2V5IG1hbmFnZW1lbnQgbW9kZSB3
aWxsIGJlIGFjdGl2YXRlZDoKPiAgMS4gV2hlbiBTZWN1cmUgQm9vdCBpcyBlbmFibGVkIHdpdGgg
c3RhdGljIGtleSBtYW5hZ2VtZW50IG1vZGUKPiAgMi4gV2hlbiBTQl9WRVJTSU9OIGlzIHVuYXZh
aWxhYmxlIGJ1dCBTZWN1cmUgQm9vdCBpcyBlbmFibGVkCj4gIDMuIFdoZW4gUEtTIHN1cHBvcnQg
aXMgdW5hdmFpbGFibGUgYnV0IFNlY3VyZSBCb290IGlzIGVuYWJsZWQKPgo+IE5vdGU6LQo+Cj4g
IFNCX1ZFUlNJT046IEtleSBNYW5hZ2VtZW50IE1vZGUKPiAgMSAtIEVuYWJsZSBkeW5hbWljIGtl
eSBtYW5hZ2VtZW50IG1vZGUuIFJlYWQgdGhlIGRiIGFuZCBkYnggdmFyaWFibGVzIGZyb20gUEtT
LAo+ICAgICAgYW5kIHVzZSB0aGVtIGZvciBzaWduYXR1cmUgdmVyaWZpY2F0aW9uLgo+ICAwIC0g
RW5hYmxlIHN0YXRpYyBrZXkgbWFuYWdlbWVudCBtb2RlLiBSZWFkIGtleXMgZnJvbSB0aGUgR1JV
QiBFTEYgTm90ZSBhbmQKPiAgICAgIHVzZSBpdCBmb3Igc2lnbmF0dXJlIHZlcmlmaWNhdGlvbi4K
Pgo+IFNpZ25lZC1vZmYtYnk6IFN1ZGhha2FyIEt1cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJt
LmNvbT4KClsuLi5dCgo+IGRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvaWVlZTEyNzUvaWVlZTEy
NzUuaCBiL2luY2x1ZGUvZ3J1Yi9pZWVlMTI3NS9pZWVlMTI3NS5oCj4gaW5kZXggNmY3OTI1MTY4
Li4zNjVmYmIyMmMgMTAwNjQ0Cj4gLS0tIGEvaW5jbHVkZS9ncnViL2llZWUxMjc1L2llZWUxMjc1
LmgKPiArKysgYi9pbmNsdWRlL2dydWIvaWVlZTEyNzUvaWVlZTEyNzUuaAo+IEBAIC0yNCw2ICsy
NCw5IEBACj4gICNpbmNsdWRlIDxncnViL3R5cGVzLmg+Cj4gICNpbmNsdWRlIDxncnViL21hY2hp
bmUvaWVlZTEyNzUuaD4KPgo+ICsjZGVmaW5lIElFRUUxMjc1X0NFTExfSU5WQUxJRCAgICAgICAg
ICAoKGdydWJfaWVlZTEyNzVfY2VsbF90KSAtMSkKPiArI2RlZmluZSBJRUVFMTI3NV9DRUxMX05P
VF9GT1VORCAgICAgICAgKChpbnQpIC03KQoKVGhpcyBkZWZpbml0aW9uIGxvb2tzIHN0cmFuZ2Ug
YW5kIEkgYW0gYWxtb3N0IGNlcnRhaW4gaXQgc2hvdWxkIG5vdCBiZQphbiBpbnQgYnV0IGEgImdy
dWJfIiBwcmVmaXhlZCB0eXBlLi4uCgo+ICsKPiAgI2RlZmluZSBHUlVCX0lFRUUxMjc1X0NFTExf
RkFMU0UgICAgICAgKChncnViX2llZWUxMjc1X2NlbGxfdCkgMCkKPiAgI2RlZmluZSBHUlVCX0lF
RUUxMjc1X0NFTExfVFJVRSAgICAgICAgKChncnViX2llZWUxMjc1X2NlbGxfdCkgLTEpCj4KPiBk
aWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL3Bvd2VycGMvaWVlZTEyNzUvaWVlZTEyNzUuaCBiL2lu
Y2x1ZGUvZ3J1Yi9wb3dlcnBjL2llZWUxMjc1L2llZWUxMjc1LmgKPiBpbmRleCA0ZWIyMDcwMTgu
LmI3MGI4MTNmMiAxMDA2NDQKPiAtLS0gYS9pbmNsdWRlL2dydWIvcG93ZXJwYy9pZWVlMTI3NS9p
ZWVlMTI3NS5oCj4gKysrIGIvaW5jbHVkZS9ncnViL3Bvd2VycGMvaWVlZTEyNzUvaWVlZTEyNzUu
aAo+IEBAIC0yOCw0ICsyOCwyNCBAQCB0eXBlZGVmIGdydWJfdWludDMyX3QgZ3J1Yl9pZWVlMTI3
NV9jZWxsX3Q7Cj4gICNkZWZpbmUgUFJJeEdSVUJfSUVFRTEyNzVfQ0VMTF9UCVBSSXhHUlVCX1VJ
TlQzMl9UCj4gICNkZWZpbmUgUFJJdUdSVUJfSUVFRTEyNzVfQ0VMTF9UCVBSSXVHUlVCX1VJTlQz
Ml9UCj4KPiArI2lmZGVmIF9fcG93ZXJwY19fCj4gKwo+ICtleHRlcm4gaW50Cj4gK2dydWJfaWVl
ZTEyNzVfdGVzdCAoY29uc3QgY2hhciAqbmFtZSwgZ3J1Yl9pZWVlMTI3NV9jZWxsX3QgKm1pc3Np
bmcpOwo+ICsKPiArZXh0ZXJuIGludAo+ICtncnViX2llZWUxMjc1X3Brc19tYXhfb2JqZWN0X3Np
emUgKGdydWJfc2l6ZV90ICpyZXN1bHQpOwo+ICsKPiArZXh0ZXJuIGludAo+ICtncnViX2llZWUx
Mjc1X3Brc19yZWFkX29iamVjdCAoZ3J1Yl91aW50OF90IGNvbnN1bWVyLCBncnViX3VpbnQ4X3Qg
KmxhYmVsLAo+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgZ3J1Yl9zaXplX3QgbGFi
ZWxfbGVuLCBncnViX3VpbnQ4X3QgKmJ1ZmZlciwKPiArICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgIGdydWJfc2l6ZV90IGJ1ZmZlcl9sZW4sIGdydWJfc2l6ZV90ICpkYXRhX2xlbiwKPiAr
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGdydWJfdWludDMyX3QgKnBvbGljaWVzKTsK
PiArCj4gK2V4dGVybiBpbnQKPiArZ3J1Yl9pZWVlMTI3NV9wa3NfcmVhZF9zYnZhciAoZ3J1Yl91
aW50OF90IHNidmFyZmxhZ3MsIGdydWJfdWludDhfdCBzYnZhcnR5cGUsCj4gKyAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgIGdydWJfdWludDhfdCAqYnVmZmVyLCBncnViX3NpemVfdCBidWZm
ZXJfbGVuLAo+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBncnViX3NpemVfdCAqZGF0
YV9sZW4pOwo+ICsjZW5kaWYKClJldHVybiB0eXBlcyBkb2VzIG5vdCBsb29rIHJpZ2h0IGZvciBt
ZS4gSSB0aGluayB5b3Ugc2hvdWxkIGNoZWNrCklFRUUgMTI3NSBzcGVjIGFuZCBjaG9vc2UgcHJv
cGVyICJncnViXyIgcHJlZml4ZWQgdHlwZS4gU2FtZSBmb3IKc29tZSBhcmdzIG1lbWJlcnMsIGUu
Zy4gcmMsIHR5cGVzIGluIHRoZXNlIGZ1bmN0aW9ucy4KCkRhbmllbAoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QK
R3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2dydWItZGV2ZWwK
