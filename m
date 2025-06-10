Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 53022C5B552
	for <grub-devel@archiver.kernel.org>; Tue, 10 Jun 2025 17:48:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uP34j-00086W-49; Tue, 10 Jun 2025 13:47:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1uP34g-00086K-93
 for grub-devel@gnu.org; Tue, 10 Jun 2025 13:47:50 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1uP34e-0000VY-GT
 for grub-devel@gnu.org; Tue, 10 Jun 2025 13:47:50 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 55AGN7r1015217
 for <grub-devel@gnu.org>; Tue, 10 Jun 2025 17:47:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=corp-2025-04-25; bh=HzLU4aEHyXcoh7LREmrzeFtutOSDB
 6216O5cCMo9ilE=; b=Yaoj3WABwFSQUZTgbhIooDh+rlySsabbwt9uPwd20yeFL
 2SWflx0pfAaGt0nb+pfMAHh2/q1VrvMcdKZ8plmxYiqjKIep2UVzlknnz0j+gtXZ
 vTohY12exGS8dqOJHTNKEHgH7l2nbfjOEWcOp3UddTHCYX0bcSebEE7FLMHwWe1I
 Dz2tL/FRzZDbv2NPqXW8vDQ0ohmsA7OOti1XTL6Ag+w+4SX1nWPV+ikFlF4pAURH
 h/BSXTkqdLncaj6k/MCjDmh17f8KsKYXnnynPpy9NibYEiujpjQy8zDiuVXHa8KK
 ojG7Hx27VKpJZAwk4PX04KmiHKbxXqEh+E1N7Ec0w==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 474buf4spr-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 10 Jun 2025 17:47:44 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 55AGwJe0020423
 for <grub-devel@gnu.org>; Tue, 10 Jun 2025 17:47:43 GMT
