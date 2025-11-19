Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 47853CF3186
	for <grub-devel@archiver.kernel.org>; Wed, 19 Nov 2025 10:00:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vLeyx-0002It-1H; Wed, 19 Nov 2025 05:00:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vLeyr-0002IA-4J
 for grub-devel@gnu.org; Wed, 19 Nov 2025 05:00:07 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vLeyi-0006RA-OW
 for grub-devel@gnu.org; Wed, 19 Nov 2025 05:00:00 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5AJ6enWq006664
 for <grub-devel@gnu.org>; Wed, 19 Nov 2025 09:59:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=ZHvV6yV3WW1LoaNb6TJmBbiE66TVnJ47yQbgpyNFp
 IQ=; b=BNMjbb+bb6pIBRLCbmV+qUcgn+2FsLJidS8ucaxrJzyMwdPXLd0o8JVM3
 ZHAb3RGZec83KcbCb+82j+cZDhdSzAcyDaoih79+74BOuVHtKHp8kuV31bwm7ONC
 DnT1k2pJDvB9qxeo3W5AVV1pd89LcR8C3fVVMP+f4kLnafAltmKGhLusMXrKgM69
 U8otE4jEeAgmRjx1bHsZsvSJ/BT6X7/jE+5Ytdp739gQCq4lhsJLogsvsV/vffgO
 TilWJd7ENZ5XqZJAwdtzJgLQBAlNGRcdTHDavGmAiNabGb+GUw3qkY5WlMxOhBTA
 nPAUfEmmEO6+2hh3CDdgHXDCRxqdw==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4aejjtxxyt-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Wed, 19 Nov 2025 09:59:52 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5AJ90gne017318
 for <grub-devel@gnu.org>; Wed, 19 Nov 2025 09:59:51 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4af6j1qpby-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Wed, 19 Nov 2025 09:59:51 +0000
Received: from smtpav04.fra02v.mail.ibm.com (smtpav04.fra02v.mail.ibm.com
 [10.20.54.103])
 by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5AJ9xlWm28377848
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 19 Nov 2025 09:59:48 GMT
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id C76B020040;
 Wed, 19 Nov 2025 09:59:47 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 9ACDC2004B;
 Wed, 19 Nov 2025 09:59:46 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.39.26.40])
 by smtpav04.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 19 Nov 2025 09:59:46 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>, ssrish@linux.ibm.com,
 sridharm@linux.ibm.com, stefanb@linux.ibm.com
Subject: [PATCH v1] linux/ofpath: Add missing strdup failure checks
Date: Wed, 19 Nov 2025 15:29:43 +0530
Message-ID: <20251119095943.6428-1-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.50.1
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: jA14TTNw0EdlK726ppbEFXYXbJTglLuW
X-Proofpoint-ORIG-GUID: jA14TTNw0EdlK726ppbEFXYXbJTglLuW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTE1MDAzMiBTYWx0ZWRfX01mbWy03GCYj
 j0sX9Lbdd2YrYAarcPvbLnUOFeLbmnFXXpP9OmQQR5B9th+2x5d2jIQb2CalTSl23QcOBGGGYVt
 43bfde6JT/rCIgvwcwTvKgGQVWZ5FIKvjp1gnzcIgJ+3eD4ZDb9pfhiQOKy/56IHFo2gUKUbO29
 OT/FnC8lYVNZ34Xz+w91QWgNRb9p2+daI0CVxM6LzYg1QwUSBcYB9VvYLZSuRo3G2BrtKVIZcB4
 VpuSfLnsZ+xDZdOY6FATfP9LZN4ondSUjsKy026BRcg2UibnSsoyWO3kHbHA/3HhJjFDHv4jygS
 mGiWpcDava9u3KPs0ZgzGSGg8LIT9y5hTLoXx04XSRkOSFttuKhACWpcrZWn4I6dwvftGobbagA
 WDqyAHhcUnVg/6I41T2XKYC5AHAfRw==
X-Authority-Analysis: v=2.4 cv=SvOdKfO0 c=1 sm=1 tr=0 ts=691d9518 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=6UeiqGixMTsA:10 a=VkNPw1HP01LnGYTKEx00:22 a=VnNF1IyMAAAA:8
 a=sD6dpW1hyriX2hRyS4oA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-19_02,2025-11-18_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 spamscore=0 clxscore=1015
 suspectscore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2510240000
 definitions=main-2511150032
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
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

