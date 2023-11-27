Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 56FC6C4167B
	for <grub-devel@archiver.kernel.org>; Mon, 27 Nov 2023 12:00:43 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r7aGg-00054F-L9; Mon, 27 Nov 2023 06:59:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r7aGd-00051f-4P
 for grub-devel@gnu.org; Mon, 27 Nov 2023 06:59:11 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r7aGb-0000MF-8e
 for grub-devel@gnu.org; Mon, 27 Nov 2023 06:59:10 -0500
Received: from pps.filterd (m0353726.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3ARAjcb3009942; Mon, 27 Nov 2023 11:59:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : in-reply-to : references : mime-version :
 content-transfer-encoding; s=pp1;
 bh=ROu/8fz4Ssi+kvc79uu0o6YTUPhfIcn4vEbebYRoy2A=;
 b=YSHhgS4mcL8yVqHatITmlAvKFprWgMnQkGhOwI6ce4qRVkAHUjkVO0yjkVnBn9R3gFcK
 lU6qs3JKmi49tmGTfI1X4qCGjyC94XsxFU+IOfOaFKGUB5W4SJqO3Fc7vP1bvsYwXwqo
 J4ht2L6H67Mx5M+CyEyLd1xlIeQ8b9tbx02/XzoXSa7UvLL5gxyQ3IpJ2MQ4fi2qmNQL
 +BM+YwosNHjWnnXKtNfm/FyMejKnrCPSCi8eWeX7xRYSrx4WhgQvOffynmeOBleYXlBy
 ZXtpbmHy86ozMNKqOFYWdvCBzD6IROPkIkzK0aPZlrPQTCuMqL1kSZsg86tTi+Lre05i cA== 
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3umsmx1pss-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 27 Nov 2023 11:59:03 +0000
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 3ARBYerG032505; Mon, 27 Nov 2023 11:59:01 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3ukvrk89u9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 27 Nov 2023 11:59:01 +0000
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com
 [10.241.53.101])
 by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3ARBwwLM28574378
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 27 Nov 2023 11:58:59 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A38005805E;
 Mon, 27 Nov 2023 11:58:58 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 07F3558051;
 Mon, 27 Nov 2023 11:58:58 +0000 (GMT)
Received: from sbct-2.pok.ibm.com?044watson.ibm.com (unknown [9.47.158.152])
 by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 27 Nov 2023 11:58:57 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, hbathini@linux.ibm.com, pavrampu@in.ibm.com,
 mpe@ellerman.id.au, cpscherr@us.ibm.com, mahesh@linux.ibm.com,
 sourabhjain@linux.ibm.com, avnish.chouhan@ibm.com,
 Stefan Berger <stefanb@linux.ibm.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v7 03/10] kern/ieee1275/init: ppc64: Return allocated address
 using context
Date: Mon, 27 Nov 2023 06:58:46 -0500
Message-ID: <20231127115853.718827-4-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.42.0
In-Reply-To: <20231127115853.718827-1-stefanb@linux.ibm.com>
References: <20231127115853.718827-1-stefanb@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: iQl_NXSSjHsDSIDYEG8uB9LAMnMpPBpw
X-Proofpoint-ORIG-GUID: iQl_NXSSjHsDSIDYEG8uB9LAMnMpPBpw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-27_09,2023-11-27_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 mlxlogscore=999 clxscore=1015
 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0 suspectscore=0
 mlxscore=0 adultscore=0 priorityscore=1501 phishscore=0 lowpriorityscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2311060000
 definitions=main-2311270081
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
fCAyICsrCiBpbmNsdWRlL2dydWIvaWVlZTEyNzUvYWxsb2MuaCAgfCAxICsKIDIgZmlsZXMgY2hh
bmdlZCwgMyBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEy
NzUvaW5pdC5jIGIvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaW5pdC5jCmluZGV4IDhlNjlkYTI5
Ny4uNGI5ZmFjZTU5IDEwMDY0NAotLS0gYS9ncnViLWNvcmUva2Vybi9pZWVlMTI3NS9pbml0LmMK
KysrIGIvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaW5pdC5jCkBAIC01MTgsNiArNTE4LDggQEAg
cmVnaW9uc19jbGFpbSAoZ3J1Yl91aW50NjRfdCBhZGRyLCBncnViX3VpbnQ2NF90IGxlbiwgZ3J1
Yl9tZW1vcnlfdHlwZV90IHR5cGUsCiAgICAgICBpZiAocmNyLT5pbml0X3JlZ2lvbikKICAgICAg
ICAgICBncnViX21tX2luaXRfcmVnaW9uICgodm9pZCAqKSAoZ3J1Yl9hZGRyX3QpIGFkZHIsIGxl
bik7CiAgICAgICByY3ItPnRvdGFsIC09IGxlbjsKKworICAgICAgcmNyLT5hZGRyID0gYWRkcjsK
ICAgICB9CiAKICAgKihncnViX3VpbnQzMl90ICopIGRhdGEgPSByY3ItPnRvdGFsOwpkaWZmIC0t
Z2l0IGEvaW5jbHVkZS9ncnViL2llZWUxMjc1L2FsbG9jLmggYi9pbmNsdWRlL2dydWIvaWVlZTEy
NzUvYWxsb2MuaAppbmRleCA1MjNmNTFmYzYuLmYzMDY1ZmYzMSAxMDA2NDQKLS0tIGEvaW5jbHVk
ZS9ncnViL2llZWUxMjc1L2FsbG9jLmgKKysrIGIvaW5jbHVkZS9ncnViL2llZWUxMjc1L2FsbG9j
LmgKQEAgLTI5LDYgKzI5LDcgQEAgc3RydWN0IHJlZ2lvbnNfY2xhaW1fcmVxdWVzdCB7CiAgIHVu
c2lnbmVkIGludCBmbGFnczsgICAgIC8qIEdSVUJfTU1fQUREX1JFR0lPTl8oTk9ORXxDT05TRUNV
VElWRSkgKi8KICAgZ3J1Yl91aW50MzJfdCB0b3RhbDsgICAgLyogbnVtYmVyIG9mIHJlcXVlc3Rl
ZCBieXRlcyAqLwogICBib29sIGluaXRfcmVnaW9uOyAgICAgICAvKiB3aGV0aGVyIHRvIGFkZCBt
ZW1vcnkgdG8gdGhlIGhlYXAgdXNpbmcgZ3J1Yl9tbV9pbml0X3JlZ2lvbigpICovCisgIGdydWJf
dWludDY0X3QgYWRkcjsgICAgIC8qIHJlc3VsdCBhZGRyZXNzICovCiB9OwogCiAjZW5kaWYgLyog
R1JVQl9JRUVFMTI3NV9BTExPQ19IRUFERVIgKi8KLS0gCjIuNDIuMAoKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
