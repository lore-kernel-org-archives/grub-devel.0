Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A4347C07CA9
	for <grub-devel@archiver.kernel.org>; Thu, 30 Nov 2023 14:18:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r8hrq-0001Nr-1k; Thu, 30 Nov 2023 09:18:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r8hrZ-0001Ga-IL
 for grub-devel@gnu.org; Thu, 30 Nov 2023 09:18:00 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r8hrN-0006pI-7p
 for grub-devel@gnu.org; Thu, 30 Nov 2023 09:17:57 -0500
Received: from pps.filterd (m0353724.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AUDeWDj030428; Thu, 30 Nov 2023 14:17:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : in-reply-to : references : mime-version :
 content-transfer-encoding; s=pp1;
 bh=M9o61PE2GDTiA3QPooDtoIMcdV3ZbC9Bbg5OjNgZ5NM=;
 b=N5sJbRkZca1huce6HAcz4xQLRBV+0+e+R8j7EHDKmHKm78OUjxdPmUZT3cu25V2SLnFH
 32B0bDbW+o31EbrMNON+4o3yvc7FEylBoF9ayACqgX3TmT4/uRfsqjt9xOs7tlsg0uUd
 24167YM49h+PbN9JqD/6YUEJQbGFLTx6JarI+1cI+HooBrxtPYLxYIrAIN2dIRAsdd3l
 LVdqJKyHZY54faLIhc27OFPUMDExqGau84AS1rv4JbYrJG5FgwttufON8b/HChR49zAW
 E8buD6V17DVnvknOivK7FcXgCtOxn/ChXIii7w85bPrNVaFq5O8Lx7uuT9iZ72JLT+Qu vg== 
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3upu4na61b-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 30 Nov 2023 14:17:38 +0000
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AUDnCGH029505; Thu, 30 Nov 2023 14:17:37 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 3ukwfke5nh-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 30 Nov 2023 14:17:37 +0000
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com
 [10.39.53.228])
 by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3AUEHZP814353042
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 30 Nov 2023 14:17:35 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 2E70758055;
 Thu, 30 Nov 2023 14:17:35 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 307C058059;
 Thu, 30 Nov 2023 14:17:34 +0000 (GMT)
Received: from sbct-2.pok.ibm.com?044watson.ibm.com (unknown [9.47.158.152])
 by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Thu, 30 Nov 2023 14:17:34 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, hbathini@linux.ibm.com, pavrampu@in.ibm.com,
 mpe@ellerman.id.au, cpscherr@us.ibm.com, mahesh@linux.ibm.com,
 sourabhjain@linux.ibm.com, avnish.chouhan@ibm.com,
 Stefan Berger <stefanb@linux.ibm.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v8 07/10] loader/powerpc/ieee1275: Use new allocation function
 for kernel and initrd
Date: Thu, 30 Nov 2023 09:17:21 -0500
Message-ID: <20231130141724.1803616-8-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20231130141724.1803616-1-stefanb@linux.ibm.com>
References: <20231130141724.1803616-1-stefanb@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: Yf0Plw0_9NGgWQHN3kO11ThwtxuMiRme
X-Proofpoint-ORIG-GUID: Yf0Plw0_9NGgWQHN3kO11ThwtxuMiRme
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.997,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-30_12,2023-11-30_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 mlxlogscore=999 mlxscore=0
 spamscore=0 priorityscore=1501 impostorscore=0 malwarescore=0
 suspectscore=0 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 clxscore=1015 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2311060000 definitions=main-2311300103
