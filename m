Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 36AF0CCD1BB
	for <grub-devel@archiver.kernel.org>; Wed, 22 Oct 2025 01:42:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vBNrn-0000xV-OF; Tue, 21 Oct 2025 21:42:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1vBJm8-0006Or-Uz
 for grub-devel@gnu.org; Tue, 21 Oct 2025 17:20:13 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1vBJm6-0004rL-Sh
 for grub-devel@gnu.org; Tue, 21 Oct 2025 17:20:12 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 59LHYgOb032124
 for <grub-devel@gnu.org>; Tue, 21 Oct 2025 21:20:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=corp-2025-04-25; bh=44xRi
 QZkXyGyj642+FcQNvRVXyfvzJrhJdmkY3gY5Wc=; b=O9wFgecuvA1cyNa9m/evJ
 D4FvziLlRBtJL8/o9IncYsWyEOhla0sk7ZgSSlU4et2VSTjU/NSpecvSvIjEie+2
 GDYilZCZFdIhtg0EnHKHPCc1S/qTJwxSYFDi7sNvoQIhK6rhokiE5OD5Ko8txZPf
 NQHqZk8mMrsibQEALjIM29zrrJ5PdxTdJLk3EjUceZfhLsR8zjRi0za6F+3eqBnt
 +0tyCYUk5v0A5g0aJYujRV/MfUpDn1zNZDcxWDHqnWU6MP+y/FouWIUtaA1uDw1v
 5Dr+ScXSTSA7SsQAXPx18FLKZXe3HuWqbO4WC7mv7/pn697232YURKw+RxehnrKR
 w==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 49v2ypxfgd-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 21 Oct 2025 21:20:07 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 59LJRQKj025420
 for <grub-devel@gnu.org>; Tue, 21 Oct 2025 21:20:07 GMT
Received: from pps.reinject (localhost [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 49v1bcc8p9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 21 Oct 2025 21:20:06 +0000
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 59LLK6MR028342
 for <grub-devel@gnu.org>; Tue, 21 Oct 2025 21:20:06 GMT
Received: from localhost
 (lidochen-ol8-1.allregionaliads.osdevelopmeniad.oraclevcn.com
 [100.100.250.72])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTP id
 49v1bcc8nm-1; Tue, 21 Oct 2025 21:20:06 +0000
To: grub-devel@gnu.org, daniel.kiper@oracle.com, ross.philipson@oracle.com,
 alec.r.brown@oracle.com
Subject: [PATCH 2/2] net/dns: Prevent UAF and double free
Date: Tue, 21 Oct 2025 21:20:04 +0000
Message-Id: <20251021212004.307168-3-lidong.chen@oracle.com>
X-Mailer: git-send-email 2.39.3
In-Reply-To: <20251021212004.307168-1-lidong.chen@oracle.com>
References: <20251021212004.307168-1-lidong.chen@oracle.com>
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-21_03,2025-10-13_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 mlxscore=0 spamscore=0
 adultscore=0 suspectscore=0 malwarescore=0 mlxlogscore=856 phishscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2510020000
 definitions=main-2510210173
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMDE4MDAyMyBTYWx0ZWRfX71nTlMBXoG8j
 GEgfoKLj7z3zhGo38DZn1JttjaiCf/ECwPWj1E4On+s1E1Kv6KK4MVy/Apq1V+X1imNXGm9vlxn
 1hm4p5QSB6AMCGiPwBspQ0UCKBzXhKpeKhBt5NtL/qnkPAu1hCwgCq8/n/Vu+JS+MzxjwnXg5rO
 bEdHVtIBEK6l90UtO1lbXiHPzGQCegg/XGVEuKKgsrb6UZAcgy0FdHBFaCjwvf5bsk465II4cqT
 5xUgPSzvq/6fDLPZdsAc2hf3GEu83HnTKGU7o8gpxKY/O8OPGbY2ozjC7CaPyxOGoNk5zqBV44g
 M7cj30pCBMiexbKo0CFJYd6qCFzxs6q0GbZDucKOCFrLcB5GPAttTtusuFuHbDaMEKJk1zpPbjr
 RlF+6y7cWAK4PodCNuuUIOq02FK06A==
X-Proofpoint-GUID: abZR-cY2pZDRRbPalvsN-ab34Hs4WvNb
X-Authority-Analysis: v=2.4 cv=Db8aa/tW c=1 sm=1 tr=0 ts=68f7f908 cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=x6icFKpwvdMA:10 a=VkNPw1HP01LnGYTKEx00:22 a=yPCof4ZbAAAA:8
 a=kWIlt_wfX7wkJdVmhPUA:9 a=zZCYzV9kfG8A:10
X-Proofpoint-ORIG-GUID: abZR-cY2pZDRRbPalvsN-ab34Hs4WvNb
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

SW4gcmVjdl9ob29rKCksICpkYXRhLT5hZGRyZXNzZXMgaXMgZnJlZWQgd2l0aG91dCBiZWluZyBz
ZXQgdG8gTlVMTC4KU2luY2UgKmRhdGEtPmFkZHJlc3NlcyBjYW4gYmUgY2FjaGVkIGluIGRuc19j
YWNoZVtoXS5hZGRyZXNzZXMsIHRoaXMKY2FuIGxlYWQgdG8gVUFGIG9yIGRvdWJsZSBmcmVlIGlm
IGRuc19jYWNoZVtoXS5hZGRyZXNzZXMgaXMgYWNjZXNzZWQKb3IgY2xlYXJlZCBsYXRlci4KClRo
ZSBmaXggc2V0cyAqZGF0YS0+YWRkcmVzc2VzIHRvIE5VTEwgYWZ0ZXIgZnJlZWluZyB0byBhdm9p
ZCBkYW5nbGluZwpwb2ludGVyLgoKU2lnbmVkLW9mZi1ieTogTGlkb25nIENoZW4gPGxpZG9uZy5j
aGVuQG9yYWNsZS5jb20+Ci0tLQogZ3J1Yi1jb3JlL25ldC9kbnMuYyB8IDUgKysrKy0KIDEgZmls
ZSBjaGFuZ2VkLCA0IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9n
cnViLWNvcmUvbmV0L2Rucy5jIGIvZ3J1Yi1jb3JlL25ldC9kbnMuYwppbmRleCBmMjBjZDZmODMu
LmJlZjY5N2Q5OCAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL25ldC9kbnMuYworKysgYi9ncnViLWNv
cmUvbmV0L2Rucy5jCkBAIC00MjQsNyArNDI0LDEwIEBAIHJlY3ZfaG9vayAoZ3J1Yl9uZXRfdWRw
X3NvY2tldF90IHNvY2sgX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpLAogICBncnViX25ldGJ1ZmZf
ZnJlZSAobmIpOwogICBncnViX2ZyZWUgKHJlZGlyZWN0X3NhdmUpOwogICBpZiAoISpkYXRhLT5u
YWRkcmVzc2VzKQotICAgIGdydWJfZnJlZSAoKmRhdGEtPmFkZHJlc3Nlcyk7CisgICAgeworICAg
ICAgZ3J1Yl9mcmVlICgqZGF0YS0+YWRkcmVzc2VzKTsKKyAgICAgICpkYXRhLT5hZGRyZXNzZXMg
PSBOVUxMOworICAgIH0KICAgcmV0dXJuIEdSVUJfRVJSX05PTkU7CiB9CiAKLS0gCjIuNDMuMAoK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
