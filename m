Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 72240C71136
	for <grub-devel@archiver.kernel.org>; Fri, 13 Jun 2025 16:42:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uQ7Tu-0002Pv-Ot; Fri, 13 Jun 2025 12:42:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uQ7Tq-0002PY-7x
 for grub-devel@gnu.org; Fri, 13 Jun 2025 12:42:14 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uQ7To-0006Uu-2r
 for grub-devel@gnu.org; Fri, 13 Jun 2025 12:42:14 -0400
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 55D80PRB006836;
 Fri, 13 Jun 2025 16:42:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=SdNsCv
 0qocW3F1UDEmAUvHA41jR4XcaszxmjvkGBI94=; b=KDwKTrE22QonB1sw1hMlK6
 MILTZDo/x+qZ1Axaj5xBZIiTH8PzStkeqqdxxW+rDc1PrYzQ0dxyP9l2dRXJC63K
 PssD8Q4a+lKaCBoOyYaUTYTaVuPZN3M7u8/MI2ux9wQ1VjUkFOCrp2YjzCKL6mHo
 gpGz1MCvQD8e1aJGo0flGei7qjET10xV88yqLwGt6XED9ZLYGsw7y3JxN9SgXxst
 UR+GlCAudkI4amZ6+IURIrqax9ZBohoVNb8sl3N7N9VYTwmVweflE7PSrDTHIVsO
 a1rBU8vuSZjoWLNTMPcjgwiOdlMoWgAdplfckwW29jIQGvAxMv16Od1skSsAywpA
 ==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 474x4mqa0y-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 13 Jun 2025 16:42:09 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 55DDZHh9015186;
 Fri, 13 Jun 2025 16:42:08 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 474yrtu5ex-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 13 Jun 2025 16:42:08 +0000
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com
 [10.39.53.229])
 by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 55DGg3gC25625184
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 13 Jun 2025 16:42:03 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A00D358058;
 Fri, 13 Jun 2025 16:42:07 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 3583258059;
 Fri, 13 Jun 2025 16:42:07 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 13 Jun 2025 16:42:07 +0000 (GMT)
MIME-Version: 1.0
Date: Fri, 13 Jun 2025 22:12:06 +0530
From: sudhakar <sudhakar@linux.ibm.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: daniel.kiper@oracle.com, Lidong Chen <lidong.chen@oracle.com>,
 ross.philipson@oracle.com
Subject: Re: [PATCH v2] lib/LzmaEnc: Validate 'len' before subtracting
In-Reply-To: <20250612000358.3720029-1-lidong.chen@oracle.com>
References: <20250612000358.3720029-1-lidong.chen@oracle.com>
Message-ID: <0e287822af537791ce64ee8ff35c4249@linux.ibm.com>
X-Sender: sudhakar@linux.ibm.com
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=Y4X4sgeN c=1 sm=1 tr=0 ts=684c54e1 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=kj9zAlcOel0A:10 a=6IFa9wvqVegA:10 a=yPCof4ZbAAAA:8 a=VnNF1IyMAAAA:8
 a=taL9QaG2sMbFhw2L2akA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: rZlHG7ov5VQyU3RD2ywhO3QDkpGQBE_H
