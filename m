Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B618CCCD1AB
	for <grub-devel@archiver.kernel.org>; Wed, 22 Oct 2025 01:42:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vBNrn-0000xU-UE; Tue, 21 Oct 2025 21:42:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1vBJm9-0006Pu-KW
 for grub-devel@gnu.org; Tue, 21 Oct 2025 17:20:14 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1vBJm7-0004r8-A6
 for grub-devel@gnu.org; Tue, 21 Oct 2025 17:20:13 -0400
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 59LGs3Sh031326
 for <grub-devel@gnu.org>; Tue, 21 Oct 2025 21:20:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=corp-2025-04-25; bh=90CSZ
 g1+gqg1S9lP3GmpxnsxOhg7EhR4Vez76QQ58bE=; b=AJ8NINSnEP3zZxm4O2P1y
 A1QRAOhOMIhm3oK0DyOrpGAUaQBbXcjANz99YwO8axLBqm6464TjXymUC53zDZ6+
 +ahfIlU30loo7h9aolao77xouVsVOHiTiF1JUcQNLtKjLpRRZEeNnbyGB/x7OptW
 cIImoz4Yw+Ga7tt4fY1GS3J0+a52L1ZK4CQoQjJD9woVuSq4Yi62G9hedYvKw6Vm
 rZHWmWHFle6OC/AN0Zs/wB5syOTLp8FICHWOqF7zL1WfHFRcLiF3uMf92EYCTml8
 wMcK4sIWDzJjnTcv+ETPbugTuqVkH5Lma7JRAJlVNgIcTwi8t2Gsty3pHLQFZPrn
 A==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 49v3espmau-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 21 Oct 2025 21:20:06 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 59LKgoSO004348
 for <grub-devel@gnu.org>; Tue, 21 Oct 2025 21:20:06 GMT
