Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C8017D11183
	for <grub-devel@archiver.kernel.org>; Thu, 27 Nov 2025 09:03:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vOXtv-0003P4-8D; Thu, 27 Nov 2025 04:02:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vOXtg-0003Nb-51
 for grub-devel@gnu.org; Thu, 27 Nov 2025 04:02:40 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vOXtd-0008Rx-VL
 for grub-devel@gnu.org; Thu, 27 Nov 2025 04:02:39 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5AR28U8K024172;
 Thu, 27 Nov 2025 09:02:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=N5YjHaf+lWSkveMGN9TVt8Imm+VISNSd+g5Pu9+Ct
 U8=; b=YcEOmMQxy4c5IDpYNaNYfrhfrgi28k2nCnapGW0je/rWXhPEeDn7iIeNA
 IybLYUlLxJDQaaG2HCwu4ze9XTyoT05g3f/KZigD4oR9iXwWUNY+Y9xcIh+9/afq
 RYE/KpRHvrWxdhN/m7Bvgq0i5T9DAkT3FPzt4w0Sq7idNq7U/SX8t3JJUFGSP9ln
 qMWAQJuyv78/L/Bc3NR/HVfJbNJmRc17HGGEMjEO/VWpnLuyfNZm6uZC8W7RxLU5
 SznSbQg5jx7ox00EeDuKGCTfDL0FnRfRuPWdpgqESzDL0CcPkRPUzApijJwXbR/W
 WSQlKFakT7wpNF7sbxBW5AfCXXO4w==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4ak4pj8u29-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 27 Nov 2025 09:02:35 +0000 (GMT)
Received: from m0360083.ppops.net (m0360083.ppops.net [127.0.0.1])
 by pps.reinject (8.18.1.12/8.18.0.8) with ESMTP id 5AR8YsRt012048;
 Thu, 27 Nov 2025 09:02:35 GMT
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4ak4pj8u26-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 27 Nov 2025 09:02:35 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5AR8A8gP025108;
 Thu, 27 Nov 2025 09:02:34 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4akt71pv2b-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 27 Nov 2025 09:02:34 +0000
Received: from smtpav05.fra02v.mail.ibm.com (smtpav05.fra02v.mail.ibm.com
 [10.20.54.104])
 by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5AR92Uqt53739982
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 27 Nov 2025 09:02:30 GMT
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 9260720040;
 Thu, 27 Nov 2025 09:02:30 +0000 (GMT)
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 8450B2004B;
 Thu, 27 Nov 2025 09:02:29 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.109.249.180])
 by smtpav05.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Thu, 27 Nov 2025 09:02:29 +0000 (GMT)
From: Avnish Chouhan <avnish@linux.ibm.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, phcoder@gmail.com,
 Avnish Chouhan <avnish@linux.ibm.com>,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Subject: [PATCH v2] efiemu/loadcore: Add grub_calloc failure check
Date: Thu, 27 Nov 2025 14:32:12 +0530
Message-ID: <20251127090212.92875-1-avnish@linux.ibm.com>
X-Mailer: git-send-email 2.52.0
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTIyMDAxNiBTYWx0ZWRfX7NUlfyjQDu2+
 G1if5r0vPcQ5jkiHTZbb8xjTuTkx/CtAN7PIP+qV/6FoCBf6Q8Lsig+id1B3n1m7j3paNcdEm0I
 LN9jnbpLeR/WYzDTfH0bMLEljldFCAIPea6+feQYTnV/4aMpxVF4pKpvXF56z8773rgEh6q/oeK
 2A/uEamDWNNZx7c8Jzy0wJphIBR77uhYw63oAvWFFcoWwxcFZ+v8XTqN3viA16xCztnDT5HVCOX
 YC8wkinHn0X64tWKfhHx3twuaHHx4K+pW5MVIqmsvTwlAk18UqR0vYnFH0C+xG5i3hAqDMqZ6oS
 gM9O7KOXY/MhFuaFZQGiIIJOBkqLTS4IA6kQng1/Ls3DPq0/gelQey6F78A3kWpeRksz4v4XTiS
 ITEh3mSF6tC1D2c9cVa+s77ODa7Fpg==
