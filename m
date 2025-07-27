Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DCF24C87FCA
	for <grub-devel@archiver.kernel.org>; Sun, 27 Jul 2025 01:56:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ufqbr-0006d3-33; Sat, 26 Jul 2025 21:55:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1ufqbL-0006Ss-GE
 for grub-devel@gnu.org; Sat, 26 Jul 2025 21:55:00 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1ufqbI-0008NP-8v
 for grub-devel@gnu.org; Sat, 26 Jul 2025 21:54:59 -0400
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 56QNqmw1028796;
 Sun, 27 Jul 2025 01:54:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=corp-2025-04-25; bh=+Z5oY
 jirmbKXgCuRzEGcNV3t+PFcI4MoyEX7O8gTizI=; b=QEcc1d5qWwcaso0zjaC+V
 OHoK0WeOdQve7KYfaKyhBcPr1rdne1IUVxWEYGohaMuNqX2+tIcUqNEnr9HMQlq2
 qxthbxUPQof7eE1N1qqoznGPeH7alasIdioLIiS3zt2Ev1zP+McTTgHJ1ZZT4e6e
 vrXsSqI/i3T4iRL+50rX2uwmhz5PH6aP6Tb95rqYtbpZfKlzbXTu2s5oNcWGTPuT
 VdJQw3AC99jkI0WOImNMBvgMJXEvwDA7d0GjJ77zZ5u3Qt+3oQuCY+CPVneAvfwj
 fQFaDnUCCqRF4uWLI4YxJoBkxB/Oqt3IsnVvVx60rHTC5yUXjNdsS8JRH2HZAqdN
 w==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 484q4y943u-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Sun, 27 Jul 2025 01:54:43 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 56QM3p3K035189; Sun, 27 Jul 2025 01:54:42 GMT
