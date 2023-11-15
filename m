Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 916E8C072A2
	for <grub-devel@archiver.kernel.org>; Wed, 15 Nov 2023 16:01:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r3IJ6-0004g1-96; Wed, 15 Nov 2023 11:00:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r3IJ4-0004fC-AD
 for grub-devel@gnu.org; Wed, 15 Nov 2023 10:59:58 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r3IJ1-00060c-VW
 for grub-devel@gnu.org; Wed, 15 Nov 2023 10:59:58 -0500
Received: from pps.filterd (m0353727.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AFFRRvn024142; Wed, 15 Nov 2023 15:59:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : in-reply-to : references : mime-version :
 content-transfer-encoding; s=pp1;
 bh=zetiFWkevp7p/h1WjMO8lroalviJdNpwOaBXcu+wJnY=;
 b=SC6/Smn+wZq9tFsnhD1v/8dzBlJdtZSDC7pYCc4MZUofBmBeyZc82TkkW2I5Mh1a8gnd
 96018YcYRzgU4FXpqJAE18mS7FHer6ATECU4et6bdwkfBm1mM7e7vqjjGvQ9agc1A1t5
 9E9lonwOfvthZz+Tj5OXcgAe4AW9dAcA1eJLxEwrs6LMz8AIhDi0kTagyoBFaCG+GePO
 3+4YAZVtD3NjW3MkMzDxJeSkBOzfQp43Z4rqITsuUFc8eeWgzdwKnqVzJx94X40qcGcl
 p7zM/R3HD9wqwFbzvb1RInF5+E0h/tWPfjcctkf5gWXxHza3A9nX7W7s1mhSTxHRHtk+ rw== 
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3ud0n58sh0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 15 Nov 2023 15:59:50 +0000
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AFDmuZ0018759; Wed, 15 Nov 2023 15:59:49 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3uanekr554-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 15 Nov 2023 15:59:49 +0000
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com
 [10.241.53.104])
 by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3AFFxjsu35783244
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 15 Nov 2023 15:59:45 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 7D2EC58056;
 Wed, 15 Nov 2023 15:59:45 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D88D858052;
 Wed, 15 Nov 2023 15:59:44 +0000 (GMT)
Received: from sbct-2.pok.ibm.com?044watson.ibm.com (unknown [9.47.158.152])
 by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 15 Nov 2023 15:59:44 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, hbathini@linux.ibm.com, pavrampu@in.ibm.com,
 mpe@ellerman.id.au, cpscherr@us.ibm.com, mahesh@linux.ibm.com,
 sourabhjain@linux.ibm.com, avnish.chouhan@ibm.com,
 Stefan Berger <stefanb@linux.ibm.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v5 02/10] kern/ieee1275/init: ppc64: Decide by request whether
 to initialize region
Date: Wed, 15 Nov 2023 10:59:33 -0500
Message-ID: <20231115155941.638232-3-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.41.0
In-Reply-To: <20231115155941.638232-1-stefanb@linux.ibm.com>
References: <20231115155941.638232-1-stefanb@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: l7DVW7Ndx5iBqr0oR11GevLNDb5ctnv_
X-Proofpoint-GUID: l7DVW7Ndx5iBqr0oR11GevLNDb5ctnv_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-15_15,2023-11-15_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 mlxscore=0 adultscore=0
 clxscore=1015 lowpriorityscore=0 mlxlogscore=999 malwarescore=0
 impostorscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2311060000 definitions=main-2311150122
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

