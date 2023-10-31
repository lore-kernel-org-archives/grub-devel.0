Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 50204C4332F
	for <grub-devel@archiver.kernel.org>; Tue, 31 Oct 2023 17:56:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qxsxx-0008DL-2g; Tue, 31 Oct 2023 13:55:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1qxsxv-0008Cm-Gb
 for grub-devel@gnu.org; Tue, 31 Oct 2023 13:55:47 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1qxsxt-0002xw-Vg
 for grub-devel@gnu.org; Tue, 31 Oct 2023 13:55:47 -0400
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 39VHedfg015245; Tue, 31 Oct 2023 17:55:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : in-reply-to : references : mime-version :
 content-transfer-encoding; s=pp1;
 bh=jjZv6llDlqL81bA2V3w3j7SEbW9ucBQSKukPfbKHERM=;
 b=i5p1+wEaIgcd91R3bDA8XGbnnkivJQoO/LMKufoSeKJ6MMLE+IVI1IGJtZ35WPmvUA57
 61YxDZf3nMO4N846zXd4E6Aw/aT2pruqb9/ZT5OuOqBFbEsEvpHfqM0A7FgNEksZ8H7w
 YH2nl1fjaekwtVxa4WPTUX849wZ0jcRcFfSkQpEBPdRdD4AN2X+m9si661D45flFnSnw
 9rM7TwxYtTnqKlSw/xO6acbsW1cZRRbBu3StCCTKn3xVE3DXtU8xRZobH1DUilhHFMSg
 bCtMKSXb2GOrF5xESWfnnWOIoWaCQgrypALs3vYbjVbRYx5RH12szDeAvymT7oPMq0PJ gw== 
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3u366j8n29-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 31 Oct 2023 17:55:42 +0000
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 39VHE4D8000725; Tue, 31 Oct 2023 17:50:41 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 3u1cmt2np9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 31 Oct 2023 17:50:41 +0000
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com
 [10.241.53.103])
 by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 39VHobAr7471864
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 31 Oct 2023 17:50:37 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 2D30558062;
 Tue, 31 Oct 2023 17:50:37 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A805558052;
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
Subject: [PATCH 3/9] kern/ieee1275/init: ppc64: Return allocated address and
 len using context
Date: Tue, 31 Oct 2023 13:50:25 -0400
Message-ID: <20231031175031.370824-4-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.41.0
In-Reply-To: <20231031175031.370824-1-stefanb@linux.ibm.com>
References: <20231031175031.370824-1-stefanb@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: zKK6NQJqXIBBHAQZHoEllVDjyc2wwVqM
X-Proofpoint-GUID: zKK6NQJqXIBBHAQZHoEllVDjyc2wwVqM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-10-31_04,2023-10-31_03,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0
 priorityscore=1501 phishscore=0 bulkscore=0 clxscore=1011 spamscore=0
 mlxlogscore=999 impostorscore=0 mlxscore=0 adultscore=0 lowpriorityscore=0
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

