Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4C426C4167B
	for <grub-devel@archiver.kernel.org>; Fri, 10 Nov 2023 14:20:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r1SMC-0004p2-E8; Fri, 10 Nov 2023 09:19:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r1SM9-0004mU-DP
 for grub-devel@gnu.org; Fri, 10 Nov 2023 09:19:33 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r1SM5-00022e-MX
 for grub-devel@gnu.org; Fri, 10 Nov 2023 09:19:32 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AAEG8tn016339; Fri, 10 Nov 2023 14:19:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : in-reply-to : references : mime-version :
 content-transfer-encoding; s=pp1;
 bh=+0FLb2HaIlp5yQgGZ6tTyoY3fr4dtPu+nfwl8Tij5xA=;
 b=NxFzvvz0IBaHQGDfue0qmDt7LDCIIMCZyqgYXjorC3EEqmWX0Wz0dKAchwyLDsQjK04J
 tMubMoGZ7WgP0bDAZ5MPYKCA0oGIrUPfGOtBKMTn2YFEYUPEEiMo5ShTbm7XsHzbMTlC
 ERmlnfGQqauBE2lwxsi0XM1TcbhpiCyYVxKY7lsCsoSS9KD8L23HhjV0zuITgiRsHHjd
 XH1V0YU0eP7SeQhfBDUbSClOF4NIof1qWAnK5gRQWpVdKQjyMv7OHWpB7hPmLpvlKTwC
 IxpBjFoooNsmOYReud9v5NGArdInFRz8nXoND7GMDdGbh5Q2A2jZZc0mpW+tuhNsCqvF dA== 
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3u9md23v00-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 10 Nov 2023 14:19:25 +0000
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AADTktL014320; Fri, 10 Nov 2023 14:19:24 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3u7w22bc8s-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 10 Nov 2023 14:19:24 +0000
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com
 [10.39.53.230])
 by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3AAEJLOX51053140
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 10 Nov 2023 14:19:21 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 640145805C;
 Fri, 10 Nov 2023 14:19:21 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 6332958062;
 Fri, 10 Nov 2023 14:19:20 +0000 (GMT)
Received: from sbct-2.pok.ibm.com?044watson.ibm.com (unknown [9.47.158.152])
 by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 10 Nov 2023 14:19:20 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, hbathini@linux.ibm.com, pavrampu@in.ibm.com,
 mpe@ellerman.id.au, cpscherr@us.ibm.com, mahesh@linux.ibm.com,
 sourabhjain@linux.ibm.com, avnish.chouhan@ibm.com,
 Stefan Berger <stefanb@linux.ibm.com>
Subject: [PATCH v3 09/10] kern/ieee1275/init: ppc64: Fix a comment
Date: Fri, 10 Nov 2023 09:19:07 -0500
Message-ID: <20231110141908.3891074-10-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.41.0
In-Reply-To: <20231110141908.3891074-1-stefanb@linux.ibm.com>
References: <20231110141908.3891074-1-stefanb@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: c5PHOdw0RGK6_VH9xywYu-yyxapmrAU1
X-Proofpoint-GUID: c5PHOdw0RGK6_VH9xywYu-yyxapmrAU1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-10_10,2023-11-09_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 mlxscore=0 malwarescore=0
 adultscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 suspectscore=0 phishscore=0 bulkscore=0 mlxlogscore=818 priorityscore=1501
 spamscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2311060000 definitions=main-2311100116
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

U2lnbmVkLW9mZi1ieTogU3RlZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgotLS0K
IGdydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQuYyB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAx
IGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJu
L2llZWUxMjc1L2luaXQuYyBiL2dydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQuYwppbmRleCBh
MjllOGUwN2MuLmExMjhhMzE0ZSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUv
aW5pdC5jCisrKyBiL2dydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQuYwpAQCAtNDcyLDcgKzQ3
Miw3IEBAIHJlZ2lvbnNfY2xhaW0gKGdydWJfdWludDY0X3QgYWRkciwgZ3J1Yl91aW50NjRfdCBs
ZW4sIGdydWJfbWVtb3J5X3R5cGVfdCB0eXBlLAogICAgICAgICAgICAgICAvKiBXZSBtdXN0IG5v
dCBleGNlZWQgdGhlIHVwcGVyX21lbV9saW1pdCAoYXNzdW1pbmcgaXQncyA+PSBSTU9fQUREUl9N
QVgpICovCiAgICAgICAgICAgICAgIGlmIChhZGRyICsgbGVuID4gdXBwZXJfbWVtX2xpbWl0KQog
ICAgICAgICAgICAgICAgIHsKLSAgICAgICAgICAgICAgICAgIC8qIHRha2UgdGhlIGJpZ2dlciBj
aHVuayBmcm9tIGVpdGhlciBiZWxvdyBsaW51eF9ybW9fc2F2ZSBvciBhYm92ZSB1cHBlcl9tZW1f
bGltaXQgKi8KKyAgICAgICAgICAgICAgICAgIC8qIHRha2UgdGhlIGJpZ2dlciBjaHVuayBmcm9t
IGVpdGhlciBiZWxvdyBsaW51eF9ybW9fc2F2ZSBvciBhYm92ZSBSTU9fQUREUl9NQVggKi8KICAg
ICAgICAgICAgICAgICAgIGxlbiA9IHVwcGVyX21lbV9saW1pdCAtIGFkZHI7CiAgICAgICAgICAg
ICAgICAgICBpZiAob3JpZ19hZGRyIDwgbGludXhfcm1vX3NhdmUgJiYgbGludXhfcm1vX3NhdmUg
LSBvcmlnX2FkZHIgPiBsZW4pCiAgICAgICAgICAgICAgICAgICAgIHsKLS0gCjIuMjUuMQoKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
