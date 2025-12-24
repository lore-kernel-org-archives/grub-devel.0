Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C348CE75451
	for <grub-devel@archiver.kernel.org>; Wed, 24 Dec 2025 12:29:48 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vYNzQ-0000DR-Rh; Wed, 24 Dec 2025 07:29:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vYNzQ-0000DD-07
 for grub-devel@gnu.org; Wed, 24 Dec 2025 07:29:16 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vYNzN-0003cF-Uw
 for grub-devel@gnu.org; Wed, 24 Dec 2025 07:29:15 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5BNNHRsc032132;
 Wed, 24 Dec 2025 12:29:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=X/7I2k9Yh0CXm++aFNteYlU00X46obKJCn3qUbGSI
 TM=; b=l4YzC87kERpGbTg+xx4g0q+NFs71Bxr/CqMeIkoUlntZGL+psI6TY/cYZ
 8K78q2GvO2TBL+7eJKZq+ys0K1nxzpkgIYK0jPfB5uI8EUaDP/le43Q02IbifKoX
 szqqFZ/3o1wTUiCgZ7ydVU05ZalZvgPEZ0p6MZbQxGQN3hjWoh/xRpaGcw2vxssr
 oOclZVSC0iXuAT801wYJOzu0paa9Rr3XFKoIE0okp7nCFwL9x9vkZJdq1nox9qSV
 ganisk2LUMXy8aFqL0NkvThB68Ac+XxNNefVtpbYgrqJldqYmBXIjMLIsRTjYcXv
 DYeQmmVNvZqU8kD5h15q63AshL+YA==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4b5ka3hd7y-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 24 Dec 2025 12:29:10 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5BOBpc9Z004630;
 Wed, 24 Dec 2025 12:29:09 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4b674n00ac-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 24 Dec 2025 12:29:09 +0000
Received: from smtpav01.fra02v.mail.ibm.com (smtpav01.fra02v.mail.ibm.com
 [10.20.54.100])
 by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5BOCT5dL30277952
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 24 Dec 2025 12:29:05 GMT
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 6799F20040;
 Wed, 24 Dec 2025 12:29:05 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 3E03120043;
 Wed, 24 Dec 2025 12:29:04 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.39.24.232])
 by smtpav01.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 24 Dec 2025 12:29:04 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, sridharm@linux.ibm.com, ssrish@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Subject: [PATCH v2] grub-mkimage: Fix empty SBAT metadata file issue
Date: Wed, 24 Dec 2025 17:58:59 +0530
Message-ID: <20251224122859.27963-1-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.50.1
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: mtmo1-gv10VYlfSBq8CTJaWOlA0aOXW6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMjI0MDEwNyBTYWx0ZWRfX4NHjBFxNi+py
 uE80NXQgwFYkPvoKNwdybJNBosUYEruu3JdcoXu6FMktdHbDMOMOrbkAy7oIeKXXHeNMIWeWeqd
 ucNo8qtscV9DlfrhOes9xwtPZda9WNhNdqxO2E4DYZbvgTxIy8IHWfGwa4sRsjhdwDBr+RlFCP5
 68naMeMTrUUeByc6AqptTX7fsSL6fzmCGx5xVGBb/7wY+rUYyaMt2MoaGJwxdLl24EgriYXjUgH
 BJUsfKnUdO31Mfr3xaA9eM9F+Sds5PP4A40Wvj1CsjM0YwgXEMsADph3Hvgh3y5uF9btjIkMxOn
 wRUF9myLS8tLi6em4uKtjEc2hrNJrBvGQI78Sbf7l6YPmoO9t05k+eO3am2DhkmKHBf/9HxlpmB
 c6Hfke5+ikWz0YcLNj0LRhqiiO/iUXdUGNvfTwDhKgTuIRiGuVEsnBEOKkbETTQT1q2Dfp0rT3m
 K8c0p5ZLjqq2ClBuQrA==
