Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E2A98C35274
	for <grub-devel@archiver.kernel.org>; Mon, 18 Dec 2023 14:34:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rFEgk-0005u9-15; Mon, 18 Dec 2023 09:33:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.vnet.ibm.com>)
 id 1rFEgh-0005tr-Ha
 for grub-devel@gnu.org; Mon, 18 Dec 2023 09:33:43 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.vnet.ibm.com>)
 id 1rFEge-0001OI-DM
 for grub-devel@gnu.org; Mon, 18 Dec 2023 09:33:43 -0500
Received: from pps.filterd (m0353728.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3BIEFvNB006646
 for <grub-devel@gnu.org>; Mon, 18 Dec 2023 14:33:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : mime-version : content-transfer-encoding; s=pp1;
 bh=6Lgojql0kqWrMPY6EZfRqjsvLTH8ioZE7Uoh0NwqYu4=;
 b=dqI0axhq3dTZXGXMC720Omn85cYCHK+/D8jMDEwIKVVXi7D30WS4V6sWhHzXgoRZ8sr+
 AUY7wbMNDWMMPK/nAUYwgMjDb2B8ysvJjZmjbUOkHFFd6+BjJ24ImC23//FXZx/zH+TE
 wYUyf70vkoUFO5JUq+agHYAjIXb7LHvhYdTiRG0p1rsieRASxESe33FOxDnV/RvZLEY/
 0TnxvidN9rMvm5t3o2HFUr0v584gOq/TNTYDHR4XlvplKV7boUKbL3NDAUiRnfgGROxb
 lXA9X1wjib+pVz7DoQlS2ypoyr5VUk4UXrD5Fvy+ci1m1u2PH6AbTUzOyswxMKrKJE2+ 6g== 
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3v2qanrxth-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Mon, 18 Dec 2023 14:33:36 +0000
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 3BIC8ZUl004856
 for <grub-devel@gnu.org>; Mon, 18 Dec 2023 14:33:35 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3v1pkyhf0a-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Mon, 18 Dec 2023 14:33:35 +0000
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com
 [10.20.54.102])
 by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3BIEXXwQ22086286
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 18 Dec 2023 14:33:33 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 8472020043;
 Mon, 18 Dec 2023 14:33:33 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A09BC20040;
 Mon, 18 Dec 2023 14:33:31 +0000 (GMT)
Received: from li-5fd77d4c-2a67-11b2-a85c-de894c326bed.ibm.com.com (unknown
 [9.179.6.222]) by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 18 Dec 2023 14:33:31 +0000 (GMT)
From: Avnish Chouhan <avnish@linux.vnet.ibm.com>
To: grub-devel@gnu.org
Cc: meghanaprakash@in.ibm.com, brking@linux.vnet.ibm.com,
 mchauras@linux.vnet.ibm.com, mamatha4@linux.vnet.ibm.com,
 Avnish Chouhan <avnish@linux.vnet.ibm.com>
Subject: [PATCH] ieee1275 radix support added for KVM on power
Date: Mon, 18 Dec 2023 20:02:34 +0530
Message-Id: <20231218143234.35892-1-avnish@linux.vnet.ibm.com>
X-Mailer: git-send-email 2.39.3
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: Q060Fh0w-I9I3WqzbrXvqPjTmc9Ov1ll
X-Proofpoint-ORIG-GUID: Q060Fh0w-I9I3WqzbrXvqPjTmc9Ov1ll
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.997,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-12-18_09,2023-12-14_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0
 malwarescore=0 suspectscore=0 spamscore=0 priorityscore=1501 adultscore=0
 impostorscore=0 mlxlogscore=746 bulkscore=0 mlxscore=0 phishscore=0
 clxscore=1011 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2311290000 definitions=main-2312180106
Received-SPF: none client-ip=148.163.156.1;
 envelope-from=avnish@linux.vnet.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001, SPF_NONE=0.001,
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

