Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 495ADC5AD4C
	for <grub-devel@archiver.kernel.org>; Mon, 20 Nov 2023 14:51:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r55br-00017a-UN; Mon, 20 Nov 2023 09:50:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r55bZ-0000rh-Od
 for grub-devel@gnu.org; Mon, 20 Nov 2023 09:50:32 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r55bX-0008Li-Et
 for grub-devel@gnu.org; Mon, 20 Nov 2023 09:50:29 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AKEiWII015654; Mon, 20 Nov 2023 14:50:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : in-reply-to : references : mime-version :
 content-transfer-encoding; s=pp1;
 bh=kVVVwUspgHcdhnZzDbgW0YGKF8RvU2HwuSCm1mbmfZ4=;
 b=otyywujtd6cgLelc6ACWVPWKLJkvY9VT96Bv88C8QvLEZC37yjt4AbR3my6wMFMgoJHg
 1o89wy+UP6GupX9pm0ld0LHlB7EoD02IS731J5ke5EawRzgy/yNEcpOmyQ3J4VXrzjhi
 +TXXeZ3871KYrBB5PEPMMdn0ly3w9+kWwlsxXO7Iv9aHZEaIS0NVV2qtAQ/T1GXbwxqf
 1l7/TUhYE3P/lltdgI93bNpdLVndWV85wYWOltr+sMlYJVty7rptogZiDNdu3Ag64p31
 mHYCY7GdOoBEEw0nPCFUHnLkn9/B7Kyo+RwYQM25bPEXRfQ1rktZgWP7Trf5f93Sxw62 9A== 
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3ug9fxg4h1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 20 Nov 2023 14:50:19 +0000
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AKDUIfP013949; Mon, 20 Nov 2023 14:50:18 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 3uf9tk1e17-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 20 Nov 2023 14:50:18 +0000
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com
 [10.241.53.105])
 by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3AKEoGpM12386924
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 20 Nov 2023 14:50:16 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 2FBB758055;
 Mon, 20 Nov 2023 14:50:16 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 92C1E58043;
 Mon, 20 Nov 2023 14:50:15 +0000 (GMT)
Received: from sbct-2.pok.ibm.com?044watson.ibm.com (unknown [9.47.158.152])
 by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 20 Nov 2023 14:50:15 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, hbathini@linux.ibm.com, pavrampu@in.ibm.com,
 mpe@ellerman.id.au, cpscherr@us.ibm.com, mahesh@linux.ibm.com,
 sourabhjain@linux.ibm.com, avnish.chouhan@ibm.com,
 Stefan Berger <stefanb@linux.ibm.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v6 07/10] loader/powerpc/ieee1275: Use new allocation function
 for kernel and initrd
Date: Mon, 20 Nov 2023 09:50:04 -0500
Message-ID: <20231120145007.2428394-8-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.42.0
In-Reply-To: <20231120145007.2428394-1-stefanb@linux.ibm.com>
References: <20231120145007.2428394-1-stefanb@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: qq3LV5buCNqDNP2wULEERc7rMJA6ALgK
X-Proofpoint-GUID: qq3LV5buCNqDNP2wULEERc7rMJA6ALgK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-20_14,2023-11-20_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0
 spamscore=0 impostorscore=0 mlxscore=0 bulkscore=0 lowpriorityscore=0
 mlxlogscore=999 suspectscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2311060000 definitions=main-2311200103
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

