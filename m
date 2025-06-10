Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6F987C677C4
	for <grub-devel@archiver.kernel.org>; Tue, 10 Jun 2025 16:04:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uP1Si-0007sF-TU; Tue, 10 Jun 2025 12:04:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uP1IN-00077M-Ch
 for grub-devel@gnu.org; Tue, 10 Jun 2025 11:53:51 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uP1IL-0007gp-N7
 for grub-devel@gnu.org; Tue, 10 Jun 2025 11:53:51 -0400
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 55A9ST7K011623;
 Tue, 10 Jun 2025 15:53:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=IBD6Gz8HjkG0+PGqn
 VSgv+9df9IzkR9w1JakDbXS584=; b=AS/mD67EEMvic2VA/qK+4LiYBLvhjIFQd
 IRQzT7iqTzO28OPFSwMx7d1Ud0z5J+pr/J1b1cEAE7z2E+qjp0m6KsO0a0H263Ww
 e8IRLaKuQ1rNe4X4d4eVfq83WbseV1OxP/wmEvOnDGcnSrK7oBvfWql4tl4aMMAL
 FfjsesYEsfcNw/LPGvS21qd216aknjb2IWVkFdG3X+0uJNmvGZPQECvZdxhLE4QN
 anSSVu11ihXiKWRm/06If4tgVDClbfWn4nsTeVhFUBKc6/cGItfFDNqKJqGqzwBL
 /GzUFxOlMWbSWfnJUXIxrZBdzK70zxU3kWrYC6FoLXYJyp96CsVrw==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 474hgueeen-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 10 Jun 2025 15:53:47 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 55AEpncC019594;
 Tue, 10 Jun 2025 15:53:46 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4752f2atut-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 10 Jun 2025 15:53:46 +0000
Received: from smtpav01.fra02v.mail.ibm.com (smtpav01.fra02v.mail.ibm.com
 [10.20.54.100])
 by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 55AFrg6X57278848
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 10 Jun 2025 15:53:43 GMT
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D428B2004B;
 Tue, 10 Jun 2025 15:53:42 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 5415F20040;
 Tue, 10 Jun 2025 15:53:39 +0000 (GMT)
Received: from thinkpadT15.ibmuc.com (unknown [9.39.21.107])
 by smtpav01.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 10 Jun 2025 15:53:39 +0000 (GMT)
From: Sudhakar <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com, msuchanek@suse.com, mlewando@redhat.com,
 glin@suse.com, stefanb@linux.ibm.com, avnish@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Subject: [PATCH v3 16/25] ieee1275: enter lockdown based on /ibm,secure-boot
Date: Tue, 10 Jun 2025 21:20:50 +0530
Message-ID: <20250610155100.440044-17-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250610155100.440044-1-sudhakar@linux.ibm.com>
References: <20250610155100.440044-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=Pfr/hjhd c=1 sm=1 tr=0 ts=6848550b cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=6IFa9wvqVegA:10 a=JuTF4qcAAAAA:8 a=VnNF1IyMAAAA:8 a=hag4-4xlV5akHrubKOcA:9
 a=WlT8qwTXB_Kj6um4hl3b:22
X-Proofpoint-GUID: 462PnO80-JZE8Bh9Ftfpu36c9gSQCJge
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNjEwMDEyMiBTYWx0ZWRfX7nTNeUAdRR0a
 JH91/HjsRS02e8S4HmwUYTk/dGTRDnQIbx+kRcDtFNEdGa+aIxtWGQg2GWri2isUYzImGCkGsrw
 v46L24bO6bzf94R5vtZHgg069mQpT8VGmIzt2saMZuxO4YrqhQJszLC6BgKoWw0iEQtgrXrha0f
 WrLb+/1BEMu57tv6WdJCLBWQwoXnI2dzpwQV/xq7+E5+R3kD49jkTk+VY2PPeQ00PpRjcgJ8gtA
 2I+HstW9cVV9LnOjuso28KY6MTslTXoenQ5SFjJ5unDw9yHm0zv86myArod9tQFIfKczkHjBAAu
 SR5BatjI1os4zukoZJA+0XExWck8vshUGeslbwhgrkdFvCKXKT0YmHp0NNEGbyWWyhmkhGCx2Kb
 S/p3Vz+/3wVfITiBpXHKiVHW3a8OFKJngFqzOWUDBUR9u0qkhwmiQAEyL07p2jLLWZ91xerW
X-Proofpoint-ORIG-GUID: 462PnO80-JZE8Bh9Ftfpu36c9gSQCJge
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-06-10_07,2025-06-10_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0
 priorityscore=1501 impostorscore=0 suspectscore=0 adultscore=0
 clxscore=1015 phishscore=0 bulkscore=0 malwarescore=0 mlxlogscore=999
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

RnJvbTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+CgpJZiB0aGUgJ2libSxzZWN1cmUt
Ym9vdCcgcHJvcGVydHkgb2YgdGhlIHJvb3Qgbm9kZSBpcyAyIG9yIGdyZWF0ZXIsCmVudGVyIGxv
Y2tkb3duLgoKU2lnbmVkLW9mZi1ieTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+ClNp
Z25lZC1vZmYtYnk6IFN1ZGhha2FyIEt1cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4K
UmV2aWV3ZWQtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGludXguaWJtLmNvbT4KUmV2aWV3
ZWQtYnk6IEF2bmlzaCBDaG91aGFuIDxhdm5pc2hAbGludXguaWJtLmNvbT4KLS0tCiBkb2NzL2dy
dWIudGV4aSAgICAgICAgICAgICAgICAgfCAgMiArLQogZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUu
ZGVmICAgIHwgIDEgKwogZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaW5pdC5jIHwgMzYgKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKwogaW5jbHVkZS9ncnViL2xvY2tkb3duLmggICAg
ICAgIHwgIDMgKystCiA0IGZpbGVzIGNoYW5nZWQsIDQwIGluc2VydGlvbnMoKyksIDIgZGVsZXRp
b25zKC0pCgpkaWZmIC0tZ2l0IGEvZG9jcy9ncnViLnRleGkgYi9kb2NzL2dydWIudGV4aQppbmRl
eCA0NzNiODI2ZWIuLmM5N2JhZWI0NyAxMDA2NDQKLS0tIGEvZG9jcy9ncnViLnRleGkKKysrIGIv
ZG9jcy9ncnViLnRleGkKQEAgLTkwNjIsNyArOTA2Miw3IEBAIHBsYXRmb3Jtcy4KIEBzZWN0aW9u
IExvY2tkb3duIHdoZW4gYm9vdGluZyBvbiBhIHNlY3VyZSBzZXR1cAogCiBUaGUgR1JVQiBjYW4g
YmUgbG9ja2VkIGRvd24gd2hlbiBib290ZWQgb24gYSBzZWN1cmUgYm9vdCBlbnZpcm9ubWVudCwg
Zm9yIGV4YW1wbGUKLWlmIHRoZSBVRUZJIHNlY3VyZSBib290IGlzIGVuYWJsZWQuIE9uIGEgbG9j
a2VkIGRvd24gY29uZmlndXJhdGlvbiwgdGhlIEdSVUIgd2lsbAoraWYgdGhlIFVFRkkgb3IgUG93
ZXIgc2VjdXJlIGJvb3QgaXMgZW5hYmxlZC4gT24gYSBsb2NrZWQgZG93biBjb25maWd1cmF0aW9u
LCB0aGUgR1JVQiB3aWxsCiBiZSByZXN0cmljdGVkIGFuZCBzb21lIG9wZXJhdGlvbnMvY29tbWFu
ZHMgY2Fubm90IGJlIGV4ZWN1dGVkLiBUaGlzIGFsc28gaW5jbHVkZXMKIGxpbWl0aW5nIHdoaWNo
IGZpbGVzeXN0ZW1zIGFyZSBzdXBwb3J0ZWQgdG8gdGhvc2UgdGhvdWdodCB0byBiZSBtb3JlIHJv
YnVzdCBhbmQKIHdpZGVseSB1c2VkIHdpdGhpbiBHUlVCLgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3Jl
L01ha2VmaWxlLmNvcmUuZGVmIGIvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCmluZGV4IGNh
MTFiMzM3OS4uOTQ0OTJjNDMxIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvTWFrZWZpbGUuY29yZS5k
ZWYKKysrIGIvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCkBAIC0zMzEsNiArMzMxLDcgQEAg
a2VybmVsID0gewogICBwb3dlcnBjX2llZWUxMjc1ID0ga2Vybi9wb3dlcnBjL2NhY2hlLlM7CiAg
IHBvd2VycGNfaWVlZTEyNzUgPSBrZXJuL3Bvd2VycGMvZGwuYzsKICAgcG93ZXJwY19pZWVlMTI3
NSA9IGtlcm4vcG93ZXJwYy9jb21waWxlci1ydC5TOworICBwb3dlcnBjX2llZWUxMjc1ID0ga2Vy
bi9sb2NrZG93bi5jOwogCiAgIHNwYXJjNjRfaWVlZTEyNzUgPSBrZXJuL3NwYXJjNjQvY2FjaGUu
UzsKICAgc3BhcmM2NF9pZWVlMTI3NSA9IGtlcm4vc3BhcmM2NC9kbC5jOwpkaWZmIC0tZ2l0IGEv
Z3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaW5pdC5jIGIvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUv
aW5pdC5jCmluZGV4IGE1NTg2Zjg1Yi4uNzA2YThkMjM2IDEwMDY0NAotLS0gYS9ncnViLWNvcmUv
a2Vybi9pZWVlMTI3NS9pbml0LmMKKysrIGIvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaW5pdC5j
CkBAIC00OSw2ICs0OSw3IEBACiAjaWYgZGVmaW5lZChfX3Bvd2VycGNfXykgfHwgZGVmaW5lZChf
X2kzODZfXykKICNpbmNsdWRlIDxncnViL2llZWUxMjc1L2FsbG9jLmg+CiAjZW5kaWYKKyNpbmNs
dWRlIDxncnViL2xvY2tkb3duLmg+CiAKIC8qIFRoZSBtYXhpbXVtIGhlYXAgc2l6ZSB3ZSdyZSBn
b2luZyB0byBjbGFpbSBhdCBib290LiBOb3QgdXNlZCBieSBzcGFyYy4gKi8KICNpZmRlZiBfX2kz
ODZfXwpAQCAtOTk1LDYgKzk5NiwzOSBAQCBncnViX3BhcnNlX2NtZGxpbmUgKHZvaWQpCiAgICAg
fQogfQogCitzdGF0aWMgdm9pZAorZ3J1Yl9nZXRfaWVlZTEyNzVfc2VjdXJlX2Jvb3QgKHZvaWQp
Cit7CisgIGdydWJfaWVlZTEyNzVfcGhhbmRsZV90IHJvb3Q7CisgIGludCByYzsKKyAgZ3J1Yl91
aW50MzJfdCBpc19zYjsKKworICByYyA9IGdydWJfaWVlZTEyNzVfZmluZGRldmljZSAoIi8iLCAm
cm9vdCk7CisgIGlmIChyYyAhPSAwKQorICAgIHsKKyAgICAgIGdydWJfZXJyb3IgKEdSVUJfRVJS
X1VOS05PV05fREVWSUNFLCAiY291bGRuJ3QgZmluZCAvIG5vZGUiKTsKKyAgICAgIHJldHVybjsK
KyAgICB9CisKKyAgcmMgPSBncnViX2llZWUxMjc1X2dldF9pbnRlZ2VyX3Byb3BlcnR5IChyb290
LCAiaWJtLHNlY3VyZS1ib290IiwgJmlzX3NiLCBzaXplb2YgKGlzX3NiKSwgMCk7CisgIGlmIChy
YyAhPSAwKQorICAgIHsKKyAgICAgIGdydWJfZXJyb3IgKEdSVUJfRVJSX1VOS05PV05fREVWSUNF
LCAiY291bGRuJ3QgZXhhbWluZSAvaWJtLHNlY3VyZS1ib290IHByb3BlcnR5Iik7CisgICAgICBy
ZXR1cm47CisgICAgfQorICAvKgorICAgKiBpYm0sc2VjdXJlLWJvb3Q6CisgICAqIDAgLSBkaXNh
YmxlZAorICAgKiAxIC0gYXVkaXQKKyAgICogMiAtIGVuZm9yY2UKKyAgICogMyAtIGVuZm9yY2Ug
KyBPUy1zcGVjaWZpYyBiZWhhdmlvdXIKKyAgICoKKyAgICogV2Ugb25seSBzdXBwb3J0IGVuZm9y
Y2UuCisgICAqLworICBpZiAoaXNfc2IgPj0gMikKKyAgICBncnViX2xvY2tkb3duICgpOworfQor
CiBncnViX2FkZHJfdCBncnViX21vZGJhc2U7CiAKIHZvaWQKQEAgLTEwMjAsNiArMTA1NCw4IEBA
IGdydWJfbWFjaGluZV9pbml0ICh2b2lkKQogI2Vsc2UKICAgZ3J1Yl9pbnN0YWxsX2dldF90aW1l
X21zIChncnViX3J0Y19nZXRfdGltZV9tcyk7CiAjZW5kaWYKKworICBncnViX2dldF9pZWVlMTI3
NV9zZWN1cmVfYm9vdCAoKTsKIH0KIAogdm9pZApkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL2xv
Y2tkb3duLmggYi9pbmNsdWRlL2dydWIvbG9ja2Rvd24uaAppbmRleCA0MDUzMWZhODIuLmViZmVl
NGJmMCAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL2xvY2tkb3duLmgKKysrIGIvaW5jbHVkZS9n
cnViL2xvY2tkb3duLmgKQEAgLTI0LDcgKzI0LDggQEAKICNkZWZpbmUgR1JVQl9MT0NLRE9XTl9E
SVNBQkxFRCAgICAgICAwCiAjZGVmaW5lIEdSVUJfTE9DS0RPV05fRU5BQkxFRCAgICAgICAgMQog
Ci0jaWZkZWYgR1JVQl9NQUNISU5FX0VGSQorI2lmIGRlZmluZWQoR1JVQl9NQUNISU5FX0VGSSkg
fHwgXAorICAgIChkZWZpbmVkKF9fcG93ZXJwY19fKSAmJiBkZWZpbmVkKEdSVUJfTUFDSElORV9J
RUVFMTI3NSkpCiBleHRlcm4gdm9pZAogRVhQT1JUX0ZVTkMgKGdydWJfbG9ja2Rvd24pICh2b2lk
KTsKIGV4dGVybiBpbnQKLS0gCjIuNDkuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251
Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
