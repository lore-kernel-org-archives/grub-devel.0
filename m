Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B9E81CAC59A
	for <grub-devel@archiver.kernel.org>; Wed, 17 Sep 2025 17:09:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uyvdv-0001do-Cv; Wed, 17 Sep 2025 13:08:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1uyvdq-0001dG-KA
 for grub-devel@gnu.org; Wed, 17 Sep 2025 13:08:27 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1uyvdo-0001j4-Hp
 for grub-devel@gnu.org; Wed, 17 Sep 2025 13:08:26 -0400
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 58HADBq3011009;
 Wed, 17 Sep 2025 17:08:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=HeeX0h
 IVS47OyQhJWNVvzvqkRWgS/SRDY592vZPPEvE=; b=tn6xc2JvTGkbEIE8WpwHfl
 eBaE0wIQPM6lS1z+7JLKWcYalFWlqDRyksH0pCmGk2x49W6/PmOm8OXHdSf+ekwp
 C8TM/qRhFSudi4sUko1uweDtA6drIYYRpNHKXnVEvq2sci3fEi6pvpv0FO2bQ+gT
 vk80Cf39EozAtqNhJYORuhP+2mEjN3YgMHX0FjJOG3kw+silPqYPz71+1ZzUaMHv
 ZUYX4WN18WTytOcTnsUMAX5ZALpHjN54Y7s8aY3mY48AP+KTWqCki20a1ppV1uqH
 xDhiePIIdeeILbQYbrbQtHeyHSblBnHExf7tRP6d/QZy3R3DJoiRoMfSLV8cvbCw
 ==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 497g4ncwnf-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 17 Sep 2025 17:08:19 +0000 (GMT)
Received: from m0360072.ppops.net (m0360072.ppops.net [127.0.0.1])
 by pps.reinject (8.18.1.12/8.18.0.8) with ESMTP id 58HGxUlA014400;
 Wed, 17 Sep 2025 17:08:19 GMT
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 497g4ncwnd-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 17 Sep 2025 17:08:19 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 58HGq2aT029498;
 Wed, 17 Sep 2025 17:08:18 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 495kb12j1h-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 17 Sep 2025 17:08:18 +0000
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com
 [10.39.53.230])
 by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 58HH8I8T35127780
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 17 Sep 2025 17:08:18 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 451825805F;
 Wed, 17 Sep 2025 17:08:18 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id E9FFB58054;
 Wed, 17 Sep 2025 17:08:17 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 17 Sep 2025 17:08:17 +0000 (GMT)
MIME-Version: 1.0
Date: Wed, 17 Sep 2025 22:38:17 +0530
From: Avnish Chouhan <avnish@linux.ibm.com>
To: mchang@suse.com
Cc: grub-devel@gnu.org, ngompa13@gmail.com, mlewando@redhat.com, Daniel
 Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH v2 4/9] util/grub-editenv: wire set_variables to optional
 fs_envblk
In-Reply-To: <mailman.4164.1757927381.1199.grub-devel@gnu.org>
References: <mailman.4164.1757927381.1199.grub-devel@gnu.org>
Message-ID: <1104d0ab4db1fff449129f11a64babf2@linux.ibm.com>
X-Sender: avnish@linux.ibm.com
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=MN5gmNZl c=1 sm=1 tr=0 ts=68caeb03 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=yJojWOMRYYMA:10 a=mDV3o1hIAAAA:8 a=iox4zFpeAAAA:8
 a=pGLkceISAAAA:8 a=20KFwNOVAAAA:8 a=VnNF1IyMAAAA:8 a=Rwh8t-ncypdA0Sk6tXkA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=WzC6qhA0u3u7Ye7llzcV:22
