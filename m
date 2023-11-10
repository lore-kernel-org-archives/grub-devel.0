Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C5B42C4167D
	for <grub-devel@archiver.kernel.org>; Fri, 10 Nov 2023 16:10:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r1U5O-00013B-5O; Fri, 10 Nov 2023 11:10:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r1U5F-00012F-1e
 for grub-devel@gnu.org; Fri, 10 Nov 2023 11:10:14 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r1U5B-0003G2-S6
 for grub-devel@gnu.org; Fri, 10 Nov 2023 11:10:11 -0500
Received: from pps.filterd (m0353727.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AAFllfc026955; Fri, 10 Nov 2023 16:10:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : in-reply-to : references : mime-version :
 content-transfer-encoding; s=pp1;
 bh=EkVdhr7kcEdAGAckuT4Few+a3k4esFKuARdEYQHVHYY=;
 b=lp4IZx0GZako/enXxmCKJ0zXglF6qQ+ViR+Lvonef9oPIjg9rEbbsfXNFBw6+4wA0o+N
 NGBTKQ0+jje6QRF8YoZFa23oaCP0MlprTJelZ2dYmXgupucuVJR/Mj+u+pDkxsPNMVtG
 hi8eIxyoBRrp2ItLn1Ewy/rChh7R0wipNT5ZDfQVKJ4KYfLN3P17SfVmGd6pmjssnDIt
 oAh2N5pVJFu2Q01M15mefz2VojiMN+TJEClQvkNeBKbCXaBGVM17XWlruidJeX3iQ0NW
 A3VvcVc+GEsA8Lfp2KW/fLdA8WRxSnUDC+cuBXGRM6+rrMOD/7mZOioHj/xoBVWmzleQ UA== 
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3u9qfg8qn9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 10 Nov 2023 16:10:06 +0000
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AAG1gU5019261; Fri, 10 Nov 2023 16:10:04 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 3u7w24bww8-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 10 Nov 2023 16:10:04 +0000
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com
 [10.241.53.105])
 by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3AAGA0s31639116
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 10 Nov 2023 16:10:01 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id BF61658043;
 Fri, 10 Nov 2023 16:10:00 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 148F358055;
 Fri, 10 Nov 2023 16:10:00 +0000 (GMT)
Received: from sbct-2.pok.ibm.com?044watson.ibm.com (unknown [9.47.158.152])
 by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 10 Nov 2023 16:09:59 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, hbathini@linux.ibm.com, pavrampu@in.ibm.com,
 mpe@ellerman.id.au, cpscherr@us.ibm.com, mahesh@linux.ibm.com,
 sourabhjain@linux.ibm.com, avnish.chouhan@ibm.com,
 Stefan Berger <stefanb@linux.ibm.com>,
 Daniel Kiper <daniel.kiper@oracle.com>,
 Eric Snowberg <eric.snowberg@oracle.com>
Subject: [PATCH v4 08/10] kern/ieee1275/ieee1275: debug: Display successful
 memory claims
Date: Fri, 10 Nov 2023 11:09:51 -0500
Message-ID: <20231110160953.3918186-9-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.41.0
In-Reply-To: <20231110160953.3918186-1-stefanb@linux.ibm.com>
References: <20231110160953.3918186-1-stefanb@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: Em3Bv9pvrmjxxkdFr48GifKWf0ddR1us
X-Proofpoint-ORIG-GUID: Em3Bv9pvrmjxxkdFr48GifKWf0ddR1us
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-10_13,2023-11-09_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0
 mlxlogscore=999 adultscore=0 mlxscore=0 lowpriorityscore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 phishscore=0 clxscore=1015
 impostorscore=0 spamscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.12.0-2311060000 definitions=main-2311100134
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
