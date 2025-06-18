Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AE95EC7115A
	for <grub-devel@archiver.kernel.org>; Wed, 18 Jun 2025 19:13:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uRyD0-0002cX-L3; Wed, 18 Jun 2025 15:12:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1uRyCy-0002c8-Tp
 for grub-devel@gnu.org; Wed, 18 Jun 2025 15:12:28 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1uRyCw-0004dX-13
 for grub-devel@gnu.org; Wed, 18 Jun 2025 15:12:28 -0400
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 55IHfcTY003120
 for <grub-devel@gnu.org>; Wed, 18 Jun 2025 19:12:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=corp-2025-04-25; bh=B86vN/E53sJXjEaLAr2/Uoa0liVUU
 YjRpKtxwQXDjPs=; b=qoU5vxpsW/xHb/kWWF7tmGwAhjPl5Rh7mtnAn0mQvXMzM
 Ofmv9hk1NWBvA4wZBTNnHr/Qu8gfQw4Facbh3c0b2CbLjVsOqQvKNLmnhfcPrg9M
 KGj1pMH5pGQQFEggj508PCQBvA2STcxWnCHsbt4tlT8zz1WPlvH77r9lUBk+ubXS
 wqPGGIeW6lZTSyFXmB8xbBxWmAsjJAfQqwhcKYwmmIPkpduMj1BupQGBT8Rvfvv/
 LNfz+p6g+EDF4SNA4TVsthMMssRrd/hvdaYkhRejOtuIKtdEAO8QsTQpQRjNTESG
 02b+2cRMKgS2tXoDZL3bhU35qfQEXPTAjahkE5Nmw==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 47b23xv22f-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Wed, 18 Jun 2025 19:12:18 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 55IHXnVv032103
 for <grub-devel@gnu.org>; Wed, 18 Jun 2025 19:12:18 GMT
