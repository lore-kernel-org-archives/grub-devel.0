Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AC3BAC07CA9
	for <grub-devel@archiver.kernel.org>; Thu, 30 Nov 2023 14:19:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r8hrV-0001Ey-3P; Thu, 30 Nov 2023 09:17:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r8hrN-000157-Cr
 for grub-devel@gnu.org; Thu, 30 Nov 2023 09:17:45 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r8hrK-0006om-GC
 for grub-devel@gnu.org; Thu, 30 Nov 2023 09:17:45 -0500
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AUDnYqT001404; Thu, 30 Nov 2023 14:17:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : in-reply-to : references : mime-version :
 content-transfer-encoding; s=pp1;
 bh=AKAsDxb7yF9JDlyFy7iAe7ZQtxRVtAkUB0SVfOfb4qU=;
 b=RDiBdvueU8b+r+NNbXPSYJxYawUK+SbMTOeXu4KgyDVBnT2v0nJupO2icXwue5T2bjGv
 p14grNyMHdTfAm5U9yNF/fbGdqkvIYMnVyvzy2R4LgMy8edwiU1EQVDignATIkHaVtsy
 f22naZpSNmlWrFKawRAdjlKrfJGhT9c+fpqVabxV1uIAWB7P7T3hgCQI1KuK8pnQr6xB
 hcnthetQa/zfv49tZHUtGQ1QYx/psDbEz3CVxbYuTUTJlFVQeJbNxRCa1ev7aIcEwcIK
 Y8hWZXUK2qvg6CtLjIs0mupk/ybweWCabRozrLRPnn11ruTRjA9qY9LhiXLgQ+Eyg3dC qA== 
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3upu2vhxqv-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 30 Nov 2023 14:17:35 +0000
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AUDmwFa006089; Thu, 30 Nov 2023 14:17:34 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 3ukwy260tf-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 30 Nov 2023 14:17:34 +0000
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com
 [10.39.53.228])
 by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3AUEHVlR17564366
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 30 Nov 2023 14:17:32 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id B211358055;
 Thu, 30 Nov 2023 14:17:31 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id B3E5D5804B;
 Thu, 30 Nov 2023 14:17:30 +0000 (GMT)
Received: from sbct-2.pok.ibm.com?044watson.ibm.com (unknown [9.47.158.152])
 by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Thu, 30 Nov 2023 14:17:30 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, hbathini@linux.ibm.com, pavrampu@in.ibm.com,
 mpe@ellerman.id.au, cpscherr@us.ibm.com, mahesh@linux.ibm.com,
 sourabhjain@linux.ibm.com, avnish.chouhan@ibm.com,
 Stefan Berger <stefanb@linux.ibm.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v8 04/10] kern/ieee1275/init: ppc64: Add support for alignment
 requirements
Date: Thu, 30 Nov 2023 09:17:18 -0500
Message-ID: <20231130141724.1803616-5-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20231130141724.1803616-1-stefanb@linux.ibm.com>
References: <20231130141724.1803616-1-stefanb@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: kr2yn9XFfttEh0ENhNmmupykKZeFJTc0
X-Proofpoint-ORIG-GUID: kr2yn9XFfttEh0ENhNmmupykKZeFJTc0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.997,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-30_12,2023-11-30_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0
 mlxlogscore=999 adultscore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 phishscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2311060000 definitions=main-2311300103
Received-SPF: pass client-ip=148.163.158.5; envelope-from=stefanb@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