TGV0IHRoZSByZWdpb25zX2NsYWltKCkgcmVxdWVzdCBzdHJ1Y3R1cmUncyBpbml0X3JlZ2lvbiBk
ZXRlcm1pbmUgd2hldGhlcgp0byBjYWxsIGdydWJfbW1faW5pdF9yZWdpb24oKSBvbiBpdC4gVGhp
cyBhbGxvd3MgZm9yIGFkZGluZyBtZW1vcnkgdG8KR1JVQidzIG1lbW9yeSBoZWFwIGlmIGluaXRf
cmVnaW9uIGlzIHNldCB0byB0cnVlLCBvciBkaXJlY3QgdXNhZ2Ugb2YgdGhlCm1lbW9yeSBvdGhl
cndpc2UuIFNldCBhbGwgY3VycmVudCBjYWxsZXJzJyBpbml0X3JlZ2lvbiB0byB0cnVlIHNpbmNl
IHRoZXkKd2FudCB0byBhZGQgbWVtb3J5IHJlZ2lvbnMgdG8gR1JVQidzIGhlYXAuCgpTaWduZWQt
b2ZmLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4LmlibS5jb20+ClJldmlld2VkLWJ5
OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgpDYzogSGFyaSBCYXRoaW5p
IDxoYmF0aGluaUBsaW51eC5pYm0uY29tPgpDYzogUGF2aXRocmEgUHJha2FzaCA8cGF2cmFtcHVA
aW4uaWJtLmNvbT4KQ2M6IE1pY2hhZWwgRWxsZXJtYW4gPG1wZUBlbGxlcm1hbi5pZC5hdT4KQ2M6
IENhcm9seW4gU2NoZXJyZXIgPGNwc2NoZXJyQHVzLmlibS5jb20+CkNjOiBNYWhlc2ggU2FsZ2Fv
bmthciA8bWFoZXNoQGxpbnV4LmlibS5jb20+CkNjOiBTb3VyYWJoIEphaW4gPHNvdXJhYmhqYWlu
QGxpbnV4LmlibS5jb20+Ci0tLQogZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaW5pdC5jICAgICAg
ICB8IDUgKysrKy0KIGluY2x1ZGUvZ3J1Yi9wb3dlcnBjL2llZWUxMjc1L2FsbG9jLmggfCAzICsr
KwogMiBmaWxlcyBjaGFuZ2VkLCA3IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKCmRpZmYg
LS1naXQgYS9ncnViLWNvcmUva2Vybi9pZWVlMTI3NS9pbml0LmMgYi9ncnViLWNvcmUva2Vybi9p
ZWVlMTI3NS9pbml0LmMKaW5kZXggMDYxYzI4Yzk4Li4yMTdmMjVmYWUgMTAwNjQ0Ci0tLSBhL2dy
dWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQuYworKysgYi9ncnViLWNvcmUva2Vybi9pZWVlMTI3
NS9pbml0LmMKQEAgLTUxNSw3ICs1MTUsOCBAQCByZWdpb25zX2NsYWltIChncnViX3VpbnQ2NF90
IGFkZHIsIGdydWJfdWludDY0X3QgbGVuLCBncnViX21lbW9yeV90eXBlX3QgdHlwZSwKICAgICAg
IGVyciA9IGdydWJfY2xhaW1tYXAgKGFkZHIsIGxlbik7CiAgICAgICBpZiAoZXJyKQogCXJldHVy
biBlcnI7Ci0gICAgICBncnViX21tX2luaXRfcmVnaW9uICgodm9pZCAqKSAoZ3J1Yl9hZGRyX3Qp
IGFkZHIsIGxlbik7CisgICAgICBpZiAocmNyLT5pbml0X3JlZ2lvbikKKyAgICAgICAgICBncnVi
X21tX2luaXRfcmVnaW9uICgodm9pZCAqKSAoZ3J1Yl9hZGRyX3QpIGFkZHIsIGxlbik7CiAgICAg
ICByY3ItPnRvdGFsIC09IGxlbjsKICAgICB9CiAKQEAgLTUzNCw2ICs1MzUsNyBAQCBoZWFwX2lu
aXQgKGdydWJfdWludDY0X3QgYWRkciwgZ3J1Yl91aW50NjRfdCBsZW4sIGdydWJfbWVtb3J5X3R5
cGVfdCB0eXBlLAogICBzdHJ1Y3QgcmVnaW9uc19jbGFpbV9yZXF1ZXN0IHJjciA9IHsKICAgICAu
ZmxhZ3MgPSBHUlVCX01NX0FERF9SRUdJT05fTk9ORSwKICAgICAudG90YWwgPSAqKGdydWJfdWlu
dDMyX3QgKikgZGF0YSwKKyAgICAuaW5pdF9yZWdpb24gPSB0cnVlLAogICB9OwogICBpbnQgcmV0
OwogCkBAIC01NTEsNiArNTUzLDcgQEAgcmVnaW9uX2NsYWltIChncnViX3VpbnQ2NF90IGFkZHIs
IGdydWJfdWludDY0X3QgbGVuLCBncnViX21lbW9yeV90eXBlX3QgdHlwZSwKICAgc3RydWN0IHJl
Z2lvbnNfY2xhaW1fcmVxdWVzdCByY3IgPSB7CiAgICAgLmZsYWdzID0gR1JVQl9NTV9BRERfUkVH
SU9OX0NPTlNFQ1VUSVZFLAogICAgIC50b3RhbCA9ICooZ3J1Yl91aW50MzJfdCAqKSBkYXRhLAor
ICAgIC5pbml0X3JlZ2lvbiA9IHRydWUsCiAgIH07CiAgIGludCByZXQ7CiAKZGlmZiAtLWdpdCBh
L2luY2x1ZGUvZ3J1Yi9wb3dlcnBjL2llZWUxMjc1L2FsbG9jLmggYi9pbmNsdWRlL2dydWIvcG93
ZXJwYy9pZWVlMTI3NS9hbGxvYy5oCmluZGV4IGZkZTUyZmYyMC4uNDJjYjFlMzQzIDEwMDY0NAot
LS0gYS9pbmNsdWRlL2dydWIvcG93ZXJwYy9pZWVlMTI3NS9hbGxvYy5oCisrKyBiL2luY2x1ZGUv
Z3J1Yi9wb3dlcnBjL2llZWUxMjc1L2FsbG9jLmgKQEAgLTIxLDExICsyMSwxNCBAQAogI2lmbmRl
ZiBHUlVCX1BPV0VSUENfSUVFRTEyNzVfQUxMT0NfSEVBREVSCiAjZGVmaW5lIEdSVUJfUE9XRVJQ
Q19JRUVFMTI3NV9BTExPQ19IRUFERVIJMQogCisjaW5jbHVkZSA8c3RkYm9vbC5oPgorCiAjaW5j
bHVkZSA8Z3J1Yi9tZW1vcnkuaD4KIAogc3RydWN0IHJlZ2lvbnNfY2xhaW1fcmVxdWVzdCB7CiAg
IHVuc2lnbmVkIGludCBmbGFnczsgICAgIC8qIEdSVUJfTU1fQUREX1JFR0lPTl8oTk9ORXxDT05T
RUNVVElWRSkgKi8KICAgZ3J1Yl91aW50MzJfdCB0b3RhbDsgICAgLyogbnVtYmVyIG9mIHJlcXVl
c3RlZCBieXRlcyAqLworICBib29sIGluaXRfcmVnaW9uOyAgICAgICAvKiB3aGV0aGVyIHRvIGFk
ZCBtZW1vcnkgdG8gdGhlIGhlYXAgdXNpbmcgZ3J1Yl9tbV9pbml0X3JlZ2lvbigpICovCiB9Owog
CiAjZW5kaWYgLyogR1JVQl9QT1dFUlBDX0lFRUUxMjc1X0FMTE9DX0hFQURFUiAqLwotLSAKMi4y
NS4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1
Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
