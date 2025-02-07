Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7901EC0219B
	for <grub-devel@archiver.kernel.org>; Fri,  7 Feb 2025 06:47:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tgI8i-0002HA-B2; Fri, 07 Feb 2025 01:47:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1tgI8f-0002GH-Ow
 for grub-devel@gnu.org; Fri, 07 Feb 2025 01:46:57 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1tgI8e-0006h7-12
 for grub-devel@gnu.org; Fri, 07 Feb 2025 01:46:57 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51718GV4022092;
 Fri, 7 Feb 2025 06:46:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=XJe2hx
 zoBjvQx0QCNeR9mBvdklp8Qey4dlD1dn6x+KM=; b=YXZ15gE/fcGM2wCm78bzCB
 FAhLPnMwOkVMrL3TSTU4Miplb6Ub1ry+ps+Z9/ZBR4pEvU7NUtZkJS5iKUGZc+8G
 Pnhw6w1vLuDYUWznWLDMUE2RQCegmXx73RBazL4SacwNVF02zayucFEsKMJsx7E4
 h74Z8A9wNCEZNMoB0bWvFTYkienu3eBq6yGW6FtTEPCTZaJCRRFxW26UiEl0TkBj
 GVjSncJ7cYoM4EHIfbbVlf2VMfUbUW40lacpoYd9XZJ9S2YP0v+Ybdkaj3BWFp98
 +jSaLe+Ssh2voMxJxdhL7Zus6JJ87c1VUpM3ZxCtfRhqmBQ53jHscfnJsT3dvWFw
 ==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 44n889976a-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 07 Feb 2025 06:46:51 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5172ILgj016276;
 Fri, 7 Feb 2025 06:46:50 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 44hwxstgh1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 07 Feb 2025 06:46:50 +0000
Received: from smtpav05.wdc07v.mail.ibm.com (smtpav05.wdc07v.mail.ibm.com
 [10.39.53.232])
 by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5176knu832375434
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 7 Feb 2025 06:46:49 GMT
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 258D35805F;
 Fri,  7 Feb 2025 06:46:49 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 4BC5158059;
 Fri,  7 Feb 2025 06:46:48 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav05.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Fri,  7 Feb 2025 06:46:48 +0000 (GMT)
MIME-Version: 1.0
Date: Fri, 07 Feb 2025 12:16:47 +0530
From: Avnish Chouhan <avnish@linux.ibm.com>
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, stefanb@linux.ibm.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com, daniel.kiper@oracle.com
Subject: Re: [PATCH v1 18/21] ieee1275: set use_static_keys flag
In-Reply-To: <20241218145647.1390837-19-sudhakar@linux.ibm.com>
References: <20241218145647.1390837-1-sudhakar@linux.ibm.com>
 <20241218145647.1390837-19-sudhakar@linux.ibm.com>
Message-ID: <bb852856f987fd51f44b945e3f443cd1@linux.ibm.com>
X-Sender: avnish@linux.ibm.com
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: zshglOGzmRgbeRV5bYGlCc6MpNNwhgWj
X-Proofpoint-ORIG-GUID: zshglOGzmRgbeRV5bYGlCc6MpNNwhgWj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-07_03,2025-02-07_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501
 lowpriorityscore=0 adultscore=0 bulkscore=0 malwarescore=0 spamscore=0
 mlxscore=0 mlxlogscore=999 clxscore=1015 suspectscore=0 phishscore=0
 impostorscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2501170000 definitions=main-2502070049
Received-SPF: pass client-ip=148.163.156.1; envelope-from=avnish@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