U2VnbWVudGF0aW9uIGZhdWx0cyBvciB1bmRlZmluZWQgYmVoYXZpb3VyIG1heSByZXN1bHQgZnJv
bSBhIG51bGwgcG9pbnRlcgpkZXJlZmVyZW5jZSBpbiBzdHJpcF90cmFpbGluZ19kaWdpdHMgYW5k
IGdydWJfdXRpbF9kZXZuYW1lX3RvX29mcGF0aCBpZgpzdHJkdXAoKSBmYWlscy4gVGhlcmVmb3Jl
LCBJIGFkZGVkIGEgTlVMTCBjaGVjayB0byBmaXggdGhpcy4KClNpZ25lZC1vZmYtYnk6IFN1ZGhh
a2FyIEt1cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4KUmV2aWV3ZWQtYnk6IFNyaXNo
IFNyaW5pdmFzYW4gPHNzcmlzaEBsaW51eC5pYm0uY29tPgotLS0KIGdydWItY29yZS9vc2RlcC9s
aW51eC9vZnBhdGguYyB8IDE0ICsrKysrKysrKysrKy0tCiAxIGZpbGUgY2hhbmdlZCwgMTIgaW5z
ZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvb3NkZXAv
bGludXgvb2ZwYXRoLmMgYi9ncnViLWNvcmUvb3NkZXAvbGludXgvb2ZwYXRoLmMKaW5kZXggYTYx
NTNkMzU5Li5hMzc0N2IyNDggMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9vc2RlcC9saW51eC9vZnBh
dGguYworKysgYi9ncnViLWNvcmUvb3NkZXAvbGludXgvb2ZwYXRoLmMKQEAgLTY5NSw2ICs2OTUs
OSBAQCBzdHJpcF90cmFpbGluZ19kaWdpdHMgKGNvbnN0IGNoYXIgKnApCiAgIGNoYXIgKm5ldywg
KmVuZDsKIAogICBuZXcgPSBzdHJkdXAgKHApOworICBpZiAobmV3ID09IE5VTEwpCisgICAgcmV0
dXJuIE5VTEw7CisKICAgZW5kID0gbmV3ICsgc3RybGVuKG5ldykgLSAxOwogICB3aGlsZSAoZW5k
ID49IG5ldykKICAgICB7CkBAIC03MDksMTMgKzcxMiwxOCBAQCBzdHJpcF90cmFpbGluZ19kaWdp
dHMgKGNvbnN0IGNoYXIgKnApCiBjaGFyICoKIGdydWJfdXRpbF9kZXZuYW1lX3RvX29mcGF0aCAo
Y29uc3QgY2hhciAqc3lzX2Rldm5hbWUpCiB7Ci0gIGNoYXIgKm5hbWVfYnVmLCAqZGV2aWNlLCAq
ZGV2bm9kZSwgKmRldmljZW5vZGUsICpvZnBhdGg7CisgIGNoYXIgKm5hbWVfYnVmLCAqZGV2aWNl
LCAqZGV2bm9kZSwgKmRldmljZW5vZGUsICpvZnBhdGggPSBOVUxMOwogCiAgIG5hbWVfYnVmID0g
eHJlYWxwYXRoIChzeXNfZGV2bmFtZSk7CiAKICAgZGV2aWNlID0gZ2V0X2Jhc2VuYW1lIChuYW1l
X2J1Zik7CiAgIGRldm5vZGUgPSBzdHJpcF90cmFpbGluZ19kaWdpdHMgKG5hbWVfYnVmKTsKKyAg
aWYgKGRldm5vZGUgPT0gTlVMTCkKKyAgICBnb3RvIGRldm5vZGVfZmFpbAorCiAgIGRldmljZW5v
ZGUgPSBzdHJpcF90cmFpbGluZ19kaWdpdHMgKGRldmljZSk7CisgIGlmIChkZXZpY2Vub2RlID09
IE5VTEwpCisgICAgZ290byBkZXZpY2Vub2RlX2ZhaWw7CiAKICAgaWYgKGRldmljZVswXSA9PSAn
aCcgJiYgZGV2aWNlWzFdID09ICdkJykKICAgICBvZnBhdGggPSBvZl9wYXRoX29mX2lkZShuYW1l
X2J1ZiwgZGV2aWNlLCBkZXZub2RlLCBkZXZpY2Vub2RlKTsKQEAgLTc0MSw4ICs3NDksMTAgQEAg
Z3J1Yl91dGlsX2Rldm5hbWVfdG9fb2ZwYXRoIChjb25zdCBjaGFyICpzeXNfZGV2bmFtZSkKICAg
ICAgIG9mcGF0aCA9IE5VTEw7CiAgICAgfQogCi0gIGZyZWUgKGRldm5vZGUpOwogICBmcmVlIChk
ZXZpY2Vub2RlKTsKKyBkZXZpY2Vub2RlX2ZhaWw6CisgIGZyZWUgKGRldm5vZGUpOworIGRldm5v
ZGVfZmFpbDoKICAgZnJlZSAobmFtZV9idWYpOwogCiAgIHJldHVybiBvZnBhdGg7Ci0tIAoyLjUw
LjEgKEFwcGxlIEdpdC0xNTUpCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0
dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
