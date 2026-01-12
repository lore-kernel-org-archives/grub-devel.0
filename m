Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DC293CF45B2
	for <grub-devel@archiver.kernel.org>; Mon, 12 Jan 2026 17:51:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vfM45-00078x-Ch; Mon, 12 Jan 2026 12:50:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vfM3v-00072k-MW
 for grub-devel@gnu.org; Mon, 12 Jan 2026 12:50:43 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vfM3q-0005wK-CJ
 for grub-devel@gnu.org; Mon, 12 Jan 2026 12:50:41 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 60CEWRlZ017548;
 Mon, 12 Jan 2026 17:50:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=zevJqRplkSUDfjAsfCj2eTPChOLJB098azC5SGew3
 kc=; b=cSgi/0Q9GZ8CUVs9Rj+yJpvBsSCHbZSuRLZqjE3Xp4h8DJ9/QjdhcV3o2
 5+LIlmS0b/ZWDIPzKzHw98cWwCjeNfCLJbGfKhEkHVtNYp6eHpmX3wWx1UMrMimj
 xaXWlhZ8PIkXt6cM72S5WSwxPlIGSEF8IpFghExwjj5jr2RyjG4EFfFJ0jOcSg9U
 C6BBR1zI9EB9fBxB/NsaZSFhMmi8Pv2OUVyf4Hj4m7Q1ktPbomsg5mbiaKOC1cXr
 xWTC0XKztynRgwU7by/p19MTyM8LFrcOIlrl3bdnqhRgaZvC78386qqvEhpn8BuU
 XAgrVQbHyEAwEx1mBXCIaxG1ZmzdQ==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4bkeeprc7y-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 12 Jan 2026 17:50:34 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 60CG4NmN002493;
 Mon, 12 Jan 2026 17:50:33 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4bm13sfk06-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 12 Jan 2026 17:50:33 +0000
Received: from smtpav07.fra02v.mail.ibm.com (smtpav07.fra02v.mail.ibm.com
 [10.20.54.106])
 by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 60CHoTPK44826888
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 12 Jan 2026 17:50:29 GMT
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 537D720043;
 Mon, 12 Jan 2026 17:50:29 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 56F3420040;
 Mon, 12 Jan 2026 17:50:28 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.43.45.153])
 by smtpav07.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 12 Jan 2026 17:50:28 +0000 (GMT)
From: Avnish Chouhan <avnish@linux.ibm.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, Avnish Chouhan <avnish@linux.ibm.com>
Subject: [PATCH v4] ieee1275 : Add a check for invalid partition number
Date: Mon, 12 Jan 2026 23:20:14 +0530
Message-ID: <20260112175014.89194-1-avnish@linux.ibm.com>
X-Mailer: git-send-email 2.50.1
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=DI6CIiNb c=1 sm=1 tr=0 ts=6965346a cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=vUbySO9Y5rIA:10 a=VkNPw1HP01LnGYTKEx00:22 a=VnNF1IyMAAAA:8
 a=kCfvZJGldO2mi53t-5YA:9
X-Proofpoint-GUID: brh-sd3lxmi6sRqH3yaTXtQcv6AW2RJs
X-Proofpoint-ORIG-GUID: brh-sd3lxmi6sRqH3yaTXtQcv6AW2RJs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYwMTEyMDE0NyBTYWx0ZWRfX4B5gGAw+fwVe
 yhoCK5fdLEf5vq8nv7AquAX4IYFGmmtZpo0qAzDmpphornc/frUm4R9nC70P+1rZapBYviu43IM
 vQTPcwDv3YT+lZGkqyE5VCYaXYicEFoKtPzjxLJK63e5Eqx9nPOm/qjBMq0IPS6GDHFoPtzd4gp
 Fkl/1a5xIvDrEYgde58QxAFBlywTKE6coZJh/3gejsvdKiziOMXZC7CuP6xVoAOaBxcKSeSSRAT
 OPtVeWRCbeM7J+oSPhOWsRWy3mMJXB24tSbxlD27gwytNbXADjNY35bmiKs24pY7ajDVCyKUjeX
 9Y3P2SK8iFGeiGv6EJG+wRgjo/Wkwv010mz+mIz/8g5+XMNBSSQBP3RkOi1nogTdwAe2QvxkenG
 xByDMmUIZQfvxYADFnLF56uumttiIuSHaWqdzHFsDE2+EX33IIWzwL9T8aczfNSkuebXK7teQqn
 GZ/xuixEUmLirLrmPBg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2026-01-12_05,2026-01-09_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 adultscore=0
 malwarescore=0 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.19.0-2512120000
 definitions=main-2601120147
Received-SPF: pass client-ip=148.163.156.1; envelope-from=avnish@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

