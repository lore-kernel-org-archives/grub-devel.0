Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D400CC4167B
	for <grub-devel@archiver.kernel.org>; Thu, 30 Nov 2023 14:19:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r8hrX-0001GD-Kz; Thu, 30 Nov 2023 09:17:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r8hrP-00015o-5S
 for grub-devel@gnu.org; Thu, 30 Nov 2023 09:17:51 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r8hrM-0006p1-2H
 for grub-devel@gnu.org; Thu, 30 Nov 2023 09:17:46 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AUDOdsW025949; Thu, 30 Nov 2023 14:17:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : in-reply-to : references : mime-version :
 content-transfer-encoding; s=pp1;
 bh=7fI+Dt55Agp0cbP+BWS5HgKL/uplkvfdoCbdMnrJduI=;
 b=pDrpdKfePTXiFV7VDVqwdyGQtpYNmaW+PF+6BCTdeL47sPmqB1gOkwbbIOujCqvjBRrJ
 pW71vYzWSLD0skcBPrqPIcsjLWapc9Tx4/CKmW76MqI7OBJsYG5/rtS2LO5c5kSoSnY0
 jB5n36ymoy8WtCe+TXw7w8SH9Vcd5iZWCq9oFvg9YWMpShs16KklhH8fvVrnG5fQBS0M
 NkyGMI68aHEmEtsoBISfLbMgZxTD4nP20AnBEnsi8WUf8ySYZAc1W01q/yiu6ezTlvZs
 4ikh+xzuq2Ut9/aCRaGVFAKcUn6qhUkus2UDa7qPo2RdyO1JLanK+OXPJrbV4Dhajd1k Hw== 
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3upu8b9y8s-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 30 Nov 2023 14:17:36 +0000
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AUDnDZV008128; Thu, 30 Nov 2023 14:17:36 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3ukvrkxd5q-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 30 Nov 2023 14:17:36 +0000
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com
 [10.39.53.228])
 by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3AUEHYKZ57344380
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 30 Nov 2023 14:17:34 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 0862A58063;
 Thu, 30 Nov 2023 14:17:34 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 0AC7558059;
 Thu, 30 Nov 2023 14:17:33 +0000 (GMT)
Received: from sbct-2.pok.ibm.com?044watson.ibm.com (unknown [9.47.158.152])
 by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Thu, 30 Nov 2023 14:17:32 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, hbathini@linux.ibm.com, pavrampu@in.ibm.com,
 mpe@ellerman.id.au, cpscherr@us.ibm.com, mahesh@linux.ibm.com,
 sourabhjain@linux.ibm.com, avnish.chouhan@ibm.com,
 Stefan Berger <stefanb@linux.ibm.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v8 06/10] kern/ieee1275/cmain: ppc64: Introduce flags to
 identify KVM and Power VM
Date: Thu, 30 Nov 2023 09:17:20 -0500
Message-ID: <20231130141724.1803616-7-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20231130141724.1803616-1-stefanb@linux.ibm.com>
References: <20231130141724.1803616-1-stefanb@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: u7DnHVHFaBm0TFWB3Rl26I7W-nBAS2lD
X-Proofpoint-ORIG-GUID: u7DnHVHFaBm0TFWB3Rl26I7W-nBAS2lD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.997,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-30_12,2023-11-30_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 malwarescore=0
 priorityscore=1501 impostorscore=0 mlxscore=0 mlxlogscore=999 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 clxscore=1015 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2311060000
 definitions=main-2311300103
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
CjIuNDMuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
