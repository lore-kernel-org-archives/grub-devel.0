Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 49574C2BB3F
	for <grub-devel@archiver.kernel.org>; Mon, 20 Nov 2023 14:51:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r55bj-00011R-KN; Mon, 20 Nov 2023 09:50:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r55bZ-0000rH-BL
 for grub-devel@gnu.org; Mon, 20 Nov 2023 09:50:29 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r55bW-0008Kq-Az
 for grub-devel@gnu.org; Mon, 20 Nov 2023 09:50:29 -0500
Received: from pps.filterd (m0353722.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AKEgxlB020178; Mon, 20 Nov 2023 14:50:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : in-reply-to : references : mime-version :
 content-transfer-encoding; s=pp1;
 bh=KxFSMWcPhiky+MHvPsk4zkLykrVuScyNIQ/qihKpSZQ=;
 b=djEZDoUeBjbwisEwU4NfYfOkGM1sPr0x+ilZAmnOzRPJAxDv07koZ1qsQZzghJGFVyyg
 9Q+aUVYNLUqsVyITGdx2Lw62oWm9a3hMCo2lD9KvtSs01ztO9l5g1j2nM3wqyMMDvVYD
 SaVvWWFaGYwObjbQ1S5aiFaz9aW3o0OF85WoXHjNhQE5trZThZLzI/Dt8H6738vxTrkn
 /dues7bOs3Ol5NBHC9FXt1ram71pTuJ4jY8SPtbDZYIGq21Z3EKioi0jgYYvbrsHwG9+
 1wdpjqtdehvBE4WyqN66VodztfBWl+kEZU9dCBuz4gpNQJR5PZktPMF7+ssoPnHhxbGL mg== 
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3ug92b0vn3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 20 Nov 2023 14:50:17 +0000
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AKDPhPZ008749; Mon, 20 Nov 2023 14:50:16 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3uf93khnj2-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 20 Nov 2023 14:50:16 +0000
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com
 [10.241.53.105])
 by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3AKEoE7i16319170
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 20 Nov 2023 14:50:14 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 1B0F858059;
 Mon, 20 Nov 2023 14:50:14 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 776C758055;
 Mon, 20 Nov 2023 14:50:13 +0000 (GMT)
Received: from sbct-2.pok.ibm.com?044watson.ibm.com (unknown [9.47.158.152])
 by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 20 Nov 2023 14:50:13 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, hbathini@linux.ibm.com, pavrampu@in.ibm.com,
 mpe@ellerman.id.au, cpscherr@us.ibm.com, mahesh@linux.ibm.com,
 sourabhjain@linux.ibm.com, avnish.chouhan@ibm.com,
 Stefan Berger <stefanb@linux.ibm.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v6 04/10] kern/ieee1275/init: ppc64: Add support for alignment
 requirements
Date: Mon, 20 Nov 2023 09:50:01 -0500
Message-ID: <20231120145007.2428394-5-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.42.0
In-Reply-To: <20231120145007.2428394-1-stefanb@linux.ibm.com>
References: <20231120145007.2428394-1-stefanb@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: bePUsolkH_cTE2qcMePKIwWQLMdALarT
X-Proofpoint-GUID: bePUsolkH_cTE2qcMePKIwWQLMdALarT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-20_14,2023-11-20_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0
 clxscore=1015 spamscore=0 impostorscore=0 bulkscore=0 malwarescore=0
 mlxlogscore=999 priorityscore=1501 lowpriorityscore=0 mlxscore=0
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2311060000 definitions=main-2311200103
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