QWRkIHN1cHBvcnQgZm9yIG1lbW9yeSBhbGlnbm1lbnQgcmVxdWlyZW1lbnRzIGFuZCBhZGp1c3Qg
YSBjYW5kaWRhdGUKYWRkcmVzcyB0byBpdCBiZWZvcmUgY2hlY2tpbmcgd2hldGhlciB0aGUgYmxv
Y2sgaXMgbGFyZ2UgZW5vdWdoLiBUaGlzCm11c3QgYmUgZG9uZSBpbiB0aGlzIG9yZGVyIHNpbmNl
IHRoZSBhbGlnbm1lbnQgYWRqdXN0bWVudCBjYW4gbWFrZSBhCmJsb2NrIHNtYWxsZXIgdGhhbiB3
aGF0IHdhcyByZXF1ZXN0ZWQuCgpOb25lIG9mIHRoZSBjdXJyZW50IGNhbGxlcnMgaGFzIG1lbW9y
eSBhbGlnbm1lbnQgcmVxdWlyZW1lbnRzIGJ1dCB0aGUKaWVlZTEyNzUgbG9hZGVyIGZvciBrZXJu
ZWwgYW5kIGluaXRyZCB3aWxsIHVzZSBpdCB0byBjb252ZXkgdGhlbS4KClNpZ25lZC1vZmYtYnk6
IHN0ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGludXguaWJtLmNvbT4KUmV2aWV3ZWQtYnk6IERhbmll
bCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+CkNjOiBIYXJpIEJhdGhpbmkgPGhiYXRo
aW5pQGxpbnV4LmlibS5jb20+CkNjOiBQYXZpdGhyYSBQcmFrYXNoIDxwYXZyYW1wdUBpbi5pYm0u
Y29tPgpDYzogTWljaGFlbCBFbGxlcm1hbiA8bXBlQGVsbGVybWFuLmlkLmF1PgpDYzogQ2Fyb2x5
biBTY2hlcnJlciA8Y3BzY2hlcnJAdXMuaWJtLmNvbT4KQ2M6IE1haGVzaCBTYWxnYW9ua2FyIDxt
YWhlc2hAbGludXguaWJtLmNvbT4KQ2M6IFNvdXJhYmggSmFpbiA8c291cmFiaGphaW5AbGludXgu
aWJtLmNvbT4KLS0tCiBncnViLWNvcmUva2Vybi9pZWVlMTI3NS9pbml0LmMgfCAxNCArKysrKysr
KysrKysrKwogaW5jbHVkZS9ncnViL2llZWUxMjc1L2FsbG9jLmggIHwgIDEgKwogMiBmaWxlcyBj
aGFuZ2VkLCAxNSBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4vaWVl
ZTEyNzUvaW5pdC5jIGIvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaW5pdC5jCmluZGV4IDRiOWZh
Y2U1OS4uOWExMjQzNjM5IDEwMDY0NAotLS0gYS9ncnViLWNvcmUva2Vybi9pZWVlMTI3NS9pbml0
LmMKKysrIGIvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaW5pdC5jCkBAIC01MDIsNiArNTAyLDIw
IEBAIHJlZ2lvbnNfY2xhaW0gKGdydWJfdWludDY0X3QgYWRkciwgZ3J1Yl91aW50NjRfdCBsZW4s
IGdydWJfbWVtb3J5X3R5cGVfdCB0eXBlLAogICAgICAgICAgICAgfQogICAgICAgICB9CiAgICAg
fQorCisgIC8qIEhvbm9yIGFsaWdubWVudCByZXN0cmljdGlvbnMgb24gY2FuZGlkYXRlIGFkZHIg
Ki8KKyAgaWYgKHJjci0+YWxpZ24pCisgICAgeworICAgICAgZ3J1Yl91aW50NjRfdCBhbGlnbl9h
ZGRyID0gQUxJR05fVVAgKGFkZHIsIHJjci0+YWxpZ24pOworICAgICAgZ3J1Yl91aW50NjRfdCBk
ID0gYWxpZ25fYWRkciAtIGFkZHI7CisKKyAgICAgIGlmIChkID4gbGVuKQorICAgICAgICByZXR1
cm4gMDsKKworICAgICAgbGVuIC09IGQ7CisgICAgICBhZGRyID0gYWxpZ25fYWRkcjsKKyAgICB9
CisKICAgaWYgKHJjci0+ZmxhZ3MgJiBHUlVCX01NX0FERF9SRUdJT05fQ09OU0VDVVRJVkUgJiYg
bGVuIDwgcmNyLT50b3RhbCkKICAgICByZXR1cm4gMDsKIApkaWZmIC0tZ2l0IGEvaW5jbHVkZS9n
cnViL2llZWUxMjc1L2FsbG9jLmggYi9pbmNsdWRlL2dydWIvaWVlZTEyNzUvYWxsb2MuaAppbmRl
eCBmMzA2NWZmMzEuLmUzMTRjOTg5ZCAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL2llZWUxMjc1
L2FsbG9jLmgKKysrIGIvaW5jbHVkZS9ncnViL2llZWUxMjc1L2FsbG9jLmgKQEAgLTMwLDYgKzMw
LDcgQEAgc3RydWN0IHJlZ2lvbnNfY2xhaW1fcmVxdWVzdCB7CiAgIGdydWJfdWludDMyX3QgdG90
YWw7ICAgIC8qIG51bWJlciBvZiByZXF1ZXN0ZWQgYnl0ZXMgKi8KICAgYm9vbCBpbml0X3JlZ2lv
bjsgICAgICAgLyogd2hldGhlciB0byBhZGQgbWVtb3J5IHRvIHRoZSBoZWFwIHVzaW5nIGdydWJf
bW1faW5pdF9yZWdpb24oKSAqLwogICBncnViX3VpbnQ2NF90IGFkZHI7ICAgICAvKiByZXN1bHQg
YWRkcmVzcyAqLworICBncnViX3NpemVfdCBhbGlnbjsgICAgICAvKiBhbGlnbm1lbnQgcmVzdHJp
Y3Rpb25zICovCiB9OwogCiAjZW5kaWYgLyogR1JVQl9JRUVFMTI3NV9BTExPQ19IRUFERVIgKi8K
LS0gCjIuNDMuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xp
c3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