X-Proofpoint-GUID: XY86sMo09p5q8OH7e7VUP1nFOAjFl3hQ
X-Proofpoint-ORIG-GUID: 52kvlcpB938-rQhMN8WIdvopOy2usF0r
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwOTE2MDIwNCBTYWx0ZWRfX/KkfW+UnVl+R
 uMts9wjz32LLozG0N5wuRrbl3vJg5PieG3qD5KdJXxtZXkLWvPL7mFWADeXmxkVJ/4Pet/tqYyh
 20U0u+XJ/dKZKsWn9ydwvm4syIQYLVHVbsejWez2CdkUwoPg7uiSqmTTecbmaA+Hba4/p6gvzpr
 M1zVjkk/xeoWRgqjMSG9zTk2nb3U8a0MdfTbAH+OiyQTCm4Imvnq9dInQep0OukSZlC8pr0z2tg
 iL9V4spL2+8dmr2VLd1zZbC0lkOl5BydIysG1ce2DrEiv3cC+g6oQzliKlIel8VooT6DTtpP8cs
 OELPzb/sTGG7BVtouevY6ij4aPRkF2jaLA3k1h4XbnOnqWc+lwJKGSvYGMlpn8mDsE2fUrPuPg5
 c80VVmXW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-09-17_01,2025-09-17_02,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 priorityscore=1501 bulkscore=0 impostorscore=0
 malwarescore=0 adultscore=0 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2507300000 definitions=main-2509160204
