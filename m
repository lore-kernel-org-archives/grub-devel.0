Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B533DC54FB9
	for <grub-devel@archiver.kernel.org>; Wed, 15 Nov 2023 16:01:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r3IJ8-0004iK-NV; Wed, 15 Nov 2023 11:00:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r3IJ5-0004fV-1y
 for grub-devel@gnu.org; Wed, 15 Nov 2023 10:59:59 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r3IJ3-00061Q-Fz
 for grub-devel@gnu.org; Wed, 15 Nov 2023 10:59:58 -0500
Received: from pps.filterd (m0353722.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AFFTgbU015642; Wed, 15 Nov 2023 15:59:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : in-reply-to : references : mime-version :
 content-transfer-encoding; s=pp1;
 bh=Nxk4MPpR7xUFGKfal3Ndzwmjb+guovOt6ZMKmfRBEsE=;
 b=chKtGPy9SW5E+p+jlfxJICacwFLcvNYH52lbV8vsifkOISV3F52equs9WIhgl6luUMta
 7APgkBCFEFG/XLMm4lFTuIfOYtb3YDrSRceD19l7vlDK+EBqZJqwnnPHpYx6hre0tjGL
 8HIBeDHeydbx5J1XFcvRf5dKbTfFfUBH0ytE/l9t5tpCzKtUcoaoG0Q0dYoRAwUSZ3fY
 qfHE7AmZjZeOdbupylSAQeoKk8Nel80KwHciiPtII2SvKjueKdOlB8NCwbvMPiyd2Nau
 wEXHiOBvyN1sbPClAnfIy3SBgjoKInZTRqtnR/rqICbWSyofCxbgiNbXSHhyXx6BWGZi 5w== 
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3ucyh83dvr-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 15 Nov 2023 15:59:52 +0000
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AFDmvpH020506; Wed, 15 Nov 2023 15:59:52 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3uamxng8su-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 15 Nov 2023 15:59:52 +0000
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com
 [10.241.53.104])
 by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3AFFxnWa51708366
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 15 Nov 2023 15:59:49 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 26D4558052;
 Wed, 15 Nov 2023 15:59:49 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 81FD858065;
 Wed, 15 Nov 2023 15:59:48 +0000 (GMT)
Received: from sbct-2.pok.ibm.com?044watson.ibm.com (unknown [9.47.158.152])
 by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 15 Nov 2023 15:59:48 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, hbathini@linux.ibm.com, pavrampu@in.ibm.com,
 mpe@ellerman.id.au, cpscherr@us.ibm.com, mahesh@linux.ibm.com,
 sourabhjain@linux.ibm.com, avnish.chouhan@ibm.com,
 Stefan Berger <stefanb@linux.ibm.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v5 07/10] loader/powerpc/ieee1275: Use new allocation function
 for kernel and initrd
