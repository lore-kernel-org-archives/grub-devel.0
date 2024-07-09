Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 80A36C2BD09
	for <grub-devel@archiver.kernel.org>; Tue,  9 Jul 2024 06:38:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sR4Tn-0004PH-Lv; Tue, 09 Jul 2024 02:37:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchauras@linux.ibm.com>)
 id 1sR4Tj-0004Mr-Hh
 for grub-devel@gnu.org; Tue, 09 Jul 2024 02:37:31 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchauras@linux.ibm.com>)
 id 1sR4Tg-0002z0-D1
 for grub-devel@gnu.org; Tue, 09 Jul 2024 02:37:31 -0400
Received: from pps.filterd (m0353726.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 4696TB9a007810
 for <grub-devel@gnu.org>; Tue, 9 Jul 2024 06:37:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=from
 :to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding; s=pp1; bh=1NI65BM3duwJAAuukQtKLy/fBG
 L/VjUkQGPh+EeTGZk=; b=G0mLRItO2ztfea4APlgOy8GQGBVqV6DX4ir8jxThYg
 a6LRYxDvqjwoo3E/NzyBL/rQRbD5Eg21cncjMOUbEgN+ZZBU6jj2q2NZ6Ztk+hz+
 lQMJoikHAmOAv/q83eIR6aysUKYCbJ0IDUz2BqUvVT/kMiAjdWokGV4khV03CRbP
 B6sC2PbX6zAwI6ajFEg09dOZINK/iu1BH/JhUklt+sT5ynN+i98gsdDx6A4qTx5R
 lhMTrAcQdGTNY2t8QUx2/0IDacIXEDtad0FhVPbTPuIwEmiY1uSaM+eafjpm3hdu
 j+f5+VeUchnrn5QrMGYN8K+MzfK6mP1yy3BqyMM/QVdA==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 408yyc00pd-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Tue, 09 Jul 2024 06:37:24 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 4693FP78024670 for <grub-devel@gnu.org>; Tue, 9 Jul 2024 06:37:23 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 407g8u399y-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Tue, 09 Jul 2024 06:37:23 +0000
Received: from smtpav01.fra02v.mail.ibm.com (smtpav01.fra02v.mail.ibm.com
 [10.20.54.100])
 by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 4696bIs553150116
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 9 Jul 2024 06:37:20 GMT
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 5CCFA2004D;
 Tue,  9 Jul 2024 06:37:18 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 75C7A20040;
 Tue,  9 Jul 2024 06:37:14 +0000 (GMT)
Received: from li-e1dea04c-3555-11b2-a85c-f57333552245.ibm.com.com (unknown
 [9.36.2.153]) by smtpav01.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Tue,  9 Jul 2024 06:37:14 +0000 (GMT)
From: Mukesh Kumar Chaurasiya <mchauras@linux.ibm.com>
To: grub-devel@gnu.org
Cc: meghanaprakash@in.ibm.com, avnish@linux.vnet.ibm.com,
 brking@linux.vnet.ibm.com, mamatha4@linux.vnet.ibm.com,
 mchauras@linux.vnet.ibm.com,
 Mukesh Kumar Chaurasiya <mchauras@linux.ibm.com>
Subject: [PATCH V3] ieee1275/ofdisk: vscsi lun handling on lun len
Date: Tue,  9 Jul 2024 12:06:09 +0530
Message-ID: <20240709063608.167424-2-mchauras@linux.ibm.com>
X-Mailer: git-send-email 2.45.2
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: MHtWM0TjYP06HUpWPsCgC3mcmu28jKmH
X-Proofpoint-GUID: MHtWM0TjYP06HUpWPsCgC3mcmu28jKmH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.680,FMLib:17.12.28.16
 definitions=2024-07-08_15,2024-07-08_01,2024-05-17_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 mlxscore=0 suspectscore=0
 adultscore=0 clxscore=1011 phishscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 mlxlogscore=999
 impostorscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2406140001 definitions=main-2407090041
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=mchauras@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_MSPIKE_H3=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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

VGhlIGluZm9ybWF0aW9uIGFib3V0ICJ2c2NzaS1yZXBvcnQtbHVucyIgZGF0YSBpcyBhIGxpc3Qg
b2YgZGlzayBkZXRhaWxzCndpdGggcGFpcnMgb2YgbWVtb3J5IGFkZHJlc3NlcyBhbmQgbGVuZ3Ro
cy4KCiAgICAgICAgICAgICAgICAgIDggYnl0ZXMgICAgIDggYnl0ZXMKbHVuLWFkZHIgIC0tLT4g
ICAtLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0gICAgICAgICAgICAgIDggYnl0ZXMKICAgICAgICBe
ICAgICAgICB8ICBidWYtYWRkciB8IGx1bi1jb3VudHwgLS0tLS0tLS0+IC0tLS0tLS0tLS0tLS0K
ICAgICAgICB8ICAgICAgICAtLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0gICAgICAgICAgIHwgICBs
dW4gICAgIHwKICAgICAgICB8ICAgICAgICB8ICBidWYtYWRkciB8IGx1bi1jb3VudHwgLS0tLXwg
ICAgIC0tLS0tLS0tLS0tLS0KICAgICAibGVuIiAgICAgICAtLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0gICAgIHwgICAgIHwgIC4uLiAgICAgIHwKICAgICAgICB8ICAgICAgICB8ICAgIC4uLiAgICAg
ICAgICAgICAgIHwgICAgIHwgICAgIC0tLS0tLS0tLS0tLS0KICAgICAgICB8ICAgICAgICAtLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0gICAgIHwgICAgIHwgICBsdW4gICAgIHwKICAgICAgICB8ICAg
ICAgICB8ICBidWYtYWRkciB8IGx1bi1jb3VudHwgICAgIHwgICAgIC0tLS0tLS0tLS0tLS0KICAg
ICAgICBWICAgICAgICAtLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0gICAgIHwKICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHwtLS0+IC0tLS0tLS0tLS0tLS0KICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHwgICBsdW4g
ICAgIHwKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
IC0tLS0tLS0tLS0tLS0KICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgIHwgIC4uLiAgICAgIHwKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgIC0tLS0tLS0tLS0tLS0KICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgIHwgICBsdW4gICAgIHwKICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIC0tLS0tLS0tLS0tLS0KVGhlIHdh
eSB0aGUgZXhwcmVzc2lvbiAoYXJncy50YWJsZSArIDQgKyA4ICogaSkgaXMgdXNlZCBpcyBpbmNv
cnJlY3QgYW5kCmNhbiBiZSBjb25mdXNpbmcuIFRoZSBsaXN0IG9mIExVTnMgZG9lc24ndCBlbmQg
d2l0aCBOVUxMLCBpbmRpY2F0ZWQgYnkKd2hpbGUgKCpwdHIpLiBVc3VhbGx5LCB0aGlzIGxvb3Ag
ZG9lc24ndCBwcm9jZXNzIGFueSBMVU5zIGJlY2F1c2UgaXQgZW5kcwpiZWZvcmUgY2hlY2tpbmcg
YW55IGFzIGZpcnN0IHJlcG9ydGVkIExVTiBpcyBsaWtlbHkgdG8gYmUgMC4gVGhlIGxpc3Qgb2YK
TFVOcyBlbmRzIGJhc2VkIG9uIGl0cyBsZW5ndGgsIG5vdCBieSBhIE5VTEwgdmFsdWUuCgpTaWdu
ZWQtb2ZmLWJ5OiBNdWtlc2ggS3VtYXIgQ2hhdXJhc2l5YSA8bWNoYXVyYXNAbGludXguaWJtLmNv
bT4KLS0tCiBncnViLWNvcmUvZGlzay9pZWVlMTI3NS9vZmRpc2suYyB8IDI5ICsrKysrKysrKysr
KysrKysrKy0tLS0tLS0tLS0tCiAxIGZpbGUgY2hhbmdlZCwgMTggaW5zZXJ0aW9ucygrKSwgMTEg
ZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2Rpc2svaWVlZTEyNzUvb2ZkaXNr
LmMgYi9ncnViLWNvcmUvZGlzay9pZWVlMTI3NS9vZmRpc2suYwppbmRleCBjNmNiYTBjOGEuLjY5
NjU1ZWIzNyAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2Rpc2svaWVlZTEyNzUvb2ZkaXNrLmMKKysr
IGIvZ3J1Yi1jb3JlL2Rpc2svaWVlZTEyNzUvb2ZkaXNrLmMKQEAgLTQzLDYgKzQzLDExIEBAIHN0
cnVjdCBvZmRpc2tfaGFzaF9lbnQKICAgc3RydWN0IG9mZGlza19oYXNoX2VudCAqbmV4dDsKIH07
CiAKK3N0cnVjdCBsdW5fYnVmIHsKKyAgZ3J1Yl91aW50NjRfdCBidWZfYWRkcjsKKyAgZ3J1Yl91
aW50NjRfdCBsdW5fY291bnQ7Cit9OworCiBzdGF0aWMgZ3J1Yl9lcnJfdAogZ3J1Yl9vZmRpc2tf
Z2V0X2Jsb2NrX3NpemUgKGNvbnN0IGNoYXIgKmRldmljZSwgZ3J1Yl91aW50MzJfdCAqYmxvY2tf
c2l6ZSwKIAkJCSAgICBzdHJ1Y3Qgb2ZkaXNrX2hhc2hfZW50ICpvcCk7CkBAIC0yMjIsOCArMjI3
LDkgQEAgZGV2X2l0ZXJhdGUgKGNvbnN0IHN0cnVjdCBncnViX2llZWUxMjc1X2RldmFsaWFzICph
bGlhcykKIAlncnViX2llZWUxMjc1X2NlbGxfdCB0YWJsZTsKICAgICAgIH0KICAgICAgIGFyZ3M7
CisgICAgICBzdHJ1Y3QgbHVuX2J1ZiAqdGJsOwogICAgICAgY2hhciAqYnVmLCAqYnVmcHRyOwot
ICAgICAgdW5zaWduZWQgaTsKKyAgICAgIHVuc2lnbmVkIGludCBpLCBqOwogCiAgICAgICBpZiAo
Z3J1Yl9pZWVlMTI3NV9vcGVuIChhbGlhcy0+cGF0aCwgJmloYW5kbGUpKQogCXJldHVybjsKQEAg
LTI0OCwxNyArMjU0LDE4IEBAIGRldl9pdGVyYXRlIChjb25zdCBzdHJ1Y3QgZ3J1Yl9pZWVlMTI3
NV9kZXZhbGlhcyAqYWxpYXMpCiAJcmV0dXJuOwogICAgICAgYnVmcHRyID0gZ3J1Yl9zdHBjcHkg
KGJ1ZiwgYWxpYXMtPnBhdGgpOwogCisgICAgICB0YmwgPSAoc3RydWN0IGx1bl9sZW4gKikgYXJn
cy50YWJsZTsKICAgICAgIGZvciAoaSA9IDA7IGkgPCBhcmdzLm5lbnRyaWVzOyBpKyspCi0Jewot
CSAgZ3J1Yl91aW50NjRfdCAqcHRyOwotCi0JICBwdHIgPSAqKGdydWJfdWludDY0X3QgKiopIChh
cmdzLnRhYmxlICsgNCArIDggKiBpKTsKLQkgIHdoaWxlICgqcHRyKQotCSAgICB7Ci0JICAgICAg
Z3J1Yl9zbnByaW50ZiAoYnVmcHRyLCAzMiwgIi9kaXNrQCUiIFBSSXhHUlVCX1VJTlQ2NF9ULCAq
cHRyKyspOwotCSAgICAgIGRldl9pdGVyYXRlX3JlYWwgKGJ1ZiwgYnVmKTsKLQkgICAgfQotCX0K
KyAgICAgICAgeworICAgICAgICAgIGdydWJfdWludDY0X3QgKnB0cjsKKworICAgICAgICAgIHB0
ciA9IChncnViX3VpbnQ2NF90ICopKGdydWJfYWRkcl90KSB0YmxbaV0uYnVmX2FkZHI7CisgICAg
ICAgICAgZm9yIChqID0gMDsgaiA8IHRibFtpXS5sdW5fY291bnQ7IGorKykKKyAgICAgICAgICAg
eworICAgICAgICAgICAgIGdydWJfc25wcmludGYgKGJ1ZnB0ciwgMzIsICIvZGlza0AlIiBQUkl4
R1JVQl9VSU5UNjRfVCwgKnB0cisrKTsKKyAgICAgICAgICAgICBkZXZfaXRlcmF0ZV9yZWFsIChi
dWYsIGJ1Zik7CisgICAgICAgICAgIH0KKyAgICAgICAgfQogICAgICAgZ3J1Yl9pZWVlMTI3NV9j
bG9zZSAoaWhhbmRsZSk7CiAgICAgICBncnViX2ZyZWUgKGJ1Zik7CiAgICAgICByZXR1cm47Ci0t
IAoyLjQ1LjIKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
