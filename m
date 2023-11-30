Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 09B3AC46CA7
	for <grub-devel@archiver.kernel.org>; Thu, 30 Nov 2023 14:18:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r8hrf-0001Im-Rz; Thu, 30 Nov 2023 09:18:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r8hrM-00014E-3I
 for grub-devel@gnu.org; Thu, 30 Nov 2023 09:17:45 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r8hrJ-0006oU-VJ
 for grub-devel@gnu.org; Thu, 30 Nov 2023 09:17:43 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AUDlXx5023677; Thu, 30 Nov 2023 14:17:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : in-reply-to : references : mime-version :
 content-transfer-encoding; s=pp1;
 bh=rPJw3Rvlg2hjQn68M+STYNPIWqO/aUUtCzFqwBfiR5Y=;
 b=GH17r9Ai0MVR1ulbpWCtBNiW7avIqOdUAniV5jkFfXQIMkCPeyHyQWxh02LLUrHJbe81
 8JBeP41xyi1pDjK9aDTSwtHJYfi9iWfRvOsa0RMVSSSXJqpAusyGy+c6d+FFwnxVKNiv
 PUWc8eTWURVRZ6Rneul6Bx/buIaEC6zTfWGAZmsUnkTHR/0jzzse9WDUT1qTXI+WyN+1
 u1FlXh0fe8x0b5K/WK76rrKVtjmNZWBRT4C7KObaKfCwy2QeB0uibWGin4CSxUIPQ6gd
 P1dztfOFP27aK58Pd0bM+9PcjAKYCzT+g8zR6G1rGXqbSehYZGmf8y2naKxm/z7566An 4w== 
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3upuk290tw-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 30 Nov 2023 14:17:33 +0000
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AUDmw0H006103; Thu, 30 Nov 2023 14:17:32 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 3ukwy260t9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 30 Nov 2023 14:17:32 +0000
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com
 [10.39.53.228])
 by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3AUEHTSo56557880
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 30 Nov 2023 14:17:29 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 66D0F58055;
 Thu, 30 Nov 2023 14:17:29 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 682A65804B;
 Thu, 30 Nov 2023 14:17:28 +0000 (GMT)
Received: from sbct-2.pok.ibm.com?044watson.ibm.com (unknown [9.47.158.152])
 by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Thu, 30 Nov 2023 14:17:28 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, hbathini@linux.ibm.com, pavrampu@in.ibm.com,
 mpe@ellerman.id.au, cpscherr@us.ibm.com, mahesh@linux.ibm.com,
 sourabhjain@linux.ibm.com, avnish.chouhan@ibm.com,
 Stefan Berger <stefanb@linux.ibm.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v8 02/10] kern/ieee1275/init: ppc64: Decide by request whether
 to initialize region
