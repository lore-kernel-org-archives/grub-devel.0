Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 712FBC4332F
	for <grub-devel@archiver.kernel.org>; Tue, 31 Oct 2023 17:51:48 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qxst4-00059s-K6; Tue, 31 Oct 2023 13:50:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1qxst3-00059S-DH
 for grub-devel@gnu.org; Tue, 31 Oct 2023 13:50:45 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1qxst1-00026k-No
 for grub-devel@gnu.org; Tue, 31 Oct 2023 13:50:45 -0400
Received: from pps.filterd (m0353724.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 39VHGEoF004773; Tue, 31 Oct 2023 17:50:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : in-reply-to : references : mime-version :
 content-transfer-encoding; s=pp1;
 bh=SJGgiMr3OfkEyyBqRd49kLSJzzPp/7malBeKfJb2p6Y=;
 b=Wxa7G09wTQywAfnZvxcnl6IT4OR6UI/V7M24+HbJm69IyXxXGqkZAl8f1fy/q/hrLz0m
 ZfO25KP4aRgooU6KqleA2lUwYfDaD8wFuMfNWvDszeJPQtyH3d3UnLhtB8SIz7IN9l0X
 mNutqYoyN26fsXoLJmZEZOSNZZjIDPs7w2W40lNtjbDZ2264KMbYtnJmKacK7mCbFsSx
 z+4thsnzxsuojbmvMICVhRnMbGxlBFHa47wdYNbr2+ccl3oYR5O67Oq45SdkWrfj1TCL
 g3iGOG4gRmNMxwl61II0d/H5SQYyIRhDP7E/gq7OGX3A97V7WLxKEjALKa2w359lXv9I QA== 
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3u35exa0mc-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 31 Oct 2023 17:50:39 +0000
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 39VHkvGp007734; Tue, 31 Oct 2023 17:50:38 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3u1dmnjcuj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 31 Oct 2023 17:50:38 +0000
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com
 [10.241.53.103])
 by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 39VHoapX19989032
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 31 Oct 2023 17:50:36 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 0052B58052;
 Tue, 31 Oct 2023 17:50:36 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 7AE9F58056;
 Tue, 31 Oct 2023 17:50:35 +0000 (GMT)
Received: from sbct-2.pok.ibm.com?044watson.ibm.com (unknown [9.47.158.152])
 by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 31 Oct 2023 17:50:35 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, Stefan Berger <stefanb@linux.ibm.com>,
 Hari Bathini <hbathini@linux.ibm.com>,
 Pavithra Prakash <pavrampu@in.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>,
 Carolyn Scherrer <cpscherr@us.ibm.com>,
 Mahesh Salgaonkar <mahesh@linux.ibm.com>,
 Sourabh Jain <sourabhjain@linux.ibm.com>
Subject: [PATCH 1/9] kern/ieee1275/init: ppc64: Introduce a request for
 regions_claim
Date: Tue, 31 Oct 2023 13:50:23 -0400
Message-ID: <20231031175031.370824-2-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.41.0
In-Reply-To: <20231031175031.370824-1-stefanb@linux.ibm.com>
References: <20231031175031.370824-1-stefanb@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: XqWhE6e5ruPGInW8Zwa7fjh98516mMpv
X-Proofpoint-GUID: XqWhE6e5ruPGInW8Zwa7fjh98516mMpv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-10-31_04,2023-10-31_03,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0
 suspectscore=0 mlxscore=0 spamscore=0 phishscore=0 malwarescore=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015
 mlxlogscore=999 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2310240000 definitions=main-2310310142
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

