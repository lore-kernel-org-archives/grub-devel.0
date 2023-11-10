Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 759A7C4332F
	for <grub-devel@archiver.kernel.org>; Fri, 10 Nov 2023 14:20:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r1SM9-0004m8-09; Fri, 10 Nov 2023 09:19:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r1SM3-0004ZP-EG
 for grub-devel@gnu.org; Fri, 10 Nov 2023 09:19:27 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r1SM1-00020T-GU
 for grub-devel@gnu.org; Fri, 10 Nov 2023 09:19:26 -0500
Received: from pps.filterd (m0353724.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AAE0ZEZ028452; Fri, 10 Nov 2023 14:19:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : in-reply-to : references : mime-version :
 content-transfer-encoding; s=pp1;
 bh=TrsHhyekRdT7mio4l1wJ1ORNPjS47Q6vQXVBnQi4SXc=;
 b=lV3f6zW3p6awNP7+W8CKroBXO2bqq3VJLsZGMFnrDVFQOOazIzAOzVIeYfwn3in9IXlD
 nmzeHKdrQAo65rWuxGROq282rHJuC4At/JlvYJzYuMfO61GLn4Mqqpdm++dvo6GAindh
 ADCkomIvHj3AX8BXw3ZcxwCDwuw2BES9qsrjXCTNMB+/hJPdHWuZLsbd97bbpEDG221u
 Hr8EjudJw6LoGno21xF3xoYk+VzB+mZs4HzmOpwlX/MOgFWv5Td2JHxBAudzEXjgZg74
 xI/oQOAzOq5z9wcFZzGLOke3szEFWRWBpdhUFO9to4jhXc92yCXWZhykgPmyakzfkUdh /A== 
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3u9nkx0y1t-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 10 Nov 2023 14:19:21 +0000
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AADskS2000657; Fri, 10 Nov 2023 14:19:20 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3u7w23bbrh-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 10 Nov 2023 14:19:20 +0000
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com
 [10.39.53.230])
 by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3AAEJJTw7144104
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 10 Nov 2023 14:19:19 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id DEA0D58054;
 Fri, 10 Nov 2023 14:19:18 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D34CD5805A;
 Fri, 10 Nov 2023 14:19:17 +0000 (GMT)
Received: from sbct-2.pok.ibm.com?044watson.ibm.com (unknown [9.47.158.152])
 by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 10 Nov 2023 14:19:17 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, hbathini@linux.ibm.com, pavrampu@in.ibm.com,
 mpe@ellerman.id.au, cpscherr@us.ibm.com, mahesh@linux.ibm.com,
 sourabhjain@linux.ibm.com, avnish.chouhan@ibm.com,
 Stefan Berger <stefanb@linux.ibm.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v3 07/10] loader/powerpc/ieee1275: Use new allocation function
 for kernel and initrd
Date: Fri, 10 Nov 2023 09:19:05 -0500
Message-ID: <20231110141908.3891074-8-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.41.0
In-Reply-To: <20231110141908.3891074-1-stefanb@linux.ibm.com>
References: <20231110141908.3891074-1-stefanb@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: vkwVVXEgSK5FZXoP9uCm_c8lDJcj8nF3
X-Proofpoint-ORIG-GUID: vkwVVXEgSK5FZXoP9uCm_c8lDJcj8nF3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-10_10,2023-11-09_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 clxscore=1015 malwarescore=0
 suspectscore=0 mlxlogscore=999 spamscore=0 priorityscore=1501 bulkscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2311060000 definitions=main-2311100116
Received-SPF: pass client-ip=148.163.158.5; envelope-from=stefanb@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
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

