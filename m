Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 45161CAC583
	for <grub-devel@archiver.kernel.org>; Tue,  9 Sep 2025 11:50:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uvwqe-0000t0-2t; Tue, 09 Sep 2025 07:49:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uvwpd-0007hc-HY
 for grub-devel@gnu.org; Tue, 09 Sep 2025 07:48:23 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uvwpU-0000wl-KA
 for grub-devel@gnu.org; Tue, 09 Sep 2025 07:48:16 -0400
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5896WdrF031713;
 Tue, 9 Sep 2025 11:48:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=vjKu9V3Y8d0xmhp2S
 oYeTYzpmZIEyIL2o0ePj9nP9vo=; b=HDXTd4WCdha6PDcVa8ugVMrxN0nEPsoCj
 q/3+OjlVyc8PXc7T2rAcC6RtoNo0LduFZy37prvI4CuPrYtzOG/vgJrKU8aWxVwD
 Pz3OgULJoqZSv1OmMbkIggNDqwtTUWzgAM9hhmw277lgUnNvATKUVG62/IK0QMXO
 IfPBRv+1huG4Aqurtptxkc8VxX1olSSzt9oS0KRSQkJxvSzr8U5wTspJUPINxEVo
 wZExrhZyFJIXSC6yf57AOQ7o2Qd+14+Bs0DP0wVVpvGNv8ZVltOcXYCEOwlUc4Pd
 e0bf1xi3OLjwl5dZ+tys25MFBCxCDybTpOGIlO+gocETRukNvEJeA==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 490bcsq7ju-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 09 Sep 2025 11:48:04 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5899U2WY020700;
 Tue, 9 Sep 2025 11:48:03 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 490yp0u1xg-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 09 Sep 2025 11:48:03 +0000
Received: from smtpav01.fra02v.mail.ibm.com (smtpav01.fra02v.mail.ibm.com
 [10.20.54.100])
 by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 589BlxRh21889400
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 9 Sep 2025 11:47:59 GMT
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 61EE520043;
 Tue,  9 Sep 2025 11:47:59 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 2D13620040;
 Tue,  9 Sep 2025 11:47:54 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.39.16.56])
 by smtpav01.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Tue,  9 Sep 2025 11:47:53 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 mlewando@redhat.com, stefanb@linux.ibm.com, avnish@linux.ibm.com,
 nayna@linux.ibm.com, ssrish@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>, sridharm@linux.ibm.com,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v10 16/22] powerpc_ieee1275: Introduce use_static_keys flag
Date: Tue,  9 Sep 2025 17:15:24 +0530
Message-Id: <20250909114530.36863-17-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20250909114530.36863-1-sudhakar@linux.ibm.com>
References: <20250909114530.36863-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwOTA2MDAxMCBTYWx0ZWRfX9GnGhC6xR2SC
 m63cqyZcXQTq3/qiNy+wJWeaTHS6zwC7y/G1D1XEYl+Ko+90hDK5vH0o0loXU3te3/aCjFWD6KV
 YDhWoMDdfNGV7W1wyW8Bos66a5tzNEgmh1e0rWLuuY+g/08Ol02GwPxBqrGpV2tLNSfwxSB5NkA
 reUwDTzxuUxy20HWjoz78dBNWsXr3rjq8edmMlxMyAMrH02SUfqOnCkpI1ybOusPVGbWTUu0YE7
 uw0C0EVhBajMkZ5XUSAXSi+jlbZb/ZgygSf50Ii3pRsAVCfGMERQ3LFPMnkqidXtGk2O7gEq1eN
 JNE47vgMPgYUr5dIy2YKz2Cy3Pur/CQo8bb2Zmmt3mhz3McbJomtaiAExydN3B1rsV2ZZkYh6BU
 V5jPez1i
