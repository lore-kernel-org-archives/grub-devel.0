Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B536AC3600B
	for <grub-devel@archiver.kernel.org>; Thu, 27 Mar 2025 17:57:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1txrTW-0008CL-HK; Thu, 27 Mar 2025 13:57:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1txrTC-00088G-3m
 for grub-devel@gnu.org; Thu, 27 Mar 2025 13:56:46 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1txrT9-0008Cr-15
 for grub-devel@gnu.org; Thu, 27 Mar 2025 13:56:45 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 52RFfnHA022101
 for <grub-devel@gnu.org>; Thu, 27 Mar 2025 17:56:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=corp-2023-11-20; bh=F4tsb
 37ySK6I4/kyk4Ax7D7ReKCJdk9PJrMFGHoLS5s=; b=bVoAe36r7VEF+bKt+/zV0
 vcAJU3epSYe/42TZ/OMM7EKLd7N1PzWYXlqJUWtznsjko8sZESdmDu//rhNNh+PJ
 EM414DFD72tUxYbMfGfmsR7plITTiiRPDyzk7r8VccuzZZidU68uYsSzO8qsC7KC
 glw/tvLh4gXWEhGF12D9mOLCv+380Xin5sQt1z6kRQB0QNi2gBJZ6C57F540wtiS
 bTbxs48G2oAY0XG1Yn+rnBKPi3zJCEpZq967xPyF11D8wFiBsWX/nHkGMg3cWI8y
 cWPL9J+tCSCV0N3jAF5dhJMSVSrqutKYFLd7uAqdNYnpXtd2pLi2Z+KCBKRhw4Ix
 w==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 45hnd6d4m5-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Thu, 27 Mar 2025 17:56:40 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 52RH9Ljn028715
 for <grub-devel@gnu.org>; Thu, 27 Mar 2025 17:56:39 GMT
Received: from pps.reinject (localhost [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 45jj6vqb64-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Thu, 27 Mar 2025 17:56:39 +0000
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 52RHudRW037494
 for <grub-devel@gnu.org>; Thu, 27 Mar 2025 17:56:39 GMT
Received: from localhost
 (lidochen-ol8-1.allregionaliads.osdevelopmeniad.oraclevcn.com
 [100.100.250.72])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTP id
 45jj6vqb60-1; Thu, 27 Mar 2025 17:56:39 +0000
To: grub-devel@gnu.org, daniel.kiper@oracle.com, ross.philipson@oracle.com
Subject: [PATCH 4/5] fs/btrfs: Fix memory leaks
Date: Thu, 27 Mar 2025 17:56:34 +0000
Message-Id: <20250327175635.925615-5-lidong.chen@oracle.com>
X-Mailer: git-send-email 2.39.3
In-Reply-To: <20250327175635.925615-1-lidong.chen@oracle.com>
References: <20250327175635.925615-1-lidong.chen@oracle.com>
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1095,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-03-27_03,2025-03-26_02,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 bulkscore=0 suspectscore=0
 adultscore=0 malwarescore=0 spamscore=0 mlxlogscore=999 mlxscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2502280000
 definitions=main-2503270122
X-Proofpoint-ORIG-GUID: Fc_hhMFetY8luA2gzGf6ATyukPuFelc3
X-Proofpoint-GUID: Fc_hhMFetY8luA2gzGf6ATyukPuFelc3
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
Cc: Lidong Chen <lidong.chen@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Rml4IG1lbW9yeSBsZWFrcyBpbiBncnViX2J0cmZzX2V4dGVudF9yZWFkKCkgYW5kCmdydWJfYnRy
ZnNfZGlyKCkuCgpGaXhlczogQ0lEIDQ3Mzg0MgpGaXhlczogQ0lEIDQ3Mzg3MQoKU2lnbmVkLW9m
Zi1ieTogTGlkb25nIENoZW4gPGxpZG9uZy5jaGVuQG9yYWNsZS5jb20+Ci0tLQogZ3J1Yi1jb3Jl
L2ZzL2J0cmZzLmMgfCA2ICsrKysrLQogMSBmaWxlIGNoYW5nZWQsIDUgaW5zZXJ0aW9ucygrKSwg
MSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9mcy9idHJmcy5jIGIvZ3J1Yi1j
b3JlL2ZzL2J0cmZzLmMKaW5kZXggOWMxZTkyNWM5Li43YmY4ZDkyMmYgMTAwNjQ0Ci0tLSBhL2dy
dWItY29yZS9mcy9idHJmcy5jCisrKyBiL2dydWItY29yZS9mcy9idHJmcy5jCkBAIC0xNTM4LDcg
KzE1MzgsMTAgQEAgZ3J1Yl9idHJmc19leHRlbnRfcmVhZCAoc3RydWN0IGdydWJfYnRyZnNfZGF0
YSAqZGF0YSwKIAkgIGVyciA9IGxvd2VyX2JvdW5kIChkYXRhLCAma2V5X2luLCAma2V5X291dCwg
dHJlZSwKIAkJCSAgICAgJmVsZW1hZGRyLCAmZWxlbXNpemUsICZkZXNjLCAwKTsKIAkgIGlmIChl
cnIpCi0JICAgIHJldHVybiAtMTsKKwkgICAgeworCSAgICAgIGdydWJfZnJlZSAoZGVzYy5kYXRh
KTsKKwkgICAgICByZXR1cm4gLTE7CisJICAgIH0KIAkgIGlmIChrZXlfb3V0Lm9iamVjdF9pZCAh
PSBpbm8KIAkgICAgICB8fCBrZXlfb3V0LnR5cGUgIT0gR1JVQl9CVFJGU19JVEVNX1RZUEVfRVhU
RU5UX0lURU0pCiAJICAgIHsKQEAgLTIxMTUsNiArMjExOCw3IEBAIGdydWJfYnRyZnNfZGlyIChn
cnViX2RldmljZV90IGRldmljZSwgY29uc3QgY2hhciAqcGF0aCwKICAgaWYgKGVycikKICAgICB7
CiAgICAgICBncnViX2J0cmZzX3VubW91bnQgKGRhdGEpOworICAgICAgZ3J1Yl9mcmVlIChkZXNj
LmRhdGEpOwogICAgICAgcmV0dXJuIGVycjsKICAgICB9CiAgIGlmIChrZXlfb3V0LnR5cGUgIT0g
R1JVQl9CVFJGU19JVEVNX1RZUEVfRElSX0lURU0KLS0gCjIuMzQuMQoKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
