Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DB459D116F1
	for <grub-devel@archiver.kernel.org>; Mon,  1 Dec 2025 09:42:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vQ0Q0-0002RE-Qu; Mon, 01 Dec 2025 04:42:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vQ0Py-0002Pk-1b
 for grub-devel@gnu.org; Mon, 01 Dec 2025 04:42:02 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vQ0Pt-0008Dr-5S
 for grub-devel@gnu.org; Mon, 01 Dec 2025 04:41:59 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5AULPXrS010934;
 Mon, 1 Dec 2025 09:41:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=gfArY2lxkcY4NNsDHDEMU9bKphZB9ipJfB5y/huIs
 wk=; b=hM1AFWczfvVihz84KmblETklGEUS+mUjdezux61l9OSMIsa0gHEcqikGN
 Idu8G+myrl482Q7woD43gEZ1b9PF6Xs4oiL7wyUN74lpNWTMdenUnTeSfFXGcxl3
 0wCBMLK7KSRgIVcYsYMY8XyAXqUo2JMjm/LY6oNlUjNTJUhVZaX2xcoCBpytj7F1
 lYYE+z+zZUxHojgajHW6vvNOYaABRmHyz0YGvK5o0mx+QpuNwm5ZRhxC4exHR283
 Z2WIrVBI9sCQGVxzNYRKPmR7R07CvQASuNQfcQKdsf7YPuvRjzoOF2ugBSbkgQso
 4WalQ+pz2xW/j4mbyYqJyLmIZfKIg==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4aqrj9ea3j-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 01 Dec 2025 09:41:54 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5B18kdtQ019075;
 Mon, 1 Dec 2025 09:41:52 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4arbhxnmfs-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 01 Dec 2025 09:41:52 +0000
Received: from smtpav07.fra02v.mail.ibm.com (smtpav07.fra02v.mail.ibm.com
 [10.20.54.106])
 by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5B19fn3244958046
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 1 Dec 2025 09:41:49 GMT
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D8F6920043;
 Mon,  1 Dec 2025 09:41:48 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 1B5EA20040;
 Mon,  1 Dec 2025 09:41:48 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.109.249.180])
 by smtpav07.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Mon,  1 Dec 2025 09:41:47 +0000 (GMT)
From: Avnish Chouhan <avnish@linux.ibm.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, Avnish Chouhan <avnish@linux.ibm.com>
Subject: [PATCH] disk/ieee1275 : Add a fix for memory leaks in ofdisk
Date: Mon,  1 Dec 2025 15:11:23 +0530
Message-ID: <20251201094123.46464-1-avnish@linux.ibm.com>
X-Mailer: git-send-email 2.52.0
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: -cJDb8zQctVp5Flq3R7PrS7oTyZlghyG
X-Proofpoint-ORIG-GUID: -cJDb8zQctVp5Flq3R7PrS7oTyZlghyG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTI5MDAyMCBTYWx0ZWRfX5bQfZsKwMtLS
 VND57E7sFvQiIOOdU7VK1yqVD9YympyQ5B0YXH89BxSw1NlV+GP2FmTBFnAUR+3H91Y6R/zFKYj
 BtOFXuX1EjkOCZZ9mNQJKczdm80o6rbN2/Uri2ah62aPn18/QPEZuHhhODfL1vdxuoITpqyC4aN
 ixMXtK5aQAR8G8+/o3YISan9HEzwMw0fcPT+ueBa3UwkHc17YvVTsKC3Wys4I/VWkctHritorEN
 iZi4h+ceF1Sy6nHnPKlMCy9aYmyl9jmslhlO3a1hU57C/a3PqrsfjM1i+QkOWewvYqS+HaWtQBm
 b9rGAz9rlvcy2hwYz/qNM69GIQDLPoBWGSdBsi7ix69LdG5ioqqMQaSu4E90EGZGqx5JPgdheyO
 hEBe03tzv/uqtygxC3/3D5Z9zLOrWg==
X-Authority-Analysis: v=2.4 cv=dYGNHHXe c=1 sm=1 tr=0 ts=692d62e2 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=wP3pNCr1ah4A:10 a=VkNPw1HP01LnGYTKEx00:22 a=VnNF1IyMAAAA:8
 a=bW1L744rEcuGcNDeE3wA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-28_08,2025-11-27_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 suspectscore=0 clxscore=1015 adultscore=0
 lowpriorityscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2510240000
 definitions=main-2511290020
