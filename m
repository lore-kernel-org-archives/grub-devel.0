Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 99028C282DE
	for <grub-devel@archiver.kernel.org>; Thu, 13 Mar 2025 14:17:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tsjMS-0001Ot-Fn; Thu, 13 Mar 2025 10:16:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1tsjMP-0001OS-Ee
 for grub-devel@gnu.org; Thu, 13 Mar 2025 10:16:33 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1tsjMK-0007Md-Af
 for grub-devel@gnu.org; Thu, 13 Mar 2025 10:16:32 -0400
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 52DCSTHv014402;
 Thu, 13 Mar 2025 14:16:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=IdahA3pjOCymI4teq+c9cHH8yqj7irDORG/AgUgz4
 Hc=; b=B+HWLAxV6whdFYUAMyx2MckZwRQUOeK4N8e5wWA0rm6kkCmwoUo9x5ghN
 lfz7XSHKv28FXevzujyOc/LtKHo2TLMrEf8M7EFQQT/jPAEeccsAKwXZu/7MLTWW
 8X3PY5Ntv8KtVAHtZchHuIEiKwVKuZ+/9gJoFaWA6xYACi+J2g4vfyOWD1Crm1Go
 qFePHUompGk8wKYF6av1guXwkVXela6eiB5/yswI89ngJLQg1bT3PU3BVk8UDjR9
 2wSPe/PjML6mX/1uZufRck58Gg3JtprR9i6pbH/anhpw9+krkhBAu18JlZc8YkOP
 CGKjdLMOGafuoT4RRAClk5mQYXViA==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 45byd8rk9r-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 13 Mar 2025 14:16:23 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 52DC3c8O012359;
 Thu, 13 Mar 2025 14:16:22 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 45atsrj4sw-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 13 Mar 2025 14:16:22 +0000
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com
 [10.20.54.102])
 by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 52DEGFpf32375158
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 13 Mar 2025 14:16:15 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 8E24D2004D;
 Thu, 13 Mar 2025 14:16:15 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 4501D2004B;
 Thu, 13 Mar 2025 14:16:12 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.61.249.98])
 by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Thu, 13 Mar 2025 14:16:11 +0000 (GMT)
From: Avnish Chouhan <avnish@linux.ibm.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, brking@linux.ibm.com, meghanaprakash@in.ibm.com, 
 mamatha4@linux.ibm.com, Avnish Chouhan <avnish@linux.ibm.com>
Subject: [PATCH v4] powerpc: increase MIN RMA size for CAS negotiation
Date: Thu, 13 Mar 2025 19:45:50 +0530
Message-ID: <20250313141550.7664-1-avnish@linux.ibm.com>
X-Mailer: git-send-email 2.46.0
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: ybz0AJ5YijI6kCbH82apbHZL1799Z4l8
X-Proofpoint-ORIG-GUID: ybz0AJ5YijI6kCbH82apbHZL1799Z4l8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1093,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-03-13_06,2025-03-11_02,2024-11-22_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 mlxlogscore=999 clxscore=1015 mlxscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.19.0-2502280000
 definitions=main-2503130109
Received-SPF: pass client-ip=148.163.156.1; envelope-from=avnish@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=0.001, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

