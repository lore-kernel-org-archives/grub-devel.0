Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 51573C072A2
	for <grub-devel@archiver.kernel.org>; Wed, 15 Nov 2023 16:00:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r3IJ9-0004iM-FY; Wed, 15 Nov 2023 11:00:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r3IJ6-0004g6-F3
 for grub-devel@gnu.org; Wed, 15 Nov 2023 11:00:00 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r3IJ5-000622-05
 for grub-devel@gnu.org; Wed, 15 Nov 2023 11:00:00 -0500
Received: from pps.filterd (m0353722.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AFFu1XH020079; Wed, 15 Nov 2023 15:59:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : in-reply-to : references : mime-version :
 content-transfer-encoding; s=pp1;
 bh=EkVdhr7kcEdAGAckuT4Few+a3k4esFKuARdEYQHVHYY=;
 b=WEg1c8quQbCKaPZtTmhVgQBRM1X+AHX9YtIZ6ISftq2jQ5ofhCBk6fWM1pVEqNd0mtqC
 JKebUTqYVpH8o8mLbs+pWMWgbbht91hLrDERfgFV3bT8clcsIlGZXavus+4eBQKNMvW8
 qE0jgMLPtO1/cg2Fakk875WDwvWtslLWFKksF55i2YAcWaHUbQklygEAatBWzsV8DEiI
 s5IwVSD/W2NRWa4u+VWZMc7cAQM040ny34Hn9yF3kNXyIFVn0wJl5/uFlJ39lmyk1pnD
 XkBssjYd/dJEBmxSUCYHpVcL96DigLGj58zNBPE56bqqxI581yL2Gbcv37YUaWjFDEcX 0A== 
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3ucyh83dvw-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 15 Nov 2023 15:59:53 +0000
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AFDmtxS020481; Wed, 15 Nov 2023 15:59:53 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3uamxng8sx-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 15 Nov 2023 15:59:53 +0000
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com
 [10.241.53.104])
 by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3AFFxoOQ19661312
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 15 Nov 2023 15:59:50 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id EDC9D58065;
 Wed, 15 Nov 2023 15:59:49 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 40D1158056;
 Wed, 15 Nov 2023 15:59:49 +0000 (GMT)
Received: from sbct-2.pok.ibm.com?044watson.ibm.com (unknown [9.47.158.152])
 by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 15 Nov 2023 15:59:49 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, hbathini@linux.ibm.com, pavrampu@in.ibm.com,
 mpe@ellerman.id.au, cpscherr@us.ibm.com, mahesh@linux.ibm.com,
 sourabhjain@linux.ibm.com, avnish.chouhan@ibm.com,
 Stefan Berger <stefanb@linux.ibm.com>,
 Daniel Kiper <daniel.kiper@oracle.com>,
 Eric Snowberg <eric.snowberg@oracle.com>
Subject: [PATCH v5 08/10] kern/ieee1275/ieee1275: debug: Display successful
 memory claims
Date: Wed, 15 Nov 2023 10:59:39 -0500
Message-ID: <20231115155941.638232-9-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.41.0
In-Reply-To: <20231115155941.638232-1-stefanb@linux.ibm.com>
References: <20231115155941.638232-1-stefanb@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: zn0wIZUNMnGJ5SIPdxIeCH91EAz2lYRB
X-Proofpoint-ORIG-GUID: zn0wIZUNMnGJ5SIPdxIeCH91EAz2lYRB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-15_14,2023-11-15_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 mlxscore=0 spamscore=0
 impostorscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 adultscore=0 bulkscore=0 suspectscore=0 lowpriorityscore=0 mlxlogscore=999
 clxscore=1015 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2311060000 definitions=main-2311150121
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

RGlzcGxheSBzdWNjZXNzZnVsIG1lbW9yeSBjbGFpbXMgd2l0aCBleGFjdCBhZGRyZXNzIGFuZCBy
b3VuZGVkLWRvd24KTWlCIGxvY2F0aW9uIGFuZCByb3VuZGVkLXVwIHNpemUgaW4gTWlCLgoKU2ln
bmVkLW9mZi1ieTogU3RlZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgpSZXZpZXdl
ZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KQ2M6IEVyaWMgU25v
d2JlcmcgPGVyaWMuc25vd2JlcmdAb3JhY2xlLmNvbT4KQ2M6IEhhcmkgQmF0aGluaSA8aGJhdGhp
bmlAbGludXguaWJtLmNvbT4KQ2M6IFBhdml0aHJhIFByYWthc2ggPHBhdnJhbXB1QGluLmlibS5j
b20+CkNjOiBNaWNoYWVsIEVsbGVybWFuIDxtcGVAZWxsZXJtYW4uaWQuYXU+CkNjOiBDYXJvbHlu
IFNjaGVycmVyIDxjcHNjaGVyckB1cy5pYm0uY29tPgpDYzogTWFoZXNoIFNhbGdhb25rYXIgPG1h
aGVzaEBsaW51eC5pYm0uY29tPgpDYzogU291cmFiaCBKYWluIDxzb3VyYWJoamFpbkBsaW51eC5p
Ym0uY29tPgotLS0KIGdydWItY29yZS9rZXJuL2llZWUxMjc1L2llZWUxMjc1LmMgfCAyICsrCiAx
IGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2tl
cm4vaWVlZTEyNzUvaWVlZTEyNzUuYyBiL2dydWItY29yZS9rZXJuL2llZWUxMjc1L2llZWUxMjc1
LmMKaW5kZXggZGI4NzBkYjQ3Li5mZWYzY2NmMWEgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9rZXJu
L2llZWUxMjc1L2llZWUxMjc1LmMKKysrIGIvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaWVlZTEy
NzUuYwpAQCAtNTkwLDYgKzU5MCw4IEBAIGdydWJfaWVlZTEyNzVfY2xhaW0gKGdydWJfYWRkcl90
IGFkZHIsIGdydWJfc2l6ZV90IHNpemUsIHVuc2lnbmVkIGludCBhbGlnbiwKICAgICAqcmVzdWx0
ID0gYXJncy5iYXNlOwogICBpZiAoYXJncy5iYXNlID09IElFRUUxMjc1X0NFTExfSU5WQUxJRCkK
ICAgICByZXR1cm4gLTE7CisgIGdydWJfZHByaW50ZiAoIm1tYXAiLCAiQ0xBSU1FRDogMHgleCAo
JWQgTWlCKSAgc2l6ZTogJWQgTWlCXG4iLAorCQlhcmdzLmJhc2UsIGFyZ3MuYmFzZSA+PiAyMCwg
QUxJR05fVVAoc2l6ZSwgMSA8PCAyMCkgPj4gMjApOwogICByZXR1cm4gMDsKIH0KIAotLSAKMi4y
NS4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1
Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
