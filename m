Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 83A13C5B543
	for <grub-devel@archiver.kernel.org>; Tue, 10 Jun 2025 15:23:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uP0oQ-00012f-FQ; Tue, 10 Jun 2025 11:22:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1uP0le-0000lm-P5
 for grub-devel@gnu.org; Tue, 10 Jun 2025 11:20:02 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1uP0lb-0003Kz-JZ
 for grub-devel@gnu.org; Tue, 10 Jun 2025 11:20:02 -0400
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 55AEXdhG006193
 for <grub-devel@gnu.org>; Tue, 10 Jun 2025 15:19:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=corp-2025-04-25; bh=elbnEEtWsEJmOamcEtXxyZXKWpuGS
 PM8YfFQPxkLqOw=; b=XsdLa36LjPp2JReE2vvl4XKXuG9PJGa3/QF1YKlrZFa3K
 dl5L4qfif3rs1PW+iTYhXL9H6bt7zbXmyInHJ30Jw6eH0useBoEHiS0OxyVOfIKT
 35WmVCHgw7iKpn8K5Xay3iSrvopJbs/gn9C2vEV6yiOi7AveWAwTFqxfM3G+EXLE
 Dm2Zl63cVZ7n4wr/+bt8VTjPjdWSGdm508pdhgdVu06L1TkggEee8ySnj2hbT/TL
 Q2j9fYN2iRdS0NYdEuGLLItB4GTvduh+MUehR0E+sqkM38REQ/Ovhf0NMSki0GS2
 iifEIlfOIXWgSCwS3Tl82jvUKv0JTg2spHaxK7r4Q==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 474dad4dm5-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 10 Jun 2025 15:19:55 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 55AFI6hQ020720
 for <grub-devel@gnu.org>; Tue, 10 Jun 2025 15:19:53 GMT
Received: from pps.reinject (localhost [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 474bv9k7rf-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 10 Jun 2025 15:19:53 +0000
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 55AFJrlA002637
 for <grub-devel@gnu.org>; Tue, 10 Jun 2025 15:19:53 GMT
Received: from localhost
 (alecbro-ol8.allregionaliads.osdevelopmeniad.oraclevcn.com [100.100.253.16])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTP id
 474bv9k7r1-1; Tue, 10 Jun 2025 15:19:53 +0000
To: grub-devel@gnu.org
Subject: [PATCH 0/2] Fix resource leaks in gnulib
Date: Tue, 10 Jun 2025 15:19:43 +0000
Message-Id: <20250610151945.2533808-1-alec.r.brown@oracle.com>
X-Mailer: git-send-email 2.27.0
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-06-10_07,2025-06-10_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 mlxlogscore=843 bulkscore=0
 malwarescore=0 suspectscore=0 spamscore=0 phishscore=0 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2505160000
 definitions=main-2506100123
X-Proofpoint-ORIG-GUID: d2uxeIU_4JXsxtb-HJ8b6ia4RRxdisGY
X-Authority-Analysis: v=2.4 cv=EJwG00ZC c=1 sm=1 tr=0 ts=68484d1b b=1 cx=c_pps
 a=zPCbziy225d3KhSqZt3L1A==:117 a=zPCbziy225d3KhSqZt3L1A==:17
 a=6IFa9wvqVegA:10 a=eeuQqoms6WfFjxDuJvwA:9 cc=ntf awl=host:13206
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNjEwMDEyMiBTYWx0ZWRfX+hBWY/14Z6s8
 bREqZj3K4wzLs5KS7xZLnF15CXrxG5mUt/rNPwsJGmymRwgVTRf8MUghN7DK2UwSQ/4ajz6/eHm
 LfQMGCrguVVWoWeWVKvs4ZPMxqzikAZQftI2nh8QPKTx/1IBNFOzprQVnww0tTptZ3OKesGfS5r
 QZ29G4C1wrVfNna8Emz2MNIk40wzkxDcEplBhVYkQ7KkRdtG+MnAiS/8d03RaMe3EnxsIBZromc
 rCrEfloxj0bims9zs+60X+kbcLmaFY+2AvnZeCt0CTMpXTVFCLACUQMqh0CqmtX122UcvL5BcTX
 0Ql4/Uc++0Eb3wbcdP0tgpAGOZwVnjmkaUaNcJyezvIoFAJq0CIBkVxldPgKmO3cGupd5tsmm5r
 WviRNE8TGjVydPIYbFgbVYqvWTHpnGNkoH0mPenfaKqftWbuEvDRvl91TQ3zb78e8FSUKDxT
X-Proofpoint-GUID: d2uxeIU_4JXsxtb-HJ8b6ia4RRxdisGY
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

Q292ZXJpdHkgZm91bmQgYSBjb3VwbGUgcmVzb3VyY2UgbGVha3MgaW4gZ251bGliIGNvZGUgdGhh
dCB0aGUgR1JVQiBpcyB1c2luZy4KVGhlc2UgZml4ZXMgaGF2ZSBiZWVuIG1hZGUgaW4gdGhlIGxh
dGVzdCB2ZXJzaW9uIG9mIGdudWxpYiBhbmQgSSd2ZSBiYWNrcG9ydGVkCnRoZXNlIGNoYW5nZXMg
dG8gbWFpbnRhaW4gY29uc2lzdGVuY3kuCgpUaGlzIHBhdGNoIHNldCBmaXhlcyB0aGUgZm9sbG93
aW5nIENJRHM6CkNJRDogNDczODY5CkNJRDogNDczODg3CkNJRDogNDczODg4CgpBbGVjIEJyb3du
ICgyKToKICAgICAgZ251bGliL3JlZ2NvbXA6IEZpeCByZXNvdXJjZSBsZWFrCiAgICAgIGdudWxp
Yi9yZWdleGVjOiBGaXggcmVzb3VyY2UgbGVhawoKIGJvb3RzdHJhcC5jb25mICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICB8ICAgNyArKy0KIGNvbmYvTWFrZWZp
bGUuZXh0cmEtZGlzdCAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICB8ICAgMiAr
CiBncnViLWNvcmUvbGliL2dudWxpYi1wYXRjaGVzL2ZpeC1yZWdjb21wLXJlc291cmNlLWxlYWsu
cGF0Y2ggfCAxMTAgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
KysrCiBncnViLWNvcmUvbGliL2dudWxpYi1wYXRjaGVzL2ZpeC1yZWdleGVjLXJlc291cmNlLWxl
YWsucGF0Y2ggfCAgMTEgKysrKysKIDQgZmlsZXMgY2hhbmdlZCwgMTI5IGluc2VydGlvbnMoKyks
IDEgZGVsZXRpb24oLSkKCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
