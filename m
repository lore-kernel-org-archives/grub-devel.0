Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BDB09C4332F
	for <grub-devel@archiver.kernel.org>; Fri, 10 Nov 2023 16:12:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r1U5K-00012y-P2; Fri, 10 Nov 2023 11:10:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r1U5A-00011O-2r
 for grub-devel@gnu.org; Fri, 10 Nov 2023 11:10:08 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r1U58-0003Ek-8U
 for grub-devel@gnu.org; Fri, 10 Nov 2023 11:10:07 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AAG8pMM028807; Fri, 10 Nov 2023 16:10:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : in-reply-to : references : mime-version :
 content-transfer-encoding; s=pp1;
 bh=TMy9bDisjTTKakaYvojd9p2v56rotap6FRcJP4Foxn0=;
 b=NgIYzT5RULGKTNKqSWh+ELFg62z1gzCJdVwY4jG5PEC5WKsPEwAFMFdgLpFx/9VEj6we
 0CeMYznpTUYLVLubJB/2j01SpfPVa0rzbE0LHH9TrOSKyBKtA5qDEMEcc+7ZIITf9uuG
 JuP+h/vjfgkx12klQyU4pMhNYsgz5bzQE8nlcKQ/xoUC+NLJy6MBDhJuF455CqeM53Ne
 FxwN5o0L7FXMknOArodkiQDzaLdDEgKYf4R+AkhuW7CE5kiqtErjOMG5eapYmxoD4URX
 dx1mDoBuQaNMJozIZ4okxKotXeBK44s6DDc7LIWG5BTruiIogHiCJBcmBm714AZXqWQE RQ== 
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3u9ph3taj9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 10 Nov 2023 16:10:02 +0000
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AAG1gU4019261; Fri, 10 Nov 2023 16:10:00 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 3u7w24bwvv-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 10 Nov 2023 16:10:00 +0000
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com
 [10.241.53.105])
 by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3AAG9w1337814752
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 10 Nov 2023 16:09:58 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 838A058043;
 Fri, 10 Nov 2023 16:09:58 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id E070B58055;
 Fri, 10 Nov 2023 16:09:57 +0000 (GMT)
Received: from sbct-2.pok.ibm.com?044watson.ibm.com (unknown [9.47.158.152])
 by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 10 Nov 2023 16:09:57 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, hbathini@linux.ibm.com, pavrampu@in.ibm.com,
 mpe@ellerman.id.au, cpscherr@us.ibm.com, mahesh@linux.ibm.com,
 sourabhjain@linux.ibm.com, avnish.chouhan@ibm.com,
 Stefan Berger <stefanb@linux.ibm.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v4 05/10] kern/ieee1275/init: ppc64: Rename regions_claim to
 grub_regions_claim