ClJldmlld2VkLWJ5OsKgQXZuaXNowqBDaG91aGFuwqA8YXZuaXNoQGxpbnV4LmlibS5jb20+CgpP
biAyMDI0LTEyLTE4IDIwOjI2LCBTdWRoYWthciBLdXBwdXNhbXkgd3JvdGU6Cj4gaWYgc2VjdXJl
IGJvb3QgZW5hYmxlZCB3aXRoIFBLUywgaXQgc2V0IHRoZSB1c2Vfc3RhdGljX2tleXMgZmxhZwo+
IHdoZW4gREIgdmFyaWFibGUgaXMgbm90IHByZXNlbnQgaW4gUEtTIHN0b3JhZ2UgYW5kIHRoZSBh
cHBlbmRlZHNpZyAKPiAobW9kdWxlKQo+IHdvdWxkIHVzZSBpdCBsYXRlciB0byBleHRyYWN0IHRo
ZSBkZWZhdWx0IERCIGtleSdzIGZyb20gRUxGIE5vdGUgYW5kCj4gc3RvcmUgaXQgaW4gdHJ1c3Rl
ZGxpc3QuCj4gCj4gU2lnbmVkLW9mZi1ieTogU3VkaGFrYXIgS3VwcHVzYW15IDxzdWRoYWthckBs
aW51eC5pYm0uY29tPgo+IC0tLQo+ICBncnViLWNvcmUva2Vybi9pZWVlMTI3NS9wbGF0Zm9ybV9r
ZXlzdG9yZS5jIHwgMTUgKysrKysrKysrKysrKystCj4gIGluY2x1ZGUvZ3J1Yi9wbGF0Zm9ybV9r
ZXlzdG9yZS5oICAgICAgICAgICAgfCAxMiArKysrKysrLS0tLS0KPiAgMiBmaWxlcyBjaGFuZ2Vk
LCAyMSBpbnNlcnRpb25zKCspLCA2IGRlbGV0aW9ucygtKQo+IAo+IGRpZmYgLS1naXQgYS9ncnVi
LWNvcmUva2Vybi9pZWVlMTI3NS9wbGF0Zm9ybV9rZXlzdG9yZS5jCj4gYi9ncnViLWNvcmUva2Vy
bi9pZWVlMTI3NS9wbGF0Zm9ybV9rZXlzdG9yZS5jCj4gaW5kZXggMWM1NjRkNWRhLi5kZGMxMWFm
ZDkgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvcGxhdGZvcm1fa2V5c3Rv
cmUuYwo+ICsrKyBiL2dydWItY29yZS9rZXJuL2llZWUxMjc1L3BsYXRmb3JtX2tleXN0b3JlLmMK
PiBAQCAtMzQsNyArMzQsMTEgQEAKPiAgLyogUGxhdGZvcm0gS2V5c3RvcmUgKi8KPiAgc3RhdGlj
IGdydWJfc2l6ZV90IHBrc19tYXhfb2JqZWN0X3NpemU7Cj4gIGdydWJfdWludDhfdCBncnViX3Vz
ZV9wbGF0Zm9ybV9rZXlzdG9yZSA9IDA7Cj4gLWdydWJfcGtzX3QgZ3J1Yl9wbGF0Zm9ybV9rZXlz
dG9yZSA9IHsgLmRiID0gTlVMTCwgLmRieCA9IE5VTEwsCj4gLmRiX2VudHJpZXMgPSAwLCAuZGJ4
X2VudHJpZXMgPSAwIH07Cj4gK2dydWJfcGtzX3QgZ3J1Yl9wbGF0Zm9ybV9rZXlzdG9yZSA9IHsg
LmRiID0gTlVMTCwKPiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAuZGJ4
ID0gTlVMTCwKPiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAuZGJfZW50
cmllcyA9IDAsCj4gKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgLmRieF9l
bnRyaWVzID0gMCwKPiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAudXNl
X3N0YXRpY19rZXlzID0gMCB9Owo+IAo+ICAvKiBjb252ZXJ0cyB0aGUgZXNsIGRhdGEgaW50byB0
aGUgRVNMICovCj4gIHN0YXRpYyBncnViX2VzbF90ICoKPiBAQCAtMzE2LDYgKzMyMCwxNSBAQCBn
cnViX3BsYXRmb3JtX2tleXN0b3JlX2luaXQgKHZvaWQpCj4gICAgICAgIC8qIERCICovCj4gICAg
ICAgIHJjID0gZ3J1Yl9yZWFkX3NlY3VyZV9ib290X3ZhcmlhYmxlcyAoMCwgREIsIAo+ICZncnVi
X3BsYXRmb3JtX2tleXN0b3JlLmRiLAo+IAo+ICZncnViX3BsYXRmb3JtX2tleXN0b3JlLmRiX2Vu
dHJpZXMpOwo+ICsgICAgICBpZiAocmMgPT0gUEtTX09CSkVDVF9OT1RfRk9VTkQpCj4gKyAgICAg
ICAgewo+ICsgICAgICAgICAgcmMgPSBHUlVCX0VSUl9OT05FOwo+ICsgICAgICAgICAgLyoKPiAr
ICAgICAgICAgICAqIERCIHZhcmlhYmxlIHdvbid0IGJlIGF2YWlsYWJsZSBieSBkZWZhdWx0IGlu
IFBLUy4KPiArICAgICAgICAgICAqIFNvLCBpdCB3aWxsIGxvYWRzIHRoZSBEZWZhdWx0IEtleXMg
ZnJvbSBFTEYgTm90ZSAqLwo+ICsgICAgICAgICAgZ3J1Yl9wbGF0Zm9ybV9rZXlzdG9yZS51c2Vf
c3RhdGljX2tleXMgPSAxOwo+ICsgICAgICAgIH0KPiArCj4gICAgICAgIGlmIChyYyA9PSBHUlVC
X0VSUl9OT05FKQo+ICAgICAgICAgIHsKPiAgICAgICAgICAgIC8qIERCWCAqLwo+IGRpZmYgLS1n
aXQgYS9pbmNsdWRlL2dydWIvcGxhdGZvcm1fa2V5c3RvcmUuaCAKPiBiL2luY2x1ZGUvZ3J1Yi9w
bGF0Zm9ybV9rZXlzdG9yZS5oCj4gaW5kZXggN2E3Mzc4OTI2Li5iMzMzZGI3ZmQgMTAwNjQ0Cj4g
LS0tIGEvaW5jbHVkZS9ncnViL3BsYXRmb3JtX2tleXN0b3JlLmgKPiArKysgYi9pbmNsdWRlL2dy
dWIvcGxhdGZvcm1fa2V5c3RvcmUuaAo+IEBAIC00OSw2ICs0OSw3IEBACj4gICNkZWZpbmUgR1JV
Ql9VVUlEX1NJWkUgMTYKPiAgI2RlZmluZSBHUlVCX01BWF9IQVNIX1NJWkUgNjQKPiAKPiArdHlw
ZWRlZiBncnViX3VpbnQ4X3QgZ3J1Yl9ib29sX3Q7Cj4gIHR5cGVkZWYgc3RydWN0IGdydWJfdXVp
ZCBncnViX3V1aWRfdDsKPiAgdHlwZWRlZiBzdHJ1Y3QgZ3J1Yl9lc2QgZ3J1Yl9lc2RfdDsKPiAg
dHlwZWRlZiBzdHJ1Y3QgZ3J1Yl9lc2wgZ3J1Yl9lc2xfdDsKPiBAQCAtMjA3LDEwICsyMDgsMTEg
QEAgc3RydWN0IGdydWJfcGtzX3NkCj4gIC8qIFRoZSBzdHJ1Y3R1cmUgb2YgYSBQS1MuKi8KPiAg
c3RydWN0IGdydWJfcGtzCj4gIHsKPiAtICBncnViX3Brc19zZF90ICpkYjsgICAgICAgIC8qIHNp
Z25hdHVyZSBkYXRhYmFzZSAqLwo+IC0gIGdydWJfcGtzX3NkX3QgKmRieDsgICAgICAgLyogZm9y
YmlkZGVuIHNpZ25hdHVyZSBkYXRhYmFzZSAqLwo+IC0gIGdydWJfc2l6ZV90IGRiX2VudHJpZXM7
ICAgLyogc2l6ZSBvZiBzaWduYXR1cmUgZGF0YWJhc2UgKi8KPiAtICBncnViX3NpemVfdCBkYnhf
ZW50cmllczsgIC8qIHNpemUgb2YgZm9yYmlkZGVuIHNpZ25hdHVyZSBkYXRhYmFzZSAqLwo+ICsg
IGdydWJfcGtzX3NkX3QgKmRiOyAgICAgICAgICAvKiBzaWduYXR1cmUgZGF0YWJhc2UgKi8KPiAr
ICBncnViX3Brc19zZF90ICpkYng7ICAgICAgICAgLyogZm9yYmlkZGVuIHNpZ25hdHVyZSBkYXRh
YmFzZSAqLwo+ICsgIGdydWJfc2l6ZV90IGRiX2VudHJpZXM7ICAgICAvKiBzaXplIG9mIHNpZ25h
dHVyZSBkYXRhYmFzZSAqLwo+ICsgIGdydWJfc2l6ZV90IGRieF9lbnRyaWVzOyAgICAvKiBzaXpl
IG9mIGZvcmJpZGRlbiBzaWduYXR1cmUgZGF0YWJhc2UgCj4gKi8KPiArICBncnViX2Jvb2xfdCB1
c2Vfc3RhdGljX2tleXM7LyogZmxhZyB0byBpbmRpY2F0ZSB1c2Ugb2Ygc3RhdGljIGtleXMgCj4g
Ki8KPiAgfSBHUlVCX1BBQ0tFRDsKPiAKPiAgI2lmZGVmIF9fcG93ZXJwY19fCj4gQEAgLTIyNSw3
ICsyMjcsNyBAQCBleHRlcm4gZ3J1Yl9wa3NfdCAKPiBFWFBPUlRfVkFSKGdydWJfcGxhdGZvcm1f
a2V5c3RvcmUpOwo+ICAjZWxzZQo+IAo+ICAjZGVmaW5lIGdydWJfdXNlX3BsYXRmb3JtX2tleXN0
b3JlCTAKPiAtZ3J1Yl9wa3NfdCBncnViX3BsYXRmb3JtX2tleXN0b3JlID0ge05VTEwsIE5VTEws
IDAsIDB9Owo+ICtncnViX3Brc190IGdydWJfcGxhdGZvcm1fa2V5c3RvcmUgPSB7TlVMTCwgTlVM
TCwgMCwgMCwgMH07Cj4gIHZvaWQgZ3J1Yl9yZWxlYXNlX3BsYXRmb3JtX2tleXN0b3JlICh2b2lk
KTsKPiAKPiAgI2VuZGlmCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
