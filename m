Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D2AE2C4332F
	for <grub-devel@archiver.kernel.org>; Tue, 31 Oct 2023 17:56:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qxsxv-0008D8-OY; Tue, 31 Oct 2023 13:55:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1qxsxt-0008CS-0B
 for grub-devel@gnu.org; Tue, 31 Oct 2023 13:55:45 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1qxsxr-0002xX-GO
 for grub-devel@gnu.org; Tue, 31 Oct 2023 13:55:44 -0400
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 39VHe15w017480; Tue, 31 Oct 2023 17:55:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : in-reply-to : references : mime-version :
 content-transfer-encoding; s=pp1;
 bh=DSAe4d1mGeNN8CIVnDaNiduYuiHNTBzxSI6R61LfFL0=;
 b=h82ReMlRLfSGznayW9FP+ND61jbGy9JjS/FGG4L4hGkHDueZ5DU11/1HZtc13mELv9Gj
 s80MdQoASnpQxmOsOMOIQEP0PtdWmya+fhIqabx/NZ1ogqPkgsWdmwVIXUofBUbKjESb
 /xbCRSdP6w+E+dAX1eulEN/qLo7P9LLvSF+b+wAhdY5mLSnP3I9zGqN6amErpYnpHSh2
 wmrPPQPLs8PoxU+GC1hA4vO+moLmJN5qnNo0dsLGEDFFtWN9lDhCAuBxUFPLLhv2ORNL
 sOMyl6SpKxHIf5ivmNL1g+R63MBNId71KkC0ucO7ot2WPjrNshTPkVUUul32jQ62l/g8 NQ== 
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3u35rfhd25-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 31 Oct 2023 17:55:42 +0000
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 39VH0sAi031391; Tue, 31 Oct 2023 17:50:41 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 3u1fb21uc2-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 31 Oct 2023 17:50:41 +0000
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com
 [10.241.53.103])
 by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 39VHoeqp19792454
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 31 Oct 2023 17:50:40 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 50E3858064;
 Tue, 31 Oct 2023 17:50:40 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 00A7458052;
 Tue, 31 Oct 2023 17:50:40 +0000 (GMT)
Received: from sbct-2.pok.ibm.com?044watson.ibm.com (unknown [9.47.158.152])
 by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 31 Oct 2023 17:50:39 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, Stefan Berger <stefanb@linux.ibm.com>,
 Eric Snowberg <eric.snowberg@oracle.com>
Subject: [PATCH 9/9] kern/ieee1275/ieee1275.c: debug: Display successful
 memory claims
Date: Tue, 31 Oct 2023 13:50:31 -0400
Message-ID: <20231031175031.370824-10-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.41.0
In-Reply-To: <20231031175031.370824-1-stefanb@linux.ibm.com>
References: <20231031175031.370824-1-stefanb@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: ZgO7f6QjgshbVf2dinrkEA-dotEY0PO-
X-Proofpoint-GUID: ZgO7f6QjgshbVf2dinrkEA-dotEY0PO-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-10-31_04,2023-10-31_03,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 lowpriorityscore=0
 mlxlogscore=999 mlxscore=0 impostorscore=0 clxscore=1011 spamscore=0
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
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

RGlzcGxheSBzdWNjZXNzZnVsIG1lbW9yeSBjbGFpbXMgd2l0aCBleGFjdCBhZGRyZXNzIGFuZCBy
b3VuZGVkLWRvd24KTWlCIGxvY2F0aW9uIGFuZCByb3VuZGVkLXVwIHNpemUgaW4gTWlCLgoKU2ln
bmVkLW9mZi1ieTogU3RlZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgpDYzogRXJp
YyBTbm93YmVyZyA8ZXJpYy5zbm93YmVyZ0BvcmFjbGUuY29tPgotLS0KIGdydWItY29yZS9rZXJu
L2llZWUxMjc1L2llZWUxMjc1LmMgfCAyICsrCiAxIGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRpb25z
KCspCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaWVlZTEyNzUuYyBiL2dy
dWItY29yZS9rZXJuL2llZWUxMjc1L2llZWUxMjc1LmMKaW5kZXggZGI4NzBkYjQ3Li5mZWYzY2Nm
MWEgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9rZXJuL2llZWUxMjc1L2llZWUxMjc1LmMKKysrIGIv
Z3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaWVlZTEyNzUuYwpAQCAtNTkwLDYgKzU5MCw4IEBAIGdy
dWJfaWVlZTEyNzVfY2xhaW0gKGdydWJfYWRkcl90IGFkZHIsIGdydWJfc2l6ZV90IHNpemUsIHVu
c2lnbmVkIGludCBhbGlnbiwKICAgICAqcmVzdWx0ID0gYXJncy5iYXNlOwogICBpZiAoYXJncy5i
YXNlID09IElFRUUxMjc1X0NFTExfSU5WQUxJRCkKICAgICByZXR1cm4gLTE7CisgIGdydWJfZHBy
aW50ZiAoIm1tYXAiLCAiQ0xBSU1FRDogMHgleCAoJWQgTWlCKSAgc2l6ZTogJWQgTWlCXG4iLAor
CQlhcmdzLmJhc2UsIGFyZ3MuYmFzZSA+PiAyMCwgQUxJR05fVVAoc2l6ZSwgMSA8PCAyMCkgPj4g
MjApOwogICByZXR1cm4gMDsKIH0KIAotLSAKMi4yNS4xCgoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1k
ZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwK
