Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 908DFD65552
	for <grub-devel@archiver.kernel.org>; Tue, 26 Nov 2024 20:41:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tG2Lp-00020P-Tc; Tue, 26 Nov 2024 15:40:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tG2Ll-0001yh-D4
 for grub-devel@gnu.org; Tue, 26 Nov 2024 15:39:57 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tG2Lj-0000b4-Iz
 for grub-devel@gnu.org; Tue, 26 Nov 2024 15:39:57 -0500
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 4AQIOq55026611;
 Tue, 26 Nov 2024 20:39:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=b8fssxCkBINT76afO
 Ilkw+D6FiwII2Zg4SxOqpH+f9Y=; b=D9BS3k1JnzYBSGN3en+sYmukU0E9nqPhD
 vvCb+etAtKFdKIzFdNmMC3XlAU+9R8EHlLwu+Hg/Afhs69sT9giEX7c1GPbbA5oj
 DXehkHHHKlEIiijO+GJMxXYiXgdAbmJ7npzIb8EgplAX7OhvPUMGe/5BYfLMuIGG
 lufEjTIBSprWL79ALIP1tfrUdcExZM3SZOumCg50zxeGQJFyOkXP+kvZOZLlNg9z
 mKw+nB58IrAeAU7onhB+BiVyw3b1KodTW+PBefZYKarV9ZHiKRBBwvonfTv4RRpI
 rgsFlhQntnCV70wSm6ugrjjdAJsUd/67/suhSHUaKH7IYH8CdT6Jg==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4350rhnptq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 26 Nov 2024 20:39:54 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 4AQJuPRi024918;
 Tue, 26 Nov 2024 20:39:54 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 433tvkecqb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 26 Nov 2024 20:39:53 +0000
Received: from smtpav05.wdc07v.mail.ibm.com (smtpav05.wdc07v.mail.ibm.com
 [10.39.53.232])
 by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 4AQKdq0w46465398
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 26 Nov 2024 20:39:52 GMT
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 936F458053;
 Tue, 26 Nov 2024 20:39:52 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 0AAC858043;
 Tue, 26 Nov 2024 20:39:52 +0000 (GMT)
Received: from sbct-3.pok.ibm.com (unknown [9.47.158.153])
 by smtpav05.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 26 Nov 2024 20:39:51 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, glin@suse.com, avnish@linux.ibm.com,
 Stefan Berger <stefanb@linux.ibm.com>
Subject: [PATCH v3 5/7] ieee1275/tcg2: Refactor grub_ieee1275_tpm_init
Date: Tue, 26 Nov 2024 15:39:44 -0500
Message-ID: <20241126203946.1555449-6-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.47.0
In-Reply-To: <20241126203946.1555449-1-stefanb@linux.ibm.com>
References: <20241126203946.1555449-1-stefanb@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: WGARZSmOKwAqXAc25hFvZxpNbyfEmvYc
X-Proofpoint-ORIG-GUID: WGARZSmOKwAqXAc25hFvZxpNbyfEmvYc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-15_01,2024-10-11_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0
 priorityscore=1501 lowpriorityscore=0 mlxlogscore=999 bulkscore=0
 spamscore=0 impostorscore=0 mlxscore=0 suspectscore=0 malwarescore=0
 adultscore=0 clxscore=1015 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2409260000 definitions=main-2411260163
Received-SPF: pass client-ip=148.163.158.5; envelope-from=stefanb@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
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

