Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 182E1D74969
	for <grub-devel@archiver.kernel.org>; Fri, 19 Dec 2025 10:03:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vWXJk-0002SR-Bl; Fri, 19 Dec 2025 05:02:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vWXJi-0002S0-VR
 for grub-devel@gnu.org; Fri, 19 Dec 2025 05:02:34 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vWXJg-0001HZ-MD
 for grub-devel@gnu.org; Fri, 19 Dec 2025 05:02:34 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5BJA0O6p026199;
 Fri, 19 Dec 2025 10:02:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=HIvvyHDYnEDDgo3BrmwoITT0qJFtghDpsqQb/k+pd
 vc=; b=HlBYlqJXaEey5yn+45WsX8wQjVooGPgxMqDwRl6X8+pmI2cETjwBt/sUM
 6eDg6Mq8N1SqUFvjfYIoXT0MKk5Tgwpt9napNhEK7SY9CfbLbp/4Xd7R1iMGCnJD
 P6ZqlG5jpfmy0mFeopQOfOk63zDDA5rIV+YBd+DPWDvYbP9kbjBjOT6p3UICPPJ3
 0Kn7K41ynYJq/xRNhiR3BKYiSBW8d2qlmuRo+zizM5jMPQJFvtLCiC4DsHIgC6m1
 JJU7TAXEWrxKd7oUsQAjKhJpvIqfP7MAFFmYStNxixuyH4ee64Yni90Oqj2LiQOL
 TWFq+aDaInXFoTI4acA6FW4RhKSnA==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4b4r3htxbe-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 19 Dec 2025 10:02:30 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5BJ7pfF0031580;
 Fri, 19 Dec 2025 10:02:29 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4b4qvub3qh-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 19 Dec 2025 10:02:29 +0000
Received: from smtpav05.fra02v.mail.ibm.com (smtpav05.fra02v.mail.ibm.com
 [10.20.54.104])
 by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5BJA2PW627460026
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 19 Dec 2025 10:02:25 GMT
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 0BA8C20040;
 Fri, 19 Dec 2025 10:02:25 +0000 (GMT)
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 284B520043;
 Fri, 19 Dec 2025 10:02:22 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.124.209.81])
 by smtpav05.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 19 Dec 2025 10:02:21 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, sridharm@linux.ibm.com, ssrish@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>, stefanb@linux.ibm.com
Subject: [PATCH] grub-mkimage: Add SBAT metadata check
Date: Fri, 19 Dec 2025 15:32:18 +0530
Message-ID: <20251219100218.73961-1-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.50.1
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMjE5MDA4MCBTYWx0ZWRfX4tMfWpU4didA
 Pj5atxB+TCAAdMmUXcw5PvWMh7F5w0g707JNZbsEM2T2zwZva2yX5s1Qbd916HB/I4wPa/hfy9g
 TnvaiNDv3woFIX1mvBQ1gsyvEbL7z7PiUGvw6t06YGWx3Cd8LYHg0ViZmjyTL9GmC25X6LOAZFu
 h5+KwyqdovXf5urC/Icmgu9EHAs4ZzkoBYvKyAGXGFhrliwovnVK8Mag8A5P1g1KDMFpxPc5f2m
 nFqhI/yFVCtqlihjUcG3eA7E6d1JMRz836y/C0RdS6uVwrUFfEq/yu07uZKCf6SaHm/wxKEzseY
 zviHIbRYByNH8XXDCkUF1p9NwH+cRQP7DobLAyFHpLUsR6we3ZNfc02P37jXUacI2qSU8LWxkp0
 +i/CtLNR7DrJvjvmwC1uh9UXjsMthsABwIKz5YMVAymDKMlxOVkQfP29l+F718KLvSEPY9zON8e
 nljvah2plck55/NqAIQ==
X-Authority-Analysis: v=2.4 cv=N50k1m9B c=1 sm=1 tr=0 ts=694522b6 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=wP3pNCr1ah4A:10 a=VkNPw1HP01LnGYTKEx00:22 a=VnNF1IyMAAAA:8
 a=fn-w18zhhgtpl-VbaUsA:9
X-Proofpoint-ORIG-GUID: C4E7tHtzxbGsGVonrSwm5xfhtKEcXblz
X-Proofpoint-GUID: C4E7tHtzxbGsGVonrSwm5xfhtKEcXblz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-12-19_03,2025-12-17_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 clxscore=1015 malwarescore=0 adultscore=0
 priorityscore=1501 suspectscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2512120000 definitions=main-2512190080
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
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

