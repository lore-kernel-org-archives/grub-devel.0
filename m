Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D4643C5B543
	for <grub-devel@archiver.kernel.org>; Tue, 10 Jun 2025 15:23:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uP0oO-00012b-RS; Tue, 10 Jun 2025 11:22:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1uP0ld-0000lR-H5
 for grub-devel@gnu.org; Tue, 10 Jun 2025 11:20:01 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1uP0lb-0003LA-JI
 for grub-devel@gnu.org; Tue, 10 Jun 2025 11:20:01 -0400
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 55AEXdNV031132
 for <grub-devel@gnu.org>; Tue, 10 Jun 2025 15:19:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=corp-2025-04-25; bh=2yTvP
 VaSd/g12WAsUKUjJMuDVZ2kLiml6GSRPPUaUkI=; b=olOmPLEvKba+HISQsmTLg
 Oty34ydonyPNka6yGaTGpBF375SyrODHa9jp5Ykiy8OI62ci6YrQZZoZuCj7pqzB
 40QI1w/vSoZcamxUPPZCdBklIlJc8ZmF16McjGPlCJEkA6kpmoR7fbn1KCYr+3Qf
 scPJ96xVTVeMmr3qTPSFZYivTIshswmTfKlMg1kJumJxuZ9K9dq0c0Oq3Uqz5Hzd
 pV9pj9a/5coz0sVphUNlqdpzudjAPFF9HKRmpE58AV6RbQ9vSu6rRk+8wYLtY0Zs
 lpCw3q4XYilmR+PLLAFA11n6E+Ol23tAHqnnjai5csQi5xPv4qW76R7aksKq2lJs
 A==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 474dywvf95-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 10 Jun 2025 15:19:55 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 55AEWgdV020981
 for <grub-devel@gnu.org>; Tue, 10 Jun 2025 15:19:54 GMT
