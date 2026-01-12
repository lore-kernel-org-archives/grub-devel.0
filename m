Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 29299C9EC90
	for <grub-devel@archiver.kernel.org>; Mon, 12 Jan 2026 13:31:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vfHzG-0004Lb-3A; Mon, 12 Jan 2026 08:29:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vfHz9-0004B8-MG
 for grub-devel@gnu.org; Mon, 12 Jan 2026 08:29:31 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vfHz6-0004ca-Tc
 for grub-devel@gnu.org; Mon, 12 Jan 2026 08:29:30 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 60BKjCEL013535;
 Mon, 12 Jan 2026 13:29:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=9Gpg1BsldrSsCqEqMLDLk7nHftpaaREx1/BPeQiXM
 gQ=; b=ooFOPJglLa6wa5QzN7ziODrWqGKUKJPVcSdkmgfmuldnYk9TgrRUtenN0
 LDzGY1dRiZuG+F6ZUS3gVCO4qU89Usfc6y/10Dcg9Lk6RIE1A1F0iUgb34R66haP
 17UMuIMIMSOb+HQJYCMBcSjxweE7Z0OwGFj7BGaMwqyvAy7Swe++TPT7i++Io1Qo
 FAslmXAGu/biB66TcepRYE3l2mSUONFRFZ2LFtPcXY/t7aN0tVN35rTOJfV55pcO
 nrjWhG3kXEcTIBH43V00H7VQw8VAfjCsqMF5gVLySPQxTUk57jWQI5ExyAnNFvWv
 HCd9jKz4xBAYtqQTjQS8gCzheDIMQ==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4bkedspxd7-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 12 Jan 2026 13:29:26 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 60CAM81R025848;
 Mon, 12 Jan 2026 13:29:25 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4bm2kk62e4-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 12 Jan 2026 13:29:25 +0000
Received: from smtpav04.fra02v.mail.ibm.com (smtpav04.fra02v.mail.ibm.com
 [10.20.54.103])
 by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 60CDTLbO61538662
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 12 Jan 2026 13:29:21 GMT
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id E85C720043;
 Mon, 12 Jan 2026 13:29:20 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 02B9020040;
 Mon, 12 Jan 2026 13:29:20 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.43.53.214])
 by smtpav04.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 12 Jan 2026 13:29:19 +0000 (GMT)
From: Avnish Chouhan <avnish@linux.ibm.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, Avnish Chouhan <avnish@linux.ibm.com>
Subject: [PATCH v3] ieee1275 : Add a check for invalid partition number
Date: Mon, 12 Jan 2026 18:59:00 +0530
Message-ID: <20260112132900.23648-1-avnish@linux.ibm.com>
X-Mailer: git-send-email 2.50.1
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYwMTEyMDEwNyBTYWx0ZWRfX3+Cj7J1xItC5
 1dzXgO2Wq6UmbVWg542Bpt2Da8Ybi2uDITpFFoXRUXdyXpnKm3PwJXUub7QCmul6TSzp9KnwqFC
 tNj44gQUl7n4gZTxGupDt7DS18YFrDfgqUzR5z3MGHi1bMS4jsmKhB8ojhjFEisiEEgoLYSxH7h
 qZYocRSsQRJo65NDaepPgZo0p9kK4HytlrlH7n/9nHxR9SFMeAnBvciGn+MO9D4hEzKtH1Hb020
 16DNaYW6DZKKw7wMKyKRs48LSRZI4Gj/4JEnvkG7XlYLTmZmcxTqa6OZVsOXonzURckB947g+h6
 L/k/jLqxenSJdtQ3ksDzEQpR6eWWbWPZw+aig4okb48V4sV7anHlOZApdWTdRKytN1VpXE6X4d2
 DSyrBmUP1FC5ITtL2fx9bjaqa83pCdPW3mbl8jRPiFfBz/1lU48JefNJ9pFrjiCMiWP+/AbSNMU
 NBjXEkkmDRzwT8j24NA==
X-Proofpoint-GUID: mjovtCl6_I4khRXVsybg8uTxKzlry7WT
X-Authority-Analysis: v=2.4 cv=WLJyn3sR c=1 sm=1 tr=0 ts=6964f736 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=vUbySO9Y5rIA:10 a=VkNPw1HP01LnGYTKEx00:22 a=VnNF1IyMAAAA:8
 a=kCfvZJGldO2mi53t-5YA:9
X-Proofpoint-ORIG-GUID: mjovtCl6_I4khRXVsybg8uTxKzlry7WT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2026-01-12_04,2026-01-09_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 malwarescore=0 phishscore=0 suspectscore=0
 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2512120000
 definitions=main-2601120107
