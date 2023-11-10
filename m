Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5836CC4167B
	for <grub-devel@archiver.kernel.org>; Fri, 10 Nov 2023 16:12:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r1U5K-00012v-CY; Fri, 10 Nov 2023 11:10:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r1U5C-000120-Ex
 for grub-devel@gnu.org; Fri, 10 Nov 2023 11:10:12 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r1U5A-0003FO-Gd
 for grub-devel@gnu.org; Fri, 10 Nov 2023 11:10:10 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AAFn1gb030357; Fri, 10 Nov 2023 16:10:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : in-reply-to : references : mime-version :
 content-transfer-encoding; s=pp1;
 bh=Lhlv3tQLfQCT7GlOW9cbs0wOzru8LVbr8rxdWNmwH8k=;
 b=kZVpnHraRN2dEdCye9xUG3HgVEfL9+1YO8YFl4OOQwflY7f28FKDAW6QJu4ya2sbvyd2
 FONqB/BokP/lOcR8hlkeMhtSOd247DXRoAF5zUua/7f5OskYtUEMbfZV/7t+jlJEAQze
 ogjrPRlDnwcc3gYVIn39MZJYABGIeajL8edcKTdTFgQh7Hug6F0S4FGwDKvL48SX3K95
 cM5NK73ZSOn6UJ60kH1STySmLlUdQPdMM6FVxKDH7LKuVSEj/3qJoC5GoTHbxfFWOUr1
 iJs7Wyn8lpW08ADK+6Fj4CZTWJMEBvMe4aFhlK2Fzfn97m/LU6Lye/lVr/ef0qsLtKu+ og== 
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3u9ph3tanp-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 10 Nov 2023 16:10:04 +0000
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AAFvWQu004132; Fri, 10 Nov 2023 16:10:03 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 3u7w21bxm9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 10 Nov 2023 16:10:03 +0000
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com
 [10.241.53.105])
 by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3AAGA0DR15008356
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 10 Nov 2023 16:10:00 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id EEC0758043;
 Fri, 10 Nov 2023 16:09:59 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 586D058059;
 Fri, 10 Nov 2023 16:09:59 +0000 (GMT)
Received: from sbct-2.pok.ibm.com?044watson.ibm.com (unknown [9.47.158.152])
 by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 10 Nov 2023 16:09:59 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, hbathini@linux.ibm.com, pavrampu@in.ibm.com,
 mpe@ellerman.id.au, cpscherr@us.ibm.com, mahesh@linux.ibm.com,
 sourabhjain@linux.ibm.com, avnish.chouhan@ibm.com,
 Stefan Berger <stefanb@linux.ibm.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v4 07/10] loader/powerpc/ieee1275: Use new allocation function
 for kernel and initrd
Date: Fri, 10 Nov 2023 11:09:50 -0500
Message-ID: <20231110160953.3918186-8-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.41.0
In-Reply-To: <20231110160953.3918186-1-stefanb@linux.ibm.com>
References: <20231110160953.3918186-1-stefanb@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: OojB6dEF3L3OrCXusuM3QtSE4rcI8cIA
X-Proofpoint-ORIG-GUID: OojB6dEF3L3OrCXusuM3QtSE4rcI8cIA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-10_13,2023-11-09_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 mlxlogscore=999
 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0 clxscore=1015
 mlxscore=0 malwarescore=0 impostorscore=0 spamscore=0 lowpriorityscore=0
 bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2311060000 definitions=main-2311100134