Received: from pps.reinject (localhost [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 474bvf47as-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 10 Jun 2025 15:19:54 +0000
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 55AFJsbS031560
 for <grub-devel@gnu.org>; Tue, 10 Jun 2025 15:19:54 GMT
Received: from localhost
 (alecbro-ol8.allregionaliads.osdevelopmeniad.oraclevcn.com [100.100.253.16])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTP id
 474bvf47ap-1; Tue, 10 Jun 2025 15:19:53 +0000
To: grub-devel@gnu.org
Subject: [PATCH 2/2] gnulib/regexec: Fix resource leak
Date: Tue, 10 Jun 2025 15:19:45 +0000
Message-Id: <20250610151945.2533808-3-alec.r.brown@oracle.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <20250610151945.2533808-1-alec.r.brown@oracle.com>
References: <20250610151945.2533808-1-alec.r.brown@oracle.com>
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-06-10_07,2025-06-10_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 mlxscore=0 mlxlogscore=999
 bulkscore=0 adultscore=0 suspectscore=0 malwarescore=0 phishscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2505160000
 definitions=main-2506100123
X-Authority-Analysis: v=2.4 cv=fdaty1QF c=1 sm=1 tr=0 ts=68484d1b b=1 cx=c_pps
 a=qoll8+KPOyaMroiJ2sR5sw==:117 a=qoll8+KPOyaMroiJ2sR5sw==:17
 a=6IFa9wvqVegA:10 a=yPCof4ZbAAAA:8 a=RZfReScygg9r-pDAmSQA:9 cc=ntf
 awl=host:13207
X-Proofpoint-ORIG-GUID: kjn-orEgzcEuseGKM2Z2vIMaRZAK3kif
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNjEwMDEyMSBTYWx0ZWRfX8mZtGHORK479
 Bbwl1EvYBnjS4DzHVACWGv0dgZnRJ21YE6wKZjiYE4Wze90CzOm/vIxbrB8WDUkCGfd9CJIS70h
 AZCSw7aHFN6+WUd7KPETHWsnVqYVkVWkH4J4JHM5+Ld7osLKQwbb6lR241HHroK8uM/nsD8/jo4
 Ta4QWxdl80SZemF3pkpeDytBP3TkxQHcgChT6qbNtSeW/gHJY6a2k8nEwOB9FfXj/J/BdUa+Ale
 Qd5+f/X5HbFHD7KF+MWJxQtFEQJx4AXoQqAnKt4QOf8DImZHWEYJpHZ2t7ndyyDRxdC/+eLP7lE
 3flsr/IY4HYek0hKSocAw4pZ5eoxmRXRIVikqIy6Vt1JvNIZu9c4Zb5dPSEl1iinOUQUhRNORPg
 Yjwht7sTTn7+LAzp2DbMlxrhIoIlFiR23nUluk6ReHRH4L8RZ57/6UnAEq3EaVgFG5oVY1PB
X-Proofpoint-GUID: kjn-orEgzcEuseGKM2Z2vIMaRZAK3kif
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=alec.r.brown@oracle.com; helo=mx0a-00069f02.pphosted.com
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
From: Alec Brown via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Alec Brown <alec.r.brown@oracle.com>, daniel.kiper@oracle.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SW4gdGhlIGZ1bmN0aW9uIG1lcmdlX3N0YXRlX3dpdGhfbG9nKCksIG1lbW9yeSBpcyBhbGxvY2F0
ZWQgZm9yIHRoZSB2YXJpYWJsZQpuZXh0X25vZGVzIHdoZW4gY3JlYXRpbmcgYSB1bmlvbiBvZiB0
aGUgdmFyaWFibGVzIHRhYmxlX25vZGVzIGFuZCBsb2dfbm9kZXMuCkhvd2V2ZXIsIGlmIG5leHRf
c3RhdGUtPmVudHJhbmNlX25vZGVzIGlzIE5VTEwsIHRoZW4gdGFibGVfbm9kZXMgYmVjb21lcyBO
VUxMCmFuZCB3ZSBzdGlsbCBhbGxvY2F0ZSBtZW1vcnkgdG8gY29weSB0aGUgY29udGVudCBvZiBs
b2dfbm9kZXMuIFRoaXMgY2FuIGNhdXNlIGEKcmVzb3VyY2UgbGVhayBzaW5jZSB3ZSBvbmx5IGZy
ZWUgdGhlIG1lbW9yeSBmb3IgbmV4dF9ub2RlcyBpZiB0YWJsZV9ub2RlcyBpc24ndApOVUxMLiBU
byBwcmV2ZW50IHRoaXMsIHdlIG5lZWQgdG8gY2hlY2sgdGhhdCBuZXh0X3N0YXRlLT5lbnRyYW5j
ZV9ub2RlcyBpc24ndApOVUxMIGJlZm9yZSBhbGxvY2F0aW5nIG1lbW9yeSBmb3IgdGhlIHVuaW9u
LgoKVGhpcyBpc3N1ZSBoYXMgYmVlbiBmaXhlZCBpbiB0aGUgbGF0ZXN0IHZlcnNpb24gb2YgZ251
bGliIGFuZCBJJ3ZlIGJhY2twb3J0ZWQKdGhpcyBjaGFuZ2UgdG8gbWFpbnRhaW4gY29uc2lzdGVu
Y3kuCgpUaGlzIGlzc3VlIHdhcyBmb3VuZCBieSBhIENvdmVyaXR5IFNjYW4gb2YgR1JVQjIgdW5k
ZXIgdGhlIGZvbGxvd2luZyBDSUQ6CkNJRDogNDczODg3CgpTaWduZWQtb2ZmLWJ5OiBBbGVjIEJy
b3duIDxhbGVjLnIuYnJvd25Ab3JhY2xlLmNvbT4KLS0tCiBib290c3RyYXAuY29uZiAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICB8ICA0ICsrKy0KIGNvbmYvTWFrZWZpbGUu
ZXh0cmEtZGlzdCAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHwgIDEgKwogLi4uL2dudWxp
Yi1wYXRjaGVzL2ZpeC1yZWdleGVjLXJlc291cmNlLWxlYWsucGF0Y2ggICAgfCAxMSArKysrKysr
KysrKwogMyBmaWxlcyBjaGFuZ2VkLCAxNSBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCiBj
cmVhdGUgbW9kZSAxMDA2NDQgZ3J1Yi1jb3JlL2xpYi9nbnVsaWItcGF0Y2hlcy9maXgtcmVnZXhl
Yy1yZXNvdXJjZS1sZWFrLnBhdGNoCgpkaWZmIC0tZ2l0IGEvYm9vdHN0cmFwLmNvbmYgYi9ib290
c3RyYXAuY29uZgppbmRleCA3YTQ2NGEyODkuLjdjZDM3NWJhOSAxMDA2NDQKLS0tIGEvYm9vdHN0
cmFwLmNvbmYKKysrIGIvYm9vdHN0cmFwLmNvbmYKQEAgLTg0LDcgKzg0LDkgQEAgYm9vdHN0cmFw
X3Bvc3RfaW1wb3J0X2hvb2sgKCkgewogICAjIEluc3RlYWQgb2YgcGF0Y2hpbmcgb3VyIGdudWxp
YiBhbmQgdGhlcmVmb3JlIG1haW50YWluaW5nIGEgZm9yaywgc3VibWl0CiAgICMgY2hhbmdlcyB0
byBnbnVsaWIgYW5kIHVwZGF0ZSB0aGUgaGFzaCBhYm92ZSB3aGVuIHRoZXkndmUgbWVyZ2VkLiAg
RG8gbm90CiAgICMgYWRkIG5ldyBwYXRjaGVzIGhlcmUuCi0gIGZvciBwYXRjaG5hbWUgaW4gZml4
LXdpZHRoIGZpeC1yZWdjb21wLXJlc291cmNlLWxlYWs7IGRvCisgIGZvciBwYXRjaG5hbWUgaW4g
Zml4LXdpZHRoIFwKKyAgICAgIGZpeC1yZWdjb21wLXJlc291cmNlLWxlYWsgXAorICAgICAgZml4
LXJlZ2V4ZWMtcmVzb3VyY2UtbGVhazsgZG8KICAgICBwYXRjaCAtZCBncnViLWNvcmUvbGliL2du
dWxpYiAtcDIgXAogICAgICAgIDwgImdydWItY29yZS9saWIvZ251bGliLXBhdGNoZXMvJHBhdGNo
bmFtZS5wYXRjaCIKICAgZG9uZQpkaWZmIC0tZ2l0IGEvY29uZi9NYWtlZmlsZS5leHRyYS1kaXN0
IGIvY29uZi9NYWtlZmlsZS5leHRyYS1kaXN0CmluZGV4IDViZjNkYTQyOS4uMDdlZWUxOTU2IDEw
MDY0NAotLS0gYS9jb25mL01ha2VmaWxlLmV4dHJhLWRpc3QKKysrIGIvY29uZi9NYWtlZmlsZS5l
eHRyYS1kaXN0CkBAIC0zMSw2ICszMSw3IEBAIEVYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL2dlbmVt
dWluaXRoZWFkZXIuc2gKIAogRVhUUkFfRElTVCArPSBncnViLWNvcmUvbGliL2dudWxpYi1wYXRj
aGVzL2ZpeC13aWR0aC5wYXRjaAogRVhUUkFfRElTVCArPSBncnViLWNvcmUvbGliL2dudWxpYi1w
YXRjaGVzL2ZpeC1yZWdjb21wLXJlc291cmNlLWxlYWsucGF0Y2gKK0VYVFJBX0RJU1QgKz0gZ3J1
Yi1jb3JlL2xpYi9nbnVsaWItcGF0Y2hlcy9maXgtcmVnZXhlYy1yZXNvdXJjZS1sZWFrLnBhdGNo
CiAKIEVYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQKIEVYVFJBX0RJU1QgKz0g
Z3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtZ3J1Yi9tcGkvZ2VuZXJpYwpkaWZmIC0tZ2l0IGEvZ3J1
Yi1jb3JlL2xpYi9nbnVsaWItcGF0Y2hlcy9maXgtcmVnZXhlYy1yZXNvdXJjZS1sZWFrLnBhdGNo
IGIvZ3J1Yi1jb3JlL2xpYi9nbnVsaWItcGF0Y2hlcy9maXgtcmVnZXhlYy1yZXNvdXJjZS1sZWFr
LnBhdGNoCm5ldyBmaWxlIG1vZGUgMTAwNjQ0CmluZGV4IDAwMDAwMDAwMC4uZjQ5MGUwNWZiCi0t
LSAvZGV2L251bGwKKysrIGIvZ3J1Yi1jb3JlL2xpYi9nbnVsaWItcGF0Y2hlcy9maXgtcmVnZXhl
Yy1yZXNvdXJjZS1sZWFrLnBhdGNoCkBAIC0wLDAgKzEsMTEgQEAKKy0tLSBhL2xpYi9yZWdleGVj
LmMKKysrKyBiL2xpYi9yZWdleGVjLmMKK0BAIC0yMjcwLDcgKzIyNzAsNyBAQCBtZXJnZV9zdGF0
ZV93aXRoX2xvZyAocmVnX2VycmNvZGVfdCAqZXJyLCByZV9tYXRjaF9jb250ZXh0X3QgKm1jdHgs
CisgCSB0aGVzZSBkZXN0aW5hdGlvbnMgYW5kIHRoZSByZXN1bHRzIG9mIHRoZSB0cmFuc2l0aW9u
IHRhYmxlLiAgKi8KKyAgICAgICBwc3RhdGUgPSBtY3R4LT5zdGF0ZV9sb2dbY3VyX2lkeF07Cisg
ICAgICAgbG9nX25vZGVzID0gcHN0YXRlLT5lbnRyYW5jZV9ub2RlczsKKy0gICAgICBpZiAobmV4
dF9zdGF0ZSAhPSBOVUxMKQorKyAgICAgIGlmIChuZXh0X3N0YXRlICE9IE5VTEwgJiYgbmV4dF9z
dGF0ZS0+ZW50cmFuY2Vfbm9kZXMgIT0gTlVMTCkKKyAJeworIAkgIHRhYmxlX25vZGVzID0gbmV4
dF9zdGF0ZS0+ZW50cmFuY2Vfbm9kZXM7CisgCSAgKmVyciA9IHJlX25vZGVfc2V0X2luaXRfdW5p
b24gKCZuZXh0X25vZGVzLCB0YWJsZV9ub2RlcywKLS0gCjIuMjcuMAoKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