Date: Fri, 10 Nov 2023 11:09:48 -0500
Message-ID: <20231110160953.3918186-6-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.41.0
In-Reply-To: <20231110160953.3918186-1-stefanb@linux.ibm.com>
References: <20231110160953.3918186-1-stefanb@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: 041lIi9MaAxXwNRv4SeeYQR55qjs3ty6
X-Proofpoint-ORIG-GUID: 041lIi9MaAxXwNRv4SeeYQR55qjs3ty6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-10_13,2023-11-09_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 mlxlogscore=999
 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0 clxscore=1015
 mlxscore=0 malwarescore=0 impostorscore=0 spamscore=0 lowpriorityscore=0
 bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2311060000 definitions=main-2311100134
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
bCB1c2UgdGhpcyBmdW5jdGlvbiBvbiBQb3dlclZNCmFuZCBQb3dlcktWTSBhbmQgdGh1cyBhdm9p
ZCB1c2FnZSBvZiBtZW1vcnkgdGhhdCBpdCBpcyBub3QgYWxsb3dlZCB0byB1c2UuCgpTaWduZWQt
b2ZmLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4LmlibS5jb20+ClJldmlld2VkLWJ5
OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgpDYzogSGFyaSBCYXRoaW5p
IDxoYmF0aGluaUBsaW51eC5pYm0uY29tPgpDYzogUGF2aXRocmEgUHJha2FzaCA8cGF2cmFtcHVA
aW4uaWJtLmNvbT4KQ2M6IE1pY2hhZWwgRWxsZXJtYW4gPG1wZUBlbGxlcm1hbi5pZC5hdT4KQ2M6
IENhcm9seW4gU2NoZXJyZXIgPGNwc2NoZXJyQHVzLmlibS5jb20+CkNjOiBNYWhlc2ggU2FsZ2Fv
bmthciA8bWFoZXNoQGxpbnV4LmlibS5jb20+CkNjOiBTb3VyYWJoIEphaW4gPHNvdXJhYmhqYWlu
QGxpbnV4LmlibS5jb20+Ci0tLQogZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaW5pdC5jICAgICAg
ICB8IDEwICsrKysrLS0tLS0KIGluY2x1ZGUvZ3J1Yi9wb3dlcnBjL2llZWUxMjc1L2FsbG9jLmgg
fCAgMyArKysKIDIgZmlsZXMgY2hhbmdlZCwgOCBpbnNlcnRpb25zKCspLCA1IGRlbGV0aW9ucygt
KQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQuYyBiL2dydWItY29y
ZS9rZXJuL2llZWUxMjc1L2luaXQuYwppbmRleCBkNzFkNGI2ODIuLjVkOWQ4NmMxMiAxMDA2NDQK
LS0tIGEvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaW5pdC5jCisrKyBiL2dydWItY29yZS9rZXJu
L2llZWUxMjc1L2luaXQuYwpAQCAtMzE4LDkgKzMxOCw5IEBAIGNvdW50X2ZyZWUgKGdydWJfdWlu
dDY0X3QgYWRkciwgZ3J1Yl91aW50NjRfdCBsZW4sIGdydWJfbWVtb3J5X3R5cGVfdCB0eXBlLAog
ICByZXR1cm4gMDsKIH0KIAotc3RhdGljIGludAotcmVnaW9uc19jbGFpbSAoZ3J1Yl91aW50NjRf
dCBhZGRyLCBncnViX3VpbnQ2NF90IGxlbiwgZ3J1Yl9tZW1vcnlfdHlwZV90IHR5cGUsCi0JICAg
ICAgIHZvaWQgKmRhdGEpCitpbnQKK2dydWJfcmVnaW9uc19jbGFpbSAoZ3J1Yl91aW50NjRfdCBh
ZGRyLCBncnViX3VpbnQ2NF90IGxlbiwKKwkJICAgIGdydWJfbWVtb3J5X3R5cGVfdCB0eXBlLCB2
b2lkICpkYXRhKQogewogICBzdHJ1Y3QgcmVnaW9uc19jbGFpbV9yZXF1ZXN0ICpyY3IgPSBkYXRh
OwogICBncnViX3VpbnQ2NF90IGxpbnV4X3Jtb19zYXZlOwpAQCAtNTU1LDcgKzU1NSw3IEBAIGhl
YXBfaW5pdCAoZ3J1Yl91aW50NjRfdCBhZGRyLCBncnViX3VpbnQ2NF90IGxlbiwgZ3J1Yl9tZW1v
cnlfdHlwZV90IHR5cGUsCiAgIH07CiAgIGludCByZXQ7CiAKLSAgcmV0ID0gcmVnaW9uc19jbGFp
bSAoYWRkciwgbGVuLCB0eXBlLCAmcmNyKTsKKyAgcmV0ID0gZ3J1Yl9yZWdpb25zX2NsYWltIChh
ZGRyLCBsZW4sIHR5cGUsICZyY3IpOwogCiAgICooZ3J1Yl91aW50MzJfdCAqKSBkYXRhID0gcmNy
LnRvdGFsOwogCkBAIC01NzMsNyArNTczLDcgQEAgcmVnaW9uX2NsYWltIChncnViX3VpbnQ2NF90
IGFkZHIsIGdydWJfdWludDY0X3QgbGVuLCBncnViX21lbW9yeV90eXBlX3QgdHlwZSwKICAgfTsK
ICAgaW50IHJldDsKIAotICByZXQgPSByZWdpb25zX2NsYWltIChhZGRyLCBsZW4sIHR5cGUsICZy
Y3IpOworICByZXQgPSBncnViX3JlZ2lvbnNfY2xhaW0gKGFkZHIsIGxlbiwgdHlwZSwgJnJjcik7
CiAKICAgKihncnViX3VpbnQzMl90ICopIGRhdGEgPSByY3IudG90YWw7CiAKZGlmZiAtLWdpdCBh
L2luY2x1ZGUvZ3J1Yi9wb3dlcnBjL2llZWUxMjc1L2FsbG9jLmggYi9pbmNsdWRlL2dydWIvcG93
ZXJwYy9pZWVlMTI3NS9hbGxvYy5oCmluZGV4IDkyNThlZGVkMS4uZGYzOWM0M2RkIDEwMDY0NAot
LS0gYS9pbmNsdWRlL2dydWIvcG93ZXJwYy9pZWVlMTI3NS9hbGxvYy5oCisrKyBiL2luY2x1ZGUv
Z3J1Yi9wb3dlcnBjL2llZWUxMjc1L2FsbG9jLmgKQEAgLTMyLDQgKzMyLDcgQEAgc3RydWN0IHJl
Z2lvbnNfY2xhaW1fcmVxdWVzdCB7CiAgIGdydWJfc2l6ZV90IGFsaWduOyAgICAgIC8qIGFsaWdu
bWVudCByZXN0cmljdGlvbnMgKi8KIH07CiAKK2ludCBFWFBPUlRfRlVOQyhncnViX3JlZ2lvbnNf
Y2xhaW0pIChncnViX3VpbnQ2NF90IGFkZHIsIGdydWJfdWludDY0X3QgbGVuLAorCQkJCSAgICAg
Z3J1Yl9tZW1vcnlfdHlwZV90IHR5cGUsIHZvaWQgKmRhdGEpOworCiAjZW5kaWYgLyogR1JVQl9Q
T1dFUlBDX0lFRUUxMjc1X0FMTE9DX0hFQURFUiAqLwotLSAKMi4yNS4xCgoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
