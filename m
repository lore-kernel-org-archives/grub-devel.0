Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AEA5EC77B7C
	for <grub-devel@archiver.kernel.org>; Mon, 23 Jun 2025 17:43:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uTlBt-0002VB-53; Mon, 23 Jun 2025 13:42:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1uTlBr-0002UX-4E
 for grub-devel@gnu.org; Mon, 23 Jun 2025 13:42:43 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1uTlBp-0000qQ-CJ
 for grub-devel@gnu.org; Mon, 23 Jun 2025 13:42:42 -0400
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 55NGXWmC001349
 for <grub-devel@gnu.org>; Mon, 23 Jun 2025 17:42:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=corp-2025-04-25; bh=j5bS7UYQ7254FmL2x7HpJMcwrWd4s
 2alt74bcsqP+Js=; b=eK/MXF4uHdW7Ww7ZYVIO8190nJywQvtqp6LC92v8nsLPJ
 1744PrLRDr3bTJMEVXuSdvP9bgNbL4Q2GWie8VHAuQoK5UVesPtFn0Pye/l+Ny0b
 VC7MJtuzsdUcx8DmSvIo2MNFFwFG4+T0g+7ZNmEOUvwMIwcNFBFgBCF3+TqGhZYa
 1XPg13xNpOa7Jz5A7rsp91TyZQI0Yu/ZIKn1dq+GGARp9J0O3qtm3+aaJY4bG7vR
 5gvNZKD6k7s855shi/jnZ6+H84iWyfYTE2KnU+VbngxN0acm0Kou8PyyCLuC0EJp
 MOy3w+SIt/TGKZbXvjUEztw577vSN8RPbqijIzhTA==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 47egumj6mp-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Mon, 23 Jun 2025 17:42:38 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 55NHFXHE031509
 for <grub-devel@gnu.org>; Mon, 23 Jun 2025 17:42:37 GMT
