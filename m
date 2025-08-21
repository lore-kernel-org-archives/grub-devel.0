Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5CAF9CA0EF8
	for <grub-devel@archiver.kernel.org>; Thu, 21 Aug 2025 07:58:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1up0BC-00011w-W1; Thu, 21 Aug 2025 03:57:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1up0BB-00011X-5A
 for grub-devel@gnu.org; Thu, 21 Aug 2025 03:57:49 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1up0B8-0001ao-Hp
 for grub-devel@gnu.org; Thu, 21 Aug 2025 03:57:48 -0400
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 57KNX0kS008029;
 Thu, 21 Aug 2025 07:57:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=0KuUkKVC9YcjqHNbd
 DLOJk6afFsgCTKxO8+BT7tEkAw=; b=D03+mgijzC3kH6hgcxLNQuu2NF7fb7G2G
 X4+kZemIf4GunFZ5gvSlqpiXPh5VUJRNa3W4ic9Z8ozBbY3lv5ep28IREBZW2Ksw
 GGPnUVM19VgONcGbjQTa8wRLG6WTNOsgoVS5lvAAC2hAH7ZgVTmQ6IkLRDyniAXV
 e3ZKsJjk8hAzl2vMfSd4IP52agtAPnUgbRTrd3/cNBhlkO1UfvWwQF+czM//3vLk
 RbCxHRo3wpW1we/M9X13O6med8mGri1qDZ7iMm5v2c00LsxCnj15dNKy70ImxXCt
 9oyKeBanFeV45qHDEmcoefRzyyDi4Yg/fm/Y1ZL/wsSvc91bM5acw==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 48n38vya1u-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 21 Aug 2025 07:57:42 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 57L6vZsT031845;
 Thu, 21 Aug 2025 07:57:41 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 48my5y79av-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 21 Aug 2025 07:57:41 +0000
Received: from smtpav01.fra02v.mail.ibm.com (smtpav01.fra02v.mail.ibm.com
 [10.20.54.100])
 by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 57L7vcDL51577302
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 21 Aug 2025 07:57:38 GMT
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 0577A20040;
 Thu, 21 Aug 2025 07:57:38 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 3F6712004B;
 Thu, 21 Aug 2025 07:57:35 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.39.19.6])
 by smtpav01.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Thu, 21 Aug 2025 07:57:35 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 mlewando@redhat.com, stefanb@linux.ibm.com, avnish@linux.ibm.com,
 nayna@linux.ibm.com, ssrish@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>, sridharm@linux.ibm.com,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v8 13/20] appended signatures: Using db and dbx lists for
 signature verification
Date: Thu, 21 Aug 2025 13:25:06 +0530
Message-Id: <20250821075513.82881-14-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20250821075513.82881-1-sudhakar@linux.ibm.com>
References: <20250821075513.82881-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: 0MCedtzlukj5dYBSayqMPSgBUc7w1FoA
X-Proofpoint-GUID: 0MCedtzlukj5dYBSayqMPSgBUc7w1FoA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwODE5MDIyMiBTYWx0ZWRfX3JFDD7lI4bv+
 UbKwRVqgcexcr9tMMzG/N53B4TQNHK+Qs+xQTmKQRpMKWHcdu56YRJ5Ek5Cp/e3ucUrqfkegzTx
 9RZn94pOsXB6+VjBOeNKI3EwZFuV/hQZI7V8SoZXmmWjgLJTembJJ2PgQoClPP09HeJACwHM6BE
 BqUJzCrEMtpBbm4qbVho6rxeTCBPRPo76kptComuPtLun5xJYLkpRaEQvYO9GvDcK57CyS/ZIx5
 /wbI5pR+OykF6iqrNU+U9dSJ9HpX00YAdvEvMNfYeiTAMaYvtY7ZKEDwALpiORmEgCcLSLQX00B
 R2dgEzduylVyQ1GIXvea8o6wJfq2x8PQZKP+5hloKkiIYjQnWOlhxYX32fk8Tb7yCBeiAJsR9kB
 hZGjP0FS/I0qXQK7Kh29/G0R4xIm1Q==