QWRkIGEgY2hlY2sgZm9yIGludmFsaWQgcGFydGl0aW9uIG51bWJlci4gZ3J1Yl9zdHJ0b3VsKCkg
bWF5IGZhaWwKaW4gc2V2ZXJhbCBzY2VuYXJpb3MgbGlrZSBpbnZhbGlkIGlucHV0LCBvdmVyZmxv
dywgZXRjLiBMYWNrIG9mCnByb3BlciBjaGVjayBtYXkgbGVhZCB0byB1bmV4cGVjdGVkIGZhaWx1
cmVzIGluIHRoZSBjb2RlIGZ1cnRoZXIuCgpTaWduZWQtb2ZmLWJ5OiBBdm5pc2ggQ2hvdWhhbiA8
YXZuaXNoQGxpbnV4LmlibS5jb20+Ci0tLQogZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvb3BlbmZ3
LmMgfCAxNyArKysrKysrKysrKysrKystLQogMSBmaWxlIGNoYW5nZWQsIDE1IGluc2VydGlvbnMo
KyksIDIgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUv
b3BlbmZ3LmMgYi9ncnViLWNvcmUva2Vybi9pZWVlMTI3NS9vcGVuZncuYwppbmRleCAzYjQ5MmRk
Li5mOGFlNTE1IDEwMDY0NAotLS0gYS9ncnViLWNvcmUva2Vybi9pZWVlMTI3NS9vcGVuZncuYwor
KysgYi9ncnViLWNvcmUva2Vybi9pZWVlMTI3NS9vcGVuZncuYwpAQCAtNTEyLDcgKzUxMiwyMCBA
QCBncnViX2llZWUxMjc1X2VuY29kZV9kZXZuYW1lIChjb25zdCBjaGFyICpwYXRoKQogICAgIH0K
ICAgaWYgKHBhcnRpdGlvbiAmJiBwYXJ0aXRpb25bMF0pCiAgICAgewotICAgICAgdW5zaWduZWQg
aW50IHBhcnRubyA9IGdydWJfc3RydG91bCAocGFydGl0aW9uLCAwLCAwKTsKKyAgICAgIHVuc2ln
bmVkIGxvbmcgcGFydG5vOworICAgICAgY2hhciAqZW5kcHRyOworCisgICAgICBwYXJ0bm8gPSBn
cnViX3N0cnRvdWwgKHBhcnRpdGlvbiwgJmVuZHB0ciwgMCk7CisgICAgICBncnViX2Vycm5vID0g
R1JVQl9FUlJfTk9ORTsKKyAgICAgIGlmICgqZW5kcHRyICE9ICdcMCcgfHwgcGFydG5vID4gNjU1
MzUgfHwKKyAgICAgICAgICAocGFydG5vID09IDAgJiYgISBncnViX2llZWUxMjc1X3Rlc3RfZmxh
ZyAoR1JVQl9JRUVFMTI3NV9GTEFHXzBfQkFTRURfUEFSVElUSU9OUykpKQorICAgICAgICB7Cisg
ICAgICAgICAgZ3J1Yl9mcmVlIChwYXJ0aXRpb24pOworICAgICAgICAgIGdydWJfZnJlZSAoZGV2
aWNlKTsKKyAgICAgICAgICBncnViX2ZyZWUgKGVuY29kaW5nKTsKKyAgICAgICAgICBncnViX2Vy
cm9yIChHUlVCX0VSUl9CQURfQVJHVU1FTlQsIE5fKCJpbnZhbGlkIHBhcnRpdGlvbiBudW1iZXIi
KSk7CisgICAgICAgICAgcmV0dXJuIE5VTEw7CisgICAgICAgIH0KIAogICAgICAgKm9wdHIrKyA9
ICcsJzsKIApAQCAtNTIwLDcgKzUzMyw3IEBAIGdydWJfaWVlZTEyNzVfZW5jb2RlX2Rldm5hbWUg
KGNvbnN0IGNoYXIgKnBhdGgpCiAJLyogR1JVQiBwYXJ0aXRpb24gMSBpcyBPRiBwYXJ0aXRpb24g
MC4gICovCiAJcGFydG5vKys7CiAKLSAgICAgIGdydWJfc25wcmludGYgKG9wdHIsIHNpemVvZiAo
IlhYWFhYWFhYWFhYWCIpLCAiJWQiLCBwYXJ0bm8pOworICAgICAgZ3J1Yl9zbnByaW50ZiAob3B0
ciwgc2l6ZW9mICgiWFhYWFhYWFhYWFhYIiksICIlenUiLCBwYXJ0bm8pOwogICAgIH0KICAgZWxz
ZQogICAgICpvcHRyID0gJ1wwJzsKLS0gCjIuNTAuMSAoQXBwbGUgR2l0LTE1NSkKCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
