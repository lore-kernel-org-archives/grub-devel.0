Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BCC66CCF9E0
	for <grub-devel@archiver.kernel.org>; Tue, 28 Oct 2025 16:30:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vDmaA-0007Kb-Nj; Tue, 28 Oct 2025 12:30:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vDma7-0007JQ-UB
 for grub-devel@gnu.org; Tue, 28 Oct 2025 12:29:59 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vDma4-00030a-Dc
 for grub-devel@gnu.org; Tue, 28 Oct 2025 12:29:59 -0400
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 59SELwUW003035;
 Tue, 28 Oct 2025 16:29:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=LDevbvjFA5MoSOPv6BTL/1NHVpscsBeREQymursVF
 G8=; b=q8bMyqbKwU2lxE2DJ/UnHD6MfRM4sOkUiyc3VfP6wtj1s/gupgBp2CT4H
 CQRMrSIvC/kTz7TSi7U6vx6PIY69quzDTIEzWGzY/Cf6CyZSVa3fyu3/xXOywXFA
 NKqZ/q1RSQIMB8U0G3XsqWT2+OtpFDWVSW30vvLkjZRHBk620+ZlsPPP2LyRaH+H
 RhOqMomcSKm7b4Vtc5B6GZYfFv5M5jY12gJnESUzvTU9x+ifkyZiv/I5stPYcZtb
 zaSYJJitiuFOrQkHwl00r+pc/yeu115+OfnCS6AZSCJkV9KmFAnyGMImGWpfGVT9
 fjtUC9pSdUfmB68yfsudk5LJo9GnA==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4a0p81wjnf-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 28 Oct 2025 16:29:49 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 59SEsJfg021587;
 Tue, 28 Oct 2025 16:29:48 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4a18vs42m6-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 28 Oct 2025 16:29:48 +0000
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com
 [10.20.54.102])
 by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 59SGTia813828462
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 28 Oct 2025 16:29:44 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 4851520043;
 Tue, 28 Oct 2025 16:29:44 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 4E42920040;
 Tue, 28 Oct 2025 16:29:43 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.43.4.5])
 by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 28 Oct 2025 16:29:43 +0000 (GMT)
From: Avnish Chouhan <avnish@linux.ibm.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, Avnish Chouhan <avnish@linux.ibm.com>
Subject: [PATCH] Fixing a memory leak in serial.c
Date: Tue, 28 Oct 2025 21:58:51 +0530
Message-ID: <20251028162851.63545-1-avnish@linux.ibm.com>
X-Mailer: git-send-email 2.46.0
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=fIQ0HJae c=1 sm=1 tr=0 ts=6900ef7d cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=x6icFKpwvdMA:10 a=VkNPw1HP01LnGYTKEx00:22 a=VnNF1IyMAAAA:8
 a=jDRWvviMTM_gpu2qaucA:9 a=zZCYzV9kfG8A:10
X-Proofpoint-ORIG-GUID: i8mioTAfV-nYMBrJNfm_fIW8Ck8qvMx0
X-Proofpoint-GUID: i8mioTAfV-nYMBrJNfm_fIW8Ck8qvMx0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMDI1MDAyNCBTYWx0ZWRfX1yJuoui0NjA6
 y1aMEfM5suKJ/BSDKWOpxP54NUjg6IMI1qyZ+9G5wRPIsk+7tbQcO5Ksye7aiNUVx/XhflqSkAe
 I4nZt30jnt78TumeNwsfMO8mukXwo3em/LcvP1p2NQ8KKrFhXtc/BKKwjlh8+jJiVhU0uKi1we2
 bBPb9pespC+7UIHoET87N3CYgJbjW197G49cqsoRw5L1run5TbXt6N8F/ilcaCvZR3kwh7oqfyj
 IDOoZotH1UQfcBtckcP0QElIlyDObQCTzAxqlZryNYAsaI68CGrAk5ZnyF3bVRHIYcad+8pa4po
 tUWLSWJ466fY5PKSl5qXX2mF742mbjqDK2ABIfOJ2E70ywn0bVQqXcSy0RR5tXhuo2xVTbLb83u
 Ut/C/TFesD7Z+NhmuSqXmIGBI5hGAg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-28_06,2025-10-22_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 suspectscore=0 spamscore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2510020000 definitions=main-2510250024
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

Z3J1Yl96YWxsb2MoKSBhbGxvY2F0ZXMgbWVtb3J5IGZvciBwb3J0LiBBbmQgaWYgdGhlIGFsbG9j
YXRpb24gZm9yCnBvcnQtPm5hbWUgZmFpbHMsIHRoZSBmdW5jdGlvbiByZXR1cm5zIE5VTEwgd2l0
aG91dCBmcmVlaW5nIHRoZQpwcmV2aW91c2x5IGFsbG9jYXRlZCBwb3J0IG1lbW9yeS4gVGhpcyBy
ZXN1bHRzIGluIGEgbWVtb3J5IGxlYWsuIFRvCmF2b2lkIHRoaXMsIHdlIG11c3QgZnJlZSBwb3J0
IGJlZm9yZSByZXR1cm5pbmcuCgpTaWduZWQtb2ZmLWJ5OiBBdm5pc2ggQ2hvdWhhbiA8YXZuaXNo
QGxpbnV4LmlibS5jb20+Ci0tLQogZ3J1Yi1jb3JlL3Rlcm0vaWVlZTEyNzUvc2VyaWFsLmMgfCA2
ICsrKysrLQogMSBmaWxlIGNoYW5nZWQsIDUgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoK
ZGlmZiAtLWdpdCBhL2dydWItY29yZS90ZXJtL2llZWUxMjc1L3NlcmlhbC5jIGIvZ3J1Yi1jb3Jl
L3Rlcm0vaWVlZTEyNzUvc2VyaWFsLmMKaW5kZXggYWMyYThmOC4uYjNhOGE3YyAxMDA2NDQKLS0t
IGEvZ3J1Yi1jb3JlL3Rlcm0vaWVlZTEyNzUvc2VyaWFsLmMKKysrIGIvZ3J1Yi1jb3JlL3Rlcm0v
aWVlZTEyNzUvc2VyaWFsLmMKQEAgLTIzNiw3ICsyMzYsMTEgQEAgYWRkX3BvcnQgKHN0cnVjdCBv
ZnNlcmlhbF9oYXNoX2VudCAqZW50KQogCQkJICAgICsgZ3J1Yl9zdHJsZW4gKGVudC0+c2hvcnRl
c3QpKTsKICAgcG9ydC0+ZWxlbSA9IGVudDsKICAgaWYgKCFwb3J0LT5uYW1lKQotICAgIHJldHVy
biBOVUxMOworICAgIHsKKyAgICAgIGdydWJfZnJlZSAocG9ydCk7CisgICAgICByZXR1cm4gTlVM
TDsKKyAgICB9CisKICAgcHRyID0gZ3J1Yl9zdHBjcHkgKHBvcnQtPm5hbWUsICJpZWVlMTI3NS8i
KTsKICAgZ3J1Yl9zdHJjcHkgKHB0ciwgZW50LT5zaG9ydGVzdCk7CiAKLS0gCjIuNDcuMQoKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
