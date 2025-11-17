Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9B895CEACEF
	for <grub-devel@archiver.kernel.org>; Mon, 17 Nov 2025 07:12:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vKtPb-0007rs-12; Mon, 17 Nov 2025 02:12:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1vKtOw-0007de-Ap
 for grub-devel@gnu.org; Mon, 17 Nov 2025 02:11:53 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1vKtOm-0001IE-OC
 for grub-devel@gnu.org; Mon, 17 Nov 2025 02:11:43 -0500
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5AH1uTYB015681
 for <grub-devel@gnu.org>; Mon, 17 Nov 2025 07:11:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=corp-2025-04-25; bh=Y17nP
 +bY+XgRCxK1OE07f/lTjKbaDBUOgWxN4erNonE=; b=idUlyrv6yRXl+pW8vQSQa
 1/uRro/usr+JUl6ivkVVrvAeGMuh63EPe8PeFC0mY/5M7lz6w99zwhcaxF08U1gx
 V0B+ku3Cz4kjBQgGoNjzYDfupA2yIUnSiawWFl/ci/Q4aZ9/ThkkZA9i4bwJLn+c
 qHPMtz5e1VmR/4lZZlt2W5gg2IwJ6654r3bn93+j9J+mqj0NGZs80eY8zqDhOmDS
 KACVRxFlWqY6779sTc7C1f6Q3iwUoD9qvritlesM4sjIb9CqidZLGbL9wMBjXNlh
 ZXx8uOJfO4mGiNYovczLMEzLKRsb0WHMlH9B9T4cvHlZ1q6AnQtKMXIuR9T+v9eS
 g==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4aejbpsu4a-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Mon, 17 Nov 2025 07:11:20 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 5AH6PDh9007206
 for <grub-devel@gnu.org>; Mon, 17 Nov 2025 07:11:19 GMT
