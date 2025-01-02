Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 33292E77188
	for <grub-devel@archiver.kernel.org>; Thu,  2 Jan 2025 13:22:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tTL9T-0005EQ-Km; Thu, 02 Jan 2025 08:22:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tTL9P-0005E6-KW
 for grub-devel@gnu.org; Thu, 02 Jan 2025 08:22:11 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tTL9N-0004yR-O5
 for grub-devel@gnu.org; Thu, 02 Jan 2025 08:22:11 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 501NN8Fe021287;
 Thu, 2 Jan 2025 13:22:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=i9Qmc5
 tRXBnPASTTFvm/l3dK3/8scWpBcniPyRKSpUo=; b=ipl6iNWqcYLHVe48hpjFXw
 6EsysoiQcefj1naIk2qDZUTgvvXF4cx1X9d53XHPdc90B0FYVNPE8zBC1g2Rmi48
 xoccJXDTDXRPkT/HiZHKRVjS14gKTagbmiT4lkyAwbIPCFYm2Uewgw7d1xfrmR4q
 HPAIR3jyHKwZsOHq9KywutY5DU22jaAMTLdER2llj+awwtTZtpwYDgj75DVgY0kD
 cp14yo4tTiFEbZ5RRemLK/E9syo2DK3VpKeF2eJKQP8rvzCNNsy8ApgPVVJiiBoi
 44a6m23+rCK+XztlskdihPcXc7u/apbkNCjMI2brQp6s+wnCaWeLZn3Oa6oCt42w
 ==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 43w764bdh7-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 02 Jan 2025 13:22:06 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 502AG3NQ004355;
 Thu, 2 Jan 2025 13:22:06 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 43twvk1xen-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 02 Jan 2025 13:22:06 +0000
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com
 [10.39.53.230])
 by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 502DM5KD29950530
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 2 Jan 2025 13:22:05 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 226B05805A;
 Thu,  2 Jan 2025 13:22:05 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 3E92F58054;
 Thu,  2 Jan 2025 13:22:04 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Thu,  2 Jan 2025 13:22:04 +0000 (GMT)
Message-ID: <b435a158-adce-494e-a7b5-d6c0f9b9284d@linux.ibm.com>
Date: Thu, 2 Jan 2025 08:22:03 -0500
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 18/21] ieee1275: set use_static_keys flag
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>, grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, avnish@linux.ibm.com,
 nayna@linux.ibm.com, ssrish@linux.ibm.com
References: <20241218145647.1390837-1-sudhakar@linux.ibm.com>
 <20241218145647.1390837-19-sudhakar@linux.ibm.com>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20241218145647.1390837-19-sudhakar@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: 9J09ECxX3BtDmKVNA-i9tts8YGKEhoue
X-Proofpoint-ORIG-GUID: 9J09ECxX3BtDmKVNA-i9tts8YGKEhoue
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-15_01,2024-10-11_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0
 spamscore=0 mlxscore=0 suspectscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 mlxlogscore=999 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2411120000 definitions=main-2501020114
Received-SPF: pass client-ip=148.163.158.5; envelope-from=stefanb@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=-0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