Received-SPF: pass client-ip=148.163.158.5; envelope-from=avnish@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gMjAyNS0wOS0xNSAxNDozOSwgZ3J1Yi1kZXZlbC1yZXF1ZXN0QGdudS5vcmcgd3JvdGU6Cj4g
TWVzc2FnZTogMQo+IERhdGU6IE1vbiwgMTUgU2VwIDIwMjUgMTc6MDg6NDMgKzA4MDAKPiBGcm9t
OiBNaWNoYWVsIENoYW5nIDxtY2hhbmdAc3VzZS5jb20+Cj4gVG86IFRoZSBkZXZlbG9wbWVudCBv
ZiBHTlUgR1JVQiA8Z3J1Yi1kZXZlbEBnbnUub3JnPgo+IENjOiBOZWFsIEdvbXBhIDxuZ29tcGEx
M0BnbWFpbC5jb20+LAlNYXJ0YSBMZXdhbmRvd3NrYQo+IAk8bWxld2FuZG9AcmVkaGF0LmNvbT4K
PiBTdWJqZWN0OiBbUEFUQ0ggdjIgNC85XSB1dGlsL2dydWItZWRpdGVudjogd2lyZSBzZXRfdmFy
aWFibGVzIHRvCj4gCW9wdGlvbmFsIGZzX2VudmJsawo+IE1lc3NhZ2UtSUQ6IDwyMDI1MDkxNTA5
MDg0OC4xMzE5MzctNS1tY2hhbmdAc3VzZS5jb20+Cj4gCj4gVGhpcyBwYXRjaCBjaGFuZ2VzIHNl
dF92YXJpYWJsZXMgc28gdGhhdCBpdCBjYW4gdXNlIGFuIGV4dGVybmFsCj4gZW52aXJvbm1lbnQg
YmxvY2sgd2hlbiBvbmUgaXMgcHJlc2VudC4gVGhlIHZhcmlhYmxlIG5leHRfZW50cnkgaXMKPiB3
cml0dGVuIGludG8gdGhlIGV4dGVybmFsIGJsb2NrLCBlbnZfYmxvY2sgaXMgdHJlYXRlZCBhcyBy
ZWFkIG9ubHksIGFuZAo+IGFsbCBvdGhlciB2YXJpYWJsZXMgYXJlIHdyaXR0ZW4gaW50byB0aGUg
bm9ybWFsIGZpbGUgYmFzZWQgZW52YmxrLgo+IAo+IEEgY2xlYW51cCBzdGVwIGlzIGFkZGVkIHRv
IGhhbmRsZSBjYXNlcyB3aGVyZSBHUlVCIGF0IHJ1bnRpbWUgd3JpdGVzCj4gdmFyaWFibGVzIGlu
dG8gdGhlIGV4dGVybmFsIGJsb2NrIGJlY2F1c2UgZmlsZSBiYXNlZCB1cGRhdGVzIGFyZSBub3QK
PiBzYWZlIG9uIGEgY29weSBvbiB3cml0ZSBmaWxlc3lzdGVtIHN1Y2ggYXMgQnRyZnMuIEZvciBl
eGFtcGxlLCB0aGUKPiBzYXZlZGVmYXVsdCBjb21tYW5kIGNhbiB1cGRhdGUgc2F2ZWRfZW50cnks
IGFuZCBvbiBCdHJmcyBHUlVCIHdpbGwgCj4gcGxhY2UKPiB0aGF0IHVwZGF0ZSBpbiB0aGUgZXh0
ZXJuYWwgYmxvY2sgaW5zdGVhZCBvZiB0aGUgZmlsZSBlbnZibGsuIElmIGFuCj4gb2xkZXIgY29w
eSByZW1haW5zIGluIHRoZSBleHRlcm5hbCBibG9jaywgaXQgd291bGQgb3ZlcnJpZGUgdGhlIG5l
d2VyCj4gdmFsdWUgZnJvbSB0aGUgZmlsZSBlbnZibGsgd2hlbiBHUlVCIGZpcnN0IGxvYWRzIHRo
ZSBmaWxlIGFuZCB0aGVuCj4gYXBwbGllcyB0aGUgZXh0ZXJuYWwgYmxvY2sgb24gdG9wIG9mIGl0
LiBUbyBhdm9pZCB0aGlzLCB3aGVuZXZlciBhCj4gdmFyaWFibGUgaXMgdXBkYXRlZCBpbiB0aGUg
ZmlsZSBlbnZibGssIGFueSBzYW1lIG5hbWVkIGtleSBpbiB0aGUKPiBleHRlcm5hbCBibG9jayBp
cyBkZWxldGVkLgo+IAo+IFNpZ25lZC1vZmYtYnk6IE1pY2hhZWwgQ2hhbmcgPG1jaGFuZ0BzdXNl
LmNvbT4KPiAtLS0KPiAgdXRpbC9ncnViLWVkaXRlbnYuYyB8IDU1ICsrKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKystLQo+ICAxIGZpbGUgY2hhbmdlZCwgNTMgaW5zZXJ0
aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKPiAKPiBkaWZmIC0tZ2l0IGEvdXRpbC9ncnViLWVkaXRl
bnYuYyBiL3V0aWwvZ3J1Yi1lZGl0ZW52LmMKPiBpbmRleCAyNmE4MWQyZDAuLmQ0N2FkZWI1ZSAx
MDA2NDQKPiAtLS0gYS91dGlsL2dydWItZWRpdGVudi5jCj4gKysrIGIvdXRpbC9ncnViLWVkaXRl
bnYuYwo+IEBAIC0zOTQsMTIgKzM5NCwzMyBAQCBmc19lbnZibGtfd3JpdGUgKGdydWJfZW52Ymxr
X3QgZW52YmxrKQo+ICAgIGZjbG9zZSAoZnApOwo+ICB9Cj4gCj4gK3N0cnVjdCB2YXJfbG9va3Vw
X2N0eCB7Cj4gKyAgY29uc3QgY2hhciAqdmFybmFtZTsKPiArICBib29sIGZvdW5kOwo+ICt9Owo+
ICsKPiArc3RhdGljIGludAo+ICt2YXJfbG9va3VwX2l0ZXIgKGNvbnN0IGNoYXIgKnZhcm5hbWUs
IGNvbnN0IGNoYXIgKnZhbHVlIF9fYXR0cmlidXRlX18KPiAoKHVudXNlZCkpLCB2b2lkICpob29r
X2RhdGEpCj4gK3sKPiArICBzdHJ1Y3QgdmFyX2xvb2t1cF9jdHggKmN0eCA9IChzdHJ1Y3QgdmFy
X2xvb2t1cF9jdHggKilob29rX2RhdGE7CgpIaSBNaWNoYWVsLAoKTWlzc2luZyBhIHNwYWNlIGJl
Zm9yZSAiaG9va19kYXRhOyIKClRoYW5rIHlvdSEKClJlZ2FyZHMsCkF2bmlzaCBDaG91aGFuCgoq
KioqCgpSZXZpZXdlZC1ieTrCoEF2bmlzaMKgQ2hvdWhhbsKgPGF2bmlzaEBsaW51eC5pYm0uY29t
PgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
