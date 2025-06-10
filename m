Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3B258C5B552
	for <grub-devel@archiver.kernel.org>; Tue, 10 Jun 2025 16:00:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uP1Nz-0004K8-S6; Tue, 10 Jun 2025 11:59:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uP1JI-0007cL-1W
 for grub-devel@gnu.org; Tue, 10 Jun 2025 11:54:48 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uP1JG-0007rm-C3
 for grub-devel@gnu.org; Tue, 10 Jun 2025 11:54:47 -0400
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 55ABp7rU031572;
 Tue, 10 Jun 2025 15:54:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=2Sj/C+m11V6V+33RG
 mGlOSst+z+BW7ElyxFSAk4ARhA=; b=jFDPL8XJgoBmewm29RoPjT/+sObk9xDk9
 lxUfk71BKml9MwQ9swi+NEPqL6jRqQPadbBs3X3PsuiVWO8RVB0ijJBVOgiNmCIG
 CxuKr34ZER4gZQFZoSLGbsV3ltdgzKZTcl7l6hkeID0iG75GqnApGcbJmDi+52nU
 BTFXoiaBjCvIufrNXrCRaKZJv0UfPs5fcrMf8mLPd4Oz6i5IOSnbpxQs9xy9Nrxm
 kRN1L9xzD2zH57m1PGHTg+XDaFFHQ4oaoZP7J/Z1sxKqIUXUc25aqiIvo4Zj+Q+j
 ZbmOU1IvMwLPGaw9KjGKDqNlQlSGz2ZOrx5g6e0rs4dj5uAuq1OHw==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 474hgueek0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 10 Jun 2025 15:54:43 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 55ADIVPe015006;
 Tue, 10 Jun 2025 15:54:42 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4750rp35dh-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 10 Jun 2025 15:54:42 +0000
Received: from smtpav01.fra02v.mail.ibm.com (smtpav01.fra02v.mail.ibm.com
 [10.20.54.100])
 by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 55AFscVN51118438
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 10 Jun 2025 15:54:38 GMT
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 67BBB20043;
 Tue, 10 Jun 2025 15:54:38 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 6985B20040;
 Tue, 10 Jun 2025 15:54:34 +0000 (GMT)
Received: from thinkpadT15.ibmuc.com (unknown [9.39.21.107])
 by smtpav01.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 10 Jun 2025 15:54:34 +0000 (GMT)
From: Sudhakar <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com, msuchanek@suse.com, mlewando@redhat.com,
 glin@suse.com, Sudhakar Kuppusamy <sudhakar@linux.ibm.com>,
 stefanb@linux.ibm.com, avnish@linux.ibm.com
Subject: [PATCH v3 25/25] appendedsig: correcting the grub commands in
 appended signature tests
Date: Tue, 10 Jun 2025 21:20:59 +0530
Message-ID: <20250610155100.440044-26-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250610155100.440044-1-sudhakar@linux.ibm.com>
References: <20250610155100.440044-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=Pfr/hjhd c=1 sm=1 tr=0 ts=68485543 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=6IFa9wvqVegA:10 a=VnNF1IyMAAAA:8 a=0fKvrDdfDM09fn6nb_8A:9
X-Proofpoint-GUID: 4N5rpUQt5f3MpSkYpYbOsHv1ZhMi750O
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNjEwMDEyMiBTYWx0ZWRfX1C8ruoARyLfE
 JH22ExcSGLnefN3ubfBJoEWOnuLMTUZXXso+SFcQXdDAWRI6u0r7aeJcRn0UP58vcKw/DXvSuci
 OXy6UKE4Vr4tEDy+rFt6+uyJ7ZnniRm0V/Rg/5kKW8KyOKB/GJBf4oi4QWRqkCBrEVY7idziAX5
 cHoYDYWal27vBwPaVz3eI5cWeXovO4gaKSlDypD72ksrt9Vr0lXdBUlvFbXp/17YhwlL0mG1M4C
 uiRgJ3ZiCX6hJXUViygphxWv9b3owhd+0PX5ktwDiJ759BAv68O3L3bW9mguuCsRBdo3lZAQ3jt
 ktmy6pQQfKkkd5+rxys49qlz3Fhpj/UTYV13iiUUWl2eVALRHkmG7lvr5mRWtrBVzxGjLdU0RH/
 O4ayG7+jEitRKEpRhbVBcsecppJt4lwH8tlGXaeI1qoaosOsegSX0XSb7aiCFLipAo1IvDpg
