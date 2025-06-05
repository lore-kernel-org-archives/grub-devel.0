Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F2CE0C5AE59
	for <grub-devel@archiver.kernel.org>; Thu,  5 Jun 2025 05:04:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uN2lz-0001VJ-3O; Thu, 05 Jun 2025 01:04:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1uN2lw-0001V0-7Z
 for grub-devel@gnu.org; Thu, 05 Jun 2025 01:04:13 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1uN2lu-0006k9-5p
 for grub-devel@gnu.org; Thu, 05 Jun 2025 01:04:11 -0400
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5554vD3g004967
 for <grub-devel@gnu.org>; Thu, 5 Jun 2025 05:03:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=corp-2025-04-25; bh=DX35vFIcyuIZENr/jeyTpNxHyYRpt
 TbdHPjTAnE8LL4=; b=febphdcwSzmcRPh5MhAvtZuciVucbwWrpro2sPcrng1FE
 pbidacClk6ds/mD0gZ8AFyKShfol7OehZepltvTwd3w93Ir+3xMwL28YQLOlGhb+
 9KuX2pp6s0+9HIXEeENL3nlXfjiKheTsM3WDw5Mc4KLgjJjXnsv5ySLc362ptrws
 0cqL5IZzgPRMUqRVUrQpeMn5Q42rlzN3BJAMKtmj2pocX1yMYfP3piK8LQCVjE8b
 LWcomMee0ha4bF+Qe7iq7FaTeVmSc6tPbQ0CVtmefpTV+mD6rLp70e4O5M8ZM03Q
 mDdI/KkqVDkcQ0lKCe+tEVUHaWAU5Z1utxe1gfEcw==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 471gwhd7f9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Thu, 05 Jun 2025 05:03:23 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 5554rl5H016444
 for <grub-devel@gnu.org>; Thu, 5 Jun 2025 05:03:22 GMT
