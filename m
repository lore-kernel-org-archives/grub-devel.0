Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8B830C4167D
	for <grub-devel@archiver.kernel.org>; Fri, 10 Nov 2023 14:20:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r1SM7-0004lB-D5; Fri, 10 Nov 2023 09:19:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r1SM2-0004ZN-9U
 for grub-devel@gnu.org; Fri, 10 Nov 2023 09:19:27 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r1SM0-000209-Kx
 for grub-devel@gnu.org; Fri, 10 Nov 2023 09:19:26 -0500
Received: from pps.filterd (m0353728.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AAEBD1m015148; Fri, 10 Nov 2023 14:19:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : in-reply-to : references : mime-version :
 content-transfer-encoding; s=pp1;
 bh=FIO5k8USsT5vILks1fUYX7HRVlYCqtor/AO2g6fiUBg=;
 b=TDzgIOe7IWoOZSVIbM6PtVipbA+XjQW5B+5leyRRBrXs5JM+7/vPqUXbT6wp7kSaEgtL
 P0OKDMalNIJHU3MoNbdFHMbQ2PWMa2LPPzdyVHXBg06fcHWUOQIE8ttIH5tqLAxGFuUk
 DwujVJMMUJH/P1xYRysR5P7tD5ru9q44bmn0NA9Ulj8W1AZWWX0H3BCd78LgIl1Q5qcR
 Vdfya69vNGN8Dc/qrGhOeh+weCuad9MVP6RsVYbLCL+W13m488xUySOPxyxw9Xcp0HUq
 Pos4kinvQJkXSVZFYbxjLQnPnBy+zBlZ9hKK5ZOoZu34XyhgT8dJuxcToWI529IJYJ7P MA== 
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3u9nsjru89-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 10 Nov 2023 14:19:21 +0000
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AAE61u6004144; Fri, 10 Nov 2023 14:19:19 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 3u7w21bbk4-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 10 Nov 2023 14:19:19 +0000
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com
 [10.39.53.230])
 by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3AAEJHw313107856
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 10 Nov 2023 14:19:18 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A99A558054;
 Fri, 10 Nov 2023 14:19:17 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 9DDDE5805A;
 Fri, 10 Nov 2023 14:19:16 +0000 (GMT)
Received: from sbct-2.pok.ibm.com?044watson.ibm.com (unknown [9.47.158.152])
 by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 10 Nov 2023 14:19:16 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, hbathini@linux.ibm.com, pavrampu@in.ibm.com,
 mpe@ellerman.id.au, cpscherr@us.ibm.com, mahesh@linux.ibm.com,
 sourabhjain@linux.ibm.com, avnish.chouhan@ibm.com,
 Stefan Berger <stefanb@linux.ibm.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v3 06/10] kern/ieee1275/cmain: ppc64: Introduce flags to
 identify Power VM and KVM
Date: Fri, 10 Nov 2023 09:19:04 -0500
Message-ID: <20231110141908.3891074-7-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.41.0
In-Reply-To: <20231110141908.3891074-1-stefanb@linux.ibm.com>
References: <20231110141908.3891074-1-stefanb@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: bLxxNdSVnblYc0xkBX9_uRlT7BabxcKU
X-Proofpoint-ORIG-GUID: bLxxNdSVnblYc0xkBX9_uRlT7BabxcKU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-10_11,2023-11-09_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0
 mlxlogscore=943 mlxscore=0 bulkscore=0 adultscore=0 clxscore=1015
 impostorscore=0 malwarescore=0 priorityscore=1501 phishscore=0 spamscore=0
 suspectscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2311060000 definitions=main-2311100118
Received-SPF: pass client-ip=148.163.156.1; envelope-from=stefanb@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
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

