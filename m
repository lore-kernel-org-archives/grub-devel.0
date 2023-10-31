Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 09E8FC4332F
	for <grub-devel@archiver.kernel.org>; Tue, 31 Oct 2023 17:51:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qxst7-0005AP-Kf; Tue, 31 Oct 2023 13:50:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1qxst6-0005AB-Ce
 for grub-devel@gnu.org; Tue, 31 Oct 2023 13:50:48 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1qxst4-000272-Qw
 for grub-devel@gnu.org; Tue, 31 Oct 2023 13:50:48 -0400
Received: from pps.filterd (m0353724.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 39VGoI6g006159; Tue, 31 Oct 2023 17:50:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : in-reply-to : references : mime-version :
 content-transfer-encoding; s=pp1;
 bh=6RDlOm2azYuNEE52vhtmQ4HJ+XeB6V75HWnNqE8tf+Y=;
 b=SIAgBWJtOkYc+rzoWt6hdjlvtEn97INFQk+TcjDge8m9TO26dJgtV+kdntIwpd12fd7o
 5WBMu8rEMx/UCG49q6LExm4GGKhm3LjC7LcTJG2iIwcBepLExjLGBbdsTZJMLuZycd/Z
 LNRCvtwXc3Z95D+PMWnbS2Hx4f7ML9YQ03uxsHptnrX2c3mQjXxWbDPzw4ZOXP1EDmxG
 P8tpdSNiKY8srWfDzQQt6Ojq60fUtu83Nl+LtH4JgqSdJsZ0e+8poaoZv6jGL7VLGvc0
 +S45d+Rlnmf5j9DwX40GzgTOqUbyJK41LdfTVBckXlxbCUoyFeO+zYdJsv8e8xXo9dOX 8A== 
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3u35exa0q2-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 31 Oct 2023 17:50:43 +0000
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 39VFcWG4007681; Tue, 31 Oct 2023 17:50:42 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3u1dmnjcv7-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 31 Oct 2023 17:50:42 +0000
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com
 [10.241.53.103])
 by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 39VHoeR854067640
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 31 Oct 2023 17:50:40 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id DF40358056;
 Tue, 31 Oct 2023 17:50:39 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 666D858052;
 Tue, 31 Oct 2023 17:50:39 +0000 (GMT)
Received: from sbct-2.pok.ibm.com?044watson.ibm.com (unknown [9.47.158.152])
 by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 31 Oct 2023 17:50:39 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, Stefan Berger <stefanb@linux.ibm.com>,
 Hari Bathini <hbathini@linux.ibm.com>,
 Pavithra Prakash <pavrampu@in.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>,
 Carolyn Scherrer <cpscherr@us.ibm.com>,
 Mahesh Salgaonkar <mahesh@linux.ibm.com>,
 Sourabh Jain <sourabhjain@linux.ibm.com>
Subject: [PATCH 8/9] loader/powerpc/ieee1275: Use new allocation function for
 kernel and initrd