Received: from pps.reinject (localhost [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 46yr7bkyrb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Thu, 05 Jun 2025 05:03:22 +0000
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 55553LE8029246
 for <grub-devel@gnu.org>; Thu, 5 Jun 2025 05:03:21 GMT
Received: from localhost
 (lidochen-ol8-1.allregionaliads.osdevelopmeniad.oraclevcn.com
 [100.100.250.72])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTP id
 46yr7bkyqs-1; Thu, 05 Jun 2025 05:03:21 +0000
To: grub-devel@gnu.org, daniel.kiper@oracle.com, ross.philipson@oracle.com
Subject: [PATCH] unix/hostdisk: Fix signed integer overflow
Date: Thu,  5 Jun 2025 05:03:19 +0000
Message-Id: <20250605050319.1569976-1-lidong.chen@oracle.com>
X-Mailer: git-send-email 2.39.3
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-06-05_01,2025-06-03_02,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 mlxscore=0 adultscore=0
 bulkscore=0 spamscore=0 suspectscore=0 malwarescore=0 phishscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2505160000
 definitions=main-2506050042
X-Authority-Analysis: v=2.4 cv=Wu0rMcfv c=1 sm=1 tr=0 ts=6841251b cx=c_pps
 a=OOZaFjgC48PWsiFpTAqLcw==:117 a=OOZaFjgC48PWsiFpTAqLcw==:17
 a=6IFa9wvqVegA:10 a=yPCof4ZbAAAA:8 a=YAvcb86Ol_3bKdRjNscA:9
X-Proofpoint-GUID: U-klquUFPZFoE5e8vSFQTTPffXiQ_7e_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNjA1MDA0MiBTYWx0ZWRfXzIdJtYe3zC0X
 gnjScEB891wE8gfQAq/gj9OG8GmaKSrAoQvvAABMQzENUXZtmBjIZ6h7NBMQci50+18Rtds7+X5
 C0kQKMZFx/V8y/7JSxX84R3BXlixWYO27i1t/9Tyhm/ej5i/lzP2MjJTemBRMYwUJ2vDT4WJ8V2
 sTB6j9pJ2jjQkLjpED3hVX6u7ecqaoZTy+Ha0ledPpnzcRRgzKcQwCCl0IQw7UwlniTJ+kLrbuN
 B0NOMHplWtz+Cu0/2zNniQat3ECH8TdBSbkLwDDCjPeuxbX+tBT9Ks73rcMcNL2rmp0Rmtso09U
 HgSFR4QZUR3FP4gmFVvKSKSYqfv0idI8OoBWk1aFcEae0xbugYuizHyAlztAo12qH3xjOMZhyWX
 YKAMpMZc0lMhIKlW+Fpj9FVV+UxS/PJBHcg+wnLzQoqVNyWvGR/3UkMfwurq1cGol8qezFxh
X-Proofpoint-ORIG-GUID: U-klquUFPZFoE5e8vSFQTTPffXiQ_7e_
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=lidong.chen@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -28
X-Spam_score: -2.9
X-Spam_bar: --
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.068,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
From: Lidong Chen via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Lidong Chen <lidong.chen@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhlIHBvdGVudGlhbCBvdmVyZmxvdyBpc3N1ZSBhcmlzZXMgYXQgInNpemUgKz0gcmV0OyIgYmVj
YXVzZSAnc2l6ZScKaXMgb2YgdHlwZSBzc2l6ZV90IChzaWduZWQpIHdoaWxlICdsZW4nIGlzIHNp
emVfdCAodW5zaWduZWQpLiBSZXBlYXRlZGx5CmFkZGluZyByZWFkIHNpemVzICgncmV0JykgdG8g
J3NpemUnIGNhbiBwb3RlbnRpYWxseSBleGNlZWQgdGhlIG1heGltdW0KdmFsdWUgb2Ygc3NpemVf
dCwgY2F1c2luZyBpdCB0byBvdmVyZmxvdyBpbnRvIGEgbmVnYXRpdmUgb3IgaW5jb3JyZWN0IHZh
bHVlLgpUaGUgZml4IGlzIHRvIGVuc3VyZSAnbGVuJyBpcyB3aXRoaW4gdGhlIHJhbmdlIG9mIEdS
VUJfU1NJWkVfTUFYLgoKRml4ZXM6IENJRCA0NzM4NTAKRml4ZXM6IENJRCA0NzM4NjMKClNpZ25l
ZC1vZmYtYnk6IExpZG9uZyBDaGVuIDxsaWRvbmcuY2hlbkBvcmFjbGUuY29tPgotLS0KIGdydWIt
Y29yZS9vc2RlcC91bml4L2hvc3RkaXNrLmMgfCA2ICsrKysrKwogMSBmaWxlIGNoYW5nZWQsIDYg
aW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9vc2RlcC91bml4L2hvc3RkaXNr
LmMgYi9ncnViLWNvcmUvb3NkZXAvdW5peC9ob3N0ZGlzay5jCmluZGV4IDNhMDBkNzQ1MS4uNjEz
NDA2NzcwIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvb3NkZXAvdW5peC9ob3N0ZGlzay5jCisrKyBi
L2dydWItY29yZS9vc2RlcC91bml4L2hvc3RkaXNrLmMKQEAgLTEwMSw2ICsxMDEsOSBAQCBncnVi
X3V0aWxfZmRfcmVhZCAoZ3J1Yl91dGlsX2ZkX3QgZmQsIGNoYXIgKmJ1Ziwgc2l6ZV90IGxlbikK
IHsKICAgc3NpemVfdCBzaXplID0gMDsKIAorICBpZiAobGVuID4gR1JVQl9TU0laRV9NQVgpCisg
ICAgcmV0dXJuIC0xOworCiAgIHdoaWxlIChsZW4pCiAgICAgewogICAgICAgc3NpemVfdCByZXQg
PSByZWFkIChmZCwgYnVmLCBsZW4pOwpAQCAtMTMxLDYgKzEzNCw5IEBAIGdydWJfdXRpbF9mZF93
cml0ZSAoZ3J1Yl91dGlsX2ZkX3QgZmQsIGNvbnN0IGNoYXIgKmJ1Ziwgc2l6ZV90IGxlbikKIHsK
ICAgc3NpemVfdCBzaXplID0gMDsKIAorICBpZiAobGVuID4gR1JVQl9TU0laRV9NQVgpCisgICAg
cmV0dXJuIC0xOworCiAgIHdoaWxlIChsZW4pCiAgICAgewogICAgICAgc3NpemVfdCByZXQgPSB3
cml0ZSAoZmQsIGJ1ZiwgbGVuKTsKLS0gCjIuMzQuMQoKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2
ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCg==
