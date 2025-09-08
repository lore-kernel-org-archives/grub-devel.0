Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D41DFCAC581
	for <grub-devel@archiver.kernel.org>; Mon,  8 Sep 2025 19:31:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uvhZr-0004e6-0p; Mon, 08 Sep 2025 15:30:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ssrish@linux.ibm.com>)
 id 1uvgKl-0000yd-SI
 for grub-devel@gnu.org; Mon, 08 Sep 2025 14:11:22 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ssrish@linux.ibm.com>)
 id 1uvgKc-0006gQ-Ts
 for grub-devel@gnu.org; Mon, 08 Sep 2025 14:11:19 -0400
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 588B2AqA019819;
 Mon, 8 Sep 2025 18:10:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=W6xENtJiGnwRlrcCkxsbkVzAjX7kdU8105PvXKY3C
 qo=; b=Sb+mUq2dWUdEn7TB+S4sdkSFi7TY1SRfS89OVbjrSIGpNoMAba9oZ1S/Q
 F/AlTOsrnPQnRkqNffvcNA2LVkpb8L8xr7cfLGm9qpwxuhwr/IjXsYn1ji8LP1cJ
 vE4XgRt70s5Be933b2amYU4xZdBYO2e0SFOoapYuGFzd7I4G51d71dFaLM2HPsgd
 uDG9v6nZQEwae4PL9HPU2++fhB/z6liBknQNEKNLcSzwQwc/z6mAjXZUIHXwMPwS
 nfnivGTvGCDMP23Z9GMbtHdhfFoj/+QpIad5shDJ2uSsS9r4E8z9cghhvfTHIcQP
 W6wQ7+tzqVVGu0izQDZ68IAaLABfQ==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 490uke8egk-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 08 Sep 2025 18:10:58 +0000 (GMT)
Received: from m0360072.ppops.net (m0360072.ppops.net [127.0.0.1])
 by pps.reinject (8.18.1.12/8.18.0.8) with ESMTP id 588IA4no021117;
 Mon, 8 Sep 2025 18:10:57 GMT
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 490uke8egh-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 08 Sep 2025 18:10:57 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 588HuvYK001177;
 Mon, 8 Sep 2025 18:10:57 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 49120371r0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 08 Sep 2025 18:10:56 +0000
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 588IArdt52167054
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 8 Sep 2025 18:10:53 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 01E3120049;
 Mon,  8 Sep 2025 18:10:53 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A434420040;
 Mon,  8 Sep 2025 18:10:50 +0000 (GMT)
Received: from li-fc74f8cc-3279-11b2-a85c-ef5828687581.ibm.com.com (unknown
 [9.124.217.246])
 by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Mon,  8 Sep 2025 18:10:50 +0000 (GMT)
From: Srish Srinivasan <ssrish@linux.ibm.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, phcoder@gmail.com, sudhakar@linux.ibm.com,
 stefanb@linux.ibm.com, nayna@linux.ibm.com, sridharm@linux.ibm.com,
 ssrish@linux.ibm.com
Subject: [PATCH] kern: perform NULL check in unregister paths (command/extcmd)
Date: Mon,  8 Sep 2025 23:40:49 +0530
Message-ID: <20250908181049.141996-1-ssrish@linux.ibm.com>
X-Mailer: git-send-email 2.51.0
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwOTA2MDE5NSBTYWx0ZWRfX+yeyUUgS2Wbq
 AagUHxrOOrbHhpn946HNQfHQ2s1LqNvB8D+WJOwSWS/ZuNO5o2YA2pTUSg2MzaT2e8hnMZLRHjk
 FNTVGO0wp1/wMrC31Bk/Hga0oKmKmSue/wtIptiaeyrXOhwIRQ4Zf8xPlI7hHy734wBsPMex5C7
 gBxgoEcm2Gjff073KFdFuC8/JRCIzVroKsa84O8RINkn4ZLkdapcEWMCFE2nM5ve9uahnuzquiM
 0HICLvGqN4mlmGFUxqxl4pEtU+YDZEF+3Hdi1ve3BShnI5N9g8tICk1onADzVY9HwTOJvVgqhmD
 vWEq1cxltmsWXxfiNXThUspxUGAjQ/IRU8zSj79B3vqkjPhx+41wAbE8ovBw3LaQFjGuYSPdGE8
 HHzzGY7v
