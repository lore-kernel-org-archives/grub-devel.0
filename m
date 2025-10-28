Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 70170CCD1BF
	for <grub-devel@archiver.kernel.org>; Tue, 28 Oct 2025 16:35:30 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vDmdh-0007ye-0U; Tue, 28 Oct 2025 12:33:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vDmdV-0007xY-5j
 for grub-devel@gnu.org; Tue, 28 Oct 2025 12:33:30 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vDmdQ-0003OJ-Qc
 for grub-devel@gnu.org; Tue, 28 Oct 2025 12:33:28 -0400
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 59SEO1hA025060;
 Tue, 28 Oct 2025 16:33:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=6uqGbanbHvOrCR7lzsgGSIqLq7KPZya7xnih+rsFj
 aI=; b=AxE+OVGUdKswLlN9mi2gEVLyA9hJADrLVPNWFbCaSqA9P14Qz/VpBrnno
 y/gjotT4pmZwFdRgW7g45WhMJ2NMWparbulAbVh9SyUrK12itwsEWu9GoDr2JXhS
 SagyPqNARAj1bFVY5iUYa1g+Uh6ljIvewNeWqlbujcRfj9DLJgT89RseVvlz30Mp
 m1xcPBRPjpIyeWzi7ZiKlIZ7fLX79Ve32oB1h/OqRSpB0c7SASW/zdBjvuHL+fkc
 d8UgB61ufcwNAgpcp2xrQc55ysLTFg6L2JPbkgWHV0Tv1GohGVFCUPdYqBb9k1h4
 z5vkRKitl6Rj2I1ccDFsQy4f55EZg==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4a0p995htb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 28 Oct 2025 16:33:18 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 59SEOdS0021584;
 Tue, 28 Oct 2025 16:33:17 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4a18vs43df-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 28 Oct 2025 16:33:17 +0000
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com
 [10.20.54.102])
 by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 59SGXDwX37093726
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 28 Oct 2025 16:33:14 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id E06B22004B;
 Tue, 28 Oct 2025 16:33:13 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id DDA4D20040;
 Tue, 28 Oct 2025 16:33:12 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.43.4.5])
 by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 28 Oct 2025 16:33:12 +0000 (GMT)
From: Avnish Chouhan <avnish@linux.ibm.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, Avnish Chouhan <avnish@linux.ibm.com>
Subject: [PATCH 0/4] Adding a failure check after grub_malloc()
Date: Tue, 28 Oct 2025 22:01:58 +0530
Message-ID: <20251028163202.63905-1-avnish@linux.ibm.com>
X-Mailer: git-send-email 2.46.0
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=JqL8bc4C c=1 sm=1 tr=0 ts=6900f04e cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=x6icFKpwvdMA:10 a=VkNPw1HP01LnGYTKEx00:22 a=shx-OyNkcVzD-bI5r78A:9
X-Proofpoint-GUID: 9ZPMPK9a5x52CslUdfyz1ZYFWpwXTN-W
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMDI1MDAxOSBTYWx0ZWRfXzADtWD8F/NM0
 1/oDGg+r5moH58xK0e8oktcP0LVxNsbjBWTnONw4HmxobnCjXYPwv8qMhpjXXMFx1boCKy8M/VU
 iJg6gmkI0zYKQftGCjhsQW/7CT+92OY8pdSvG5+MKfcwt+Qgk2He4DN7L0kV4AXmowU4lmisbNG
 yn+CcQFtBnwJp4IzeYu5jRLVG+LeM4aYFy4NakxwLL4hrz9YdIm+kLQ66vx0tiyWb7MLgDsaAqc
 lhmAYpuXcR0DgpumFArVW0JiK9LwVjrJFsb+w/NF52b4RELiEt8O+yOfpNuruEIz8BcA40cudEp
 zfZM8P93xHK5iw3MZTB/MlgnOQIEUccT43JCq7Z7ImktKPx+cclyZhmVkmozoQlwQ6xsnWT64w9
 00spgZhTD0RMksc0C+s3P38goi5l1w==
X-Proofpoint-ORIG-GUID: 9ZPMPK9a5x52CslUdfyz1ZYFWpwXTN-W
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-28_06,2025-10-22_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 clxscore=1015 lowpriorityscore=0 malwarescore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2510020000 definitions=main-2510250019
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhpcyBwYXRjaCBzZXJpZXMgYWRkcyBhIE5VTEwgY2hlY2sgYWZ0ZXIgY2FsbGluZyBncnViX21h
bGxvYygpLgpNaXNzaW5nIGEgZmFpbHVyZSBjaGVjayBhZnRlciBjYWxsaW5nIGdydWJfbWFsbG9j
KCkgY2FuIGxlYWQgdG8gdW5kZWZpbmVkCmJlaGF2aW9yLiBJZiB0aGUgYWxsb2NhdGlvbiBmYWls
cyBhbmQgcmV0dXJucyBOVUxMLCBzdWJzZXF1ZW50IGRlcmVmZXJlbmNpbmcKb3Igd3JpdGluZyB0
byB0aGUgcG9pbnRlciB3aWxsIGxpa2VseSByZXN1bHQgaW4gYSBydW50aW1lIGVycm9yIHN1Y2gg
YXMKYSBzZWdtZW50YXRpb24gZmF1bHQuCgpQYXRjaCAxLzQgKDAwMDEtbm9ybWFsLUFkZGluZy1h
LWdydWJfbWFsbG9jLWZhaWx1cmUtY2hlY2staW4tY29tcGxldGlvbi1jLnBhdGNoKQpQYXRjaCAy
LzQgKDAwMDItQWRkaW5nLWEtZ3J1Yl9tYWxsb2MtZmFpbHVyZS1jaGVjay1pbi1tc2Rvcy1jLnBh
dGNoKQpQYXRjaCAzLzQgKDAwMDMtQWRkaW5nLWEtZ3J1Yl9tYWxsb2MtZmFpbHVyZS1jaGVjay1p
bi1tbWFwLWMucGF0Y2gpClBhdGNoIDQvNCAoMDAwNC1BZGRpbmctYS1ncnViX21hbGxvYy1mYWls
dXJlLWNoZWNrLWluLWxlZ2FjeV9wYXJzZS1jLnBhdGNoKSAKCkF2bmlzaCBDaG91aGFuICg0KToK
IG5vcm1hbDogQWRkaW5nIGEgZ3J1Yl9tYWxsb2MgZmFpbHVyZSBjaGVjayBpbiBjb21wbGV0aW9u
LmMKIEFkZGluZyBhIGdydWJfbWFsbG9jIGZhaWx1cmUgY2hlY2sgaW4gbXNkb3MuYwogQWRkaW5n
IGEgZ3J1Yl9tYWxsb2MgZmFpbHVyZSBjaGVjayBpbiBtbWFwLmMKIEFkZGluZyBhIGdydWJfbWFs
bG9jIGZhaWx1cmUgY2hlY2sgaW4gbGVnYWN5X3BhcnNlLmMKCiBncnViLWNvcmUvbm9ybWFsL2Nv
bXBsZXRpb24uYyB8IDMgKysrCiBncnViLWNvcmUvcGFydG1hcC9tc2Rvcy5jICAgICB8IDMgKysr
CiBncnViLWNvcmUvbW1hcC9tbWFwLmMgICAgICAgICB8IDMgKysrCiBncnViLWNvcmUvbGliL2xl
Z2FjeV9wYXJzZS5jICB8IDMgKysrCiA0IGZpbGVzIGNoYW5nZWQKCi0tIAoyLjMxLjEKCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