Received-SPF: pass client-ip=148.163.156.1; envelope-from=avnish@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

QWRkaW5nIGEgZml4IGZvciBtZW1vcnkgbGVha3MuIEluIGNhc2Ugb2Ygb3ZlcmZsb3cgY2hlY2sg
ZmFpbHMsIApub3QgZnJlZWluZyAncCcgYW5kICdwLT5ncnViX2RldnBhdGgnIHdpbGwgcmVzdWx0
IGluIG1lbW9yeSBsZWFrcy4KClNpZ25lZC1vZmYtYnk6IEF2bmlzaCBDaG91aGFuIDxhdm5pc2hA
bGludXguaWJtLmNvbT4KLS0tCiBncnViLWNvcmUvZGlzay9pZWVlMTI3NS9vZmRpc2suYyB8IDcg
KysrKystLQogMSBmaWxlIGNoYW5nZWQsIDUgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkK
CmRpZmYgLS1naXQgYS9ncnViLWNvcmUvZGlzay9pZWVlMTI3NS9vZmRpc2suYyBiL2dydWItY29y
ZS9kaXNrL2llZWUxMjc1L29mZGlzay5jCmluZGV4IGRiYzBmMWEuLjNhOTBhNzEgMTAwNjQ0Ci0t
LSBhL2dydWItY29yZS9kaXNrL2llZWUxMjc1L29mZGlzay5jCisrKyBiL2dydWItY29yZS9kaXNr
L2llZWUxMjc1L29mZGlzay5jCkBAIC05Myw2ICs5Myw3IEBAIG9mZGlza19oYXNoX2FkZF9yZWFs
IChjaGFyICpkZXZwYXRoKQogICAgICAgZ3J1Yl9hZGQgKHN6LCBzaXplb2YgKCJpZWVlMTI3NS8i
KSwgJnN6KSkKICAgICB7CiAgICAgICBncnViX2Vycm9yIChHUlVCX0VSUl9PVVRfT0ZfUkFOR0Us
IE5fKCJvdmVyZmxvdyBkZXRlY3RlZCB3aGlsZSBvYnRhaW5pbmcgc2l6ZSBvZiBkZXZpY2UgcGF0
aCIpKTsKKyAgICAgIGdydWJfZnJlZSAocCk7CiAgICAgICByZXR1cm4gTlVMTDsKICAgICB9CiAK
QEAgLTEwOCw4ICsxMDksMTAgQEAgb2ZkaXNrX2hhc2hfYWRkX3JlYWwgKGNoYXIgKmRldnBhdGgp
CiAgICAgewogICAgICAgaWYgKGdydWJfYWRkIChncnViX3N0cmxlbiAocC0+ZGV2cGF0aCksIDMs
ICZzeikpCiAJewotCSAgZ3J1Yl9lcnJvciAoR1JVQl9FUlJfT1VUX09GX1JBTkdFLCBOXygib3Zl
cmZsb3cgZGV0ZWN0ZWQgd2hpbGUgb2J0YWluaW5nIHNpemUgb2YgYW4gb3BlbiBwYXRoIikpOwot
CSAgcmV0dXJuIE5VTEw7CisgICAgICAgICAgZ3J1Yl9lcnJvciAoR1JVQl9FUlJfT1VUX09GX1JB
TkdFLCBOXygib3ZlcmZsb3cgZGV0ZWN0ZWQgd2hpbGUgb2J0YWluaW5nIHNpemUgb2YgYW4gb3Bl
biBwYXRoIikpOworICAgICAgICAgIGdydWJfZnJlZSAocC0+Z3J1Yl9kZXZwYXRoKTsKKyAgICAg
ICAgICBncnViX2ZyZWUgKHApOworICAgICAgICAgIHJldHVybiBOVUxMOwogCX0KIAogICAgICAg
cC0+b3Blbl9wYXRoID0gZ3J1Yl9tYWxsb2MgKHN6KTsKLS0gCjIuNTIuMAoKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCg==
