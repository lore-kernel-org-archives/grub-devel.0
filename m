Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C2FD4C4167D
	for <grub-devel@archiver.kernel.org>; Fri, 10 Nov 2023 16:34:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r1USe-0002yc-UI; Fri, 10 Nov 2023 11:34:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r1USb-0002y6-UM
 for grub-devel@gnu.org; Fri, 10 Nov 2023 11:34:22 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r1USa-0008O6-7R
 for grub-devel@gnu.org; Fri, 10 Nov 2023 11:34:21 -0500
Received: from pps.filterd (m0353723.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AAGBZGj023304; Fri, 10 Nov 2023 16:34:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : in-reply-to : references : mime-version :
 content-transfer-encoding; s=pp1;
 bh=UOZiwTBtiwhiTAVlhLIxRwHSQta7fls5RdryzYo36cY=;
 b=EGxqnRtEmsqEBQaZQTbrT4riaSuxCbEHvhVIPGUZfcYKR0a8CUJ80ik/I0uuTZ6Z/6nA
 kG37r9QdOQrwx7vvYp9Pwcyb7WXjfTxPrwkvSPeQN3dDw9fzuoaptDkqcw2Xapsm5j0f
 5MSnj6lKX6UM3E7jkW5QzPBzhO8Yze37lygTvN17AfemCdpXAsJGsnXqqbLNhBkqW2AX
 i/f+/bIactprFO/9je76tu3PaOAI2mCK0KXuQtdb+aqCd6yCnGg5psrKlVIXvKNZvb7t
 lqRx21BFtzp0GLTBTcgmFnUmNpvsnhJwRSrmqJsrD/SYvwqOnyxcaflm3l4an+ImnKC/ nw== 
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3u9qts8qru-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 10 Nov 2023 16:34:14 +0000
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AAE4dPX028371; Fri, 10 Nov 2023 16:10:00 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3u7w22uxre-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 10 Nov 2023 16:10:00 +0000
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com
 [10.241.53.105])
 by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3AAG9vTo9765490
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 10 Nov 2023 16:09:57 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 17D6858059;
 Fri, 10 Nov 2023 16:09:57 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 75A8D58055;
 Fri, 10 Nov 2023 16:09:56 +0000 (GMT)
Received: from sbct-2.pok.ibm.com?044watson.ibm.com (unknown [9.47.158.152])
 by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 10 Nov 2023 16:09:56 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, hbathini@linux.ibm.com, pavrampu@in.ibm.com,
 mpe@ellerman.id.au, cpscherr@us.ibm.com, mahesh@linux.ibm.com,
 sourabhjain@linux.ibm.com, avnish.chouhan@ibm.com,
 Stefan Berger <stefanb@linux.ibm.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v4 03/10] kern/ieee1275/init: ppc64: Return allocated address
 using context
Date: Fri, 10 Nov 2023 11:09:46 -0500
Message-ID: <20231110160953.3918186-4-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.41.0
In-Reply-To: <20231110160953.3918186-1-stefanb@linux.ibm.com>
References: <20231110160953.3918186-1-stefanb@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: Sj6yS4uvjW8ZfumzP3R8tK9qyeXpfZ_P
X-Proofpoint-ORIG-GUID: Sj6yS4uvjW8ZfumzP3R8tK9qyeXpfZ_P
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-10_13,2023-11-09_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0
 phishscore=0 spamscore=0 priorityscore=1501 impostorscore=0 mlxscore=0
 adultscore=0 suspectscore=0 mlxlogscore=999 lowpriorityscore=0
 malwarescore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2311060000 definitions=main-2311100137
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