SW50cm9kdWNlIGZsYWdzIHRvIGlkZW50aWZ5IFBvd2VyVk0gYW5kIFBvd2VyS1ZNIGFuZCBzZXQg
dGhlbSB3aGVyZQplYWNoIHR5cGUgb2YgaG9zdCBoYXMgYmVlbiBkZXRlY3RlZC4KClNpZ25lZC1v
ZmYtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGludXguaWJtLmNvbT4KUmV2aWV3ZWQtYnk6
IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+CkNjOiBIYXJpIEJhdGhpbmkg
PGhiYXRoaW5pQGxpbnV4LmlibS5jb20+CkNjOiBQYXZpdGhyYSBQcmFrYXNoIDxwYXZyYW1wdUBp
bi5pYm0uY29tPgpDYzogTWljaGFlbCBFbGxlcm1hbiA8bXBlQGVsbGVybWFuLmlkLmF1PgpDYzog
Q2Fyb2x5biBTY2hlcnJlciA8Y3BzY2hlcnJAdXMuaWJtLmNvbT4KQ2M6IE1haGVzaCBTYWxnYW9u
a2FyIDxtYWhlc2hAbGludXguaWJtLmNvbT4KQ2M6IFNvdXJhYmggSmFpbiA8c291cmFiaGphaW5A
bGludXguaWJtLmNvbT4KLS0tCiBncnViLWNvcmUva2Vybi9pZWVlMTI3NS9jbWFpbi5jICB8IDYg
KysrKystCiBpbmNsdWRlL2dydWIvaWVlZTEyNzUvaWVlZTEyNzUuaCB8IDQgKysrKwogMiBmaWxl
cyBjaGFuZ2VkLCA5IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9n
cnViLWNvcmUva2Vybi9pZWVlMTI3NS9jbWFpbi5jIGIvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUv
Y21haW4uYwppbmRleCA0MDBkODVkMjguLmNjN2MzMjg3MyAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3Jl
L2tlcm4vaWVlZTEyNzUvY21haW4uYworKysgYi9ncnViLWNvcmUva2Vybi9pZWVlMTI3NS9jbWFp
bi5jCkBAIC0xMjYsNyArMTI2LDEwIEBAIGdydWJfaWVlZTEyNzVfZmluZF9vcHRpb25zICh2b2lk
KQogCiAjaWYgZGVmaW5lZChfX3Bvd2VycGNfXykKICAgICAgIGlmIChncnViX3N0cm5jbXAgKHRt
cCwgIklCTSwiLCA0KSA9PSAwKQotCWdydWJfaWVlZTEyNzVfc2V0X2ZsYWcgKEdSVUJfSUVFRTEy
NzVfRkxBR19DQU5fVFJZX0NBU19GT1JfTU9SRV9NRU1PUlkpOworCXsKKwkgIGdydWJfaWVlZTEy
NzVfc2V0X2ZsYWcgKEdSVUJfSUVFRTEyNzVfRkxBR19DQU5fVFJZX0NBU19GT1JfTU9SRV9NRU1P
UlkpOworCSAgZ3J1Yl9pZWVlMTI3NV9zZXRfZmxhZyAoR1JVQl9JRUVFMTI3NV9GTEFHX1BPV0VS
X1ZNKTsKKwl9CiAjZW5kaWYKICAgICB9CiAKQEAgLTE5Myw2ICsxOTYsNyBAQCBncnViX2llZWUx
Mjc1X2ZpbmRfb3B0aW9ucyAodm9pZCkKICAgICAgIGdydWJfaWVlZTEyNzVfc2V0X2ZsYWcgKEdS
VUJfSUVFRTEyNzVfRkxBR19OT19QUkUxXzVNX0NMQUlNKTsKIAogICAgICAgZ3J1Yl9pZWVlMTI3
NV9zZXRfZmxhZyAoR1JVQl9JRUVFMTI3NV9GTEFHX0hBU19DVVJTT1JPTk9GRik7CisgICAgICBn
cnViX2llZWUxMjc1X3NldF9mbGFnIChHUlVCX0lFRUUxMjc1X0ZMQUdfUE9XRVJfS1ZNKTsKICAg
ICB9CiB9CiAKZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9pZWVlMTI3NS9pZWVlMTI3NS5oIGIv
aW5jbHVkZS9ncnViL2llZWUxMjc1L2llZWUxMjc1LmgKaW5kZXggOWY2NjlmYmVlLi41YjdhMzZh
ZDggMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi9pZWVlMTI3NS9pZWVlMTI3NS5oCisrKyBiL2lu
Y2x1ZGUvZ3J1Yi9pZWVlMTI3NS9pZWVlMTI3NS5oCkBAIC0xNDAsNiArMTQwLDEwIEBAIGVudW0g
Z3J1Yl9pZWVlMTI3NV9mbGFnCiAgICAqIG9ubHkgMjU2TUIgaW4gc2l6ZSwgdHJ5IGFza2luZyBm
b3IgbW9yZSB3aXRoIENBUy4KICAgICovCiAgIEdSVUJfSUVFRTEyNzVfRkxBR19DQU5fVFJZX0NB
U19GT1JfTU9SRV9NRU1PUlksCisKKyAgR1JVQl9JRUVFMTI3NV9GTEFHX1BPV0VSX1ZNLAorCisg
IEdSVUJfSUVFRTEyNzVfRkxBR19QT1dFUl9LVk0sCiAjZW5kaWYKIH07CiAKLS0gCjIuMjUuMQoK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