X-Proofpoint-ORIG-GUID: mtmo1-gv10VYlfSBq8CTJaWOlA0aOXW6
X-Authority-Analysis: v=2.4 cv=dqHWylg4 c=1 sm=1 tr=0 ts=694bdc97 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=wP3pNCr1ah4A:10 a=VkNPw1HP01LnGYTKEx00:22 a=gR1thqXsAAAA:20
 a=VnNF1IyMAAAA:8 a=PQoyHjFCNzgx9M1jV40A:9 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-12-24_03,2025-12-22_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 clxscore=1015 lowpriorityscore=0
 impostorscore=0 malwarescore=0 bulkscore=0 phishscore=0 suspectscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2512120000
 definitions=main-2512240107
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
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

VGhlIGdydWItbWtpbWFnZSBkb2VzIG5vdCBjaGVjayBpZiB0aGUgU0JBVCBtZXRhZGF0YSBmaWxl
IGlzIGNvbnRhaW5zIGF0IGxlYXN0CnRoZSBTQkFUIGhlYWRlciBvciBub3Qgd2hlbiBjcmVhdGlu
ZyBjb3JlLmVsZiB3aXRoIHRoZSBTQkFUIG1ldGFkYXRhIGZpbGUuIEl0CmxlYWRzIHRvIGFkZGlu
ZyB0aGUgZW1wdHkgU0JBVCBFTEYgbm90ZSBmb3IgUG93ZXJQQyBhbmQgdGhlIC5zYmF0IHNlY3Rp
b24gZm9yIEVGSS4KRml4aW5nIHRoaXMgYnkgY2hlY2tpbmcgdGhlIFNCQVQgbWV0YWRhdGEgZmls
ZSBzaXplIGFnYWluc3QgdGhlIFNCQVQgaGVhZGVyIHNpemUKYmVmb3JlIGFkZGluZyBpdCB0byB0
aGUgRUxGIG5vdGUgb3IgLnNiYXQgc2VjdGlvbi4KClNpZ25lZC1vZmYtYnk6IFN1ZGhha2FyIEt1
cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4KLS0tCiB1dGlsL21raW1hZ2UuYyB8IDEy
ICsrKysrKysrKystLQogMSBmaWxlIGNoYW5nZWQsIDEwIGluc2VydGlvbnMoKyksIDIgZGVsZXRp
b25zKC0pCgpkaWZmIC0tZ2l0IGEvdXRpbC9ta2ltYWdlLmMgYi91dGlsL21raW1hZ2UuYwppbmRl
eCBmMzY0YTU3MTguLmIzYTgxNWJlNSAxMDA2NDQKLS0tIGEvdXRpbC9ta2ltYWdlLmMKKysrIGIv
dXRpbC9ta2ltYWdlLmMKQEAgLTU2LDYgKzU2LDkgQEAKIAogI3ByYWdtYSBHQ0MgZGlhZ25vc3Rp
YyBpZ25vcmVkICItV2Nhc3QtYWxpZ24iCiAKKyNkZWZpbmUgU0JBVF9IRUFERVIgICAgICAic2Jh
dCwxLFNCQVQgVmVyc2lvbixzYmF0LDEsaHR0cHM6Ly9naXRodWIuY29tL3JoYm9vdC9zaGltL2Js
b2IvbWFpbi9TQkFULm1kIgorI2RlZmluZSBTQkFUX0hFQURFUl9TSVpFIChzaXplb2YoU0JBVF9I
RUFERVIpKQorCiAjZGVmaW5lIFRBUkdFVF9OT19GSUVMRCAweGZmZmZmZmZmCiAKIC8qIHVzZSAy
MDE1LTAxLTAxVDAwOjAwOjAwKzAwMDAgYXMgYSBzdG9jayB0aW1lc3RhbXAgKi8KQEAgLTk2Myw2
ICs5NjYsMTIgQEAgZ3J1Yl9pbnN0YWxsX2dlbmVyYXRlX2ltYWdlIChjb25zdCBjaGFyICpkaXIs
IGNvbnN0IGNoYXIgKnByZWZpeCwKIAogICBpZiAoc2JhdF9wYXRoICE9IE5VTEwgJiYgKGltYWdl
X3RhcmdldC0+aWQgIT0gSU1BR0VfRUZJICYmIGltYWdlX3RhcmdldC0+aWQgIT0gSU1BR0VfUFBD
KSkKICAgICBncnViX3V0aWxfZXJyb3IgKF8oIlNCQVQgZGF0YSBjYW4gYmUgYWRkZWQgb25seSB0
byBFRkkgb3IgcG93ZXJwYy1pZWVlMTI3NSBpbWFnZXMiKSk7CisgIGVsc2UgaWYgKHNiYXRfcGF0
aCAhPSBOVUxMKQorICAgIHsKKyAgICAgIHNiYXRfc2l6ZSA9IGdydWJfdXRpbF9nZXRfaW1hZ2Vf
c2l6ZSAoc2JhdF9wYXRoKTsKKyAgICAgIGlmIChzYmF0X3NpemUgPCBTQkFUX0hFQURFUl9TSVpF
KQorICAgICAgICBncnViX3V0aWxfZXJyb3IgKF8oIiVzIGZpbGUgc2hvdWxkIGNvbnRhaW4gYXQg
bGVhc3QgYW4gU0JBVCBoZWFkZXIiKSwgc2JhdF9wYXRoKTsKKyAgICB9CiAKICAgaWYgKGFwcHNp
Z19zaXplICE9IDAgJiYgaW1hZ2VfdGFyZ2V0LT5pZCAhPSBJTUFHRV9QUEMpCiAgICAgZ3J1Yl91
dGlsX2Vycm9yIChfKCJhcHBlbmRlZCBzaWduYXR1cmUgY2FuIGJlIHN1cHBvcnQgb25seSB0byBw
b3dlcnBjLWllZWUxMjc1IGltYWdlcyIpKTsKQEAgLTEzOTYsNyArMTQwNSw3IEBAIGdydWJfaW5z
dGFsbF9nZW5lcmF0ZV9pbWFnZSAoY29uc3QgY2hhciAqZGlyLCBjb25zdCBjaGFyICpwcmVmaXgs
CiAKIAlpZiAoc2JhdF9wYXRoICE9IE5VTEwpCiAJICB7Ci0JICAgIHNiYXRfc2l6ZSA9IEFMSUdO
X0FERFIgKGdydWJfdXRpbF9nZXRfaW1hZ2Vfc2l6ZSAoc2JhdF9wYXRoKSk7CisJICAgIHNiYXRf
c2l6ZSA9IEFMSUdOX0FERFIgKHNiYXRfc2l6ZSk7CiAJICAgIHNiYXRfc2l6ZSA9IEFMSUdOX1VQ
IChzYmF0X3NpemUsIEdSVUJfUEUzMl9GSUxFX0FMSUdOTUVOVCk7CiAJICB9CiAKQEAgLTE4NTcs
NyArMTg2Niw2IEBAIGdydWJfaW5zdGFsbF9nZW5lcmF0ZV9pbWFnZSAoY29uc3QgY2hhciAqZGly
LCBjb25zdCBjaGFyICpwcmVmaXgsCiAJY2hhciAqc2JhdCA9IE5VTEw7CiAJaWYgKHNiYXRfcGF0
aCAhPSBOVUxMKQogCSAgewotCSAgICBzYmF0X3NpemUgPSBncnViX3V0aWxfZ2V0X2ltYWdlX3Np
emUgKHNiYXRfcGF0aCk7CiAJICAgIHNiYXQgPSB4bWFsbG9jIChzYmF0X3NpemUpOwogCSAgICBn
cnViX3V0aWxfbG9hZF9pbWFnZSAoc2JhdF9wYXRoLCBzYmF0KTsKIAkgICAgbGF5b3V0LnNiYXRf
c2l6ZSA9IHNiYXRfc2l6ZTsKLS0gCjIuNTAuMSAoQXBwbGUgR2l0LTE1NSkKCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
