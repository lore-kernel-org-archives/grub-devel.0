Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 42324E674AD
	for <grub-devel@archiver.kernel.org>; Mon, 22 Dec 2025 13:06:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vXfbm-0006UV-IN; Mon, 22 Dec 2025 08:05:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vXfbk-0006Ty-Ff
 for grub-devel@gnu.org; Mon, 22 Dec 2025 08:05:52 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vXfbi-0003MI-57
 for grub-devel@gnu.org; Mon, 22 Dec 2025 08:05:52 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5BM414sb021355;
 Mon, 22 Dec 2025 13:05:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=X/gi+m
 lcKmFNtRPi1jbwdZNCrn6LVv55KUxJ/L6xj9w=; b=Nwyt4GEjcX9nqMo/chC3El
 0RcnMIfuugyM0gh4yp9M89eBUbNs6Wx8C4F+W+CkL++LWxXTx0cHbD9uJgLXtyxO
 mQE2q3KKKiuDAweDt7Osise0+UY+kP9KQ1QurKceFVVcUD6KgTBPrO1S+TvXcySc
 DrCd9B+0Tt0o+39KwpJX3guIOyU6anJ8N/W0U2dTdA8aRznYkbzSHxmjma2d//6B
 vYzEWxwY+hnIiRMKL5md9nr9H8oNBJhLA6gfqgQDEB2tbWjqtELhEQ7WiHOMPOFz
 dGphsbOc/Et6+IKUsu8Tf6H8VhdWPgnCbMDsGhvBxhF7A7vvrM3BfKa3ggI3SDWQ
 ==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4b5ketqtfu-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 22 Dec 2025 13:05:46 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5BMCR2xg030199;
 Mon, 22 Dec 2025 13:05:46 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4b66gxpabq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 22 Dec 2025 13:05:45 +0000
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com
 [10.20.54.101])
 by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5BMD5f6945613516
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 22 Dec 2025 13:05:41 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id CA90D2004B;
 Mon, 22 Dec 2025 13:05:41 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id EC47D20040;
 Mon, 22 Dec 2025 13:05:40 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.124.209.115])
 by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Mon, 22 Dec 2025 13:05:40 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.300.41.1.7\))
Subject: Re: [PATCH] appendedsig: Fix grub-mkimage with an unaligned appended
 signature size
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <20251222093607.hoexgsf5cxzesggm@tomti.i.net-space.pl>
Date: Mon, 22 Dec 2025 18:35:29 +0530
Cc: grub-devel@gnu.org, sridharm@linux.ibm.com, ssrish@linux.ibm.com
Message-Id: <7A1775D2-C3B6-43F5-AD98-E30AF7FB93C2@linux.ibm.com>
References: <20251203143036.30898-1-sudhakar@linux.ibm.com>
 <20251220134738.hs4bzvjtri7byio7@tomti.i.net-space.pl>
 <5301F063-3223-4AA9-878B-B63F7FE1DB20@linux.ibm.com>
 <20251222093607.hoexgsf5cxzesggm@tomti.i.net-space.pl>