CgpPbiAxMi8xOC8yNCA5OjU2IEFNLCBTdWRoYWthciBLdXBwdXNhbXkgd3JvdGU6Cj4gaWYgc2Vj
dXJlIGJvb3QgZW5hYmxlZCB3aXRoIFBLUywgaXQgc2V0IHRoZSB1c2Vfc3RhdGljX2tleXMgZmxh
ZwoKSSB3YXMgbm90IHN1cmUgYXQgdGhpcyBwb2ludCB3aGF0IHRoZSBwYXRjaCBhY3R1YWxseSBk
b2VzIHNvIEkgCnJlZm9ybXVsYXRlZCBpdCBhIGJpdC4gSSB3b3VsZCBzdGFydCB0aGUgcGF0Y2gg
ZGVzY3JpcHRpb24gd2l0aCB0aGUgCnJlYXNvbiB3aHkgeW91IGFyZSBpbnRyb2R1Y2luZyB0aGUg
dXNlX3N0YXRpY19rZXk6CgpJbnRyb2R1Y2UgdGhlIHVzZV9zdGF0aWNfa2V5cyBmbGFnIHRvIGlu
ZGljYXRlIHRoYXQgc3RhdGljIGtleXMgYXJlIHRvIApiZSB1c2VkIHJhdGhlciB0aGFuIGtleXMg
ZnJvbSB0aGUgUEtTIHN0b3JhZ2UncyBEQiB2YXJpYWJsZS4gVGhpcyAKdmFyaWFibGUgaXMgc2V0
IHdoZW4gU2VjdXJlIEJvb3QgaXMgZW5hYmxlZCB3aXRoIFBLUyBidXQgdGhlIERCIHZhcmlhYmxl
IAppcyBub3QgcHJlc2VudCBpbiB0aGUgUEtTIHN0b3JhZ2UuIFRoZSBhcHBlbmRlZHNpZyBtb2R1
bGUgd291bGQgdXNlIHRoaXMgCnZhcmlhYmxlIHRvIGV4dHJhY3QgdGhlIGRlZmF1bHQgREIga2V5
cyBmcm9tIHRoZSBFTEYgbm90ZSBhbmQgc3RvcmUgdGhlIAprZXlzIGZvdW5kIHRoZXJlIGluIHRo
ZSB0cnVzdGVkbGlzdC4uLiBvciBzb21ldGhpbmcgbGlrZSB0aGlzLgoKCj4gd2hlbiBEQiB2YXJp
YWJsZSBpcyBub3QgcHJlc2VudCBpbiBQS1Mgc3RvcmFnZSBhbmQgdGhlIGFwcGVuZGVkc2lnICht
b2R1bGUpCj4gd291bGQgdXNlIGl0IGxhdGVyIHRvIGV4dHJhY3QgdGhlIGRlZmF1bHQgREIga2V5
J3MgZnJvbSBFTEYgTm90ZSBhbmQKPiBzdG9yZSBpdCBpbiB0cnVzdGVkbGlzdC4KPiAKPiBTaWdu
ZWQtb2ZmLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+Cj4g
LS0tCj4gICBncnViLWNvcmUva2Vybi9pZWVlMTI3NS9wbGF0Zm9ybV9rZXlzdG9yZS5jIHwgMTUg
KysrKysrKysrKysrKystCj4gICBpbmNsdWRlL2dydWIvcGxhdGZvcm1fa2V5c3RvcmUuaCAgICAg
ICAgICAgIHwgMTIgKysrKysrKy0tLS0tCj4gICAyIGZpbGVzIGNoYW5nZWQsIDIxIGluc2VydGlv
bnMoKyksIDYgZGVsZXRpb25zKC0pCj4gCj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL2ll
ZWUxMjc1L3BsYXRmb3JtX2tleXN0b3JlLmMgYi9ncnViLWNvcmUva2Vybi9pZWVlMTI3NS9wbGF0
Zm9ybV9rZXlzdG9yZS5jCj4gaW5kZXggMWM1NjRkNWRhLi5kZGMxMWFmZDkgMTAwNjQ0Cj4gLS0t
IGEvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvcGxhdGZvcm1fa2V5c3RvcmUuYwo+ICsrKyBiL2dy
dWItY29yZS9rZXJuL2llZWUxMjc1L3BsYXRmb3JtX2tleXN0b3JlLmMKPiBAQCAtMzQsNyArMzQs
MTEgQEAKPiAgIC8qIFBsYXRmb3JtIEtleXN0b3JlICovCj4gICBzdGF0aWMgZ3J1Yl9zaXplX3Qg
cGtzX21heF9vYmplY3Rfc2l6ZTsKPiAgIGdydWJfdWludDhfdCBncnViX3VzZV9wbGF0Zm9ybV9r
ZXlzdG9yZSA9IDA7Cj4gLWdydWJfcGtzX3QgZ3J1Yl9wbGF0Zm9ybV9rZXlzdG9yZSA9IHsgLmRi
ID0gTlVMTCwgLmRieCA9IE5VTEwsIC5kYl9lbnRyaWVzID0gMCwgLmRieF9lbnRyaWVzID0gMCB9
Owo+ICtncnViX3Brc190IGdydWJfcGxhdGZvcm1fa2V5c3RvcmUgPSB7IC5kYiA9IE5VTEwsCj4g
KyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgLmRieCA9IE5VTEwsCj4gKyAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgLmRiX2VudHJpZXMgPSAwLAo+ICsg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIC5kYnhfZW50cmllcyA9IDAsCj4g
KyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgLnVzZV9zdGF0aWNfa2V5cyA9
IDAgfTsKClVzZSBmYWxzZQoKPiAgIAo+ICAgLyogY29udmVydHMgdGhlIGVzbCBkYXRhIGludG8g
dGhlIEVTTCAqLwo+ICAgc3RhdGljIGdydWJfZXNsX3QgKgo+IEBAIC0zMTYsNiArMzIwLDE1IEBA
IGdydWJfcGxhdGZvcm1fa2V5c3RvcmVfaW5pdCAodm9pZCkKPiAgICAgICAgIC8qIERCICovCj4g
ICAgICAgICByYyA9IGdydWJfcmVhZF9zZWN1cmVfYm9vdF92YXJpYWJsZXMgKDAsIERCLCAmZ3J1
Yl9wbGF0Zm9ybV9rZXlzdG9yZS5kYiwKPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgJmdydWJfcGxhdGZvcm1fa2V5c3RvcmUuZGJfZW50cmllcyk7Cj4gKyAg
ICAgIGlmIChyYyA9PSBQS1NfT0JKRUNUX05PVF9GT1VORCkKPiArICAgICAgICB7Cj4gKyAgICAg
ICAgICByYyA9IEdSVUJfRVJSX05PTkU7Cj4gKyAgICAgICAgICAvKgo+ICsgICAgICAgICAgICog
REIgdmFyaWFibGUgd29uJ3QgYmUgYXZhaWxhYmxlIGJ5IGRlZmF1bHQgaW4gUEtTLgoKVGhlIERC
IHZhcmlhYmxlLgoKPiArICAgICAgICAgICAqIFNvLCBpdCB3aWxsIGxvYWRzIHRoZSBEZWZhdWx0
IEtleXMgZnJvbSBFTEYgTm90ZSAqLwoKcy9sb2Fkcy9sb2FkCi0+IElmIGl0IGlzIG5vdCBhdmFp
bGFibGUgbG9hZCB0aGUgZGVmYXVsdCBrZXlzIGZyb20gdGhlIEVMRiBub2RlICg/KQoKCj4gKyAg
ICAgICAgICBncnViX3BsYXRmb3JtX2tleXN0b3JlLnVzZV9zdGF0aWNfa2V5cyA9IDE7Cj4gKyAg
ICAgICAgfQo+ICsKPiAgICAgICAgIGlmIChyYyA9PSBHUlVCX0VSUl9OT05FKQo+ICAgICAgICAg
ICB7Cj4gICAgICAgICAgICAgLyogREJYICovCj4gZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9w
bGF0Zm9ybV9rZXlzdG9yZS5oIGIvaW5jbHVkZS9ncnViL3BsYXRmb3JtX2tleXN0b3JlLmgKPiBp
bmRleCA3YTczNzg5MjYuLmIzMzNkYjdmZCAxMDA2NDQKPiAtLS0gYS9pbmNsdWRlL2dydWIvcGxh
dGZvcm1fa2V5c3RvcmUuaAo+ICsrKyBiL2luY2x1ZGUvZ3J1Yi9wbGF0Zm9ybV9rZXlzdG9yZS5o
Cj4gQEAgLTQ5LDYgKzQ5LDcgQEAKPiAgICNkZWZpbmUgR1JVQl9VVUlEX1NJWkUgMTYKPiAgICNk
ZWZpbmUgR1JVQl9NQVhfSEFTSF9TSVpFIDY0Cj4gICAKPiArdHlwZWRlZiBncnViX3VpbnQ4X3Qg
Z3J1Yl9ib29sX3Q7CgpUaGlzIHdvdWxkIGJlIGEgY2FuZGlkYXRlIGZvciB0eXBlcy5oLiB0ZXJt
L3RwYXJhbS5jIGFscmVhZHkgZGVmaW5lcyBpdCAKYXMgY2hhci4gYm9vbCBhbHNvIGFscmVhZHkg
ZXhpc3RzIGFuZCBpcyBhbHNvIHVzZWQgaW4gc29tZSBwbGFjZXMuCgo+ICAgdHlwZWRlZiBzdHJ1
Y3QgZ3J1Yl91dWlkIGdydWJfdXVpZF90Owo+ICAgdHlwZWRlZiBzdHJ1Y3QgZ3J1Yl9lc2QgZ3J1
Yl9lc2RfdDsKPiAgIHR5cGVkZWYgc3RydWN0IGdydWJfZXNsIGdydWJfZXNsX3Q7Cj4gQEAgLTIw
NywxMCArMjA4LDExIEBAIHN0cnVjdCBncnViX3Brc19zZAo+ICAgLyogVGhlIHN0cnVjdHVyZSBv
ZiBhIFBLUy4qLwo+ICAgc3RydWN0IGdydWJfcGtzCj4gICB7Cj4gLSAgZ3J1Yl9wa3Nfc2RfdCAq
ZGI7ICAgICAgICAvKiBzaWduYXR1cmUgZGF0YWJhc2UgKi8KPiAtICBncnViX3Brc19zZF90ICpk
Yng7ICAgICAgIC8qIGZvcmJpZGRlbiBzaWduYXR1cmUgZGF0YWJhc2UgKi8KPiAtICBncnViX3Np
emVfdCBkYl9lbnRyaWVzOyAgIC8qIHNpemUgb2Ygc2lnbmF0dXJlIGRhdGFiYXNlICovCj4gLSAg
Z3J1Yl9zaXplX3QgZGJ4X2VudHJpZXM7ICAvKiBzaXplIG9mIGZvcmJpZGRlbiBzaWduYXR1cmUg
ZGF0YWJhc2UgKi8KPiArICBncnViX3Brc19zZF90ICpkYjsgICAgICAgICAgLyogc2lnbmF0dXJl
IGRhdGFiYXNlICovCj4gKyAgZ3J1Yl9wa3Nfc2RfdCAqZGJ4OyAgICAgICAgIC8qIGZvcmJpZGRl
biBzaWduYXR1cmUgZGF0YWJhc2UgKi8KPiArICBncnViX3NpemVfdCBkYl9lbnRyaWVzOyAgICAg
Lyogc2l6ZSBvZiBzaWduYXR1cmUgZGF0YWJhc2UgKi8KPiArICBncnViX3NpemVfdCBkYnhfZW50
cmllczsgICAgLyogc2l6ZSBvZiBmb3JiaWRkZW4gc2lnbmF0dXJlIGRhdGFiYXNlICovCj4gKyAg
Z3J1Yl9ib29sX3QgdXNlX3N0YXRpY19rZXlzOy8qIGZsYWcgdG8gaW5kaWNhdGUgdXNlIG9mIHN0
YXRpYyBrZXlzICovCj4gICB9IEdSVUJfUEFDS0VEOwo+ICAgCj4gICAjaWZkZWYgX19wb3dlcnBj
X18KPiBAQCAtMjI1LDcgKzIyNyw3IEBAIGV4dGVybiBncnViX3Brc190IEVYUE9SVF9WQVIoZ3J1
Yl9wbGF0Zm9ybV9rZXlzdG9yZSk7Cj4gICAjZWxzZQo+ICAgCj4gICAjZGVmaW5lIGdydWJfdXNl
X3BsYXRmb3JtX2tleXN0b3JlCTAKPiAtZ3J1Yl9wa3NfdCBncnViX3BsYXRmb3JtX2tleXN0b3Jl
ID0ge05VTEwsIE5VTEwsIDAsIDB9Owo+ICtncnViX3Brc190IGdydWJfcGxhdGZvcm1fa2V5c3Rv
cmUgPSB7TlVMTCwgTlVMTCwgMCwgMCwgMH07CgpVc2UgZmFsc2UKCj4gICB2b2lkIGdydWJfcmVs
ZWFzZV9wbGF0Zm9ybV9rZXlzdG9yZSAodm9pZCk7Cj4gICAKPiAgICNlbmRpZgoKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGlu
ZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9s
aXN0aW5mby9ncnViLWRldmVsCg==