Received-SPF: pass client-ip=148.163.158.5; envelope-from=stefanb@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
dXguYwppbmRleCBlNmQwNzE1MDguLjQ4NjRlNWZiMCAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2xv
YWRlci9wb3dlcnBjL2llZWUxMjc1L2xpbnV4LmMKKysrIGIvZ3J1Yi1jb3JlL2xvYWRlci9wb3dl
cnBjL2llZWUxMjc1L2xpbnV4LmMKQEAgLTMwLDYgKzMwLDcgQEAKICNpbmNsdWRlIDxncnViL2xp
Yi9jbWRsaW5lLmg+CiAjaW5jbHVkZSA8Z3J1Yi9jYWNoZS5oPgogI2luY2x1ZGUgPGdydWIvbGlu
dXguaD4KKyNpbmNsdWRlIDxncnViL2llZWUxMjc1L2FsbG9jLmg+CiAKIEdSVUJfTU9EX0xJQ0VO
U0UgKCJHUEx2MysiKTsKIApAQCAtMTE2LDYgKzExNywyMiBAQCBncnViX2xpbnV4X2NsYWltbWFw
X2l0ZXJhdGUgKGdydWJfYWRkcl90IHRhcmdldCwgZ3J1Yl9zaXplX3Qgc2l6ZSwKICAgcmV0dXJu
IGN0eC5mb3VuZF9hZGRyOwogfQogCitzdGF0aWMgZ3J1Yl9hZGRyX3QKK2dydWJfbGludXhfY2xh
aW1tYXBfaXRlcmF0ZV9yZXN0cmljdGVkIChncnViX3NpemVfdCBzaXplLCBncnViX3NpemVfdCBh
bGlnbikKK3sKKyAgc3RydWN0IHJlZ2lvbnNfY2xhaW1fcmVxdWVzdCByY3IgPSB7CisgICAgLmZs
YWdzID0gR1JVQl9NTV9BRERfUkVHSU9OX0NPTlNFQ1VUSVZFLAorICAgIC50b3RhbCA9IHNpemUs
CisgICAgLmluaXRfcmVnaW9uID0gZmFsc2UsCisgICAgLmFkZHIgPSAoZ3J1Yl91aW50NjRfdCkg
LTEsCisgICAgLmFsaWduID0gYWxpZ24sCisgIH07CisKKyAgZ3J1Yl9tYWNoaW5lX21tYXBfaXRl
cmF0ZSAoZ3J1Yl9yZWdpb25zX2NsYWltLCAmcmNyKTsKKworICByZXR1cm4gcmNyLmFkZHI7Cit9
CisKIHN0YXRpYyBncnViX2Vycl90CiBncnViX2xpbnV4X2Jvb3QgKHZvaWQpCiB7CkBAIC0yMjcs
MTAgKzI0NCwxOCBAQCBncnViX2xpbnV4X2xvYWQ2NCAoZ3J1Yl9lbGZfdCBlbGYsIGNvbnN0IGNo
YXIgKmZpbGVuYW1lKQogICBvZmZzZXQgPSBlbnRyeSAtIGJhc2VfYWRkcjsKICAgLyogTGludXgn
cyBpbmNvcnJlY3RseSBjb250YWlucyBhIHZpcnR1YWwgYWRkcmVzcy4gICovCiAKLSAgLyogT24g
c29tZSBzeXN0ZW1zLCBmaXJtd2FyZSBvY2N1cGllcyB0aGUgbWVtb3J5IHdlJ3JlIHRyeWluZyB0
byB1c2UuCi0gICAqIEhhcHBpbHksIExpbnV4IGNhbiBiZSBsb2FkZWQgYW55d2hlcmUgKGl0IHJl
bG9jYXRlcyBpdHNlbGYpLiAgSXRlcmF0ZQotICAgKiB1bnRpbCB3ZSBmaW5kIGFuIG9wZW4gYXJl
YS4gICovCi0gIHNlZ19hZGRyID0gZ3J1Yl9saW51eF9jbGFpbW1hcF9pdGVyYXRlIChiYXNlX2Fk
ZHIgJiB+RUxGNjRfTE9BRE1BU0ssIGxpbnV4X3NpemUsIGFsaWduKTsKKyAgaWYgKGdydWJfaWVl
ZTEyNzVfdGVzdF9mbGFnIChHUlVCX0lFRUUxMjc1X0ZMQUdfUE9XRVJfVk0pIHx8CisgICAgICBn
cnViX2llZWUxMjc1X3Rlc3RfZmxhZyAoR1JVQl9JRUVFMTI3NV9GTEFHX1BPV0VSX0tWTSkpCisg
ICAgeworICAgICAgc2VnX2FkZHIgPSBncnViX2xpbnV4X2NsYWltbWFwX2l0ZXJhdGVfcmVzdHJp
Y3RlZCAobGludXhfc2l6ZSwgYWxpZ24pOworICAgIH0KKyAgZWxzZQorICAgIHsKKyAgICAgIC8q
IE9uIHNvbWUgc3lzdGVtcywgZmlybXdhcmUgb2NjdXBpZXMgdGhlIG1lbW9yeSB3ZSdyZSB0cnlp
bmcgdG8gdXNlLgorICAgICAgICogSGFwcGlseSwgTGludXggY2FuIGJlIGxvYWRlZCBhbnl3aGVy
ZSAoaXQgcmVsb2NhdGVzIGl0c2VsZikuICBJdGVyYXRlCisgICAgICAgKiB1bnRpbCB3ZSBmaW5k
IGFuIG9wZW4gYXJlYS4gICovCisgICAgICBzZWdfYWRkciA9IGdydWJfbGludXhfY2xhaW1tYXBf
aXRlcmF0ZSAoYmFzZV9hZGRyICYgfkVMRjY0X0xPQURNQVNLLCBsaW51eF9zaXplLCBhbGlnbik7
CisgICAgfQogICBpZiAoc2VnX2FkZHIgPT0gKGdydWJfYWRkcl90KSAtMSkKICAgICByZXR1cm4g
Z3J1Yl9lcnJvciAoR1JVQl9FUlJfT1VUX09GX01FTU9SWSwgImNvdWxkbid0IGNsYWltIG1lbW9y
eSIpOwogCkBAIC0zMzksMTMgKzM2NCwyNSBAQCBncnViX2NtZF9pbml0cmQgKGdydWJfY29tbWFu
ZF90IGNtZCBfX2F0dHJpYnV0ZV9fICgodW51c2VkKSksCiAKICAgc2l6ZSA9IGdydWJfZ2V0X2lu
aXRyZF9zaXplICgmaW5pdHJkX2N0eCk7CiAKLSAgZmlyc3RfYWRkciA9IGxpbnV4X2FkZHIgKyBs
aW51eF9zaXplOwogCi0gIC8qIEF0dGVtcHQgdG8gY2xhaW0gYXQgYSBzZXJpZXMgb2YgYWRkcmVz
c2VzIHVudGlsIHN1Y2Nlc3NmdWwgaW4KLSAgICAgdGhlIHNhbWUgd2F5IHRoYXQgZ3J1Yl9yZXNj
dWVfY21kX2xpbnV4IGRvZXMuICAqLwotICBhZGRyID0gZ3J1Yl9saW51eF9jbGFpbW1hcF9pdGVy
YXRlIChmaXJzdF9hZGRyLCBzaXplLCAweDEwMDAwMCk7CisgIGlmIChncnViX2llZWUxMjc1X3Rl
c3RfZmxhZyAoR1JVQl9JRUVFMTI3NV9GTEFHX1BPV0VSX1ZNKSB8fAorICAgICAgZ3J1Yl9pZWVl
MTI3NV90ZXN0X2ZsYWcgKEdSVUJfSUVFRTEyNzVfRkxBR19QT1dFUl9LVk0pKQorICAgIHsKKyAg
ICAgIGFkZHIgPSBncnViX2xpbnV4X2NsYWltbWFwX2l0ZXJhdGVfcmVzdHJpY3RlZCAoc2l6ZSwg
MHgxMDAwMDApOworICAgIH0KKyAgZWxzZQorICAgIHsKKyAgICAgIC8qIEF0dGVtcHQgdG8gY2xh
aW0gYXQgYSBzZXJpZXMgb2YgYWRkcmVzc2VzIHVudGlsIHN1Y2Nlc3NmdWwgaW4KKyAgICAgICAg
IHRoZSBzYW1lIHdheSB0aGF0IGdydWJfcmVzY3VlX2NtZF9saW51eCBkb2VzLiAgKi8KKyAgICAg
IGZpcnN0X2FkZHIgPSBsaW51eF9hZGRyICsgbGludXhfc2l6ZTsKKyAgICAgIGFkZHIgPSBncnVi
X2xpbnV4X2NsYWltbWFwX2l0ZXJhdGUgKGZpcnN0X2FkZHIsIHNpemUsIDB4MTAwMDAwKTsKKyAg
ICB9CisKICAgaWYgKGFkZHIgPT0gKGdydWJfYWRkcl90KSAtMSkKLSAgICAgZ290byBmYWlsOwor
ICAgIHsKKyAgICAgIGdydWJfZXJyb3IgKEdSVUJfRVJSX09VVF9PRl9NRU1PUlksICJvdXQgb2Yg
bWVtb3J5Iik7CisgICAgICBnb3RvIGZhaWw7CisgICAgfQogCiAgIGdydWJfZHByaW50ZiAoImxv
YWRlciIsICJMb2FkaW5nIGluaXRyZCBhdCAweCV4LCBzaXplIDB4JXhcbiIsIGFkZHIsIHNpemUp
OwogCi0tIAoyLjQzLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