X-Authority-Analysis: v=2.4 cv=a9dpNUSF c=1 sm=1 tr=0 ts=68a6d176 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=2OwXVqhp2XgA:10 a=VnNF1IyMAAAA:8 a=yPCof4ZbAAAA:8 a=BlRlUMKLR4rfvJ7WqM8A:9
 a=cPQSjfK2_nFv0Q5t_7PE:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-08-21_01,2025-08-20_03,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 adultscore=0 impostorscore=0
 malwarescore=0 bulkscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2508110000 definitions=main-2508190222
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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

U2lnbmF0dXJlIHZlcmlmaWNhdGlvbjogdmVyaWZ5IHRoZSBrZXJuZWwgYWdhaW5zdCBsaXN0cyBv
ZiBoYXNoZXMKdGhhdCBhcmUgZWl0aGVyIGluIGRieCBvciBkYiBsaXN0LiBJZiBpdCBpcyBub3Qg
aW4gdGhlIGRieCBsaXN0CnRoZW4gdGhlIHRydXN0ZWQga2V5cyBmcm9tIHRoZSBkYiBsaXN0IGFy
ZSB1c2VkIHRvIHZlcmlmeSB0aGUgc2lnbmF0dXJlLgoKU2lnbmVkLW9mZi1ieTogU3VkaGFrYXIg
S3VwcHVzYW15IDxzdWRoYWthckBsaW51eC5pYm0uY29tPgpSZXZpZXdlZC1ieTogU3RlZmFuIEJl
cmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgpSZXZpZXdlZC1ieTogQXZuaXNoIENob3VoYW4g
PGF2bmlzaEBsaW51eC5pYm0uY29tPgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwu
a2lwZXJAb3JhY2xlLmNvbT4KLS0tCiBncnViLWNvcmUvY29tbWFuZHMvYXBwZW5kZWRzaWcvYXBw
ZW5kZWRzaWcuYyB8IDk0ICsrKysrKysrKysrKysrKysrKystCiAxIGZpbGUgY2hhbmdlZCwgOTMg
aW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21t
YW5kcy9hcHBlbmRlZHNpZy9hcHBlbmRlZHNpZy5jIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVu
ZGVkc2lnL2FwcGVuZGVkc2lnLmMKaW5kZXggZWE2NWMzOTg4Li5iNmNkOWFmMzIgMTAwNjQ0Ci0t
LSBhL2dydWItY29yZS9jb21tYW5kcy9hcHBlbmRlZHNpZy9hcHBlbmRlZHNpZy5jCisrKyBiL2dy
dWItY29yZS9jb21tYW5kcy9hcHBlbmRlZHNpZy9hcHBlbmRlZHNpZy5jCkBAIC01MTgsNiArNTE4
LDgzIEBAIHZlcmlmeV9zaWduYXR1cmUgKGNvbnN0IGdjcnlfbXBpX3QgKnBrbXBpLCBjb25zdCBn
Y3J5X21waV90IGhtcGksCiAgIHJldHVybiBHUlVCX0VSUl9OT05FOwogfQogCitzdGF0aWMgZ3J1
Yl9lcnJfdAorZ2V0X2JpbmFyeV9oYXNoIChjb25zdCBncnViX3NpemVfdCBiaW5hcnlfaGFzaF9z
aXplLCBjb25zdCBncnViX3VpbnQ4X3QgKmRhdGEsCisgICAgICAgICAgICAgICAgIGNvbnN0IGdy
dWJfc2l6ZV90IGRhdGFfc2l6ZSwgZ3J1Yl91aW50OF90ICpoYXNoLCBncnViX3NpemVfdCAqaGFz
aF9zaXplKQoreworICBncnViX3BhY2tlZF9ndWlkX3QgZ3VpZCA9IHsgMCB9OworCisgIC8qIHN1
cHBvcnQgU0hBMjU2LCBTSEEzODQgYW5kIFNIQTUxMiBmb3IgYmluYXJ5IGhhc2ggKi8KKyAgaWYg
KGJpbmFyeV9oYXNoX3NpemUgPT0gMzIpCisgICAgZ3J1Yl9tZW1jcHkgKCZndWlkLCAmR1JVQl9Q
S1NfQ0VSVF9TSEEyNTZfR1VJRCwgR1JVQl9QQUNLRURfR1VJRF9TSVpFKTsKKyAgZWxzZSBpZiAo
YmluYXJ5X2hhc2hfc2l6ZSA9PSA0OCkKKyAgICBncnViX21lbWNweSAoJmd1aWQsICZHUlVCX1BL
U19DRVJUX1NIQTM4NF9HVUlELCBHUlVCX1BBQ0tFRF9HVUlEX1NJWkUpOworICBlbHNlIGlmIChi
aW5hcnlfaGFzaF9zaXplID09IDY0KQorICAgIGdydWJfbWVtY3B5ICgmZ3VpZCwgJkdSVUJfUEtT
X0NFUlRfU0hBNTEyX0dVSUQsIEdSVUJfUEFDS0VEX0dVSURfU0laRSk7CisgIGVsc2UKKyAgICB7
CisgICAgICBncnViX2RwcmludGYgKCJhcHBlbmRlZHNpZyIsICJ1bnN1cHBvcnRlZCBoYXNoIHR5
cGUgKCUiIFBSSXVHUlVCX1NJWkUgIikgYW5kICIKKyAgICAgICAgICAgICAgICAgICAgInNraXBw
ZWRcbiIsIGJpbmFyeV9oYXNoX3NpemUpOworICAgICAgcmV0dXJuIEdSVUJfRVJSX1VOS05PV05f
Q09NTUFORDsKKyAgICB9CisKKyAgcmV0dXJuIGdldF9oYXNoICgmZ3VpZCwgZGF0YSwgZGF0YV9z
aXplLCBoYXNoLCBoYXNoX3NpemUpOworfQorCisvKgorICogVmVyaWZ5IGJpbmFyeSBoYXNoIGFn
YWluc3QgdGhlIGRiIGFuZCBkYnggbGlzdC4KKyAqIFRoZSBmb2xsb3dpbmcgZXJyb3JzIGNhbiBv
Y2N1cjoKKyAqICAtIEdSVUJfRVJSX0JBRF9TSUdOQVRVUkU6IGluZGljYXRlcyB0aGF0IHRoZSBo
YXNoIGlzIGluIGRieCBsaXN0LgorICogIC0gR1JVQl9FUlJfRU9GOiB0aGUgaGFzaCBjb3VsZCBu
b3QgYmUgZm91bmQgaW4gdGhlIGRiIGFuZCBkYnggbGlzdC4KKyAqICAtIEdSVUJfRVJSX05PTkU6
IHRoZSBoYXNoIGlzIGZvdW5kIGluIGRiIGxpc3QuCisgKi8KK3N0YXRpYyBncnViX2Vycl90Cit2
ZXJpZnlfYmluYXJ5X2hhc2ggKGNvbnN0IGdydWJfdWludDhfdCAqZGF0YSwgY29uc3QgZ3J1Yl9z
aXplX3QgZGF0YV9zaXplKQoreworICBncnViX2Vycl90IHJjID0gR1JVQl9FUlJfTk9ORTsKKyAg
Z3J1Yl91aW50MzJfdCBpOworICBncnViX3NpemVfdCBoYXNoX3NpemUgPSAwOworICBncnViX3Vp
bnQ4X3QgaGFzaFtHUlVCX01BWF9IQVNIX1NJWkVdID0geyAwIH07CisKKyAgZm9yIChpID0gMDsg
aSA8IGRieC5zaWduYXR1cmVfZW50cmllczsgaSsrKQorICAgIHsKKyAgICAgIGlmIChkYnguc2ln
bmF0dXJlc1tpXSA9PSBOVUxMKQorICAgICAgICBjb250aW51ZTsKKworICAgICAgcmMgPSBnZXRf
YmluYXJ5X2hhc2ggKGRieC5zaWduYXR1cmVfc2l6ZVtpXSwgZGF0YSwgZGF0YV9zaXplLCBoYXNo
LCAmaGFzaF9zaXplKTsKKyAgICAgIGlmIChyYyAhPSBHUlVCX0VSUl9OT05FKQorICAgICAgICBj
b250aW51ZTsKKworICAgICAgaWYgKGhhc2hfc2l6ZSA9PSBkYnguc2lnbmF0dXJlX3NpemVbaV0g
JiYKKyAgICAgICAgICBncnViX21lbWNtcCAoZGJ4LnNpZ25hdHVyZXNbaV0sIGhhc2gsIGhhc2hf
c2l6ZSkgPT0gMCkKKyAgICAgICAgeworICAgICAgICAgIGdydWJfZHByaW50ZiAoImFwcGVuZGVk
c2lnIiwgInRoZSBoYXNoICglMDJ4JTAyeCUwMnglMDJ4KSBpcyBwcmVzZW50IGluIHRoZSBkYngg
bGlzdFxuIiwKKyAgICAgICAgICAgICAgICAgICAgICAgIGhhc2hbMF0sIGhhc2hbMV0sIGhhc2hb
Ml0sIGhhc2hbM10pOworICAgICAgICAgIHJldHVybiBHUlVCX0VSUl9CQURfU0lHTkFUVVJFOwor
ICAgICAgICB9CisgICAgfQorCisgIGZvciAoaSA9IDA7IGkgPCBkYi5zaWduYXR1cmVfZW50cmll
czsgaSsrKQorICAgIHsKKyAgICAgIGlmIChkYi5zaWduYXR1cmVzW2ldID09IE5VTEwpCisgICAg
ICAgIGNvbnRpbnVlOworCisgICAgICByYyA9IGdldF9iaW5hcnlfaGFzaCAoZGIuc2lnbmF0dXJl
X3NpemVbaV0sIGRhdGEsIGRhdGFfc2l6ZSwgaGFzaCwgJmhhc2hfc2l6ZSk7CisgICAgICBpZiAo
cmMgIT0gR1JVQl9FUlJfTk9ORSkKKyAgICAgICAgY29udGludWU7CisKKyAgICAgIGlmIChoYXNo
X3NpemUgPT0gZGIuc2lnbmF0dXJlX3NpemVbaV0gJiYKKyAgICAgICAgICBncnViX21lbWNtcCAo
ZGIuc2lnbmF0dXJlc1tpXSwgaGFzaCwgaGFzaF9zaXplKSA9PSAwKQorICAgICAgICB7CisgICAg
ICAgICAgZ3J1Yl9kcHJpbnRmICgiYXBwZW5kZWRzaWciLCAidmVyaWZpZWQgd2l0aCBhIHRydXN0
ZWQgaGFzaCAoJTAyeCUwMnglMDJ4JTAyeClcbiIsCisgICAgICAgICAgICAgICAgICAgICAgICBo
YXNoWzBdLCBoYXNoWzFdLCBoYXNoWzJdLCBoYXNoWzNdKTsKKyAgICAgICAgICByZXR1cm4gR1JV
Ql9FUlJfTk9ORTsKKyAgICAgICAgfQorICAgIH0KKworICByZXR1cm4gR1JVQl9FUlJfRU9GOwor
fQorCiBzdGF0aWMgZ3J1Yl9lcnJfdAogZ3J1Yl92ZXJpZnlfYXBwZW5kZWRfc2lnbmF0dXJlIChj
b25zdCBncnViX3VpbnQ4X3QgKmJ1ZiwgZ3J1Yl9zaXplX3QgYnVmc2l6ZSkKIHsKQEAgLTUzMCw3
ICs2MDcsNyBAQCBncnViX3ZlcmlmeV9hcHBlbmRlZF9zaWduYXR1cmUgKGNvbnN0IGdydWJfdWlu
dDhfdCAqYnVmLCBncnViX3NpemVfdCBidWZzaXplKQogICBzdHJ1Y3QgcGtjczdfc2lnbmVySW5m
byAqc2k7CiAgIGdydWJfdWludDMyX3QgaTsKIAotICBpZiAoIWRiLmNlcnRfZW50cmllcykKKyAg
aWYgKCFkYi5jZXJ0X2VudHJpZXMgJiYgIWRiLnNpZ25hdHVyZV9lbnRyaWVzKQogICAgIHJldHVy
biBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfU0lHTkFUVVJFLCAibm8gdHJ1c3RlZCBrZXlzIHRv
IHZlcmlmeSBhZ2FpbnN0Iik7CiAKICAgZXJyID0gZXh0cmFjdF9hcHBlbmRlZF9zaWduYXR1cmUg
KGJ1ZiwgYnVmc2l6ZSwgJnNpZyk7CkBAIC01NDAsNiArNjE3LDIxIEBAIGdydWJfdmVyaWZ5X2Fw
cGVuZGVkX3NpZ25hdHVyZSAoY29uc3QgZ3J1Yl91aW50OF90ICpidWYsIGdydWJfc2l6ZV90IGJ1
ZnNpemUpCiAgIGFwcGVuZF9zaWdfbGVuID0gc2lnLnNpZ25hdHVyZV9sZW47CiAgIGRhdGFzaXpl
ID0gYnVmc2l6ZSAtIHNpZy5zaWduYXR1cmVfbGVuOwogCisgIC8qCisgICAqIElmIHNpZ25hdHVy
ZSB2ZXJpZmljYXRpb24gaXMgZW5hYmxlZCB3aXRoIGR5bmFtaWMga2V5IG1hbmFnZW1lbnQgbW9k
ZSwKKyAgICogVmVyaWZ5IGJpbmFyeSBoYXNoIGFnYWluc3QgdGhlIGRiIGFuZCBkYnggbGlzdC4K
KyAgICovCisgIGlmIChncnViX3Brc191c2Vfa2V5c3RvcmUgPT0gdHJ1ZSkKKyAgICB7CisgICAg
ICBlcnIgPSB2ZXJpZnlfYmluYXJ5X2hhc2ggKGJ1ZiwgZGF0YXNpemUpOworICAgICAgaWYgKGVy
ciA9PSBHUlVCX0VSUl9CQURfU0lHTkFUVVJFKQorICAgICAgICB7CisgICAgICAgICAgcGtjczdf
c2lnbmVkRGF0YV9yZWxlYXNlICgmc2lnLnBrY3M3KTsKKyAgICAgICAgICByZXR1cm4gZ3J1Yl9l
cnJvciAoZXJyLAorICAgICAgICAgICAgICAgICAgICAgICAgICAgICAiZmFpbGVkIHRvIHZlcmlm
eSB0aGUgYmluYXJ5IGhhc2ggYWdhaW5zdCBhIHRydXN0ZWQgYmluYXJ5IGhhc2giKTsKKyAgICAg
ICAgfQorICAgIH0KKwogICAvKiBWZXJpZnkgc2lnbmF0dXJlIHVzaW5nIHRydXN0ZWQga2V5cyBm
cm9tIGRiIGxpc3QuICovCiAgIGZvciAoaSA9IDA7IGkgPCBzaWcucGtjczcuc2lnbmVySW5mb19j
b3VudDsgaSsrKQogICAgIHsKLS0gCjIuMzkuNSAoQXBwbGUgR2l0LTE1NCkKCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