X-Proofpoint-ORIG-GUID: rZlHG7ov5VQyU3RD2ywhO3QDkpGQBE_H
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNjEzMDExOSBTYWx0ZWRfX0Q8EczKQoXz0
 6YXnAobgLLgXyHeonT9BySx/EQweW2cfXWfMMPPofNvV4uEh25x88/cVHh9HP5cBol0v6d9JBnm
 c+p9/HGao5mzGZOAZdCoHg3n1XXoqbaqcXZztN4qmSzrTvrUa5GrZlJTo+PDnpaTD/kGrVB3UNK
 wvzJ+qXqtRRYJFFrMBnTplYud9+sGVwWHgvv4IL5Wwk2HEHthxnlcH4XIQnTjfmWiUfzOmx0WMS
 pAcfhbzV0qbnc3Zg94beUJ0B4+utvnh8LwIT1zbOVoc2ule8BNCTgKpSqyEcjhXJxTNoFqzHhKG
 bIJ+yrn+qM8MrpL4Sk4frTySk8qx9Eg/OuII3ivPIwNFiJdCmh1jPoBRHnbbRSH6S/ob3fhYw+c
 2GqfFnYiKMNPXyIjkq4pNUdyxPIR5/QiSgzkKYfguVorC+gRYWmCCwvJtC0UHHPLDxdozGG8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-06-13_01,2025-06-13_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 mlxlogscore=999 spamscore=0
 clxscore=1015 lowpriorityscore=0 malwarescore=0 bulkscore=0 adultscore=0
 impostorscore=0 suspectscore=0 phishscore=0 mlxscore=0 priorityscore=1501
 classifier=spam authscore=0 authtc=n/a authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2505280000
 definitions=main-2506130119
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gMjAyNS0wNi0xMiAwNTozMywgTGlkb25nIENoZW4gdmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4g
SW4gTHptYUVuY19Db2RlT25lQmxvY2soKSwgYm90aCBHZXRPcHRpbXVtRmFzdCgpIGFuZCBHZXRP
cHRpbXVtKCkKPiByZXR1cm5zIGEgdmFsdWUgb2YgZ3JlYXRlciBvciBlcXVhbCB0byAxLCB3aGlj
aCBpcyBhc3NpZ25lZCB0bwo+ICdsZW4nLiBCdXQgc2luY2UgTFpNQV9NQVRDSF9MRU5fTUlOID09
IDIsICdsZW4nIHNob3VsZCBiZSB2YWxpZGF0ZWQKPiBiZWZvcmUgcGVyZm9ybWluZyAibGVuIC0g
TFpNQV9NQVRDSF9MRU5fTUlOIiB0byBhdm9pZCB1bmRlcmZsb3cKPiB3aGVuICdsZW4nIGVxdWFs
cyB0byAxLgo+IAo+IEZpeGVkOiBDSUQgNTE1MDgKPiAKPiBTaWduZWQtb2ZmLWJ5OiBMaWRvbmcg
Q2hlbiA8bGlkb25nLmNoZW5Ab3JhY2xlLmNvbT4KClJldmlld2VkLWJ5OiBTdWRoYWthciBLdXBw
dXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+Cgo+IC0tLQo+ICBncnViLWNvcmUvbGliL0x6
bWFFbmMuYyB8IDUgKysrKysKPiAgMSBmaWxlIGNoYW5nZWQsIDUgaW5zZXJ0aW9ucygrKQo+IAo+
IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvbGliL0x6bWFFbmMuYyBiL2dydWItY29yZS9saWIvTHpt
YUVuYy5jCj4gaW5kZXggNTJiMzMxNTU4Li5lOTdjZDE1YTAgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1j
b3JlL2xpYi9Mem1hRW5jLmMKPiArKysgYi9ncnViLWNvcmUvbGliL0x6bWFFbmMuYwo+IEBAIC0x
ODgwLDYgKzE4ODAsMTEgQEAgc3RhdGljIFNSZXMgTHptYUVuY19Db2RlT25lQmxvY2soQ0x6bWFF
bmMgKnAsCj4gQm9vbCB1c2VMaW1pdHMsIFVJbnQzMiBtYXhQYWNrU2l6ZQo+ICAgICAgICAgIFVJ
bnQzMiBwb3NTbG90LCBsZW5Ub1Bvc1N0YXRlOwo+ICAgICAgICAgIFJhbmdlRW5jX0VuY29kZUJp
dCgmcC0+cmMsICZwLT5pc1JlcFtwLT5zdGF0ZV0sIDApOwo+ICAgICAgICAgIHAtPnN0YXRlID0g
a01hdGNoTmV4dFN0YXRlc1twLT5zdGF0ZV07Cj4gKyAgICAgICAgaWYgKGxlbiA8IExaTUFfTUFU
Q0hfTEVOX01JTikKPiArICAgICAgICB7Cj4gKyAgICAgICAgICBwLT5yZXN1bHQgPSBTWl9FUlJP
Ul9EQVRBOwo+ICsgICAgICAgICAgcmV0dXJuIENoZWNrRXJyb3JzKHApOwo+ICsgICAgICAgIH0K
PiAgICAgICAgICBMZW5FbmNfRW5jb2RlMigmcC0+bGVuRW5jLCAmcC0+cmMsIGxlbiAtIExaTUFf
TUFUQ0hfTEVOX01JTiwKPiBwb3NTdGF0ZSwgIXAtPmZhc3RNb2RlLCBwLT5Qcm9iUHJpY2VzKTsK
PiAgICAgICAgICBwb3MgLT0gTFpNQV9OVU1fUkVQUzsKPiAgICAgICAgICBHZXRQb3NTbG90KHBv
cywgcG9zU2xvdCk7CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