TW92ZSB0cG1fZ2V0X3RwbV92ZXJzaW9uKCkgaW50byBncnViX2llZWUxMjc1X3RwbV9pbml0KCkg
YW5kIGludmFsaWRhdGUKZ3J1Yl9pZWVlMTI3NV90cG1faWhhbmRsZSBpbiBjYXNlIG5vIFRQTSAy
IGNvdWxkIGJlIGRldGVjdGVkLiBUcnkgdGhlCmluaXRpYWxpemF0aW9uIG9ubHkgb25jZSBzbyB0
aGF0IGdydWJfdHBtX3ByZXNlbnQoKSB3aWxsIGFsd2F5cyByZXR1cm4KdGhlIHNhbWUgcmVzdWx0
LiBVc2UgdGhlIGdydWJfaWVlZTEyNzVfdHBtX2loYW5kbGUgYXMgaW5kaWNhdG9yIGZvciBhbgph
dmFpbGFibGUgVFBNIGluc3RlYWQgb2YgZ3J1Yl9pZWVlMTI3NV90cG1fdmVyc2lvbiwgd2hpY2gg
Y2FuIG5vdyBiZQpyZW1vdmVkLgoKU2lnbmVkLW9mZi1ieTogU3RlZmFuIEJlcmdlciA8c3RlZmFu
YkBsaW51eC5pYm0uY29tPgotLS0KIGdydWItY29yZS9jb21tYW5kcy9pZWVlMTI3NS9pYm12dHBt
LmMgfCAgMiArLQogZ3J1Yi1jb3JlL2xpYi9pZWVlMTI3NS90Y2cyLmMgICAgICAgICB8IDQwICsr
KysrKysrKysrKy0tLS0tLS0tLS0tLS0tLQogaW5jbHVkZS9ncnViL2llZWUxMjc1L3RwbS5oICAg
ICAgICAgICB8ICAxIC0KIDMgZmlsZXMgY2hhbmdlZCwgMTggaW5zZXJ0aW9ucygrKSwgMjUgZGVs
ZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2llZWUxMjc1L2libXZ0
cG0uYyBiL2dydWItY29yZS9jb21tYW5kcy9pZWVlMTI3NS9pYm12dHBtLmMKaW5kZXggMjg0Njcz
MjE3Li40OTU4YjA0YTkgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9jb21tYW5kcy9pZWVlMTI3NS9p
Ym12dHBtLmMKKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2llZWUxMjc1L2libXZ0cG0uYwpAQCAt
MTAwLDcgKzEwMCw3IEBAIGdydWJfdHBtX21lYXN1cmUgKHVuc2lnbmVkIGNoYXIgKmJ1ZiwgZ3J1
Yl9zaXplX3Qgc2l6ZSwgZ3J1Yl91aW50OF90IHBjciwKICAgZ3J1Yl9kcHJpbnRmICgidHBtIiwg
ImxvZ19ldmVudCwgcGNyID0gJWQsIHNpemUgPSAweCUiIFBSSXhHUlVCX1NJWkUgIiwgJXNcbiIs
CiAJCXBjciwgc2l6ZSwgZGVzY3JpcHRpb24pOwogCi0gIGlmIChncnViX2llZWUxMjc1X3RwbV92
ZXJzaW9uID09IDIpCisgIGlmIChncnViX2llZWUxMjc1X3RwbV9paGFuZGxlICE9IEdSVUJfSUVF
RTEyNzVfSUhBTkRMRV9JTlZBTElEKQogICAgIHJldHVybiB0cG0yX2xvZ19ldmVudCAoYnVmLCBz
aXplLCBwY3IsIGRlc2NyaXB0aW9uKTsKIAogICByZXR1cm4gR1JVQl9FUlJfTk9ORTsKZGlmZiAt
LWdpdCBhL2dydWItY29yZS9saWIvaWVlZTEyNzUvdGNnMi5jIGIvZ3J1Yi1jb3JlL2xpYi9pZWVl
MTI3NS90Y2cyLmMKaW5kZXggMTgxOWQxNDQ3Li4zYWNiY2MxNTYgMTAwNjQ0Ci0tLSBhL2dydWIt
Y29yZS9saWIvaWVlZTEyNzUvdGNnMi5jCisrKyBiL2dydWItY29yZS9saWIvaWVlZTEyNzUvdGNn
Mi5jCkBAIC0yMywzOSArMjMsMzMgQEAKICNpbmNsdWRlIDxncnViL21tLmg+CiAjaW5jbHVkZSA8
Z3J1Yi9taXNjLmg+CiAKLWdydWJfaWVlZTEyNzVfaWhhbmRsZV90IGdydWJfaWVlZTEyNzVfdHBt
X2loYW5kbGU7Ci1ncnViX3VpbnQ4X3QgZ3J1Yl9pZWVlMTI3NV90cG1fdmVyc2lvbjsKLQotc3Rh
dGljIHZvaWQKLXRwbV9nZXRfdHBtX3ZlcnNpb24gKHZvaWQpCi17Ci0gIGdydWJfaWVlZTEyNzVf
cGhhbmRsZV90IHZ0cG07Ci0gIGNoYXIgYnVmZmVyWzIwXTsKLQotICBpZiAoIWdydWJfaWVlZTEy
NzVfZmluZGRldmljZSAoIi92ZGV2aWNlL3Z0cG0iLCAmdnRwbSkgJiYKLSAgICAgICFncnViX2ll
ZWUxMjc1X2dldF9wcm9wZXJ0eSAodnRwbSwgImNvbXBhdGlibGUiLCBidWZmZXIsCi0gICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgc2l6ZW9mIChidWZmZXIpLCBOVUxMKSAmJgotICAg
ICAgIWdydWJfc3RyY21wIChidWZmZXIsICJJQk0sdnRwbTIwIikpCi0gICAgZ3J1Yl9pZWVlMTI3
NV90cG1fdmVyc2lvbiA9IDI7Ci19CitncnViX2llZWUxMjc1X2loYW5kbGVfdCBncnViX2llZWUx
Mjc1X3RwbV9paGFuZGxlID0gR1JVQl9JRUVFMTI3NV9JSEFORExFX0lOVkFMSUQ7CiAKIGdydWJf
ZXJyX3QKIGdydWJfaWVlZTEyNzVfdHBtX2luaXQgKHZvaWQpCiB7Ci0gIHN0YXRpYyBpbnQgaW5p
dF9zdWNjZXNzID0gMDsKKyAgc3RhdGljIGJvb2wgaW5pdF90cmllZCA9IGZhbHNlOworICBncnVi
X2llZWUxMjc1X3BoYW5kbGVfdCB2dHBtOworICBjaGFyIGJ1ZmZlclsyMF07CiAKLSAgaWYgKCFp
bml0X3N1Y2Nlc3MpCisgIGlmICghaW5pdF90cmllZCkKICAgICB7Ci0gICAgICBpZiAoZ3J1Yl9p
ZWVlMTI3NV9vcGVuICgiL3ZkZXZpY2UvdnRwbSIsICZncnViX2llZWUxMjc1X3RwbV9paGFuZGxl
KSA8IDApCisgICAgICBpbml0X3RyaWVkID0gMTsKKworICAgICAgaWYgKGdydWJfaWVlZTEyNzVf
b3BlbiAoIi92ZGV2aWNlL3Z0cG0iLCAmZ3J1Yl9pZWVlMTI3NV90cG1faWhhbmRsZSkgPCAwIHx8
CisJICBncnViX2llZWUxMjc1X2ZpbmRkZXZpY2UgKCIvdmRldmljZS92dHBtIiwgJnZ0cG0pIHx8
CisJICBncnViX2llZWUxMjc1X2dldF9wcm9wZXJ0eSAodnRwbSwgImNvbXBhdGlibGUiLCBidWZm
ZXIsIHNpemVvZiAoYnVmZmVyKSwgTlVMTCkgfHwKKwkgIGdydWJfc3RyY21wIChidWZmZXIsICJJ
Qk0sdnRwbTIwIikpCiAJeworCSAgaWYgKGdydWJfaWVlZTEyNzVfdHBtX2loYW5kbGUgIT0gR1JV
Ql9JRUVFMTI3NV9JSEFORExFX0lOVkFMSUQpCisJICAgIGdydWJfaWVlZTEyNzVfY2xvc2UgKGdy
dWJfaWVlZTEyNzVfdHBtX2loYW5kbGUpOworCiAJICBncnViX2llZWUxMjc1X3RwbV9paGFuZGxl
ID0gR1JVQl9JRUVFMTI3NV9JSEFORExFX0lOVkFMSUQ7Ci0JICByZXR1cm4gR1JVQl9FUlJfVU5L
Tk9XTl9ERVZJQ0U7CiAJfQotCi0gICAgICBpbml0X3N1Y2Nlc3MgPSAxOwotCi0gICAgICB0cG1f
Z2V0X3RwbV92ZXJzaW9uICgpOwogICAgIH0KIAorICBpZiAoZ3J1Yl9pZWVlMTI3NV90cG1faWhh
bmRsZSA9PSBHUlVCX0lFRUUxMjc1X0lIQU5ETEVfSU5WQUxJRCkKKyAgICByZXR1cm4gR1JVQl9F
UlJfVU5LTk9XTl9ERVZJQ0U7CisKICAgcmV0dXJuIEdSVUJfRVJSX05PTkU7CiB9CmRpZmYgLS1n
aXQgYS9pbmNsdWRlL2dydWIvaWVlZTEyNzUvdHBtLmggYi9pbmNsdWRlL2dydWIvaWVlZTEyNzUv
dHBtLmgKaW5kZXggY2UzZmIxMDYwLi5iOWNjY2U3YmUgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1
Yi9pZWVlMTI3NS90cG0uaAorKysgYi9pbmNsdWRlL2dydWIvaWVlZTEyNzUvdHBtLmgKQEAgLTI0
LDcgKzI0LDYgQEAKICNpbmNsdWRlIDxncnViL2llZWUxMjc1L2llZWUxMjc1Lmg+CiAKIGV4dGVy
biBncnViX2llZWUxMjc1X2loYW5kbGVfdCBncnViX2llZWUxMjc1X3RwbV9paGFuZGxlOwotZXh0
ZXJuIGdydWJfdWludDhfdCBncnViX2llZWUxMjc1X3RwbV92ZXJzaW9uOwogCiBleHRlcm4gZ3J1
Yl9lcnJfdCBncnViX2llZWUxMjc1X3RwbV9pbml0ICh2b2lkKTsKIAotLSAKMi4yNS4xCgoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