Q2hhbmdlIFJNQSBzaXplIGZyb20gNTEyIE1CIHRvIDc2OCBNQiB3aGljaCB3aWxsIHJlc3VsdApp
biBtb3JlIG1lbW9yeSBhdCBib290IHRpbWUgZm9yIFBvd2VyUEMuIFdoZW4gdlRQTSwgU2VjdXJl
IEJvb3Qgb3IKRkFEdW1wIGFyZSBlbmFibGVkIG9uIFBvd2VyUEMsIHRoZSA1MTIgTUIgUk1BIG1l
bW9yeSBpcyBub3Qgc3VmZmljaWVudCBmb3IKYm9vdGluZy4gV2l0aCB0aGlzIDUxMiBNQiBSTUEs
IEdSVUIyIHJ1bnMgb3V0IG9mIG1lbW9yeSBhbmQgZmFpbHMgdG8KYm9vdCB0aGUgbWFjaGluZS4g
U29tZXRpbWVzIGV2ZW4gdXNhZ2Ugb2YgQ0RST00gcmVxdWlyZXMgbW9yZSBtZW1vcnkKZm9yIGlu
c3RhbGxhdGlvbiBhbmQgYWxvbmcgd2l0aCB0aGUgb3B0aW9ucyBtZW50aW9uZWQgYWJvdmUgZXho
YXVzdHMKdGhlIGJvb3QgbWVtb3J5IHdoaWNoIHJlc3VsdHMgaW4gYm9vdCBmYWlsdXJlcy4gSW5j
cmVhc2luZyB0aGUgUk1BIHNpemUKd2lsbCByZXNvbHZlcyBtdWx0aXBsZSBvdXQgb2YgbWVtb3J5
IGlzc3VlcyBvYnNlcnZlZCBpbiBQb3dlclBDLgoKRmFpbHVyZSBkZXRhaWxzIChHUlVCMiBkZWJ1
Z3MpOgoKICBrZXJuL2llZWUxMjc1L2luaXQuYzo1NTA6IG1tIHJlcXVlc3RlZCByZWdpb24gb2Yg
c2l6ZSA4NTEzMDAwLCBmbGFncyAxCiAga2Vybi9pZWVlMTI3NS9pbml0LmM6NTYzOiBDYW5ub3Qg
c2F0aXNmeSBhbGxvY2F0aW9uIGFuZCByZXRhaW4gbWluaW11bSBydW50aW1lIHNwYWNlCiAga2Vy
bi9pZWVlMTI3NS9pbml0LmM6NTUwOiBtbSByZXF1ZXN0ZWQgcmVnaW9uIG9mIHNpemUgODUxMzAw
MCwgZmxhZ3MgMAogIGtlcm4vaWVlZTEyNzUvaW5pdC5jOjU2MzogQ2Fubm90IHNhdGlzZnkgYWxs
b2NhdGlvbiBhbmQgcmV0YWluIG1pbmltdW0gcnVudGltZSBzcGFjZQogIGtlcm4vZmlsZS5jOjIx
NTogQ2xvc2luZyBgL3BwYy9wcGM2NC9pbml0cmQuaW1nJyAuLi4KICBrZXJuL2Rpc2suYzoyOTc6
IENsb3NpbmcgYGllZWUxMjc1Ly92ZGV2aWNlL3Ytc2NzaUAzMDAwMDA2Ny9kaXNrQDgzMDAwMDAw
MDAwMDAwMDAnLi4uCiAga2Vybi9kaXNrLmM6MzExOiBDbG9zaW5nIGBpZWVlMTI3NS8vdmRldmlj
ZS92LXNjc2lAMzAwMDAwNjcvZGlza0A4MzAwMDAwMDAwMDAwMDAwJyBzdWNjZWVkZWQuCiAga2Vy
bi9maWxlLmM6MjI1OiBDbG9zaW5nIGAvcHBjL3BwYzY0L2luaXRyZC5pbWcnIGZhaWxlZCB3aXRo
IDMuCiAga2Vybi9maWxlLmM6MTQ4OiBPcGVuaW5nIGAvcHBjL3BwYzY0L2luaXRyZC5pbWcnIHN1
Y2NlZWRlZC4KICBlcnJvcjogLi4vLi4vZ3J1Yi1jb3JlL2tlcm4vbW0uYzo1NTI6b3V0IG9mIG1l
bW9yeS4KClNpZ25lZC1vZmYtYnk6IEF2bmlzaCBDaG91aGFuIDxhdm5pc2hAbGludXguaWJtLmNv
bT4KLS0tCiBncnViLWNvcmUva2Vybi9pZWVlMTI3NS9pbml0LmMgfCA1MSArKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrLS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCA0
NiBpbnNlcnRpb25zKCspLCA1IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9r
ZXJuL2llZWUxMjc1L2luaXQuYyBiL2dydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQuYwppbmRl
eCBkZmJkMGI4Li5lNjQ3MGU4IDEwMDY0NAotLS0gYS9ncnViLWNvcmUva2Vybi9pZWVlMTI3NS9p
bml0LmMKKysrIGIvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaW5pdC5jCkBAIC03ODAsNyArNzgw
LDcgQEAgc3RydWN0IGNhc192ZWN0b3IKIAogLyoKICAqIENhbGwgaWJtLGNsaWVudC1hcmNoaXRl
Y3R1cmUtc3VwcG9ydCB0byB0cnkgdG8gZ2V0IG1vcmUgUk1BLgotICogV2UgYXNrIGZvciA1MTJN
QiB3aGljaCBzaG91bGQgYmUgZW5vdWdoIHRvIHZlcmlmeSBhIGRpc3RybyBrZXJuZWwuCisgKiBX
ZSBhc2sgZm9yIDc2OE1CIHdoaWNoIHNob3VsZCBiZSBlbm91Z2ggdG8gdmVyaWZ5IGEgZGlzdHJv
IGtlcm5lbC4KICAqIFdlIGlnbm9yZSBtb3N0IGVycm9yczogaWYgd2UgZG9uJ3Qgc3VjY2VlZCB3
ZSdsbCBwcm9jZWVkIHdpdGggd2hhdGV2ZXIKICAqIG1lbW9yeSB3ZSBoYXZlLgogICovCkBAIC04
NTIsNyArODUyLDcgQEAgZ3J1Yl9pZWVlMTI3NV9pYm1fY2FzICh2b2lkKQogICAgIC52ZWMxID0g
MHg4MCwgLyogaWdub3JlICovCiAgICAgLnZlYzJfc2l6ZSA9IDEgKyBzaXplb2YgKHN0cnVjdCBv
cHRpb25fdmVjdG9yMikgLSAyLAogICAgIC52ZWMyID0gewotICAgICAgMCwgMCwgLTEsIC0xLCAt
MSwgLTEsIC0xLCA1MTIsIC0xLCAwLCA0OAorICAgICAgMCwgMCwgLTEsIC0xLCAtMSwgLTEsIC0x
LCA3NjgsIC0xLCAwLCA0OAogICAgIH0sCiAgICAgLnZlYzNfc2l6ZSA9IDIgLSAxLAogICAgIC52
ZWMzID0gMHgwMGUwLCAvKiBhc2sgZm9yIEZQICsgVk1YICsgREZQIGJ1dCBkb24ndCBoYWx0IGlm
IHVuc2F0aXNmaWVkICovCkBAIC04ODksNiArODg5LDEwIEBAIGdydWJfY2xhaW1faGVhcCAodm9p
ZCkKIHsKICAgZ3J1Yl9lcnJfdCBlcnI7CiAgIGdydWJfdWludDMyX3QgdG90YWwgPSBIRUFQX01B
WF9TSVpFOworI2lmIGRlZmluZWQoX19wb3dlcnBjX18pCisgIGdydWJfdWludDMyX3QgaWJtX2Nh
X3N1cHBvcnRfcmVib290ID0gMDsKKyAgZ3J1Yl9zc2l6ZV90IGFjdHVhbDsKKyNlbmRpZgogCiAg
IGVyciA9IGdydWJfaWVlZTEyNzVfdG90YWxfbWVtICgmcm1vX3RvcCk7CiAKQEAgLTkwMSwxMSAr
OTA1LDQ4IEBAIGdydWJfY2xhaW1faGVhcCAodm9pZCkKICAgICBncnViX21tX2FkZF9yZWdpb25f
Zm4gPSBncnViX2llZWUxMjc1X21tX2FkZF9yZWdpb247CiAKICNpZiBkZWZpbmVkKF9fcG93ZXJw
Y19fKQorICAvKiBDaGVjayBpZiBpdCdzIGEgQ0FTIHJlYm9vdCB3aXRoIGJlbG93IHByb3BlcnR5
LiBJZiBzbywgd2Ugd2lsbCBza2lwIENBUyBjYWxsICovCisgIGlmIChncnViX2llZWUxMjc1X2dl
dF9pbnRlZ2VyX3Byb3BlcnR5IChncnViX2llZWUxMjc1X2Nob3NlbiwKKyAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICJpYm0sY2xpZW50LWFyY2hpdGVjdHVyZS1zdXBw
b3J0LXJlYm9vdCIsCisgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAm
aWJtX2NhX3N1cHBvcnRfcmVib290LAorICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgc2l6ZW9mIChpYm1fY2Ffc3VwcG9ydF9yZWJvb3QpLAorICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgJmFjdHVhbCkgPj0gMCkKKyAgICBncnViX2Rwcmlu
dGYgKCJpZWVlMTI3NSIsICJpYm0sY2xpZW50LWFyY2hpdGVjdHVyZS1zdXBwb3J0LXJlYm9vdDog
JSIgUFJJdUdSVUJfVUlOVDMyX1QgIlxuIiwKKyAgICAgICAgICAgICAgICAgIGlibV9jYV9zdXBw
b3J0X3JlYm9vdCk7CisKICAgaWYgKGdydWJfaWVlZTEyNzVfdGVzdF9mbGFnIChHUlVCX0lFRUUx
Mjc1X0ZMQUdfQ0FOX1RSWV9DQVNfRk9SX01PUkVfTUVNT1JZKSkKICAgICB7Ci0gICAgICAvKiBp
ZiB3ZSBoYXZlIGFuIGVycm9yLCBkb24ndCBjYWxsIENBUywganVzdCBob3BlIGZvciB0aGUgYmVz
dCAqLwotICAgICAgaWYgKGVyciA9PSBHUlVCX0VSUl9OT05FICYmIHJtb190b3AgPCAoNTEyICog
MTAyNCAqIDEwMjQpKQotCWdydWJfaWVlZTEyNzVfaWJtX2NhcyAoKTsKKyAgICAgIC8qCisgICAg
ICAgKiBJZiB3ZSBoYXZlIGFuIGVycm9yLCBkb24ndCBjYWxsIENBUy4gSnVzdCBob3BlIGZvciB0
aGUgYmVzdC4KKyAgICAgICAqIEFsb25nIHdpdGggdGhlIGFib3ZlLCBpZiB0aGUgcm1vX3RvcCBp
cyA1MTIgTUIgb3IgYWJvdmUuIFdlCisgICAgICAgKiB3aWxsIHNraXAgdGhlIENBUyBjYWxsLiBI
b3dldmVyLCBpZiB3ZSBjYWxsIENBUywgdGhlIHJtb190b3AKKyAgICAgICAqIHdpbGwgYmUgc2V0
IHRvIDc2OCBNQiB2aWEgQ0FTIFZlY3RvcjIuIEJ1dCB3ZSBuZWVkIHRvIGNhbGwKKyAgICAgICAq
IENBUyB3aXRoICJybW9fdG9wIDwgNTEyIE1CIiB0byBhdm9pZCB0aGUgaXNzdWUgb24gdGhlIG9s
ZGVyCisgICAgICAgKiBMaW51eCBrZXJuZWwsIHdoaWNoIHN0aWxsIHVzZXMgcm1vX3RvcCBhcyA1
MTIgTUIuIElmIHdlIGNhbGwKKyAgICAgICAqIENBUyB3aXRoIGEgY29uZGl0aW9uICJybW9fdG9w
IDwgNzY4IE1CIiwgaXQgd2lsbCByZXN1bHQgaW4gYW4KKyAgICAgICAqIGlzc3VlIGR1ZSB0byB0
aGUgSUJNIENBUyByZWJvb3QgZmVhdHVyZSBhbmQgd2Ugd29uJ3QgYmUgYWJsZQorICAgICAgICog
dG8gYm9vdCB0aGUgbmV3ZXIga2VybmVsLiBXaGVuZXZlciBhIHJlYm9vdCBpcyBkZXRlY3RlZCBh
cworICAgICAgICogdGhlIENBUyByZWJvb3QgYnkgR1JVQi4gSXQgd2lsbCBib290IHRoZSBtYWNo
aW5lIHdpdGggdGhlCisgICAgICAgKiBsYXN0IGJvb3RlZCBrZXJuZWwgYnkgcmVhZGluZyB0aGUg
dmFyaWFibGUgImJvb3QtbGFzdC1sYWJlbCIKKyAgICAgICAqIHdoaWNoIGhhcyB0aGUgaW5mbyBy
ZWxhdGVkIHRvIHRoZSBsYXN0IGJvb3QgYW5kIGl0J3Mgc3BlY2lmaWMKKyAgICAgICAqIHRvIElC
TSBQb3dlclBDLiBEdWUgdG8gdGhpcywgdGhlIG1hY2hpbmUgd2lsbCBib290IHdpdGggdGhlCisg
ICAgICAgKiBsYXN0IGJvb3RlZCBrZXJuZWwgd2hpY2ggaGFzIHJtb190b3AgYXMgNTEyIE1CLiBB
bHNvLCBpZiB0aGUKKyAgICAgICAqIHJlYm9vdCBpcyBkZXRlY3RlZCBhcyBhIENBUyByZWJvb3Qs
IHRoZSBHUlVCIHdpbGwgc2tpcCB0aGUgQ0FTCisgICAgICAgKiBjYWxsLiBBcyB0aGUgQ0FTIGhh
cyBhbHJlYWR5IGJlZW4gY2FsbGVkIGVhcmxpZXIsIHNvIGl0IGlzCisgICAgICAgKiBub3QgcmVx
dWlyZWQgdG8gY2FsbCBDQVMgZXZlbiBpZiB0aGUgb3RoZXIgY29uZGl0aW9ucyBhcmUgbWV0Lgor
ICAgICAgICogVGhpcyBjb25kaXRpb24gd2lsbCBhbHNvIHByZXZlbnQgYSBzY2VuYXJpbyB3aGVy
ZSB0aGUgbWFjaGluZQorICAgICAgICogZ2V0IHN0dWNrIGluIHRoZSBDQVMgcmVib290IGxvb3Ag
d2hpbGUgYm9vdGluZy4gQSBtYWNoaW5lIHdpdGgKKyAgICAgICAqIGFuIG9sZGVyIGtlcm5lbCwg
aGF2aW5nIG9wdGlvbl92ZWN0b3IyIE1JTl9STUEgYXMgNTEyIE1CIGluCisgICAgICAgKiBMaW51
eCBwcm9tX2luaXQuYyBhbmQgR1JVQiB1c2VzICJybW9fdG9wIDwgNzY4IE1CIiBjb25kaXRpb24K
KyAgICAgICAqIGZvciBjYWxsaW5nIENBUy4gRHVlIHRvIHRoZWlyIHJlc3BlY3RpdmUgY29uZGl0
aW9ucywgbGludXgKKyAgICAgICAqIENBUyBhbmQgR1JVQiBDQVMgd2lsbCBrZWVwIGRvaW5nIHRo
ZSBDQVMgY2FsbHMgYW5kIGNoYW5nZQorICAgICAgICogdGhlIE1JTl9STUEgZnJvbSA3NjgoY2hh
bmdlZCBieSBHUlVCKSB0byA1MTIoY2hhbmdlZCBieSBMaW51eCkKKyAgICAgICAqIHRvIDc2OChj
aGFuZ2VkIGJ5IEdSVUIpIHRvIDUxMihjaGFuZ2VkIGJ5IExpbnV4KSBhbmQgc28gb24sCisgICAg
ICAgKiBhbmQgdGhlIG1hY2hpbmUgd2lsbCBzdHVjayBpbiB0aGlzIENBUyByZWJvb3QgbG9vcCBm
b3JldmVyLgorICAgICAgICogSUJNIFBBUFIgOiBodHRwczovL29wZW5wb3dlci5mb3VuZGF0aW9u
L3NwZWNpZmljYXRpb25zL2xpbnV4b25wb3dlci8KKyAgICAgICAqLworICAgICAgaWYgKCFpYm1f
Y2Ffc3VwcG9ydF9yZWJvb3QgJiYgZXJyID09IEdSVUJfRVJSX05PTkUgJiYgcm1vX3RvcCA8ICg1
MTIgKiAxMDI0ICogMTAyNCkpCisgICAgICAgIGdydWJfaWVlZTEyNzVfaWJtX2NhcyAoKTsKICAg
ICB9CiAjZW5kaWYKIAotLSAKMi4zOS4zCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