Date: Thu, 30 Nov 2023 09:17:16 -0500
Message-ID: <20231130141724.1803616-3-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20231130141724.1803616-1-stefanb@linux.ibm.com>
References: <20231130141724.1803616-1-stefanb@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: _tcAS4R2flQTGtUw7EXM3qBx7wx88CjY
X-Proofpoint-ORIG-GUID: _tcAS4R2flQTGtUw7EXM3qBx7wx88CjY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.997,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-30_12,2023-11-30_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0
 clxscore=1015 mlxscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 spamscore=0 malwarescore=0 impostorscore=0 mlxlogscore=999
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
QGxpbnV4LmlibS5jb20+Ci0tLQogZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaW5pdC5jIHwgNSAr
KysrLQogaW5jbHVkZS9ncnViL2llZWUxMjc1L2FsbG9jLmggIHwgMyArKysKIDIgZmlsZXMgY2hh
bmdlZCwgNyBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1j
b3JlL2tlcm4vaWVlZTEyNzUvaW5pdC5jIGIvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaW5pdC5j
CmluZGV4IGI2NWZjOWJlNS4uOGU2OWRhMjk3IDEwMDY0NAotLS0gYS9ncnViLWNvcmUva2Vybi9p
ZWVlMTI3NS9pbml0LmMKKysrIGIvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaW5pdC5jCkBAIC01
MTUsNyArNTE1LDggQEAgcmVnaW9uc19jbGFpbSAoZ3J1Yl91aW50NjRfdCBhZGRyLCBncnViX3Vp
bnQ2NF90IGxlbiwgZ3J1Yl9tZW1vcnlfdHlwZV90IHR5cGUsCiAgICAgICBlcnIgPSBncnViX2Ns
YWltbWFwIChhZGRyLCBsZW4pOwogICAgICAgaWYgKGVycikKIAlyZXR1cm4gZXJyOwotICAgICAg
Z3J1Yl9tbV9pbml0X3JlZ2lvbiAoKHZvaWQgKikgKGdydWJfYWRkcl90KSBhZGRyLCBsZW4pOwor
ICAgICAgaWYgKHJjci0+aW5pdF9yZWdpb24pCisgICAgICAgICAgZ3J1Yl9tbV9pbml0X3JlZ2lv
biAoKHZvaWQgKikgKGdydWJfYWRkcl90KSBhZGRyLCBsZW4pOwogICAgICAgcmNyLT50b3RhbCAt
PSBsZW47CiAgICAgfQogCkBAIC01MzQsNiArNTM1LDcgQEAgaGVhcF9pbml0IChncnViX3VpbnQ2
NF90IGFkZHIsIGdydWJfdWludDY0X3QgbGVuLCBncnViX21lbW9yeV90eXBlX3QgdHlwZSwKICAg
c3RydWN0IHJlZ2lvbnNfY2xhaW1fcmVxdWVzdCByY3IgPSB7CiAgICAgLmZsYWdzID0gR1JVQl9N
TV9BRERfUkVHSU9OX05PTkUsCiAgICAgLnRvdGFsID0gKihncnViX3VpbnQzMl90ICopIGRhdGEs
CisgICAgLmluaXRfcmVnaW9uID0gdHJ1ZSwKICAgfTsKICAgaW50IHJldDsKIApAQCAtNTUxLDYg
KzU1Myw3IEBAIHJlZ2lvbl9jbGFpbSAoZ3J1Yl91aW50NjRfdCBhZGRyLCBncnViX3VpbnQ2NF90
IGxlbiwgZ3J1Yl9tZW1vcnlfdHlwZV90IHR5cGUsCiAgIHN0cnVjdCByZWdpb25zX2NsYWltX3Jl
cXVlc3QgcmNyID0gewogICAgIC5mbGFncyA9IEdSVUJfTU1fQUREX1JFR0lPTl9DT05TRUNVVElW
RSwKICAgICAudG90YWwgPSAqKGdydWJfdWludDMyX3QgKikgZGF0YSwKKyAgICAuaW5pdF9yZWdp
b24gPSB0cnVlLAogICB9OwogICBpbnQgcmV0OwogCmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIv
aWVlZTEyNzUvYWxsb2MuaCBiL2luY2x1ZGUvZ3J1Yi9pZWVlMTI3NS9hbGxvYy5oCmluZGV4IDEy
ZmFkZTVlNC4uNTIzZjUxZmM2IDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIvaWVlZTEyNzUvYWxs
b2MuaAorKysgYi9pbmNsdWRlL2dydWIvaWVlZTEyNzUvYWxsb2MuaApAQCAtMjEsMTEgKzIxLDE0
IEBACiAjaWZuZGVmIEdSVUJfSUVFRTEyNzVfQUxMT0NfSEVBREVSCiAjZGVmaW5lIEdSVUJfSUVF
RTEyNzVfQUxMT0NfSEVBREVSCTEKIAorI2luY2x1ZGUgPHN0ZGJvb2wuaD4KKwogI2luY2x1ZGUg
PGdydWIvbWVtb3J5Lmg+CiAKIHN0cnVjdCByZWdpb25zX2NsYWltX3JlcXVlc3QgewogICB1bnNp
Z25lZCBpbnQgZmxhZ3M7ICAgICAvKiBHUlVCX01NX0FERF9SRUdJT05fKE5PTkV8Q09OU0VDVVRJ
VkUpICovCiAgIGdydWJfdWludDMyX3QgdG90YWw7ICAgIC8qIG51bWJlciBvZiByZXF1ZXN0ZWQg
Ynl0ZXMgKi8KKyAgYm9vbCBpbml0X3JlZ2lvbjsgICAgICAgLyogd2hldGhlciB0byBhZGQgbWVt
b3J5IHRvIHRoZSBoZWFwIHVzaW5nIGdydWJfbW1faW5pdF9yZWdpb24oKSAqLwogfTsKIAogI2Vu
ZGlmIC8qIEdSVUJfSUVFRTEyNzVfQUxMT0NfSEVBREVSICovCi0tIAoyLjQzLjAKCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