QWRkIHN1cHBvcnQgZm9yIG1lbW9yeSBhbGlnbm1lbnQgcmVxdWlyZW1lbnRzIGFuZCBhZGp1c3Qg
YSBjYW5kaWRhdGUKYWRkcmVzcyB0byBpdCBiZWZvcmUgY2hlY2tpbmcgd2hldGhlciB0aGUgYmxv
Y2sgaXMgbGFyZ2UgZW5vdWdoLiBUaGlzCm11c3QgYmUgZG9uZSBpbiB0aGlzIG9yZGVyIHNpbmNl
IHRoZSBhbGlnbm1lbnQgYWRqdXN0bWVudCBjYW4gbWFrZSBhCmJsb2NrIHNtYWxsZXIgdGhhbiB3
aGF0IHdhcyByZXF1ZXN0ZWQuCgpOb25lIG9mIHRoZSBjdXJyZW50IGNhbGxlcnMgaGFzIG1lbW9y
eSBhbGlnbm1lbnQgcmVxdWlyZW1lbnRzIGJ1dCB0aGUKaWVlZTEyNzUgbG9hZGVyIGZvciBrZXJu
ZWwgYW5kIGluaXRyZCB3aWxsIHVzZSBpdCB0byBjb252ZXkgdGhlbS4KClNpZ25lZC1vZmYtYnk6
IHN0ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGludXguaWJtLmNvbT4KUmV2aWV3ZWQtYnk6IERhbmll
bCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+CkNjOiBIYXJpIEJhdGhpbmkgPGhiYXRo
aW5pQGxpbnV4LmlibS5jb20+CkNjOiBQYXZpdGhyYSBQcmFrYXNoIDxwYXZyYW1wdUBpbi5pYm0u
Y29tPgpDYzogTWljaGFlbCBFbGxlcm1hbiA8bXBlQGVsbGVybWFuLmlkLmF1PgpDYzogQ2Fyb2x5
biBTY2hlcnJlciA8Y3BzY2hlcnJAdXMuaWJtLmNvbT4KQ2M6IE1haGVzaCBTYWxnYW9ua2FyIDxt
YWhlc2hAbGludXguaWJtLmNvbT4KQ2M6IFNvdXJhYmggSmFpbiA8c291cmFiaGphaW5AbGludXgu
aWJtLmNvbT4KLS0tCiBncnViLWNvcmUva2Vybi9pZWVlMTI3NS9pbml0LmMgICAgICAgIHwgMTQg
KysrKysrKysrKysrKysKIGluY2x1ZGUvZ3J1Yi9wb3dlcnBjL2llZWUxMjc1L2FsbG9jLmggfCAg
MSArCiAyIGZpbGVzIGNoYW5nZWQsIDE1IGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9ncnVi
LWNvcmUva2Vybi9pZWVlMTI3NS9pbml0LmMgYi9ncnViLWNvcmUva2Vybi9pZWVlMTI3NS9pbml0
LmMKaW5kZXggNmQ1ZmI1NzNhLi5kNzFkNGI2ODIgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9rZXJu
L2llZWUxMjc1L2luaXQuYworKysgYi9ncnViLWNvcmUva2Vybi9pZWVlMTI3NS9pbml0LmMKQEAg
LTUwMiw2ICs1MDIsMjAgQEAgcmVnaW9uc19jbGFpbSAoZ3J1Yl91aW50NjRfdCBhZGRyLCBncnVi
X3VpbnQ2NF90IGxlbiwgZ3J1Yl9tZW1vcnlfdHlwZV90IHR5cGUsCiAgICAgICAgICAgICB9CiAg
ICAgICAgIH0KICAgICB9CisKKyAgLyogSG9ub3IgYWxpZ25tZW50IHJlc3RyaWN0aW9ucyBvbiBj
YW5kaWRhdGUgYWRkciAqLworICBpZiAocmNyLT5hbGlnbikKKyAgICB7CisgICAgICBncnViX3Vp
bnQ2NF90IGFsaWduX2FkZHIgPSBBTElHTl9VUCAoYWRkciwgcmNyLT5hbGlnbik7CisgICAgICBn
cnViX3VpbnQ2NF90IGQgPSBhbGlnbl9hZGRyIC0gYWRkcjsKKworICAgICAgaWYgKGQgPiBsZW4p
CisgICAgICAgIHJldHVybiAwOworCisgICAgICBsZW4gLT0gZDsKKyAgICAgIGFkZHIgPSBhbGln
bl9hZGRyOworICAgIH0KKwogICBpZiAocmNyLT5mbGFncyAmIEdSVUJfTU1fQUREX1JFR0lPTl9D
T05TRUNVVElWRSAmJiBsZW4gPCByY3ItPnRvdGFsKQogICAgIHJldHVybiAwOwogCmRpZmYgLS1n
aXQgYS9pbmNsdWRlL2dydWIvcG93ZXJwYy9pZWVlMTI3NS9hbGxvYy5oIGIvaW5jbHVkZS9ncnVi
L3Bvd2VycGMvaWVlZTEyNzUvYWxsb2MuaAppbmRleCAzNDZkMjY0MjkuLmYwNDczOGMyYyAxMDA2
NDQKLS0tIGEvaW5jbHVkZS9ncnViL3Bvd2VycGMvaWVlZTEyNzUvYWxsb2MuaAorKysgYi9pbmNs
dWRlL2dydWIvcG93ZXJwYy9pZWVlMTI3NS9hbGxvYy5oCkBAIC0zMCw2ICszMCw3IEBAIHN0cnVj
dCByZWdpb25zX2NsYWltX3JlcXVlc3QgewogICBncnViX3VpbnQzMl90IHRvdGFsOyAgICAvKiBu
dW1iZXIgb2YgcmVxdWVzdGVkIGJ5dGVzICovCiAgIGJvb2wgaW5pdF9yZWdpb247ICAgICAgIC8q
IHdoZXRoZXIgdG8gYWRkIG1lbW9yeSB0byB0aGUgaGVhcCB1c2luZyBncnViX21tX2luaXRfcmVn
aW9uKCkgKi8KICAgZ3J1Yl91aW50NjRfdCBhZGRyOyAgICAgLyogcmVzdWx0IGFkZHJlc3MgKi8K
KyAgZ3J1Yl9zaXplX3QgYWxpZ247ICAgICAgLyogYWxpZ25tZW50IHJlc3RyaWN0aW9ucyAqLwog
fTsKIAogI2VuZGlmIC8qIEdSVUJfUE9XRVJQQ19JRUVFMTI3NV9BTExPQ19IRUFERVIgKi8KLS0g
CjIuMjUuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
