Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 45F6EFEFB4F
	for <grub-devel@archiver.kernel.org>; Fri, 27 Feb 2026 13:42:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vvy6u-0008S7-7j; Fri, 27 Feb 2026 08:42:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vvy6p-0008Rl-WC
 for grub-devel@gnu.org; Fri, 27 Feb 2026 08:42:24 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vvy6o-0003jy-C2
 for grub-devel@gnu.org; Fri, 27 Feb 2026 08:42:23 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 61RABiFM1405221; Fri, 27 Feb 2026 13:42:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=i4gUn81FFvwYY+WtZ8TMiqqY4TbjxOiaXSLxV2hPw
 48=; b=NcShf0ZnaQlBhWEM3lixTWuUb1IL7KM5EXLwDQT7D6THIwpLqVGazuw2s
 rONwwpKJXCCFz2QCtZlPoxiCi3O4MCtZMfZmyzZz3fREGp0nW6LZwGVEzaf9QCG4
 omkK7oQhrtoQXy6hQ0hhnCqRfNAqEMPNBCo3Lj74BADM5HmZbzl5KQmfgSofDQLv
 ZzGdEgFw6VIvgmOgQhv9Ct6LrDgvstCpNdZJV2TILsye8kGVhFy3p/MsiDWvLq6f
 KpBo8olBP5D9FkeVBJno0sIsmWzPXe80gl+/wUERFWDPLVn+qldJPlmLPD6z/79/
 leqzHNGeE7+/bxRHE1qFS6Nd++/AA==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4cf4bsby5n-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 27 Feb 2026 13:42:18 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 61RBUCkS003413;
 Fri, 27 Feb 2026 13:42:18 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4cfs8ka6ub-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 27 Feb 2026 13:42:17 +0000
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 61RDgEBB45809996
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 27 Feb 2026 13:42:14 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 4B82F20049;
 Fri, 27 Feb 2026 13:42:14 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 5BB8B20040;
 Fri, 27 Feb 2026 13:42:11 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.124.210.22])
 by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 27 Feb 2026 13:42:11 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, sridharm@linux.ibm.com, ssrish@linux.ibm.com,
 mlewando@redhat.com, phcoder@gmail.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>, stefanb@linux.ibm.com,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Subject: [PATCH] powerpc_ieee1275: Excluding the PKS for grub-emu on 32-bit
 PowerPC
Date: Fri, 27 Feb 2026 19:11:43 +0530
Message-ID: <20260227134143.72746-1-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.50.1
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: qlhytdw5Il-ZCam8FgTvpsb-ivofyzY-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYwMjI3MDEyMSBTYWx0ZWRfX0QUuL2Se+aA1
 j2+xun+bHQj1KQPn4ei2s71xTJF0+0AoDXED2dBEcmAMG8Q/gBlMXXK2mtlZyvsm1LhZMECJ8hX
 2CH1oE2mGVJxysCQD1XbHmHUknmDhIUszYg0pnoJ3fvjxwHnGj+DXq38C3o8ekr3K8tP20XDnVd
 B/6JCZwVcODdloBBzzkK0WWdG3rP06eNjonTK7wPsiTV28BAtxR0YtFs6gIu0gIoeSWhxoDL5g2
 BT5m8xDnph/6MohGiVMVk3pt/Seyix8qi1NcFzI+kCgIh+1z/slGbR/i6O1bf3TY2LVdpICeyDu
 5+h/OJ5BmbchIokys0cdBsQPZCv0eALsQfpAuTsr+3WPIZBVwYvX4ns7gKKf2jsZmON8OsZKVlL
 xDbJN7uyWXzjd2AvF+/VvAJ+n82Td4XqCP6CZ76BO9yd4D2wBXLnCUZmHbcU2d4+ngepOw9qMcJ
 ODi43gyiEeX1frHuESA==
X-Authority-Analysis: v=2.4 cv=eNceTXp1 c=1 sm=1 tr=0 ts=69a19f3b cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=HzLeVaNsDn8A:10 a=VkNPw1HP01LnGYTKEx00:22 a=Mpw57Om8IfrbqaoTuvik:22
 a=GgsMoib0sEa3-_RKJdDe:22 a=VnNF1IyMAAAA:8 a=xJv-Ig_MgooFwugiZB4A:9