VGhpcyBwYXRjaCBhZGRzIHN1cHBvcnQgZm9yIFJhZGl4LCBYaXZlIGFuZCBSYWRpeF9ndHNlIGlu
IE9wdGlvbnMKdmVjdG9yNSB3aGljaCBpcyByZXF1aXJlZCBmb3IgS1ZNIExQQVJzLiBLVk0gTFBB
UnMgT05MWSBzdXBwb3J0IApSYWRpeCBhbmQgbm90IHRoZSBIYXNoLiBOb3QgZW5hYmxpbmcgUmFk
aXggb24gYW55IFBvd2VyVk0gS1ZNIExQQVJzIAp3aWxsIHJlc3VsdCBpbiBib290IGZhaWx1cmUu
CgpTaWduZWQtb2ZmLWJ5OiBBdm5pc2ggQ2hvdWhhbiA8YXZuaXNoQGxpbnV4LnZuZXQuaWJtLmNv
bT4KLS0tCiBncnViLWNvcmUva2Vybi9pZWVlMTI3NS9pbml0LmMgfCA2OCArKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKystCiAxIGZpbGUgY2hh
bmdlZCwgNjcgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWIt
Y29yZS9rZXJuL2llZWUxMjc1L2luaXQuYyBiL2dydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQu
YwppbmRleCBmYjdkMWEzLi45NGJiZjg2IDEwMDY0NAotLS0gYS9ncnViLWNvcmUva2Vybi9pZWVl
MTI3NS9pbml0LmMKKysrIGIvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaW5pdC5jCkBAIC0xMTMs
NiArMTEzLDE3IEBAIGdydWJfYWRkcl90IGdydWJfaWVlZTEyNzVfb3JpZ2luYWxfc3RhY2s7CiAj
ZGVmaW5lIERSQ19JTkZPICAgICAgICAgICAgMHg0MAogI2RlZmluZSBCWVRFMjIgICAgICAgICAg
ICAgIChEWV9NRU1fVjIgfCBEUkNfSU5GTykKIAorLyogRm9yIGlibSxhcmNoLXZlYy01LXBsYXRm
b3JtLXN1cHBvcnQgKi8KKworI2RlZmluZSBYSVZFX0lOREVYICAgICAgICAgICAweDE3CisjZGVm
aW5lIE1NVV9JTkRFWCAgICAgICAgICAgIDB4MTgKKyNkZWZpbmUgUkFESVhfR1RTRV9JTkRFWCAg
ICAgMHgxYQorI2RlZmluZSBSQURJWF9FTkFCTEVEICAgICAgICAweDQwCisjZGVmaW5lIFhJVkVf
RU5BQkxFRCAgICAgICAgIDB4NDAKKyNkZWZpbmUgSEFTSF9FTkFCTEVEICAgICAgICAgMHgwCisj
ZGVmaW5lIE1BWF9TVVBQT1JURUQgICAgICAgIDB4QzAKKyNkZWZpbmUgUkFESVhfR1RTRV9FTkFC
TEVEICAgMHg0MAorCiB2b2lkCiBncnViX2V4aXQgKHZvaWQpCiB7CkBAIC03MzcsNiArNzQ4LDEw
IEBAIHN0cnVjdCBvcHRpb25fdmVjdG9yNQogICBncnViX3VpbnQzMl90IHBsYXRmb3JtX2ZhY2ls
aXRpZXM7CiAgIGdydWJfdWludDhfdCBzdWJfcHJvY2Vzc29yczsKICAgZ3J1Yl91aW50OF90IGJ5
dGUyMjsKKyAgZ3J1Yl91aW50OF90IHhpdmU7CisgIGdydWJfdWludDhfdCBtbXU7CisgIGdydWJf
dWludDhfdCBocHRfZXh0OworICBncnViX3VpbnQ4X3QgcmFkaXhfZ3RzZTsKIH0gR1JVQl9QQUNL
RUQ7CiAKIHN0cnVjdCBwdnJfZW50cnkKQEAgLTc3NSw2ICs3OTAsMTMgQEAgZ3J1Yl9pZWVlMTI3
NV9pYm1fY2FzICh2b2lkKQogewogICBpbnQgcmM7CiAgIGdydWJfaWVlZTEyNzVfaWhhbmRsZV90
IHJvb3Q7CisgIGdydWJfdWludDhfdCBpYm1fYXJjaF9wbGF0Zm9ybV9zdXBwb3J0WzhdOworICBn
cnViX3NzaXplX3QgYWN0dWFsOworICBncnViX3VpbnQ4X3QgeGl2ZV9zdXBwb3J0ID0gMDsKKyAg
Z3J1Yl91aW50OF90IG1tdV9zdXBwb3J0ID0gMDsKKyAgZ3J1Yl91aW50OF90IHJhZGl4X2d0c2Vf
c3VwcG9ydCA9IDA7CisgIGludCBpPTA7CisgIGludCBwcm9wX2xlbj04OwogICBzdHJ1Y3QgY2Fz
X2FyZ3MKICAgewogICAgIHN0cnVjdCBncnViX2llZWUxMjc1X2NvbW1vbl9oZHIgY29tbW9uOwpA
QCAtNzgzLDYgKzgwNSw1MCBAQCBncnViX2llZWUxMjc1X2libV9jYXMgKHZvaWQpCiAgICAgZ3J1
Yl9pZWVlMTI3NV9jZWxsX3QgY2FzX2FkZHI7CiAgICAgZ3J1Yl9pZWVlMTI3NV9jZWxsX3QgcmVz
dWx0OwogICB9IGFyZ3M7CisKKyAgZ3J1Yl9pZWVlMTI3NV9nZXRfaW50ZWdlcl9wcm9wZXJ0eSAo
Z3J1Yl9pZWVlMTI3NV9jaG9zZW4sCisgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICJpYm0sYXJjaC12ZWMtNS1wbGF0Zm9ybS1zdXBwb3J0IiwKKyAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgaWJtX2FyY2hfcGxhdGZvcm1fc3VwcG9ydCwKKyAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgc2l6ZW9mIChpYm1fYXJjaF9wbGF0Zm9ybV9z
dXBwb3J0KSwKKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgJmFjdHVhbCk7
CisKKyAgZm9yIChpPTA7IGk8cHJvcF9sZW47IGkrKykKKyAgICB7CisgICAgICBzd2l0Y2ggKGli
bV9hcmNoX3BsYXRmb3JtX3N1cHBvcnRbaV0pCisgICAgICAgIHsKKyAgICAgICAgICBjYXNlIFhJ
VkVfSU5ERVg6CisgICAgICAgICAgICBpZiAoaWJtX2FyY2hfcGxhdGZvcm1fc3VwcG9ydFtpKzFd
ICYgTUFYX1NVUFBPUlRFRCkKKyAgICAgICAgICAgICAgeGl2ZV9zdXBwb3J0ID0gWElWRV9FTkFC
TEVEOworICAgICAgICAgICAgZWxzZQorICAgICAgICAgICAgICB4aXZlX3N1cHBvcnQgPSAwOwor
ICAgICAgICAgICAgYnJlYWs7CisKKyAgICAgICAgICBjYXNlIE1NVV9JTkRFWDoKKyAgICAgICAg
ICAgIGlmIChpYm1fYXJjaF9wbGF0Zm9ybV9zdXBwb3J0W2krMV0gJiBNQVhfU1VQUE9SVEVEKQor
ICAgICAgICAgICAgICBtbXVfc3VwcG9ydCA9IFJBRElYX0VOQUJMRUQ7CisgICAgICAgICAgICBl
bHNlCisgICAgICAgICAgICAgIG1tdV9zdXBwb3J0ID0gSEFTSF9FTkFCTEVEOworICAgICAgICAg
ICAgYnJlYWs7CisKKyAgICAgICAgICBjYXNlIFJBRElYX0dUU0VfSU5ERVg6CisgICAgICAgICAg
ICBpZiAobW11X3N1cHBvcnQgPT0gUkFESVhfRU5BQkxFRCkKKyAgICAgICAgICAgICAgeworICAg
ICAgICAgICAgICAgIHJhZGl4X2d0c2Vfc3VwcG9ydCA9IGlibV9hcmNoX3BsYXRmb3JtX3N1cHBv
cnRbaSsxXSAmIFJBRElYX0dUU0VfRU5BQkxFRDsKKyAgICAgICAgICAgICAgfQorICAgICAgICAg
ICAgZWxzZQorICAgICAgICAgICAgICB7CisgICAgICAgICAgICAgICAgcmFkaXhfZ3RzZV9zdXBw
b3J0ID0gMDsKKyAgICAgICAgICAgICAgfQorICAgICAgICAgICAgYnJlYWs7CisKKyAgICAgICAg
ICBkZWZhdWx0OgorICAgICAgICAgICAgLyogSWdub3JpbmcgdGhlIG90aGVyIGluZGV4ZXMgb2Yg
aWJtLGFyY2gtdmVjLTUtcGxhdGZvcm0tc3VwcG9ydCAqLworICAgICAgICAgICAgYnJlYWs7Cisg
ICAgICAgIH0KKyAgICAgIC8qIFNraXBwaW5nIHRoZSBwcm9wZXJ0eSB2YWx1ZSAqLworICAgICAg
aSsrOworICAgIH0KKwogICBzdHJ1Y3QgY2FzX3ZlY3RvciB2ZWN0b3IgPQogICB7CiAgICAgLnB2
cl9saXN0ID0geyB7IDB4MDAwMDAwMDAsIDB4ZmZmZmZmZmYgfSB9LCAvKiBhbnkgcHJvY2Vzc29y
ICovCkBAIC03OTksNyArODY1LDcgQEAgZ3J1Yl9pZWVlMTI3NV9pYm1fY2FzICh2b2lkKQogICAg
IC52ZWM0ID0gMHgwMDAxLCAvKiBzZXQgcmVxdWlyZWQgbWluaW11bSBjYXBhY2l0eSAlIHRvIHRo
ZSBsb3dlc3QgdmFsdWUgKi8KICAgICAudmVjNV9zaXplID0gMSArIHNpemVvZiAoc3RydWN0IG9w
dGlvbl92ZWN0b3I1KSAtIDIsCiAgICAgLnZlYzUgPSB7Ci0gICAgICAwLCBCWVRFMiwgMCwgQ01P
LCBBU1NPQ0lBVElWSVRZLCBCSU5fT1BUUywgMCwgMCwgTUFYX0NQVSwgMCwgMCwgUExBVEZPUk1f
RkFDSUxJVElFUywgU1VCX1BST0NFU1NPUlMsIEJZVEUyMgorICAgICAgMCwgQllURTIsIDAsIENN
TywgQVNTT0NJQVRJVklUWSwgQklOX09QVFMsIDAsIDAsIE1BWF9DUFUsIDAsIDAsIFBMQVRGT1JN
X0ZBQ0lMSVRJRVMsIFNVQl9QUk9DRVNTT1JTLCBCWVRFMjIsIHhpdmVfc3VwcG9ydCwgbW11X3N1
cHBvcnQsIDAsIHJhZGl4X2d0c2Vfc3VwcG9ydAogICAgIH0KICAgfTsKIAotLSAKMi4zOS4xCgoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
