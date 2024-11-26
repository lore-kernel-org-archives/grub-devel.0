Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CA3ABD65552
	for <grub-devel@archiver.kernel.org>; Tue, 26 Nov 2024 20:41:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tG2Lp-00020J-87; Tue, 26 Nov 2024 15:40:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tG2Ll-0001yV-0I
 for grub-devel@gnu.org; Tue, 26 Nov 2024 15:39:57 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tG2Lj-0000av-Cj
 for grub-devel@gnu.org; Tue, 26 Nov 2024 15:39:56 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 4AQK3L4i023655;
 Tue, 26 Nov 2024 20:39:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=PIAV6rsc1zKfUoQmN
 yWCBB52O7DR3PYm8KLlV9A5Or0=; b=fJ0gHa7R9U9be4dzQIuYiu4o366ZxCrol
 JUHv6YtVBGXuQugT+XTDiU78RIOK3JHIOOQuNegIAQy8a8XICvXM1E4J5tYAIW2h
 PxXtG0GkOVyv8RBTM6XQ/SdCluxKfN9yPo+Oq2JAhGZBlbf+lnUc1NRKXa/vYSMn
 VB5w5NDXOhEtafxRHdd4OSW0m4l4TKO0IbTfibIAM3m+BN5N1c056E8Wjk6IlWkJ
 ws2VvKeb0/kR+ZiQ0jXZJCIx5btyRjfSSww1uJ0b3DSZwtMGYGKE9lFiI9BVYHlK
 NGRMEtAj0Yy6XBoBtH3m6hshasHdkkYkRkds+Xw1aUaOVM3vUyMXw==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 43389cg7ju-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 26 Nov 2024 20:39:53 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 4AQEpjgB026370;
 Tue, 26 Nov 2024 20:39:52 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 433v30w0js-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 26 Nov 2024 20:39:52 +0000
Received: from smtpav05.wdc07v.mail.ibm.com (smtpav05.wdc07v.mail.ibm.com
 [10.39.53.232])
 by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 4AQKdpaO54526320
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 26 Nov 2024 20:39:51 GMT
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 17ED658053;
 Tue, 26 Nov 2024 20:39:51 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 8324458043;
 Tue, 26 Nov 2024 20:39:50 +0000 (GMT)
Received: from sbct-3.pok.ibm.com (unknown [9.47.158.153])
 by smtpav05.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 26 Nov 2024 20:39:50 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, glin@suse.com, avnish@linux.ibm.com,
 Stefan Berger <stefanb@linux.ibm.com>
Subject: [PATCH v3 3/7] ieee1275: Consolidate repeated definitions of
 IEEE1275_IHANDLE_INVALID
Date: Tue, 26 Nov 2024 15:39:42 -0500
Message-ID: <20241126203946.1555449-4-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.47.0
In-Reply-To: <20241126203946.1555449-1-stefanb@linux.ibm.com>
References: <20241126203946.1555449-1-stefanb@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: bjKo8c8D58Y7tLOdguxfGp0Xi04oLJoI
X-Proofpoint-ORIG-GUID: bjKo8c8D58Y7tLOdguxfGp0Xi04oLJoI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-15_01,2024-10-11_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 mlxscore=0 mlxlogscore=999
 adultscore=0 lowpriorityscore=0 impostorscore=0 spamscore=0 clxscore=1015
 suspectscore=0 bulkscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.19.0-2409260000
 definitions=main-2411260163
Received-SPF: pass client-ip=148.163.156.1; envelope-from=stefanb@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=-0.931, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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