Received: from pps.reinject (localhost [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 484nf7jy5d-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Sun, 27 Jul 2025 01:54:42 +0000
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 56R1sftD039248;
 Sun, 27 Jul 2025 01:54:41 GMT
Received: from localhost
 (alecbro-ol8.allregionaliads.osdevelopmeniad.oraclevcn.com [100.100.253.16])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTP id
 484nf7jy52-1; Sun, 27 Jul 2025 01:54:41 +0000
To: grub-devel@gnu.org
Subject: [PATCH v5 3/5] util/misc.c: Change offset type for
 grub_util_write_image_at()
Date: Sun, 27 Jul 2025 01:54:34 +0000
Message-Id: <20250727015436.250101-4-alec.r.brown@oracle.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <20250727015436.250101-1-alec.r.brown@oracle.com>
References: <20250727015436.250101-1-alec.r.brown@oracle.com>
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-07-27_01,2025-07-24_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 bulkscore=0
 suspectscore=0 mlxscore=0 phishscore=0 spamscore=0 adultscore=0
 malwarescore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2505160000 definitions=main-2507270015
X-Proofpoint-GUID: N4v2ISWHSz3qYhrqHIrk54-t1X_UC8pE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNzI3MDAxNSBTYWx0ZWRfX+xldQf54Uy/x
 hNZBO/d4p4ro2Kzcv4O2lP9Meno6kOkvpTTcfw+YRBRRThwpnRS0hvGXGCdbHxSiCcqkuMS3gFX
 /gzrTee+YiPe7S+3u6VZe6y2+H6IlZ5NmiWc88DrU5FyLmgOuD/bkLvQivDFcMn4ZmLBfG87uqH
 BEunLPiemSvvDgMoIi+nizktvstHEopZ2lwtITf2SZM3wrLOhFCLlaMVxBv8Bmsaq1wiKB+IcdN
 CiMlIwhs7yQqB51Pi0L3He+j6wkkn2RrP+H0FwBnB0txxz9bMZJugrdWdTYOVGZ+kEJ+dF4PkHY
 sH4vozKPVbWe5+tvMQUD7vf1d6S9uLamAEkIhFoRRlXwetc64uw8WA0Fvlv3eXXr6N+h3pknAoe
 kCdNrznTyhr517lcDUDaf2x2Sp7X2aVMJsM8wbz64VMg/okjPafXlZFaYGYLlRDQf3qJqVfK
X-Authority-Analysis: v=2.4 cv=ZMjXmW7b c=1 sm=1 tr=0 ts=688586e3 b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117
 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=Wb1JkmetP80A:10 a=yPCof4ZbAAAA:8 a=5iWEn2fMMlW652c4_gMA:9
X-Proofpoint-ORIG-GUID: N4v2ISWHSz3qYhrqHIrk54-t1X_UC8pE
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=alec.r.brown@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
From: Alec Brown via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Alec Brown <alec.r.brown@oracle.com>, christopher.obbard@linaro.org,
 daniel.kiper@oracle.com, jan.setjeeilers@oracle.com, mate.kukri@canonical.com,
 pjones@redhat.com, lsandova@redhat.com, mlewando@redhat.com,
 ross.philipson@oracle.com, 93sam@debian.org, phcoder@gmail.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QWRkaW5nIGZpbGV2ZXJjbXAgc3VwcG9ydCB0byBncnViLWNvcmUvY29tbWFuZHMvYmxzdWtpLmMg
ZnJvbSBnbnVsaWIgd2lsbCBjYXVzZQppc3N1ZXMgd2l0aCB0aGUgdHlwZSBvZiB0aGUgb2Zmc2V0
IHBhcmFtZXRlciBmb3IgZ3J1Yl91dGlsX3dyaXRlX2ltYWdlX2F0KCkgZm9yCkVNVSBidWlsZHMu
IFRvIGZpeCB0aGlzIGlzc3VlLCB3ZSBjYW4gY2hhbmdlIHRoZSB0eXBlIGZyb20gb2ZmX3QgdG8g
Z3J1Yl9vZmZfdC4KClNpZ25lZC1vZmYtYnk6IEFsZWMgQnJvd24gPGFsZWMuci5icm93bkBvcmFj
bGUuY29tPgotLS0KIGluY2x1ZGUvZ3J1Yi91dGlsL21pc2MuaCB8IDIgKy0KIHV0aWwvbWlzYy5j
ICAgICAgICAgICAgICB8IDIgKy0KIDIgZmlsZXMgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspLCAy
IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi91dGlsL21pc2MuaCBiL2lu
Y2x1ZGUvZ3J1Yi91dGlsL21pc2MuaAppbmRleCBlOWUwYTY3MjQuLmJmY2UwNjU1OCAxMDA2NDQK
LS0tIGEvaW5jbHVkZS9ncnViL3V0aWwvbWlzYy5oCisrKyBiL2luY2x1ZGUvZ3J1Yi91dGlsL21p
c2MuaApAQCAtMzYsNyArMzYsNyBAQCBjaGFyICpncnViX3V0aWxfcmVhZF9pbWFnZSAoY29uc3Qg
Y2hhciAqcGF0aCk7CiB2b2lkIGdydWJfdXRpbF9sb2FkX2ltYWdlIChjb25zdCBjaGFyICpwYXRo
LCBjaGFyICpidWYpOwogdm9pZCBncnViX3V0aWxfd3JpdGVfaW1hZ2UgKGNvbnN0IGNoYXIgKmlt
Zywgc2l6ZV90IHNpemUsIEZJTEUgKm91dCwKIAkJCSAgICBjb25zdCBjaGFyICpuYW1lKTsKLXZv
aWQgZ3J1Yl91dGlsX3dyaXRlX2ltYWdlX2F0IChjb25zdCB2b2lkICppbWcsIHNpemVfdCBzaXpl
LCBvZmZfdCBvZmZzZXQsCit2b2lkIGdydWJfdXRpbF93cml0ZV9pbWFnZV9hdCAoY29uc3Qgdm9p
ZCAqaW1nLCBzaXplX3Qgc2l6ZSwgZ3J1Yl9vZmZfdCBvZmZzZXQsCiAJCQkgICAgICAgRklMRSAq
b3V0LCBjb25zdCBjaGFyICpuYW1lKTsKIAogY2hhciAqbWFrZV9zeXN0ZW1fcGF0aF9yZWxhdGl2
ZV90b19pdHNfcm9vdCAoY29uc3QgY2hhciAqcGF0aCk7CmRpZmYgLS1naXQgYS91dGlsL21pc2Mu
YyBiL3V0aWwvbWlzYy5jCmluZGV4IDBmOTI4ZTViNC4uNmUxNmE2OGQ5IDEwMDY0NAotLS0gYS91
dGlsL21pc2MuYworKysgYi91dGlsL21pc2MuYwpAQCAtMTAxLDcgKzEwMSw3IEBAIGdydWJfdXRp
bF9yZWFkX2ltYWdlIChjb25zdCBjaGFyICpwYXRoKQogfQogCiB2b2lkCi1ncnViX3V0aWxfd3Jp
dGVfaW1hZ2VfYXQgKGNvbnN0IHZvaWQgKmltZywgc2l6ZV90IHNpemUsIG9mZl90IG9mZnNldCwg
RklMRSAqb3V0LAorZ3J1Yl91dGlsX3dyaXRlX2ltYWdlX2F0IChjb25zdCB2b2lkICppbWcsIHNp
emVfdCBzaXplLCBncnViX29mZl90IG9mZnNldCwgRklMRSAqb3V0LAogCQkJICBjb25zdCBjaGFy
ICpuYW1lKQogewogICBncnViX3V0aWxfaW5mbyAoIndyaXRpbmcgMHglIiBHUlVCX0hPU1RfUFJJ
eExPTkdfTE9ORyAiIGJ5dGVzIGF0IG9mZnNldCAweCUiCi0tIAoyLjI3LjAKCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