Date: Tue, 31 Oct 2023 13:50:30 -0400
Message-ID: <20231031175031.370824-9-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.41.0
In-Reply-To: <20231031175031.370824-1-stefanb@linux.ibm.com>
References: <20231031175031.370824-1-stefanb@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: i_CfZQmLEy1Z2PTxAI2BtlqZylKOBdCi
X-Proofpoint-GUID: i_CfZQmLEy1Z2PTxAI2BtlqZylKOBdCi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-10-31_04,2023-10-31_03,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0
 suspectscore=0 mlxscore=0 spamscore=0 phishscore=0 malwarescore=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015
 mlxlogscore=999 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2310240000 definitions=main-2310310142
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
Y3Rpb24gdGhhdCBob25vcnMKcmVzdHJpY3Rpb25zIG9uIHdoaWNoIG1lbW9yeSBncnViIGNhbiBh
Y3R1YWxseSB1c2UuIEluIHRoZSByZXF1ZXN0CnN0cnVjdHVyZSBpbmRpY2F0ZSB0aGUgcmVxdWVz
dCBmb3IgYSBzaW5nbGUgbWVtb3J5IGJsb2NrIGFsb25nIHdpdGgKYWRkcmVzcyBhbGlnbm1lbnQg
cmVzdHJpY3Rpb25zLiBSZXF1ZXN0IGRpcmVjdCB1c2FnZSBvZiB0aGUgbWVtb3J5IGJsb2NrCmJ5
IHNldHRpbmcgaW5pdF9yZWdpb24gdG8gZmFsc2UgKHByZXZlbnQgaXQgZnJvbSBiZWluZyBhZGRl
ZCB0byBncnViJ3MKaGVhcCkuIEluaXRpYWxpemUgdGhlIGZvdW5kIGFkZHIgdG8gJy0xJywgc28g
dGhhdCAnLTEnIHdpbGwgYmUgcmV0dXJuZWQKdG8gdGhlIGxvYWRlciBpbiBjYXNlIG5vIG1lbW9y
eSBjb3VsZCBiZSBhbGxvY2F0ZWQuCgpTaWduZWQtb2ZmLWJ5OiBzdGVmYW4gQmVyZ2VyIDxzdGVm
YW5iQGxpbnV4LmlibS5jb20+CkNjOiBIYXJpIEJhdGhpbmkgPGhiYXRoaW5pQGxpbnV4LmlibS5j
b20+CkNjOiBQYXZpdGhyYSBQcmFrYXNoIDxwYXZyYW1wdUBpbi5pYm0uY29tPgpDYzogTWljaGFl
bCBFbGxlcm1hbiA8bXBlQGVsbGVybWFuLmlkLmF1PgpDYzogQ2Fyb2x5biBTY2hlcnJlciA8Y3Bz
Y2hlcnJAdXMuaWJtLmNvbT4KQ2M6IE1haGVzaCBTYWxnYW9ua2FyIDxtYWhlc2hAbGludXguaWJt
LmNvbT4KQ2M6IFNvdXJhYmggSmFpbiA8c291cmFiaGphaW5AbGludXguaWJtLmNvbT4KLS0tCiBn
cnViLWNvcmUvbG9hZGVyL3Bvd2VycGMvaWVlZTEyNzUvbGludXguYyB8IDUwICsrKysrKysrKysr
KysrKysrKystLS0tCiAxIGZpbGUgY2hhbmdlZCwgNDIgaW5zZXJ0aW9ucygrKSwgOCBkZWxldGlv
bnMoLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvbG9hZGVyL3Bvd2VycGMvaWVlZTEyNzUvbGlu
dXguYyBiL2dydWItY29yZS9sb2FkZXIvcG93ZXJwYy9pZWVlMTI3NS9saW51eC5jCmluZGV4IGU2
ZDA3MTUwOC4uYmMyOTMxMDRjIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbG9hZGVyL3Bvd2VycGMv
aWVlZTEyNzUvbGludXguYworKysgYi9ncnViLWNvcmUvbG9hZGVyL3Bvd2VycGMvaWVlZTEyNzUv
bGludXguYwpAQCAtMzAsNiArMzAsNyBAQAogI2luY2x1ZGUgPGdydWIvbGliL2NtZGxpbmUuaD4K
ICNpbmNsdWRlIDxncnViL2NhY2hlLmg+CiAjaW5jbHVkZSA8Z3J1Yi9saW51eC5oPgorI2luY2x1
ZGUgPGdydWIvcG93ZXJwYy9pZWVlMTI3NS9hbGxvYy5oPgogCiBHUlVCX01PRF9MSUNFTlNFICgi
R1BMdjMrIik7CiAKQEAgLTExNiw2ICsxMTcsMjIgQEAgZ3J1Yl9saW51eF9jbGFpbW1hcF9pdGVy
YXRlIChncnViX2FkZHJfdCB0YXJnZXQsIGdydWJfc2l6ZV90IHNpemUsCiAgIHJldHVybiBjdHgu
Zm91bmRfYWRkcjsKIH0KIAorc3RhdGljIGdydWJfYWRkcl90CitncnViX2xpbnV4X2NsYWltbWFw
X2l0ZXJhdGVfcmVzdHJpY3RlZCAoZ3J1Yl9zaXplX3Qgc2l6ZSwgZ3J1Yl9zaXplX3QgYWxpZ24p
Cit7CisgIHN0cnVjdCByZWdpb25zX2NsYWltX3JlcXVlc3QgcmNyID0geworICAgIC5mbGFncyA9
IEdSVUJfTU1fQUREX1JFR0lPTl9DT05TRUNVVElWRSwKKyAgICAudG90YWwgPSBzaXplLAorICAg
IC5pbml0X3JlZ2lvbiA9IGZhbHNlLAorICAgIC5hZGRyID0gKGdydWJfdWludDY0X3QpIC0xLAor
ICAgIC5hbGlnbiA9IGFsaWduLAorICB9OworCisgIGdydWJfbWFjaGluZV9tbWFwX2l0ZXJhdGUg
KGFsbG9jX21lbV9yZXN0cmljdGVkLCAmcmNyKTsKKworICByZXR1cm4gcmNyLmFkZHI7Cit9CisK
IHN0YXRpYyBncnViX2Vycl90CiBncnViX2xpbnV4X2Jvb3QgKHZvaWQpCiB7CkBAIC0yMjcsMTAg
KzI0NCwxOCBAQCBncnViX2xpbnV4X2xvYWQ2NCAoZ3J1Yl9lbGZfdCBlbGYsIGNvbnN0IGNoYXIg
KmZpbGVuYW1lKQogICBvZmZzZXQgPSBlbnRyeSAtIGJhc2VfYWRkcjsKICAgLyogTGludXgncyBp
bmNvcnJlY3RseSBjb250YWlucyBhIHZpcnR1YWwgYWRkcmVzcy4gICovCiAKLSAgLyogT24gc29t
ZSBzeXN0ZW1zLCBmaXJtd2FyZSBvY2N1cGllcyB0aGUgbWVtb3J5IHdlJ3JlIHRyeWluZyB0byB1
c2UuCi0gICAqIEhhcHBpbHksIExpbnV4IGNhbiBiZSBsb2FkZWQgYW55d2hlcmUgKGl0IHJlbG9j
YXRlcyBpdHNlbGYpLiAgSXRlcmF0ZQotICAgKiB1bnRpbCB3ZSBmaW5kIGFuIG9wZW4gYXJlYS4g
ICovCi0gIHNlZ19hZGRyID0gZ3J1Yl9saW51eF9jbGFpbW1hcF9pdGVyYXRlIChiYXNlX2FkZHIg
JiB+RUxGNjRfTE9BRE1BU0ssIGxpbnV4X3NpemUsIGFsaWduKTsKKyAgaWYgKGdydWJfaWVlZTEy
NzVfdGVzdF9mbGFnIChHUlVCX0lFRUUxMjc1X0ZMQUdfUE9XRVJfVk0pIHx8CisgICAgICBncnVi
X2llZWUxMjc1X3Rlc3RfZmxhZyAoR1JVQl9JRUVFMTI3NV9GTEFHX1BPV0VSX0tWTSkpCisgICAg
eworICAgICAgc2VnX2FkZHIgPSBncnViX2xpbnV4X2NsYWltbWFwX2l0ZXJhdGVfcmVzdHJpY3Rl
ZCAobGludXhfc2l6ZSwgYWxpZ24pOworICAgIH0KKyAgZWxzZQorICAgIHsKKyAgICAgIC8qIE9u
IHNvbWUgc3lzdGVtcywgZmlybXdhcmUgb2NjdXBpZXMgdGhlIG1lbW9yeSB3ZSdyZSB0cnlpbmcg
dG8gdXNlLgorICAgICAgICogSGFwcGlseSwgTGludXggY2FuIGJlIGxvYWRlZCBhbnl3aGVyZSAo
aXQgcmVsb2NhdGVzIGl0c2VsZikuICBJdGVyYXRlCisgICAgICAgKiB1bnRpbCB3ZSBmaW5kIGFu
IG9wZW4gYXJlYS4gICovCisgICAgICBzZWdfYWRkciA9IGdydWJfbGludXhfY2xhaW1tYXBfaXRl
cmF0ZSAoYmFzZV9hZGRyICYgfkVMRjY0X0xPQURNQVNLLCBsaW51eF9zaXplLCBhbGlnbik7Cisg
ICAgfQogICBpZiAoc2VnX2FkZHIgPT0gKGdydWJfYWRkcl90KSAtMSkKICAgICByZXR1cm4gZ3J1
Yl9lcnJvciAoR1JVQl9FUlJfT1VUX09GX01FTU9SWSwgImNvdWxkbid0IGNsYWltIG1lbW9yeSIp
OwogCkBAIC0zMzksMTEgKzM2NCwyMCBAQCBncnViX2NtZF9pbml0cmQgKGdydWJfY29tbWFuZF90
IGNtZCBfX2F0dHJpYnV0ZV9fICgodW51c2VkKSksCiAKICAgc2l6ZSA9IGdydWJfZ2V0X2luaXRy
ZF9zaXplICgmaW5pdHJkX2N0eCk7CiAKLSAgZmlyc3RfYWRkciA9IGxpbnV4X2FkZHIgKyBsaW51
eF9zaXplOwogCi0gIC8qIEF0dGVtcHQgdG8gY2xhaW0gYXQgYSBzZXJpZXMgb2YgYWRkcmVzc2Vz
IHVudGlsIHN1Y2Nlc3NmdWwgaW4KLSAgICAgdGhlIHNhbWUgd2F5IHRoYXQgZ3J1Yl9yZXNjdWVf
Y21kX2xpbnV4IGRvZXMuICAqLwotICBhZGRyID0gZ3J1Yl9saW51eF9jbGFpbW1hcF9pdGVyYXRl
IChmaXJzdF9hZGRyLCBzaXplLCAweDEwMDAwMCk7CisgIGlmIChncnViX2llZWUxMjc1X3Rlc3Rf
ZmxhZyAoR1JVQl9JRUVFMTI3NV9GTEFHX1BPV0VSX1ZNKSB8fAorICAgICAgZ3J1Yl9pZWVlMTI3
NV90ZXN0X2ZsYWcgKEdSVUJfSUVFRTEyNzVfRkxBR19QT1dFUl9LVk0pKQorICAgIHsKKyAgICAg
IGFkZHIgPSBncnViX2xpbnV4X2NsYWltbWFwX2l0ZXJhdGVfcmVzdHJpY3RlZCAoc2l6ZSwgMHgx
MDAwMDApOworICAgIH0KKyAgZWxzZQorICAgIHsKKyAgICAgIC8qIEF0dGVtcHQgdG8gY2xhaW0g
YXQgYSBzZXJpZXMgb2YgYWRkcmVzc2VzIHVudGlsIHN1Y2Nlc3NmdWwgaW4KKyAgICAgICAgIHRo
ZSBzYW1lIHdheSB0aGF0IGdydWJfcmVzY3VlX2NtZF9saW51eCBkb2VzLiAgKi8KKyAgICAgIGZp
cnN0X2FkZHIgPSBsaW51eF9hZGRyICsgbGludXhfc2l6ZTsKKyAgICAgIGFkZHIgPSBncnViX2xp
bnV4X2NsYWltbWFwX2l0ZXJhdGUgKGZpcnN0X2FkZHIsIHNpemUsIDB4MTAwMDAwKTsKKyAgICB9
CisKICAgaWYgKGFkZHIgPT0gKGdydWJfYWRkcl90KSAtMSkKICAgICAgZ290byBmYWlsOwogCi0t
IAoyLjI1LjEKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
