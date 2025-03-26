Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 19084C36008
	for <grub-devel@archiver.kernel.org>; Wed, 26 Mar 2025 19:34:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1txWWB-000226-GS; Wed, 26 Mar 2025 15:34:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1txWW9-00021F-LR
 for grub-devel@gnu.org; Wed, 26 Mar 2025 15:34:25 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1txWW7-0004aJ-KB
 for grub-devel@gnu.org; Wed, 26 Mar 2025 15:34:25 -0400
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 52QCMWJP001641;
 Wed, 26 Mar 2025 19:34:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=U/QFED125hvkzUZkQ
 KcXqL6SjJEEFHm/DFT7c4Il2vM=; b=r12skJRUUyzNlZOe1nf8NfTHHjlg9zGR4
 iXn43lvskx0PkrFMcjCN5W6b2/eToq8M0FTrSLiITE1TDZgW0h3+DtWHryAbwZSS
 zkEHNYVGiIHRpwe/ehbFCG4EVsTVS2bZCzKZZSXtHGqAowdEkygZXP0krCyVDLAh
 0GVGTGF5L3IX/dM6y+eefsoElMDlwLCAnZZf4xAsLeIuO7ROYWcW8Y6ypqHb+Obu
 ZL88aA3Nh9L/OpO4M/O5xxds/2HbsO2F+Lhdqpru/ZvEpkPmwthMFCQ79cBnULML
 7qXcjOYMTj9y9N6e8QFuiQGPrPgrRr1MGI9R6zT2QEOPw57wX0taw==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 45m9ya4r8e-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 26 Mar 2025 19:34:19 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 52QJHU93005796;
 Wed, 26 Mar 2025 19:34:18 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 45ja82hpy7-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 26 Mar 2025 19:34:18 +0000
Received: from smtpav07.fra02v.mail.ibm.com (smtpav07.fra02v.mail.ibm.com
 [10.20.54.106])
 by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 52QJYFll55116152
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 26 Mar 2025 19:34:15 GMT
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 4E40020043;
 Wed, 26 Mar 2025 19:34:15 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id F223420040;
 Wed, 26 Mar 2025 19:34:12 +0000 (GMT)
Received: from sudhakarkuppusamy-laptop.ibmuc.com (unknown [9.43.40.42])
 by smtpav07.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 26 Mar 2025 19:34:12 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 mlewando@redhat.com, stefanb@linux.ibm.com, avnish@linux.ibm.com,
 nayna@linux.ibm.com, ltcgcw@linux.vnet.ibm.com, ssrish@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Subject: [PATCH v2 13/21] ieee1275: enter lockdown based on /ibm,secure-boot
Date: Thu, 27 Mar 2025 01:02:34 +0530
Message-ID: <20250326193242.703506-14-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20250326193242.703506-1-sudhakar@linux.ibm.com>
References: <20250326193242.703506-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: 7JLTH70DgFqsoDU01TjmdoGpqs5mj0Tt
X-Proofpoint-ORIG-GUID: 7JLTH70DgFqsoDU01TjmdoGpqs5mj0Tt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1095,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-03-26_09,2025-03-26_02,2024-11-22_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0
 mlxlogscore=999 mlxscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0
 priorityscore=1501 suspectscore=0 adultscore=0 phishscore=0
 impostorscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2502280000 definitions=main-2503260119
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=0.001, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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

RnJvbTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+CgpJZiB0aGUgJ2libSxzZWN1cmUt
Ym9vdCcgcHJvcGVydHkgb2YgdGhlIHJvb3Qgbm9kZSBpcyAyIG9yIGdyZWF0ZXIsCmVudGVyIGxv
Y2tkb3duLgoKU2lnbmVkLW9mZi1ieTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+ClNp
Z25lZC1vZmYtYnk6IFN1ZGhha2FyIEt1cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4K
UmV2aWV3ZWQtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGludXguaWJtLmNvbT4KUmV2aWV3
ZWQtYnk6IEF2bmlzaCBDaG91aGFuIDxhdm5pc2hAbGludXguaWJtLmNvbT4KLS0tCiBkb2NzL2dy
dWIudGV4aSAgICAgICAgICAgICAgICAgfCAgMiArLQogZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUu
ZGVmICAgIHwgIDEgKwogZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaW5pdC5jIHwgMzUgKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKwogaW5jbHVkZS9ncnViL2xvY2tkb3duLmggICAg
ICAgIHwgIDMgKystCiA0IGZpbGVzIGNoYW5nZWQsIDM5IGluc2VydGlvbnMoKyksIDIgZGVsZXRp
b25zKC0pCgpkaWZmIC0tZ2l0IGEvZG9jcy9ncnViLnRleGkgYi9kb2NzL2dydWIudGV4aQppbmRl
eCAyNWE1MWRlZTguLjUyZTI2YzhmZCAxMDA2NDQKLS0tIGEvZG9jcy9ncnViLnRleGkKKysrIGIv
ZG9jcy9ncnViLnRleGkKQEAgLTkwMTksNyArOTAxOSw3IEBAIHBsYXRmb3Jtcy4KIEBzZWN0aW9u
IExvY2tkb3duIHdoZW4gYm9vdGluZyBvbiBhIHNlY3VyZSBzZXR1cAogCiBUaGUgR1JVQiBjYW4g
YmUgbG9ja2VkIGRvd24gd2hlbiBib290ZWQgb24gYSBzZWN1cmUgYm9vdCBlbnZpcm9ubWVudCwg
Zm9yIGV4YW1wbGUKLWlmIHRoZSBVRUZJIHNlY3VyZSBib290IGlzIGVuYWJsZWQuIE9uIGEgbG9j
a2VkIGRvd24gY29uZmlndXJhdGlvbiwgdGhlIEdSVUIgd2lsbAoraWYgdGhlIFVFRkkgb3IgUG93
ZXIgc2VjdXJlIGJvb3QgaXMgZW5hYmxlZC4gT24gYSBsb2NrZWQgZG93biBjb25maWd1cmF0aW9u
LCB0aGUgR1JVQiB3aWxsCiBiZSByZXN0cmljdGVkIGFuZCBzb21lIG9wZXJhdGlvbnMvY29tbWFu
ZHMgY2Fubm90IGJlIGV4ZWN1dGVkLiBUaGlzIGFsc28gaW5jbHVkZXMKIGxpbWl0aW5nIHdoaWNo
IGZpbGVzeXN0ZW1zIGFyZSBzdXBwb3J0ZWQgdG8gdGhvc2UgdGhvdWdodCB0byBiZSBtb3JlIHJv
YnVzdCBhbmQKIHdpZGVseSB1c2VkIHdpdGhpbiBHUlVCLgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3Jl
L01ha2VmaWxlLmNvcmUuZGVmIGIvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCmluZGV4IDlj
ZjRhNjAwOS4uMWVkNTViMGUzIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvTWFrZWZpbGUuY29yZS5k
ZWYKKysrIGIvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCkBAIC0zMzEsNiArMzMxLDcgQEAg
a2VybmVsID0gewogICBwb3dlcnBjX2llZWUxMjc1ID0ga2Vybi9wb3dlcnBjL2NhY2hlLlM7CiAg
IHBvd2VycGNfaWVlZTEyNzUgPSBrZXJuL3Bvd2VycGMvZGwuYzsKICAgcG93ZXJwY19pZWVlMTI3
NSA9IGtlcm4vcG93ZXJwYy9jb21waWxlci1ydC5TOworICBwb3dlcnBjX2llZWUxMjc1ID0ga2Vy
bi9sb2NrZG93bi5jOwogCiAgIHNwYXJjNjRfaWVlZTEyNzUgPSBrZXJuL3NwYXJjNjQvY2FjaGUu
UzsKICAgc3BhcmM2NF9pZWVlMTI3NSA9IGtlcm4vc3BhcmM2NC9kbC5jOwpkaWZmIC0tZ2l0IGEv
Z3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaW5pdC5jIGIvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUv
aW5pdC5jCmluZGV4IGRmYmQwYjg5OS4uYmEzY2I3Y2ZhIDEwMDY0NAotLS0gYS9ncnViLWNvcmUv
a2Vybi9pZWVlMTI3NS9pbml0LmMKKysrIGIvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaW5pdC5j
CkBAIC00OSw2ICs0OSw3IEBACiAjaWYgZGVmaW5lZChfX3Bvd2VycGNfXykgfHwgZGVmaW5lZChf
X2kzODZfXykKICNpbmNsdWRlIDxncnViL2llZWUxMjc1L2FsbG9jLmg+CiAjZW5kaWYKKyNpbmNs
dWRlIDxncnViL2xvY2tkb3duLmg+CiAKIC8qIFRoZSBtYXhpbXVtIGhlYXAgc2l6ZSB3ZSdyZSBn
b2luZyB0byBjbGFpbSBhdCBib290LiBOb3QgdXNlZCBieSBzcGFyYy4gKi8KICNpZmRlZiBfX2kz
ODZfXwpAQCAtOTUzLDYgKzk1NCwzOCBAQCBncnViX3BhcnNlX2NtZGxpbmUgKHZvaWQpCiAgICAg
fQogfQogCitzdGF0aWMgdm9pZAorZ3J1Yl9nZXRfaWVlZTEyNzVfc2VjdXJlX2Jvb3QgKHZvaWQp
Cit7CisgIGdydWJfaWVlZTEyNzVfcGhhbmRsZV90IHJvb3Q7CisgIGludCByYzsKKyAgZ3J1Yl91
aW50MzJfdCBpc19zYjsKKworICBpZiAoZ3J1Yl9pZWVlMTI3NV9maW5kZGV2aWNlICgiLyIsICZy
b290KSkKKyAgICB7CisgICAgICBncnViX2Vycm9yIChHUlVCX0VSUl9VTktOT1dOX0RFVklDRSwg
ImNvdWxkbid0IGZpbmQgLyBub2RlIik7CisgICAgICByZXR1cm47CisgICAgfQorCisgIHJjID0g
Z3J1Yl9pZWVlMTI3NV9nZXRfaW50ZWdlcl9wcm9wZXJ0eSAocm9vdCwgImlibSxzZWN1cmUtYm9v
dCIsICZpc19zYiwgc2l6ZW9mIChpc19zYiksIDApOworICBpZiAocmMgPCAwKQorICAgIHsKKyAg
ICAgIGdydWJfZXJyb3IgKEdSVUJfRVJSX1VOS05PV05fREVWSUNFLCAiY291bGRuJ3QgZXhhbWlu
ZSAvaWJtLHNlY3VyZS1ib290IHByb3BlcnR5Iik7CisgICAgICByZXR1cm47CisgICAgfQorICAv
KgorICAgKiBpYm0sc2VjdXJlLWJvb3Q6CisgICAqIDAgLSBkaXNhYmxlZAorICAgKiAxIC0gYXVk
aXQKKyAgICogMiAtIGVuZm9yY2UKKyAgICogMyAtIGVuZm9yY2UgKyBPUy1zcGVjaWZpYyBiZWhh
dmlvdXIKKyAgICoKKyAgICogV2Ugb25seSBzdXBwb3J0IGVuZm9yY2UuCisgICAqLworICBpZiAo
aXNfc2IgPj0gMikKKyAgICBncnViX2xvY2tkb3duICgpOworfQorCiBncnViX2FkZHJfdCBncnVi
X21vZGJhc2U7CiAKIHZvaWQKQEAgLTk3OCw2ICsxMDExLDggQEAgZ3J1Yl9tYWNoaW5lX2luaXQg
KHZvaWQpCiAjZWxzZQogICBncnViX2luc3RhbGxfZ2V0X3RpbWVfbXMgKGdydWJfcnRjX2dldF90
aW1lX21zKTsKICNlbmRpZgorCisgIGdydWJfZ2V0X2llZWUxMjc1X3NlY3VyZV9ib290ICgpOwog
fQogCiB2b2lkCmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvbG9ja2Rvd24uaCBiL2luY2x1ZGUv
Z3J1Yi9sb2NrZG93bi5oCmluZGV4IDQwNTMxZmE4Mi4uZWJmZWU0YmYwIDEwMDY0NAotLS0gYS9p
bmNsdWRlL2dydWIvbG9ja2Rvd24uaAorKysgYi9pbmNsdWRlL2dydWIvbG9ja2Rvd24uaApAQCAt
MjQsNyArMjQsOCBAQAogI2RlZmluZSBHUlVCX0xPQ0tET1dOX0RJU0FCTEVEICAgICAgIDAKICNk
ZWZpbmUgR1JVQl9MT0NLRE9XTl9FTkFCTEVEICAgICAgICAxCiAKLSNpZmRlZiBHUlVCX01BQ0hJ
TkVfRUZJCisjaWYgZGVmaW5lZChHUlVCX01BQ0hJTkVfRUZJKSB8fCBcCisgICAgKGRlZmluZWQo
X19wb3dlcnBjX18pICYmIGRlZmluZWQoR1JVQl9NQUNISU5FX0lFRUUxMjc1KSkKIGV4dGVybiB2
b2lkCiBFWFBPUlRfRlVOQyAoZ3J1Yl9sb2NrZG93bikgKHZvaWQpOwogZXh0ZXJuIGludAotLSAK
Mi40My41CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