Received: from pps.reinject (localhost [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 49v1bckfbe-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 21 Oct 2025 21:20:06 +0000
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 59LLK5kl014747
 for <grub-devel@gnu.org>; Tue, 21 Oct 2025 21:20:05 GMT
Received: from localhost
 (lidochen-ol8-1.allregionaliads.osdevelopmeniad.oraclevcn.com
 [100.100.250.72])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTP id
 49v1bckfak-1; Tue, 21 Oct 2025 21:20:05 +0000
To: grub-devel@gnu.org, daniel.kiper@oracle.com, ross.philipson@oracle.com,
 alec.r.brown@oracle.com
Subject: [PATCH 1/2] net/bootp: Prevent a UAF in network interface unregister.
Date: Tue, 21 Oct 2025 21:20:03 +0000
Message-Id: <20251021212004.307168-2-lidong.chen@oracle.com>
X-Mailer: git-send-email 2.39.3
In-Reply-To: <20251021212004.307168-1-lidong.chen@oracle.com>
References: <20251021212004.307168-1-lidong.chen@oracle.com>
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-21_03,2025-10-13_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 suspectscore=0
 malwarescore=0 bulkscore=0 phishscore=0 spamscore=0 mlxlogscore=999
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2510020000
 definitions=main-2510210173
X-Authority-Analysis: v=2.4 cv=N8Mk1m9B c=1 sm=1 tr=0 ts=68f7f906 cx=c_pps
 a=OOZaFjgC48PWsiFpTAqLcw==:117 a=OOZaFjgC48PWsiFpTAqLcw==:17
 a=x6icFKpwvdMA:10 a=VkNPw1HP01LnGYTKEx00:22 a=yPCof4ZbAAAA:8
 a=QdbPa-PVNoWF38_GRTkA:9
X-Proofpoint-ORIG-GUID: ElDVdwQMIJGeMO1D5OA5YEuJHl2C0uO6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMDE4MDAyNSBTYWx0ZWRfX0y0vxTjRkKjZ
 lmWoEgANw6WQbrGqX3OlAWY3Kl8w2oUHiQR0k1wJ5R6mCv5WVxw0jn0ofiEJjAak2zcOoh0CKv2
 l//fjuP+bLS1xfKpQ6k+JUvN/Qd1C2L+5gO5dKtNS7KHjwykZxsbUMZGweogp0QWvv1ouWK1RkM
 edrlTmc5rBWk0GRlzipMDnblbicNLLLvEmPuCslFluDmjgp4X5Vbqf3c4HI7o/yypN3ZFDHRPw+
 xc4RL9YvJ499Lw3ZxCJ84j8Pddce8wkfcz9/iMmOkY0gx0OEu1iWzV1i1LzzT1l9Kybf9BjCtxM
 qGBDdiP9kF+yx69BvInz1ygpOBXlWmpyhKvMyTBM5bhhiCcp7EnGIPL5Oc3KRb9z0aWApu3NBEE
 LVMH4/mKnSZkcd6fdYkZigLC0tIHJA==
X-Proofpoint-GUID: ElDVdwQMIJGeMO1D5OA5YEuJHl2C0uO6
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=lidong.chen@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 21 Oct 2025 21:42:18 -0400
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

QSBVQUYgb2NjdXJzIGluIGdydWJfbmV0X25ldHdvcmtfbGV2ZWxfaW50ZXJmYWNlX3VucmVnaXN0
ZXIoKQp3aGVuIGludGVyLT5uYW1lIGlzIGFjY2Vzc2VkIGFmdGVyIGJlaW5nIGZyZWVkIGluIGdy
dWJfY21kX2Jvb3RwKCkuCkZpeCBpdCBieSBkZWZlcnJpbmcgZ3J1Yl9mcmVlKGlmYWNlc1tqXS5u
YW1lKSB1bnRpbCBhZnRlcgpncnViX25ldF9uZXR3b3JrX2xldmVsX2ludGVyZmFjZV91bnJlZ2lz
dGVyKCkgY29tcGxldGVzLgoKU2lnbmVkLW9mZi1ieTogTGlkb25nIENoZW4gPGxpZG9uZy5jaGVu
QG9yYWNsZS5jb20+Ci0tLQogZ3J1Yi1jb3JlL25ldC9ib290cC5jIHwgNyArKysrKy0tCiAxIGZp
bGUgY2hhbmdlZCwgNSBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBh
L2dydWItY29yZS9uZXQvYm9vdHAuYyBiL2dydWItY29yZS9uZXQvYm9vdHAuYwppbmRleCAyZjQ1
YTNjYzIuLmZhMzgzNGY2MyAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL25ldC9ib290cC5jCisrKyBi
L2dydWItY29yZS9uZXQvYm9vdHAuYwpAQCAtOTAxLDE0ICs5MDEsMTcgQEAgZ3J1Yl9jbWRfYm9v
dHAgKHN0cnVjdCBncnViX2NvbW1hbmQgKmNtZCBfX2F0dHJpYnV0ZV9fICgodW51c2VkKSksCiAg
IGVyciA9IEdSVUJfRVJSX05PTkU7CiAgIGZvciAoaiA9IDA7IGogPCBuY2FyZHM7IGorKykKICAg
ICB7Ci0gICAgICBncnViX2ZyZWUgKGlmYWNlc1tqXS5uYW1lKTsKICAgICAgIGlmICghaWZhY2Vz
W2pdLnByZXYpCi0JY29udGludWU7CisJeworCSAgZ3J1Yl9mcmVlIChpZmFjZXNbal0ubmFtZSk7
CisJICBjb250aW51ZTsKKwl9CiAgICAgICBncnViX2Vycm9yX3B1c2ggKCk7CiAgICAgICBncnVi
X25ldF9uZXR3b3JrX2xldmVsX2ludGVyZmFjZV91bnJlZ2lzdGVyICgmaWZhY2VzW2pdKTsKICAg
ICAgIGVyciA9IGdydWJfZXJyb3IgKEdSVUJfRVJSX0ZJTEVfTk9UX0ZPVU5ELAogCQkJTl8oImNv
dWxkbid0IGF1dG9jb25maWd1cmUgJXMiKSwKIAkJCWlmYWNlc1tqXS5jYXJkLT5uYW1lKTsKKyAg
ICAgIGdydWJfZnJlZSAoaWZhY2VzW2pdLm5hbWUpOwogICAgIH0KIAogICBncnViX2ZyZWUgKGlm
YWNlcyk7Ci0tIAoyLjQzLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0
cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
