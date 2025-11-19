Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 65926CF3186
	for <grub-devel@archiver.kernel.org>; Wed, 19 Nov 2025 10:01:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vLezn-0002j4-5w; Wed, 19 Nov 2025 05:01:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vLezj-0002g1-IJ
 for grub-devel@gnu.org; Wed, 19 Nov 2025 05:01:00 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vLezi-0007Cb-3D
 for grub-devel@gnu.org; Wed, 19 Nov 2025 05:00:59 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5AJ7YgvX012449
 for <grub-devel@gnu.org>; Wed, 19 Nov 2025 10:00:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=JByFZP0iXQvgKaTgihb3tNoU2QXRjWXJZhV0ZFy2U
 3c=; b=aye2hCGc1/PzFTtvAy58FDGT61ibq6c2qkBIdxLY0G/guoYa/iQoUesMN
 3vJOiiliyqGz2LFEb9f+wrNaOJ8uHC0ndYOae7XXoAhRJGy8TlOdY2DLSutjnhT3
 gwz3s1GLphE4nbfylShmHzgkUdZ25bAwjhY/8Qiuyn7anDf3oQYO/PpNW83Knqwq
 l/qq+F8S+HjmGYRP9jrDbSWW9xiznY8GcyyEGzs98kAQyWTuVyFsYdNTKP1RAEDo
 XCGpIP7uMuwoPX831v1+urqz/yGAeMakT8XXqg1naFyiJhe8x/FOPaQaKpVlYydp
 5SM9pdaOdiMJPe9ck4vLUPrtJ2m+g==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4aejk9ypn0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Wed, 19 Nov 2025 10:00:55 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5AJ8tTBS006972
 for <grub-devel@gnu.org>; Wed, 19 Nov 2025 10:00:54 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4af62jfrg9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Wed, 19 Nov 2025 10:00:54 +0000
Received: from smtpav04.fra02v.mail.ibm.com (smtpav04.fra02v.mail.ibm.com
 [10.20.54.103])
 by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5AJA0pCb40173846
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 19 Nov 2025 10:00:51 GMT
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 063992005A;
 Wed, 19 Nov 2025 10:00:51 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id CD17F20040;
 Wed, 19 Nov 2025 10:00:49 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.39.26.40])
 by smtpav04.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 19 Nov 2025 10:00:49 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>, ssrish@linux.ibm.com,
 sridharm@linux.ibm.com, stefanb@linux.ibm.com
Subject: [PATCH v1] linux/ofpath: Add missing strdup failure checks
Date: Wed, 19 Nov 2025 15:30:47 +0530
Message-ID: <20251119100047.6573-1-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.50.1
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: j1XQWPvSDNpIJSHz1Ofxt-9c34mwntp5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTE1MDAzMiBTYWx0ZWRfX96RS7gekzHm1
 8uMKpCrbDwZ2jIXZfgfDu8D9biV9kMflqGs5mkaJw6ZJpcEaOY2USfG0IFKxWM4qMQDwU3SXxVH
 iXpvp5k71XD0y5VyAwPET/9nO8Z9rtyPkEen987J83oLLQ5tmUqhXqvM82Mvw9N2xargFczHntA
 pZvg9PM60sbBEECFHkBkbM17hlYvZILeBWE67uD1XtbjKmZGgfpDr5LJ0wnwOdpx1NFCBgR6tGN
 B/FPuPsUzVteqSZHiF6Qr7fBjT3O7ne9bS8Hpf/3qB7vNWGeVhly0s8E+X1iYBOJrxkZrrJh+63
 rOL2UOTskDJvxC0//ndrxWdPAnmshrVjcSl6b4yBJUVrf9Wwz2hj5Ph5O6YVdmtodloF3K3xMDy
 B6XdWlUUpB1OOsxgJ3s1zJirs6gk1w==
X-Proofpoint-ORIG-GUID: j1XQWPvSDNpIJSHz1Ofxt-9c34mwntp5
X-Authority-Analysis: v=2.4 cv=XtL3+FF9 c=1 sm=1 tr=0 ts=691d9557 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=6UeiqGixMTsA:10 a=VkNPw1HP01LnGYTKEx00:22 a=VnNF1IyMAAAA:8
 a=sD6dpW1hyriX2hRyS4oA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-19_02,2025-11-18_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2510240000 definitions=main-2511150032
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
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
aWYgKGRldm5vZGUgPT0gTlVMTCkKKyAgICBnb3RvIGRldm5vZGVfZmFpbDsKKwogICBkZXZpY2Vu
b2RlID0gc3RyaXBfdHJhaWxpbmdfZGlnaXRzIChkZXZpY2UpOworICBpZiAoZGV2aWNlbm9kZSA9
PSBOVUxMKQorICAgIGdvdG8gZGV2aWNlbm9kZV9mYWlsOwogCiAgIGlmIChkZXZpY2VbMF0gPT0g
J2gnICYmIGRldmljZVsxXSA9PSAnZCcpCiAgICAgb2ZwYXRoID0gb2ZfcGF0aF9vZl9pZGUobmFt
ZV9idWYsIGRldmljZSwgZGV2bm9kZSwgZGV2aWNlbm9kZSk7CkBAIC03NDEsOCArNzQ5LDEwIEBA
IGdydWJfdXRpbF9kZXZuYW1lX3RvX29mcGF0aCAoY29uc3QgY2hhciAqc3lzX2Rldm5hbWUpCiAg
ICAgICBvZnBhdGggPSBOVUxMOwogICAgIH0KIAotICBmcmVlIChkZXZub2RlKTsKICAgZnJlZSAo
ZGV2aWNlbm9kZSk7CisgZGV2aWNlbm9kZV9mYWlsOgorICBmcmVlIChkZXZub2RlKTsKKyBkZXZu
b2RlX2ZhaWw6CiAgIGZyZWUgKG5hbWVfYnVmKTsKIAogICByZXR1cm4gb2ZwYXRoOwotLSAKMi41
MC4xIChBcHBsZSBHaXQtMTU1KQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