X-Proofpoint-ORIG-GUID: 4N5rpUQt5f3MpSkYpYbOsHv1ZhMi750O
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-06-10_07,2025-06-10_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0
 priorityscore=1501 impostorscore=0 suspectscore=0 adultscore=0
 clxscore=1015 phishscore=0 bulkscore=0 malwarescore=0 mlxlogscore=965
 mlxscore=0 lowpriorityscore=0 classifier=spam authscore=0 authtc=n/a
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.19.0-2505280000 definitions=main-2506100122
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

RnJvbTogU3VkaGFrYXIgS3VwcHVzYW15IDxzdWRoYWthckBsaW51eC5pYm0uY29tPgoKY2hhbmdl
ZCB0aGUgZm9sbG93aW5nIGdydWIgY29tbWFuZHM6CiAtICJ0cnVzdF9jZXJ0aWZpY2F0ZSIgdG8g
InRydXN0ZWRfY2VydGlmaWNhdGUiCiAtICJkaXN0cnVzdF9jZXJ0aWZpY2F0ZSIgdG8gImRpc3Ry
dXN0ZWRfY2VydGlmaWNhdGUiCgpTaWduZWQtb2ZmLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1
ZGhha2FyQGxpbnV4LmlibS5jb20+Ci0tLQogZ3J1Yi1jb3JlL3Rlc3RzL2FwcGVuZGVkX3NpZ25h
dHVyZV90ZXN0LmMgfCAzMCArKysrKysrKysrKy0tLS0tLS0tLS0tLQogMSBmaWxlIGNoYW5nZWQs
IDE0IGluc2VydGlvbnMoKyksIDE2IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29y
ZS90ZXN0cy9hcHBlbmRlZF9zaWduYXR1cmVfdGVzdC5jIGIvZ3J1Yi1jb3JlL3Rlc3RzL2FwcGVu
ZGVkX3NpZ25hdHVyZV90ZXN0LmMKaW5kZXggZDQzNzUxYmVlLi41MDNlMTI1MjggMTAwNjQ0Ci0t
LSBhL2dydWItY29yZS90ZXN0cy9hcHBlbmRlZF9zaWduYXR1cmVfdGVzdC5jCisrKyBiL2dydWIt
Y29yZS90ZXN0cy9hcHBlbmRlZF9zaWduYXR1cmVfdGVzdC5jCkBAIC0xMDQsOCArMTA0LDYgQEAg
YXBwZW5kZWRfc2lnbmF0dXJlX3Rlc3QgKHZvaWQpCiAgIGNoYXIgKnRydXN0X2FyZ3MyW10gPSB7
IChjaGFyICopICIocHJvYykvY2VydGlmaWNhdGUyLmRlciIsIE5VTEwgfTsKICAgY2hhciAqdHJ1
c3RfYXJnc19wcmludGFibGVbXSA9IHsgKGNoYXIgKikgIihwcm9jKS9jZXJ0aWZpY2F0ZV9wcmlu
dGFibGUuZGVyIiwgTlVMTCB9OwogICBjaGFyICp0cnVzdF9hcmdzX2VrdVtdID0geyAoY2hhciAq
KSAiKHByb2MpL2NlcnRpZmljYXRlX2VrdS5kZXIiLCBOVUxMIH07Ci0gIGNoYXIgKmRpc3RydXN0
X2FyZ3NbXSA9IHsgKGNoYXIgKikgIjEiLCBOVUxMIH07Ci0gIGNoYXIgKmRpc3RydXN0Ml9hcmdz
W10gPSB7IChjaGFyICopICIyIiwgTlVMTCB9OwogICBncnViX2Vycl90IGVycjsKIAogICBncnVi
X3Byb2Nmc19yZWdpc3RlciAoImNlcnRpZmljYXRlLmRlciIsICZjZXJ0aWZpY2F0ZV9kZXJfZW50
cnkpOwpAQCAtMTEzLDEwICsxMTEsMTAgQEAgYXBwZW5kZWRfc2lnbmF0dXJlX3Rlc3QgKHZvaWQp
CiAgIGdydWJfcHJvY2ZzX3JlZ2lzdGVyICgiY2VydGlmaWNhdGVfcHJpbnRhYmxlLmRlciIsICZj
ZXJ0aWZpY2F0ZV9wcmludGFibGVfZGVyX2VudHJ5KTsKICAgZ3J1Yl9wcm9jZnNfcmVnaXN0ZXIg
KCJjZXJ0aWZpY2F0ZV9la3UuZGVyIiwgJmNlcnRpZmljYXRlX2VrdV9kZXJfZW50cnkpOwogCi0g
IGNtZF90cnVzdCA9IGdydWJfY29tbWFuZF9maW5kICgidHJ1c3RfY2VydGlmaWNhdGUiKTsKKyAg
Y21kX3RydXN0ID0gZ3J1Yl9jb21tYW5kX2ZpbmQgKCJ0cnVzdGVkX2NlcnRpZmljYXRlIik7CiAg
IGlmIChjbWRfdHJ1c3QgPT0gTlVMTCkKICAgICB7Ci0gICAgICBncnViX3Rlc3RfYXNzZXJ0ICgw
LCAiY2FuJ3QgZmluZCBjb21tYW5kIGAlcyciLCAidHJ1c3RfY2VydGlmaWNhdGUiKTsKKyAgICAg
IGdydWJfdGVzdF9hc3NlcnQgKDAsICJjYW4ndCBmaW5kIGNvbW1hbmQgYCVzJyIsICJ0cnVzdGVk
X2NlcnRpZmljYXRlIik7CiAgICAgICByZXR1cm47CiAgICAgfQogCkBAIC0xMzYsNyArMTM0LDcg
QEAgYXBwZW5kZWRfc2lnbmF0dXJlX3Rlc3QgKHZvaWQpCiAgICAqIHJlbGVhc2VzIHNvbWUgaW50
ZXJuYWwgc3RvcmFnZS4gVGhpcyBtZWFucyBpdCdzIG5vdCBzYWZlIHRvIGNhbGwgYSBzZWNvbmQK
ICAgICogdGltZSBhbmQgd2UgbmVlZCB0byByZWxvYWQgaXQuCiAgICAqLwotICBjbWRfdHJ1c3Qg
PSBncnViX2NvbW1hbmRfZmluZCAoInRydXN0X2NlcnRpZmljYXRlIik7CisgIGNtZF90cnVzdCA9
IGdydWJfY29tbWFuZF9maW5kICgidHJ1c3RlZF9jZXJ0aWZpY2F0ZSIpOwogCiAgIC8qIGhpLCBz
aWduZWQgd2l0aCBrZXkgMSwgU0hBLTUxMiAqLwogICBET19URVNUIChoaV9zaWduZWQsIDEpOwpA
QCAtMTg5LDE2ICsxODcsMTYgQEAgYXBwZW5kZWRfc2lnbmF0dXJlX3Rlc3QgKHZvaWQpCiAgICAq
IHJlbW92ZWQgYnkgcG9zaXRpb24gaW4gdGhlIGxpc3QuIEN1cnJlbnQgdGhlIGxpc3QgbG9va3Mg
bGlrZSBbIzIsICMxXS4KICAgICoKICAgICogRmlyc3QgdGVzdCByZW1vdmluZyB0aGUgc2Vjb25k
IGNlcnRpZmljYXRlIGluIHRoZSBsaXN0LCB3aGljaCBpcwotICAgKiBjZXJ0aWZpY2F0ZSAjMSwg
Z2l2aW5nIHVzIGp1c3QgWyMyXS4KKyAgICogY2VydGlmaWNhdGUgIzEKICAgICovCi0gIGNtZF9k
aXN0cnVzdCA9IGdydWJfY29tbWFuZF9maW5kICgiZGlzdHJ1c3RfY2VydGlmaWNhdGUiKTsKKyAg
Y21kX2Rpc3RydXN0ID0gZ3J1Yl9jb21tYW5kX2ZpbmQgKCJkaXN0cnVzdGVkX2NlcnRpZmljYXRl
Iik7CiAgIGlmIChjbWRfZGlzdHJ1c3QgPT0gTlVMTCkKICAgICB7Ci0gICAgICBncnViX3Rlc3Rf
YXNzZXJ0ICgwLCAiY2FuJ3QgZmluZCBjb21tYW5kIGAlcyciLCAiZGlzdHJ1c3RfY2VydGlmaWNh
dGUiKTsKKyAgICAgIGdydWJfdGVzdF9hc3NlcnQgKDAsICJjYW4ndCBmaW5kIGNvbW1hbmQgYCVz
JyIsICJkaXN0cnVzdGVkX2NlcnRpZmljYXRlIik7CiAgICAgICByZXR1cm47CiAgICAgfQogCi0g
IGVyciA9IChjbWRfZGlzdHJ1c3QtPmZ1bmMpIChjbWRfZGlzdHJ1c3QsIDEsIGRpc3RydXN0Ml9h
cmdzKTsKKyAgZXJyID0gKGNtZF9kaXN0cnVzdC0+ZnVuYykgKGNtZF9kaXN0cnVzdCwgMSwgdHJ1
c3RfYXJncyk7CiAgIGdydWJfdGVzdF9hc3NlcnQgKGVyciA9PSBHUlVCX0VSUl9OT05FLCAiZGlz
dHJ1c3RpbmcgY2VydGlmaWNhdGUgMSBmYWlsZWQ6ICVkOiAlcyIsCiAgICAgICAgICAgICAgICAg
ICAgIGdydWJfZXJybm8sIGdydWJfZXJybXNnKTsKICAgRE9fVEVTVCAoaGlfc2lnbmVkXzJuZCwg
MSk7CkBAIC0yMTEsMTggKzIwOSwxOCBAQCBhcHBlbmRlZF9zaWduYXR1cmVfdGVzdCAodm9pZCkK
ICAgICAgICAgICAgICAgICAgICAgZ3J1Yl9lcnJubywgZ3J1Yl9lcnJtc2cpOwogICBET19URVNU
IChoaV9zaWduZWQsIDEpOwogCi0gIC8qIFJlbW92ZSB0aGUgZmlyc3QgY2VydGlmaWNhdGUgaW4g
dGhlIGxpc3QsIGdpdmluZyB1cyBqdXN0IFsjMl0gKi8KLSAgZXJyID0gKGNtZF9kaXN0cnVzdC0+
ZnVuYykgKGNtZF9kaXN0cnVzdCwgMSwgZGlzdHJ1c3RfYXJncyk7Ci0gIGdydWJfdGVzdF9hc3Nl
cnQgKGVyciA9PSBHUlVCX0VSUl9OT05FLCAiZGlzdHJ1c3RpbmcgY2VydGlmaWNhdGUgMSAoZmly
c3QgdGltZSkgZmFpbGVkOiAlZDogJXMiLAorICAvKiBSZW1vdmUgdGhlIGZpcnN0IGNlcnRpZmlj
YXRlIGluIHRoZSBsaXN0LCB3aGljaCBpcyBjZXJ0aWZpY2F0ZSAjMiAqLworICBlcnIgPSAoY21k
X2Rpc3RydXN0LT5mdW5jKSAoY21kX2Rpc3RydXN0LCAxLCB0cnVzdF9hcmdzMik7CisgIGdydWJf
dGVzdF9hc3NlcnQgKGVyciA9PSBHUlVCX0VSUl9OT05FLCAiZGlzdHJ1c3RpbmcgY2VydGlmaWNh
dGUgMiAoZmlyc3QgdGltZSkgZmFpbGVkOiAlZDogJXMiLAogICAgICAgICAgICAgICAgICAgICBn
cnViX2Vycm5vLCBncnViX2Vycm1zZyk7Ci0gIERPX1RFU1QgKGhpX3NpZ25lZF8ybmQsIDEpOwot
ICBET19URVNUIChoaV9zaWduZWQsIDApOworICBET19URVNUIChoaV9zaWduZWRfMm5kLCAwKTsK
KyAgRE9fVEVTVCAoaGlfc2lnbmVkLCAxKTsKIAogICAvKgotICAgKiBSZW1vdmUgdGhlIGZpcnN0
IGNlcnRpZmljYXRlIGFnYWluLCBnaXZpbmcgYW4gZW1wdHkgbGlzdC4KKyAgICogUmVtb3ZlIHRo
ZSBjZXJ0aWZpY2F0ZSMxIGFnYWluLCBnaXZpbmcgYW4gZW1wdHkgbGlzdC4KICAgICogdmVyaWZ5
X2FwcGVuZGVkIHNob3VsZCBmYWlsIGlmIHRoZXJlIGFyZSBubyBjZXJ0aWZpY2F0ZXMgdG8gdmVy
aWZ5IGFnYWluc3QuCiAgICAqLwotICBlcnIgPSAoY21kX2Rpc3RydXN0LT5mdW5jKSAoY21kX2Rp
c3RydXN0LCAxLCBkaXN0cnVzdF9hcmdzKTsKKyAgZXJyID0gKGNtZF9kaXN0cnVzdC0+ZnVuYykg
KGNtZF9kaXN0cnVzdCwgMSwgdHJ1c3RfYXJncyk7CiAgIGdydWJfdGVzdF9hc3NlcnQgKGVyciA9
PSBHUlVCX0VSUl9OT05FLCAiZGlzdHJ1c3RpbmcgY2VydGlmaWNhdGUgMSAoc2Vjb25kIHRpbWUp
IGZhaWxlZDogJWQ6ICVzIiwKICAgICAgICAgICAgICAgICAgICAgZ3J1Yl9lcnJubywgZ3J1Yl9l
cnJtc2cpOwogICBET19URVNUIChoaV9zaWduZWRfMm5kLCAwKTsKLS0gCjIuNDkuMAoKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
