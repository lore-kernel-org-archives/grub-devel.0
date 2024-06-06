Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A5B07C27C54
	for <grub-devel@archiver.kernel.org>; Thu,  6 Jun 2024 16:15:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sFFlL-0003O9-5s; Thu, 06 Jun 2024 12:14:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1sFFlI-0003NA-I0
 for grub-devel@gnu.org; Thu, 06 Jun 2024 12:14:48 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1sFFlG-00053e-QX
 for grub-devel@gnu.org; Thu, 06 Jun 2024 12:14:48 -0400
Received: from pps.filterd (m0353723.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 456FhBGK010021; Thu, 6 Jun 2024 16:14:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc :
 content-transfer-encoding : date : from : in-reply-to : message-id :
 mime-version : references : subject : to; s=pp1;
 bh=tMDyiwjolh9Y8N0N5pys/70/4V6ClNiIN+fk4zFx7SU=;
 b=pgI4U1DZS/Vg5MDLh8hAnCg3iJRcaveXEcyBqB7lemN38NmYW/OLeMuhSYPyHTo+P7St
 pg1oP/PEyocUbf3qCdDW/yloxH1dKjiCT4Q0imLmye3BW4l65bacmwkNn/g8rbMRnmEi
 4u36TvSaAD86wjrp40x64+iDz84wvebB2NN9GbkQhZN4Nr70SzVYSoMNQgQtHPb/1Z4e
 heGHAlVSV+esn4EkBc3jmCDcQttcQQEbrH3nVtgZE7JCNACYF8sLanXc6vhdXCZGIPDA
 GKgizvj6RkNlyqGGSlPob54X446INjWfI7OumlJhOJcoXvDrX/qKPWVNMlNpUZsjMDsf LA== 
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3ykg0k0348-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 06 Jun 2024 16:14:44 +0000
Received: from m0353723.ppops.net (m0353723.ppops.net [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 456GEh5E027368;
 Thu, 6 Jun 2024 16:14:43 GMT
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3ykg0k0343-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 06 Jun 2024 16:14:43 +0000
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 456EpTi5008463; Thu, 6 Jun 2024 16:14:42 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3ygec13pke-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 06 Jun 2024 16:14:42 +0000
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com
 [10.20.54.102])
 by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 456GEcTd43385260
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 6 Jun 2024 16:14:40 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id B761920043;
 Thu,  6 Jun 2024 16:14:38 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 91E3120040;
 Thu,  6 Jun 2024 16:14:36 +0000 (GMT)
Received: from sudhakarkuppusamy-laptop.ibmuc.com (unknown [9.43.17.221])
 by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Thu,  6 Jun 2024 16:14:36 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Subject: [PATCH v1 2/2] mkimage: adding sbat data into sbat ELF Note on powerpc
Date: Thu,  6 Jun 2024 21:44:10 +0530
Message-Id: <20240606161410.2396187-3-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.39.3
In-Reply-To: <20240606161410.2396187-1-sudhakar@linux.ibm.com>
References: <20240606161410.2396187-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: AtoGzw6P5DbVyhojK-eJ4-FDHL86f8Pz
X-Proofpoint-GUID: ycSnvEcBHbFvmrUruQTS8c2z6ixpfNZB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.680,FMLib:17.12.28.16
 definitions=2024-06-06_01,2024-06-06_02,2024-05-17_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0
 bulkscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 priorityscore=1501 malwarescore=0 mlxlogscore=999 phishscore=0
 suspectscore=0 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2405010000 definitions=main-2406060117
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

aXQgcmVhZHMgdGhlIFNCQVQgZGF0YSBmcm9tIHNiYXQuY3N2IGFuZCBjcmVhdGUgdGhlIEVMRiBO
b3RlIGZvciBpdCB0aGVuCnN0b3JlIHRoZSBTQkFUIGRhdGEgb24gaXQgd2hpbGUgZ2VuZXJhdGUg
aW1hZ2Ugd2l0aCAtcyBvcHRpb24KClNpZ25lZC1vZmYtYnk6IFN1ZGhha2FyIEt1cHB1c2FteSA8
c3VkaGFrYXJAbGludXguaWJtLmNvbT4KQ28tYXV0aG9yZWQtYnk6IERhbmllbCBBeHRlbnMgPGRq
YUBheHRlbnMubmV0PgotLS0KIHV0aWwvbWtpbWFnZS5jIHwgMTkgKysrKysrKysrKysrKysrLS0t
LQogMSBmaWxlIGNoYW5nZWQsIDE1IGluc2VydGlvbnMoKyksIDQgZGVsZXRpb25zKC0pCgpkaWZm
IC0tZ2l0IGEvdXRpbC9ta2ltYWdlLmMgYi91dGlsL21raW1hZ2UuYwppbmRleCA1YjdlOTc3ZWUu
LmNhMTcxOGY0ZCAxMDA2NDQKLS0tIGEvdXRpbC9ta2ltYWdlLmMKKysrIGIvdXRpbC9ta2ltYWdl
LmMKQEAgLTk1NCw4ICs5NTQsOSBAQCBncnViX2luc3RhbGxfZ2VuZXJhdGVfaW1hZ2UgKGNvbnN0
IGNoYXIgKmRpciwgY29uc3QgY2hhciAqcHJlZml4LAogICAgICAgdG90YWxfbW9kdWxlX3NpemUg
Kz0gZHRiX3NpemUgKyBzaXplb2YgKHN0cnVjdCBncnViX21vZHVsZV9oZWFkZXIpOwogICAgIH0K
IAotICBpZiAoc2JhdF9wYXRoICE9IE5VTEwgJiYgaW1hZ2VfdGFyZ2V0LT5pZCAhPSBJTUFHRV9F
RkkpCi0gICAgZ3J1Yl91dGlsX2Vycm9yIChfKCIuc2JhdCBzZWN0aW9uIGNhbiBiZSBlbWJlZGRl
ZCBpbnRvIEVGSSBpbWFnZXMgb25seSIpKTsKKyAgaWYgKHNiYXRfcGF0aCAhPSBOVUxMICYmIChp
bWFnZV90YXJnZXQtPmlkICE9IElNQUdFX0VGSSAmJiBpbWFnZV90YXJnZXQtPmlkICE9IElNQUdF
X1BQQykpCisgICAgZ3J1Yl91dGlsX2Vycm9yIChfKCIuc2JhdCBzZWN0aW9uIGNhbiBiZSBlbWJl
ZGRlZCBpbnRvIEVGSSBpbWFnZXMvIgorICAgICAgICAgICAgICAgICAgICAgICAic2JhdCBFTEYg
Tm90ZSBjYWIgYmUgYWRkZWQgaW50byBwb3dlcnBjLWllZWUxMjc1IGltYWdlcyBvbmx5IikpOwog
CiAgIGlmIChkaXNhYmxlX3NoaW1fbG9jaykKICAgICB0b3RhbF9tb2R1bGVfc2l6ZSArPSBzaXpl
b2YgKHN0cnVjdCBncnViX21vZHVsZV9oZWFkZXIpOwpAQCAtMTgyOCw2ICsxODI5LDE2IEBAIGdy
dWJfaW5zdGFsbF9nZW5lcmF0ZV9pbWFnZSAoY29uc3QgY2hhciAqZGlyLCBjb25zdCBjaGFyICpw
cmVmaXgsCiAgICAgY2FzZSBJTUFHRV9JMzg2X0lFRUUxMjc1OgogICAgICAgewogCWdydWJfdWlu
dDY0X3QgdGFyZ2V0X2FkZHI7CisgICAgICAgY2hhciAqc2JhdCA9IE5VTEw7CisKKwlpZiAoc2Jh
dF9wYXRoICE9IE5VTEwpCisJICB7CisJICAgIHNiYXRfc2l6ZSA9IGdydWJfdXRpbF9nZXRfaW1h
Z2Vfc2l6ZSAoc2JhdF9wYXRoKTsKKyAgICAgICAgICAgIHNiYXQgPSB4bWFsbG9jIChzYmF0X3Np
emUpOworCSAgICBncnViX3V0aWxfbG9hZF9pbWFnZSAoc2JhdF9wYXRoLCBzYmF0KTsKKyAgICAg
ICAgICAgIGxheW91dC5zYmF0X3NpemUgPSBzYmF0X3NpemU7CisJICB9CisKIAlpZiAoaW1hZ2Vf
dGFyZ2V0LT5pZCA9PSBJTUFHRV9MT09OR1NPTl9FTEYpCiAJICB7CiAJICAgIGlmIChjb21wID09
IEdSVUJfQ09NUFJFU1NJT05fTk9ORSkKQEAgLTE4MzksMTAgKzE4NTAsMTAgQEAgZ3J1Yl9pbnN0
YWxsX2dlbmVyYXRlX2ltYWdlIChjb25zdCBjaGFyICpkaXIsIGNvbnN0IGNoYXIgKnByZWZpeCwK
IAllbHNlCiAJICB0YXJnZXRfYWRkciA9IGltYWdlX3RhcmdldC0+bGlua19hZGRyOwogCWlmIChp
bWFnZV90YXJnZXQtPnZvaWRwX3NpemVvZiA9PSA0KQotCSAgZ3J1Yl9ta2ltYWdlX2dlbmVyYXRl
X2VsZjMyIChpbWFnZV90YXJnZXQsIG5vdGUsIGFwcHNpZ19zaXplLCAmY29yZV9pbWcsICZjb3Jl
X3NpemUsCisJICBncnViX21raW1hZ2VfZ2VuZXJhdGVfZWxmMzIgKGltYWdlX3RhcmdldCwgbm90
ZSwgYXBwc2lnX3NpemUsIHNiYXQsICZjb3JlX2ltZywgJmNvcmVfc2l6ZSwKIAkJCQkgICAgICAg
dGFyZ2V0X2FkZHIsICZsYXlvdXQpOwogCWVsc2UKLQkgIGdydWJfbWtpbWFnZV9nZW5lcmF0ZV9l
bGY2NCAoaW1hZ2VfdGFyZ2V0LCBub3RlLCBhcHBzaWdfc2l6ZSwgJmNvcmVfaW1nLCAmY29yZV9z
aXplLAorCSAgZ3J1Yl9ta2ltYWdlX2dlbmVyYXRlX2VsZjY0IChpbWFnZV90YXJnZXQsIG5vdGUs
IGFwcHNpZ19zaXplLCBzYmF0LCAmY29yZV9pbWcsICZjb3JlX3NpemUsCiAJCQkJICAgICAgIHRh
cmdldF9hZGRyLCAmbGF5b3V0KTsKICAgICAgIH0KICAgICAgIGJyZWFrOwotLSAKMi4zOS4zCgoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
