Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 653B5CCF9E0
	for <grub-devel@archiver.kernel.org>; Tue, 28 Oct 2025 16:34:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vDmdq-0007zc-8A; Tue, 28 Oct 2025 12:33:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vDmdk-0007zE-Mp
 for grub-devel@gnu.org; Tue, 28 Oct 2025 12:33:46 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vDmde-0003Pp-Hz
 for grub-devel@gnu.org; Tue, 28 Oct 2025 12:33:44 -0400
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 59SDt9oF007389;
 Tue, 28 Oct 2025 16:33:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=tasYo6XBbizr+ssHc
 qP5EAbR+KQWfQvPCZZuVX4Brfc=; b=JaW16FLy2NHFjcAmvpBn2Qg8cQYFKeKY6
 9h33mNPesiX0iTESqrfd7j3Vb2I2UVdeIiOXHiUM56RDq69YLj310m234jdFgHJ4
 SIn2Hr1Kjt4+20CE4OzLwpOXtFJtFUhMpvE7TBDUADvFEoANR+PVhjjSvJQ0KHiU
 uEdvVoj0sSOP+TTNpLj4TslDRlw7z9dPluo5PWB0BYjTPptFvv5RfE5WTenCh4pa
 lnjGIEK5juooMSVAKSs7sSgtSQYpstXSzMf77sFCiP6pA7bRQRMCUBeBe+MxDQl5
 MNuZve0j5l7GW66+zVEf+Gx56NVgJQjteMTpo60O7S2U+4Fam3IjA==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4a0kytdh8p-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 28 Oct 2025 16:33:35 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 59SEgBHR022022;
 Tue, 28 Oct 2025 16:33:34 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4a18vs43f3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 28 Oct 2025 16:33:34 +0000
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com
 [10.20.54.102])
 by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 59SGXTdR40632650
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 28 Oct 2025 16:33:30 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id DC04A20043;
 Tue, 28 Oct 2025 16:33:29 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id CDBBB20040;
 Tue, 28 Oct 2025 16:33:28 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.43.4.5])
 by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 28 Oct 2025 16:33:28 +0000 (GMT)
From: Avnish Chouhan <avnish@linux.ibm.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, Avnish Chouhan <avnish@linux.ibm.com>
Subject: [PATCH 1/4] normal: Adding a grub_malloc failure check in completion.c
Date: Tue, 28 Oct 2025 22:01:59 +0530
Message-ID: <20251028163202.63905-2-avnish@linux.ibm.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <20251028163202.63905-1-avnish@linux.ibm.com>
References: <20251028163202.63905-1-avnish@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: vsWZb3qzuH--om1s6T5w5CgGOux8u0Vu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMDI1MDAwMSBTYWx0ZWRfX8qLpzwGIn/qE
 mU9d2JYbviSnSgm0NPwUzSPx0g6aZ9SCOrMPiKXHZNJclK2sIhYIMoH/51KyJuabkN5aYP8qY8I
 sjRSsoKyqluVBQoFdahy5h5tLKZWMQkCaLrA/FpoS5iipIdPXzx/LC7HM6ST9Qa9EXzPTnv3GL6
 oyFO0h1B07BJsC5ITOPF6sN4bQv10byvf8w56bgOvLdTMKAPMFjlLsiwzf8KIL2XTPoa62tidNI
 3/eZF5KD18lgRdGRYbA+TKz2aUKW8rdLMA8xakBcKpSM6UT+oQF99ZrcdznF6r4f9jo8D4ERm/V
 0bQrXP31dbBYg68W44+8hj1mfDfvxZGmNQ0/PjzZ5ZbaAm1Chjd2XDr3PUD1Iw7cdwIDzm4858+
 VfP9okmx6C4aHVLkMAYbXz2hdagYUA==
X-Proofpoint-GUID: vsWZb3qzuH--om1s6T5w5CgGOux8u0Vu
X-Authority-Analysis: v=2.4 cv=FaE6BZ+6 c=1 sm=1 tr=0 ts=6900f05f cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=x6icFKpwvdMA:10 a=VkNPw1HP01LnGYTKEx00:22 a=VnNF1IyMAAAA:8
 a=Z_3MBppNgIOBZY4-v1YA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-28_06,2025-10-22_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 adultscore=0
 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2510020000 definitions=main-2510250001
Received-SPF: pass client-ip=148.163.158.5; envelope-from=avnish@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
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

VGhpcyBwYXRjaCBhZGRzIGEgTlVMTCBjaGVjayBpbiBncnViX21hbGxvYygpLiBNaXNzaW5nIGEg
ZmFpbHVyZSBjaGVjawphZnRlciBjYWxsaW5nIGdydWJfbWFsbG9jKCkgY2FuIGxlYWQgdG8gdW5k
ZWZpbmVkIGJlaGF2aW9yLiBJZiB0aGUgYWxsb2NhdGlvbgpmYWlscyBhbmQgcmV0dXJucyBOVUxM
LCBzdWJzZXF1ZW50IGRlcmVmZXJlbmNpbmcgb3Igd3JpdGluZyB0byB0aGUgcG9pbnRlcgp3aWxs
IGxpa2VseSByZXN1bHQgaW4gYSBydW50aW1lIGVycm9yIHN1Y2ggYXMgYSBzZWdtZW50YXRpb24g
ZmF1bHQuCgpTaWduZWQtb2ZmLWJ5OiBBdm5pc2ggQ2hvdWhhbiA8YXZuaXNoQGxpbnV4LmlibS5j
b20+Ci0tLQogZ3J1Yi1jb3JlL25vcm1hbC9jb21wbGV0aW9uLmMgfCAzICsrKwogMSBmaWxlIGNo
YW5nZWQsIDMgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9ub3JtYWwvY29t
cGxldGlvbi5jIGIvZ3J1Yi1jb3JlL25vcm1hbC9jb21wbGV0aW9uLmMKaW5kZXggMThjYWRmYS4u
NDA1OGUwYSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL25vcm1hbC9jb21wbGV0aW9uLmMKKysrIGIv
Z3J1Yi1jb3JlL25vcm1hbC9jb21wbGV0aW9uLmMKQEAgLTQ5MCw2ICs0OTAsOSBAQCBncnViX25v
cm1hbF9kb19jb21wbGV0aW9uIChjaGFyICpidWYsIGludCAqcmVzdG9yZSwKIAkgIHNwYWNlcysr
OwogCiAgICAgICByZXQgPSBncnViX21hbGxvYyAobWF0Y2hfbGVuIC0gY3VycmVudF9sZW4gKyBn
cnViX3N0cmxlbiAoc3VmZml4KSArIHNwYWNlcyArIDEpOworICAgICAgaWYgKHJldCA9PSBOVUxM
KQorICAgICAgICBnb3RvIGZhaWw7CisKICAgICAgIG5ld3N0ciA9IHJldDsKICAgICAgIGZvciAo
ZXNjc3RyID0gbWF0Y2ggKyBjdXJyZW50X2xlbjsgKmVzY3N0cjsgZXNjc3RyKyspCiAJewotLSAK
Mi40Ny4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
