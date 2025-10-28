Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2D46ACCF9E0
	for <grub-devel@archiver.kernel.org>; Tue, 28 Oct 2025 16:35:30 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vDme0-00080B-Dz; Tue, 28 Oct 2025 12:34:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vDmdq-0007zp-PZ
 for grub-devel@gnu.org; Tue, 28 Oct 2025 12:33:51 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vDmdk-0003RA-Hu
 for grub-devel@gnu.org; Tue, 28 Oct 2025 12:33:50 -0400
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 59SCurpb007958;
 Tue, 28 Oct 2025 16:33:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=8NFUV/Aoy87Fi5jza
 Y8RlhFgV+e+Cs52lM718QS5Mq0=; b=bPr0Ou6omm25gqlpbpIuYlpVIt9dLG/od
 g0PTKRsMNTl+Sfwa5ELgR5w5s7jnuw2npVFLo4Q1EUsJaOI8idyokY3plDtqpKof
 HUA4eNB2pR2V2P3XHqHKejagP9e/uVLK7Mz1lk7X/IKSwAv4e9VhbzRsZBnilyfa
 BGrPc0YvDuhxsj0dCyENC8Cn5+65HHwAgV9oeCwwA6t59Ktzm8mos0fp1MiUpznP
 o1aVm2a4BuFeXYnJs9FMg2IPD4Mz2FIUsGSgXl2rz6Uf/vypRNi46rwrboRv7gLM
 hNaeGQIY02OTzEzJsvJNa2CY1s3JPj+EyMrtKKB/w1uE6W7iMQw8w==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4a0kytdh9h-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 28 Oct 2025 16:33:41 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 59SF5P2P030207;
 Tue, 28 Oct 2025 16:33:41 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4a19vmky05-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 28 Oct 2025 16:33:41 +0000
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com
 [10.20.54.102])
 by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 59SGXbli42664346
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 28 Oct 2025 16:33:37 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 404F220040;
 Tue, 28 Oct 2025 16:33:37 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 3DB3720043;
 Tue, 28 Oct 2025 16:33:36 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.43.4.5])
 by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 28 Oct 2025 16:33:36 +0000 (GMT)
From: Avnish Chouhan <avnish@linux.ibm.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, Avnish Chouhan <avnish@linux.ibm.com>
Subject: [PATCH 2/4] Adding a grub_malloc failure check in msdos.c
Date: Tue, 28 Oct 2025 22:02:00 +0530
Message-ID: <20251028163202.63905-3-avnish@linux.ibm.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <20251028163202.63905-1-avnish@linux.ibm.com>
References: <20251028163202.63905-1-avnish@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: HYStwSbWa0DFbZT_4ZeypNixOvR0Cg65
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMDI1MDAwMSBTYWx0ZWRfX7BJDs4rp5bmd
 hJAO4uJL6T0yamkq3L2kjVkxZw7zJoqBbOdMw/oAA+Crw4qPhlHBTpGrqbdGyZOpX2hM9dExIra
 JNQj/ecP1qr6IMogZ8CPYwzDHtmzg8KqGt2h3DiGrDUVflh21nHEO+I2dULtzBDc0HZ9PW92xZ9
 2IRhBnKjcm3Fnka1ugzyUwfrGQSJrbCJ2dGfJAK5PGC9N32MW9AbgffcBXoYk6B4ca3ER4tgpc1
 e7duL3YbpA5T6UlRlQ17SumtMhvP18T9J/Bdahg131/+NOHMCacSWe7x91x/tdtEJTAGhiO6vRk
 vzHqx36jndv6FpuJfcYVeq6sHwXNteQVnH1go5rzcqElj7DHm2wt7NOQ/KfpC/XHK+cw83lhkXk
 dDlvTuaXEcJ8hbYlPM+Io4NrUYZGKw==
X-Proofpoint-GUID: HYStwSbWa0DFbZT_4ZeypNixOvR0Cg65
X-Authority-Analysis: v=2.4 cv=FaE6BZ+6 c=1 sm=1 tr=0 ts=6900f065 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=x6icFKpwvdMA:10 a=VkNPw1HP01LnGYTKEx00:22 a=VnNF1IyMAAAA:8
 a=sL6HxPB6660U2EWrZb0A:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-28_06,2025-10-22_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 adultscore=0
 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2510020000 definitions=main-2510250001
Received-SPF: pass client-ip=148.163.158.5; envelope-from=avnish@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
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

QWRkaW5nIGEgTlVMTCBjaGVjayBpbiBncnViX21hbGxvYygpLiBNaXNzaW5nIGEgZmFpbHVyZSBj
aGVjayBhZnRlciBjYWxsaW5nIGdydWJfbWFsbG9jKCkgY2FuIGxlYWQgdG8KdW5kZWZpbmVkIGJl
aGF2aW9yLiBJZiB0aGUgYWxsb2NhdGlvbiBmYWlscyBhbmQgcmV0dXJucyBOVUxMLCBzdWJzZXF1
ZW50CmRlcmVmZXJlbmNpbmcgb3Igd3JpdGluZyB0byB0aGUgcG9pbnRlciB3aWxsIGxpa2VseSBy
ZXN1bHQgaW4gYSBydW50aW1lCmVycm9yIHN1Y2ggYXMgYSBzZWdtZW50YXRpb24gZmF1bHQuCgpT
aWduZWQtb2ZmLWJ5OiBBdm5pc2ggQ2hvdWhhbiA8YXZuaXNoQGxpbnV4LmlibS5jb20+Ci0tLQog
Z3J1Yi1jb3JlL3BhcnRtYXAvbXNkb3MuYyB8IDMgKysrCiAxIGZpbGUgY2hhbmdlZCwgMyBpbnNl
cnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL3BhcnRtYXAvbXNkb3MuYyBiL2dydWIt
Y29yZS9wYXJ0bWFwL21zZG9zLmMKaW5kZXggYzg1YmI3NC4uYmY5MjYxNyAxMDA2NDQKLS0tIGEv
Z3J1Yi1jb3JlL3BhcnRtYXAvbXNkb3MuYworKysgYi9ncnViLWNvcmUvcGFydG1hcC9tc2Rvcy5j
CkBAIC0zNDgsNiArMzQ4LDkgQEAgcGNfcGFydGl0aW9uX21hcF9lbWJlZCAoc3RydWN0IGdydWJf
ZGlzayAqZGlzaywgdW5zaWduZWQgaW50ICpuc2VjdG9ycywKICAgICAgICAqIGFyZWEuCiAgICAg
ICAgKi8KICAgICAgIGVtYmVkX3NpZ25hdHVyZV9jaGVjayA9IGdydWJfbWFsbG9jIChHUlVCX0RJ
U0tfU0VDVE9SX1NJWkUpOworICAgICAgaWYgKGVtYmVkX3NpZ25hdHVyZV9jaGVjayA9PSBOVUxM
KQorICAgICAgICByZXR1cm4gZ3J1Yl9lcnJubzsKKwogICAgICAgZm9yIChpID0gMDsgaSA8ICpu
c2VjdG9yczsgaSsrKQogCXsKIAkgIGlmIChncnViX2Rpc2tfcmVhZCAoZGlzaywgKCpzZWN0b3Jz
KVtpXSwgMCwgR1JVQl9ESVNLX1NFQ1RPUl9TSVpFLAotLSAKMi40Ny4xCgoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
