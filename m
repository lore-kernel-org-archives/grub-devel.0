Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6904AE77187
	for <grub-devel@archiver.kernel.org>; Wed, 18 Dec 2024 14:59:48 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tNvWI-00066d-TM; Wed, 18 Dec 2024 09:59:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1tNvWF-0005zF-Ju
 for grub-devel@gnu.org; Wed, 18 Dec 2024 09:59:23 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1tNvW8-00061z-J4
 for grub-devel@gnu.org; Wed, 18 Dec 2024 09:59:23 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 4BIE6RhV009162;
 Wed, 18 Dec 2024 14:59:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=YJg+v54+4hUBt+c8c
 JVgESRZorJI0bj5x4XqC15ii6s=; b=O9nyiAjjTSQFxJyQg6ESBjcpYTMROMTe1
 zm4ZnkzZftn35Mc4ce2Ed6X9/LISf0t8RoxYYVB3DXsq9ZpgrObRkmDJNTUUfz3K
 ++FivFnn42geDTnBI1Ks3pSPzu5fhHbN9jvroDAeUBT4QHDreCJQbTqmr3f2pC4F
 oySkji4ncSTCG7YOtDJOlrkQHSQu2tgggDM41Eetp2awa9ft1OV3FWcuVDEIJorP
 v6X6PH3BZGZOCjr6ZZeoyge8Y1p4HToEckkqvHzzMohGqOJzUK8HgZB7gMkeACBs
 /Z8EJBMb2TQhAd6Chs8rTNeSZcO2SMvMHd3x6kI8igetgcz68LJAg==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 43kyv4r9uq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 18 Dec 2024 14:59:13 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 4BIBm0Ow029312;
 Wed, 18 Dec 2024 14:58:59 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 43hmbsrmdn-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 18 Dec 2024 14:58:59 +0000
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 4BIEwtNC14287244
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 18 Dec 2024 14:58:55 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 639DC20049;
 Wed, 18 Dec 2024 14:58:55 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 10F6820040;
 Wed, 18 Dec 2024 14:58:53 +0000 (GMT)
Received: from sudhakarkuppusamy-laptop.ibmuc.com (unknown [9.43.100.95])
 by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 18 Dec 2024 14:58:52 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, stefanb@linux.ibm.com,
 avnish@linux.ibm.com, nayna@linux.ibm.com, ssrish@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Subject: [PATCH v1 13/21] ieee1275: enter lockdown based on /ibm,secure-boot