Received: from pps.reinject (localhost [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 474bvf9xbt-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 10 Jun 2025 17:47:43 +0000
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 55AHlhw9009970
 for <grub-devel@gnu.org>; Tue, 10 Jun 2025 17:47:43 GMT
Received: from localhost
 (lidochen-ol8-1.allregionaliads.osdevelopmeniad.oraclevcn.com
 [100.100.250.72])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTP id
 474bvf9xbh-1; Tue, 10 Jun 2025 17:47:43 +0000
To: grub-devel@gnu.org, daniel.kiper@oracle.com
Subject: [PATCH] lib/LzmaEnc: Validate 'len' before subtracting
Date: Tue, 10 Jun 2025 17:47:42 +0000
Message-Id: <20250610174742.3320770-1-lidong.chen@oracle.com>
X-Mailer: git-send-email 2.39.3
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-06-10_08,2025-06-10_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 mlxscore=0 mlxlogscore=999
 bulkscore=0 adultscore=0 suspectscore=0 malwarescore=0 phishscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2505160000
 definitions=main-2506100143
X-Authority-Analysis: v=2.4 cv=RZGQC0tv c=1 sm=1 tr=0 ts=68486fc0 b=1 cx=c_pps
 a=qoll8+KPOyaMroiJ2sR5sw==:117 a=qoll8+KPOyaMroiJ2sR5sw==:17
 a=6IFa9wvqVegA:10 a=yPCof4ZbAAAA:8 a=GOJfOnXwYa2fDNeNq6kA:9 cc=ntf
 awl=host:13207
X-Proofpoint-GUID: xpNmxk11E7xJklpYTYw3mm0xr3b_-0_Q
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNjEwMDE0MyBTYWx0ZWRfX5ghWPlbBTs5S
 fas4rtsTJ9vkpLpe8vWaGowS+5waUWRvvFsPldbVet2Z/+7robuDuNV3sKPEVAyyMzlYmesZtp+
 1c3Cn7Ga02V3eEnH2l2r+wlWRct4jZuunUqqAOgAuno7kzbTM+r8rB0bSPBk8Elbc/J/APliU4F
 mUl8MrEMjCz3vuzHjRTbaLxW8tXpjE/6NVGXVkUHCXyMZfoDWs6hhoZ8gdaVwKj/ZCv3B0TU+4h
 O0A9CJmT6XLGxrEIFgtKZR5XCO3WllhBFUcuySy0BUeTO2hAyo12ewlNtOs+HcWhpRXxPd2W923
 9Unn1wG3GWnweyXLXVwBkiWCMJ2FMWif74qmrsxPRXL5B0LdqJZkEy6tQtlUfs9H5Kcxv3bgP6Q
 w9IMTScFefXyVAxXvjq8VexkVHbSDkS25z7jvHyiZC4dbEOZIjVovV74JN7g6l+xFyeD3jpt
X-Proofpoint-ORIG-GUID: xpNmxk11E7xJklpYTYw3mm0xr3b_-0_Q
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=lidong.chen@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
From: Lidong Chen via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Lidong Chen <lidong.chen@oracle.com>, ross.philipson@oracle.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SW4gTHptYUVuY19Db2RlT25lQmxvY2soKSwgYm90aCBHZXRPcHRpbXVtRmFzdCgpIGFuZCBHZXRP
cHRpbXVtKCkKcmV0dXJucyBhIHZhbHVlIG9mIGdyZWF0ZXIgb3IgZXF1YWwgdG8gMSwgd2hpY2gg
aXMgYXNzaWduZWQgdG8KJ2xlbicuIEJ1dCBzaW5jZSBMWk1BX01BVENIX0xFTl9NSU4gPT0gMiwg
J2xlbicgc2hvdWxkIGJlIHZhbGlkYXRlZApiZWZvcmUgcGVyZm9ybWluZyAibGVuIC0gTFpNQV9N
QVRDSF9MRU5fTUlOIiB0byBhdm9pZCB1bmRlcmZsb3cKd2hlbiAnbGVuJyBlcXVhbHMgdG8gMS4K
CkZpeGVkOiBDSUQgNTE1MDgKClNpZ25lZC1vZmYtYnk6IExpZG9uZyBDaGVuIDxsaWRvbmcuY2hl
bkBvcmFjbGUuY29tPgotLS0KIGdydWItY29yZS9saWIvTHptYUVuYy5jIHwgNSArKysrKwogMSBm
aWxlIGNoYW5nZWQsIDUgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9saWIv
THptYUVuYy5jIGIvZ3J1Yi1jb3JlL2xpYi9Mem1hRW5jLmMKaW5kZXggNTJiMzMxNTU4Li5kNzRl
OTYzMDMgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9saWIvTHptYUVuYy5jCisrKyBiL2dydWItY29y
ZS9saWIvTHptYUVuYy5jCkBAIC0xODgwLDYgKzE4ODAsMTEgQEAgc3RhdGljIFNSZXMgTHptYUVu
Y19Db2RlT25lQmxvY2soQ0x6bWFFbmMgKnAsIEJvb2wgdXNlTGltaXRzLCBVSW50MzIgbWF4UGFj
a1NpemUKICAgICAgICAgVUludDMyIHBvc1Nsb3QsIGxlblRvUG9zU3RhdGU7CiAgICAgICAgIFJh
bmdlRW5jX0VuY29kZUJpdCgmcC0+cmMsICZwLT5pc1JlcFtwLT5zdGF0ZV0sIDApOwogICAgICAg
ICBwLT5zdGF0ZSA9IGtNYXRjaE5leHRTdGF0ZXNbcC0+c3RhdGVdOworCWlmIChsZW4gPCBMWk1B
X01BVENIX0xFTl9NSU4pCisJICB7CisJICAgIHAtPnJlc3VsdCA9IFNaX0VSUk9SX0RBVEE7CisJ
ICAgIHJldHVybiBDaGVja0Vycm9ycyhwKTsKKwkgIH0KICAgICAgICAgTGVuRW5jX0VuY29kZTIo
JnAtPmxlbkVuYywgJnAtPnJjLCBsZW4gLSBMWk1BX01BVENIX0xFTl9NSU4sIHBvc1N0YXRlLCAh
cC0+ZmFzdE1vZGUsIHAtPlByb2JQcmljZXMpOwogICAgICAgICBwb3MgLT0gTFpNQV9OVU1fUkVQ
UzsKICAgICAgICAgR2V0UG9zU2xvdChwb3MsIHBvc1Nsb3QpOwotLSAKMi4zNC4xCgoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWls
aW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2dydWItZGV2ZWwK
