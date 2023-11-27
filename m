Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BBC29C4167B
	for <grub-devel@archiver.kernel.org>; Mon, 27 Nov 2023 12:00:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r7aGj-00055I-Mo; Mon, 27 Nov 2023 06:59:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r7aGg-00054A-Fc
 for grub-devel@gnu.org; Mon, 27 Nov 2023 06:59:14 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r7aGe-0000NZ-Re
 for grub-devel@gnu.org; Mon, 27 Nov 2023 06:59:14 -0500
Received: from pps.filterd (m0353728.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3ARAeW7g017792; Mon, 27 Nov 2023 11:59:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : in-reply-to : references : mime-version :
 content-transfer-encoding; s=pp1;
 bh=nZWltJ8r7Xz8k5agP2L4SKzyb2P869gwp6SJfQKkZek=;
 b=rG+xFXUWfons2seNiPRjVmUTxQqxD+wbYnB7SiXTpeHroIrUKCSU+0b7pG2L8HDZvdRb
 qL226MQ9sFJdhU5MlWamtDCJMUEhAOYSGatRW+YDko/9Q3OwrR2ilesrfd2UP81mX6E5
 b4IBjp6xoo8VRBbb8253zi1u90sQApAO3mfc22LD4NXWUUPyXG+nxEZ8BNm2+jyi4wtR
 +PG8xlmsWBby6+uOZ+ElHFBR37EkUAZEg3BFKIEtzYTgSkUT+7ojHhk31reznsQUO5Hg
 HgrUM66WwD58Ql+qGyQNmttukXhcW6XYydtt/xudH216/S3ZMAE2OQ48odD+Ygv/3y6a tg== 
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3ukrjearpb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 27 Nov 2023 11:59:05 +0000
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 3ARBYaX2015746; Mon, 27 Nov 2023 11:59:04 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3ukumy8kqt-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 27 Nov 2023 11:59:04 +0000
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com
 [10.241.53.101])
 by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3ARBx1K95308980
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 27 Nov 2023 11:59:01 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id DDF2C5805A;
 Mon, 27 Nov 2023 11:59:00 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 4243F58051;
 Mon, 27 Nov 2023 11:59:00 +0000 (GMT)
Received: from sbct-2.pok.ibm.com?044watson.ibm.com (unknown [9.47.158.152])
 by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 27 Nov 2023 11:59:00 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, hbathini@linux.ibm.com, pavrampu@in.ibm.com,
 mpe@ellerman.id.au, cpscherr@us.ibm.com, mahesh@linux.ibm.com,
 sourabhjain@linux.ibm.com, avnish.chouhan@ibm.com,
 Stefan Berger <stefanb@linux.ibm.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v7 06/10] kern/ieee1275/cmain: ppc64: Introduce flags to
 identify KVM and Power VM
Date: Mon, 27 Nov 2023 06:58:49 -0500
Message-ID: <20231127115853.718827-7-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.42.0
In-Reply-To: <20231127115853.718827-1-stefanb@linux.ibm.com>
References: <20231127115853.718827-1-stefanb@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: VyCXJYocv4Fk05xlYyigvDk6QEDxURbB
X-Proofpoint-ORIG-GUID: VyCXJYocv4Fk05xlYyigvDk6QEDxURbB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-27_09,2023-11-27_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0
 priorityscore=1501 lowpriorityscore=0 impostorscore=0 clxscore=1015
 mlxlogscore=999 spamscore=0 bulkscore=0 mlxscore=0 phishscore=0
 adultscore=0 suspectscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.12.0-2311060000 definitions=main-2311270081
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