X-Proofpoint-GUID: y34jmk_hu7xbsU7EiwzA_aUrNm8Hp2Lc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.51,FMLib:17.12.100.49
 definitions=2026-02-27_02,2026-02-27_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 priorityscore=1501 phishscore=0 suspectscore=0 adultscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2601150000 definitions=main-2602270121
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -15
X-Spam_score: -1.6
X-Spam_bar: -
X-Spam_report: (-1.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.706, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.401,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

Q29uZmlndXJpbmcgdGhlIGJ1aWxkIHdpdGggLS13aXRoLXBsYXRmb3JtPWVtdSBmYWlscyBvbiAz
Mi1iaXQgUG93ZXJQQyB3aXRoOgoKL3Vzci9iaW4vbGQ6IGFwcGVuZGVkc2lnLm1vZHVsZTogaW4g
ZnVuY3Rpb24gYGdydWJfbW9kX2luaXQnOgovaG9tZS9nbGF1Yml0ei9ncnViL2dydWItY29yZS9j
b21tYW5kcy9hcHBlbmRlZHNpZy9hcHBlbmRlZHNpZy5jOjE2MTU6KC50ZXh0KzB4MmFiNCk6IHVu
ZGVmaW5lZCByZWZlcmVuY2UgdG8gYGdydWJfcGtzX2dldF9rZXlzdG9yZScKL3Vzci9iaW4vbGQ6
IGFwcGVuZGVkc2lnLm1vZHVsZTogaW4gZnVuY3Rpb24gYGNyZWF0ZV9kYnNfZnJvbV9wa3MnOgov
aG9tZS9nbGF1Yml0ei9ncnViL2dydWItY29yZS9jb21tYW5kcy9hcHBlbmRlZHNpZy9hcHBlbmRl
ZHNpZy5jOjE0MDA6KC50ZXh0KzB4MmMzYyk6IHVuZGVmaW5lZCByZWZlcmVuY2UgdG8gYGdydWJf
cGtzX2ZyZWVfZGF0YScKY29sbGVjdDI6IGVycm9yOiBsZCByZXR1cm5lZCAxIGV4aXQgc3RhdHVz
CgpGaXhpbmcgdGhpcyBieSBleGNsdWRpbmcgdGhlIFBsYXRmb3JtIEtleXN0b3JlIChQS1MpIGZv
ciBncnViLWVtdSBvbiAzMi1iaXQgUG93ZXJQQy4KClJlcG9ydGVkLWJ5OiBKb2huIFBhdWwgQWRy
aWFuIEdsYXViaXR6IDxnbGF1Yml0ekBwaHlzaWsuZnUtYmVybGluLmRlPgpTaWduZWQtb2ZmLWJ5
OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+Ci0tLQogaW5jbHVk
ZS9ncnViL3Bvd2VycGMvaWVlZTEyNzUvcGxhdGZvcm1fa2V5c3RvcmUuaCB8IDIgKy0KIDEgZmls
ZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2lu
Y2x1ZGUvZ3J1Yi9wb3dlcnBjL2llZWUxMjc1L3BsYXRmb3JtX2tleXN0b3JlLmggYi9pbmNsdWRl
L2dydWIvcG93ZXJwYy9pZWVlMTI3NS9wbGF0Zm9ybV9rZXlzdG9yZS5oCmluZGV4IDkzMWFkYTIy
NC4uM2JmYjU5NGEzIDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIvcG93ZXJwYy9pZWVlMTI3NS9w
bGF0Zm9ybV9rZXlzdG9yZS5oCisrKyBiL2luY2x1ZGUvZ3J1Yi9wb3dlcnBjL2llZWUxMjc1L3Bs
YXRmb3JtX2tleXN0b3JlLmgKQEAgLTk2LDcgKzk2LDcgQEAgc3RydWN0IGdydWJfcGtzCiB9Owog
dHlwZWRlZiBzdHJ1Y3QgZ3J1Yl9wa3MgZ3J1Yl9wa3NfdDsKIAotI2lmIGRlZmluZWQoX19wb3dl
cnBjX18pCisjaWYgZGVmaW5lZChfX3Bvd2VycGNfXykgJiYgIShHUlVCX01BQ0hJTkVfRU1VKQog
LyogSW5pdGlhbGl6YXRpb24gb2YgdGhlIFBsYXRmb3JtIEtleXN0b3JlLiAqLwogZXh0ZXJuIHZv
aWQKIGdydWJfcGtzX2tleXN0b3JlX2luaXQgKHZvaWQpOwotLSAKMi41MC4xIChBcHBsZSBHaXQt
MTU1KQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
