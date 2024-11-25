Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 138B3D59D7E
	for <grub-devel@archiver.kernel.org>; Mon, 25 Nov 2024 22:42:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tFhmJ-0002xU-NN; Mon, 25 Nov 2024 17:41:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tFhmI-0002x2-0s
 for grub-devel@gnu.org; Mon, 25 Nov 2024 17:41:58 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tFhmF-0004j3-Dk
 for grub-devel@gnu.org; Mon, 25 Nov 2024 17:41:56 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 4APGwRB4008297;
 Mon, 25 Nov 2024 22:41:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=m5NDHJEwG7Ho4J2J3
 P8m3Wc+7ZyC9HF94hxGG/utEwg=; b=C29grqwkCGmKeBFda8KmxWO/uPha4X+sG
 zkSbCC9oNP2f06NCSYmaXsf3M+gnYsUiE+PyL3X5UOhc40/Sc9U9YTFKC27+mYgt
 AU4vjMztzLsuvYouwUWaabz7i8jVvXFgTLZ6dhLDGjPbqJAOsEwS9O/AHS2a8tLV
 2kzRgWaod7Gqhlvc3gBT0P92wpeIlF65tbRm5I1ZdZ1PoDnywMn6G3itYgMeH8F/
 muNPwKexVn8E2g0b0KWfgnHtffK1kAGGM6YsJMgh4rpW3H2L/HpX6PIwI44T1ciO
 InkUer4gKIUxKWqpVHS5KqTHPLLEEFu7vyXNJUl2rhs2VJH/pvY0A==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 43389cavu5-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 25 Nov 2024 22:41:53 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 4APFnlh2003199;
 Mon, 25 Nov 2024 22:41:52 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 433tcmb9vs-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 25 Nov 2024 22:41:52 +0000
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com
 [10.39.53.229])
 by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 4APMfpdf48955792
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 25 Nov 2024 22:41:51 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 89B255805B;
 Mon, 25 Nov 2024 22:41:51 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id E73965805C;
 Mon, 25 Nov 2024 22:41:50 +0000 (GMT)
Received: from sbct-3.pok.ibm.com (unknown [9.47.158.153])
 by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 25 Nov 2024 22:41:50 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, glin@suse.com, avnish@linux.ibm.com,
 Stefan Berger <stefanb@linux.ibm.com>
Subject: [PATCH v2 5/5] tpm2_key_protector: Enable build for powerpc_ieee1275
Date: Mon, 25 Nov 2024 17:41:42 -0500
Message-ID: <20241125224142.1531174-6-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.47.0
In-Reply-To: <20241125224142.1531174-1-stefanb@linux.ibm.com>
References: <20241125224142.1531174-1-stefanb@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: 56iYRUotKNMl35l4ZEsW5G2gO4Ot7-X-
X-Proofpoint-ORIG-GUID: 56iYRUotKNMl35l4ZEsW5G2gO4Ot7-X-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-15_01,2024-10-11_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 mlxscore=0 mlxlogscore=662
 adultscore=0 lowpriorityscore=0 impostorscore=0 spamscore=0 clxscore=1015
 suspectscore=0 bulkscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.19.0-2409260000
 definitions=main-2411250187
Received-SPF: pass client-ip=148.163.156.1; envelope-from=stefanb@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=-0.93, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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

U2lnbmVkLW9mZi1ieTogU3RlZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgotLS0K
IGdydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZiB8IDEgKwogMSBmaWxlIGNoYW5nZWQsIDEgaW5z
ZXJ0aW9uKCspCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmIGIvZ3J1
Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCmluZGV4IDhlY2VkZjk4Ni4uZjcwZTAyZTY5IDEwMDY0
NAotLS0gYS9ncnViLWNvcmUvTWFrZWZpbGUuY29yZS5kZWYKKysrIGIvZ3J1Yi1jb3JlL01ha2Vm
aWxlLmNvcmUuZGVmCkBAIC0yNTkxLDYgKzI1OTEsNyBAQCBtb2R1bGUgPSB7CiAgIC8qIFRoZSBw
bGFmb3JtIHN1cHBvcnQgb2YgdHBtMl9rZXlfcHJvdGVjdG9yIGRlcGVuZHMgb24gdGhlIHRjZzIg
aW1wbGVtZW50YXRpb24gaW4gdHNzMi4gKi8KICAgZW5hYmxlID0gZWZpOwogICBlbmFibGUgPSBl
bXU7CisgIGVuYWJsZSA9IHBvd2VycGNfaWVlZTEyNzU7CiAgIGNwcGZsYWdzID0gJy1JJChzcmNk
aXIpL2xpYi90c3MyIC1JJChzcmNkaXIpL2xpYi9saWJ0YXNuMS1ncnViJzsKIH07CiAKLS0gCjIu
MjUuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