X-Proofpoint-ORIG-GUID: IsaGwtFU8q3ZLKSG-Y6WGWjQuVJx8JCu
X-Proofpoint-GUID: Zm23_9tQSDsa8QmVhLlYz38NavgDf3J-
X-Authority-Analysis: v=2.4 cv=StCQ6OO0 c=1 sm=1 tr=0 ts=68bf1c32 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=yJojWOMRYYMA:10 a=VnNF1IyMAAAA:8 a=UfWBBXpAaJTjTO8E50wA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-09-08_06,2025-09-08_02,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1011 adultscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2507300000 definitions=main-2509060195
Received-SPF: pass client-ip=148.163.158.5; envelope-from=ssrish@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 08 Sep 2025 15:30:53 -0400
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

TWFueSBtb2R1bGVzIGNhbGwgZ3J1Yl91bnJlZ2lzdGVyX3tjb21tYW5kKCksIGV4dGNtZCgpfSBm
cm9tCkdSVUJfTU9EX0ZJTkkoKSB3aXRob3V0IGNoZWNraW5nIGZvciBhIGZhaWx1cmUgaW4gcmVn
aXN0cmF0aW9uLgpUaGlzIGNvdWxkIGxlYWQgdG8gYSBOVUxMIHBvaW50ZXIgZGVyZWZlcmVuY2Ug
aW4gdW5yZWdpc3RyYXRpb24uCgpQZXJmb3JtIGV4cGxpY2l0IE5VTEwgY2hlY2sgaW4gYm90aCB0
aGUgdW5yZWdpc3RlciBoZWxwZXJzLgoKU2lnbmVkLW9mZi1ieTogU3Jpc2ggU3Jpbml2YXNhbiA8
c3NyaXNoQGxpbnV4LmlibS5jb20+Ci0tLQogZ3J1Yi1jb3JlL2NvbW1hbmRzL2V4dGNtZC5jIHwg
MiArKwogZ3J1Yi1jb3JlL2tlcm4vY29tbWFuZC5jICAgIHwgMiArKwogMiBmaWxlcyBjaGFuZ2Vk
LCA0IGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvY29tbWFuZHMvZXh0Y21k
LmMgYi9ncnViLWNvcmUvY29tbWFuZHMvZXh0Y21kLmMKaW5kZXggYzIzNmJlMTNhLi5mMTQyMzA1
ZWQgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9jb21tYW5kcy9leHRjbWQuYworKysgYi9ncnViLWNv
cmUvY29tbWFuZHMvZXh0Y21kLmMKQEAgLTEzOSw2ICsxMzksOCBAQCBncnViX3JlZ2lzdGVyX2V4
dGNtZF9sb2NrZG93biAoY29uc3QgY2hhciAqbmFtZSwgZ3J1Yl9leHRjbWRfZnVuY190IGZ1bmMs
CiB2b2lkCiBncnViX3VucmVnaXN0ZXJfZXh0Y21kIChncnViX2V4dGNtZF90IGV4dCkKIHsKKyAg
aWYgKCFleHQpCisgICAgcmV0dXJuOwogICBncnViX3VucmVnaXN0ZXJfY29tbWFuZCAoZXh0LT5j
bWQpOwogICBncnViX2ZyZWUgKGV4dCk7CiB9CmRpZmYgLS1naXQgYS9ncnViLWNvcmUva2Vybi9j
b21tYW5kLmMgYi9ncnViLWNvcmUva2Vybi9jb21tYW5kLmMKaW5kZXggNTgxMmUxMzFjLi4zYWI5
M2NlMjAgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9rZXJuL2NvbW1hbmQuYworKysgYi9ncnViLWNv
cmUva2Vybi9jb21tYW5kLmMKQEAgLTEwNCw2ICsxMDQsOCBAQCBncnViX3JlZ2lzdGVyX2NvbW1h
bmRfbG9ja2Rvd24gKGNvbnN0IGNoYXIgKm5hbWUsCiB2b2lkCiBncnViX3VucmVnaXN0ZXJfY29t
bWFuZCAoZ3J1Yl9jb21tYW5kX3QgY21kKQogeworICBpZiAoIWNtZCkKKyAgICByZXR1cm47CiAg
IGlmICgoY21kLT5wcmlvICYgR1JVQl9DT01NQU5EX0ZMQUdfQUNUSVZFKSAmJiAoY21kLT5uZXh0
KSkKICAgICBjbWQtPm5leHQtPnByaW8gfD0gR1JVQl9DT01NQU5EX0ZMQUdfQUNUSVZFOwogICBn
cnViX2xpc3RfcmVtb3ZlIChHUlVCX0FTX0xJU1QgKGNtZCkpOwotLSAKMi40OC4xCgoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWls
aW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2dydWItZGV2ZWwK