Received-SPF: pass client-ip=148.163.156.1; envelope-from=stefanb@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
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
MDguLmJlYWM3YTFlMCAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2xvYWRlci9wb3dlcnBjL2llZWUx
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
YWxpZ24gPSBhbGlnbiwKKyAgfTsKKworICBncnViX21hY2hpbmVfbW1hcF9pdGVyYXRlIChncnVi
X3JlZ2lvbnNfY2xhaW0sICZyY3IpOworCisgIHJldHVybiByY3IuYWRkcjsKK30KKwogc3RhdGlj
IGdydWJfZXJyX3QKIGdydWJfbGludXhfYm9vdCAodm9pZCkKIHsKQEAgLTIyNywxMCArMjQ0LDE4
IEBAIGdydWJfbGludXhfbG9hZDY0IChncnViX2VsZl90IGVsZiwgY29uc3QgY2hhciAqZmlsZW5h
bWUpCiAgIG9mZnNldCA9IGVudHJ5IC0gYmFzZV9hZGRyOwogICAvKiBMaW51eCdzIGluY29ycmVj
dGx5IGNvbnRhaW5zIGEgdmlydHVhbCBhZGRyZXNzLiAgKi8KIAotICAvKiBPbiBzb21lIHN5c3Rl
bXMsIGZpcm13YXJlIG9jY3VwaWVzIHRoZSBtZW1vcnkgd2UncmUgdHJ5aW5nIHRvIHVzZS4KLSAg
ICogSGFwcGlseSwgTGludXggY2FuIGJlIGxvYWRlZCBhbnl3aGVyZSAoaXQgcmVsb2NhdGVzIGl0
c2VsZikuICBJdGVyYXRlCi0gICAqIHVudGlsIHdlIGZpbmQgYW4gb3BlbiBhcmVhLiAgKi8KLSAg
c2VnX2FkZHIgPSBncnViX2xpbnV4X2NsYWltbWFwX2l0ZXJhdGUgKGJhc2VfYWRkciAmIH5FTEY2
NF9MT0FETUFTSywgbGludXhfc2l6ZSwgYWxpZ24pOworICBpZiAoZ3J1Yl9pZWVlMTI3NV90ZXN0
X2ZsYWcgKEdSVUJfSUVFRTEyNzVfRkxBR19QT1dFUl9WTSkgfHwKKyAgICAgIGdydWJfaWVlZTEy
NzVfdGVzdF9mbGFnIChHUlVCX0lFRUUxMjc1X0ZMQUdfUE9XRVJfS1ZNKSkKKyAgICB7CisgICAg
ICBzZWdfYWRkciA9IGdydWJfbGludXhfY2xhaW1tYXBfaXRlcmF0ZV9yZXN0cmljdGVkIChsaW51
eF9zaXplLCBhbGlnbik7CisgICAgfQorICBlbHNlCisgICAgeworICAgICAgLyogT24gc29tZSBz
eXN0ZW1zLCBmaXJtd2FyZSBvY2N1cGllcyB0aGUgbWVtb3J5IHdlJ3JlIHRyeWluZyB0byB1c2Uu
CisgICAgICAgKiBIYXBwaWx5LCBMaW51eCBjYW4gYmUgbG9hZGVkIGFueXdoZXJlIChpdCByZWxv
Y2F0ZXMgaXRzZWxmKS4gIEl0ZXJhdGUKKyAgICAgICAqIHVudGlsIHdlIGZpbmQgYW4gb3BlbiBh
cmVhLiAgKi8KKyAgICAgIHNlZ19hZGRyID0gZ3J1Yl9saW51eF9jbGFpbW1hcF9pdGVyYXRlIChi
YXNlX2FkZHIgJiB+RUxGNjRfTE9BRE1BU0ssIGxpbnV4X3NpemUsIGFsaWduKTsKKyAgICB9CiAg
IGlmIChzZWdfYWRkciA9PSAoZ3J1Yl9hZGRyX3QpIC0xKQogICAgIHJldHVybiBncnViX2Vycm9y
IChHUlVCX0VSUl9PVVRfT0ZfTUVNT1JZLCAiY291bGRuJ3QgY2xhaW0gbWVtb3J5Iik7CiAKQEAg
LTMzOSwxMSArMzY0LDIwIEBAIGdydWJfY21kX2luaXRyZCAoZ3J1Yl9jb21tYW5kX3QgY21kIF9f
YXR0cmlidXRlX18gKCh1bnVzZWQpKSwKIAogICBzaXplID0gZ3J1Yl9nZXRfaW5pdHJkX3NpemUg
KCZpbml0cmRfY3R4KTsKIAotICBmaXJzdF9hZGRyID0gbGludXhfYWRkciArIGxpbnV4X3NpemU7
CiAKLSAgLyogQXR0ZW1wdCB0byBjbGFpbSBhdCBhIHNlcmllcyBvZiBhZGRyZXNzZXMgdW50aWwg
c3VjY2Vzc2Z1bCBpbgotICAgICB0aGUgc2FtZSB3YXkgdGhhdCBncnViX3Jlc2N1ZV9jbWRfbGlu
dXggZG9lcy4gICovCi0gIGFkZHIgPSBncnViX2xpbnV4X2NsYWltbWFwX2l0ZXJhdGUgKGZpcnN0
X2FkZHIsIHNpemUsIDB4MTAwMDAwKTsKKyAgaWYgKGdydWJfaWVlZTEyNzVfdGVzdF9mbGFnIChH
UlVCX0lFRUUxMjc1X0ZMQUdfUE9XRVJfVk0pIHx8CisgICAgICBncnViX2llZWUxMjc1X3Rlc3Rf
ZmxhZyAoR1JVQl9JRUVFMTI3NV9GTEFHX1BPV0VSX0tWTSkpCisgICAgeworICAgICAgYWRkciA9
IGdydWJfbGludXhfY2xhaW1tYXBfaXRlcmF0ZV9yZXN0cmljdGVkIChzaXplLCAweDEwMDAwMCk7
CisgICAgfQorICBlbHNlCisgICAgeworICAgICAgLyogQXR0ZW1wdCB0byBjbGFpbSBhdCBhIHNl
cmllcyBvZiBhZGRyZXNzZXMgdW50aWwgc3VjY2Vzc2Z1bCBpbgorICAgICAgICAgdGhlIHNhbWUg
d2F5IHRoYXQgZ3J1Yl9yZXNjdWVfY21kX2xpbnV4IGRvZXMuICAqLworICAgICAgZmlyc3RfYWRk
ciA9IGxpbnV4X2FkZHIgKyBsaW51eF9zaXplOworICAgICAgYWRkciA9IGdydWJfbGludXhfY2xh
aW1tYXBfaXRlcmF0ZSAoZmlyc3RfYWRkciwgc2l6ZSwgMHgxMDAwMDApOworICAgIH0KKwogICBp
ZiAoYWRkciA9PSAoZ3J1Yl9hZGRyX3QpIC0xKQogICAgICBnb3RvIGZhaWw7CiAKLS0gCjIuMjUu
MQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
