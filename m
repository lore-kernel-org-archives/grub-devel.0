Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 49D18CCF9E3
	for <grub-devel@archiver.kernel.org>; Mon, 10 Nov 2025 14:59:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vITMD-0003p2-9e; Mon, 10 Nov 2025 09:59:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vITM4-0003hs-81
 for grub-devel@gnu.org; Mon, 10 Nov 2025 09:58:57 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vITM2-0001HG-UB
 for grub-devel@gnu.org; Mon, 10 Nov 2025 09:58:51 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5AADeCAa028678;
 Mon, 10 Nov 2025 14:58:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=PoiAu/18i0tCdXvc6
 rFEu1Dlwl/rKvwo/PSWfjcpES8=; b=cfVTHMWQi92jOI3tvXzf0hjWL7uWinT+K
 yDItFIJ72sJ0cx8IfG27bO2ZdDPepMNt4JUpSqyMv3zNmjMigPgtcXfsobWniC0n
 6KAvQtiak7jXiqrMd1KntPHVHQ216PlvWNbnP1gzCPUmp7nfkfSNFOLYi+yB23IO
 YyDuIjI9N9tBV1gLDqtgU4zXnzwLZkexN7e3eZoJR+As+eZCneNyjJFb066QNONx
 6G9sbrRwP1YyZ6A5A860Br26vc65ATRRmYjEZjrLmKgwZhRuTZ+aHv4eIY0wL7wZ
 rvs8pM+Gg8cSNyfkcqZn2VkCa7ZTjHBvD1daw6eHKpsP6rouIqo5A==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4a9wgwqpmh-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 10 Nov 2025 14:58:47 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5AAD077S011431;
 Mon, 10 Nov 2025 14:58:47 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4aajw15u1y-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 10 Nov 2025 14:58:46 +0000
Received: from smtpav01.fra02v.mail.ibm.com (smtpav01.fra02v.mail.ibm.com
 [10.20.54.100])
 by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5AAEwhcd27329266
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 10 Nov 2025 14:58:43 GMT
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 46D3F2004D;
 Mon, 10 Nov 2025 14:58:43 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 52D3820040;
 Mon, 10 Nov 2025 14:58:42 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.43.108.22])
 by smtpav01.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 10 Nov 2025 14:58:42 +0000 (GMT)
From: Avnish Chouhan <avnish@linux.ibm.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, Avnish Chouhan <avnish@linux.ibm.com>
Subject: [PATCH 2/4] script/execute: add missing grub_strdup failure check
Date: Mon, 10 Nov 2025 20:27:20 +0530
Message-ID: <20251110145722.55123-3-avnish@linux.ibm.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <20251110145722.55123-1-avnish@linux.ibm.com>
References: <20251110145722.55123-1-avnish@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: 3d8Qe-MlKjCt4Tu9qUc0KexLnAzAIrbf
X-Proofpoint-ORIG-GUID: 3d8Qe-MlKjCt4Tu9qUc0KexLnAzAIrbf
X-Authority-Analysis: v=2.4 cv=VMPQXtPX c=1 sm=1 tr=0 ts=6911fda7 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=6UeiqGixMTsA:10 a=VkNPw1HP01LnGYTKEx00:22 a=VnNF1IyMAAAA:8
 a=_nNffXfrGfGFnJayWhIA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTA4MDAyMiBTYWx0ZWRfXzBU0uB83dz9A
 mH1IRaM/jrFouJcGOVHdRMZh6ihuN4bXCbbUvYSyxNUsZbWpmIWQuOLYo5ww03/5QO85rtLoemN
 eWeZOIh8/J+RzgXzp2onnIRmPizGR6Z4imBiICwvs/WALXrZ7QEvIFhj5U629/TNOQti8X29klU
 nOv37BRlf0S/yE7fCKDP+4mKzMDGyKhBvCv6WmqDMXfWRXTlGmInATFbgmkBgIvcc9JVxGLhjU+
 sgO/gP42ZXM3eSq0IKdO+Y3D0FWwD+L6MKvliEwCDaREyU6U3qzzfxKbMPb9Km4KXHWaF3jBwtw
 CO8JcIRToHppIfQe9/awrlbw8SIKZr/50zcedGLJ4XCkKMIhYNQWltuo+dLwzIgP4viflD1KBrM
 8j7sg5hWNeMdjI/JBHDVXCeB6Ow6NQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-10_05,2025-11-10_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 lowpriorityscore=0 bulkscore=0
 clxscore=1015 phishscore=0 spamscore=0 malwarescore=0 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2510240000
 definitions=main-2511080022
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

QWRkaW5nIGEgZmFpbHVyZSBjaGVjayBpbiBncnViX3N0cmR1cCgpLiBJZiBncnViX3N0cmR1cCBm
YWlscwooZS5nLiwgZHVlIHRvIG1lbW9yeSBhbGxvY2F0aW9uIGZhaWx1cmUpLCBpdCByZXR1cm5z
IE5VTEwuClRoZW4sIHBhc3NpbmcgYXNzaWduICh3aGljaCB3b3VsZCBiZSBOVUxMKSB0byBncnVi
X3N0cmNocigpIAp3aWxsIHJlc3VsdCBpbiBhIG51bGwgcG9pbnRlciBkZXJlZmVyZW5jZSwgd2hp
Y2ggY2FuCmNhdXNlIHVuZGVmaW5lZCBiZWhhdmlvci4KClNpZ25lZC1vZmYtYnk6IEF2bmlzaCBD
aG91aGFuIDxhdm5pc2hAbGludXguaWJtLmNvbT4KLS0tCiBncnViLWNvcmUvc2NyaXB0L2V4ZWN1
dGUuYyB8IDMgKysrCiAxIGZpbGUgY2hhbmdlZCwgMyBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0
IGEvZ3J1Yi1jb3JlL3NjcmlwdC9leGVjdXRlLmMgYi9ncnViLWNvcmUvc2NyaXB0L2V4ZWN1dGUu
YwppbmRleCBkYTk5ZGZhLi42MmFmY2RjIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvc2NyaXB0L2V4
ZWN1dGUuYworKysgYi9ncnViLWNvcmUvc2NyaXB0L2V4ZWN1dGUuYwpAQCAtMTAxNSw2ICsxMDE1
LDkgQEAgZ3J1Yl9zY3JpcHRfZXhlY3V0ZV9jbWRsaW5lIChzdHJ1Y3QgZ3J1Yl9zY3JpcHRfY21k
ICpjbWQpCiAJewogCSAgLyogQXMgYSBsYXN0IHJlc29ydCwgdHJ5IGlmIGl0IGlzIGFuIGFzc2ln
bm1lbnQuICAqLwogCSAgY2hhciAqYXNzaWduID0gZ3J1Yl9zdHJkdXAgKGNtZG5hbWUpOworICAg
ICAgICAgIGlmIChhc3NpZ24gPT0gTlVMTCkKKyAgICAgICAgICAgIHJldHVybiBncnViX2Vycm5v
OworCiAJICBjaGFyICplcSA9IGdydWJfc3RyY2hyIChhc3NpZ24sICc9Jyk7CiAKIAkgIGlmIChl
cSkKLS0gCjIuNDcuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
