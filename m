Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1E8A8CCA470
	for <grub-devel@archiver.kernel.org>; Thu,  9 Oct 2025 09:22:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v6mqD-0002DE-LV; Thu, 09 Oct 2025 05:21:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1v6mq7-0002Be-ST
 for grub-devel@gnu.org; Thu, 09 Oct 2025 05:21:36 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1v6mq1-00081g-IO
 for grub-devel@gnu.org; Thu, 09 Oct 2025 05:21:35 -0400
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5995wVg4012333
 for <grub-devel@gnu.org>; Thu, 9 Oct 2025 09:20:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=+FnQy4Xn58YsG+hz1J2doAmNmxJCH1RhjIIDj1A4u
 ys=; b=rvA+ZnEnq2bekNK1OJJdXdebpESvDUcjqSxFfXBOFdt96b40sOvAMtlxw
 nORclejoJzlY6HYod59hx5H4C6wmooZNPbN2k4+S3TpaIr5aTq+ea9o24CNxpMKW
 pQpNW4UQVnTm3NOxrUtBOoiGbXykoywmADH6ljsMgWIAj/nbp04/1KRtc0gqO7zD
 GqAMcSfPfgRhO8ndV5iUh/lc0qWeR5E1KrCL1wi0t+T1O4byLtkIsBnE+Y1immHL
 ypx4VlY9+DeY8N4SjDtEVdpZ5mkKEjOPd/iXWVXn2Ze68drSmi1cZV3ldVbwWlOP
 kVB0orYOZ//FUtOoRdLp5cVXT4AmQ==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 49nv7ybus1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Thu, 09 Oct 2025 09:20:31 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 59985It0026045
 for <grub-devel@gnu.org>; Thu, 9 Oct 2025 09:20:30 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 49nvamkqhb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Thu, 09 Oct 2025 09:20:30 +0000
Received: from smtpav04.fra02v.mail.ibm.com (smtpav04.fra02v.mail.ibm.com
 [10.20.54.103])
 by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5999KQEt38404606
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 9 Oct 2025 09:20:26 GMT
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 7F3D02006A;
 Thu,  9 Oct 2025 09:20:26 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 674EB20071;
 Thu,  9 Oct 2025 09:20:25 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.124.215.16])
 by smtpav04.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Thu,  9 Oct 2025 09:20:25 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: nayna@linux.ibm.com, ssrish@linux.ibm.com, sridharm@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Subject: [PATCH] menuentry: Fix for out of bound issue
Date: Thu,  9 Oct 2025 14:49:39 +0530
Message-ID: <20251009091939.33266-1-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.50.1
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: Kckg637Mcg55fn9ifQo-74Bn4b2B27Vf
X-Proofpoint-ORIG-GUID: Kckg637Mcg55fn9ifQo-74Bn4b2B27Vf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMDA4MDEyMSBTYWx0ZWRfXzJ/M067v0OZI
 nLjKxYLtpQR0VPsOQ9HxpxrY4K3ZviOSVVYp/VnHLdZlU+oXisY3pPF3xFUeo1S85lxJk8jLn7q
 G73YzHiVM5GpVcmfbbKU5qV2Yjo02aUchbFUzoWJlRh35mUDesSmZYOwebUeKT4W6iE5wTbFj/X
 NvteDCPGwP4FzHtH8dvVfiXl7PRUmkPlE+OPyHhbJjQT9cYTWNIwYRp0mFVdr1VHQy5H+JVlPG5
 loiDXjwDSik4z12goI+Iy5RY+dX7HakgzNlV6LTewXwN2vywczjDwfIEGf4HOVj0MgL2uCWM8eo
 p9sQK9VYE8myGdGR60RtOyANAIjyHHGC1BY8UbjfVRF5ioIz9qwMJHrKhmtFrJYrRKqn8ja5Xiq
 C+6WrECKBaqLOgnGGJtuQjnX5uagrw==
X-Authority-Analysis: v=2.4 cv=FtwIPmrq c=1 sm=1 tr=0 ts=68e77e5f cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=x6icFKpwvdMA:10 a=VnNF1IyMAAAA:8 a=bUlwk4YkjVAV6Ulso9wA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-09_03,2025-10-06_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 clxscore=1015 phishscore=0 spamscore=0
 bulkscore=0 priorityscore=1501 adultscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2510020000 definitions=main-2510080121
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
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

QSBtZW51IGVudHJ5IHdpdGggYW4gZW1wdHkgdGl0bGUgbGVhZHMgdG8gYW4gb3V0LW9mLWJvdW5k
cyBhY2Nlc3MgYXQKY2ggPSBzcmNbbGVuIC0gMV0gKGkuZS4sIGBzcmNgIGlzIGVtcHR5IGFuZCBg
bGVuYCBpcyB6ZXJvKS4gU28sIGZpeGluZwp0aGlzIGJ5IGNoZWNraW5nIHRoZSBtZW51IGVudHJ5
IHRpdGxlIGxlbmd0aCBhbmQgdGhyb3dpbmcgYW4gZXJyb3IgaWYKdGhlIGxlbmd0aCBpcyB6ZXJv
LgoKU2lnbmVkLW9mZi1ieTogU3JpZGhhciBNYXJrb25kYSA8c3JpZGhhcm1AbGludXguaWJtLmNv
bT4KU2lnbmVkLW9mZi1ieTogU3VkaGFrYXIgS3VwcHVzYW15IDxzdWRoYWthckBsaW51eC5pYm0u
Y29tPgotLS0KIGdydWItY29yZS9jb21tYW5kcy9tZW51ZW50cnkuYyB8IDMgKysrCiAxIGZpbGUg
Y2hhbmdlZCwgMyBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRz
L21lbnVlbnRyeS5jIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL21lbnVlbnRyeS5jCmluZGV4IDA5NzQ5
YzQxNS4uZTY0YmZlZWM3IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvY29tbWFuZHMvbWVudWVudHJ5
LmMKKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL21lbnVlbnRyeS5jCkBAIC0yNjYsNiArMjY2LDkg
QEAgZ3J1Yl9jbWRfbWVudWVudHJ5IChncnViX2V4dGNtZF9jb250ZXh0X3QgY3R4dCwgaW50IGFy
Z2MsIGNoYXIgKiphcmdzKQogICBpZiAoISBhcmdjKQogICAgIHJldHVybiBncnViX2Vycm9yIChH
UlVCX0VSUl9CQURfQVJHVU1FTlQsICJtaXNzaW5nIGFyZ3VtZW50cyIpOwogCisgIGlmICghIGdy
dWJfc3RybGVuIChhcmdzW2FyZ2MgLSAxXSkpCisgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJf
RVJSX0JBRF9BUkdVTUVOVCwgIm1lbnVlbnRyeSBpcyBtaXNzaW5nIHRpdGxlIik7CisKICAgaWYg
KGN0eHQtPnN0YXRlWzNdLnNldCAmJiBjdHh0LT5zY3JpcHQpCiAgICAgcmV0dXJuIGdydWJfZXJy
b3IgKEdSVUJfRVJSX0JBRF9BUkdVTUVOVCwgIm11bHRpcGxlIG1lbnVlbnRyeSBkZWZpbml0aW9u
cyIpOwogCi0tIAoyLjUwLjEgKEFwcGxlIEdpdC0xNTUpCgoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1k
ZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwK
