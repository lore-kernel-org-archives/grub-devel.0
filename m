Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B0024CCFA13
	for <grub-devel@archiver.kernel.org>; Mon, 10 Nov 2025 15:04:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vITRS-0000dD-SD; Mon, 10 Nov 2025 10:04:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vITRQ-0000YR-PZ
 for grub-devel@gnu.org; Mon, 10 Nov 2025 10:04:24 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vITRP-0002A3-6h
 for grub-devel@gnu.org; Mon, 10 Nov 2025 10:04:24 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5AACvXOe015494;
 Mon, 10 Nov 2025 15:04:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=/S0UF8
 jK3N5D/mIp1tmOtW6yZXrHJcA/GR+oaMfs1iw=; b=VkRL7GclziEfLBgWAnEcTF
 u0lSZ9/Bb3eiaRT9xdl6ZHBgatkD+TLhPZye9oXjNkOpzQNXgRCoGhVjbPrsSgSf
 J3Uf8rh2Tp1j4lYc8lj9Hn7WgYJNzBbUeEFnUhHVXXLkDqhU8MhpgU3+IkRscRTH
 YqN37kfVr/Rp5QK1tShaZriQDmit0QsRkHO7pjs1t8aBCiBULx7VSbHpqoPs12cC
 yup9Jqd2vAjV6Hlhqt4Ar/gdCVd6vgNrC8LVAJGoRjoRLoPQ6ElIYvSZFJDH0vox
 XHq3HonA93ZzcWM6oufTP10/WcnP8kSt63n0spA8sfFoajFFTYyk3Yx8/PVn6uAw
 ==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4aa5chyjdn-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 10 Nov 2025 15:04:21 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5AACqgsV004828;
 Mon, 10 Nov 2025 15:04:20 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4aagjxp9as-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 10 Nov 2025 15:04:20 +0000
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com
 [10.39.53.233])
 by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5AAF4Ji826673664
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 10 Nov 2025 15:04:19 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 6B0745806F;
 Mon, 10 Nov 2025 15:04:19 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 10ED958066;
 Mon, 10 Nov 2025 15:04:19 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 10 Nov 2025 15:04:18 +0000 (GMT)
MIME-Version: 1.0
Date: Mon, 10 Nov 2025 20:34:18 +0530
From: Avnish Chouhan <avnish@linux.ibm.com>
To: mchang@suse.com
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH] blsuki: Fix grub_errno leakage in
 blsuki_is_default_entry()
In-Reply-To: <mailman.2112.1762781770.1058.grub-devel@gnu.org>
References: <mailman.2112.1762781770.1058.grub-devel@gnu.org>
Message-ID: <ba42bd40669ec8fb0d0708aa406fb023@linux.ibm.com>
X-Sender: avnish@linux.ibm.com
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=Ss+dKfO0 c=1 sm=1 tr=0 ts=6911fef5 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=6UeiqGixMTsA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=mDV3o1hIAAAA:8 a=iox4zFpeAAAA:8 a=VnNF1IyMAAAA:8 a=JBU56e4he9zlpOsiKh0A:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=WzC6qhA0u3u7Ye7llzcV:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTA4MDA5NSBTYWx0ZWRfX4OhvdLhwxmY2
 eKzs0fm5RvEbZ9XCgz4W9WmkXWV0x+h0c16xVBPU7O0pXt6HTO5Ka2LlPovSdBTxAkyG0aAfhjh
 2IvljDqCATLcbtvKGDo1NenN4aJDh7co82U2C6RP0dZTWKGL5QWbKrjVi7IzFPiupsjgn+u7IiL
 8TPM6jSAd6/GCY1biW3E0Q8brODcu5+VBrWm9KXWGwwBirLtoaST7dpfxqfitm+Z6UFli6MMO7h
 xCVUp3SwsuXPIJu6JZdenu2FUL6Kf7u6BACpXlgdI12OVsYJwQy90BjJTx65EtbnBweNbrJYwXA
 CO2mbV3g06ZQMMpDZuiz1VnD44xHRvsGcv0Pdv9sEEh/cVTkZ3NnP/FHASacH2scCRY/S4ZngK+
 mLM8jR91HKHO5O6Rn414Wmmq7zmR2A==
