Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E1A38C4167B
	for <grub-devel@archiver.kernel.org>; Thu, 30 Nov 2023 14:18:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r8hrp-0001Nq-VO; Thu, 30 Nov 2023 09:18:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r8hrN-000156-Bn
 for grub-devel@gnu.org; Thu, 30 Nov 2023 09:17:45 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r8hrL-0006os-GC
 for grub-devel@gnu.org; Thu, 30 Nov 2023 09:17:45 -0500
Received: from pps.filterd (m0353727.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AUDlRph023816; Thu, 30 Nov 2023 14:17:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : in-reply-to : references : mime-version :
 content-transfer-encoding; s=pp1;
 bh=+sTKEuC1OpZmHfBsbabOzuMsv7lUiL+SLgKeQKTQOkg=;
 b=OyMq2X32lvBcYB1vSGL5cXgufC97mlIOXZzSjL6rKlDQPk3MGhdNg8lWtSIBBktDxMUE
 loFGVA1yhvIk4zopoyIZQrPKUpNGguKhRioqwbweSF51AQtDU+8WsDqhUXO74Mc86lUW
 Jv1DlDO0BT+Oee/TQ2yFxhcTLxrxSJ/dPLgN7wx8HWevuaPmMWc9JEcWhADJwTXZHWkE
 b3dOVsfeAl4l2KwEZN+jyITnJ6kkgbQ8LRk48lmh5ctzpZux2OBCdMSqZ69jvxyJAC10
 E4GHae0gDyrjnspSavrkNGJ6OeXXB1TQyZjwmj3aiHrPCqBjz7MRi7P71Q2PzA6BpE1o Kg== 
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3upuk2s0uu-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 30 Nov 2023 14:17:37 +0000
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AUDn2Sh022688; Thu, 30 Nov 2023 14:17:35 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3ukv8nxheq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 30 Nov 2023 14:17:35 +0000
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com
 [10.39.53.228])
 by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3AUEHXeY22086158
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 30 Nov 2023 14:17:33 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id CD7515806E;
 Thu, 30 Nov 2023 14:17:32 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D934758059;
 Thu, 30 Nov 2023 14:17:31 +0000 (GMT)
Received: from sbct-2.pok.ibm.com?044watson.ibm.com (unknown [9.47.158.152])
 by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Thu, 30 Nov 2023 14:17:31 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, hbathini@linux.ibm.com, pavrampu@in.ibm.com,
 mpe@ellerman.id.au, cpscherr@us.ibm.com, mahesh@linux.ibm.com,
 sourabhjain@linux.ibm.com, avnish.chouhan@ibm.com,
 Stefan Berger <stefanb@linux.ibm.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v8 05/10] kern/ieee1275/init: ppc64: Rename regions_claim to
 grub_regions_claim
Date: Thu, 30 Nov 2023 09:17:19 -0500
Message-ID: <20231130141724.1803616-6-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20231130141724.1803616-1-stefanb@linux.ibm.com>
References: <20231130141724.1803616-1-stefanb@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: fgwG2aUj5kdj9nG-pSCaxfzTx4DhQVmr
X-Proofpoint-ORIG-GUID: fgwG2aUj5kdj9nG-pSCaxfzTx4DhQVmr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.997,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-30_13,2023-11-30_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0
 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0 suspectscore=0
 mlxscore=0 lowpriorityscore=0 mlxlogscore=999 malwarescore=0 clxscore=1015
 phishscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2311060000 definitions=main-2311300103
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