Date: Wed, 15 Nov 2023 10:59:38 -0500
Message-ID: <20231115155941.638232-8-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.41.0
In-Reply-To: <20231115155941.638232-1-stefanb@linux.ibm.com>
References: <20231115155941.638232-1-stefanb@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: nKCXXpo4LOU4ODdPi7MtyIYZdhSoghIu
X-Proofpoint-ORIG-GUID: nKCXXpo4LOU4ODdPi7MtyIYZdhSoghIu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-15_14,2023-11-15_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 mlxscore=0 spamscore=0
 impostorscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 adultscore=0 bulkscore=0 suspectscore=0 lowpriorityscore=0 mlxlogscore=999
 clxscore=1015 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2311060000 definitions=main-2311150121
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
ZW1vcnkgY291bGQgYmUgYWxsb2NhdGVkLgoKU2lnbmVkLW9mZi1ieTogU3RlZmFuIEJlcmdlciA8
c3RlZmFuYkBsaW51eC5pYm0uY29tPgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwu
a2lwZXJAb3JhY2xlLmNvbT4KQ2M6IEhhcmkgQmF0aGluaSA8aGJhdGhpbmlAbGludXguaWJtLmNv
bT4KQ2M6IFBhdml0aHJhIFByYWthc2ggPHBhdnJhbXB1QGluLmlibS5jb20+CkNjOiBNaWNoYWVs
IEVsbGVybWFuIDxtcGVAZWxsZXJtYW4uaWQuYXU+CkNjOiBDYXJvbHluIFNjaGVycmVyIDxjcHNj
aGVyckB1cy5pYm0uY29tPgpDYzogTWFoZXNoIFNhbGdhb25rYXIgPG1haGVzaEBsaW51eC5pYm0u
Y29tPgpDYzogU291cmFiaCBKYWluIDxzb3VyYWJoamFpbkBsaW51eC5pYm0uY29tPgotLS0KIGdy
dWItY29yZS9sb2FkZXIvcG93ZXJwYy9pZWVlMTI3NS9saW51eC5jIHwgNTAgKysrKysrKysrKysr
KysrKysrKy0tLS0KIDEgZmlsZSBjaGFuZ2VkLCA0MiBpbnNlcnRpb25zKCspLCA4IGRlbGV0aW9u
cygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9sb2FkZXIvcG93ZXJwYy9pZWVlMTI3NS9saW51
eC5jIGIvZ3J1Yi1jb3JlL2xvYWRlci9wb3dlcnBjL2llZWUxMjc1L2xpbnV4LmMKaW5kZXggZTZk
MDcxNTA4Li5iZWFjN2ExZTAgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9sb2FkZXIvcG93ZXJwYy9p
ZWVlMTI3NS9saW51eC5jCisrKyBiL2dydWItY29yZS9sb2FkZXIvcG93ZXJwYy9pZWVlMTI3NS9s
aW51eC5jCkBAIC0zMCw2ICszMCw3IEBACiAjaW5jbHVkZSA8Z3J1Yi9saWIvY21kbGluZS5oPgog
I2luY2x1ZGUgPGdydWIvY2FjaGUuaD4KICNpbmNsdWRlIDxncnViL2xpbnV4Lmg+CisjaW5jbHVk
ZSA8Z3J1Yi9wb3dlcnBjL2llZWUxMjc1L2FsbG9jLmg+CiAKIEdSVUJfTU9EX0xJQ0VOU0UgKCJH
UEx2MysiKTsKIApAQCAtMTE2LDYgKzExNywyMiBAQCBncnViX2xpbnV4X2NsYWltbWFwX2l0ZXJh
dGUgKGdydWJfYWRkcl90IHRhcmdldCwgZ3J1Yl9zaXplX3Qgc2l6ZSwKICAgcmV0dXJuIGN0eC5m
b3VuZF9hZGRyOwogfQogCitzdGF0aWMgZ3J1Yl9hZGRyX3QKK2dydWJfbGludXhfY2xhaW1tYXBf
aXRlcmF0ZV9yZXN0cmljdGVkIChncnViX3NpemVfdCBzaXplLCBncnViX3NpemVfdCBhbGlnbikK
K3sKKyAgc3RydWN0IHJlZ2lvbnNfY2xhaW1fcmVxdWVzdCByY3IgPSB7CisgICAgLmZsYWdzID0g
R1JVQl9NTV9BRERfUkVHSU9OX0NPTlNFQ1VUSVZFLAorICAgIC50b3RhbCA9IHNpemUsCisgICAg
LmluaXRfcmVnaW9uID0gZmFsc2UsCisgICAgLmFkZHIgPSAoZ3J1Yl91aW50NjRfdCkgLTEsCisg
ICAgLmFsaWduID0gYWxpZ24sCisgIH07CisKKyAgZ3J1Yl9tYWNoaW5lX21tYXBfaXRlcmF0ZSAo
Z3J1Yl9yZWdpb25zX2NsYWltLCAmcmNyKTsKKworICByZXR1cm4gcmNyLmFkZHI7Cit9CisKIHN0
YXRpYyBncnViX2Vycl90CiBncnViX2xpbnV4X2Jvb3QgKHZvaWQpCiB7CkBAIC0yMjcsMTAgKzI0
NCwxOCBAQCBncnViX2xpbnV4X2xvYWQ2NCAoZ3J1Yl9lbGZfdCBlbGYsIGNvbnN0IGNoYXIgKmZp
bGVuYW1lKQogICBvZmZzZXQgPSBlbnRyeSAtIGJhc2VfYWRkcjsKICAgLyogTGludXgncyBpbmNv
cnJlY3RseSBjb250YWlucyBhIHZpcnR1YWwgYWRkcmVzcy4gICovCiAKLSAgLyogT24gc29tZSBz
eXN0ZW1zLCBmaXJtd2FyZSBvY2N1cGllcyB0aGUgbWVtb3J5IHdlJ3JlIHRyeWluZyB0byB1c2Uu
Ci0gICAqIEhhcHBpbHksIExpbnV4IGNhbiBiZSBsb2FkZWQgYW55d2hlcmUgKGl0IHJlbG9jYXRl
cyBpdHNlbGYpLiAgSXRlcmF0ZQotICAgKiB1bnRpbCB3ZSBmaW5kIGFuIG9wZW4gYXJlYS4gICov
Ci0gIHNlZ19hZGRyID0gZ3J1Yl9saW51eF9jbGFpbW1hcF9pdGVyYXRlIChiYXNlX2FkZHIgJiB+
RUxGNjRfTE9BRE1BU0ssIGxpbnV4X3NpemUsIGFsaWduKTsKKyAgaWYgKGdydWJfaWVlZTEyNzVf
dGVzdF9mbGFnIChHUlVCX0lFRUUxMjc1X0ZMQUdfUE9XRVJfVk0pIHx8CisgICAgICBncnViX2ll
ZWUxMjc1X3Rlc3RfZmxhZyAoR1JVQl9JRUVFMTI3NV9GTEFHX1BPV0VSX0tWTSkpCisgICAgewor
ICAgICAgc2VnX2FkZHIgPSBncnViX2xpbnV4X2NsYWltbWFwX2l0ZXJhdGVfcmVzdHJpY3RlZCAo
bGludXhfc2l6ZSwgYWxpZ24pOworICAgIH0KKyAgZWxzZQorICAgIHsKKyAgICAgIC8qIE9uIHNv
bWUgc3lzdGVtcywgZmlybXdhcmUgb2NjdXBpZXMgdGhlIG1lbW9yeSB3ZSdyZSB0cnlpbmcgdG8g
dXNlLgorICAgICAgICogSGFwcGlseSwgTGludXggY2FuIGJlIGxvYWRlZCBhbnl3aGVyZSAoaXQg
cmVsb2NhdGVzIGl0c2VsZikuICBJdGVyYXRlCisgICAgICAgKiB1bnRpbCB3ZSBmaW5kIGFuIG9w
ZW4gYXJlYS4gICovCisgICAgICBzZWdfYWRkciA9IGdydWJfbGludXhfY2xhaW1tYXBfaXRlcmF0
ZSAoYmFzZV9hZGRyICYgfkVMRjY0X0xPQURNQVNLLCBsaW51eF9zaXplLCBhbGlnbik7CisgICAg
fQogICBpZiAoc2VnX2FkZHIgPT0gKGdydWJfYWRkcl90KSAtMSkKICAgICByZXR1cm4gZ3J1Yl9l
cnJvciAoR1JVQl9FUlJfT1VUX09GX01FTU9SWSwgImNvdWxkbid0IGNsYWltIG1lbW9yeSIpOwog
CkBAIC0zMzksMTEgKzM2NCwyMCBAQCBncnViX2NtZF9pbml0cmQgKGdydWJfY29tbWFuZF90IGNt
ZCBfX2F0dHJpYnV0ZV9fICgodW51c2VkKSksCiAKICAgc2l6ZSA9IGdydWJfZ2V0X2luaXRyZF9z
aXplICgmaW5pdHJkX2N0eCk7CiAKLSAgZmlyc3RfYWRkciA9IGxpbnV4X2FkZHIgKyBsaW51eF9z
aXplOwogCi0gIC8qIEF0dGVtcHQgdG8gY2xhaW0gYXQgYSBzZXJpZXMgb2YgYWRkcmVzc2VzIHVu
dGlsIHN1Y2Nlc3NmdWwgaW4KLSAgICAgdGhlIHNhbWUgd2F5IHRoYXQgZ3J1Yl9yZXNjdWVfY21k
X2xpbnV4IGRvZXMuICAqLwotICBhZGRyID0gZ3J1Yl9saW51eF9jbGFpbW1hcF9pdGVyYXRlIChm
aXJzdF9hZGRyLCBzaXplLCAweDEwMDAwMCk7CisgIGlmIChncnViX2llZWUxMjc1X3Rlc3RfZmxh
ZyAoR1JVQl9JRUVFMTI3NV9GTEFHX1BPV0VSX1ZNKSB8fAorICAgICAgZ3J1Yl9pZWVlMTI3NV90
ZXN0X2ZsYWcgKEdSVUJfSUVFRTEyNzVfRkxBR19QT1dFUl9LVk0pKQorICAgIHsKKyAgICAgIGFk
ZHIgPSBncnViX2xpbnV4X2NsYWltbWFwX2l0ZXJhdGVfcmVzdHJpY3RlZCAoc2l6ZSwgMHgxMDAw
MDApOworICAgIH0KKyAgZWxzZQorICAgIHsKKyAgICAgIC8qIEF0dGVtcHQgdG8gY2xhaW0gYXQg
YSBzZXJpZXMgb2YgYWRkcmVzc2VzIHVudGlsIHN1Y2Nlc3NmdWwgaW4KKyAgICAgICAgIHRoZSBz
YW1lIHdheSB0aGF0IGdydWJfcmVzY3VlX2NtZF9saW51eCBkb2VzLiAgKi8KKyAgICAgIGZpcnN0
X2FkZHIgPSBsaW51eF9hZGRyICsgbGludXhfc2l6ZTsKKyAgICAgIGFkZHIgPSBncnViX2xpbnV4
X2NsYWltbWFwX2l0ZXJhdGUgKGZpcnN0X2FkZHIsIHNpemUsIDB4MTAwMDAwKTsKKyAgICB9CisK
ICAgaWYgKGFkZHIgPT0gKGdydWJfYWRkcl90KSAtMSkKICAgICAgZ290byBmYWlsOwogCi0tIAoy
LjI1LjEKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
