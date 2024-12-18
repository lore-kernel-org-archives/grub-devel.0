Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E4BD7E77187
	for <grub-devel@archiver.kernel.org>; Wed, 18 Dec 2024 14:58:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tNvVE-0003hr-0b; Wed, 18 Dec 2024 09:58:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1tNvVC-0003fE-LG
 for grub-devel@gnu.org; Wed, 18 Dec 2024 09:58:18 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1tNvVA-0005sN-56
 for grub-devel@gnu.org; Wed, 18 Dec 2024 09:58:18 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 4BI861Et028027;
 Wed, 18 Dec 2024 14:58:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=SuWkfj9p6hnO6FvJy
 4rEXPEDLp0d66tm6CAimZhoMYo=; b=qtvnm90GnvH+RlryW5HpMeFSY8EroN1yi
 PqzCtdSZr7yOrLAIoZicnaCUn9THEfgwiUFJunIZV3l092YzfoPyr7ooyDbL6Sx7
 ZBy4i+RW7jm+sE+ws6V6Lkx/qIqaBTaCp0f+b2H5m+a23HauHQnoHeozpptNXzvI
 M6cbw3ib9i14gj48VS4hg44CiktOnO9sVp73qPbjsk1eOhi0owJDmigTIiBfMUkG
 xKvfwUbWULeUk3H8vOSv8rvKz81AZ2zjxE18aUPzWULbDx1a/3KlnS/lfex4hgR2
 /HBxbUHTT137byskmcD/oXAR5q6EjtXWSVpy1VZM8YtTiSVNiO4fg==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 43ktk2hvc1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 18 Dec 2024 14:58:13 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 4BIBnV1O029329;
 Wed, 18 Dec 2024 14:58:12 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 43hmbsrm8n-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 18 Dec 2024 14:58:12 +0000
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 4BIEw83i14221754
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 18 Dec 2024 14:58:09 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id DFA2E20049;
 Wed, 18 Dec 2024 14:58:08 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 8799120040;
 Wed, 18 Dec 2024 14:58:06 +0000 (GMT)
Received: from sudhakarkuppusamy-laptop.ibmuc.com (unknown [9.43.100.95])
 by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 18 Dec 2024 14:58:06 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, stefanb@linux.ibm.com,
 avnish@linux.ibm.com, nayna@linux.ibm.com, ssrish@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Subject: [PATCH v1 04/21] dl: provide a fake grub_dl_set_persistent for the
 emu target
Date: Wed, 18 Dec 2024 20:26:30 +0530
Message-ID: <20241218145647.1390837-5-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20241218145647.1390837-1-sudhakar@linux.ibm.com>
References: <20241218145647.1390837-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: QYI0MOrifPU8GBEh4Jgc-W9seFRdNrnH
X-Proofpoint-ORIG-GUID: QYI0MOrifPU8GBEh4Jgc-W9seFRdNrnH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-15_01,2024-10-11_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 mlxscore=0
 spamscore=0 impostorscore=0 clxscore=1015 mlxlogscore=704 adultscore=0
 phishscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 suspectscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2411120000 definitions=main-2412180113
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -37
X-Spam_score: -3.8
X-Spam_bar: ---
X-Spam_report: (-3.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=-1.116, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+CgpUcnlpbmcgdG8gc3RhcnQgZ3J1
Yi1lbXUgd2l0aCBhIG1vZHVsZSB0aGF0IGNhbGxzIGdydWJfZGxfc2V0X3BlcnNpc3RlbnQKd2ls
bCBjcmFzaCBiZWNhdXNlIGdydWItZW11IGZha2VzIG1vZHVsZXMgYW5kIHBhc3NlcyBOVUxMIHRv
IHRoZSBtb2R1bGUKaW5pdCBmdW5jdGlvbi4KClByb3ZpZGUgYW4gZW1wdHkgZnVuY3Rpb24gZm9y
IHRoZSBlbXUgY2FzZS4KCkZpeGVzOiBlZTc4MDhlMjE5N2MgKGRsOiBBZGQgc3VwcG9ydCBmb3Ig
cGVyc2lzdGVudCBtb2R1bGVzKQpTaWduZWQtb2ZmLWJ5OiBEYW5pZWwgQXh0ZW5zIDxkamFAYXh0
ZW5zLm5ldD4KU2lnbmVkLW9mZi1ieTogU3VkaGFrYXIgS3VwcHVzYW15IDxzdWRoYWthckBsaW51
eC5pYm0uY29tPgotLS0KIGluY2x1ZGUvZ3J1Yi9kbC5oIHwgMTEgKysrKysrKysrKysKIDEgZmls
ZSBjaGFuZ2VkLCAxMSBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL2Rs
LmggYi9pbmNsdWRlL2dydWIvZGwuaAppbmRleCA3NTBmYzhkM2QuLmZiNDQ3Njc5NyAxMDA2NDQK
LS0tIGEvaW5jbHVkZS9ncnViL2RsLmgKKysrIGIvaW5jbHVkZS9ncnViL2RsLmgKQEAgLTI0Miwx
MSArMjQyLDIyIEBAIGdydWJfZGxfZ2V0IChjb25zdCBjaGFyICpuYW1lKQogICByZXR1cm4gMDsK
IH0KIAorI2lmZGVmIEdSVUJfTUFDSElORV9FTVUKKy8qCisgKiBVbmRlciBncnViLWVtdSwgbW9k
dWxlcyBhcmUgZmFrZWQgYW5kIE5VTEwgaXMgcGFzc2VkIHRvIEdSVUJfTU9EX0lOSVQuCisgKiBT
byB3ZSBmYWtlIHRoaXMgb3V0IHRvIGF2b2lkIGEgTlVMTCBkZXJlZi4KKyAqLworc3RhdGljIGlu
bGluZSB2b2lkCitncnViX2RsX3NldF9wZXJzaXN0ZW50IChncnViX2RsX3QgbW9kIF9fYXR0cmli
dXRlX18oKHVudXNlZCkpKQoreworfQorI2Vsc2UKIHN0YXRpYyBpbmxpbmUgdm9pZAogZ3J1Yl9k
bF9zZXRfcGVyc2lzdGVudCAoZ3J1Yl9kbF90IG1vZCkKIHsKICAgbW9kLT5wZXJzaXN0ZW50ID0g
MTsKIH0KKyNlbmRpZgogCiBzdGF0aWMgaW5saW5lIGludAogZ3J1Yl9kbF9pc19wZXJzaXN0ZW50
IChncnViX2RsX3QgbW9kKQotLSAKMi40My41CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