Received: from pps.reinject (localhost [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 47ehpp518n-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Mon, 23 Jun 2025 17:42:37 +0000
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 55NHffu1032326
 for <grub-devel@gnu.org>; Mon, 23 Jun 2025 17:42:36 GMT
Received: from lidochen-ol9.osdevelopmeniad.oraclevcn.com
 (lidochen-ol9.testiad.osdevelopmeniad.oraclevcn.com [100.100.238.46])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTP id
 47ehpp517q-1; Mon, 23 Jun 2025 17:42:36 +0000
To: grub-devel@gnu.org, daniel.kiper@oracle.com
Subject: [PATCH] Revert "lzma: Make sure we don't dereference past array"
Date: Mon, 23 Jun 2025 17:42:32 +0000
Message-ID: <20250623174232.1082512-1-lidong.chen@oracle.com>
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.7,FMLib:17.12.80.40
 definitions=2025-06-23_05,2025-06-23_07,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 spamscore=0 bulkscore=0
 malwarescore=0 phishscore=0 suspectscore=0 adultscore=0 mlxlogscore=999
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2505160000
 definitions=main-2506230109
X-Proofpoint-ORIG-GUID: fyGNFIEtl3up5vAU9iGK3YN_r7GbaD4V
X-Proofpoint-GUID: fyGNFIEtl3up5vAU9iGK3YN_r7GbaD4V
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNjIzMDEwOSBTYWx0ZWRfX7cJaTUQ+yGU6
 r30sSlBQN1MUI15h2WwB8cXj5nVXbfoJmOaPYosNMaBbT42t43+IGQr4X12wqS9H/n06RGz/89b
 vxdn7ZjRTnMwXD/RfS8nuorLFT8V5/CFE/pIfYRlRgFgBn44EI5wGVF/E0kdKrpCLaDQTxWffG0
 QUUEGM0JS9LM2N5dqA3Sqa2sgovYSUZzjysOr5HnJC+EmBQO3pmZO/maxFVFY+ORSjZV5S2Ncpd
 WL+dRty8FcAS2RN/+2D/IiiauDoeXU0iSnPrcTsE73Om+3Wcu36T+m5WEY2wzoefZ+TpD8C3VQf
 kiloU8E78neyW1uGNExrv4argKoatk9Yfs11UNdbpCGa1emTzRDS3exPSJz+P5S7UjcM9go0zRD
 I4FjXF5cZnWZXOhcav2pGHtNTev8C/p5PSe2kWvE39Iq8cPe8NkG4T3nnZISjrpzjo23+ukp
X-Authority-Analysis: v=2.4 cv=S5rZwJsP c=1 sm=1 tr=0 ts=6859920e cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=6IFa9wvqVegA:10 a=yPCof4ZbAAAA:8 a=lWs4fmV2WrIVwhBGhaEA:9
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=lidong.chen@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Cc: Lidong Chen <lidong.chen@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Q29tbWl0IDQwZTI2MWI4OWI3MSBlbnN1cmVzIHRoYXQgdGhlIHZhcmlhYmxlIGxlbiBpcyBhdCBs
ZWFzdCAyLgpBcyBhIHJlc3VsdCwgR2V0TGVuVG9Qb3NTdGF0ZShsZW4pIG5ldmVyIHJldHVybnMg
YSB2YWx1ZSBncmVhdGVyCnRoYW4gb3IgZXF1YWwgdG8ga051bUxlblRvUG9zU3RhdGVzLCBtYWtp
bmcgdGhlIGNoYW5nZXMgaW50cm9kdWNlZAppbiB0aGUgY29tbWl0IDE2YzBkYmY0YmM2YSB1bnJl
YWNoYWJsZSBhbmQgbm8gbG9uZ2VyIG5lY2Vzc2FyeS4KClRoaXMgcmV2ZXJ0cyBjb21taXQgMTZj
MGRiZjRiYzZhOTUzYzQxYmM3YTAzMWIzNmRmYThlOTA2YWZlYS4KCkZpeGVzOiBDSUQgNDgxOTgy
CgpTaWduZWQtb2ZmLWJ5OiBMaWRvbmcgQ2hlbiA8bGlkb25nLmNoZW5Ab3JhY2xlLmNvbT4KLS0t
CiBncnViLWNvcmUvbGliL0x6bWFFbmMuYyB8IDEwICsrLS0tLS0tLS0KIDEgZmlsZSBjaGFuZ2Vk
LCAyIGluc2VydGlvbnMoKyksIDggZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3Jl
L2xpYi9Mem1hRW5jLmMgYi9ncnViLWNvcmUvbGliL0x6bWFFbmMuYwppbmRleCBlOTdjZDE1YTAu
LjBmYjJjZjFkNCAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2xpYi9Mem1hRW5jLmMKKysrIGIvZ3J1
Yi1jb3JlL2xpYi9Mem1hRW5jLmMKQEAgLTE4NzcsNyArMTg3Nyw3IEBAIHN0YXRpYyBTUmVzIEx6
bWFFbmNfQ29kZU9uZUJsb2NrKENMem1hRW5jICpwLCBCb29sIHVzZUxpbWl0cywgVUludDMyIG1h
eFBhY2tTaXplCiAgICAgICB9CiAgICAgICBlbHNlCiAgICAgICB7Ci0gICAgICAgIFVJbnQzMiBw
b3NTbG90LCBsZW5Ub1Bvc1N0YXRlOworICAgICAgICBVSW50MzIgcG9zU2xvdDsKICAgICAgICAg
UmFuZ2VFbmNfRW5jb2RlQml0KCZwLT5yYywgJnAtPmlzUmVwW3AtPnN0YXRlXSwgMCk7CiAgICAg
ICAgIHAtPnN0YXRlID0ga01hdGNoTmV4dFN0YXRlc1twLT5zdGF0ZV07CiAgICAgICAgIGlmIChs
ZW4gPCBMWk1BX01BVENIX0xFTl9NSU4pCkBAIC0xODg4LDEzICsxODg4LDcgQEAgc3RhdGljIFNS
ZXMgTHptYUVuY19Db2RlT25lQmxvY2soQ0x6bWFFbmMgKnAsIEJvb2wgdXNlTGltaXRzLCBVSW50
MzIgbWF4UGFja1NpemUKICAgICAgICAgTGVuRW5jX0VuY29kZTIoJnAtPmxlbkVuYywgJnAtPnJj
LCBsZW4gLSBMWk1BX01BVENIX0xFTl9NSU4sIHBvc1N0YXRlLCAhcC0+ZmFzdE1vZGUsIHAtPlBy
b2JQcmljZXMpOwogICAgICAgICBwb3MgLT0gTFpNQV9OVU1fUkVQUzsKICAgICAgICAgR2V0UG9z
U2xvdChwb3MsIHBvc1Nsb3QpOwotICAgICAgICBsZW5Ub1Bvc1N0YXRlID0gR2V0TGVuVG9Qb3NT
dGF0ZShsZW4pOwotICAgICAgICBpZiAobGVuVG9Qb3NTdGF0ZSA+PSBrTnVtTGVuVG9Qb3NTdGF0
ZXMpCi0gICAgICAgIHsKLSAgICAgICAgICBwLT5yZXN1bHQgPSBTWl9FUlJPUl9EQVRBOwotICAg
ICAgICAgIHJldHVybiBDaGVja0Vycm9ycyhwKTsKLSAgICAgICAgfQotICAgICAgICBSY1RyZWVf
RW5jb2RlKCZwLT5yYywgcC0+cG9zU2xvdEVuY29kZXJbbGVuVG9Qb3NTdGF0ZV0sIGtOdW1Qb3NT
bG90Qml0cywgcG9zU2xvdCk7CisgICAgICAgIFJjVHJlZV9FbmNvZGUoJnAtPnJjLCBwLT5wb3NT
bG90RW5jb2RlcltHZXRMZW5Ub1Bvc1N0YXRlKGxlbildLCBrTnVtUG9zU2xvdEJpdHMsIHBvc1Ns
b3QpOwogCiAgICAgICAgIGlmIChwb3NTbG90ID49IGtTdGFydFBvc01vZGVsSW5kZXgpCiAgICAg
ICAgIHsKLS0gCjIuNDMuNQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRw
czovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