To: Daniel Kiper <dkiper@net-space.pl>
X-Mailer: Apple Mail (2.3864.300.41.1.7)
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: OIUA0GEO1tB0ViNL9R-TSYKrMdhuX18R
X-Authority-Analysis: v=2.4 cv=Qdxrf8bv c=1 sm=1 tr=0 ts=6949422a cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=wP3pNCr1ah4A:10 a=VkNPw1HP01LnGYTKEx00:22
 a=VnNF1IyMAAAA:8 a=jT1jzK8o2ZFMzXl01DMA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: OIUA0GEO1tB0ViNL9R-TSYKrMdhuX18R
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMjIyMDExNiBTYWx0ZWRfX3Bk5AWAS20j9
 4VPpBszByI3PIMOLOAyVkvLaUdXphChUKqWJrdJAfhZZlakpYHhvjdwIxwW65plxgg/1zUKrzXR
 MaDOVr+m2PtvZyYic/iDSgsydUEW53D/KDLNoaSzoAtRHgs8JEAMdj/b2yedGqOIwAIaIVwJUaO
 k71alK2GOLARY0i8IV0xIYXEDnHxsYV668KaS8IUA3npABhUq5YphQ5R+z8VaNYhQmXUaumb41N
 uRr0Pj3wJDL8ubvdCfS9ysxSyakrBQoVPF8KV5Bz4NUTS4GfO6yrcvjBtxzjFa68RlPzRpv2wkj
 CToqWxCTKRWyf09BQISsEvIoXiqm0HkFfDCfZv0xIvyYrsxO0+6GJvMA6zix0ut7H0UMWzbFuSn
 iTDgmRe3J1me0qNTflnORxDtGPyx+zDfhJWYZysjtn3XnUIve/ewhZWmgz/S7TdMmy0jjafbbrE
 V8qDJo9KvgWktUB0C9Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-12-22_01,2025-12-22_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0 clxscore=1015
 priorityscore=1501 phishscore=0 impostorscore=0 adultscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2512120000 definitions=main-2512220116
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