VGhlIGdydWItbWtpbWFnZSBkb2VzIG5vdCBjaGVjayBpZiB0aGUgU0JBVCBtZXRhZGF0YSBmaWxl
IGlzIGVtcHR5IG9yIG5vdCB3aGVuCmNyZWF0aW5nIGNvcmUgaW1hZ2Ugd2l0aCB0aGUgU0JBVCBt
ZXRhZGF0YSBmaWxlLiBJdCBsZWFkcyB0byBhZGRpbmcgdGhlIGVtcHR5IFNCQVQKRUxGIG5vdGUg
Zm9yIFBvd2VyUEMgYW5kIHRoZSAuc2JhdCBzZWN0aW9uIGZvciBFRkkuIEZpeGluZyB0aGlzIGJ5
IGNoZWNraW5nIHRoZQpTQkFUIG1ldGFkYXRhIGZpbGUgc2l6ZSBiZWZvcmUgYWRkaW5nIGl0IHRv
IHRoZSBFTEYgbm90ZSBvciAuc2JhdCBzZWN0aW9uLgoKU2lnbmVkLW9mZi1ieTogU3VkaGFrYXIg
S3VwcHVzYW15IDxzdWRoYWthckBsaW51eC5pYm0uY29tPgotLS0KIHV0aWwvbWtpbWFnZS5jIHwg
OSArKysrKysrLS0KIDEgZmlsZSBjaGFuZ2VkLCA3IGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25z
KC0pCgpkaWZmIC0tZ2l0IGEvdXRpbC9ta2ltYWdlLmMgYi91dGlsL21raW1hZ2UuYwppbmRleCBm
MzY0YTU3MTguLjdjYTU4MGU5OCAxMDA2NDQKLS0tIGEvdXRpbC9ta2ltYWdlLmMKKysrIGIvdXRp
bC9ta2ltYWdlLmMKQEAgLTk2Myw2ICs5NjMsMTIgQEAgZ3J1Yl9pbnN0YWxsX2dlbmVyYXRlX2lt
YWdlIChjb25zdCBjaGFyICpkaXIsIGNvbnN0IGNoYXIgKnByZWZpeCwKIAogICBpZiAoc2JhdF9w
YXRoICE9IE5VTEwgJiYgKGltYWdlX3RhcmdldC0+aWQgIT0gSU1BR0VfRUZJICYmIGltYWdlX3Rh
cmdldC0+aWQgIT0gSU1BR0VfUFBDKSkKICAgICBncnViX3V0aWxfZXJyb3IgKF8oIlNCQVQgZGF0
YSBjYW4gYmUgYWRkZWQgb25seSB0byBFRkkgb3IgcG93ZXJwYy1pZWVlMTI3NSBpbWFnZXMiKSk7
CisgIGVsc2UgaWYgKHNiYXRfcGF0aCAhPSBOVUxMKQorICAgIHsKKyAgICAgIHNiYXRfc2l6ZSA9
IGdydWJfdXRpbF9nZXRfaW1hZ2Vfc2l6ZSAoc2JhdF9wYXRoKTsKKyAgICAgIGlmICghc2JhdF9z
aXplKQorICAgICAgICBncnViX3V0aWxfZXJyb3IgKF8oIiVzIGZpbGUgZG9lcyBub3QgY29udGFp
bnMgU0JBVCBtZXRhZGF0YSIpLCBzYmF0X3BhdGgpOworICAgIH0KIAogICBpZiAoYXBwc2lnX3Np
emUgIT0gMCAmJiBpbWFnZV90YXJnZXQtPmlkICE9IElNQUdFX1BQQykKICAgICBncnViX3V0aWxf
ZXJyb3IgKF8oImFwcGVuZGVkIHNpZ25hdHVyZSBjYW4gYmUgc3VwcG9ydCBvbmx5IHRvIHBvd2Vy
cGMtaWVlZTEyNzUgaW1hZ2VzIikpOwpAQCAtMTM5Niw3ICsxNDAyLDcgQEAgZ3J1Yl9pbnN0YWxs
X2dlbmVyYXRlX2ltYWdlIChjb25zdCBjaGFyICpkaXIsIGNvbnN0IGNoYXIgKnByZWZpeCwKIAog
CWlmIChzYmF0X3BhdGggIT0gTlVMTCkKIAkgIHsKLQkgICAgc2JhdF9zaXplID0gQUxJR05fQURE
UiAoZ3J1Yl91dGlsX2dldF9pbWFnZV9zaXplIChzYmF0X3BhdGgpKTsKKwkgICAgc2JhdF9zaXpl
ID0gQUxJR05fQUREUiAoc2JhdF9zaXplKTsKIAkgICAgc2JhdF9zaXplID0gQUxJR05fVVAgKHNi
YXRfc2l6ZSwgR1JVQl9QRTMyX0ZJTEVfQUxJR05NRU5UKTsKIAkgIH0KIApAQCAtMTg1Nyw3ICsx
ODYzLDYgQEAgZ3J1Yl9pbnN0YWxsX2dlbmVyYXRlX2ltYWdlIChjb25zdCBjaGFyICpkaXIsIGNv
bnN0IGNoYXIgKnByZWZpeCwKIAljaGFyICpzYmF0ID0gTlVMTDsKIAlpZiAoc2JhdF9wYXRoICE9
IE5VTEwpCiAJICB7Ci0JICAgIHNiYXRfc2l6ZSA9IGdydWJfdXRpbF9nZXRfaW1hZ2Vfc2l6ZSAo
c2JhdF9wYXRoKTsKIAkgICAgc2JhdCA9IHhtYWxsb2MgKHNiYXRfc2l6ZSk7CiAJICAgIGdydWJf
dXRpbF9sb2FkX2ltYWdlIChzYmF0X3BhdGgsIHNiYXQpOwogCSAgICBsYXlvdXQuc2JhdF9zaXpl
ID0gc2JhdF9zaXplOwotLSAKMi41MC4xIChBcHBsZSBHaXQtMTU1KQoKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