UmVuYW1lIHJlZ2lvbnNfY2xhaW0oKSB0byBncnViX3JlZ2lvbnNfY2xhaW0oKSB0byBtYWtlIGl0
IGF2YWlsYWJsZSBmb3IKbWVtb3J5IGFsbG9jYXRpb24uIFRoZSBpZWVlMTI3NSBsb2FkZXIgd2ls
bCB1c2UgdGhpcyBmdW5jdGlvbiBvbiBQb3dlclZNCmFuZCBLVk0gb24gUG93ZXIgYW5kIHRodXMg
YXZvaWQgdXNhZ2Ugb2YgbWVtb3J5IHRoYXQgaXQgaXMgbm90IGFsbG93ZWQKdG8gdXNlLgoKU2ln
bmVkLW9mZi1ieTogU3RlZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgpSZXZpZXdl
ZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KQ2M6IEhhcmkgQmF0
aGluaSA8aGJhdGhpbmlAbGludXguaWJtLmNvbT4KQ2M6IFBhdml0aHJhIFByYWthc2ggPHBhdnJh
bXB1QGluLmlibS5jb20+CkNjOiBNaWNoYWVsIEVsbGVybWFuIDxtcGVAZWxsZXJtYW4uaWQuYXU+
CkNjOiBDYXJvbHluIFNjaGVycmVyIDxjcHNjaGVyckB1cy5pYm0uY29tPgpDYzogTWFoZXNoIFNh
bGdhb25rYXIgPG1haGVzaEBsaW51eC5pYm0uY29tPgpDYzogU291cmFiaCBKYWluIDxzb3VyYWJo
amFpbkBsaW51eC5pYm0uY29tPgotLS0KIGdydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQuYyB8
IDEwICsrKysrLS0tLS0KIGluY2x1ZGUvZ3J1Yi9pZWVlMTI3NS9hbGxvYy5oICB8ICAzICsrKwog
MiBmaWxlcyBjaGFuZ2VkLCA4IGluc2VydGlvbnMoKyksIDUgZGVsZXRpb25zKC0pCgpkaWZmIC0t
Z2l0IGEvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaW5pdC5jIGIvZ3J1Yi1jb3JlL2tlcm4vaWVl
ZTEyNzUvaW5pdC5jCmluZGV4IDlhMTI0MzYzOS4uYTkyNTU4ZTBlIDEwMDY0NAotLS0gYS9ncnVi
LWNvcmUva2Vybi9pZWVlMTI3NS9pbml0LmMKKysrIGIvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUv
aW5pdC5jCkBAIC0zMTgsOSArMzE4LDkgQEAgY291bnRfZnJlZSAoZ3J1Yl91aW50NjRfdCBhZGRy
LCBncnViX3VpbnQ2NF90IGxlbiwgZ3J1Yl9tZW1vcnlfdHlwZV90IHR5cGUsCiAgIHJldHVybiAw
OwogfQogCi1zdGF0aWMgaW50Ci1yZWdpb25zX2NsYWltIChncnViX3VpbnQ2NF90IGFkZHIsIGdy
dWJfdWludDY0X3QgbGVuLCBncnViX21lbW9yeV90eXBlX3QgdHlwZSwKLQkgICAgICAgdm9pZCAq
ZGF0YSkKK2ludAorZ3J1Yl9yZWdpb25zX2NsYWltIChncnViX3VpbnQ2NF90IGFkZHIsIGdydWJf
dWludDY0X3QgbGVuLAorCQkgICAgZ3J1Yl9tZW1vcnlfdHlwZV90IHR5cGUsIHZvaWQgKmRhdGEp
CiB7CiAgIHN0cnVjdCByZWdpb25zX2NsYWltX3JlcXVlc3QgKnJjciA9IGRhdGE7CiAgIGdydWJf
dWludDY0X3QgbGludXhfcm1vX3NhdmU7CkBAIC01NTUsNyArNTU1LDcgQEAgaGVhcF9pbml0IChn
cnViX3VpbnQ2NF90IGFkZHIsIGdydWJfdWludDY0X3QgbGVuLCBncnViX21lbW9yeV90eXBlX3Qg
dHlwZSwKICAgfTsKICAgaW50IHJldDsKIAotICByZXQgPSByZWdpb25zX2NsYWltIChhZGRyLCBs
ZW4sIHR5cGUsICZyY3IpOworICByZXQgPSBncnViX3JlZ2lvbnNfY2xhaW0gKGFkZHIsIGxlbiwg
dHlwZSwgJnJjcik7CiAKICAgKihncnViX3VpbnQzMl90ICopIGRhdGEgPSByY3IudG90YWw7CiAK
QEAgLTU3Myw3ICs1NzMsNyBAQCByZWdpb25fY2xhaW0gKGdydWJfdWludDY0X3QgYWRkciwgZ3J1
Yl91aW50NjRfdCBsZW4sIGdydWJfbWVtb3J5X3R5cGVfdCB0eXBlLAogICB9OwogICBpbnQgcmV0
OwogCi0gIHJldCA9IHJlZ2lvbnNfY2xhaW0gKGFkZHIsIGxlbiwgdHlwZSwgJnJjcik7CisgIHJl
dCA9IGdydWJfcmVnaW9uc19jbGFpbSAoYWRkciwgbGVuLCB0eXBlLCAmcmNyKTsKIAogICAqKGdy
dWJfdWludDMyX3QgKikgZGF0YSA9IHJjci50b3RhbDsKIApkaWZmIC0tZ2l0IGEvaW5jbHVkZS9n
cnViL2llZWUxMjc1L2FsbG9jLmggYi9pbmNsdWRlL2dydWIvaWVlZTEyNzUvYWxsb2MuaAppbmRl
eCBlMzE0Yzk4OWQuLjY3YTc4NTY1NyAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL2llZWUxMjc1
L2FsbG9jLmgKKysrIGIvaW5jbHVkZS9ncnViL2llZWUxMjc1L2FsbG9jLmgKQEAgLTMzLDQgKzMz
LDcgQEAgc3RydWN0IHJlZ2lvbnNfY2xhaW1fcmVxdWVzdCB7CiAgIGdydWJfc2l6ZV90IGFsaWdu
OyAgICAgIC8qIGFsaWdubWVudCByZXN0cmljdGlvbnMgKi8KIH07CiAKK2ludCBFWFBPUlRfRlVO
QyhncnViX3JlZ2lvbnNfY2xhaW0pIChncnViX3VpbnQ2NF90IGFkZHIsIGdydWJfdWludDY0X3Qg
bGVuLAorCQkJCSAgICAgZ3J1Yl9tZW1vcnlfdHlwZV90IHR5cGUsIHZvaWQgKmRhdGEpOworCiAj
ZW5kaWYgLyogR1JVQl9JRUVFMTI3NV9BTExPQ19IRUFERVIgKi8KLS0gCjIuNDMuMAoKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
