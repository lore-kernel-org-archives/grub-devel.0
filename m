Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7C139CA0ED1
	for <grub-devel@archiver.kernel.org>; Tue, 12 Aug 2025 03:47:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ulfxp-00054s-E4; Mon, 11 Aug 2025 23:46:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1ulfxn-00053q-BB
 for grub-devel@gnu.org; Mon, 11 Aug 2025 23:46:15 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1ulfxg-0008FF-VC
 for grub-devel@gnu.org; Mon, 11 Aug 2025 23:46:15 -0400
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 57C0u5t2011147;
 Tue, 12 Aug 2025 03:45:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=corp-2025-04-25; bh=+Z5oY
 jirmbKXgCuRzEGcNV3t+PFcI4MoyEX7O8gTizI=; b=MM0Pa9PEbcrVq/EODPpEg
 PifZln6Qs4rkbqG4/UR7L75ANGwZrSFclH06uNx06VbFW8WEF/n8Hi8ysiPUp926
 j9TCCcmN+2UsImKr2lnZ8zFLK3Ufv1gn7pxfSlZltrjODX1eR8dUIqEX0/ZOaQ9H
 gMDVNd5IXh/TGZlrtFwKjtyTEmWDwp/k+1ezAwARnPWhoYEL+XGxnqtOMtB5ajO+
 QhYWPZh21iV1p7j00pkkC/kH9DYSiN5VhDPKZS76dhbEhXKjrlk8aZhPn+PCSlXf
 Kiz+mNk0pXNNnL+HLbsv+SPcO1hpZveUOkLwFNPR1A0Ic8Daehu1uWqk32+jC+on
 w==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 48dwxv3tea-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 12 Aug 2025 03:45:57 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 57C2cHXG006528; Tue, 12 Aug 2025 03:45:46 GMT
Received: from pps.reinject (localhost [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 48dvs97khk-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 12 Aug 2025 03:45:45 +0000
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 57C3jjwS017996;
 Tue, 12 Aug 2025 03:45:45 GMT
Received: from localhost
 (alecbro-ol8.allregionaliads.osdevelopmeniad.oraclevcn.com [100.100.253.16])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTP id
 48dvs97khd-1; Tue, 12 Aug 2025 03:45:45 +0000
To: grub-devel@gnu.org
Subject: [PATCH v6 3/5] util/misc.c: Change offset type for
 grub_util_write_image_at()
Date: Tue, 12 Aug 2025 03:45:34 +0000
Message-Id: <20250812034536.1785163-4-alec.r.brown@oracle.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <20250812034536.1785163-1-alec.r.brown@oracle.com>
References: <20250812034536.1785163-1-alec.r.brown@oracle.com>
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-08-12_01,2025-08-11_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 adultscore=0 malwarescore=0
 spamscore=0 bulkscore=0 suspectscore=0 mlxlogscore=984 phishscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2507300000
 definitions=main-2508120031
X-Proofpoint-GUID: wIWeSJ76v-ICRPG5J3SLtZVFGqYCkxYT
X-Proofpoint-ORIG-GUID: wIWeSJ76v-ICRPG5J3SLtZVFGqYCkxYT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwODEyMDAzMiBTYWx0ZWRfX0wfUTRvmu4EF
 IwV8F9ID28bBAH5NILAkY2417xB1nM7OQv5o6dbNMieDcRz+V8nbhPvO9aubyfyp92vbOzur0m2
 jqUvKsqNx1cNCBOFpWSrfUzfZABWl5B1zipWAHAa2re23/2dn5BXz0Q1N8XegJ1zc8Wm1iDCcrN
 TVR1MwZsNBiaDCdeIqUlFcp9mRNpzxt0+vx7WNHMyi0u2a46wC2iYiZqvcIvhdHK16A13+XjVEn
 HbI3ydHYEh/Sa0NMMX6ucA7nPuf6qddNv0YEnAy+VeOokZfhnRF390d3aaQHk7nHFiJMqfRLgOc
 NL0YpYDL7xnn+hjYfj6gEuEY3HQkl6gM/NYIdOmCF6or26QHS8p7x+oljnC0c6/AShlE6EnLwC/
 ad0+r4rp6A0NA026RfdkAZwRgOJfkqxNDRcziQ5QediZQkseoZLUZZ9DywWo99j9xY+n18yV
X-Authority-Analysis: v=2.4 cv=KJZaDEFo c=1 sm=1 tr=0 ts=689ab8f5 b=1 cx=c_pps
 a=e1sVV491RgrpLwSTMOnk8w==:117
 a=e1sVV491RgrpLwSTMOnk8w==:17
 a=2OwXVqhp2XgA:10 a=yPCof4ZbAAAA:8 a=5iWEn2fMMlW652c4_gMA:9 cc=ntf
 awl=host:13600
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=alec.r.brown@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -30
X-Spam_score: -3.1
X-Spam_bar: ---
X-Spam_report: (-3.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.299,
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