SW50cm9kdWNlIGZsYWdzIHRvIGlkZW50aWZ5IFBvd2VyVk0gYW5kIEtWTSBvbiBQb3dlciBhbmQg
c2V0IHRoZW0gd2hlcmUKZWFjaCB0eXBlIG9mIGhvc3QgaGFzIGJlZW4gZGV0ZWN0ZWQuCgpTaWdu
ZWQtb2ZmLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4LmlibS5jb20+ClJldmlld2Vk
LWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgpDYzogSGFyaSBCYXRo
aW5pIDxoYmF0aGluaUBsaW51eC5pYm0uY29tPgpDYzogUGF2aXRocmEgUHJha2FzaCA8cGF2cmFt
cHVAaW4uaWJtLmNvbT4KQ2M6IE1pY2hhZWwgRWxsZXJtYW4gPG1wZUBlbGxlcm1hbi5pZC5hdT4K
Q2M6IENhcm9seW4gU2NoZXJyZXIgPGNwc2NoZXJyQHVzLmlibS5jb20+CkNjOiBNYWhlc2ggU2Fs
Z2FvbmthciA8bWFoZXNoQGxpbnV4LmlibS5jb20+CkNjOiBTb3VyYWJoIEphaW4gPHNvdXJhYmhq
YWluQGxpbnV4LmlibS5jb20+Ci0tLQogZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvY21haW4uYyAg
fCA4ICsrKysrKystCiBpbmNsdWRlL2dydWIvaWVlZTEyNzUvaWVlZTEyNzUuaCB8IDQgKysrKwog
MiBmaWxlcyBjaGFuZ2VkLCAxMSBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0t
Z2l0IGEvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvY21haW4uYyBiL2dydWItY29yZS9rZXJuL2ll
ZWUxMjc1L2NtYWluLmMKaW5kZXggNDAwZDg1ZDI4Li5lNzRkZTMyNDggMTAwNjQ0Ci0tLSBhL2dy
dWItY29yZS9rZXJuL2llZWUxMjc1L2NtYWluLmMKKysrIGIvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEy
NzUvY21haW4uYwpAQCAtMTI2LDcgKzEyNiwxMCBAQCBncnViX2llZWUxMjc1X2ZpbmRfb3B0aW9u
cyAodm9pZCkKIAogI2lmIGRlZmluZWQoX19wb3dlcnBjX18pCiAgICAgICBpZiAoZ3J1Yl9zdHJu
Y21wICh0bXAsICJJQk0sIiwgNCkgPT0gMCkKLQlncnViX2llZWUxMjc1X3NldF9mbGFnIChHUlVC
X0lFRUUxMjc1X0ZMQUdfQ0FOX1RSWV9DQVNfRk9SX01PUkVfTUVNT1JZKTsKKwl7CisJICBncnVi
X2llZWUxMjc1X3NldF9mbGFnIChHUlVCX0lFRUUxMjc1X0ZMQUdfQ0FOX1RSWV9DQVNfRk9SX01P
UkVfTUVNT1JZKTsKKwkgIGdydWJfaWVlZTEyNzVfc2V0X2ZsYWcgKEdSVUJfSUVFRTEyNzVfRkxB
R19QT1dFUl9WTSk7CisJfQogI2VuZGlmCiAgICAgfQogCkBAIC0xOTMsNiArMTk2LDkgQEAgZ3J1
Yl9pZWVlMTI3NV9maW5kX29wdGlvbnMgKHZvaWQpCiAgICAgICBncnViX2llZWUxMjc1X3NldF9m
bGFnIChHUlVCX0lFRUUxMjc1X0ZMQUdfTk9fUFJFMV81TV9DTEFJTSk7CiAKICAgICAgIGdydWJf
aWVlZTEyNzVfc2V0X2ZsYWcgKEdSVUJfSUVFRTEyNzVfRkxBR19IQVNfQ1VSU09ST05PRkYpOwor
I2lmIGRlZmluZWQoX19wb3dlcnBjX18pCisgICAgICBncnViX2llZWUxMjc1X3NldF9mbGFnIChH
UlVCX0lFRUUxMjc1X0ZMQUdfUE9XRVJfS1ZNKTsKKyNlbmRpZgogICAgIH0KIH0KIApkaWZmIC0t
Z2l0IGEvaW5jbHVkZS9ncnViL2llZWUxMjc1L2llZWUxMjc1LmggYi9pbmNsdWRlL2dydWIvaWVl
ZTEyNzUvaWVlZTEyNzUuaAppbmRleCA5ZjY2OWZiZWUuLmRkZGIzODUxNCAxMDA2NDQKLS0tIGEv
aW5jbHVkZS9ncnViL2llZWUxMjc1L2llZWUxMjc1LmgKKysrIGIvaW5jbHVkZS9ncnViL2llZWUx
Mjc1L2llZWUxMjc1LmgKQEAgLTE0MSw2ICsxNDEsMTAgQEAgZW51bSBncnViX2llZWUxMjc1X2Zs
YWcKICAgICovCiAgIEdSVUJfSUVFRTEyNzVfRkxBR19DQU5fVFJZX0NBU19GT1JfTU9SRV9NRU1P
UlksCiAjZW5kaWYKKworICBHUlVCX0lFRUUxMjc1X0ZMQUdfUE9XRVJfVk0sCisKKyAgR1JVQl9J
RUVFMTI3NV9GTEFHX1BPV0VSX0tWTSwKIH07CiAKIGV4dGVybiBpbnQgRVhQT1JUX0ZVTkMoZ3J1
Yl9pZWVlMTI3NV90ZXN0X2ZsYWcpIChlbnVtIGdydWJfaWVlZTEyNzVfZmxhZyBmbGFnKTsKLS0g
CjIuNDIuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
