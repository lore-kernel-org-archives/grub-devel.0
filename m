Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AD912CED63B
	for <grub-devel@archiver.kernel.org>; Tue, 18 Nov 2025 14:26:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vLMeZ-0006BG-TS; Tue, 18 Nov 2025 09:25:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vLMeX-00068l-7D
 for grub-devel@gnu.org; Tue, 18 Nov 2025 09:25:53 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vLMeV-000747-MP
 for grub-devel@gnu.org; Tue, 18 Nov 2025 09:25:52 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5AI6oKW2001846
 for <grub-devel@gnu.org>; Tue, 18 Nov 2025 14:25:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=F5jILDMeb+lqsfpKlii8uVkOlVodjGEReS1jm3xKA
 lY=; b=riw2GLgPaoQOkKo3+ZvcRg0i0Gyyuzm+VPnhTsgzQkXflRCRvI82cYxTB
 7d6ugT2fEUACwKtZCSweACE5YtrYCxOy2ASTLLxIoaNTh18C4rCzlT0nF/lssRPY
 imeDgIKxbOUx6+7DtHMwZ2qF5XGcTd3u5CBFMHvwvDpLCTFPzu33VFJ4BUd9F3d2
 lf0gkJ61KRdPr6NUazdGIw5uFYFcBlN4rFflJ/hhoKmBQcyjgseMpvpnERh9nivB
 i/tPFzM5WPQu869bLiws4Hu0st2G06uyT3bIGzRlxxbI1SxTYExX8nkrmS0ffGkY
 IEZolxr1hTMgbRoGTGzr1TlCOdcbg==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4aejk9u6t6-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Tue, 18 Nov 2025 14:25:48 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5AIBc30U010448
 for <grub-devel@gnu.org>; Tue, 18 Nov 2025 14:25:47 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4af3us3mx5-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Tue, 18 Nov 2025 14:25:47 +0000
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5AIEPhQo14615010
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 18 Nov 2025 14:25:43 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id BAEFD2004D;
 Tue, 18 Nov 2025 14:25:43 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 967692004B;
 Tue, 18 Nov 2025 14:25:42 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.124.214.72])
 by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 18 Nov 2025 14:25:42 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>, ssrish@linux.ibm.com,
 sridharm@linux.ibm.com, stefanb@linux.ibm.com
Subject: [PATCH] linux/ofpath: Add missing strdup failure checks
Date: Tue, 18 Nov 2025 19:55:39 +0530
Message-ID: <20251118142539.38467-1-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.50.1
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: DxXyz1-GxJMK6XcAkKeNQPmZ5XmUp1Z4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTE1MDAzMiBTYWx0ZWRfX1xbKvC5uFgGa
 JJTKKIfcdBIblNGhzqL7a1hw4jYjnQpRuRcuqrddCcKS+7xZPUd71hUk68B3i4wPoSs6aytzoQd
 O9hTdev7eUfcTtlYg0BC95+KxG4MKfY5lmWtoSQIrVSvxp/8sHWoOg46uKCjvQEzI+QAg1V6bTx
 2WgNpHImEMtZclEckI6v6Xm9qfewv0c2QHutDSfAfQEYlaot5wCn/3TpFcgiAUA++UhgelbJOse
 LCb73KMLKnes8ednGRe1mjSfH7yLxejUBZhH14sFaZFotWt1qniWaqnXHi8LfClYDdTEXGsMCyt
 5dAY9r++JqH9edfUFL/Fpj61uoy+iXnmku6osNJ8XlM5z1ZVxagILNHOTgwgu0Jb9vNyYhxr2lR
 dKZJ5X2KeTqK0uXhX+qoMc/SjZnN6w==
X-Proofpoint-ORIG-GUID: DxXyz1-GxJMK6XcAkKeNQPmZ5XmUp1Z4
X-Authority-Analysis: v=2.4 cv=XtL3+FF9 c=1 sm=1 tr=0 ts=691c81ec cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=6UeiqGixMTsA:10 a=VkNPw1HP01LnGYTKEx00:22 a=VnNF1IyMAAAA:8
 a=l9An-Yv6D3W4L4JI7pQA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-18_01,2025-11-18_02,2025-10-01_01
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
a2FyIEt1cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4KLS0tCiBncnViLWNvcmUvb3Nk
ZXAvbGludXgvb2ZwYXRoLmMgfCAxMSArKysrKysrKysrKwogMSBmaWxlIGNoYW5nZWQsIDExIGlu
c2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvb3NkZXAvbGludXgvb2ZwYXRoLmMg
Yi9ncnViLWNvcmUvb3NkZXAvbGludXgvb2ZwYXRoLmMKaW5kZXggYTYxNTNkMzU5Li5hZGU1MjIw
ZGIgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9vc2RlcC9saW51eC9vZnBhdGguYworKysgYi9ncnVi
LWNvcmUvb3NkZXAvbGludXgvb2ZwYXRoLmMKQEAgLTY5NSw2ICs2OTUsOSBAQCBzdHJpcF90cmFp
bGluZ19kaWdpdHMgKGNvbnN0IGNoYXIgKnApCiAgIGNoYXIgKm5ldywgKmVuZDsKIAogICBuZXcg
PSBzdHJkdXAgKHApOworICBpZiAobmV3ID09IE5VTEwpCisgICAgcmV0dXJuIE5VTEw7CisKICAg
ZW5kID0gbmV3ICsgc3RybGVuKG5ldykgLSAxOwogICB3aGlsZSAoZW5kID49IG5ldykKICAgICB7
CkBAIC03MTUsNyArNzE4LDE1IEBAIGdydWJfdXRpbF9kZXZuYW1lX3RvX29mcGF0aCAoY29uc3Qg
Y2hhciAqc3lzX2Rldm5hbWUpCiAKICAgZGV2aWNlID0gZ2V0X2Jhc2VuYW1lIChuYW1lX2J1Zik7
CiAgIGRldm5vZGUgPSBzdHJpcF90cmFpbGluZ19kaWdpdHMgKG5hbWVfYnVmKTsKKyAgaWYgKGRl
dm5vZGUgPT0gTlVMTCkKKyAgICByZXR1cm4gTlVMTDsKKwogICBkZXZpY2Vub2RlID0gc3RyaXBf
dHJhaWxpbmdfZGlnaXRzIChkZXZpY2UpOworICBpZiAoZGV2aWNlbm9kZSA9PSBOVUxMKQorICAg
IHsKKyAgICAgIGZyZWUgKGRldm5vZGUpOworICAgICAgcmV0dXJuIE5VTEw7CisgICAgfQogCiAg
IGlmIChkZXZpY2VbMF0gPT0gJ2gnICYmIGRldmljZVsxXSA9PSAnZCcpCiAgICAgb2ZwYXRoID0g
b2ZfcGF0aF9vZl9pZGUobmFtZV9idWYsIGRldmljZSwgZGV2bm9kZSwgZGV2aWNlbm9kZSk7Ci0t
IAoyLjUwLjEgKEFwcGxlIEdpdC0xNTUpCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
