Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 560B0D11183
	for <grub-devel@archiver.kernel.org>; Thu, 27 Nov 2025 08:42:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vOXZT-0007yW-LU; Thu, 27 Nov 2025 03:41:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vOXZR-0007xj-W0
 for grub-devel@gnu.org; Thu, 27 Nov 2025 03:41:46 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vOXZQ-0004ue-Bt
 for grub-devel@gnu.org; Thu, 27 Nov 2025 03:41:45 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5AR28ZX3024484
 for <grub-devel@gnu.org>; Thu, 27 Nov 2025 08:41:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=qqprZp
 Nk1bpgDeOe4d2KqOWyS9HDU9dTDeOJId9G6Bw=; b=KJqfH0BkBkAJovoWHYdpnw
 gLF2hfmOlT8FKVfMIsm3ixZKVpPUlbMpANdidedg8FO8R2Rb53QszfSRGtvubj25
 QWiNVAOc5jmydHIpALTtHWykm/NwjqO9eUWOsPRi/C7sc8sT8vfxwdKCG5SSzzN7
 WjT65IcGhJKC4hblZ+rnX3uulzq2ypG1GM86b1DSQ+pL5eLmIINeACUqPG7sbPzT
 YhI6ujEZ+ktDS1o2B/N10mVT+WA15m2TXs8HlnoKEdpiKJ4zVpWPHQdQH0U51Brb
 bELV2G/0/SSqUQ0qd5q54mru3ivb7pR611uOUkOyKBjrDsGgZ2m56AHNK7jlJTRw
 ==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4ak4pj8rdw-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Thu, 27 Nov 2025 08:41:40 +0000 (GMT)
Received: from m0360083.ppops.net (m0360083.ppops.net [127.0.0.1])
 by pps.reinject (8.18.1.12/8.18.0.8) with ESMTP id 5AR8aM7t014571
 for <grub-devel@gnu.org>; Thu, 27 Nov 2025 08:41:40 GMT
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4ak4pj8rds-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 27 Nov 2025 08:41:40 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5AR80Y1u025116;
 Thu, 27 Nov 2025 08:41:39 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4akt71psm6-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 27 Nov 2025 08:41:39 +0000
Received: from smtpav05.wdc07v.mail.ibm.com (smtpav05.wdc07v.mail.ibm.com
 [10.39.53.232])
 by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5AR8fcVS31982144
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 27 Nov 2025 08:41:38 GMT
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D6A595805D;
 Thu, 27 Nov 2025 08:41:38 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 8073458043;
 Thu, 27 Nov 2025 08:41:38 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav05.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Thu, 27 Nov 2025 08:41:38 +0000 (GMT)
MIME-Version: 1.0
Date: Thu, 27 Nov 2025 14:11:38 +0530
From: Avnish Chouhan <avnish@linux.ibm.com>
To: phcoder@gmail.com
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] efiemu/loadcore: Add grub_calloc failure check
In-Reply-To: <mailman.1889.1764227216.1191.grub-devel@gnu.org>
References: <mailman.1889.1764227216.1191.grub-devel@gnu.org>
Message-ID: <1096d90e62a17187694bcb8c56504890@linux.ibm.com>
X-Sender: avnish@linux.ibm.com
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTIyMDAxNiBTYWx0ZWRfX74otouMHCKtF
 0eIl3/A6kf9qJbMfBDToIWHTPMjpBvNgoNNL19wFqRL086+s8rYCsl1/7TKMFjCstYWIIZM2DaC
 R7QWk5IzgsJ0042lKDRPUB2gTNBcf6Fsub7CZ9+M1okPHmaV43DgaK0nWHpQJ0YgHGhMESAzgGw
 dEKozZU3TIFrvgtijlUJ+Oj8aiLoIUTajSgCkW0vtrNcLWyO9lhzM1MTYvqXxP1P0isUPm+9TAE
 fFPUqDJBmNSP+Nep7MEyNeAAYupq7/EP55cwFoynZZqQZF1tlgH9MZG1b6w0+4itF4xJdkdj4oj
 Z3dgfHOEXVaC4j5yTwBOoywhV/jKPoLm2aXT7fDFw0E+JuVVfbbdRCzYsyH5HL/NoW3TnG24B2T
 JpOpeMUEU8g5Po9o+VHbalcWbGehLw==
X-Proofpoint-ORIG-GUID: M-jeE0M4yZ2VirXZs_3Uoo1Gye4zSfbn
X-Authority-Analysis: v=2.4 cv=CcYFJbrl c=1 sm=1 tr=0 ts=69280ec4 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=kj9zAlcOel0A:10 a=6UeiqGixMTsA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=mDV3o1hIAAAA:8 a=pGLkceISAAAA:8 a=48bHLCNaAv2jXrTXfuIA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: IXbcu7OHNwNxzRLVvbd0_nI-k7yu8HsL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-25_02,2025-11-26_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 phishscore=0 priorityscore=1501 bulkscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2510240000
 definitions=main-2511220016
Received-SPF: pass client-ip=148.163.156.1; envelope-from=avnish@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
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

T24gMjAyNS0xMS0yNyAxMjozNiwgZ3J1Yi1kZXZlbC1yZXF1ZXN0QGdudS5vcmcgd3JvdGU6Cj4g
TWVzc2FnZTogMwo+IERhdGU6IFRodSwgMjcgTm92IDIwMjUgMTA6MDY6MzMgKzAzMDAKPiBGcm9t
OiAiVmxhZGltaXIgJ3BoY29kZXInIFNlcmJpbmVua28iIDxwaGNvZGVyQGdtYWlsLmNvbT4KPiBU
bzogVGhlIGRldmVsb3BtZW50IG9mIEdOVSBHUlVCIDxncnViLWRldmVsQGdudS5vcmc+Cj4gU3Vi
amVjdDogUmU6IFtQQVRDSF0gZWZpZW11L2xvYWRjb3JlOiBBZGQgZ3J1Yl9jYWxsb2MgZmFpbHVy
ZSBjaGVjawo+IE1lc3NhZ2UtSUQ6Cj4gCTxDQUVhRDhKTkJvdDNHeGpqTnVBcG1NWG4tRVBxbXVa
bUtXOGZwMXJNTGRYZlVMNm01a2dAbWFpbC5nbWFpbC5jb20+Cj4gQ29udGVudC1UeXBlOiB0ZXh0
L3BsYWluOyBjaGFyc2V0PSJ1dGYtOCIKPiAKPiBncnViX2NhbGxvYyBhbHJlYWR5IHNldHMgZXJy
b3IgdmFyaWFibGVzLiBTbyB5b3UgbmVlZCB0byByZXR1cm4gCj4gZ3J1Yl9lcnJubwo+IGFuZCBu
b3QgY2FsbCBncnViX2Vycm9yCj4gCj4gUmVnYXJkcwo+IFZsYWRpbWlyICdwaGNvZGVyJyBTZXJi
aW5lbmtvCj4gCgpIaSBWbGFkaW1pciwKClN1cmUsIEknbGwgY2hhbmdlIGl0IHRvIGFzIHN1Z2dl
c3RlZC4KVGhhbmsgeW91IQoKUmVnYXJkcywKQXZuaXNoIENob3VoYW4KCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
