Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6E6CED116F3
	for <grub-devel@archiver.kernel.org>; Mon,  1 Dec 2025 15:15:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vQ5c3-0002w2-Lk; Mon, 01 Dec 2025 10:14:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sridharm@linux.ibm.com>)
 id 1vQ5bz-0002vT-G3
 for grub-devel@gnu.org; Mon, 01 Dec 2025 10:14:47 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sridharm@linux.ibm.com>)
 id 1vQ5bx-0000Gp-R3
 for grub-devel@gnu.org; Mon, 01 Dec 2025 10:14:47 -0500
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5B1BfGHr027754;
 Mon, 1 Dec 2025 15:14:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=FGCYkNqy8HwN1oj0+GXEV97R/qvTBjSfX0q3dsmDm
 34=; b=lqKKe3Ln9aKH7a7TG9FlwFLnKQsF4RpNS+VZpUyJOv59sEJFqUtLhXSdn
 io2OFfTbGNI/w6rc/d1+iV+NrlnubEU3jZT9W2/wc+lAguiNStow+/c/6zWBDupg
 hmz/sOBYiJ61HLDuzsE5bHmzbMLiJMetpWtqRU0zRFOAT+LUBCvHA87jsvSFAbrC
 0eH7pF0M4aMqOiyOvzVXv9SglP+NdBr1jGzylsNbfAkzI5eAh+bismLhX7CZqoht
 2hHMDFgiM1qPfstKf/+2zzOKpMfEqC30ipIxndA7ztyfrFRmomTgcNZGNzqrusf4
 yeUOiVLDlAtO1XPzJdUFSzawmak+g==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4aqp8pqw34-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 01 Dec 2025 15:14:41 +0000 (GMT)
Received: from m0356516.ppops.net (m0356516.ppops.net [127.0.0.1])
 by pps.reinject (8.18.1.12/8.18.0.8) with ESMTP id 5B1EYnDm018998;
 Mon, 1 Dec 2025 15:14:41 GMT
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4aqp8pqw31-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 01 Dec 2025 15:14:40 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5B1DMjNJ003864;
 Mon, 1 Dec 2025 15:14:40 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4ardcjewys-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 01 Dec 2025 15:14:40 +0000
Received: from smtpav07.fra02v.mail.ibm.com (smtpav07.fra02v.mail.ibm.com
 [10.20.54.106])
 by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5B1FEafE62849300
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 1 Dec 2025 15:14:36 GMT
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 439D82004B;
 Mon,  1 Dec 2025 15:14:36 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id B252A20040;
 Mon,  1 Dec 2025 15:14:33 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.39.29.70])
 by smtpav07.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Mon,  1 Dec 2025 15:14:33 +0000 (GMT)
From: Sridhar Markonda <sridharm@linux.ibm.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, phcoder@gmail.com, sudhakar@linux.ibm.com,
 stefanb@linux.ibm.com, nayna@linux.ibm.com, sridharm@linux.ibm.com,
 ssrish@linux.ibm.com
Subject: [PATCH] normal/menu_entry: Add grub_calloc failure check
Date: Mon,  1 Dec 2025 20:44:31 +0530
Message-ID: <20251201151431.31860-1-sridharm@linux.ibm.com>
X-Mailer: git-send-email 2.50.1
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTI5MDAwMCBTYWx0ZWRfX9P3Lz2JLfeng
 xPvTuJVm3dH9HxwtEThR92QgXfqdQYSu5G+LgC8heqixd8K5o4dd6AP9bJc43k36jEdOeRIbLaM
 N1pVQ2ZmiXvLB261f/SIasndtBU+3IwgqXhHvWVRmzE6IJ1OntFBiR6G+iQZU9jLl5oF2yG0+yc
 4bjRj0ksbbUGoRcKm03WUuZyjb2jo1HvBppXjLjggDDJ+c9ffZondN4reN3VcefOrCNrxoe9KFd
 b2Rul9XDYV99QLbJNerTgFO4h/pciqT2JJIMzgZpvkAeqrpeotYwqVwGcqrhlIlA1GSLmCGqRwy
 yvCXx4cu12NC36nivV9nzRrj3Wy7GnWw8E1fNDZPX6M5YcBm39kQDknCI/d3bvkd2s+BFYzd8DM
 Bjc3xSrEylyIisBeNxtkQxpWvHwYRw==