X-Proofpoint-ORIG-GUID: DJm6AACclt3vyH1ousMiPJsdYAcBqzMm
X-Authority-Analysis: v=2.4 cv=CcYFJbrl c=1 sm=1 tr=0 ts=692813ab cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=6UeiqGixMTsA:10 a=VkNPw1HP01LnGYTKEx00:22 a=VnNF1IyMAAAA:8
 a=FajqJfcKYPyrpIoG_30A:9
X-Proofpoint-GUID: rtnJz82-uNAwsF31FHpeP6vwJ8-ubqPx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-25_02,2025-11-26_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 phishscore=0 priorityscore=1501 bulkscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2510240000
 definitions=main-2511220016
Received-SPF: pass client-ip=148.163.156.1; envelope-from=avnish@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QWRkaW5nIGEgZmFpbHVyZSBjaGVjayBpbiBncnViX2NhbGxvYygpLiBJZiBncnViX2NhbGxvYyBm
YWlscywKKGUuZy4sIGR1ZSB0byBtZW1vcnkgYWxsb2NhdGlvbiBmYWlsdXJlKSwgaXQgcmV0dXJu
cyBOVUxMLiAKVGhlbiwgdXNpbmcgZ3J1Yl9lZmllbXVfZWxmc3ltcyAod2hpY2ggd291bGQgYmUg
TlVMTCkKbGF0ZXIgd2lsbCByZXN1bHQgaW4gYSBudWxsIHBvaW50ZXIgZGVyZWZlcmVuY2UsCmFu
ZCBjYW4gY2F1c2UgYW4gdW5kZWZpbmVkIGJlaGF2aW9yLgoKU2lnbmVkLW9mZi1ieTogQXZuaXNo
IENob3VoYW4gPGF2bmlzaEBsaW51eC5pYm0uY29tPgpSZXZpZXdlZC1ieTogU3VkaGFrYXIgS3Vw
cHVzYW15IDxzdWRoYWthckBsaW51eC5pYm0uY29tPgotLS0KIGdydWItY29yZS9lZmllbXUvbG9h
ZGNvcmUuYyB8IDMgKysrCiAxIGZpbGUgY2hhbmdlZCwgMyBpbnNlcnRpb25zKCspCgpkaWZmIC0t
Z2l0IGEvZ3J1Yi1jb3JlL2VmaWVtdS9sb2FkY29yZS5jIGIvZ3J1Yi1jb3JlL2VmaWVtdS9sb2Fk
Y29yZS5jCmluZGV4IDJiOTI0NjIuLjVhNmQyNDQgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9lZmll
bXUvbG9hZGNvcmUuYworKysgYi9ncnViLWNvcmUvZWZpZW11L2xvYWRjb3JlLmMKQEAgLTIwMyw2
ICsyMDMsOSBAQCBncnViX2VmaWVtdV9jb3VudF9zeW1ib2xzIChjb25zdCBFbGZfRWhkciAqZSkK
ICAgZ3J1Yl9lZmllbXVfZWxmc3ltcyA9IChzdHJ1Y3QgZ3J1Yl9lZmllbXVfZWxmX3N5bSAqKQog
ICAgIGdydWJfY2FsbG9jIChncnViX2VmaWVtdV9uZWxmc3ltcywgc2l6ZW9mIChzdHJ1Y3QgZ3J1
Yl9lZmllbXVfZWxmX3N5bSkpOwogCisgIGlmIChncnViX2VmaWVtdV9lbGZzeW1zID09IE5VTEwp
CisgICAgcmV0dXJuIGdydWJfZXJybm87CisKICAgLyogUmVsb2NhdG9ycyAqLwogICBmb3IgKGkg
PSAwLCBzID0gKEVsZl9TaGRyICopICgoY2hhciAqKSBlICsgZS0+ZV9zaG9mZik7CiAgICAgICAg
aSA8IGUtPmVfc2hudW07Ci0tIAoyLjQ2LjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdu
dS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
