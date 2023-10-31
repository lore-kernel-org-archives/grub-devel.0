Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C6ACBC4332F
	for <grub-devel@archiver.kernel.org>; Tue, 31 Oct 2023 17:56:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qxsxx-0008DK-0f; Tue, 31 Oct 2023 13:55:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1qxsxv-0008Co-H9
 for grub-devel@gnu.org; Tue, 31 Oct 2023 13:55:47 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1qxsxt-0002xv-TR
 for grub-devel@gnu.org; Tue, 31 Oct 2023 13:55:47 -0400
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 39VHeguY015318; Tue, 31 Oct 2023 17:55:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : in-reply-to : references : mime-version :
 content-transfer-encoding; s=pp1;
 bh=qN02LbOTjxb2S2JaW9sHZK669MIbHoUxKXyXd79LgNA=;
 b=fZRfOJVB36AWbFB+rspraOMLNT/WRJ4vg4djFiVIVa2C8nGGR06Uh+DW6WqfL7aRHX9z
 kKRHDephzWorf+fCSiKaGN3Utcy7Vuei4S0s4yVRlJtpvXNATIowaemG21Gr7BqMi57P
 P+KhxgA+F12gCU7glGdAEg/LksgaKH7/0CrpuiovDY+9lXhnz6zFZatFYOgnxyIwB/nV
 0tWfg5NyqK3g3aQE0T1Ss3ulMiIIFXytl2hmWZeI62rOevR22+Q1kft1zGkCdW7ppAEa
 NF6cZPn8fcwNICjNR51hiOZD/E+4iqfO/eaMJUQMddTMAjoa1dw8D+B4H/UzxtXK+8tQ 1g== 
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3u366j8n27-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 31 Oct 2023 17:55:41 +0000
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 39VGThCR011268; Tue, 31 Oct 2023 17:50:41 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 3u1euk201b-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 31 Oct 2023 17:50:41 +0000
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com
 [10.241.53.103])
 by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 39VHoach19399192
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 31 Oct 2023 17:50:36 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 90E2058064;
 Tue, 31 Oct 2023 17:50:36 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 1799958056;
 Tue, 31 Oct 2023 17:50:36 +0000 (GMT)
Received: from sbct-2.pok.ibm.com?044watson.ibm.com (unknown [9.47.158.152])
 by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 31 Oct 2023 17:50:36 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, Stefan Berger <stefanb@linux.ibm.com>,
 Hari Bathini <hbathini@linux.ibm.com>,
 Pavithra Prakash <pavrampu@in.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>,
 Carolyn Scherrer <cpscherr@us.ibm.com>,
 Mahesh Salgaonkar <mahesh@linux.ibm.com>,
 Sourabh Jain <sourabhjain@linux.ibm.com>
Subject: [PATCH 2/9] kern/ieee1275/init: ppc64: Decide by request whether to
 initialize region
Date: Tue, 31 Oct 2023 13:50:24 -0400
Message-ID: <20231031175031.370824-3-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.41.0
In-Reply-To: <20231031175031.370824-1-stefanb@linux.ibm.com>
References: <20231031175031.370824-1-stefanb@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: OZMbIgHNNnF895r_Uf7LUUU8pxWgxO0X
X-Proofpoint-GUID: OZMbIgHNNnF895r_Uf7LUUU8pxWgxO0X
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-10-31_04,2023-10-31_03,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0
 priorityscore=1501 phishscore=0 bulkscore=0 clxscore=1015 spamscore=0
 mlxlogscore=801 impostorscore=0 mlxscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2310240000 definitions=main-2310310143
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

