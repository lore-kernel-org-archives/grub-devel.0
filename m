Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A41A9C3600B
	for <grub-devel@archiver.kernel.org>; Thu, 27 Mar 2025 17:57:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1txrTC-00088E-N7; Thu, 27 Mar 2025 13:56:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1txrTA-00087f-8B
 for grub-devel@gnu.org; Thu, 27 Mar 2025 13:56:44 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1txrT7-0008Ch-Tn
 for grub-devel@gnu.org; Thu, 27 Mar 2025 13:56:43 -0400
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 52RFfphB022596
 for <grub-devel@gnu.org>; Thu, 27 Mar 2025 17:56:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=corp-2023-11-20; bh=F7toi
 qX2IMWPN9LCzemN4WqwedrxIGtk1/YJT46x+Zc=; b=Oj+vNMmf53JbH+TNyySI6
 7RbpKfABDAdd92uWrHM9/F0dhQKiWZjBQjfcKiuaXT6N9qNNabT8qPrdeitiuHMb
 ewTysbn0TGB92VdzzFUfJ7ozIpqI8EONLeQnRQ2qe9EqTLExgsb98KczKKnAGky1
 NuNtPMs7YsknpD7GrciXURlWrvctHC/llXb9ri6ujkjPO0hZShDv06Vnut4ZKful
 Ry2boDEq+Cc2Xjrfhb9nf/Kfz7Cjd+Vgw6k70U74LuJ/MGThqeP9nSn2VbESijy6
 la02no/6Vsig19XF/TYx+LUX7PkjL5f8xgCOG0BB76JBUKVKa9Emk9QtOx5F4qut
 w==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 45hncrw9md-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Thu, 27 Mar 2025 17:56:38 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 52RHq195008185
 for <grub-devel@gnu.org>; Thu, 27 Mar 2025 17:56:38 GMT
Received: from pps.reinject (localhost [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 45jj6xcjwf-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Thu, 27 Mar 2025 17:56:38 +0000
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 52RHubJS010619
 for <grub-devel@gnu.org>; Thu, 27 Mar 2025 17:56:37 GMT
Received: from localhost
 (lidochen-ol8-1.allregionaliads.osdevelopmeniad.oraclevcn.com
 [100.100.250.72])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTP id
 45jj6xcjw2-1; Thu, 27 Mar 2025 17:56:37 +0000
To: grub-devel@gnu.org, daniel.kiper@oracle.com, ross.philipson@oracle.com
Subject: [PATCH 2/5] lib/reloacator: Fix memory leaks
Date: Thu, 27 Mar 2025 17:56:32 +0000
Message-Id: <20250327175635.925615-3-lidong.chen@oracle.com>
X-Mailer: git-send-email 2.39.3
In-Reply-To: <20250327175635.925615-1-lidong.chen@oracle.com>
References: <20250327175635.925615-1-lidong.chen@oracle.com>
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1095,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-03-27_03,2025-03-26_02,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 mlxlogscore=999 adultscore=0
 phishscore=0 suspectscore=0 malwarescore=0 spamscore=0 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2502280000
 definitions=main-2503270122
X-Proofpoint-GUID: hjpt0xVILWjlILM6HKRPqD5cL5jmJGRR
X-Proofpoint-ORIG-GUID: hjpt0xVILWjlILM6HKRPqD5cL5jmJGRR
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=lidong.chen@oracle.com; helo=mx0a-00069f02.pphosted.com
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

Rml4IG1lbW9yeSBsZWFrcyBpbiBncnViX3JlbG9jYXRvcl9hbGxvY19jaHVua19hbGlnbigpLgoK
Rml4ZXM6IENJRCA0NzM4NDQKClNpZ25lZC1vZmYtYnk6IExpZG9uZyBDaGVuIDxsaWRvbmcuY2hl
bkBvcmFjbGUuY29tPgotLS0KIGdydWItY29yZS9saWIvcmVsb2NhdG9yLmMgfCA2ICsrKysrLQog
MSBmaWxlIGNoYW5nZWQsIDUgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdp
dCBhL2dydWItY29yZS9saWIvcmVsb2NhdG9yLmMgYi9ncnViLWNvcmUvbGliL3JlbG9jYXRvci5j
CmluZGV4IGUwNDc4YWU1Yi4uMzMwNmExYmI3IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbGliL3Jl
bG9jYXRvci5jCisrKyBiL2dydWItY29yZS9saWIvcmVsb2NhdG9yLmMKQEAgLTE0NDAsNiArMTQ0
MCw3IEBAIGdydWJfcmVsb2NhdG9yX2FsbG9jX2NodW5rX2FsaWduIChzdHJ1Y3QgZ3J1Yl9yZWxv
Y2F0b3IgKnJlbCwKIAkgIGJyZWFrOwogCX0KIAorICAgICAgZ3J1Yl9mcmVlIChjdHguY2h1bmsp
OwogICAgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX09VVF9PRl9NRU1PUlksIE5fKCJv
dXQgb2YgbWVtb3J5IikpOwogICAgIH0KICAgd2hpbGUgKDApOwpAQCAtMTQ1Niw3ICsxNDU3LDEw
IEBAIGdydWJfcmVsb2NhdG9yX2FsbG9jX2NodW5rX2FsaWduIChzdHJ1Y3QgZ3J1Yl9yZWxvY2F0
b3IgKnJlbCwKICAgICBncnViX21tYXBfaXRlcmF0ZSAoZ3J1Yl9yZWxvY2F0b3JfYWxsb2NfY2h1
bmtfYWxpZ25faXRlciwgJmN0eCk7CiAjZW5kaWYKICAgICBpZiAoIWN0eC5mb3VuZCkKLSAgICAg
IHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfT1MsICJjb3VsZG4ndCBmaW5kIHN1aXRh
YmxlIG1lbW9yeSB0YXJnZXQiKTsKKyAgICAgIHsKKwlncnViX2ZyZWUgKGN0eC5jaHVuayk7CisJ
cmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9PUywgImNvdWxkbid0IGZpbmQgc3VpdGFi
bGUgbWVtb3J5IHRhcmdldCIpOworICAgICAgfQogICB9CiAgIHdoaWxlICgxKQogICAgIHsKLS0g
CjIuMzQuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