Cgo+IE9uIDIyIERlYyAyMDI1LCBhdCAzOjA24oCvUE0sIERhbmllbCBLaXBlciA8ZGtpcGVyQG5l
dC1zcGFjZS5wbD4gd3JvdGU6Cj4gCj4gT24gU2F0LCBEZWMgMjAsIDIwMjUgYXQgMTA6NDA6MzVQ
TSArMDUzMCwgU3VkaGFrYXIgS3VwcHVzYW15IHdyb3RlOgo+Pj4gT24gMjAgRGVjIDIwMjUsIGF0
IDc6MTfigK9QTSwgRGFuaWVsIEtpcGVyIDxka2lwZXJAbmV0LXNwYWNlLnBsPiB3cm90ZToKPj4+
IE9uIFdlZCwgRGVjIDAzLCAyMDI1IGF0IDA4OjAwOjM2UE0gKzA1MzAsIFN1ZGhha2FyIEt1cHB1
c2FteSB3cm90ZToKPj4+PiBUaGUgZ3J1Yi1ta2ltYWdlIGRvZXMgbm90IGFkZCB6ZXJvIHBhZGRp
bmcgd2hlbiBjcmVhdGluZyBjb3JlLmVsZiB3aXRoIGFuCj4+Pj4gYXBwZW5kZWQgc2lnbmF0dXJl
IHNpemUgdGhhdCBpcyBub3QgYWxpZ25lZCB0byBhIG11bHRpcGxlIG9mIDQgYnl0ZXMuCj4+Pj4g
RmlybXdhcmUgaXMgdW5hYmxlIHRvIHJlYWQgdGhlIG1hZ2ljIHN0cmluZyAifk1vZHVsZSBzaWdu
YXR1cmUgYXBwZW5kZWR+Igo+Pj4+IGZyb20gY29yZS5lbGYuCj4+Pj4gCj4+Pj4gVG8gZml4IHRo
aXMsIHJvdW5kIGFuIGFwcGVuZGVkIHNpZ25hdHVyZSBzaXplICsgYXBwZW5kZWQgc2lnbmF0dXJl
IEVMRiBub3RlCj4+Pj4gc2l6ZSB1cCB0byB0aGUgbmVhcmVzdCBtdWx0aXBsZSBvZiBhIDQtYnl0
ZSBhbGlnbm1lbnQgYW5kIHRydW5jYXRlIGl0IHRvIHRoZQo+Pj4+IGFwcGVuZGVkIHNpZ25hdHVy
ZSBzaXplLgo+Pj4+IAo+Pj4+IEV4YW1wbGU6Cj4+Pj4gZ3J1Yi1ta2ltYWdlIC1PIHBvd2VycGMt
aWVlZTEyNzUgLW8gY29yZS5lbGYgLWQgZ3J1Yi1jb3JlIC1wIC9ncnViMiAteCBcCj4+Pj4ga2Vy
bmVsLmRlciAtLWFwcGVuZGVkLXNpZ25hdHVyZS1zaXplIDQ5MCAuLi4KPj4+PiAKPj4+PiBTaWdu
ZWQtb2ZmLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+Cj4+
Pj4gLS0tCj4+Pj4gdXRpbC9ncnViLW1raW1hZ2V4eC5jIHwgOCArKysrKysrLQo+Pj4+IDEgZmls
ZSBjaGFuZ2VkLCA3IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKPj4+PiAKPj4+PiBkaWZm
IC0tZ2l0IGEvdXRpbC9ncnViLW1raW1hZ2V4eC5jIGIvdXRpbC9ncnViLW1raW1hZ2V4eC5jCj4+
Pj4gaW5kZXggN2ZlMmUzNWU2Li4wN2E4MGEzNmQgMTAwNjQ0Cj4+Pj4gLS0tIGEvdXRpbC9ncnVi
LW1raW1hZ2V4eC5jCj4+Pj4gKysrIGIvdXRpbC9ncnViLW1raW1hZ2V4eC5jCj4+Pj4gQEAgLTI0
OCw3ICsyNDgsMTMgQEAgU1VGRklYIChncnViX21raW1hZ2VfZ2VuZXJhdGVfZWxmKSAoY29uc3Qg
c3RydWN0IGdydWJfaW5zdGFsbF9pbWFnZV90YXJnZXRfZGVzYwo+Pj4+ICBpZiAoYXBwc2lnX3Np
emUpCj4+Pj4gICAgewo+Pj4+ICAgICAgcGhudW0rKzsKPj4+PiAtICAgICAgZm9vdGVyX3NpemUg
Kz0gQUxJR05fVVAgKHNpemVvZiAoc3RydWN0IGdydWJfYXBwZW5kZWRfc2lnbmF0dXJlX25vdGUp
LCA0KTsKPj4+PiArICAgICAgLyoKPj4+PiArICAgICAgICogUm91bmRzIGEgYXBwZW5kZWQgc2ln
bmF0dXJlIHNpemUgKyBhcHBlbmRlZCBzaWduYXR1cmUgbm90ZSBzaXplIHVwIHRvCj4+Pj4gKyAg
ICAgICAqIHRoZSBuZWFyZXN0IG11bHRpcGxlIG9mIGEgNC1ieXRlIGFsaWdubWVudC4KPj4+PiAr
ICAgICAgICovCj4+Pj4gKyAgICAgIGZvb3Rlcl9zaXplICs9IEFMSUdOX1VQIChzaXplb2YgKHN0
cnVjdCBncnViX2FwcGVuZGVkX3NpZ25hdHVyZV9ub3RlKSArIGFwcHNpZ19zaXplLCA0KTsKPj4+
PiArICAgICAgLyogVHJ1bmNhdGluZyB0byBhcHBlbmRlZCBzaWduYXR1cmUgc2l6ZS4gKi8KPj4+
PiArICAgICAgZm9vdGVyX3NpemUgLT0gYXBwc2lnX3NpemU7Cj4+PiAKPj4+IFNob3VsZCBub3Qg
dGhpcyBiZQo+Pj4gCj4+PiBmb290ZXJfc2l6ZSArPSBBTElHTl9VUCAoc2l6ZW9mIChzdHJ1Y3Qg
Z3J1Yl9hcHBlbmRlZF9zaWduYXR1cmVfbm90ZSksIDQpOwo+Pj4gYXBwc2lnX3NpemUgKz0gQUxJ
R05fVVAgKGFwcHNpZ19zaXplLCA0KTsKPj4+IAo+Pj4gPwo+PiAKPj4gVGhhbmsgeW91IERhbmll
bCBmb3IgdGhlIHJldmlldy4KPj4gCj4+IERpZCB5b3UgbWVhbnQgZm9vdGVyX3NpemUgKz0gQUxJ
R05fVVAgKGFwcHNpZ19zaXplLCA0KTsgaWYgeWVzLCB0aGVuIGl0IHNob3VsZCBiZSBsaWtlCj4+
IAo+PiBmb290ZXJfc2l6ZSArPSBBTElHTl9VUCAoc2l6ZW9mIChzdHJ1Y3QgZ3J1Yl9hcHBlbmRl
ZF9zaWduYXR1cmVfbm90ZSksIDQpOwo+PiBmb290ZXJfc2l6ZSArPSBBTElHTl9VUCAoYXBwc2ln
X3NpemUsIDQpOwo+PiBmb290ZXJfc2l6ZSAtPSBhcHBzaWdfc2l6ZTsKPiAKPiBUaGlzIHN1YnRy
YWN0aW9uIG1ha2VzIG1lIHZlcnkgc3VzcGljaW91cy4gU29tZXRoaW5nIGlzIG9mZiBvciBub3QK
PiBzdWZmaWNpZW50bHkgZXhwbGFpbmVkLiBFLmcuIHRoZSBjb21taXQgbWVzc2FnZSBkb2VzIG5v
dCBzYXkgYW55dGhpbmcKPiB3aGljaCBwYXJ0IG9mIEVMRiBmaWxlIGhhcyB0byBiZSBhbGlnbmVk
LgoKU29ycnkgRGFuaWVsLiBJIHdpbGwgY29ycmVjdCB0aGUgY29tbWl0IG1lc3NhZ2UgYW5kIGFk
ZCB0aGUgcHJvcGVyIGNvbW1lbnRzIGZvciBzdWJ0cmFjdGlvbi4KCldlIHNob3VsZCBtYW51YWxs
eSB0cnVuY2F0ZSB0aGUgY29yZSBJbWFnZSB3aXRoIGFwcHNpZ19zaXplIGFmdGVyIGNyZWF0aW5n
IHRoZSBjb3JlIGltYWdlIGJlZm9yZSBzaWduaW5nIGl0CmlmIHdlIGRvIG5vdCBzdWJ0cmFjdCB0
aGUgYXBwc2lnX3NpemUgd2l0aCBmb290ZXJfc2l6ZS4KCkV4YW1wbGU6CgpncnViLW1raW1hZ2Ug
LU8gcG93ZXJwYy1pZWVlMTI3NSAtbyAuL2NvcmUuZWxmIC1kIGdydWItY29yZSAtcCAvZ3J1YjIg
LXggXAogICBrZXJuZWwuZGVyIC0tYXBwZW5kZWQtc2lnbmF0dXJlLXNpemUgNDkwIC4uLgoKdHJ1
bmNhdGUgLXMgLTQ5MCAuL2NvcmUuZWxmCgpzaWduLWZpbGUgU0hBMjU2IC4vZ3J1Yi5rZXkgLi9n
cnViLnBlbSAuL2NvcmUuZWxmIC4vY29yZS5lbGYuc2lnbmVkCgoKSWYgc3VidHJhY3QgdGhlIGFw
cHNpZ19zaXplIGZyb20gdGhlIGZvb3Rlcl9zaXplLCB0aGVuIGl0IHJlZHVjZSBvbmUgc3RlcCBm
b3IgR1JVQiBpbWFnZSBzaWduaW5nLgoKRXhhbXBsZToKCmdydWItbWtpbWFnZSAtTyBwb3dlcnBj
LWllZWUxMjc1IC1vIC4vY29yZS5lbGYgLWQgZ3J1Yi1jb3JlIC1wIC9ncnViMiAteCBcCiAgIGtl
cm5lbC5kZXIgLS1hcHBlbmRlZC1zaWduYXR1cmUtc2l6ZSA0OTAgLi4uCgpzaWduLWZpbGUgU0hB
MjU2IC4vZ3J1Yi5rZXkgLi9ncnViLnBlbSAuL2NvcmUuZWxmIC4vY29yZS5lbGYuc2lnbmVkCgpU
aGFua3MsClN1ZGhha2FyIAo+IAo+IERhbmllbAoKCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVs
QGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAo=
