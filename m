Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 50F5AC07CB1
	for <grub-devel@archiver.kernel.org>; Mon, 27 Nov 2023 12:00:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r7aGe-00052S-DT; Mon, 27 Nov 2023 06:59:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r7aGd-00051c-0J
 for grub-devel@gnu.org; Mon, 27 Nov 2023 06:59:11 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r7aGa-0000MJ-LF
 for grub-devel@gnu.org; Mon, 27 Nov 2023 06:59:10 -0500
Received: from pps.filterd (m0353723.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3ARBmpJS000963; Mon, 27 Nov 2023 11:59:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : in-reply-to : references : mime-version :
 content-transfer-encoding; s=pp1;
 bh=Juu5dCiP4gyJy99ATT97Y81lJNZUoo6iPb5kVsgtQZU=;
 b=F1AUiP8krCdtzu5EGQzzhDOPVoT44lr793e70SbBeKsAdDXjKvRdBFx1Jy3mhnSwgRli
 0MDFJsMCOMMB2Yr7lOZSmovBAO0svhRmAbUX/rVFDX0PYByZzMu6as2tsjh3K6TikkxY
 dmEOBRACu4cHB91qCdJwYfG1Z7VfFDF8u8RIXNlwvQ2xCeq4PDUW8uusgo3kaZ/Y/A5x
 +uXQpZab+1RZkyZHba1jAR+vIK7rBVJUmCLNntf0BosNwi/3NOviZeWCMGCQ79uI1Iw8
 FGNmw/aCRkKY35O0MxQiP84NM4Wy8i2HkZ49HsHY7nRuLtebVYTU/sbrzUzwLfsT1WX8 bA== 
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3umtjhr7g7-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 27 Nov 2023 11:59:03 +0000
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 3ARBYUKw025064; Mon, 27 Nov 2023 11:59:02 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 3ukwfjr2pq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 27 Nov 2023 11:59:02 +0000
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com
 [10.241.53.101])
 by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3ARBx0bx5308976
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 27 Nov 2023 11:59:00 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 27DFF5805C;
 Mon, 27 Nov 2023 11:59:00 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 8006658051;
 Mon, 27 Nov 2023 11:58:59 +0000 (GMT)
Received: from sbct-2.pok.ibm.com?044watson.ibm.com (unknown [9.47.158.152])
 by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 27 Nov 2023 11:58:59 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, hbathini@linux.ibm.com, pavrampu@in.ibm.com,
 mpe@ellerman.id.au, cpscherr@us.ibm.com, mahesh@linux.ibm.com,
 sourabhjain@linux.ibm.com, avnish.chouhan@ibm.com,
 Stefan Berger <stefanb@linux.ibm.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v7 05/10] kern/ieee1275/init: ppc64: Rename regions_claim to
 grub_regions_claim
Date: Mon, 27 Nov 2023 06:58:48 -0500
Message-ID: <20231127115853.718827-6-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.42.0
In-Reply-To: <20231127115853.718827-1-stefanb@linux.ibm.com>
References: <20231127115853.718827-1-stefanb@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: HM1NA3vypb7wAPk4NyzAkvmEubl1JmFp
X-Proofpoint-GUID: HM1NA3vypb7wAPk4NyzAkvmEubl1JmFp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-27_09,2023-11-27_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 mlxscore=0
 adultscore=0 phishscore=0 malwarescore=0 suspectscore=0 priorityscore=1501
 spamscore=0 impostorscore=0 bulkscore=0 mlxlogscore=999 lowpriorityscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2311060000
 definitions=main-2311270081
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
ZW5kaWYgLyogR1JVQl9JRUVFMTI3NV9BTExPQ19IRUFERVIgKi8KLS0gCjIuNDIuMAoKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