Date: Wed, 18 Dec 2024 20:26:39 +0530
Message-ID: <20241218145647.1390837-14-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20241218145647.1390837-1-sudhakar@linux.ibm.com>
References: <20241218145647.1390837-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: hoPzITndF9UinOMXEziFu3Rnb1pUb7nv
X-Proofpoint-ORIG-GUID: hoPzITndF9UinOMXEziFu3Rnb1pUb7nv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-15_01,2024-10-11_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0
 lowpriorityscore=0 mlxlogscore=999 mlxscore=0 spamscore=0 impostorscore=0
 priorityscore=1501 adultscore=0 phishscore=0 bulkscore=0 clxscore=1015
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.19.0-2411120000
 definitions=main-2412180117
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -37
X-Spam_score: -3.8
X-Spam_bar: ---
X-Spam_report: (-3.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=-1.116, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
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
LS0tCiBkb2NzL2dydWIudGV4aSAgICAgICAgICAgICAgICAgfCAgNCArKy0tCiBncnViLWNvcmUv
TWFrZWZpbGUuY29yZS5kZWYgICAgfCAgMSArCiBncnViLWNvcmUva2Vybi9pZWVlMTI3NS9pbml0
LmMgfCAyOCArKysrKysrKysrKysrKysrKysrKysrKysrKysrCiBpbmNsdWRlL2dydWIvbG9ja2Rv
d24uaCAgICAgICAgfCAgMyArKy0KIDQgZmlsZXMgY2hhbmdlZCwgMzMgaW5zZXJ0aW9ucygrKSwg
MyBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9kb2NzL2dydWIudGV4aSBiL2RvY3MvZ3J1Yi50
ZXhpCmluZGV4IGY3MWNlOWZmYy4uNmI2MzRmMTExIDEwMDY0NAotLS0gYS9kb2NzL2dydWIudGV4
aQorKysgYi9kb2NzL2dydWIudGV4aQpAQCAtODk1OSw4ICs4OTU5LDggQEAgcGxhdGZvcm1zLgog
QHNlY3Rpb24gTG9ja2Rvd24gd2hlbiBib290aW5nIG9uIGEgc2VjdXJlIHNldHVwCiAKIFRoZSBH
UlVCIGNhbiBiZSBsb2NrZWQgZG93biB3aGVuIGJvb3RlZCBvbiBhIHNlY3VyZSBib290IGVudmly
b25tZW50LCBmb3IgZXhhbXBsZQotaWYgdGhlIFVFRkkgc2VjdXJlIGJvb3QgaXMgZW5hYmxlZC4g
T24gYSBsb2NrZWQgZG93biBjb25maWd1cmF0aW9uLCB0aGUgR1JVQiB3aWxsCi1iZSByZXN0cmlj
dGVkIGFuZCBzb21lIG9wZXJhdGlvbnMvY29tbWFuZHMgY2Fubm90IGJlIGV4ZWN1dGVkLgoraWYg
VUVGSSBvciBQb3dlciBzZWN1cmUgYm9vdCBpcyBlbmFibGVkLiBPbiBhIGxvY2tlZCBkb3duIGNv
bmZpZ3VyYXRpb24sIHRoZQorR1JVQiB3aWxsIGJlIHJlc3RyaWN0ZWQgYW5kIHNvbWUgb3BlcmF0
aW9ucy9jb21tYW5kcyBjYW5ub3QgYmUgZXhlY3V0ZWQuCiAKIFRoZSBAc2FtcHtsb2NrZG93bn0g
dmFyaWFibGUgaXMgc2V0IHRvIEBzYW1we3l9IHdoZW4gdGhlIEdSVUIgaXMgbG9ja2VkIGRvd24u
CiBPdGhlcndpc2UgaXQgZG9lcyBub3QgZXhpdC4KZGlmZiAtLWdpdCBhL2dydWItY29yZS9NYWtl
ZmlsZS5jb3JlLmRlZiBiL2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZgppbmRleCA5Y2Y0YTYw
MDkuLjFlZDU1YjBlMyAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCisr
KyBiL2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZgpAQCAtMzMxLDYgKzMzMSw3IEBAIGtlcm5l
bCA9IHsKICAgcG93ZXJwY19pZWVlMTI3NSA9IGtlcm4vcG93ZXJwYy9jYWNoZS5TOwogICBwb3dl
cnBjX2llZWUxMjc1ID0ga2Vybi9wb3dlcnBjL2RsLmM7CiAgIHBvd2VycGNfaWVlZTEyNzUgPSBr
ZXJuL3Bvd2VycGMvY29tcGlsZXItcnQuUzsKKyAgcG93ZXJwY19pZWVlMTI3NSA9IGtlcm4vbG9j
a2Rvd24uYzsKIAogICBzcGFyYzY0X2llZWUxMjc1ID0ga2Vybi9zcGFyYzY0L2NhY2hlLlM7CiAg
IHNwYXJjNjRfaWVlZTEyNzUgPSBrZXJuL3NwYXJjNjQvZGwuYzsKZGlmZiAtLWdpdCBhL2dydWIt
Y29yZS9rZXJuL2llZWUxMjc1L2luaXQuYyBiL2dydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQu
YwppbmRleCBkZmJkMGI4OTkuLjU5OTg0YjYwNSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2tlcm4v
aWVlZTEyNzUvaW5pdC5jCisrKyBiL2dydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQuYwpAQCAt
NDksNiArNDksNyBAQAogI2lmIGRlZmluZWQoX19wb3dlcnBjX18pIHx8IGRlZmluZWQoX19pMzg2
X18pCiAjaW5jbHVkZSA8Z3J1Yi9pZWVlMTI3NS9hbGxvYy5oPgogI2VuZGlmCisjaW5jbHVkZSA8
Z3J1Yi9sb2NrZG93bi5oPgogCiAvKiBUaGUgbWF4aW11bSBoZWFwIHNpemUgd2UncmUgZ29pbmcg
dG8gY2xhaW0gYXQgYm9vdC4gTm90IHVzZWQgYnkgc3BhcmMuICovCiAjaWZkZWYgX19pMzg2X18K
QEAgLTk1Myw2ICs5NTQsMzEgQEAgZ3J1Yl9wYXJzZV9jbWRsaW5lICh2b2lkKQogICAgIH0KIH0K
IAorc3RhdGljIHZvaWQKK2dydWJfZ2V0X2llZWUxMjc1X3NlY3VyZV9ib290ICh2b2lkKQorewor
ICBncnViX2llZWUxMjc1X3BoYW5kbGVfdCByb290OworICBpbnQgcmM7CisgIGdydWJfdWludDMy
X3QgaXNfc2I7CisKKyAgZ3J1Yl9pZWVlMTI3NV9maW5kZGV2aWNlICgiLyIsICZyb290KTsKKwor
ICByYyA9IGdydWJfaWVlZTEyNzVfZ2V0X2ludGVnZXJfcHJvcGVydHkgKHJvb3QsICJpYm0sc2Vj
dXJlLWJvb3QiLCAmaXNfc2IsCisgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgc2l6ZW9mIChpc19zYiksIDApOworCisgIC8qCisgICAqIGlibSxzZWN1cmUtYm9vdDoK
KyAgICogMCAtIGRpc2FibGVkCisgICAqIDEgLSBhdWRpdAorICAgKiAyIC0gZW5mb3JjZQorICAg
KiAzIC0gZW5mb3JjZSArIE9TLXNwZWNpZmljIGJlaGF2aW91cgorICAgKgorICAgKiBXZSBvbmx5
IHN1cHBvcnQgZW5mb3JjZS4KKyAgICovCisgIGlmIChyYyA+PSAwICYmIGlzX3NiID49IDIpCisg
ICAgZ3J1Yl9sb2NrZG93biAoKTsKK30KKwogZ3J1Yl9hZGRyX3QgZ3J1Yl9tb2RiYXNlOwogCiB2
b2lkCkBAIC05NzgsNiArMTAwNCw4IEBAIGdydWJfbWFjaGluZV9pbml0ICh2b2lkKQogI2Vsc2UK
ICAgZ3J1Yl9pbnN0YWxsX2dldF90aW1lX21zIChncnViX3J0Y19nZXRfdGltZV9tcyk7CiAjZW5k
aWYKKworICBncnViX2dldF9pZWVlMTI3NV9zZWN1cmVfYm9vdCAoKTsKIH0KIAogdm9pZApkaWZm
IC0tZ2l0IGEvaW5jbHVkZS9ncnViL2xvY2tkb3duLmggYi9pbmNsdWRlL2dydWIvbG9ja2Rvd24u
aAppbmRleCA0MDUzMWZhODIuLmViZmVlNGJmMCAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL2xv
Y2tkb3duLmgKKysrIGIvaW5jbHVkZS9ncnViL2xvY2tkb3duLmgKQEAgLTI0LDcgKzI0LDggQEAK
ICNkZWZpbmUgR1JVQl9MT0NLRE9XTl9ESVNBQkxFRCAgICAgICAwCiAjZGVmaW5lIEdSVUJfTE9D
S0RPV05fRU5BQkxFRCAgICAgICAgMQogCi0jaWZkZWYgR1JVQl9NQUNISU5FX0VGSQorI2lmIGRl
ZmluZWQoR1JVQl9NQUNISU5FX0VGSSkgfHwgXAorICAgIChkZWZpbmVkKF9fcG93ZXJwY19fKSAm
JiBkZWZpbmVkKEdSVUJfTUFDSElORV9JRUVFMTI3NSkpCiBleHRlcm4gdm9pZAogRVhQT1JUX0ZV
TkMgKGdydWJfbG9ja2Rvd24pICh2b2lkKTsKIGV4dGVybiBpbnQKLS0gCjIuNDMuNQoKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