X-Proofpoint-GUID: jtneFaSpPajoWp3Jdh2jhXnZ7_WpGPKC
X-Proofpoint-ORIG-GUID: jtneFaSpPajoWp3Jdh2jhXnZ7_WpGPKC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-10_05,2025-11-10_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2510240000 definitions=main-2511080095
Received-SPF: pass client-ip=148.163.156.1; envelope-from=avnish@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gMjAyNS0xMS0xMCAxOTowNiwgZ3J1Yi1kZXZlbC1yZXF1ZXN0QGdudS5vcmcgd3JvdGU6Cj4g
TWVzc2FnZTogMwo+IERhdGU6IE1vbiwgMTAgTm92IDIwMjUgMTU6Mzg6MTMgKzA4MDAKPiBGcm9t
OiBNaWNoYWVsIENoYW5nIDxtY2hhbmdAc3VzZS5jb20+Cj4gVG86IFRoZSBkZXZlbG9wbWVudCBv
ZiBHTlUgR1JVQiA8Z3J1Yi1kZXZlbEBnbnUub3JnPgo+IFN1YmplY3Q6IFtQQVRDSF0gYmxzdWtp
OiBGaXggZ3J1Yl9lcnJubyBsZWFrYWdlIGluCj4gCWJsc3VraV9pc19kZWZhdWx0X2VudHJ5KCkK
PiBNZXNzYWdlLUlEOiA8MjAyNTExMTAwNzM4MTMuMjAxNDYtMS1tY2hhbmdAc3VzZS5jb20+Cj4g
Cj4gVGhlIGdydWJfc3RydG9sKCkgY2FsbCBpbiBibHN1a2lfaXNfZGVmYXVsdF9lbnRyeSgpIGNh
biBzZXQgZ3J1Yl9lcnJubwo+IHRvIEdSVUJfRVJSX0JBRF9OVU1CRVIgaWYgdGhlIGlucHV0IHN0
cmluZyBjYW5ub3QgYmUgY29udmVydGVkIGludG8gYW55Cj4gdmFsaWQgZGlnaXRzLgo+IAo+IFRo
aXMgZXJybm8gdmFsdWUgaXMgY3VycmVudGx5IGxlZnQgdW5jbGVhcmVkLCB3aGljaCBjYW4gbGVh
ZCB0bwo+IHVuZXhwZWN0ZWQgYmVoYXZpb3IgaW4gc3Vic2VxdWVudCBsb2dpYyB0aGF0IHRlc3Rz
IHRoZSByZXN1bHQgb2YgYQo+IGZ1bmN0aW9uIGJ5IGNoZWNraW5nIGdydWJfZXJybm8uCj4gCj4g
Q2xlYXIgZ3J1Yl9lcnJubyBhbmQgcmV0dXJuIGZhbHNlIHdoZW4gR1JVQl9FUlJfQkFEX05VTUJF
UiBpcyBzZXQsIGFzCj4gdGhpcyBzcGVjaWZpYyBlcnJvciBzaG91bGQgYmUgaWdub3JlZCBpbiB0
aGlzIGNvbnRleHQuCj4gCj4gU2lnbmVkLW9mZi1ieTogTWljaGFlbCBDaGFuZyA8bWNoYW5nQHN1
c2UuY29tPgoKUmV2aWV3ZWQtYnk6wqBBdm5pc2jCoENob3VoYW7CoDxhdm5pc2hAbGludXguaWJt
LmNvbT4KClJlZ2FyZHMsCkF2bmlzaCBDaG91aGFuCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVs
QGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAo=
