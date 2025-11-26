Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C5AD0D1037F
	for <grub-devel@archiver.kernel.org>; Wed, 26 Nov 2025 06:51:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vO9NU-0002Pf-RM; Wed, 26 Nov 2025 01:51:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vO9NR-0002Lw-QE
 for grub-devel@gnu.org; Wed, 26 Nov 2025 01:51:45 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vO9NQ-00006a-4O
 for grub-devel@gnu.org; Wed, 26 Nov 2025 01:51:45 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5APKk5O8011986;
 Wed, 26 Nov 2025 06:51:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=4bqsjfmja8PGPWXL2RMHL/Cd1J4zhlOdz2fVBHOfO
 zk=; b=Q//fo/5XiPCK/Rp8N3Yr6dYWf+Pzjh1pwQGx8Bzt2MJ0tWpGlKltJi2J3
 yaZ+KRW+haywTOL7fA7EVq9n3nv9jqTkwhBDJ0G7z6NJTAuTMjpxIQz6OBilJ9Fp
 PLgX+1V28pKTyc545Pjit1nX+c1EtILTqEI7Z1KH3ho984TdEhYWReXc2ZSPKs0x
 R34aruZIGbshsiSP0VXaW7RBeDKcsFATuIeJ9rtAIjdiJiE9P3Aa9ECfrfZisTUe
 FAU5llmQMhPjCafmyi4zj/0Ht4XQOkGnugzSAtAUteh0z3iV3ETdhJ7bLXoVB27c
 YnC93J8jbtvcBF1wWfLzKx36ZiPYw==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4ak4uva8ft-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 26 Nov 2025 06:51:28 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5AQ5gXNq016441;
 Wed, 26 Nov 2025 06:51:27 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4aks0k8gmn-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 26 Nov 2025 06:51:27 +0000
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com
 [10.20.54.102])
 by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5AQ6pNig44695822
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 26 Nov 2025 06:51:23 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 9446120043;
 Wed, 26 Nov 2025 06:51:23 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id C1C9B20040;
 Wed, 26 Nov 2025 06:51:22 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.109.249.180])
 by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 26 Nov 2025 06:51:22 +0000 (GMT)
From: Avnish Chouhan <avnish@linux.ibm.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, Avnish Chouhan <avnish@linux.ibm.com>
Subject: [PATCH] efiemu/loadcore: Add grub_calloc failure check
Date: Wed, 26 Nov 2025 12:21:02 +0530
Message-ID: <20251126065102.47479-1-avnish@linux.ibm.com>
X-Mailer: git-send-email 2.52.0
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTIyMDAyMSBTYWx0ZWRfX1oOrdGgEzHSw
 SvKr6WybIw/2PPN4g+lW7SDg3Y0MBBTiLJ/bZYklKaH4PDq0bYa52j64ucuBZ4RHiGedBPS1z8k
 ouDV85MBKmJnymea9IlZlj/MUUWvO33ISZFU2CH/Gdr2svvPDViZCfMDw92JEJcYa03HqaxCGHa
 ozmmRdtsnXKAdAaLGgeWX41wi4v24+GP54uWIyH4tWQk8uB7eHzY5tV3mnqaL66gY+vNcOzTGso
 Ifd4fCpigIA+3hgkY1XgL1BxvbEgkOKiOfq2ufh/uIN+dekd/Ecc4bDqlJObbXr4L3PrGuSDmfn
 slS1EID5A4+hej4H6jwTsglvZiHB+j8+3meFTqaLhEsHV47zcs4A1GOFJrVHnMlvArmwO1vFFMx
 UxKYU5U/MwbSHl5HRZGgCOeLIvPrFg==
X-Authority-Analysis: v=2.4 cv=PLoCOPqC c=1 sm=1 tr=0 ts=6926a370 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=6UeiqGixMTsA:10 a=VkNPw1HP01LnGYTKEx00:22 a=VnNF1IyMAAAA:8
 a=kgNgU5rG45K0BO2CU0kA:9
X-Proofpoint-ORIG-GUID: nL1rMy2m1a9zcGpz9rgioRbwcK-jsEU2
X-Proofpoint-GUID: nL1rMy2m1a9zcGpz9rgioRbwcK-jsEU2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-25_02,2025-11-25_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 spamscore=0 adultscore=0 impostorscore=0
 priorityscore=1501 bulkscore=0 malwarescore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2510240000 definitions=main-2511220021
Received-SPF: pass client-ip=148.163.156.1; envelope-from=avnish@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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

QWRkaW5nIGEgZmFpbHVyZSBjaGVjayBpbiBncnViX2NhbGxvYygpLiBJZiBncnViX2NhbGxvYyBm
YWlscywKKGUuZy4sIGR1ZSB0byBtZW1vcnkgYWxsb2NhdGlvbiBmYWlsdXJlKSwgaXQgcmV0dXJu
cyBOVUxMLiAKVGhlbiwgdXNpbmcgZ3J1Yl9lZmllbXVfZWxmc3ltcyAod2hpY2ggd291bGQgYmUg
TlVMTCkKbGF0ZXIgd2lsbCByZXN1bHQgaW4gYSBudWxsIHBvaW50ZXIgZGVyZWZlcmVuY2UsCmFu
ZCBjYW4gY2F1c2UgYW4gdW5kZWZpbmVkIGJlaGF2aW9yLgoKU2lnbmVkLW9mZi1ieTogQXZuaXNo
IENob3VoYW4gPGF2bmlzaEBsaW51eC5pYm0uY29tPgotLS0KIGdydWItY29yZS9lZmllbXUvbG9h
ZGNvcmUuYyB8IDMgKysrCiAxIGZpbGUgY2hhbmdlZCwgMyBpbnNlcnRpb25zKCspCgpkaWZmIC0t
Z2l0IGEvZ3J1Yi1jb3JlL2VmaWVtdS9sb2FkY29yZS5jIGIvZ3J1Yi1jb3JlL2VmaWVtdS9sb2Fk
Y29yZS5jCmluZGV4IDJiOTI0NjIuLjVhNmQyNDQgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9lZmll
bXUvbG9hZGNvcmUuYworKysgYi9ncnViLWNvcmUvZWZpZW11L2xvYWRjb3JlLmMKQEAgLTIwMyw2
ICsyMDMsOSBAQCBncnViX2VmaWVtdV9jb3VudF9zeW1ib2xzIChjb25zdCBFbGZfRWhkciAqZSkK
ICAgZ3J1Yl9lZmllbXVfZWxmc3ltcyA9IChzdHJ1Y3QgZ3J1Yl9lZmllbXVfZWxmX3N5bSAqKQog
ICAgIGdydWJfY2FsbG9jIChncnViX2VmaWVtdV9uZWxmc3ltcywgc2l6ZW9mIChzdHJ1Y3QgZ3J1
Yl9lZmllbXVfZWxmX3N5bSkpOwogCisgIGlmIChncnViX2VmaWVtdV9lbGZzeW1zID09IE5VTEwp
CisgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX09VVF9PRl9NRU1PUlksIE5fKCJvdXQg
b2YgbWVtb3J5IikpOworCiAgIC8qIFJlbG9jYXRvcnMgKi8KICAgZm9yIChpID0gMCwgcyA9IChF
bGZfU2hkciAqKSAoKGNoYXIgKikgZSArIGUtPmVfc2hvZmYpOwogICAgICAgIGkgPCBlLT5lX3No
bnVtOwotLSAKMi40Ni4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