TGV0IHRoZSByZWdpb25zX2NsYWltKCkgcmVxdWVzdCBzdHJ1Y3R1cmUncyBpbml0X3JlZ2lvbiBk
ZXRlcm1pbmUgd2hldGhlcgp0byBjYWxsIGdydWJfbW1faW5pdF9yZWdpb24oKSBvbiBpdC4gVGhp
cyBhbGxvd3MgZm9yIGFkZGluZyBtZW1vcnkgdG8KZ3J1YidzIG1lbW9yeSBoZWFwIGlmIGluaXRf
cmVnaW9uIGlzIHNldCB0byB0cnVlLCBvciBkaXJlY3QgdXNhZ2Ugb2YgdGhlCm1lbW9yeSBvdGhl
cndpc2UuIFNldCBhbGwgY3VycmVudCBjYWxsZXIncyBpbml0X3JlZ2lvbiB0byB0cnVlIHNpbmNl
IHRoZXkKd2FudCB0byBhZGQgbWVtb3J5IHJlZ2lvbnMgdG8gZ3J1YidzIGhlYXAuCgpTaWduZWQt
b2ZmLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4LmlibS5jb20+CkNjOiBIYXJpIEJh
dGhpbmkgPGhiYXRoaW5pQGxpbnV4LmlibS5jb20+CkNjOiBQYXZpdGhyYSBQcmFrYXNoIDxwYXZy
YW1wdUBpbi5pYm0uY29tPgpDYzogTWljaGFlbCBFbGxlcm1hbiA8bXBlQGVsbGVybWFuLmlkLmF1
PgpDYzogQ2Fyb2x5biBTY2hlcnJlciA8Y3BzY2hlcnJAdXMuaWJtLmNvbT4KQ2M6IE1haGVzaCBT
YWxnYW9ua2FyIDxtYWhlc2hAbGludXguaWJtLmNvbT4KQ2M6IFNvdXJhYmggSmFpbiA8c291cmFi
aGphaW5AbGludXguaWJtLmNvbT4KLS0tCiBncnViLWNvcmUva2Vybi9pZWVlMTI3NS9pbml0LmMg
ICAgICAgIHwgNSArKysrLQogaW5jbHVkZS9ncnViL3Bvd2VycGMvaWVlZTEyNzUvYWxsb2MuaCB8
IDMgKysrCiAyIGZpbGVzIGNoYW5nZWQsIDcgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoK
ZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQuYyBiL2dydWItY29yZS9r
ZXJuL2llZWUxMjc1L2luaXQuYwppbmRleCAwNjFjMjhjOTguLjIxN2YyNWZhZSAxMDA2NDQKLS0t
IGEvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaW5pdC5jCisrKyBiL2dydWItY29yZS9rZXJuL2ll
ZWUxMjc1L2luaXQuYwpAQCAtNTE1LDcgKzUxNSw4IEBAIHJlZ2lvbnNfY2xhaW0gKGdydWJfdWlu
dDY0X3QgYWRkciwgZ3J1Yl91aW50NjRfdCBsZW4sIGdydWJfbWVtb3J5X3R5cGVfdCB0eXBlLAog
ICAgICAgZXJyID0gZ3J1Yl9jbGFpbW1hcCAoYWRkciwgbGVuKTsKICAgICAgIGlmIChlcnIpCiAJ
cmV0dXJuIGVycjsKLSAgICAgIGdydWJfbW1faW5pdF9yZWdpb24gKCh2b2lkICopIChncnViX2Fk
ZHJfdCkgYWRkciwgbGVuKTsKKyAgICAgIGlmIChyY3ItPmluaXRfcmVnaW9uKQorICAgICAgICAg
IGdydWJfbW1faW5pdF9yZWdpb24gKCh2b2lkICopIChncnViX2FkZHJfdCkgYWRkciwgbGVuKTsK
ICAgICAgIHJjci0+dG90YWwgLT0gbGVuOwogICAgIH0KIApAQCAtNTM0LDYgKzUzNSw3IEBAIGhl
YXBfaW5pdCAoZ3J1Yl91aW50NjRfdCBhZGRyLCBncnViX3VpbnQ2NF90IGxlbiwgZ3J1Yl9tZW1v
cnlfdHlwZV90IHR5cGUsCiAgIHN0cnVjdCByZWdpb25zX2NsYWltX3JlcXVlc3QgcmNyID0gewog
ICAgIC5mbGFncyA9IEdSVUJfTU1fQUREX1JFR0lPTl9OT05FLAogICAgIC50b3RhbCA9ICooZ3J1
Yl91aW50MzJfdCAqKSBkYXRhLAorICAgIC5pbml0X3JlZ2lvbiA9IHRydWUsCiAgIH07CiAgIGlu
dCByZXQ7CiAKQEAgLTU1MSw2ICs1NTMsNyBAQCByZWdpb25fY2xhaW0gKGdydWJfdWludDY0X3Qg
YWRkciwgZ3J1Yl91aW50NjRfdCBsZW4sIGdydWJfbWVtb3J5X3R5cGVfdCB0eXBlLAogICBzdHJ1
Y3QgcmVnaW9uc19jbGFpbV9yZXF1ZXN0IHJjciA9IHsKICAgICAuZmxhZ3MgPSBHUlVCX01NX0FE
RF9SRUdJT05fQ09OU0VDVVRJVkUsCiAgICAgLnRvdGFsID0gKihncnViX3VpbnQzMl90ICopIGRh
dGEsCisgICAgLmluaXRfcmVnaW9uID0gdHJ1ZSwKICAgfTsKICAgaW50IHJldDsKIApkaWZmIC0t
Z2l0IGEvaW5jbHVkZS9ncnViL3Bvd2VycGMvaWVlZTEyNzUvYWxsb2MuaCBiL2luY2x1ZGUvZ3J1
Yi9wb3dlcnBjL2llZWUxMjc1L2FsbG9jLmgKaW5kZXggOTdiOGMyNjgzLi40YmMzNjJkMzYgMTAw
NjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi9wb3dlcnBjL2llZWUxMjc1L2FsbG9jLmgKKysrIGIvaW5j
bHVkZS9ncnViL3Bvd2VycGMvaWVlZTEyNzUvYWxsb2MuaApAQCAtMSwxMSArMSwxNCBAQAogI2lm
bmRlZiBHUlVCX1BPV0VSUENfSUVFRTEyNzVfQUxMT0NfSEVBREVSCiAjZGVmaW5lIEdSVUJfUE9X
RVJQQ19JRUVFMTI3NV9BTExPQ19IRUFERVIJMQogCisjaW5jbHVkZSA8c3RkYm9vbC5oPgorCiAj
aW5jbHVkZSA8Z3J1Yi9tZW1vcnkuaD4KIAogc3RydWN0IHJlZ2lvbnNfY2xhaW1fcmVxdWVzdCB7
CiAgIHVuc2lnbmVkIGludCBmbGFnczsgICAgIC8qIEdSVUJfTU1fQUREX1JFR0lPTl8oTk9ORXxD
T05TRUNVVElWRSkgKi8KICAgZ3J1Yl91aW50MzJfdCB0b3RhbDsgICAgLyogbnVtYmVyIG9mIHJl
cXVlc3RlZCBieXRlcyAqLworICBib29sIGluaXRfcmVnaW9uOyAgICAgICAvKiB3aGV0aGVyIHRv
IGFkZCBtZW1vcnkgdG8gdGhlIGhlYXAgdXNpbmcgZ3J1Yl9tbV9pbml0X3JlZ2lvbigpICovCiB9
OwogCiAjZW5kaWYgLyogR1JVQl9QT1dFUlBDX0lFRUUxMjc1X0FMTE9DX0hFQURFUiAqLwotLSAK
Mi4yNS4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
