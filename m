Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7B1E7C4345F
	for <grub-devel@archiver.kernel.org>; Tue, 16 Apr 2024 19:58:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rwow2-00029E-9m; Tue, 16 Apr 2024 15:57:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1rwovv-00024U-Pv
 for grub-devel@gnu.org; Tue, 16 Apr 2024 15:57:39 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1rwovp-0006TW-6p
 for grub-devel@gnu.org; Tue, 16 Apr 2024 15:57:35 -0400
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 43GJhoAX028106; Tue, 16 Apr 2024 19:57:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : in-reply-to : references : mime-version :
 content-transfer-encoding; s=pp1;
 bh=25ChP47eurKLIYPxBRYHD+nnR+6FwyRrtXZt5uCbaP4=;
 b=l/kj275YSuMtBFLEEDsT4itB8TMP3VS0c+PexqygmNAacQZW1Y65VYhQwSYjJanTG/zA
 0PHPbcYInLOfAdIo9RDbMdea0C9QJLrfFkwhwrmz/bnxe8ns1em5NjNQ6bkbfZ9ytmbW
 +LPTyegKJTMVhT600y5Svw5arMNXPIw/SEZCq1hULHDNYIozs1BWcbWIW+SzyJaPU4U3
 OX3giXEf0OrFGEh9a7KU/igh0MK51x0ekH+bC2rqx4USk8x2oDkpwJFiLQ3wLlmDwQhJ
 mZd6VHOYC1hABcig2ddT/7FiZ4Fl+sHMwZA0l4hBkpYsz3ZN8LE3iM+sgGfpW+CmHxA/ Og== 
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3xhyqs80yd-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 16 Apr 2024 19:57:25 +0000
Received: from m0353725.ppops.net (m0353725.ppops.net [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 43GJvPet014612;
 Tue, 16 Apr 2024 19:57:25 GMT
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3xhyqs80ya-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 16 Apr 2024 19:57:25 +0000
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 43GJtbQQ021351; Tue, 16 Apr 2024 19:57:24 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 3xg6kkfthw-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 16 Apr 2024 19:57:24 +0000
Received: from smtpav04.fra02v.mail.ibm.com (smtpav04.fra02v.mail.ibm.com
 [10.20.54.103])
 by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 43GJvKbi40174008
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 16 Apr 2024 19:57:22 GMT
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 9C86320043;
 Tue, 16 Apr 2024 19:57:20 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 8670320040;
 Tue, 16 Apr 2024 19:57:18 +0000 (GMT)
Received: from sudhakarkuppusamy-laptop.ibmuc.com (unknown [9.43.106.107])
 by smtpav04.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 16 Apr 2024 19:57:18 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Subject: [PATCH v0 2/2] mkimage: adding sbat data into sbat ELF Note on powerpc
Date: Wed, 17 Apr 2024 01:27:04 +0530
Message-Id: <20240416195704.3963889-3-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.39.3
In-Reply-To: <20240416195704.3963889-1-sudhakar@linux.ibm.com>
References: <20240416195704.3963889-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: 3TWIeueuHUSVWNOlOXvlX50fSVlyxhrL
X-Proofpoint-GUID: JqS8NQ5Y6Dk8KO9-c3jV3xKHmmCyTsK2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.1011,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2024-04-16_17,2024-04-16_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501
 impostorscore=0 mlxscore=0 lowpriorityscore=0 spamscore=0 phishscore=0
 adultscore=0 mlxlogscore=999 bulkscore=0 suspectscore=0 clxscore=1015
 malwarescore=0 classifier=spam adjust=0 reason=mlx scancount=1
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

aXQgcmVhZHMgdGhlIFNCQVQgZGF0YSBmcm9tIHNiYXQuY3N2IGFuZCBjcmVhdGUgdGhlIEVMRiBO
b3RlIGZvciBpdCB0aGVuCnN0b3JlIHRoZSBTQkFUIGRhdGEgb24gaXQgd2hpbGUgZ2VuZXJhdGUg
aW1hZ2Ugd2l0aCAtcyBvcHRpb24KClNpZ25lZC1vZmYtYnk6IFN1ZGhha2FyIEt1cHB1c2FteSA8
c3VkaGFrYXJAbGludXguaWJtLmNvbT4KQ28tYXV0aG9yZWQtYnk6IERhbmllbCBBeHRlbnMgPGRq
YUBheHRlbnMubmV0PgotLS0KIHV0aWwvbWtpbWFnZS5jIHwgMjEgKysrKysrKysrKysrKysrKy0t
LS0tCiAxIGZpbGUgY2hhbmdlZCwgMTYgaW5zZXJ0aW9ucygrKSwgNSBkZWxldGlvbnMoLSkKCmRp
ZmYgLS1naXQgYS91dGlsL21raW1hZ2UuYyBiL3V0aWwvbWtpbWFnZS5jCmluZGV4IDA3Mzc5MzVm
ZC4uZThkN2RjYzIzIDEwMDY0NAotLS0gYS91dGlsL21raW1hZ2UuYworKysgYi91dGlsL21raW1h
Z2UuYwpAQCAtOTU4LDggKzk1OCw4IEBAIGdydWJfaW5zdGFsbF9nZW5lcmF0ZV9pbWFnZSAoY29u
c3QgY2hhciAqZGlyLCBjb25zdCBjaGFyICpwcmVmaXgsCiAgICAgICB0b3RhbF9tb2R1bGVfc2l6
ZSArPSBkdGJfc2l6ZSArIHNpemVvZiAoc3RydWN0IGdydWJfbW9kdWxlX2hlYWRlcik7CiAgICAg
fQogCi0gIGlmIChzYmF0X3BhdGggIT0gTlVMTCAmJiBpbWFnZV90YXJnZXQtPmlkICE9IElNQUdF
X0VGSSkKLSAgICBncnViX3V0aWxfZXJyb3IgKF8oIi5zYmF0IHNlY3Rpb24gY2FuIGJlIGVtYmVk
ZGVkIGludG8gRUZJIGltYWdlcyBvbmx5IikpOworICBpZiAoc2JhdF9wYXRoICE9IE5VTEwgJiYg
KGltYWdlX3RhcmdldC0+aWQgIT0gSU1BR0VfRUZJICYmIGltYWdlX3RhcmdldC0+aWQgIT0gSU1B
R0VfUFBDKSkKKyAgICBncnViX3V0aWxfZXJyb3IgKF8oIi5zYmF0IHNlY3Rpb24gY2FuIGJlIGVt
YmVkZGVkIGludG8gRUZJL3NiYXQgRUxGIE5vdGUgY2FiIGJlIGFkZGVkIGludG8gcG93ZXJwYy1p
ZWVlMTI3NSBpbWFnZXMgb25seSIpKTsKIAogICBpZiAoZGlzYWJsZV9zaGltX2xvY2spCiAgICAg
dG90YWxfbW9kdWxlX3NpemUgKz0gc2l6ZW9mIChzdHJ1Y3QgZ3J1Yl9tb2R1bGVfaGVhZGVyKTsK
QEAgLTE4MzUsNyArMTgzNSwxOCBAQCBncnViX2luc3RhbGxfZ2VuZXJhdGVfaW1hZ2UgKGNvbnN0
IGNoYXIgKmRpciwgY29uc3QgY2hhciAqcHJlZml4LAogICAgIGNhc2UgSU1BR0VfSTM4Nl9JRUVF
MTI3NToKICAgICAgIHsKIAlncnViX3VpbnQ2NF90IHRhcmdldF9hZGRyOwotCWlmIChpbWFnZV90
YXJnZXQtPmlkID09IElNQUdFX0xPT05HU09OX0VMRikKKyAgICAgICAgY2hhciAqc2JhdCA9IE5V
TEw7CisKKwlpZiAoc2JhdF9wYXRoICE9IE5VTEwpCisJICB7CisJICAgIHNiYXRfc2l6ZSA9IGdy
dWJfdXRpbF9nZXRfaW1hZ2Vfc2l6ZSAoc2JhdF9wYXRoKTsKKyAgICAgICAgICAgIHNiYXQgPSB4
bWFsbG9jIChzYmF0X3NpemUpOworCSAgICBncnViX3V0aWxfbG9hZF9pbWFnZSAoc2JhdF9wYXRo
LCBzYmF0KTsKKyAgICAgICAgICAgIGxheW91dC5zYmF0X3NpemUgPSBzYmF0X3NpemU7CisJICB9
CisKKworICAgICAgICBpZiAoaW1hZ2VfdGFyZ2V0LT5pZCA9PSBJTUFHRV9MT09OR1NPTl9FTEYp
CiAJICB7CiAJICAgIGlmIChjb21wID09IEdSVUJfQ09NUFJFU1NJT05fTk9ORSkKIAkgICAgICB0
YXJnZXRfYWRkciA9IChpbWFnZV90YXJnZXQtPmxpbmtfYWRkciAtIGRlY29tcHJlc3Nfc2l6ZSk7
CkBAIC0xODQ2LDEwICsxODU3LDEwIEBAIGdydWJfaW5zdGFsbF9nZW5lcmF0ZV9pbWFnZSAoY29u
c3QgY2hhciAqZGlyLCBjb25zdCBjaGFyICpwcmVmaXgsCiAJZWxzZQogCSAgdGFyZ2V0X2FkZHIg
PSBpbWFnZV90YXJnZXQtPmxpbmtfYWRkcjsKIAlpZiAoaW1hZ2VfdGFyZ2V0LT52b2lkcF9zaXpl
b2YgPT0gNCkKLQkgIGdydWJfbWtpbWFnZV9nZW5lcmF0ZV9lbGYzMiAoaW1hZ2VfdGFyZ2V0LCBu
b3RlLCBhcHBzaWdfc2l6ZSwgJmNvcmVfaW1nLAorICAgICAgICAgIGdydWJfbWtpbWFnZV9nZW5l
cmF0ZV9lbGYzMiAoaW1hZ2VfdGFyZ2V0LCBub3RlLCBhcHBzaWdfc2l6ZSwgc2JhdCwgJmNvcmVf
aW1nLAogCQkJCSAgICAgICAmY29yZV9zaXplLCB0YXJnZXRfYWRkciwgJmxheW91dCk7CiAJZWxz
ZQotCSAgZ3J1Yl9ta2ltYWdlX2dlbmVyYXRlX2VsZjY0IChpbWFnZV90YXJnZXQsIG5vdGUsIGFw
cHNpZ19zaXplLCAmY29yZV9pbWcsCisJICBncnViX21raW1hZ2VfZ2VuZXJhdGVfZWxmNjQgKGlt
YWdlX3RhcmdldCwgbm90ZSwgYXBwc2lnX3NpemUsIHNiYXQsICZjb3JlX2ltZywKIAkJCQkgICAg
ICAgJmNvcmVfc2l6ZSwgdGFyZ2V0X2FkZHIsICZsYXlvdXQpOwogICAgICAgfQogICAgICAgYnJl
YWs7Ci0tIAoyLjM5LjMKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
