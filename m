Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 68C9EC87FCB
	for <grub-devel@archiver.kernel.org>; Tue, 12 Aug 2025 11:40:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ulnMM-0007Gz-1V; Tue, 12 Aug 2025 07:40:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ulnMI-0007G6-PZ
 for grub-devel@gnu.org; Tue, 12 Aug 2025 07:40:02 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ulnMF-0006Cj-GE
 for grub-devel@gnu.org; Tue, 12 Aug 2025 07:40:02 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:36748 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S78480AblHLLjz (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 12 Aug 2025 13:39:55 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 12 Aug 2025 13:39:54 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, msuchanek@suse.com, mlewando@redhat.com,
 stefanb@linux.ibm.com, avnish@linux.ibm.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com
Subject: Re: [PATCH v6 11/20] powerpc_ieee1275: Read the db and dbx secure
 boot variables
Message-ID: <20250812113954.n2whb6jbvp2vccps@tomti.i.net-space.pl>
References: <20250729145156.3522-1-sudhakar@linux.ibm.com>
 <20250729145156.3522-12-sudhakar@linux.ibm.com>
 <20250811162450.p4bpusjpzeyf22ex@tomti.i.net-space.pl>
 <0A42EBD9-79CB-4603-96FB-3DF6EB4479CF@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <0A42EBD9-79CB-4603-96FB-3DF6EB4479CF@linux.ibm.com>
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

T24gTW9uLCBBdWcgMTEsIDIwMjUgYXQgMTA6MTA6MTJQTSArMDUzMCwgU3VkaGFrYXIgS3VwcHVz
YW15IHdyb3RlOgo+IFRoYW5rIHlvdSBEYW5pZWwuCj4KPiA+IE9uIDExIEF1ZyAyMDI1LCBhdCA5
OjU04oCvUE0sIERhbmllbCBLaXBlciA8ZGtpcGVyQG5ldC1zcGFjZS5wbD4gd3JvdGU6Cj4gPgo+
ID4gT24gVHVlLCBKdWwgMjksIDIwMjUgYXQgMDg6MjE6NDdQTSArMDUzMCwgU3VkaGFrYXIgS3Vw
cHVzYW15IHdyb3RlOgo+ID4+IEVuaGFuY2luZyB0aGUgaW5mcmFzdHJ1Y3R1cmUgdG8gZW5hYmxl
IHRoZSBQbGF0Zm9ybSBLZXlzdG9yZSAoUEtTKSBmZWF0dXJlLAo+ID4+IHdoaWNoIHByb3ZpZGVz
IGFjY2VzcyB0byB0aGUgU0JfVkVSU0lPTiwgZGIsIGFuZCBkYnggc2VjdXJlIGJvb3QgdmFyaWFi
bGVzCj4gPj4gZnJvbSBQS1MuCj4gPj4KPiA+PiBJZiBzZWN1cmUgYm9vdCBpcyBlbmFibGVkIHdp
dGggZHluYW1pYyBrZXkgbWFuYWdlbWVudCBtb2RlLCBpdCB3aWxsIHJlYWQKPiA+PiBzZWN1cmUg
Ym9vdCB2YXJpYWJsZXMgc3VjaCBhcyBkYiBhbmQgZGJ4IGZyb20gUEtTIGFuZCBleHRyYWN0Cj4g
Pj4gRUZJIFNpZ25hdHVyZSBMaXN0IChFU0wpIGZyb20gaXQuIFRoZSBFU0xzIHdvdWxkIGJlIHNh
dmVkIGluIHRoZQo+ID4+IFBsYXRmb3JtIEtleXN0b3JlIGJ1ZmZlciwgYW5kIHRoZSBhcHBlbmRl
ZHNpZyBtb2R1bGUgd291bGQgcmVhZCBpdCBsYXRlcgo+ID4+IHRvIGV4dHJhY3QgdGhlIGNlcnRp
ZmljYXRlJ3MgZGV0YWlscyBmcm9tIEVTTC4KPiA+Pgo+ID4+IEluIHRoZSBmb2xsb3dpbmcgc2Nl
bmFyaW9zLCBzdGF0aWMga2V5IG1hbmFnZW1lbnQgbW9kZSB3aWxsIGJlIGFjdGl2YXRlZDoKPiA+
PiAxLiBXaGVuIFNlY3VyZSBCb290IGlzIGVuYWJsZWQgd2l0aCBzdGF0aWMga2V5IG1hbmFnZW1l
bnQgbW9kZQo+ID4+IDIuIFdoZW4gU0JfVkVSU0lPTiBpcyB1bmF2YWlsYWJsZSBidXQgU2VjdXJl
IEJvb3QgaXMgZW5hYmxlZAo+ID4+IDMuIFdoZW4gUEtTIHN1cHBvcnQgaXMgdW5hdmFpbGFibGUg
YnV0IFNlY3VyZSBCb290IGlzIGVuYWJsZWQKPiA+Pgo+ID4+IE5vdGU6LQo+ID4+Cj4gPj4gU0Jf
VkVSU0lPTjogS2V5IE1hbmFnZW1lbnQgTW9kZQo+ID4+IDEgLSBFbmFibGUgZHluYW1pYyBrZXkg
bWFuYWdlbWVudCBtb2RlLiBSZWFkIHRoZSBkYiBhbmQgZGJ4IHZhcmlhYmxlcyBmcm9tIFBLUywK
PiA+PiAgICAgYW5kIHVzZSB0aGVtIGZvciBzaWduYXR1cmUgdmVyaWZpY2F0aW9uLgo+ID4+IDAg
LSBFbmFibGUgc3RhdGljIGtleSBtYW5hZ2VtZW50IG1vZGUuIFJlYWQga2V5cyBmcm9tIHRoZSBH
UlVCIEVMRiBOb3RlIGFuZAo+ID4+ICAgICB1c2UgaXQgZm9yIHNpZ25hdHVyZSB2ZXJpZmljYXRp
b24uCj4gPj4KPiA+PiBTaWduZWQtb2ZmLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2Fy
QGxpbnV4LmlibS5jb20+Cj4gPgo+ID4gWy4uLl0KPiA+Cj4gPj4gZGlmZiAtLWdpdCBhL2luY2x1
ZGUvZ3J1Yi9pZWVlMTI3NS9pZWVlMTI3NS5oIGIvaW5jbHVkZS9ncnViL2llZWUxMjc1L2llZWUx
Mjc1LmgKPiA+PiBpbmRleCA2Zjc5MjUxNjguLjM2NWZiYjIyYyAxMDA2NDQKPiA+PiAtLS0gYS9p
bmNsdWRlL2dydWIvaWVlZTEyNzUvaWVlZTEyNzUuaAo+ID4+ICsrKyBiL2luY2x1ZGUvZ3J1Yi9p
ZWVlMTI3NS9pZWVlMTI3NS5oCj4gPj4gQEAgLTI0LDYgKzI0LDkgQEAKPiA+PiAjaW5jbHVkZSA8
Z3J1Yi90eXBlcy5oPgo+ID4+ICNpbmNsdWRlIDxncnViL21hY2hpbmUvaWVlZTEyNzUuaD4KPiA+
Pgo+ID4+ICsjZGVmaW5lIElFRUUxMjc1X0NFTExfSU5WQUxJRCAgICAgICAgICAoKGdydWJfaWVl
ZTEyNzVfY2VsbF90KSAtMSkKPiA+PiArI2RlZmluZSBJRUVFMTI3NV9DRUxMX05PVF9GT1VORCAg
ICAgICAgKChpbnQpIC03KQo+ID4KPiA+IFRoaXMgZGVmaW5pdGlvbiBsb29rcyBzdHJhbmdlIGFu
ZCBJIGFtIGFsbW9zdCBjZXJ0YWluIGl0IHNob3VsZCBub3QgYmUKPiA+IGFuIGludCBidXQgYSAi
Z3J1Yl8iIHByZWZpeGVkIHR5cGUuLi4KPgo+IFN1cmUuIFdpbGwgdXNlIGl0IGxpa2UKPgo+ICNk
ZWZpbmUgSUVFRTEyNzVfQ0VMTF9OT1RfRk9VTkQgICAgICAgICgoZ3J1Yl9pbnQzMl90KSAtNykK
PiA+Cj4gPj4gKwo+ID4+ICNkZWZpbmUgR1JVQl9JRUVFMTI3NV9DRUxMX0ZBTFNFICAgICAgICgo
Z3J1Yl9pZWVlMTI3NV9jZWxsX3QpIDApCj4gPj4gI2RlZmluZSBHUlVCX0lFRUUxMjc1X0NFTExf
VFJVRSAgICAgICAgKChncnViX2llZWUxMjc1X2NlbGxfdCkgLTEpCj4gPj4KPiA+PiBkaWZmIC0t
Z2l0IGEvaW5jbHVkZS9ncnViL3Bvd2VycGMvaWVlZTEyNzUvaWVlZTEyNzUuaCBiL2luY2x1ZGUv
Z3J1Yi9wb3dlcnBjL2llZWUxMjc1L2llZWUxMjc1LmgKPiA+PiBpbmRleCA0ZWIyMDcwMTguLmI3
MGI4MTNmMiAxMDA2NDQKPiA+PiAtLS0gYS9pbmNsdWRlL2dydWIvcG93ZXJwYy9pZWVlMTI3NS9p
ZWVlMTI3NS5oCj4gPj4gKysrIGIvaW5jbHVkZS9ncnViL3Bvd2VycGMvaWVlZTEyNzUvaWVlZTEy
NzUuaAo+ID4+IEBAIC0yOCw0ICsyOCwyNCBAQCB0eXBlZGVmIGdydWJfdWludDMyX3QgZ3J1Yl9p
ZWVlMTI3NV9jZWxsX3Q7Cj4gPj4gI2RlZmluZSBQUkl4R1JVQl9JRUVFMTI3NV9DRUxMX1QgUFJJ
eEdSVUJfVUlOVDMyX1QKPiA+PiAjZGVmaW5lIFBSSXVHUlVCX0lFRUUxMjc1X0NFTExfVCBQUkl1
R1JVQl9VSU5UMzJfVAo+ID4+Cj4gPj4gKyNpZmRlZiBfX3Bvd2VycGNfXwo+ID4+ICsKPiA+PiAr
ZXh0ZXJuIGludAo+ID4+ICtncnViX2llZWUxMjc1X3Rlc3QgKGNvbnN0IGNoYXIgKm5hbWUsIGdy
dWJfaWVlZTEyNzVfY2VsbF90ICptaXNzaW5nKTsKPiA+PiArCj4gPj4gK2V4dGVybiBpbnQKPiA+
PiArZ3J1Yl9pZWVlMTI3NV9wa3NfbWF4X29iamVjdF9zaXplIChncnViX3NpemVfdCAqcmVzdWx0
KTsKPiA+PiArCj4gPj4gK2V4dGVybiBpbnQKPiA+PiArZ3J1Yl9pZWVlMTI3NV9wa3NfcmVhZF9v
YmplY3QgKGdydWJfdWludDhfdCBjb25zdW1lciwgZ3J1Yl91aW50OF90ICpsYWJlbCwKPiA+PiAr
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGdydWJfc2l6ZV90IGxhYmVsX2xlbiwgZ3J1
Yl91aW50OF90ICpidWZmZXIsCj4gPj4gKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBn
cnViX3NpemVfdCBidWZmZXJfbGVuLCBncnViX3NpemVfdCAqZGF0YV9sZW4sCj4gPj4gKyAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICBncnViX3VpbnQzMl90ICpwb2xpY2llcyk7Cj4gPj4g
Kwo+ID4+ICtleHRlcm4gaW50Cj4gPj4gK2dydWJfaWVlZTEyNzVfcGtzX3JlYWRfc2J2YXIgKGdy
dWJfdWludDhfdCBzYnZhcmZsYWdzLCBncnViX3VpbnQ4X3Qgc2J2YXJ0eXBlLAo+ID4+ICsgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICBncnViX3VpbnQ4X3QgKmJ1ZmZlciwgZ3J1Yl9zaXpl
X3QgYnVmZmVyX2xlbiwKPiA+PiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgZ3J1Yl9z
aXplX3QgKmRhdGFfbGVuKTsKPiA+PiArI2VuZGlmCj4gPgo+ID4gUmV0dXJuIHR5cGVzIGRvZXMg
bm90IGxvb2sgcmlnaHQgZm9yIG1lLiBJIHRoaW5rIHlvdSBzaG91bGQgY2hlY2sKPiA+IElFRUUg
MTI3NSBzcGVjIGFuZCBjaG9vc2UgcHJvcGVyICJncnViXyIgcHJlZml4ZWQgdHlwZS4gU2FtZSBm
b3IKPiA+IHNvbWUgYXJncyBtZW1iZXJzLCBlLmcuIHJjLCB0eXBlcyBpbiB0aGVzZSBmdW5jdGlv
bnMuCj4KPiBTdXJlLiBJIHdpbGwgZG8gaXQuCgpUaGFuayB5b3UhCgo+IEkgZm9sbG93ZWQgdGhl
IGJlbG93IHR3byBmaWxlcyBhbmQgd3JvdGUgdGhlc2UgUEtTIGludGVyZmFjZXMuCj4KPiBpbmNs
dWRlL2dydWIvaWVlZTEyNzUvaWVlZTEyNzUuaAo+IGdydWItY29yZS9rZXJuL2llZWUxMjc1L2ll
ZWUxMjc1LmMKCkkgdGhpbmsgdGhpcyBzaG91bGQgYmUgZml4ZWQgdG9vLiBUaG91Z2ggaXQgY2Fu
IGJlIGRvbmUgbGF0ZXIuLi4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