X-Authority-Analysis: v=2.4 cv=dIerWeZb c=1 sm=1 tr=0 ts=692db0e1 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=wP3pNCr1ah4A:10 a=VkNPw1HP01LnGYTKEx00:22 a=VnNF1IyMAAAA:8
 a=saYzO_5kdFt7m8o2SoEA:9
X-Proofpoint-ORIG-GUID: 8pFme4rfEFHyGrpPuO0efMrU8i469Bjm
X-Proofpoint-GUID: xUepH1P65pQmxGvfnPblQFOeOpTuCub7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-28_08,2025-11-27_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1011 spamscore=0
 malwarescore=0 suspectscore=0 adultscore=0 bulkscore=0 impostorscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2510240000
 definitions=main-2511290000
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sridharm@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

QWRkIGEgTlVMTCBjaGVjayB0byBwcmV2ZW50IGZhaWx1cmUgZnJvbSBncnViX2NhbGxvYyBpbiB1
cGRhdGVfc2NyZWVuLgpUaGlzIHN0b3BzIHBvc3NpYmxlIE5VTEwgcG9pbnRlciBkZXJlZmVyZW5j
ZSBhbmQgYXZvaWRzIHVuZXhwZWN0ZWQgYmVoYXZpb3IuCgpTaWduZWQtb2ZmLWJ5OiBTcmlkaGFy
IE1hcmtvbmRhIDxzcmlkaGFybUBsaW51eC5pYm0uY29tPgotLS0KIGdydWItY29yZS9ub3JtYWwv
bWVudV9lbnRyeS5jIHwgNiArKysrKy0KIDEgZmlsZSBjaGFuZ2VkLCA1IGluc2VydGlvbnMoKyks
IDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvbm9ybWFsL21lbnVfZW50cnku
YyBiL2dydWItY29yZS9ub3JtYWwvbWVudV9lbnRyeS5jCmluZGV4IDhiMGQxN2UzZi4uZGZiYTIw
Y2I5IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbm9ybWFsL21lbnVfZW50cnkuYworKysgYi9ncnVi
LWNvcmUvbm9ybWFsL21lbnVfZW50cnkuYwpAQCAtMjk2LDcgKzI5NiwxMSBAQCB1cGRhdGVfc2Ny
ZWVuIChzdHJ1Y3Qgc2NyZWVuICpzY3JlZW4sIHN0cnVjdCBwZXJfdGVybV9zY3JlZW4gKnRlcm1f
c2NyZWVuLAogCSAgcG9zID0gbGluZXAtPnBvcyArICh0ZXJtX3NjcmVlbiAtIHNjcmVlbi0+dGVy
bXMpOwogCiAJICBpZiAoISpwb3MpCi0JICAgICpwb3MgPSBncnViX2NhbGxvYyAobGluZXAtPmxl
biArIDEsIHNpemVvZiAoKipwb3MpKTsKKwkgICAgeyAKKwkgICAgICAqcG9zID0gZ3J1Yl9jYWxs
b2MgKGxpbmVwLT5sZW4gKyAxLCBzaXplb2YgKCoqcG9zKSk7CisJICAgICAgaWYgKCEqcG9zKQor
CQlyZXR1cm47CisJICAgIH0KIAogCSAgaWYgKGkgPT0gcmVnaW9uX3N0YXJ0IHx8IGxpbmVwID09
IHNjcmVlbi0+bGluZXMgKyBzY3JlZW4tPmxpbmUKIAkgICAgICB8fCAoaSA+IHJlZ2lvbl9zdGFy
dCAmJiBtb2RlID09IEFMTF9MSU5FUykpCi0tIAoyLjQ3LjMKCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnVi
LWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1
Yi1kZXZlbAo=