X-Authority-Analysis: v=2.4 cv=SKNCVPvH c=1 sm=1 tr=0 ts=68c013f4 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=yJojWOMRYYMA:10 a=VnNF1IyMAAAA:8 a=yPCof4ZbAAAA:8 a=TUujoUjzTK7IkITjtbkA:9
X-Proofpoint-GUID: rDGDDvvNR4rJfeEk-eywHMls9YCMtpvM
X-Proofpoint-ORIG-GUID: rDGDDvvNR4rJfeEk-eywHMls9YCMtpvM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-09-09_01,2025-09-08_02,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 priorityscore=1501 bulkscore=0 malwarescore=0
 adultscore=0 suspectscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2507300000 definitions=main-2509060010
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -23
X-Spam_score: -2.4
X-Spam_bar: --
X-Spam_report: (-2.4 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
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
Z2UncyBkYiB2YXJpYWJsZS4gVGhpcyBmbGFnIGlzIHNldCBpZgpzZWN1cmUgYm9vdCBpcyBlbmFi
bGVkIHdpdGggUEtTIHdoZW4gdGhlIGRiIHZhcmlhYmxlIGlzIG5vdCBwcmVzZW50IG9yCmVtcHR5
IGluIHRoZSBQS1Mgc3RvcmFnZS4KClRoZSBhcHBlbmRlZHNpZyBtb2R1bGUgd291bGQgdXNlIHRo
aXMgZmxhZyB0byBleHRyYWN0IHRoZSBzdGF0aWMga2V5cyBmcm9tCnRoZSBHUlVCIEVMRiBOb3Rl
IGFuZCBzdG9yZWQgaW4gdGhlIGRiIGxpc3QuCgpTaWduZWQtb2ZmLWJ5OiBTdWRoYWthciBLdXBw
dXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+ClJldmlld2VkLWJ5OiBTdGVmYW4gQmVyZ2Vy
IDxzdGVmYW5iQGxpbnV4LmlibS5jb20+ClJldmlld2VkLWJ5OiBBdm5pc2ggQ2hvdWhhbiA8YXZu
aXNoQGxpbnV4LmlibS5jb20+ClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBl
ckBvcmFjbGUuY29tPgotLS0KIC4uLi9rZXJuL3Bvd2VycGMvaWVlZTEyNzUvcGxhdGZvcm1fa2V5
c3RvcmUuYyB8IDI1ICsrKysrKysrKysrKysrKysrLS0KIC4uLi9ncnViL3Bvd2VycGMvaWVlZTEy
NzUvcGxhdGZvcm1fa2V5c3RvcmUuaCB8ICAxICsKIDIgZmlsZXMgY2hhbmdlZCwgMjQgaW5zZXJ0
aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUva2Vybi9wb3dl
cnBjL2llZWUxMjc1L3BsYXRmb3JtX2tleXN0b3JlLmMgYi9ncnViLWNvcmUva2Vybi9wb3dlcnBj
L2llZWUxMjc1L3BsYXRmb3JtX2tleXN0b3JlLmMKaW5kZXggNzFhM2QyNjFlLi5mNGVhYjE2Y2Mg
MTAwNjQ0Ci0tLSBhL2dydWItY29yZS9rZXJuL3Bvd2VycGMvaWVlZTEyNzUvcGxhdGZvcm1fa2V5
c3RvcmUuYworKysgYi9ncnViLWNvcmUva2Vybi9wb3dlcnBjL2llZWUxMjc1L3BsYXRmb3JtX2tl
eXN0b3JlLmMKQEAgLTUwLDkgKzUwLDE5IEBACiAKIHN0YXRpYyBncnViX3NpemVfdCBwa3NfbWF4
X29iamVjdF9zaXplOwogCi0vKiBQbGF0Zm9ybSBLZXlTdG9yZSBkYiBhbmQgZGJ4LiAqLworLyoK
KyAqIFBsYXRmb3JtIEtleVN0b3JlIGRiIGFuZCBkYngsIHVzZV9zdGF0aWNfa2V5cyBmYWxnIHRv
CisgKiBpbmRpY2F0ZSB1c2Ugb2Ygc3RhdGljIGtleXMuCisgKgorICogdXNlX3N0YXRpY19rZXlz
OgorICogRmFsc2U6IERvZXMgbm90IGVuZm9yY2UgdGhlIHVzZSBvZiAgdGhlIHN0YXRpYyBrZXkg
YXMgYSBkZWZhdWx0IGtleSBmcm9tCisgICAgICAgICAgdGhlIEdSVUIgRUxGIE5vdGUuIFRoaXMg
aXMgZGVmYXVsdC4KKyAqIFRydWU6IEVuZm9yY2UgdGhlIHVzZSBvZiB0aGUgc3RhdGljIGtleSBh
cyBhIGRlZmF1bHQga2V5IGZyb20gdGhlCisgKiAgICAgICBHUlVCIEVMRiBOb3RlIGlmIGRiIHZh
cmlhYmxlIGlzIG5vdCBhdmFpbGFibGUgaW4gUEtTIHdoZW4gdXNlX2tleXN0b3JlCisgKiAgICAg
ICBpcyBzZXQgdG8gdHJ1ZQorICovCiBzdGF0aWMgZ3J1Yl9wa3NfdCBwa3Nfa2V5c3RvcmUgPSB7
IC5kYiA9IE5VTEwsIC5kYnggPSBOVUxMLCAuZGJfZW50cmllcyA9IDAsCi0gICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgIC5kYnhfZW50cmllcyA9IDB9OworICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAuZGJ4X2VudHJpZXMgPSAwLCAudXNlX3N0YXRpY19rZXlzID0g
ZmFsc2V9OwogLyoKICAqIHBrc191c2Vfa2V5c3RvcmU6IEtleSBNYW5hZ2VtZW50IE1vZGVzCiAg
KiBGYWxzZTogU3RhdGljIGtleSBtYW5hZ2VtZW50ICh1c2UgYnVpbHQtaW4gS2V5cykuIFRoaXMg
aXMgZGVmYXVsdC4KQEAgLTMzMSw2ICszNDEsMTcgQEAgZ3J1Yl9wa3Nfa2V5c3RvcmVfaW5pdCAo
dm9pZCkKIAogICAvKiBSZWFkIGRiIGZyb20gUEtTLiAqLwogICByYyA9IHJlYWRfc2J2YXJfZnJv
bV9wa3MgKDAsIERCLCAmcGtzX2tleXN0b3JlLmRiLCAmcGtzX2tleXN0b3JlLmRiX2VudHJpZXMp
OworICBpZiAocmMgPT0gR1JVQl9FUlJfVU5LTk9XTl9DT01NQU5EKQorICAgIHsKKyAgICAgIHJj
ID0gR1JVQl9FUlJfTk9ORTsKKyAgICAgIC8qCisgICAgICAgKiBUaGlzIGZsYWcgaXMgc2V0IHRv
IHRydWUgYmVjYXVzZSBzZWN1cmUgYm9vdCBpcyBlbmFibGVkIHdpdGggUEtTLAorICAgICAgICog
YW5kIHRoZSBkYiB2YXJpYWJsZSBpcyBub3QgcHJlc2VudCBvciBlbXB0eSBpbiB0aGUgUEtTIHN0
b3JhZ2UuCisgICAgICAgKiBJdCBlbmZvcmNlcyB0aGUgdXNlIG9mIHN0YXRpYyBrZXlzIGZyb20g
dGhlIEdSVUIgRUxGIE5vdGUuCisgICAgICAgKi8KKyAgICAgIHBrc19rZXlzdG9yZS51c2Vfc3Rh
dGljX2tleXMgPSB0cnVlOworICAgIH0KKwogICBpZiAocmMgPT0gR1JVQl9FUlJfTk9ORSkKICAg
ICB7CiAgICAgICAvKiBSZWFkIGRieCBmcm9tIFBLUy4gKi8KZGlmZiAtLWdpdCBhL2luY2x1ZGUv
Z3J1Yi9wb3dlcnBjL2llZWUxMjc1L3BsYXRmb3JtX2tleXN0b3JlLmggYi9pbmNsdWRlL2dydWIv
cG93ZXJwYy9pZWVlMTI3NS9wbGF0Zm9ybV9rZXlzdG9yZS5oCmluZGV4IGIxOGJkNDY4OC4uMjQ2
NDliMmIxIDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIvcG93ZXJwYy9pZWVlMTI3NS9wbGF0Zm9y
bV9rZXlzdG9yZS5oCisrKyBiL2luY2x1ZGUvZ3J1Yi9wb3dlcnBjL2llZWUxMjc1L3BsYXRmb3Jt
X2tleXN0b3JlLmgKQEAgLTk1LDYgKzk1LDcgQEAgc3RydWN0IGdydWJfcGtzCiAgIGdydWJfcGtz
X3NkX3QgKmRieDsgICAgICAgLyogRm9yYmlkZGVuIHNpZ25hdHVyZSBkYXRhYmFzZS4gKi8KICAg
Z3J1Yl91aW50MzJfdCBkYl9lbnRyaWVzOyAvKiBTaXplIG9mIHNpZ25hdHVyZSBkYXRhYmFzZS4g
Ki8KICAgZ3J1Yl91aW50MzJfdCBkYnhfZW50cmllczsvKiBTaXplIG9mIGZvcmJpZGRlbiBzaWdu
YXR1cmUgZGF0YWJhc2UuICovCisgIGJvb2wgdXNlX3N0YXRpY19rZXlzOyAgICAgLyogRmxhZyB0
byBpbmRpY2F0ZSB1c2Ugb2Ygc3RhdGljIGtleXMuICovCiB9IEdSVUJfUEFDS0VEOwogdHlwZWRl
ZiBzdHJ1Y3QgZ3J1Yl9wa3MgZ3J1Yl9wa3NfdDsKIAotLSAKMi4zOS41IChBcHBsZSBHaXQtMTU0
KQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