T24gUG93ZXJWTSBhbmQgUG93ZXJLVk0gdXNlIHRoZSBuZXcgbWVtb3J5IGFsbG9jYXRpb24gZnVu
Y3Rpb24gdGhhdCBob25vcnMKcmVzdHJpY3Rpb25zIG9uIHdoaWNoIG1lbW9yeSBHUlVCIGNhbiBh
Y3R1YWxseSB1c2UuIEluIHRoZSByZXF1ZXN0CnN0cnVjdHVyZSBpbmRpY2F0ZSB0aGUgcmVxdWVz
dCBmb3IgYSBzaW5nbGUgbWVtb3J5IGJsb2NrIGFsb25nIHdpdGgKYWRkcmVzcyBhbGlnbm1lbnQg
cmVzdHJpY3Rpb25zLiBSZXF1ZXN0IGRpcmVjdCB1c2FnZSBvZiB0aGUgbWVtb3J5IGJsb2NrCmJ5
IHNldHRpbmcgaW5pdF9yZWdpb24gdG8gZmFsc2UgKHByZXZlbnQgaXQgZnJvbSBiZWluZyBhZGRl
ZCB0byBHUlVCJ3MKaGVhcCkuIEluaXRpYWxpemUgdGhlIGZvdW5kIGFkZHIgdG8gJy0xJywgc28g
dGhhdCAnLTEnIHdpbGwgYmUgcmV0dXJuZWQKdG8gdGhlIGxvYWRlciBpbiBjYXNlIG5vIG1lbW9y
eSBjb3VsZCBiZSBhbGxvY2F0ZWQuCgpTaWduZWQtb2ZmLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVm
YW5iQGxpbnV4LmlibS5jb20+ClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBl
ckBvcmFjbGUuY29tPgpDYzogSGFyaSBCYXRoaW5pIDxoYmF0aGluaUBsaW51eC5pYm0uY29tPgpD
YzogUGF2aXRocmEgUHJha2FzaCA8cGF2cmFtcHVAaW4uaWJtLmNvbT4KQ2M6IE1pY2hhZWwgRWxs
ZXJtYW4gPG1wZUBlbGxlcm1hbi5pZC5hdT4KQ2M6IENhcm9seW4gU2NoZXJyZXIgPGNwc2NoZXJy
QHVzLmlibS5jb20+CkNjOiBNYWhlc2ggU2FsZ2FvbmthciA8bWFoZXNoQGxpbnV4LmlibS5jb20+
CkNjOiBTb3VyYWJoIEphaW4gPHNvdXJhYmhqYWluQGxpbnV4LmlibS5jb20+Ci0tLQogZ3J1Yi1j
b3JlL2xvYWRlci9wb3dlcnBjL2llZWUxMjc1L2xpbnV4LmMgfCA1MCArKysrKysrKysrKysrKysr
KysrLS0tLQogMSBmaWxlIGNoYW5nZWQsIDQyIGluc2VydGlvbnMoKyksIDggZGVsZXRpb25zKC0p
CgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xvYWRlci9wb3dlcnBjL2llZWUxMjc1L2xpbnV4LmMg
Yi9ncnViLWNvcmUvbG9hZGVyL3Bvd2VycGMvaWVlZTEyNzUvbGludXguYwppbmRleCBlNmQwNzE1
MDguLmJjMjkzMTA0YyAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2xvYWRlci9wb3dlcnBjL2llZWUx
Mjc1L2xpbnV4LmMKKysrIGIvZ3J1Yi1jb3JlL2xvYWRlci9wb3dlcnBjL2llZWUxMjc1L2xpbnV4
LmMKQEAgLTMwLDYgKzMwLDcgQEAKICNpbmNsdWRlIDxncnViL2xpYi9jbWRsaW5lLmg+CiAjaW5j
bHVkZSA8Z3J1Yi9jYWNoZS5oPgogI2luY2x1ZGUgPGdydWIvbGludXguaD4KKyNpbmNsdWRlIDxn
cnViL3Bvd2VycGMvaWVlZTEyNzUvYWxsb2MuaD4KIAogR1JVQl9NT0RfTElDRU5TRSAoIkdQTHYz
KyIpOwogCkBAIC0xMTYsNiArMTE3LDIyIEBAIGdydWJfbGludXhfY2xhaW1tYXBfaXRlcmF0ZSAo
Z3J1Yl9hZGRyX3QgdGFyZ2V0LCBncnViX3NpemVfdCBzaXplLAogICByZXR1cm4gY3R4LmZvdW5k
X2FkZHI7CiB9CiAKK3N0YXRpYyBncnViX2FkZHJfdAorZ3J1Yl9saW51eF9jbGFpbW1hcF9pdGVy
YXRlX3Jlc3RyaWN0ZWQgKGdydWJfc2l6ZV90IHNpemUsIGdydWJfc2l6ZV90IGFsaWduKQorewor
ICBzdHJ1Y3QgcmVnaW9uc19jbGFpbV9yZXF1ZXN0IHJjciA9IHsKKyAgICAuZmxhZ3MgPSBHUlVC
X01NX0FERF9SRUdJT05fQ09OU0VDVVRJVkUsCisgICAgLnRvdGFsID0gc2l6ZSwKKyAgICAuaW5p
dF9yZWdpb24gPSBmYWxzZSwKKyAgICAuYWRkciA9IChncnViX3VpbnQ2NF90KSAtMSwKKyAgICAu
YWxpZ24gPSBhbGlnbiwKKyAgfTsKKworICBncnViX21hY2hpbmVfbW1hcF9pdGVyYXRlIChhbGxv
Y19tZW1fcmVzdHJpY3RlZCwgJnJjcik7CisKKyAgcmV0dXJuIHJjci5hZGRyOworfQorCiBzdGF0
aWMgZ3J1Yl9lcnJfdAogZ3J1Yl9saW51eF9ib290ICh2b2lkKQogewpAQCAtMjI3LDEwICsyNDQs
MTggQEAgZ3J1Yl9saW51eF9sb2FkNjQgKGdydWJfZWxmX3QgZWxmLCBjb25zdCBjaGFyICpmaWxl
bmFtZSkKICAgb2Zmc2V0ID0gZW50cnkgLSBiYXNlX2FkZHI7CiAgIC8qIExpbnV4J3MgaW5jb3Jy
ZWN0bHkgY29udGFpbnMgYSB2aXJ0dWFsIGFkZHJlc3MuICAqLwogCi0gIC8qIE9uIHNvbWUgc3lz
dGVtcywgZmlybXdhcmUgb2NjdXBpZXMgdGhlIG1lbW9yeSB3ZSdyZSB0cnlpbmcgdG8gdXNlLgot
ICAgKiBIYXBwaWx5LCBMaW51eCBjYW4gYmUgbG9hZGVkIGFueXdoZXJlIChpdCByZWxvY2F0ZXMg
aXRzZWxmKS4gIEl0ZXJhdGUKLSAgICogdW50aWwgd2UgZmluZCBhbiBvcGVuIGFyZWEuICAqLwot
ICBzZWdfYWRkciA9IGdydWJfbGludXhfY2xhaW1tYXBfaXRlcmF0ZSAoYmFzZV9hZGRyICYgfkVM
RjY0X0xPQURNQVNLLCBsaW51eF9zaXplLCBhbGlnbik7CisgIGlmIChncnViX2llZWUxMjc1X3Rl
c3RfZmxhZyAoR1JVQl9JRUVFMTI3NV9GTEFHX1BPV0VSX1ZNKSB8fAorICAgICAgZ3J1Yl9pZWVl
MTI3NV90ZXN0X2ZsYWcgKEdSVUJfSUVFRTEyNzVfRkxBR19QT1dFUl9LVk0pKQorICAgIHsKKyAg
ICAgIHNlZ19hZGRyID0gZ3J1Yl9saW51eF9jbGFpbW1hcF9pdGVyYXRlX3Jlc3RyaWN0ZWQgKGxp
bnV4X3NpemUsIGFsaWduKTsKKyAgICB9CisgIGVsc2UKKyAgICB7CisgICAgICAvKiBPbiBzb21l
IHN5c3RlbXMsIGZpcm13YXJlIG9jY3VwaWVzIHRoZSBtZW1vcnkgd2UncmUgdHJ5aW5nIHRvIHVz
ZS4KKyAgICAgICAqIEhhcHBpbHksIExpbnV4IGNhbiBiZSBsb2FkZWQgYW55d2hlcmUgKGl0IHJl
bG9jYXRlcyBpdHNlbGYpLiAgSXRlcmF0ZQorICAgICAgICogdW50aWwgd2UgZmluZCBhbiBvcGVu
IGFyZWEuICAqLworICAgICAgc2VnX2FkZHIgPSBncnViX2xpbnV4X2NsYWltbWFwX2l0ZXJhdGUg
KGJhc2VfYWRkciAmIH5FTEY2NF9MT0FETUFTSywgbGludXhfc2l6ZSwgYWxpZ24pOworICAgIH0K
ICAgaWYgKHNlZ19hZGRyID09IChncnViX2FkZHJfdCkgLTEpCiAgICAgcmV0dXJuIGdydWJfZXJy
b3IgKEdSVUJfRVJSX09VVF9PRl9NRU1PUlksICJjb3VsZG4ndCBjbGFpbSBtZW1vcnkiKTsKIApA
QCAtMzM5LDExICszNjQsMjAgQEAgZ3J1Yl9jbWRfaW5pdHJkIChncnViX2NvbW1hbmRfdCBjbWQg
X19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpLAogCiAgIHNpemUgPSBncnViX2dldF9pbml0cmRfc2l6
ZSAoJmluaXRyZF9jdHgpOwogCi0gIGZpcnN0X2FkZHIgPSBsaW51eF9hZGRyICsgbGludXhfc2l6
ZTsKIAotICAvKiBBdHRlbXB0IHRvIGNsYWltIGF0IGEgc2VyaWVzIG9mIGFkZHJlc3NlcyB1bnRp
bCBzdWNjZXNzZnVsIGluCi0gICAgIHRoZSBzYW1lIHdheSB0aGF0IGdydWJfcmVzY3VlX2NtZF9s
aW51eCBkb2VzLiAgKi8KLSAgYWRkciA9IGdydWJfbGludXhfY2xhaW1tYXBfaXRlcmF0ZSAoZmly
c3RfYWRkciwgc2l6ZSwgMHgxMDAwMDApOworICBpZiAoZ3J1Yl9pZWVlMTI3NV90ZXN0X2ZsYWcg
KEdSVUJfSUVFRTEyNzVfRkxBR19QT1dFUl9WTSkgfHwKKyAgICAgIGdydWJfaWVlZTEyNzVfdGVz
dF9mbGFnIChHUlVCX0lFRUUxMjc1X0ZMQUdfUE9XRVJfS1ZNKSkKKyAgICB7CisgICAgICBhZGRy
ID0gZ3J1Yl9saW51eF9jbGFpbW1hcF9pdGVyYXRlX3Jlc3RyaWN0ZWQgKHNpemUsIDB4MTAwMDAw
KTsKKyAgICB9CisgIGVsc2UKKyAgICB7CisgICAgICAvKiBBdHRlbXB0IHRvIGNsYWltIGF0IGEg
c2VyaWVzIG9mIGFkZHJlc3NlcyB1bnRpbCBzdWNjZXNzZnVsIGluCisgICAgICAgICB0aGUgc2Ft
ZSB3YXkgdGhhdCBncnViX3Jlc2N1ZV9jbWRfbGludXggZG9lcy4gICovCisgICAgICBmaXJzdF9h
ZGRyID0gbGludXhfYWRkciArIGxpbnV4X3NpemU7CisgICAgICBhZGRyID0gZ3J1Yl9saW51eF9j
bGFpbW1hcF9pdGVyYXRlIChmaXJzdF9hZGRyLCBzaXplLCAweDEwMDAwMCk7CisgICAgfQorCiAg
IGlmIChhZGRyID09IChncnViX2FkZHJfdCkgLTEpCiAgICAgIGdvdG8gZmFpbDsKIAotLSAKMi4y
NS4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1
Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