T24gUG93ZXJWTSBhbmQgS1ZNIG9uIFBvd2VyIHVzZSB0aGUgbmV3IG1lbW9yeSBhbGxvY2F0aW9u
IGZ1bmN0aW9uIHRoYXQKaG9ub3JzIHJlc3RyaWN0aW9ucyBvbiB3aGljaCBtZW1vcnkgR1JVQiBj
YW4gYWN0dWFsbHkgdXNlLiBJbiB0aGUgcmVxdWVzdApzdHJ1Y3R1cmUgaW5kaWNhdGUgdGhlIHJl
cXVlc3QgZm9yIGEgc2luZ2xlIG1lbW9yeSBibG9jayBhbG9uZyB3aXRoCmFkZHJlc3MgYWxpZ25t
ZW50IHJlc3RyaWN0aW9ucy4gUmVxdWVzdCBkaXJlY3QgdXNhZ2Ugb2YgdGhlIG1lbW9yeSBibG9j
awpieSBzZXR0aW5nIGluaXRfcmVnaW9uIHRvIGZhbHNlIChwcmV2ZW50IGl0IGZyb20gYmVpbmcg
YWRkZWQgdG8gR1JVQidzCmhlYXApLiBJbml0aWFsaXplIHRoZSBmb3VuZCBhZGRyIHRvICctMScs
IHNvIHRoYXQgJy0xJyB3aWxsIGJlIHJldHVybmVkCnRvIHRoZSBsb2FkZXIgaW4gY2FzZSBubyBt
ZW1vcnkgY291bGQgYmUgYWxsb2NhdGVkLgoKUmVwb3J0IGFuIG91dC1vZi1tZW1vcnkgZXJyb3Ig
aW4gY2FzZSB0aGUgaW5pdHJkIGNvdWxkIG5vdCBiZSBsb2FkZWQuCgpTaWduZWQtb2ZmLWJ5OiBT
dGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4LmlibS5jb20+ClJldmlld2VkLWJ5OiBEYW5pZWwg
S2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgpDYzogSGFyaSBCYXRoaW5pIDxoYmF0aGlu
aUBsaW51eC5pYm0uY29tPgpDYzogUGF2aXRocmEgUHJha2FzaCA8cGF2cmFtcHVAaW4uaWJtLmNv
bT4KQ2M6IE1pY2hhZWwgRWxsZXJtYW4gPG1wZUBlbGxlcm1hbi5pZC5hdT4KQ2M6IENhcm9seW4g
U2NoZXJyZXIgPGNwc2NoZXJyQHVzLmlibS5jb20+CkNjOiBNYWhlc2ggU2FsZ2FvbmthciA8bWFo
ZXNoQGxpbnV4LmlibS5jb20+CkNjOiBTb3VyYWJoIEphaW4gPHNvdXJhYmhqYWluQGxpbnV4Lmli
bS5jb20+Ci0tLQogZ3J1Yi1jb3JlL2xvYWRlci9wb3dlcnBjL2llZWUxMjc1L2xpbnV4LmMgfCA1
NSArKysrKysrKysrKysrKysrKysrLS0tLQogMSBmaWxlIGNoYW5nZWQsIDQ2IGluc2VydGlvbnMo
KyksIDkgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xvYWRlci9wb3dlcnBj
L2llZWUxMjc1L2xpbnV4LmMgYi9ncnViLWNvcmUvbG9hZGVyL3Bvd2VycGMvaWVlZTEyNzUvbGlu
dXguYwppbmRleCBlNmQwNzE1MDguLmRlMTc0NDE2ZCAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2xv
YWRlci9wb3dlcnBjL2llZWUxMjc1L2xpbnV4LmMKKysrIGIvZ3J1Yi1jb3JlL2xvYWRlci9wb3dl
cnBjL2llZWUxMjc1L2xpbnV4LmMKQEAgLTMwLDYgKzMwLDcgQEAKICNpbmNsdWRlIDxncnViL2xp
Yi9jbWRsaW5lLmg+CiAjaW5jbHVkZSA8Z3J1Yi9jYWNoZS5oPgogI2luY2x1ZGUgPGdydWIvbGlu
dXguaD4KKyNpbmNsdWRlIDxncnViL3Bvd2VycGMvaWVlZTEyNzUvYWxsb2MuaD4KIAogR1JVQl9N
T0RfTElDRU5TRSAoIkdQTHYzKyIpOwogCkBAIC0xMTYsNiArMTE3LDIyIEBAIGdydWJfbGludXhf
Y2xhaW1tYXBfaXRlcmF0ZSAoZ3J1Yl9hZGRyX3QgdGFyZ2V0LCBncnViX3NpemVfdCBzaXplLAog
ICByZXR1cm4gY3R4LmZvdW5kX2FkZHI7CiB9CiAKK3N0YXRpYyBncnViX2FkZHJfdAorZ3J1Yl9s
aW51eF9jbGFpbW1hcF9pdGVyYXRlX3Jlc3RyaWN0ZWQgKGdydWJfc2l6ZV90IHNpemUsIGdydWJf
c2l6ZV90IGFsaWduKQoreworICBzdHJ1Y3QgcmVnaW9uc19jbGFpbV9yZXF1ZXN0IHJjciA9IHsK
KyAgICAuZmxhZ3MgPSBHUlVCX01NX0FERF9SRUdJT05fQ09OU0VDVVRJVkUsCisgICAgLnRvdGFs
ID0gc2l6ZSwKKyAgICAuaW5pdF9yZWdpb24gPSBmYWxzZSwKKyAgICAuYWRkciA9IChncnViX3Vp
bnQ2NF90KSAtMSwKKyAgICAuYWxpZ24gPSBhbGlnbiwKKyAgfTsKKworICBncnViX21hY2hpbmVf
bW1hcF9pdGVyYXRlIChncnViX3JlZ2lvbnNfY2xhaW0sICZyY3IpOworCisgIHJldHVybiByY3Iu
YWRkcjsKK30KKwogc3RhdGljIGdydWJfZXJyX3QKIGdydWJfbGludXhfYm9vdCAodm9pZCkKIHsK
QEAgLTIyNywxMCArMjQ0LDE4IEBAIGdydWJfbGludXhfbG9hZDY0IChncnViX2VsZl90IGVsZiwg
Y29uc3QgY2hhciAqZmlsZW5hbWUpCiAgIG9mZnNldCA9IGVudHJ5IC0gYmFzZV9hZGRyOwogICAv
KiBMaW51eCdzIGluY29ycmVjdGx5IGNvbnRhaW5zIGEgdmlydHVhbCBhZGRyZXNzLiAgKi8KIAot
ICAvKiBPbiBzb21lIHN5c3RlbXMsIGZpcm13YXJlIG9jY3VwaWVzIHRoZSBtZW1vcnkgd2UncmUg
dHJ5aW5nIHRvIHVzZS4KLSAgICogSGFwcGlseSwgTGludXggY2FuIGJlIGxvYWRlZCBhbnl3aGVy
ZSAoaXQgcmVsb2NhdGVzIGl0c2VsZikuICBJdGVyYXRlCi0gICAqIHVudGlsIHdlIGZpbmQgYW4g
b3BlbiBhcmVhLiAgKi8KLSAgc2VnX2FkZHIgPSBncnViX2xpbnV4X2NsYWltbWFwX2l0ZXJhdGUg
KGJhc2VfYWRkciAmIH5FTEY2NF9MT0FETUFTSywgbGludXhfc2l6ZSwgYWxpZ24pOworICBpZiAo
Z3J1Yl9pZWVlMTI3NV90ZXN0X2ZsYWcgKEdSVUJfSUVFRTEyNzVfRkxBR19QT1dFUl9WTSkgfHwK
KyAgICAgIGdydWJfaWVlZTEyNzVfdGVzdF9mbGFnIChHUlVCX0lFRUUxMjc1X0ZMQUdfUE9XRVJf
S1ZNKSkKKyAgICB7CisgICAgICBzZWdfYWRkciA9IGdydWJfbGludXhfY2xhaW1tYXBfaXRlcmF0
ZV9yZXN0cmljdGVkIChsaW51eF9zaXplLCBhbGlnbik7CisgICAgfQorICBlbHNlCisgICAgewor
ICAgICAgLyogT24gc29tZSBzeXN0ZW1zLCBmaXJtd2FyZSBvY2N1cGllcyB0aGUgbWVtb3J5IHdl
J3JlIHRyeWluZyB0byB1c2UuCisgICAgICAgKiBIYXBwaWx5LCBMaW51eCBjYW4gYmUgbG9hZGVk
IGFueXdoZXJlIChpdCByZWxvY2F0ZXMgaXRzZWxmKS4gIEl0ZXJhdGUKKyAgICAgICAqIHVudGls
IHdlIGZpbmQgYW4gb3BlbiBhcmVhLiAgKi8KKyAgICAgIHNlZ19hZGRyID0gZ3J1Yl9saW51eF9j
bGFpbW1hcF9pdGVyYXRlIChiYXNlX2FkZHIgJiB+RUxGNjRfTE9BRE1BU0ssIGxpbnV4X3NpemUs
IGFsaWduKTsKKyAgICB9CiAgIGlmIChzZWdfYWRkciA9PSAoZ3J1Yl9hZGRyX3QpIC0xKQogICAg
IHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9PVVRfT0ZfTUVNT1JZLCAiY291bGRuJ3QgY2xh
aW0gbWVtb3J5Iik7CiAKQEAgLTMzOSwxMyArMzY0LDI1IEBAIGdydWJfY21kX2luaXRyZCAoZ3J1
Yl9jb21tYW5kX3QgY21kIF9fYXR0cmlidXRlX18gKCh1bnVzZWQpKSwKIAogICBzaXplID0gZ3J1
Yl9nZXRfaW5pdHJkX3NpemUgKCZpbml0cmRfY3R4KTsKIAotICBmaXJzdF9hZGRyID0gbGludXhf
YWRkciArIGxpbnV4X3NpemU7CiAKLSAgLyogQXR0ZW1wdCB0byBjbGFpbSBhdCBhIHNlcmllcyBv
ZiBhZGRyZXNzZXMgdW50aWwgc3VjY2Vzc2Z1bCBpbgotICAgICB0aGUgc2FtZSB3YXkgdGhhdCBn
cnViX3Jlc2N1ZV9jbWRfbGludXggZG9lcy4gICovCi0gIGFkZHIgPSBncnViX2xpbnV4X2NsYWlt
bWFwX2l0ZXJhdGUgKGZpcnN0X2FkZHIsIHNpemUsIDB4MTAwMDAwKTsKKyAgaWYgKGdydWJfaWVl
ZTEyNzVfdGVzdF9mbGFnIChHUlVCX0lFRUUxMjc1X0ZMQUdfUE9XRVJfVk0pIHx8CisgICAgICBn
cnViX2llZWUxMjc1X3Rlc3RfZmxhZyAoR1JVQl9JRUVFMTI3NV9GTEFHX1BPV0VSX0tWTSkpCisg
ICAgeworICAgICAgYWRkciA9IGdydWJfbGludXhfY2xhaW1tYXBfaXRlcmF0ZV9yZXN0cmljdGVk
IChzaXplLCAweDEwMDAwMCk7CisgICAgfQorICBlbHNlCisgICAgeworICAgICAgLyogQXR0ZW1w
dCB0byBjbGFpbSBhdCBhIHNlcmllcyBvZiBhZGRyZXNzZXMgdW50aWwgc3VjY2Vzc2Z1bCBpbgor
ICAgICAgICAgdGhlIHNhbWUgd2F5IHRoYXQgZ3J1Yl9yZXNjdWVfY21kX2xpbnV4IGRvZXMuICAq
LworICAgICAgZmlyc3RfYWRkciA9IGxpbnV4X2FkZHIgKyBsaW51eF9zaXplOworICAgICAgYWRk
ciA9IGdydWJfbGludXhfY2xhaW1tYXBfaXRlcmF0ZSAoZmlyc3RfYWRkciwgc2l6ZSwgMHgxMDAw
MDApOworICAgIH0KKwogICBpZiAoYWRkciA9PSAoZ3J1Yl9hZGRyX3QpIC0xKQotICAgICBnb3Rv
IGZhaWw7CisgICAgeworICAgICAgZ3J1Yl9lcnJvciAoR1JVQl9FUlJfT1VUX09GX01FTU9SWSwg
Im91dCBvZiBtZW1vcnkiKTsKKyAgICAgIGdvdG8gZmFpbDsKKyAgICB9CiAKICAgZ3J1Yl9kcHJp
bnRmICgibG9hZGVyIiwgIkxvYWRpbmcgaW5pdHJkIGF0IDB4JXgsIHNpemUgMHgleFxuIiwgYWRk
ciwgc2l6ZSk7CiAKLS0gCjIuMjUuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