Received-SPF: pass client-ip=148.163.158.5; envelope-from=avnish@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QWRkaW5nIGEgY2hlY2sgZm9yIGludmFsaWQgcGFydGl0aW9uIG51bWJlci4gZ3J1Yl9zdHJ0b3Vs
KCkgY2FuIGZhaWwKaW4gc2V2ZXJhbCBzY2VuYXJpb3MgbGlrZSBpbnZhbGlkIGlucHV0LCBvdmVy
ZmxvdywgZXRjIHdpbGwgcmVzdWx0IGluCmFuIGludmFsaWQgcGFydGl0aW9uIG51bWJlciB3aGlj
aCBjb3VsZCBsZWFkIHRvIGFuIHVuZGVmaW5lZCBiZWhhdmlvci4KClNpZ25lZC1vZmYtYnk6IEF2
bmlzaCBDaG91aGFuIDxhdm5pc2hAbGludXguaWJtLmNvbT4KLS0tCiBncnViLWNvcmUva2Vybi9p
ZWVlMTI3NS9vcGVuZncuYyB8IDE3ICsrKysrKysrKysrKysrKy0tCiAxIGZpbGUgY2hhbmdlZCwg
MTUgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUv
a2Vybi9pZWVlMTI3NS9vcGVuZncuYyBiL2dydWItY29yZS9rZXJuL2llZWUxMjc1L29wZW5mdy5j
CmluZGV4IDNiNDkyZGQuLmY4YWU1MTUgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9rZXJuL2llZWUx
Mjc1L29wZW5mdy5jCisrKyBiL2dydWItY29yZS9rZXJuL2llZWUxMjc1L29wZW5mdy5jCkBAIC01
MTIsNyArNTEyLDIwIEBAIGdydWJfaWVlZTEyNzVfZW5jb2RlX2Rldm5hbWUgKGNvbnN0IGNoYXIg
KnBhdGgpCiAgICAgfQogICBpZiAocGFydGl0aW9uICYmIHBhcnRpdGlvblswXSkKICAgICB7Ci0g
ICAgICB1bnNpZ25lZCBpbnQgcGFydG5vID0gZ3J1Yl9zdHJ0b3VsIChwYXJ0aXRpb24sIDAsIDAp
OworICAgICAgY2hhciAqZW5kcHRyOworCisgICAgICB1bnNpZ25lZCBsb25nIHBhcnRubyA9IGdy
dWJfc3RydG91bCAocGFydGl0aW9uLCAmZW5kcHRyLCAwKTsKKyAgICAgIGdydWJfZXJybm8gPSBH
UlVCX0VSUl9OT05FOworCisgICAgICBpZiAoKmVuZHB0ciAhPSAnXDAnIHx8IHBhcnRubyA+IDY1
NTM1IHx8CisgICAgICAgICAgKHBhcnRubyA9PSAwICYmICEgZ3J1Yl9pZWVlMTI3NV90ZXN0X2Zs
YWcgKEdSVUJfSUVFRTEyNzVfRkxBR18wX0JBU0VEX1BBUlRJVElPTlMpKSkKKyAgICAgICAgewor
ICAgICAgICAgIGdydWJfZnJlZSAocGFydGl0aW9uKTsKKyAgICAgICAgICBncnViX2ZyZWUgKGRl
dmljZSk7CisgICAgICAgICAgZ3J1Yl9mcmVlIChlbmNvZGluZyk7CisgICAgICAgICAgZ3J1Yl9l
cnJvciAoR1JVQl9FUlJfQkFEX0FSR1VNRU5ULCBOXygiaW52YWxpZCBwYXJ0aXRpb24gbnVtYmVy
IikpOworICAgICAgICAgIHJldHVybiBOVUxMOworICAgICAgICB9CiAKICAgICAgICpvcHRyKysg
PSAnLCc7CiAKQEAgLTUyMCw3ICs1MzMsNyBAQCBncnViX2llZWUxMjc1X2VuY29kZV9kZXZuYW1l
IChjb25zdCBjaGFyICpwYXRoKQogCS8qIEdSVUIgcGFydGl0aW9uIDEgaXMgT0YgcGFydGl0aW9u
IDAuICAqLwogCXBhcnRubysrOwogCi0gICAgICBncnViX3NucHJpbnRmIChvcHRyLCBzaXplb2Yg
KCJYWFhYWFhYWFhYWFgiKSwgIiVkIiwgcGFydG5vKTsKKyAgICAgIGdydWJfc25wcmludGYgKG9w
dHIsIHNpemVvZiAoIlhYWFhYWFhYWFhYWCIpLCAiJWx1IiwgcGFydG5vKTsKICAgICB9CiAgIGVs
c2UKICAgICAqb3B0ciA9ICdcMCc7Ci0tIAoyLjUwLjEgKEFwcGxlIEdpdC0xNTUpCgoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWls
aW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2dydWItZGV2ZWwK