VGhlIHJlZ2lvbnNfY2xhaW0oKSBmdW5jdGlvbiBsaW1pdHMgdGhlIGFsbG9jYXRpb24gb2YgbWVt
b3J5IHJlZ2lvbnMKYnkgZXhjbHVkaW5nIGNlcnRhaW4gbWVtb3J5IGFyZWFzIGZyb20gYmVpbmcg
dXNlZCBieSBncnViLiBUaGlzIGZvcgpleGFtcGxlIGluY2x1ZGVzIGEgZ2FwIGJldHdlZW4gNjQw
TUIgYW5kIDc2OE1CIGFzIHdlbGwgYXMgYW4gdXBwZXIKbGltaXQgYmV5b25kIHdoaWNoIG5vIG1l
bW9yeSBtYXkgYmUgdXNlZCB3aGVuIGFuIGZhZHVtcCBpcyBwcmVzZW50LgpIb3dldmVyLCB0aGUg
aWVlZTEyNzUgbG9hZGVyIGZvciBrZXJuZWwgYW5kIGluaXRyZCBjdXJyZW50bHkgZG9lcyBub3QK
Y3VycmVudCB1c2UgcmVnaW9uc19jbGFpbSgpIGZvciBtZW1vcnkgYWxsb2NhdGlvbiBvbiBQb3dl
clZNIGFuZApQb3dlcktWTSBhbmQgdGhlcmVmb3JlIG1heSBhbGxvY2F0ZSBtZW1vcnkgaW4gdGhv
c2UgYXJlYXMgdGhhdCBpdApzaG91bGQgbm90IHVzZS4KClRvIG1ha2UgdGhlIHJlZ2lvbnNfY2xh
aW0oKSBmdW5jdGlvbiBtb3JlIGZsZXhpYmxlIGFuZCB1bGltYXRlbHkgdXNhYmxlCmZvciB0aGUg
aWVlZTEyNzUgbG9hZGVyLCBpbnRyb2R1Y2UgYSByZXF1ZXN0IHN0cnVjdHVyZSB0byBwYXNzIHZh
cmlvdXMKcGFyYW1ldGVycyB0byB0aGUgcmVnaW9uc19jbGFpbSgpIGZ1bmN0aW9uIHRoYXQgZGVz
Y3JpYmUgdGhlIHByb3BlcnRpZXMKb2YgcmVxdWVzdGVkIG1lbW9yeSBjaHVua3MuIEluIGEgZmly
c3Qgc3RlcCwgbW92ZSB0aGUgdG90YWwgYW5kIGZsYWdzCnZhcmlhYmxlcyBpbnRvIHRoaXMgc3Ry
dWN0dXJlLgoKU2lnbmVkLW9mZi1ieTogU3RlZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0u
Y29tPgpDYzogSGFyaSBCYXRoaW5pIDxoYmF0aGluaUBsaW51eC5pYm0uY29tPgpDYzogUGF2aXRo
cmEgUHJha2FzaCA8cGF2cmFtcHVAaW4uaWJtLmNvbT4KQ2M6IE1pY2hhZWwgRWxsZXJtYW4gPG1w
ZUBlbGxlcm1hbi5pZC5hdT4KQ2M6IENhcm9seW4gU2NoZXJyZXIgPGNwc2NoZXJyQHVzLmlibS5j
b20+CkNjOiBNYWhlc2ggU2FsZ2FvbmthciA8bWFoZXNoQGxpbnV4LmlibS5jb20+CkNjOiBTb3Vy
YWJoIEphaW4gPHNvdXJhYmhqYWluQGxpbnV4LmlibS5jb20+Ci0tLQogZ3J1Yi1jb3JlL01ha2Vm
aWxlLmFtICAgICAgICAgICAgICAgICB8ICAxICsKIGdydWItY29yZS9rZXJuL2llZWUxMjc1L2lu
aXQuYyAgICAgICAgfCA0MyArKysrKysrKysrKysrKysrKysrKy0tLS0tLS0KIGluY2x1ZGUvZ3J1
Yi9wb3dlcnBjL2llZWUxMjc1L2FsbG9jLmggfCAxMSArKysrKysrCiAzIGZpbGVzIGNoYW5nZWQs
IDQ1IGluc2VydGlvbnMoKyksIDEwIGRlbGV0aW9ucygtKQogY3JlYXRlIG1vZGUgMTAwNjQ0IGlu
Y2x1ZGUvZ3J1Yi9wb3dlcnBjL2llZWUxMjc1L2FsbG9jLmgKCmRpZmYgLS1naXQgYS9ncnViLWNv
cmUvTWFrZWZpbGUuYW0gYi9ncnViLWNvcmUvTWFrZWZpbGUuYW0KaW5kZXggZjBjYjJmMmNjLi40
ZjlmM2Y5NjMgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9NYWtlZmlsZS5hbQorKysgYi9ncnViLWNv
cmUvTWFrZWZpbGUuYW0KQEAgLTI0MCw2ICsyNDAsNyBAQCBlbmRpZgogCiBpZiBDT05EX3Bvd2Vy
cGNfaWVlZTEyNzUKIEtFUk5FTF9IRUFERVJfRklMRVMgKz0gJCh0b3Bfc3JjZGlyKS9pbmNsdWRl
L2dydWIvaWVlZTEyNzUvaWVlZTEyNzUuaAorS0VSTkVMX0hFQURFUl9GSUxFUyArPSAkKHRvcF9z
cmNkaXIpL2luY2x1ZGUvZ3J1Yi9wb3dlcnBjL2llZWUxMjc1L2FsbG9jLmgKIEtFUk5FTF9IRUFE
RVJfRklMRVMgKz0gJCh0b3Bfc3JjZGlyKS9pbmNsdWRlL2dydWIvdGVybWluZm8uaAogS0VSTkVM
X0hFQURFUl9GSUxFUyArPSAkKHRvcF9zcmNkaXIpL2luY2x1ZGUvZ3J1Yi9leHRjbWQuaAogS0VS
TkVMX0hFQURFUl9GSUxFUyArPSAkKHRvcF9zcmNkaXIpL2luY2x1ZGUvZ3J1Yi9saWIvYXJnLmgK
ZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQuYyBiL2dydWItY29yZS9r
ZXJuL2llZWUxMjc1L2luaXQuYwppbmRleCBkNmM5YzkwNDkuLjA2MWMyOGM5OCAxMDA2NDQKLS0t
IGEvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaW5pdC5jCisrKyBiL2dydWItY29yZS9rZXJuL2ll
ZWUxMjc1L2luaXQuYwpAQCAtNDYsNiArNDYsOSBAQAogI2lmZGVmIF9fc3BhcmNfXwogI2luY2x1
ZGUgPGdydWIvbWFjaGluZS9rZXJuZWwuaD4KICNlbmRpZgorI2lmZGVmIF9fcG93ZXJwY19fCisj
aW5jbHVkZSA8Z3J1Yi9wb3dlcnBjL2llZWUxMjc1L2FsbG9jLmg+CisjZW5kaWYKIAogLyogVGhl
IG1heGltdW0gaGVhcCBzaXplIHdlJ3JlIGdvaW5nIHRvIGNsYWltIGF0IGJvb3QuIE5vdCB1c2Vk
IGJ5IHNwYXJjLiAqLwogI2lmZGVmIF9faTM4Nl9fCkBAIC0zMTcsOSArMzIwLDkgQEAgY291bnRf
ZnJlZSAoZ3J1Yl91aW50NjRfdCBhZGRyLCBncnViX3VpbnQ2NF90IGxlbiwgZ3J1Yl9tZW1vcnlf
dHlwZV90IHR5cGUsCiAKIHN0YXRpYyBpbnQKIHJlZ2lvbnNfY2xhaW0gKGdydWJfdWludDY0X3Qg
YWRkciwgZ3J1Yl91aW50NjRfdCBsZW4sIGdydWJfbWVtb3J5X3R5cGVfdCB0eXBlLAotCSAgICAg
IHVuc2lnbmVkIGludCBmbGFncywgdm9pZCAqZGF0YSkKKwkgICAgICAgdm9pZCAqZGF0YSkKIHsK
LSAgZ3J1Yl91aW50MzJfdCB0b3RhbCA9ICooZ3J1Yl91aW50MzJfdCAqKSBkYXRhOworICBzdHJ1
Y3QgcmVnaW9uc19jbGFpbV9yZXF1ZXN0ICpyY3IgPSBkYXRhOwogICBncnViX3VpbnQ2NF90IGxp
bnV4X3Jtb19zYXZlOwogCiAgIGlmICh0eXBlICE9IEdSVUJfTUVNT1JZX0FWQUlMQUJMRSkKQEAg
LTQ5OSwxMSArNTAyLDExIEBAIHJlZ2lvbnNfY2xhaW0gKGdydWJfdWludDY0X3QgYWRkciwgZ3J1
Yl91aW50NjRfdCBsZW4sIGdydWJfbWVtb3J5X3R5cGVfdCB0eXBlLAogICAgICAgICAgICAgfQog
ICAgICAgICB9CiAgICAgfQotICBpZiAoZmxhZ3MgJiBHUlVCX01NX0FERF9SRUdJT05fQ09OU0VD
VVRJVkUgJiYgbGVuIDwgdG90YWwpCisgIGlmIChyY3ItPmZsYWdzICYgR1JVQl9NTV9BRERfUkVH
SU9OX0NPTlNFQ1VUSVZFICYmIGxlbiA8IHJjci0+dG90YWwpCiAgICAgcmV0dXJuIDA7CiAKLSAg
aWYgKGxlbiA+IHRvdGFsKQotICAgIGxlbiA9IHRvdGFsOworICBpZiAobGVuID4gcmNyLT50b3Rh
bCkKKyAgICBsZW4gPSByY3ItPnRvdGFsOwogCiAgIGlmIChsZW4pCiAgICAgewpAQCAtNTEzLDEy
ICs1MTYsMTIgQEAgcmVnaW9uc19jbGFpbSAoZ3J1Yl91aW50NjRfdCBhZGRyLCBncnViX3VpbnQ2
NF90IGxlbiwgZ3J1Yl9tZW1vcnlfdHlwZV90IHR5cGUsCiAgICAgICBpZiAoZXJyKQogCXJldHVy
biBlcnI7CiAgICAgICBncnViX21tX2luaXRfcmVnaW9uICgodm9pZCAqKSAoZ3J1Yl9hZGRyX3Qp
IGFkZHIsIGxlbik7Ci0gICAgICB0b3RhbCAtPSBsZW47CisgICAgICByY3ItPnRvdGFsIC09IGxl
bjsKICAgICB9CiAKLSAgKihncnViX3VpbnQzMl90ICopIGRhdGEgPSB0b3RhbDsKKyAgKihncnVi
X3VpbnQzMl90ICopIGRhdGEgPSByY3ItPnRvdGFsOwogCi0gIGlmICh0b3RhbCA9PSAwKQorICBp
ZiAocmNyLT50b3RhbCA9PSAwKQogICAgIHJldHVybiAxOwogCiAgIHJldHVybiAwOwpAQCAtNTI4
LDE0ICs1MzEsMzQgQEAgc3RhdGljIGludAogaGVhcF9pbml0IChncnViX3VpbnQ2NF90IGFkZHIs
IGdydWJfdWludDY0X3QgbGVuLCBncnViX21lbW9yeV90eXBlX3QgdHlwZSwKIAkgICB2b2lkICpk
YXRhKQogewotICByZXR1cm4gcmVnaW9uc19jbGFpbSAoYWRkciwgbGVuLCB0eXBlLCBHUlVCX01N
X0FERF9SRUdJT05fTk9ORSwgZGF0YSk7CisgIHN0cnVjdCByZWdpb25zX2NsYWltX3JlcXVlc3Qg
cmNyID0geworICAgIC5mbGFncyA9IEdSVUJfTU1fQUREX1JFR0lPTl9OT05FLAorICAgIC50b3Rh
bCA9ICooZ3J1Yl91aW50MzJfdCAqKSBkYXRhLAorICB9OworICBpbnQgcmV0OworCisgIHJldCA9
IHJlZ2lvbnNfY2xhaW0gKGFkZHIsIGxlbiwgdHlwZSwgJnJjcik7CisKKyAgKihncnViX3VpbnQz
Ml90ICopIGRhdGEgPSByY3IudG90YWw7CisKKyAgcmV0dXJuIHJldDsKIH0KIAogc3RhdGljIGlu
dAogcmVnaW9uX2NsYWltIChncnViX3VpbnQ2NF90IGFkZHIsIGdydWJfdWludDY0X3QgbGVuLCBn
cnViX21lbW9yeV90eXBlX3QgdHlwZSwKIAkgICB2b2lkICpkYXRhKQogewotICByZXR1cm4gcmVn
aW9uc19jbGFpbSAoYWRkciwgbGVuLCB0eXBlLCBHUlVCX01NX0FERF9SRUdJT05fQ09OU0VDVVRJ
VkUsIGRhdGEpOworICBzdHJ1Y3QgcmVnaW9uc19jbGFpbV9yZXF1ZXN0IHJjciA9IHsKKyAgICAu
ZmxhZ3MgPSBHUlVCX01NX0FERF9SRUdJT05fQ09OU0VDVVRJVkUsCisgICAgLnRvdGFsID0gKihn
cnViX3VpbnQzMl90ICopIGRhdGEsCisgIH07CisgIGludCByZXQ7CisKKyAgcmV0ID0gcmVnaW9u
c19jbGFpbSAoYWRkciwgbGVuLCB0eXBlLCAmcmNyKTsKKworICAqKGdydWJfdWludDMyX3QgKikg
ZGF0YSA9IHJjci50b3RhbDsKKworICByZXR1cm4gcmV0OwogfQogCiBzdGF0aWMgZ3J1Yl9lcnJf
dApkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL3Bvd2VycGMvaWVlZTEyNzUvYWxsb2MuaCBiL2lu
Y2x1ZGUvZ3J1Yi9wb3dlcnBjL2llZWUxMjc1L2FsbG9jLmgKbmV3IGZpbGUgbW9kZSAxMDA2NDQK
aW5kZXggMDAwMDAwMDAwLi45N2I4YzI2ODMKLS0tIC9kZXYvbnVsbAorKysgYi9pbmNsdWRlL2dy
dWIvcG93ZXJwYy9pZWVlMTI3NS9hbGxvYy5oCkBAIC0wLDAgKzEsMTEgQEAKKyNpZm5kZWYgR1JV
Ql9QT1dFUlBDX0lFRUUxMjc1X0FMTE9DX0hFQURFUgorI2RlZmluZSBHUlVCX1BPV0VSUENfSUVF
RTEyNzVfQUxMT0NfSEVBREVSCTEKKworI2luY2x1ZGUgPGdydWIvbWVtb3J5Lmg+CisKK3N0cnVj
dCByZWdpb25zX2NsYWltX3JlcXVlc3QgeworICB1bnNpZ25lZCBpbnQgZmxhZ3M7ICAgICAvKiBH
UlVCX01NX0FERF9SRUdJT05fKE5PTkV8Q09OU0VDVVRJVkUpICovCisgIGdydWJfdWludDMyX3Qg
dG90YWw7ICAgIC8qIG51bWJlciBvZiByZXF1ZXN0ZWQgYnl0ZXMgKi8KK307CisKKyNlbmRpZiAv
KiBHUlVCX1BPV0VSUENfSUVFRTEyNzVfQUxMT0NfSEVBREVSICovCi0tIAoyLjI1LjEKCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
