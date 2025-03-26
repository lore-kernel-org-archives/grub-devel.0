Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D082EC36008
	for <grub-devel@archiver.kernel.org>; Wed, 26 Mar 2025 19:36:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1txWWc-0002nc-LA; Wed, 26 Mar 2025 15:34:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1txWWU-0002Xf-TW
 for grub-devel@gnu.org; Wed, 26 Mar 2025 15:34:49 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1txWWQ-0004jk-I3
 for grub-devel@gnu.org; Wed, 26 Mar 2025 15:34:46 -0400
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 52QHBQiJ017720;
 Wed, 26 Mar 2025 19:34:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=gxnAqxt6XsXo2jfbO
 9AwrBkD67bFL/EGH1j5d/UmQN8=; b=Hqcq73AvaWBXNht+pHtHA9+WZSPwWAJbX
 giBenGPziAosa0e1hZTr7bWg6CoaT9Q14/mdu6QDxIU9FEjr5dF36mG2oYO6h/dS
 hvK2/chg9wytjIdpe0OQOBX/EwSDhroNR7TItZzcV7XREJ2F2oBSCVgmZCyso09X
 MjRIHT87uedoHdipvYc0fsmrcvMkxN1PGdmsGMoLNvNyTxF3AUgzvX0VcF4WWSda
 tnAA6c/2as5mMPnPNu/7kYcn9HFAEDj1oNKTCnBnatLBNraYjkm2+B3rF6DS9YEu
 hJKITWIAcjyjUvPjdhNXOJuPUc8qd7xNK57SQvVIdv+PqxTaCJlTQ==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 45mnrwgrhr-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 26 Mar 2025 19:34:39 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 52QHw5BM020029;
 Wed, 26 Mar 2025 19:34:39 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 45j8hp20dp-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 26 Mar 2025 19:34:39 +0000
Received: from smtpav07.fra02v.mail.ibm.com (smtpav07.fra02v.mail.ibm.com
 [10.20.54.106])
 by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 52QJYZGx19071468
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 26 Mar 2025 19:34:35 GMT
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 7CA2E20043;
 Wed, 26 Mar 2025 19:34:35 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id B428720040;
 Wed, 26 Mar 2025 19:34:32 +0000 (GMT)
Received: from sudhakarkuppusamy-laptop.ibmuc.com (unknown [9.43.40.42])
 by smtpav07.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 26 Mar 2025 19:34:32 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 mlewando@redhat.com, stefanb@linux.ibm.com, avnish@linux.ibm.com,
 nayna@linux.ibm.com, ltcgcw@linux.vnet.ibm.com, ssrish@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Subject: [PATCH v2 18/21] powerpc_ieee1275: set use_static_keys flag
Date: Thu, 27 Mar 2025 01:02:39 +0530
Message-ID: <20250326193242.703506-19-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20250326193242.703506-1-sudhakar@linux.ibm.com>
References: <20250326193242.703506-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: XK5Za78hNg9_cQzHLJgmY-cDGPH7aJeL
X-Proofpoint-ORIG-GUID: XK5Za78hNg9_cQzHLJgmY-cDGPH7aJeL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1095,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-03-26_09,2025-03-26_02,2024-11-22_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 mlxscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 malwarescore=0 spamscore=0 phishscore=0
 mlxlogscore=999 lowpriorityscore=0 suspectscore=0 adultscore=0 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.19.0-2502280000
 definitions=main-2503260119
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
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