UmV0dXJuIHRoZSBhbGxvY2F0ZWQgYWRkcmVzcyBvZiB0aGUgbWVtb3J5IGJsb2NrIGluIHRoZSBy
ZXF1ZXN0IHN0cnVjdHVyZQppZiBhIG1lbW9yeSBhbGxvY2F0aW9uIHdhcyBhY3R1YWxseSBkb25l
LiBMZWF2ZSB0aGUgYWRkcmVzcyB1bnRvdWNoZWQKb3RoZXJ3aXNlLiBUaGlzIGVuYWJsZXMgYSBj
YWxsZXIgd2hvIHdhbnRzIHRvIHVzZSB0aGUgYWxsb2NhdGVkIG1lbW9yeQpkaXJlY3RseSAocmF0
aGVyIHRoYW4gYWRkaW5nIHRoZSBtZW1vcnkgdG8gdGhlIGhlYXApIHRvIHNlZSB3aGVyZSBtZW1v
cnkKd2FzIGFsbG9jYXRlZC4gTm9uZSBvZiB0aGUgY3VycmVudCBjYWxsZXJzIG5lZWQgdGhpcyBi
dXQgdGhlIGNvbnZlcnRlZAppZWVlMTI3NSBsb2FkZXIgd2lsbCBtYWtlIHVzZSBvZiBpdC4KClNp
Z25lZC1vZmYtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGludXguaWJtLmNvbT4KUmV2aWV3
ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+CkNjOiBIYXJpIEJh
dGhpbmkgPGhiYXRoaW5pQGxpbnV4LmlibS5jb20+CkNjOiBQYXZpdGhyYSBQcmFrYXNoIDxwYXZy
YW1wdUBpbi5pYm0uY29tPgpDYzogTWljaGFlbCBFbGxlcm1hbiA8bXBlQGVsbGVybWFuLmlkLmF1
PgpDYzogQ2Fyb2x5biBTY2hlcnJlciA8Y3BzY2hlcnJAdXMuaWJtLmNvbT4KQ2M6IE1haGVzaCBT
YWxnYW9ua2FyIDxtYWhlc2hAbGludXguaWJtLmNvbT4KQ2M6IFNvdXJhYmggSmFpbiA8c291cmFi
aGphaW5AbGludXguaWJtLmNvbT4KLS0tCiBncnViLWNvcmUva2Vybi9pZWVlMTI3NS9pbml0LmMg
ICAgICAgIHwgMiArKwogaW5jbHVkZS9ncnViL3Bvd2VycGMvaWVlZTEyNzUvYWxsb2MuaCB8IDEg
KwogMiBmaWxlcyBjaGFuZ2VkLCAzIGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9ncnViLWNv
cmUva2Vybi9pZWVlMTI3NS9pbml0LmMgYi9ncnViLWNvcmUva2Vybi9pZWVlMTI3NS9pbml0LmMK
aW5kZXggMjE3ZjI1ZmFlLi42ZDVmYjU3M2EgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9rZXJuL2ll
ZWUxMjc1L2luaXQuYworKysgYi9ncnViLWNvcmUva2Vybi9pZWVlMTI3NS9pbml0LmMKQEAgLTUx
OCw2ICs1MTgsOCBAQCByZWdpb25zX2NsYWltIChncnViX3VpbnQ2NF90IGFkZHIsIGdydWJfdWlu
dDY0X3QgbGVuLCBncnViX21lbW9yeV90eXBlX3QgdHlwZSwKICAgICAgIGlmIChyY3ItPmluaXRf
cmVnaW9uKQogICAgICAgICAgIGdydWJfbW1faW5pdF9yZWdpb24gKCh2b2lkICopIChncnViX2Fk
ZHJfdCkgYWRkciwgbGVuKTsKICAgICAgIHJjci0+dG90YWwgLT0gbGVuOworCisgICAgICByY3It
PmFkZHIgPSBhZGRyOwogICAgIH0KIAogICAqKGdydWJfdWludDMyX3QgKikgZGF0YSA9IHJjci0+
dG90YWw7CmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvcG93ZXJwYy9pZWVlMTI3NS9hbGxvYy5o
IGIvaW5jbHVkZS9ncnViL3Bvd2VycGMvaWVlZTEyNzUvYWxsb2MuaAppbmRleCBkZDdhODQ3YTUu
LjlhYWVhNGQ0NiAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL3Bvd2VycGMvaWVlZTEyNzUvYWxs
b2MuaAorKysgYi9pbmNsdWRlL2dydWIvcG93ZXJwYy9pZWVlMTI3NS9hbGxvYy5oCkBAIC0yOCw2
ICsyOCw3IEBAIHN0cnVjdCByZWdpb25zX2NsYWltX3JlcXVlc3QgewogICB1bnNpZ25lZCBpbnQg
ZmxhZ3M7ICAgICAvKiBHUlVCX01NX0FERF9SRUdJT05fKE5PTkV8Q09OU0VDVVRJVkUpICovCiAg
IGdydWJfdWludDMyX3QgdG90YWw7ICAgIC8qIG51bWJlciBvZiByZXF1ZXN0ZWQgYnl0ZXMgKi8K
ICAgYm9vbCBpbml0X3JlZ2lvbjsgICAgICAgLyogd2hldGhlciB0byBhZGQgbWVtb3J5IHRvIHRo
ZSBoZWFwIHVzaW5nIGdydWJfbW1faW5pdF9yZWdpb24oKSAqLworICBncnViX3VpbnQ2NF90IGFk
ZHI7ICAgICAvKiByZXN1bHQgYWRkcmVzcyAqLwogfTsKIAogI2VuZGlmIC8qIEdSVUJfUE9XRVJQ
Q19JRUVFMTI3NV9BTExPQ19IRUFERVIgKi8KLS0gCjIuMjUuMQoKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0Ckdy
dWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCg==
