Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 45C15CCD1BF
	for <grub-devel@archiver.kernel.org>; Tue, 28 Oct 2025 16:34:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vDmeB-00082H-IH; Tue, 28 Oct 2025 12:34:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vDme2-00080j-Fn
 for grub-devel@gnu.org; Tue, 28 Oct 2025 12:34:02 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vDmdu-0003Tb-V9
 for grub-devel@gnu.org; Tue, 28 Oct 2025 12:34:02 -0400
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 59SE35hj026955;
 Tue, 28 Oct 2025 16:33:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=48LFXy2xGtFwINykn
 GxbZvtudeMDknDd/Y7rnDwRe2E=; b=NGh0ykAsbzifbxALSIo6xpX4tQ8gvrYn4
 FTLWL29WIKfAuJ56no4TR1GNzPEtcFSELdeUd0c0wRFN8jYhbWOPmGYazO8Oja+b
 vwb+O0HnR3hTT6STjOmtglSju0ZaUs8Lz5rQC48XIE8c/ACYD1IQxoW8giIOi+J7
 F/mvNyYpu37HE7wGcz6XLaATcI9nGGzn7Ov3aeYffEhDcu4fNRVqisic4Mgz9JSA
 Je12rNJJWjZSnbWBdfJsCVstFPqwgcl71N9DOxJb3APqbS/99Kutvj8p+3FxL/dd
 3Z80n30SbvW7Rf98XmlPIWYabi8PIuiUpwfF6pw09XbmM+PleB8UQ==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4a0p995hwr-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 28 Oct 2025 16:33:49 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 59SFDZ6F030114;
 Tue, 28 Oct 2025 16:33:48 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4a19vmky0w-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 28 Oct 2025 16:33:48 +0000
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com
 [10.20.54.102])
 by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 59SGXiL858196360
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 28 Oct 2025 16:33:44 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id B3BE72004B;
 Tue, 28 Oct 2025 16:33:44 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A093320040;
 Tue, 28 Oct 2025 16:33:43 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.43.4.5])
 by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 28 Oct 2025 16:33:43 +0000 (GMT)
From: Avnish Chouhan <avnish@linux.ibm.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, Avnish Chouhan <avnish@linux.ibm.com>
Subject: [PATCH 3/4] Adding a grub_malloc failure check in mmap.c
Date: Tue, 28 Oct 2025 22:02:01 +0530
Message-ID: <20251028163202.63905-4-avnish@linux.ibm.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <20251028163202.63905-1-avnish@linux.ibm.com>
References: <20251028163202.63905-1-avnish@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=JqL8bc4C c=1 sm=1 tr=0 ts=6900f06d cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=x6icFKpwvdMA:10 a=VkNPw1HP01LnGYTKEx00:22 a=VnNF1IyMAAAA:8
 a=LozZnYqUVV36RYC1RLsA:9
X-Proofpoint-GUID: WsZluw1BlegXm89twuB4W_w5TQFvElB2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMDI1MDAxOSBTYWx0ZWRfXwf0MZDvR2Ulj
 pNb1hJVHspDkuZS6a6Wvn6JX/biRNVmcQ9zD4T1YnC1YznS/KGWNwJSoqOn0KB9SCcmAHL1uayg
 lZON9JuynAKZjZCqWTuoFOLssG9a/LA6mx5JRYXIy4P39LwbP4LOaWowlcwowElkl6rXH4hylaG
 aoRbulsVNs8PO8C7HkeBskc3gGD3HUoFArzIxuHTfJ1A7V0GGGzFggQG7Qilbavkr4hFFawUs/K
 I8ZqtQm0ljhyHLWuq5fOTs16jW8SkRQL/qkPBF9Jir3ZI2RuvytgpJrgRxYBVCjC6774O7CP3cj
 ShPJ0FuRp0yBK61ihguRvYqgluky9gGKvRObpcjWe7zmDUxUZIj2nQ/SdipVTxAMn1ITqB8myar
 oeV9B1oIvO+G1kurdidFC96Go+xMkQ==
X-Proofpoint-ORIG-GUID: WsZluw1BlegXm89twuB4W_w5TQFvElB2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-28_06,2025-10-22_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 clxscore=1015 lowpriorityscore=0 malwarescore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2510020000 definitions=main-2510250019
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

QWRkaW5nIGEgZmFpbHVyZSBjaGVjayBhZnRlciBjYWxsaW5nIGdydWJfbWFsbG9jKCkgYXMgaXQg
Y2FuIGxlYWQgdG8KdW5kZWZpbmVkIGJlaGF2aW9yLiBJZiB0aGUgYWxsb2NhdGlvbiBmYWlscyBh
bmQgcmV0dXJucyBOVUxMLCBzdWJzZXF1ZW50CmRlcmVmZXJlbmNpbmcgb3Igd3JpdGluZyB0byB0
aGUgcG9pbnRlciB3aWxsIGxpa2VseSByZXN1bHQgaW4gYSBydW50aW1lCmVycm9yIHN1Y2ggYXMg
YSBzZWdtZW50YXRpb24gZmF1bHQuCgpTaWduZWQtb2ZmLWJ5OiBBdm5pc2ggQ2hvdWhhbiA8YXZu
aXNoQGxpbnV4LmlibS5jb20+Ci0tLQogZ3J1Yi1jb3JlL21tYXAvbW1hcC5jIHwgMyArKysKIDEg
ZmlsZSBjaGFuZ2VkLCAzIGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvbW1h
cC9tbWFwLmMgYi9ncnViLWNvcmUvbW1hcC9tbWFwLmMKaW5kZXggYzhjODMxMi4uOGYwM2I3NyAx
MDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL21tYXAvbW1hcC5jCisrKyBiL2dydWItY29yZS9tbWFwL21t
YXAuYwpAQCAtMjQyLDYgKzI0Miw5IEBAIGdydWJfbW1hcF9pdGVyYXRlIChncnViX21lbW9yeV9o
b29rX3QgaG9vaywgdm9pZCAqaG9va19kYXRhKQogCSAgZWxzZQogCSAgICB7CiAJICAgICAgc3Ry
dWN0IG1tX2xpc3QgKm4gPSBncnViX21hbGxvYyAoc2l6ZW9mICgqbikpOworICAgICAgICAgICAg
ICBpZiAobiA9PSBOVUxMKQorICAgICAgICAgICAgICAgIHJldHVybiBncnViX2Vycm5vOworCiAJ
ICAgICAgbi0+dmFsID0gY3R4LnNjYW5saW5lX2V2ZW50c1tpXS5tZW10eXBlOwogCSAgICAgIG4t
PnByZXNlbnQgPSAxOwogCSAgICAgIG4tPm5leHQgPSBwcmVzZW50W2N0eC5zY2FubGluZV9ldmVu
dHNbaV0ucHJpb3JpdHldLm5leHQ7Ci0tIAoyLjQ3LjEKCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