Received: from pps.reinject (localhost [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 478yhb1ye0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Wed, 18 Jun 2025 19:12:18 +0000
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 55IJ9vOH029265
 for <grub-devel@gnu.org>; Wed, 18 Jun 2025 19:12:17 GMT
Received: from lidochen-ol9.osdevelopmeniad.oraclevcn.com
 (lidochen-ol9.testiad.osdevelopmeniad.oraclevcn.com [100.100.238.46])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTP id
 478yhb1ydm-1; Wed, 18 Jun 2025 19:12:17 +0000
To: grub-devel@gnu.org, daniel.kiper@oracle.com
Subject: [PATCH 1/2] gnulib: Bring back the fix for resolving unused variable
Date: Wed, 18 Jun 2025 19:12:15 +0000
Message-ID: <20250618191215.735283-1-lidong.chen@oracle.com>
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-06-18_05,2025-06-18_03,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 mlxlogscore=999 mlxscore=0
 spamscore=0 malwarescore=0 adultscore=0 phishscore=0 suspectscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2505160000
 definitions=main-2506180163
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNjE4MDE2MyBTYWx0ZWRfX8ajgbdmIzGiz
 em5ZUCZbUWq415CnZZU9iW+uw9bni204D8vDCDpDnyADy06PEOSPj8WIZLnQgiFijWOZUMVftJh
 bhp8cnVXqi19tPEcMlirtKTuNnngvyz2oH6LIugRXUZI5D4TELqhs8YMS+5h0BTcIDZEc2jFS2W
 M62/lPIssTk09V6vTk8eGIhROjgqOrPKR7VhRxrIwnyMMAd8fBXPSxa8CgHYA95jPRCAf/7DCAQ
 1kwHnWi2FRkLGhaGgNumze50Qj2BwW8Eq9b9bDNphUazXnuJF9hiCUi0zGfnaK5tBoCR4amL1Ad
 gA5U7IMAsHirPXFaxkbG/ykFWGPvjQ8C+piZhLoZEOlMg/tTYiQIlIZItOa9NEGhYEIMdAbrm49
 NALDJbeusr2FJMp+1Rw6GS956Po2T3Dvu0VvRVMyIb/gWv1KOm901OqNSJrpILf984o3b5Uw
X-Authority-Analysis: v=2.4 cv=DM2P4zNb c=1 sm=1 tr=0 ts=68530f93 b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=6IFa9wvqVegA:10 a=yPCof4ZbAAAA:8 a=GlfIAu2sWzg3ffw5X0cA:9
X-Proofpoint-GUID: GOKFVMV457ZYHRA7cIQZEVDd7_2U00ML
X-Proofpoint-ORIG-GUID: GOKFVMV457ZYHRA7cIQZEVDd7_2U00ML
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=lidong.chen@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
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

VGhpcyBwYXRjaCByZXNvbHZlZCBhIG1pbm9yIGlzc3VlIHNwb3R0ZWQgYnkgQ292ZXJpdHk6CiAg
YTk4M2QzNmJkOTE3IGdudWxpYi9yZWdleGVjOiBSZXNvbHZlIHVudXNlZCB2YXJpYWJsZQoKQnV0
LCBpdCB3YXMgcmVtb3ZlZCBieSB0aGUgZ251bGliIHVwZGF0ZToKICAyYjc5MDI0NTk4MDMgVXBk
YXRlIGdudWxpYiB2ZXJzaW9uIGFuZCBkcm9wIG1vc3QgZ251bGliIHBhdGNoZXMKCkl0IGNhdXNl
ZCBDb3Zlcml0eSB0byBjb250aW51ZSB0byBmbGFnIHRoZSBpc3N1ZS4gRGFuaWVsIEtpcGVyCnN1
Z2d1ZXN0ZWQgdG8gYnJpbmcgYmFjayB0aGUgcGF0Y2ggKHNoYS1hOTgzZDM2YmQ5MTcpLgoKU2ln
bmVkLW9mZi1ieTogTGlkb25nIENoZW4gPGxpZG9uZy5jaGVuQG9yYWNsZS5jb20+Ci0tLQogYm9v
dHN0cmFwLmNvbmYgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgfCAgMyArKy0K
IGNvbmYvTWFrZWZpbGUuZXh0cmEtZGlzdCAgICAgICAgICAgICAgICAgICAgICAgICAgIHwgIDEg
KwogLi4uL2xpYi9nbnVsaWItcGF0Y2hlcy9maXgtdW51c2VkLXZhbHVlLnBhdGNoICAgICAgfCAx
NCArKysrKysrKysrKysrKwogMyBmaWxlcyBjaGFuZ2VkLCAxNyBpbnNlcnRpb25zKCspLCAxIGRl
bGV0aW9uKC0pCiBjcmVhdGUgbW9kZSAxMDA2NDQgZ3J1Yi1jb3JlL2xpYi9nbnVsaWItcGF0Y2hl
cy9maXgtdW51c2VkLXZhbHVlLnBhdGNoCgpkaWZmIC0tZ2l0IGEvYm9vdHN0cmFwLmNvbmYgYi9i
b290c3RyYXAuY29uZgppbmRleCA3Y2QzNzViYTkuLjdlYzg2ODc0MCAxMDA2NDQKLS0tIGEvYm9v
dHN0cmFwLmNvbmYKKysrIGIvYm9vdHN0cmFwLmNvbmYKQEAgLTg2LDcgKzg2LDggQEAgYm9vdHN0
cmFwX3Bvc3RfaW1wb3J0X2hvb2sgKCkgewogICAjIGFkZCBuZXcgcGF0Y2hlcyBoZXJlLgogICBm
b3IgcGF0Y2huYW1lIGluIGZpeC13aWR0aCBcCiAgICAgICBmaXgtcmVnY29tcC1yZXNvdXJjZS1s
ZWFrIFwKLSAgICAgIGZpeC1yZWdleGVjLXJlc291cmNlLWxlYWs7IGRvCisgICAgICBmaXgtcmVn
ZXhlYy1yZXNvdXJjZS1sZWFrIFwKKyAgICAgIGZpeC11bnVzZWQtdmFsdWU7IGRvCiAgICAgcGF0
Y2ggLWQgZ3J1Yi1jb3JlL2xpYi9nbnVsaWIgLXAyIFwKICAgICAgICA8ICJncnViLWNvcmUvbGli
L2dudWxpYi1wYXRjaGVzLyRwYXRjaG5hbWUucGF0Y2giCiAgIGRvbmUKZGlmZiAtLWdpdCBhL2Nv
bmYvTWFrZWZpbGUuZXh0cmEtZGlzdCBiL2NvbmYvTWFrZWZpbGUuZXh0cmEtZGlzdAppbmRleCBm
NTliOGQ4YjMuLjkwMjE2MjIxMiAxMDA2NDQKLS0tIGEvY29uZi9NYWtlZmlsZS5leHRyYS1kaXN0
CisrKyBiL2NvbmYvTWFrZWZpbGUuZXh0cmEtZGlzdApAQCAtMzEsNiArMzEsNyBAQCBFWFRSQV9E
SVNUICs9IGdydWItY29yZS9nZW5lbXVpbml0aGVhZGVyLnNoCiBFWFRSQV9ESVNUICs9IGdydWIt
Y29yZS9saWIvZ251bGliLXBhdGNoZXMvZml4LXdpZHRoLnBhdGNoCiBFWFRSQV9ESVNUICs9IGdy
dWItY29yZS9saWIvZ251bGliLXBhdGNoZXMvZml4LXJlZ2NvbXAtcmVzb3VyY2UtbGVhay5wYXRj
aAogRVhUUkFfRElTVCArPSBncnViLWNvcmUvbGliL2dudWxpYi1wYXRjaGVzL2ZpeC1yZWdleGVj
LXJlc291cmNlLWxlYWsucGF0Y2gKK0VYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL2xpYi9nbnVsaWIt
cGF0Y2hlcy9maXgtdW51c2VkLXZhbHVlLnBhdGNoCiAKIEVYVFJBX0RJU1QgKz0gZ3J1Yi1jb3Jl
L2xpYi9saWJnY3J5cHQKIEVYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtZ3J1
Yi9tcGkvZ2VuZXJpYwpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi9nbnVsaWItcGF0Y2hlcy9m
aXgtdW51c2VkLXZhbHVlLnBhdGNoIGIvZ3J1Yi1jb3JlL2xpYi9nbnVsaWItcGF0Y2hlcy9maXgt
dW51c2VkLXZhbHVlLnBhdGNoCm5ldyBmaWxlIG1vZGUgMTAwNjQ0CmluZGV4IDAwMDAwMDAwMC4u
YmE1MWYxYmYyCi0tLSAvZGV2L251bGwKKysrIGIvZ3J1Yi1jb3JlL2xpYi9nbnVsaWItcGF0Y2hl
cy9maXgtdW51c2VkLXZhbHVlLnBhdGNoCkBAIC0wLDAgKzEsMTQgQEAKKy0tLSBhL2xpYi9yZWdl
eGVjLmMJMjAyMC0xMC0yMSAxNDoyNTozNS4zMTAxOTU5MTIgKzAwMDAKKysrKyBiL2xpYi9yZWdl
eGVjLmMJMjAyMC0xMC0yMSAxNDozMjowNy45NjE3NjU2MDQgKzAwMDAKK0BAIC04MjgsNyArODI4
LDExIEBACisgCQkgICAgYnJlYWs7CisgCQkgIGlmIChfX2dsaWJjX3VubGlrZWx5IChlcnIgIT0g
UkVHX05PTUFUQ0gpKQorIAkJICAgIGdvdG8gZnJlZV9yZXR1cm47CisrI2lmZGVmIERFQlVHCisr
CQkgIC8qIE9ubHkgdXNlZCBmb3IgYXNzZXJ0aW9uIGJlbG93IHdoZW4gREVCVUcgaXMgc2V0LCBv
dGhlcndpc2UKKysJCSAgICAgaXQgd2lsbCBiZSBvdmVyLXdyaXR0ZW4gd2hlbiB3ZSBsb29wIGFy
b3VuZC4gICovCisgCQkgIG1hdGNoX2xhc3QgPSAtMTsKKysjZW5kaWYKKyAJCX0KKyAJICAgICAg
ZWxzZQorIAkJYnJlYWs7IC8qIFdlIGZvdW5kIGEgbWF0Y2guICAqLwotLSAKMi40My41CgoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
