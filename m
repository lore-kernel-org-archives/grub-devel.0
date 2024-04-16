Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1B766C4345F
	for <grub-devel@archiver.kernel.org>; Tue, 16 Apr 2024 19:57:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rwow1-00027X-91; Tue, 16 Apr 2024 15:57:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1rwovl-0001y8-2Y
 for grub-devel@gnu.org; Tue, 16 Apr 2024 15:57:25 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1rwovj-0006RS-5j
 for grub-devel@gnu.org; Tue, 16 Apr 2024 15:57:24 -0400
Received: from pps.filterd (m0353722.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 43GJM74j011622; Tue, 16 Apr 2024 19:57:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : in-reply-to : references : mime-version :
 content-transfer-encoding; s=pp1;
 bh=gP+KD96nALRWkwHSFhXWTAm1x22CQ0H3LhNijXg/0f8=;
 b=US2g8kpvs9GFGVKRdJkzoMRDgIaJV+F4GWj8Uip8xi4jJI/0SjwKoYzJ7ka5l8v5UnM8
 F8Swgc43djVmqeoeL3Ph5O5zk6P+IgtLGk/FPsZBJ6ZV0Yo6/nzgxKtMrtMxlTKXlUb6
 tmGzGMG6ulSaBZH/lxUpcj2WHpMearKkF0ZVWRbr+qzpdkBhSIuDbJ+xrHUm4pxn2jrk
 Wk8p5s7hWso1i7LSazhAZ9wS1OgQjxLhY29/pXsfs1RcPYgTlDYWESRY1AI9srxPEo7U
 vj8EVfvjL8TfEEh3X+11ynzY7+99PTEj6x5cnSUKZdd/6Lc2TG4GptaBLptc+F8ehqmA +A== 
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3xhydtr2d5-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 16 Apr 2024 19:57:19 +0000
Received: from m0353722.ppops.net (m0353722.ppops.net [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 43GJufxE029915;
 Tue, 16 Apr 2024 19:57:19 GMT
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3xhydtr2d0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 16 Apr 2024 19:57:19 +0000
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 43GJXUvE021347; Tue, 16 Apr 2024 19:57:18 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 3xg6kkfthg-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 16 Apr 2024 19:57:18 +0000
Received: from smtpav04.fra02v.mail.ibm.com (smtpav04.fra02v.mail.ibm.com
 [10.20.54.103])
 by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 43GJvEsY55116126
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 16 Apr 2024 19:57:16 GMT
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 8690620043;
 Tue, 16 Apr 2024 19:57:14 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 8FA7120040;
 Tue, 16 Apr 2024 19:57:12 +0000 (GMT)
Received: from sudhakarkuppusamy-laptop.ibmuc.com (unknown [9.43.106.107])
 by smtpav04.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 16 Apr 2024 19:57:12 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Subject: [PATCH v0 1/2] mkimage: create new ELF Note for SBAT
Date: Wed, 17 Apr 2024 01:27:03 +0530
Message-Id: <20240416195704.3963889-2-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.39.3
In-Reply-To: <20240416195704.3963889-1-sudhakar@linux.ibm.com>
References: <20240416195704.3963889-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: q82o7gibPd72Dgbhebfh36y9CWOYyiZt
X-Proofpoint-ORIG-GUID: UAyd2MJfbCilMozhN-2AKbnLqYWtiB42
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.1011,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2024-04-16_17,2024-04-16_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0
 phishscore=0 mlxlogscore=999 adultscore=0 mlxscore=0 clxscore=1015
 impostorscore=0 spamscore=0 bulkscore=0 priorityscore=1501 malwarescore=0
 suspectscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2404010000 definitions=main-2404160126
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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

d2UgYWRkIGEgbmV3IEVMRiBub3RlIGZvciBTQkFUIHdoaWNoIHN0b3JlIHRoZSBTQkFUIGRhdGEu
ClRoZSBuYW1lIGZpZWxkIG9mIHNoYWxsIGJlIHRoZSBzdHJpbmcgIlNlY3VyZS1Cb290LUFkdmFu
Y2VkLVRhcmdldGluZyIsIHplcm8tcGFkZGVkCnRvIDQgYnl0ZSBhbGlnbm1lbnQuIFRoZSB0eXBl
IGZpZWxkIHNoYWxsIGJlIDB4NDE1MzY5NjcgKHRoZSBBU0NJSSB2YWx1ZXMKZm9yIHRoZSBzdHJp
bmcgInNiYXQiKS4KClNpZ25lZC1vZmYtYnk6IFN1ZGhha2FyIEt1cHB1c2FteSA8c3VkaGFrYXJA
bGludXguaWJtLmNvbT4KQ28tYXV0aG9yZWQtYnk6IERhbmllbCBBeHRlbnMgPGRqYUBheHRlbnMu
bmV0PgotLS0KIGluY2x1ZGUvZ3J1Yi91dGlsL21raW1hZ2UuaCB8ICA0ICstLQogdXRpbC9ncnVi
LW1raW1hZ2V4eC5jICAgICAgIHwgNjEgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
Ky0tLQogMiBmaWxlcyBjaGFuZ2VkLCA1OCBpbnNlcnRpb25zKCspLCA3IGRlbGV0aW9ucygtKQoK
ZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi91dGlsL21raW1hZ2UuaCBiL2luY2x1ZGUvZ3J1Yi91
dGlsL21raW1hZ2UuaAppbmRleCA2ZjFkYTg5YjkuLjg4MWUzMDMxZiAxMDA2NDQKLS0tIGEvaW5j
bHVkZS9ncnViL3V0aWwvbWtpbWFnZS5oCisrKyBiL2luY2x1ZGUvZ3J1Yi91dGlsL21raW1hZ2Uu
aApAQCAtNTEsMTIgKzUxLDEyIEBAIGdydWJfbWtpbWFnZV9sb2FkX2ltYWdlNjQgKGNvbnN0IGNo
YXIgKmtlcm5lbF9wYXRoLAogCQkJICAgY29uc3Qgc3RydWN0IGdydWJfaW5zdGFsbF9pbWFnZV90
YXJnZXRfZGVzYyAqaW1hZ2VfdGFyZ2V0KTsKIHZvaWQKIGdydWJfbWtpbWFnZV9nZW5lcmF0ZV9l
bGYzMiAoY29uc3Qgc3RydWN0IGdydWJfaW5zdGFsbF9pbWFnZV90YXJnZXRfZGVzYyAqaW1hZ2Vf
dGFyZ2V0LAotCQkJICAgICBpbnQgbm90ZSwgc2l6ZV90IGFwcHNpZ19zaXplLCBjaGFyICoqY29y
ZV9pbWcsIHNpemVfdCAqY29yZV9zaXplLAorCQkJICAgICBpbnQgbm90ZSwgc2l6ZV90IGFwcHNp
Z19zaXplLCBjaGFyICpzYmF0LCBjaGFyICoqY29yZV9pbWcsIHNpemVfdCAqY29yZV9zaXplLAog
CQkJICAgICBFbGYzMl9BZGRyIHRhcmdldF9hZGRyLAogCQkJICAgICBzdHJ1Y3QgZ3J1Yl9ta2lt
YWdlX2xheW91dCAqbGF5b3V0KTsKIHZvaWQKIGdydWJfbWtpbWFnZV9nZW5lcmF0ZV9lbGY2NCAo
Y29uc3Qgc3RydWN0IGdydWJfaW5zdGFsbF9pbWFnZV90YXJnZXRfZGVzYyAqaW1hZ2VfdGFyZ2V0
LAotCQkJICAgICBpbnQgbm90ZSwgc2l6ZV90IGFwcHNpZ19zaXplLCBjaGFyICoqY29yZV9pbWcs
IHNpemVfdCAqY29yZV9zaXplLAorCQkJICAgICBpbnQgbm90ZSwgc2l6ZV90IGFwcHNpZ19zaXpl
LCBjaGFyICpzYmF0LCBjaGFyICoqY29yZV9pbWcsIHNpemVfdCAqY29yZV9zaXplLAogCQkJICAg
ICBFbGY2NF9BZGRyIHRhcmdldF9hZGRyLAogCQkJICAgICBzdHJ1Y3QgZ3J1Yl9ta2ltYWdlX2xh
eW91dCAqbGF5b3V0KTsKIApkaWZmIC0tZ2l0IGEvdXRpbC9ncnViLW1raW1hZ2V4eC5jIGIvdXRp
bC9ncnViLW1raW1hZ2V4eC5jCmluZGV4IDk0ODhmMDUyNS4uMmFiOTBmZjhmIDEwMDY0NAotLS0g
YS91dGlsL2dydWItbWtpbWFnZXh4LmMKKysrIGIvdXRpbC9ncnViLW1raW1hZ2V4eC5jCkBAIC04
NSw2ICs4NSwxNCBAQCBzdHJ1Y3QgZ3J1Yl9pZWVlMTI3NV9ub3RlCiAgIHN0cnVjdCBncnViX2ll
ZWUxMjc1X25vdGVfZGVzYyBkZXNjcmlwdG9yOwogfTsKIAorI2RlZmluZSBHUlVCX1NCQVRfTk9U
RV9OQU1FICJTZWN1cmUtQm9vdC1BZHZhbmNlZC1UYXJnZXRpbmciCisjZGVmaW5lIEdSVUJfU0JB
VF9OT1RFX1RZUEUgMHg3MzYyNjE3NCAvKiAic2JhdCIgKi8KKworc3RydWN0IGdydWJfc2JhdF9u
b3RlIHsKKyAgRWxmMzJfTmhkciBoZWFkZXI7CisgIGNoYXIgbmFtZVtBTElHTl9VUChzaXplb2Yo
R1JVQl9TQkFUX05PVEVfTkFNRSksIDQpXTsKK307CisKICNkZWZpbmUgR1JVQl9BUFBFTkRFRF9T
SUdOQVRVUkVfTk9URV9OQU1FICJBcHBlbmRlZC1TaWduYXR1cmUiCiAjZGVmaW5lIEdSVUJfQVBQ
RU5ERURfU0lHTkFUVVJFX05PVEVfVFlQRSAweDQxNTM2OTY3IC8qICJBU2lnIiAqLwogCkBAIC0y
MTcsNyArMjI1LDcgQEAgZ3J1Yl9hcm1fcmVsb2NfanVtcDI0IChncnViX3VpbnQzMl90ICp0YXJn
ZXQsIEVsZjMyX0FkZHIgc3ltX2FkZHIpCiAKIHZvaWQKIFNVRkZJWCAoZ3J1Yl9ta2ltYWdlX2dl
bmVyYXRlX2VsZikgKGNvbnN0IHN0cnVjdCBncnViX2luc3RhbGxfaW1hZ2VfdGFyZ2V0X2Rlc2Mg
KmltYWdlX3RhcmdldCwKLQkJCQkgICAgaW50IG5vdGUsIHNpemVfdCBhcHBzaWdfc2l6ZSwgY2hh
ciAqKmNvcmVfaW1nLCBzaXplX3QgKmNvcmVfc2l6ZSwKKwkJCQkgICAgaW50IG5vdGUsIHNpemVf
dCBhcHBzaWdfc2l6ZSwgY2hhciAqc2JhdCwgY2hhciAqKmNvcmVfaW1nLCBzaXplX3QgKmNvcmVf
c2l6ZSwKIAkJCQkgICAgRWxmX0FkZHIgdGFyZ2V0X2FkZHIsCiAJCQkJICAgIHN0cnVjdCBncnVi
X21raW1hZ2VfbGF5b3V0ICpsYXlvdXQpCiB7CkBAIC0yMjYsMTEgKzIzNCwxOCBAQCBTVUZGSVgg
KGdydWJfbWtpbWFnZV9nZW5lcmF0ZV9lbGYpIChjb25zdCBzdHJ1Y3QgZ3J1Yl9pbnN0YWxsX2lt
YWdlX3RhcmdldF9kZXNjCiAgIEVsZl9FaGRyICplaGRyOwogICBFbGZfUGhkciAqcGhkcjsKICAg
RWxmX1NoZHIgKnNoZHI7Ci0gIGludCBoZWFkZXJfc2l6ZSwgZm9vdGVyX3NpemUgPSAwOworICBp
bnQgaGVhZGVyX3NpemUsIGZvb3Rlcl9zaXplID0gMCwgZm9vdGVyX29mZnNldCA9IDA7CisgIGNo
YXIgKmZvb3RlcjsKICAgaW50IHBobnVtID0gMTsKICAgaW50IHNobnVtID0gNDsKICAgaW50IHN0
cmluZ19zaXplID0gc2l6ZW9mICgiLnRleHQiKSArIHNpemVvZiAoIm1vZHMiKSArIDE7CiAKKyAg
aWYgKHNiYXQpCisgICAgeworICAgICAgcGhudW0rKzsKKyAgICAgIGZvb3Rlcl9zaXplICs9IEFM
SUdOX1VQIChzaXplb2YgKHN0cnVjdCBncnViX3NiYXRfbm90ZSkgKyBsYXlvdXQtPnNiYXRfc2l6
ZSwgNCk7CisgICAgfQorCiAgIGlmIChhcHBzaWdfc2l6ZSkKICAgICB7CiAgICAgICBwaG51bSsr
OwpAQCAtMjYzLDYgKzI3OCw3IEBAIFNVRkZJWCAoZ3J1Yl9ta2ltYWdlX2dlbmVyYXRlX2VsZikg
KGNvbnN0IHN0cnVjdCBncnViX2luc3RhbGxfaW1hZ2VfdGFyZ2V0X2Rlc2MKICAgZWhkciA9ICh2
b2lkICopIGVsZl9pbWc7CiAgIHBoZHIgPSAodm9pZCAqKSAoZWxmX2ltZyArIHNpemVvZiAoKmVo
ZHIpKTsKICAgc2hkciA9ICh2b2lkICopIChlbGZfaW1nICsgc2l6ZW9mICgqZWhkcikgKyBwaG51
bSAqIHNpemVvZiAoKnBoZHIpKTsKKyAgZm9vdGVyID0gZWxmX2ltZyArIHByb2dyYW1fc2l6ZSAr
IGhlYWRlcl9zaXplOwogICBtZW1jcHkgKGVoZHItPmVfaWRlbnQsIEVMRk1BRywgU0VMRk1BRyk7
CiAgIGVoZHItPmVfaWRlbnRbRUlfQ0xBU1NdID0gRUxGQ0xBU1NYWDsKICAgaWYgKCFpbWFnZV90
YXJnZXQtPmJpZ2VuZGlhbikKQEAgLTQzNSw2ICs0NTEsOSBAQCBTVUZGSVggKGdydWJfbWtpbWFn
ZV9nZW5lcmF0ZV9lbGYpIChjb25zdCBzdHJ1Y3QgZ3J1Yl9pbnN0YWxsX2ltYWdlX3RhcmdldF9k
ZXNjCiAgICAgICBwaGRyLT5wX2ZpbGVzeiA9IGdydWJfaG9zdF90b190YXJnZXQzMiAoWEVOX05P
VEVfU0laRSk7CiAgICAgICBwaGRyLT5wX21lbXN6ID0gMDsKICAgICAgIHBoZHItPnBfb2Zmc2V0
ID0gZ3J1Yl9ob3N0X3RvX3RhcmdldDMyIChoZWFkZXJfc2l6ZSArIHByb2dyYW1fc2l6ZSk7CisK
KyAgICAgIGZvb3RlciA9IHB0cjsKKyAgICAgIGZvb3Rlcl9vZmZzZXQgPSBYRU5fTk9URV9TSVpF
OwogICAgIH0KIAogICBpZiAoaW1hZ2VfdGFyZ2V0LT5pZCA9PSBJTUFHRV9YRU5fUFZIKQpAQCAt
NDY4LDYgKzQ4Nyw5IEBAIFNVRkZJWCAoZ3J1Yl9ta2ltYWdlX2dlbmVyYXRlX2VsZikgKGNvbnN0
IHN0cnVjdCBncnViX2luc3RhbGxfaW1hZ2VfdGFyZ2V0X2Rlc2MKICAgICAgIHBoZHItPnBfZmls
ZXN6ID0gZ3J1Yl9ob3N0X3RvX3RhcmdldDMyIChYRU5fUFZIX05PVEVfU0laRSk7CiAgICAgICBw
aGRyLT5wX21lbXN6ID0gMDsKICAgICAgIHBoZHItPnBfb2Zmc2V0ID0gZ3J1Yl9ob3N0X3RvX3Rh
cmdldDMyIChoZWFkZXJfc2l6ZSArIHByb2dyYW1fc2l6ZSk7CisKKyAgICAgIGZvb3RlciA9IHB0
cjsKKyAgICAgIGZvb3Rlcl9vZmZzZXQgPSBYRU5fUFZIX05PVEVfU0laRTsKICAgICB9CiAKICAg
aWYgKG5vdGUpCkBAIC00OTgsMTIgKzUyMCwzOSBAQCBTVUZGSVggKGdydWJfbWtpbWFnZV9nZW5l
cmF0ZV9lbGYpIChjb25zdCBzdHJ1Y3QgZ3J1Yl9pbnN0YWxsX2ltYWdlX3RhcmdldF9kZXNjCiAg
ICAgICBwaGRyLT5wX2ZpbGVzeiA9IGdydWJfaG9zdF90b190YXJnZXQzMiAobm90ZV9zaXplKTsK
ICAgICAgIHBoZHItPnBfbWVtc3ogPSAwOwogICAgICAgcGhkci0+cF9vZmZzZXQgPSBncnViX2hv
c3RfdG9fdGFyZ2V0MzIgKGhlYWRlcl9zaXplICsgcHJvZ3JhbV9zaXplKTsKKworICAgICAgZm9v
dGVyID0gKGVsZl9pbWcgKyBwcm9ncmFtX3NpemUgKyBoZWFkZXJfc2l6ZSArIG5vdGVfc2l6ZSk7
CisgICAgICBmb290ZXJfb2Zmc2V0ICs9IG5vdGVfc2l6ZTsKICAgICB9CiAKKyAgaWYgKHNiYXQp
IHsKKyAgICBpbnQgbm90ZV9zaXplID0gQUxJR05fVVAoc2l6ZW9mIChzdHJ1Y3QgZ3J1Yl9zYmF0
X25vdGUpICsgbGF5b3V0LT5zYmF0X3NpemUsIDQpOworICAgIHN0cnVjdCBncnViX3NiYXRfbm90
ZSAqbm90ZV9wdHIgPSAoc3RydWN0IGdydWJfc2JhdF9ub3RlICopZm9vdGVyOworCisgICAgbm90
ZV9wdHItPmhlYWRlci5uX25hbWVzeiA9IGdydWJfaG9zdF90b190YXJnZXQzMiAoc2l6ZW9mIChH
UlVCX1NCQVRfTk9URV9OQU1FKSk7CisgICAgbm90ZV9wdHItPmhlYWRlci5uX2Rlc2NzeiA9IGdy
dWJfaG9zdF90b190YXJnZXQzMiAoQUxJR05fVVAobGF5b3V0LT5zYmF0X3NpemUsIDQpKTsKKyAg
ICBub3RlX3B0ci0+aGVhZGVyLm5fdHlwZSA9IGdydWJfaG9zdF90b190YXJnZXQzMiAoR1JVQl9T
QkFUX05PVEVfVFlQRSk7CisgICAgbWVtY3B5IChub3RlX3B0ci0+bmFtZSwgR1JVQl9TQkFUX05P
VEVfTkFNRSwgc2l6ZW9mIChHUlVCX1NCQVRfTk9URV9OQU1FKSk7CisgICAgbWVtY3B5ICgoY2hh
ciAqKShub3RlX3B0ciArIDEpLCBzYmF0LCBsYXlvdXQtPnNiYXRfc2l6ZSk7CisKKyAgICBwaGRy
Kys7CisgICAgcGhkci0+cF90eXBlID0gZ3J1Yl9ob3N0X3RvX3RhcmdldDMyIChQVF9OT1RFKTsK
KyAgICBwaGRyLT5wX2ZsYWdzID0gZ3J1Yl9ob3N0X3RvX3RhcmdldDMyIChQRl9SKTsKKyAgICBw
aGRyLT5wX2FsaWduID0gZ3J1Yl9ob3N0X3RvX3RhcmdldDMyIChpbWFnZV90YXJnZXQtPnZvaWRw
X3NpemVvZik7CisgICAgcGhkci0+cF92YWRkciA9IDA7CisgICAgcGhkci0+cF9wYWRkciA9IDA7
CisgICAgcGhkci0+cF9maWxlc3ogPSBncnViX2hvc3RfdG9fdGFyZ2V0MzIgKG5vdGVfc2l6ZSk7
CisgICAgcGhkci0+cF9tZW1zeiA9IDA7CisgICAgcGhkci0+cF9vZmZzZXQgPSBncnViX2hvc3Rf
dG9fdGFyZ2V0MzIgKGhlYWRlcl9zaXplICsgcHJvZ3JhbV9zaXplICsgZm9vdGVyX29mZnNldCk7
CisKKyAgICBmb290ZXIgKz0gbm90ZV9zaXplOworICAgIGZvb3Rlcl9vZmZzZXQgKz0gbm90ZV9z
aXplOworICB9CisKKwogICBpZiAoYXBwc2lnX3NpemUpIHsKICAgICBpbnQgbm90ZV9zaXplID0g
QUxJR05fVVAoc2l6ZW9mIChzdHJ1Y3QgZ3J1Yl9hcHBlbmRlZF9zaWduYXR1cmVfbm90ZSkgKyBh
cHBzaWdfc2l6ZSwgNCk7Ci0gICAgc3RydWN0IGdydWJfYXBwZW5kZWRfc2lnbmF0dXJlX25vdGUg
Km5vdGVfcHRyID0gKHN0cnVjdCBncnViX2FwcGVuZGVkX3NpZ25hdHVyZV9ub3RlICopCi0gICAg
ICAoZWxmX2ltZyArIHByb2dyYW1fc2l6ZSArIGhlYWRlcl9zaXplICsgKG5vdGUgPyBzaXplb2Yg
KHN0cnVjdCBncnViX2llZWUxMjc1X25vdGUpIDogMCkpOworICAgIHN0cnVjdCBncnViX2FwcGVu
ZGVkX3NpZ25hdHVyZV9ub3RlICpub3RlX3B0ciA9IChzdHJ1Y3QgZ3J1Yl9hcHBlbmRlZF9zaWdu
YXR1cmVfbm90ZSAqKWZvb3RlcjsKIAogICAgIG5vdGVfcHRyLT5oZWFkZXIubl9uYW1lc3ogPSBn
cnViX2hvc3RfdG9fdGFyZ2V0MzIgKHNpemVvZiAoR1JVQl9BUFBFTkRFRF9TSUdOQVRVUkVfTk9U
RV9OQU1FKSk7CiAgICAgLyogbmVlZHMgdG8gc2l0IGF0IHRoZSBlbmQsIHNvIHdlIHJvdW5kIHRo
aXMgdXAgYW5kIHNpZ24gc29tZSB6ZXJvIHBhZGRpbmcgKi8KQEAgLTUxOSw3ICs1NjgsOSBAQCBT
VUZGSVggKGdydWJfbWtpbWFnZV9nZW5lcmF0ZV9lbGYpIChjb25zdCBzdHJ1Y3QgZ3J1Yl9pbnN0
YWxsX2ltYWdlX3RhcmdldF9kZXNjCiAgICAgcGhkci0+cF9wYWRkciA9IDA7CiAgICAgcGhkci0+
cF9maWxlc3ogPSBncnViX2hvc3RfdG9fdGFyZ2V0MzIgKG5vdGVfc2l6ZSk7CiAgICAgcGhkci0+
cF9tZW1zeiA9IDA7Ci0gICAgcGhkci0+cF9vZmZzZXQgPSBncnViX2hvc3RfdG9fdGFyZ2V0MzIg
KGhlYWRlcl9zaXplICsgcHJvZ3JhbV9zaXplICsgKG5vdGUgPyBzaXplb2YgKHN0cnVjdCBncnVi
X2llZWUxMjc1X25vdGUpIDogMCkpOworICAgIHBoZHItPnBfb2Zmc2V0ID0gZ3J1Yl9ob3N0X3Rv
X3RhcmdldDMyIChoZWFkZXJfc2l6ZSArIHByb2dyYW1fc2l6ZSArIGZvb3Rlcl9vZmZzZXQpOwor
CisgICAgLyogZG8gbm90IHVwZGF0ZSBmb290ZXIsIHRoaXMgbXVzdCBiZSBsYXN0ICovCiAgIH0K
IAogICB7Ci0tIAoyLjM5LjMKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0
cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