UmV0dXJuIHRoZSBhbGxvY2F0ZWQgYWRkcmVzcyBhbmQgdGhlIGxlbmd0aCBvZiB0aGUgbWVtb3J5
IGJsb2NrIGluIHRoZQpyZXF1ZXN0IHN0cnVjdHVyZSBpZiBhIG1lbW9yeSBhbGxvY2F0aW9uIHdh
cyBhY3R1YWxseSBkb25lLiBMZWF2ZSB0aGUKYWRkcmVzcyB1bnRvdWNoZWQgb3RoZXJ3aXNlLiBU
aGlzIGVuYWJsZXMgYSBjYWxsZXIgd2hvIHdhbnRzIHRvIHVzZSB0aGUKYWxsb2NhdGVkIG1lbW9y
eSBkaXJlY3RseSAocmF0aGVyIHRoYW4gYWRkaW5nIHRoZSBtZW1vcnkgdG8gdGhlIGhlYXApIHRv
CnNlZSB3aGVyZSBtZW1vcnkgd2FzIGFsbG9jYXRlZC4gTm9uZSBvZiB0aGUgY3VycmVudCBjYWxs
ZXJzIG5lZWRzIHRoaXMKYnV0IHRoZSBjb252ZXJ0ZWQgaWVlZTEyNzUgbG9hZGVyIHdpbGwgbWFr
ZSB1c2Ugb2YgaXQuCgpTaWduZWQtb2ZmLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4
LmlibS5jb20+CkNjOiBIYXJpIEJhdGhpbmkgPGhiYXRoaW5pQGxpbnV4LmlibS5jb20+CkNjOiBQ
YXZpdGhyYSBQcmFrYXNoIDxwYXZyYW1wdUBpbi5pYm0uY29tPgpDYzogTWljaGFlbCBFbGxlcm1h
biA8bXBlQGVsbGVybWFuLmlkLmF1PgpDYzogQ2Fyb2x5biBTY2hlcnJlciA8Y3BzY2hlcnJAdXMu
aWJtLmNvbT4KQ2M6IE1haGVzaCBTYWxnYW9ua2FyIDxtYWhlc2hAbGludXguaWJtLmNvbT4KQ2M6
IFNvdXJhYmggSmFpbiA8c291cmFiaGphaW5AbGludXguaWJtLmNvbT4KLS0tCiBncnViLWNvcmUv
a2Vybi9pZWVlMTI3NS9pbml0LmMgICAgICAgIHwgMyArKysKIGluY2x1ZGUvZ3J1Yi9wb3dlcnBj
L2llZWUxMjc1L2FsbG9jLmggfCAyICsrCiAyIGZpbGVzIGNoYW5nZWQsIDUgaW5zZXJ0aW9ucygr
KQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQuYyBiL2dydWItY29y
ZS9rZXJuL2llZWUxMjc1L2luaXQuYwppbmRleCAyMTdmMjVmYWUuLmUwOWRiNDE5MiAxMDA2NDQK
LS0tIGEvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaW5pdC5jCisrKyBiL2dydWItY29yZS9rZXJu
L2llZWUxMjc1L2luaXQuYwpAQCAtNTE4LDYgKzUxOCw5IEBAIHJlZ2lvbnNfY2xhaW0gKGdydWJf
dWludDY0X3QgYWRkciwgZ3J1Yl91aW50NjRfdCBsZW4sIGdydWJfbWVtb3J5X3R5cGVfdCB0eXBl
LAogICAgICAgaWYgKHJjci0+aW5pdF9yZWdpb24pCiAgICAgICAgICAgZ3J1Yl9tbV9pbml0X3Jl
Z2lvbiAoKHZvaWQgKikgKGdydWJfYWRkcl90KSBhZGRyLCBsZW4pOwogICAgICAgcmNyLT50b3Rh
bCAtPSBsZW47CisKKyAgICAgIHJjci0+YWRkciA9IGFkZHI7CisgICAgICByY3ItPmxlbiA9IGxl
bjsKICAgICB9CiAKICAgKihncnViX3VpbnQzMl90ICopIGRhdGEgPSByY3ItPnRvdGFsOwpkaWZm
IC0tZ2l0IGEvaW5jbHVkZS9ncnViL3Bvd2VycGMvaWVlZTEyNzUvYWxsb2MuaCBiL2luY2x1ZGUv
Z3J1Yi9wb3dlcnBjL2llZWUxMjc1L2FsbG9jLmgKaW5kZXggNGJjMzYyZDM2Li5lZDBjNzZlMmQg
MTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi9wb3dlcnBjL2llZWUxMjc1L2FsbG9jLmgKKysrIGIv
aW5jbHVkZS9ncnViL3Bvd2VycGMvaWVlZTEyNzUvYWxsb2MuaApAQCAtOSw2ICs5LDggQEAgc3Ry
dWN0IHJlZ2lvbnNfY2xhaW1fcmVxdWVzdCB7CiAgIHVuc2lnbmVkIGludCBmbGFnczsgICAgIC8q
IEdSVUJfTU1fQUREX1JFR0lPTl8oTk9ORXxDT05TRUNVVElWRSkgKi8KICAgZ3J1Yl91aW50MzJf
dCB0b3RhbDsgICAgLyogbnVtYmVyIG9mIHJlcXVlc3RlZCBieXRlcyAqLwogICBib29sIGluaXRf
cmVnaW9uOyAgICAgICAvKiB3aGV0aGVyIHRvIGFkZCBtZW1vcnkgdG8gdGhlIGhlYXAgdXNpbmcg
Z3J1Yl9tbV9pbml0X3JlZ2lvbigpICovCisgIGdydWJfdWludDY0X3QgYWRkcjsgICAgIC8qIHJl
c3VsdCBhZGRyZXNzICovCisgIGdydWJfdWludDY0X3QgbGVuOyAgICAgIC8qIG51bWJlciBvZiBi
eXRlcyBhbGxvY2F0ZWQgKi8KIH07CiAKICNlbmRpZiAvKiBHUlVCX1BPV0VSUENfSUVFRTEyNzVf
QUxMT0NfSEVBREVSICovCi0tIAoyLjI1LjEKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdu
dS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