SW50cm9kdWNlIHRoZSB1c2Vfc3RhdGljX2tleXMgZmxhZyB0byBpbmRpY2F0ZSB0aGF0IHN0YXRp
YyBrZXlzIGFyZSB0byBiZSB1c2VkCnJhdGhlciB0aGFuIGtleXMgZnJvbSB0aGUgUEtTIHN0b3Jh
Z2UncyBEQiB2YXJpYWJsZS4gVGhpcyB2YXJpYWJsZSBpcyBzZXQgd2hlbgpTZWN1cmUgQm9vdCBp
cyBlbmFibGVkIHdpdGggUEtTIGJ1dCB0aGUgREIgdmFyaWFibGUgaXMgbm90IHByZXNlbnQgaW4g
dGhlIFBLUyBzdG9yYWdlLgpUaGUgYXBwZW5kZWRzaWcgbW9kdWxlIHdvdWxkIHVzZSB0aGlzIHZh
cmlhYmxlIHRvIGV4dHJhY3QgdGhlIGRlZmF1bHQgREIga2V5cyBmcm9tCnRoZSBFTEYgbm90ZSBh
bmQgc3RvcmUgdGhlIGtleXMgZm91bmQgdGhlcmUgaW4gdGhlIHRydXN0ZWRsaXN0LgoKU2lnbmVk
LW9mZi1ieTogU3VkaGFrYXIgS3VwcHVzYW15IDxzdWRoYWthckBsaW51eC5pYm0uY29tPgpSZXZp
ZXdlZC1ieTogU3RlZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgpSZXZpZXdlZC1i
eTogQXZuaXNoIENob3VoYW4gPGF2bmlzaEBsaW51eC5pYm0uY29tPgotLS0KIC4uLi9rZXJuL3Bv
d2VycGMvaWVlZTEyNzUvcGxhdGZvcm1fa2V5c3RvcmUuYyAgICB8IDE2ICsrKysrKysrKysrKysr
Ky0KIGdydWItY29yZS90ZXJtL3RwYXJtLmMgICAgICAgICAgICAgICAgICAgICAgICAgICB8ICAx
IC0KIC4uLi9ncnViL3Bvd2VycGMvaWVlZTEyNzUvcGxhdGZvcm1fa2V5c3RvcmUuaCAgICB8IDEx
ICsrKysrKy0tLS0tCiBpbmNsdWRlL2dydWIvdHlwZXMuaCAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgfCAgMiArKwogNCBmaWxlcyBjaGFuZ2VkLCAyMyBpbnNlcnRpb25zKCspLCA3IGRlbGV0
aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL3Bvd2VycGMvaWVlZTEyNzUvcGxh
dGZvcm1fa2V5c3RvcmUuYyBiL2dydWItY29yZS9rZXJuL3Bvd2VycGMvaWVlZTEyNzUvcGxhdGZv
cm1fa2V5c3RvcmUuYwppbmRleCBjZjFkMDU1NWUuLmE4M2ZjZjdjZCAxMDA2NDQKLS0tIGEvZ3J1
Yi1jb3JlL2tlcm4vcG93ZXJwYy9pZWVlMTI3NS9wbGF0Zm9ybV9rZXlzdG9yZS5jCisrKyBiL2dy
dWItY29yZS9rZXJuL3Bvd2VycGMvaWVlZTEyNzUvcGxhdGZvcm1fa2V5c3RvcmUuYwpAQCAtMzQs
NyArMzQsMTEgQEAKIC8qIFBsYXRmb3JtIEtleXN0b3JlICovCiBzdGF0aWMgZ3J1Yl9zaXplX3Qg
cGtzX21heF9vYmplY3Rfc2l6ZTsKIGdydWJfdWludDhfdCBncnViX3Brc191c2Vfa2V5c3RvcmUg
PSAwOwotZ3J1Yl9wa3NfdCBncnViX3Brc19rZXlzdG9yZSA9IHsgLmRiID0gTlVMTCwgLmRieCA9
IE5VTEwsIC5kYl9lbnRyaWVzID0gMCwgLmRieF9lbnRyaWVzID0gMCB9OworZ3J1Yl9wa3NfdCBn
cnViX3Brc19rZXlzdG9yZSA9IHsgLmRiID0gTlVMTCwKKyAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgIC5kYnggPSBOVUxMLAorICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
LmRiX2VudHJpZXMgPSAwLAorICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgLmRieF9l
bnRyaWVzID0gMCwKKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIC51c2Vfc3RhdGlj
X2tleXMgPSBmYWxzZSB9OwogCiAvKiBDb252ZXJ0IHRoZSBlc2wgZGF0YSBpbnRvIHRoZSBFU0wg
Ki8KIHN0YXRpYyBncnViX2VzbF90ICoKQEAgLTMxMiw2ICszMTYsMTYgQEAgZ3J1Yl9wa3Nfa2V5
c3RvcmVfaW5pdCAodm9pZCkKICAgICAgIGdydWJfbWVtc2V0ICgmZ3J1Yl9wa3Nfa2V5c3RvcmUs
IDAsIHNpemVvZiAoZ3J1Yl9wa3NfdCkpOwogICAgICAgLyogREIgKi8KICAgICAgIHJjID0gcmVh
ZF9zZWN1cmVfYm9vdF92YXJpYWJsZXMgKDAsIERCLCAmZ3J1Yl9wa3Nfa2V5c3RvcmUuZGIsICZn
cnViX3Brc19rZXlzdG9yZS5kYl9lbnRyaWVzKTsKKyAgICAgIGlmIChyYyA9PSBQS1NfT0JKRUNU
X05PVF9GT1VORCkKKyAgICAgICAgeworICAgICAgICAgIHJjID0gR1JVQl9FUlJfTk9ORTsKKyAg
ICAgICAgICAvKgorICAgICAgICAgICAqIERCIHZhcmlhYmxlIHdvbid0IGJlIGF2YWlsYWJsZSBi
eSBkZWZhdWx0IGluIFBLUy4KKyAgICAgICAgICAgKiBTbywgaXQgd2lsbCBsb2FkIHRoZSBEZWZh
dWx0IEtleXMgZnJvbSBFTEYgTm90ZQorICAgICAgICAgICAqLworICAgICAgICAgIGdydWJfcGtz
X2tleXN0b3JlLnVzZV9zdGF0aWNfa2V5cyA9IHRydWU7CisgICAgICAgIH0KKwogICAgICAgaWYg
KHJjID09IEdSVUJfRVJSX05PTkUpCiAgICAgICAgIHsKICAgICAgICAgICAvKiBEQlggKi8KZGlm
ZiAtLWdpdCBhL2dydWItY29yZS90ZXJtL3RwYXJtLmMgYi9ncnViLWNvcmUvdGVybS90cGFybS5j
CmluZGV4IGZiNWIxNWE4OC4uZjJkYjMyNWY2IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvdGVybS90
cGFybS5jCisrKyBiL2dydWItY29yZS90ZXJtL3RwYXJtLmMKQEAgLTQ2LDcgKzQ2LDYgQEAKIC8q
CiAgKiBDb21tb24vdHJvdWJsZXNvbWUgY2hhcmFjdGVyIGRlZmluaXRpb25zCiAgKi8KLXR5cGVk
ZWYgY2hhciBncnViX2Jvb2xfdDsKICNpZm5kZWYgRkFMU0UKICMgZGVmaW5lIEZBTFNFICgwKQog
I2VuZGlmCmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvcG93ZXJwYy9pZWVlMTI3NS9wbGF0Zm9y
bV9rZXlzdG9yZS5oIGIvaW5jbHVkZS9ncnViL3Bvd2VycGMvaWVlZTEyNzUvcGxhdGZvcm1fa2V5
c3RvcmUuaAppbmRleCAwNjQxYWRiMGYuLjg3MGZiOGNjNSAxMDA2NDQKLS0tIGEvaW5jbHVkZS9n
cnViL3Bvd2VycGMvaWVlZTEyNzUvcGxhdGZvcm1fa2V5c3RvcmUuaAorKysgYi9pbmNsdWRlL2dy
dWIvcG93ZXJwYy9pZWVlMTI3NS9wbGF0Zm9ybV9rZXlzdG9yZS5oCkBAIC0xOTksMTAgKzE5OSwx
MSBAQCBzdHJ1Y3QgZ3J1Yl9wa3Nfc2QKIC8qIFRoZSBzdHJ1Y3R1cmUgb2YgYSBQS1MuKi8KIHN0
cnVjdCBncnViX3BrcwogewotICBncnViX3Brc19zZF90ICpkYjsgICAgICAgIC8qIHNpZ25hdHVy
ZSBkYXRhYmFzZSAqLwotICBncnViX3Brc19zZF90ICpkYng7ICAgICAgIC8qIGZvcmJpZGRlbiBz
aWduYXR1cmUgZGF0YWJhc2UgKi8KLSAgZ3J1Yl9zaXplX3QgZGJfZW50cmllczsgICAvKiBzaXpl
IG9mIHNpZ25hdHVyZSBkYXRhYmFzZSAqLwotICBncnViX3NpemVfdCBkYnhfZW50cmllczsgIC8q
IHNpemUgb2YgZm9yYmlkZGVuIHNpZ25hdHVyZSBkYXRhYmFzZSAqLworICBncnViX3Brc19zZF90
ICpkYjsgICAgICAgICAgLyogc2lnbmF0dXJlIGRhdGFiYXNlICovCisgIGdydWJfcGtzX3NkX3Qg
KmRieDsgICAgICAgICAvKiBmb3JiaWRkZW4gc2lnbmF0dXJlIGRhdGFiYXNlICovCisgIGdydWJf
c2l6ZV90IGRiX2VudHJpZXM7ICAgICAvKiBzaXplIG9mIHNpZ25hdHVyZSBkYXRhYmFzZSAqLwor
ICBncnViX3NpemVfdCBkYnhfZW50cmllczsgICAgLyogc2l6ZSBvZiBmb3JiaWRkZW4gc2lnbmF0
dXJlIGRhdGFiYXNlICovCisgIGdydWJfYm9vbF90IHVzZV9zdGF0aWNfa2V5czsvKiBmbGFnIHRv
IGluZGljYXRlIHVzZSBvZiBzdGF0aWMga2V5cyAqLwogfSBHUlVCX1BBQ0tFRDsKIAogI2lmZGVm
IF9fcG93ZXJwY19fCkBAIC0yMTcsNyArMjE4LDcgQEAgZXh0ZXJuIGdydWJfcGtzX3QgRVhQT1JU
X1ZBUihncnViX3Brc19rZXlzdG9yZSk7CiAjZWxzZQogCiAjZGVmaW5lIGdydWJfcGtzX3VzZV9r
ZXlzdG9yZQkwCi1ncnViX3Brc190IGdydWJfcGtzX2tleXN0b3JlID0ge05VTEwsIE5VTEwsIDAs
IDB9OworZ3J1Yl9wa3NfdCBncnViX3Brc19rZXlzdG9yZSA9IHtOVUxMLCBOVUxMLCAwLCAwLCBm
YWxzZX07CiB2b2lkIGdydWJfcGtzX2ZyZWVfa2V5c3RvcmUgKHZvaWQpOwogCiAjZW5kaWYKZGlm
ZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi90eXBlcy5oIGIvaW5jbHVkZS9ncnViL3R5cGVzLmgKaW5k
ZXggY2U5MTRkZWNiLi44NjVkNTZhN2UgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi90eXBlcy5o
CisrKyBiL2luY2x1ZGUvZ3J1Yi90eXBlcy5oCkBAIC0zOTcsNCArMzk3LDYgQEAgc3RydWN0IGdy
dWJfdXVpZAogICBncnViX3VpbnQ4X3QgYltHUlVCX1VVSURfU0laRV07CiB9OwogCit0eXBlZGVm
IGNoYXIgZ3J1Yl9ib29sX3Q7CisKICNlbmRpZiAvKiAhIEdSVUJfVFlQRVNfSEVBREVSICovCi0t
IAoyLjQzLjUKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