Q29uc29sZGlhdGUgcmVwZWF0ZWQgZGVmaW5pdGlvbnMgb2YgSUVFRTEyNzVfSUhBTkRMRV9JTlZB
TElEIHRoYXQgYXJlIGNhc3QKdG8gdGhlIHR5cGUgZ3J1Yl9pZWVlMTI3NV9paGFuZGxlX3QuCgpT
aWduZWQtb2ZmLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4LmlibS5jb20+Ci0tLQog
Z3J1Yi1jb3JlL2NvbW1hbmRzL2llZWUxMjc1L2libXZ0cG0uYyB8IDQgKy0tLQogZ3J1Yi1jb3Jl
L3Rlcm0vaWVlZTEyNzUvc2VyaWFsLmMgICAgICB8IDggKysrLS0tLS0KIGluY2x1ZGUvZ3J1Yi9p
ZWVlMTI3NS9pZWVlMTI3NS5oICAgICAgfCAxICsKIDMgZmlsZXMgY2hhbmdlZCwgNSBpbnNlcnRp
b25zKCspLCA4IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy9p
ZWVlMTI3NS9pYm12dHBtLmMgYi9ncnViLWNvcmUvY29tbWFuZHMvaWVlZTEyNzUvaWJtdnRwbS5j
CmluZGV4IGE2ZmVlNWM1MS4uZGQzMGM3NDMyIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvY29tbWFu
ZHMvaWVlZTEyNzUvaWJtdnRwbS5jCisrKyBiL2dydWItY29yZS9jb21tYW5kcy9pZWVlMTI3NS9p
Ym12dHBtLmMKQEAgLTI5LDggKzI5LDYgQEAKIHN0YXRpYyBncnViX2llZWUxMjc1X2loYW5kbGVf
dCB0cG1faWhhbmRsZTsKIHN0YXRpYyBncnViX3VpbnQ4X3QgdHBtX3ZlcnNpb247CiAKLSNkZWZp
bmUgSUVFRTEyNzVfSUhBTkRMRV9JTlZBTElEICgoZ3J1Yl9pZWVlMTI3NV9paGFuZGxlX3QpIDAp
Ci0KIHN0YXRpYyB2b2lkCiB0cG1fZ2V0X3RwbV92ZXJzaW9uICh2b2lkKQogewpAQCAtNTMsNyAr
NTEsNyBAQCB0cG1faW5pdCAodm9pZCkKICAgICB7CiAgICAgICBpZiAoZ3J1Yl9pZWVlMTI3NV9v
cGVuICgiL3ZkZXZpY2UvdnRwbSIsICZ0cG1faWhhbmRsZSkgPCAwKQogCXsKLQkgIHRwbV9paGFu
ZGxlID0gSUVFRTEyNzVfSUhBTkRMRV9JTlZBTElEOworCSAgdHBtX2loYW5kbGUgPSBHUlVCX0lF
RUUxMjc1X0lIQU5ETEVfSU5WQUxJRDsKIAkgIHJldHVybiBHUlVCX0VSUl9VTktOT1dOX0RFVklD
RTsKIAl9CiAKZGlmZiAtLWdpdCBhL2dydWItY29yZS90ZXJtL2llZWUxMjc1L3NlcmlhbC5jIGIv
Z3J1Yi1jb3JlL3Rlcm0vaWVlZTEyNzUvc2VyaWFsLmMKaW5kZXggOWJjNDRiMzA2Li5hYzJhOGY4
MjcgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS90ZXJtL2llZWUxMjc1L3NlcmlhbC5jCisrKyBiL2dy
dWItY29yZS90ZXJtL2llZWUxMjc1L3NlcmlhbC5jCkBAIC0yNSw4ICsyNSw2IEBACiAjaW5jbHVk
ZSA8Z3J1Yi9pMThuLmg+CiAjaW5jbHVkZSA8Z3J1Yi9pZWVlMTI3NS9jb25zb2xlLmg+CiAKLSNk
ZWZpbmUgSUVFRTEyNzVfSUhBTkRMRV9JTlZBTElEICAoKGdydWJfaWVlZTEyNzVfaWhhbmRsZV90
KSAwKQotCiBzdHJ1Y3Qgb2ZzZXJpYWxfaGFzaF9lbnQKIHsKICAgY2hhciAqZGV2cGF0aDsKQEAg
LTQ0LDcgKzQyLDcgQEAgZG9fcmVhbF9jb25maWcgKHN0cnVjdCBncnViX3NlcmlhbF9wb3J0ICpw
b3J0KQogCiAgIGlmIChncnViX2llZWUxMjc1X29wZW4gKHBvcnQtPmVsZW0tPmRldnBhdGgsICZw
b3J0LT5oYW5kbGUpCiAgICAgICB8fCBwb3J0LT5oYW5kbGUgPT0gKGdydWJfaWVlZTEyNzVfaWhh
bmRsZV90KSAtMSkKLSAgICBwb3J0LT5oYW5kbGUgPSBJRUVFMTI3NV9JSEFORExFX0lOVkFMSUQ7
CisgICAgcG9ydC0+aGFuZGxlID0gR1JVQl9JRUVFMTI3NV9JSEFORExFX0lOVkFMSUQ7CiAKICAg
cG9ydC0+Y29uZmlndXJlZCA9IDE7CiB9CkBAIC01OCw3ICs1Niw3IEBAIHNlcmlhbF9od19mZXRj
aCAoc3RydWN0IGdydWJfc2VyaWFsX3BvcnQgKnBvcnQpCiAKICAgZG9fcmVhbF9jb25maWcgKHBv
cnQpOwogCi0gIGlmIChwb3J0LT5oYW5kbGUgPT0gSUVFRTEyNzVfSUhBTkRMRV9JTlZBTElEKQor
ICBpZiAocG9ydC0+aGFuZGxlID09IEdSVUJfSUVFRTEyNzVfSUhBTkRMRV9JTlZBTElEKQogICAg
IHJldHVybiAtMTsKICAgZ3J1Yl9pZWVlMTI3NV9yZWFkIChwb3J0LT5oYW5kbGUsICZjLCAxLCAm
YWN0dWFsKTsKIApAQCAtNzYsNyArNzQsNyBAQCBzZXJpYWxfaHdfcHV0IChzdHJ1Y3QgZ3J1Yl9z
ZXJpYWxfcG9ydCAqcG9ydCwgY29uc3QgaW50IGMpCiAKICAgZG9fcmVhbF9jb25maWcgKHBvcnQp
OwogCi0gIGlmIChwb3J0LT5oYW5kbGUgPT0gSUVFRTEyNzVfSUhBTkRMRV9JTlZBTElEKQorICBp
ZiAocG9ydC0+aGFuZGxlID09IEdSVUJfSUVFRTEyNzVfSUhBTkRMRV9JTlZBTElEKQogICAgIHJl
dHVybjsKIAogICBncnViX2llZWUxMjc1X3dyaXRlIChwb3J0LT5oYW5kbGUsICZjMCwgMSwgJmFj
dHVhbCk7CmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvaWVlZTEyNzUvaWVlZTEyNzUuaCBiL2lu
Y2x1ZGUvZ3J1Yi9pZWVlMTI3NS9pZWVlMTI3NS5oCmluZGV4IGRkZGIzODUxNC4uYzQ0NWQwNDk5
IDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIvaWVlZTEyNzUvaWVlZTEyNzUuaAorKysgYi9pbmNs
dWRlL2dydWIvaWVlZTEyNzUvaWVlZTEyNzUuaApAQCAtNjAsNiArNjAsNyBAQCBzdHJ1Y3QgZ3J1
Yl9pZWVlMTI3NV9jb21tb25faGRyCiB0eXBlZGVmIGdydWJfdWludDMyX3QgZ3J1Yl9pZWVlMTI3
NV9paGFuZGxlX3Q7CiB0eXBlZGVmIGdydWJfdWludDMyX3QgZ3J1Yl9pZWVlMTI3NV9waGFuZGxl
X3Q7CiAKKyNkZWZpbmUgR1JVQl9JRUVFMTI3NV9JSEFORExFX0lOVkFMSUQgICgoZ3J1Yl9pZWVl
MTI3NV9paGFuZGxlX3QpIDApCiAjZGVmaW5lIEdSVUJfSUVFRTEyNzVfUEhBTkRMRV9JTlZBTElE
ICAoKGdydWJfaWVlZTEyNzVfcGhhbmRsZV90KSAtMSkKIAogc3RydWN0IGdydWJfaWVlZTEyNzVf
ZGV2YWxpYXMKLS0gCjIuMjUuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