Received: from pps.reinject (localhost [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 4aefy7a49d-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Mon, 17 Nov 2025 07:11:19 +0000
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 5AH78T54035048
 for <grub-devel@gnu.org>; Mon, 17 Nov 2025 07:11:19 GMT
Received: from localhost
 (alecbro-ol8.allregionaliads.osdevelopmeniad.oraclevcn.com [100.100.253.16])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTP id
 4aefy7a48q-1; Mon, 17 Nov 2025 07:11:19 +0000
To: grub-devel@gnu.org
Subject: [PATCH 1/2] mmap/mmap: Fix resource leak
Date: Mon, 17 Nov 2025 07:11:14 +0000
Message-Id: <20251117071115.4029271-2-alec.r.brown@oracle.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <20251117071115.4029271-1-alec.r.brown@oracle.com>
References: <20251117071115.4029271-1-alec.r.brown@oracle.com>
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-17_02,2025-11-13_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 phishscore=0 bulkscore=0
 mlxscore=0 malwarescore=0 adultscore=0 mlxlogscore=953 suspectscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2510240000
 definitions=main-2511170059
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTE1MDAzMSBTYWx0ZWRfXwjnhomEiiJOd
 VDS0mZHWfT5Lf0BmVpWWk0dth7tDkIVPO3lGHCtK2TF4J9NLtg2c3fDrzQlW17dIXMPnst96tbm
 qvRBYVwpDCOlt7C5AXuA5aLiHrVrurSmU8worojenbc9oUEW92+pDKhR4FoKLnWizcy3At8ZalE
 d5Uy4f2rlWCuQkKNWvC/qCUBDvYpbmljZU36okDKq5t8c1+f+SxX/n4r4lZQiUQZK0u2vfE76uR
 /qza4wpb6yMDWGGg6eHdH1t5TRTRfiEVNFb688EJo5gQKf8zXGFIILR+4bfPXO+ioRQZ7yfm6qS
 fDttj+3v+k3F12N/lMYStVXfqXYaPRmTJQIXUqUNsq270rnz4WcUxUVS9q+a4l8UHEppUoHnu4b
 FmWw9e6+pJqcbAIjRVhGmtVbbupGeQ==
X-Proofpoint-ORIG-GUID: ICQtJIYYfP99_FRD8RrpVUXwvK3JlIIn
X-Proofpoint-GUID: ICQtJIYYfP99_FRD8RrpVUXwvK3JlIIn
X-Authority-Analysis: v=2.4 cv=a+o9NESF c=1 sm=1 tr=0 ts=691aca98 cx=c_pps
 a=OOZaFjgC48PWsiFpTAqLcw==:117 a=OOZaFjgC48PWsiFpTAqLcw==:17
 a=6UeiqGixMTsA:10 a=VkNPw1HP01LnGYTKEx00:22 a=yPCof4ZbAAAA:8
 a=qPGGbW52-Rddnb-48LwA:9
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=alec.r.brown@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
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
From: Alec Brown via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Alec Brown <alec.r.brown@oracle.com>, daniel.kiper@oracle.com,
 lidong.chen@oracle.com, ross.philipson@oracle.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SW4gdGhlIGZ1bmN0aW9uIGdydWJfbW1hcF9pdGVyYXRlKCksIG1lbW9yeSBpcyBhbGxvY2F0ZWQg
dG8KImN0eC5zY2FubGluZV9ldmVudHMiIGFuZCAicHJlc2VudCIgYnV0IGlzbid0IGZyZWVkIHdo
ZW4gZXJyb3IgaGFuZGxpbmcKZ3J1Yl9tYWxsb2MoKS4gUHJpb3IgdG8gcmV0dXJuaW5nIGdydWJf
ZXJybm8sIHRoZXNlIHZhcmlhYmxlcyBzaG91bGQgYmUgZnJlZWQKdG8gcHJldmVudCBhIHJlc291
cmNlIGxlYWsuCgpGaXhlczogQ0lEIDk2NjU1CgpTaWduZWQtb2ZmLWJ5OiBBbGVjIEJyb3duIDxh
bGVjLnIuYnJvd25Ab3JhY2xlLmNvbT4KLS0tCiBncnViLWNvcmUvbW1hcC9tbWFwLmMgfCA4ICsr
KysrKy0tCiAxIGZpbGUgY2hhbmdlZCwgNiBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQoK
ZGlmZiAtLWdpdCBhL2dydWItY29yZS9tbWFwL21tYXAuYyBiL2dydWItY29yZS9tbWFwL21tYXAu
YwppbmRleCA4ZjAzYjc3NjUuLjdjN2QzOTExYyAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL21tYXAv
bW1hcC5jCisrKyBiL2dydWItY29yZS9tbWFwL21tYXAuYwpAQCAtMjQyLDggKzI0MiwxMiBAQCBn
cnViX21tYXBfaXRlcmF0ZSAoZ3J1Yl9tZW1vcnlfaG9va190IGhvb2ssIHZvaWQgKmhvb2tfZGF0
YSkKIAkgIGVsc2UKIAkgICAgewogCSAgICAgIHN0cnVjdCBtbV9saXN0ICpuID0gZ3J1Yl9tYWxs
b2MgKHNpemVvZiAoKm4pKTsKLSAgICAgICAgICAgICAgaWYgKG4gPT0gTlVMTCkKLSAgICAgICAg
ICAgICAgICByZXR1cm4gZ3J1Yl9lcnJubzsKKwkgICAgICBpZiAobiA9PSBOVUxMKQorCQl7CisJ
CSAgZ3J1Yl9mcmVlIChjdHguc2NhbmxpbmVfZXZlbnRzKTsKKwkJICBncnViX2ZyZWUgKHByZXNl
bnQpOworCQkgIHJldHVybiBncnViX2Vycm5vOworCQl9CiAKIAkgICAgICBuLT52YWwgPSBjdHgu
c2NhbmxpbmVfZXZlbnRzW2ldLm1lbXR5cGU7CiAJICAgICAgbi0+cHJlc2VudCA9IDE7Ci0tIAoy
LjI3LjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
