Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id ED7A3C52D6F
	for <grub-devel@archiver.kernel.org>; Wed, 21 Aug 2024 08:45:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sggy0-0006oH-F9; Wed, 21 Aug 2024 04:45:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1sggxt-0006Tj-Sx
 for grub-devel@gnu.org; Wed, 21 Aug 2024 04:45:13 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1sggxr-0006sl-Mc
 for grub-devel@gnu.org; Wed, 21 Aug 2024 04:45:13 -0400
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 47L3k4Vr026931
 for <grub-devel@gnu.org>; Wed, 21 Aug 2024 08:44:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=from
 :to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding; s=pp1; bh=DtlrZSC2ditNlaGzNHwrqqRpcj
 lTVwuJnheAkYJo4LM=; b=Ko7OFMZXy7BiMTdYZ4l2zTGZ1arJQCLoT8a+7iOR46
 TuxURqEwnkk0prfao/6ESCXr660O7gN1RVcQ1XjLzk3sZb9X1Rp56cOOh1z51zSe
 63qeqNCx2en/1bh4Ngx+X8HBzOh91ej3w22Rx7yKH1I00X9xmcCnvLOY4GODQKJC
 BnIXFrXRAyjr9NLAALc6vgIBq4SOLJG3x16DCmwuGllt1qxErem7HT6VU0w0kbVf
 lbCu2mpEtRjbD8/Hq/Gat9tI5omxsSBf2WcO7ZwbvFjR1F4smwBm8skL0B8UkwXa
 72XxFUXFNcgeG6T2ZH6zwMWLzcJke6QtyyJyk3kYH3bw==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4141y1t7nd-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Wed, 21 Aug 2024 08:44:53 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 47L5ESn5029443
 for <grub-devel@gnu.org>; Wed, 21 Aug 2024 08:44:53 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4138dmenqy-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Wed, 21 Aug 2024 08:44:52 +0000
Received: from smtpav05.fra02v.mail.ibm.com (smtpav05.fra02v.mail.ibm.com
 [10.20.54.104])
 by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 47L8ihBf52691238
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 21 Aug 2024 08:44:45 GMT
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 712D42004D;
 Wed, 21 Aug 2024 08:44:43 +0000 (GMT)
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 63B832004B;
 Wed, 21 Aug 2024 08:44:42 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.199.153.84])
 by smtpav05.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 21 Aug 2024 08:44:42 +0000 (GMT)
From: Avnish Chouhan <avnish@linux.ibm.com>
To: grub-devel@gnu.org
Cc: brking@linux.ibm.com, meghanaprakash@in.ibm.com,
 Avnish Chouhan <avnish@linux.ibm.com>
Subject: [PATCH] ieee1275: support added for multiple nvme bootpaths
Date: Wed, 21 Aug 2024 14:13:05 +0530
Message-ID: <20240821084305.4357-1-avnish@linux.ibm.com>
X-Mailer: git-send-email 2.46.0
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: m85dmZc92RwZNZsGKDp-C5rD8owNVTWy
X-Proofpoint-ORIG-GUID: m85dmZc92RwZNZsGKDp-C5rD8owNVTWy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.680,FMLib:17.12.28.16
 definitions=2024-08-21_07,2024-08-19_03,2024-05-17_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 mlxscore=0 adultscore=0
 suspectscore=0 spamscore=0 mlxlogscore=713 bulkscore=0 impostorscore=0
 malwarescore=0 lowpriorityscore=0 phishscore=0 clxscore=1011
 priorityscore=1501 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2407110000 definitions=main-2408210061
Received-SPF: pass client-ip=148.163.156.1; envelope-from=avnish@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_MSPIKE_H3=0.001,
 RCVD_IN_MSPIKE_WL=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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

VGhpcyBwYXRjaCBzZXRzIG11cGx0aXBsZSBOVk1lIGJvb3QtZGV2aWNlcyBmb3IgbW9yZSByb2J1
c3QgYm9vdC4KU2NlbmFyaW8gd2hlcmUgTlZNZSBtdWx0aXBhdGhzIGFyZSBhdmFpbGFibGUsIGFs
bCB0aGUgYXZhaWxhYmxlIGJvb3RwYXRocyAoTWF4IDUpCndpbGwgYmUgYWRkZWQgYXMgdGhlIGJv
b3QtZGV2aWNlLgoKU2lnbmVkLW9mZi1ieTogQXZuaXNoIENob3VoYW4gPGF2bmlzaEBsaW51eC5p
Ym0uY29tPgotLS0KIGdydWItY29yZS9vc2RlcC91bml4L3BsYXRmb3JtLmMgfCA2NiArKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKy0KIGdydWItY29y
ZS9vc2RlcC9saW51eC9vZnBhdGguYyAgfCAgNiArKystLS0KIGluY2x1ZGUvZ3J1Yi91dGlsL2lu
c3RhbGwuaCAgICAgfCAgMyArKysKIGluY2x1ZGUvZ3J1Yi91dGlsL29mcGF0aC5oICAgICAgfCAg
NCArKysrCiA0IGZpbGUgY2hhbmdlZCwgNzUgaW5zZXJ0aW9ucygrKSwgNCBkZWxldGlvbigtKQoK
ZGlmZiAtLWdpdCBhL2dydWItY29yZS9vc2RlcC91bml4L3BsYXRmb3JtLmMgYi9ncnViLWNvcmUv
b3NkZXAvdW5peC9wbGF0Zm9ybS5jCmluZGV4IDU1YjhmNDAuLjY0NTJhZjUgMTAwNjQ0Ci0tLSBh
L2dydWItY29yZS9vc2RlcC91bml4L3BsYXRmb3JtLmMKKysrIGIvZ3J1Yi1jb3JlL29zZGVwL3Vu
aXgvcGxhdGZvcm0uYwpAQCAtMjgsNiArMjgsOCBAQAogI2luY2x1ZGUgPGRpcmVudC5oPgogI2lu
Y2x1ZGUgPHN0cmluZy5oPgogI2luY2x1ZGUgPGVycm5vLmg+CisjaW5jbHVkZSA8Z3J1Yi91dGls
L29mcGF0aC5oPgorI2RlZmluZSBCT09UREVWX0JVRkZFUiAgMTAwMAogCiBzdGF0aWMgY2hhciAq
CiBnZXRfb2ZwYXRobmFtZSAoY29uc3QgY2hhciAqZGV2KQpAQCAtMTc2LDYgKzE3OCw1NyBAQCBn
cnViX2luc3RhbGxfcmVnaXN0ZXJfZWZpIChncnViX2RldmljZV90IGVmaWRpcl9ncnViX2RldiwK
ICAgcmV0dXJuIHJldDsKIH0KIAorCitjaGFyICoKK2FkZF9tdWx0aXBsZV9udm1lX2Jvb3RkZXZp
Y2VzIChjb25zdCBjaGFyICppbnN0YWxsX2RldmljZSkKK3sKKyAgY2hhciAqc3lzZnNfcGF0aCwg
Km52bWVfbnMsICpwdHI7CisgIHVuc2lnbmVkIGludCBuc2lkOworICBjaGFyICptdWx0aXBhdGhf
Ym9vdDsKKyAgc3RydWN0IGRpcmVudCAqZXA7CisgIERJUiAqZHA7CisKKyAgLyoKKyAgICogRXh0
cmFjdGluZyB0aGUgbmFtZXNwYWNlIGZyb20gaW5zdGFsbF9kZXZpY2UuCisgICAqIGV4LiBpbnN0
YWxsX2RldmljZSA6IC9kZXYvbnZtZTFuMQorICAgKi8KKyAgbnZtZV9ucyA9IGdydWJfc3Ryc3Ry
IChpbnN0YWxsX2RldmljZSwgIm52bWUiKTsKKyAgbnNpZCA9IG9mX3BhdGhfZ2V0X252bWVfbnNp
ZCAobnZtZV9ucyk7CisgIGlmIChuc2lkID09IDApCisgICAgcmV0dXJuIE5VTEw7CisKKyAgc3lz
ZnNfcGF0aCA9IG52bWVfZ2V0X3N5c3BhdGggKG52bWVfbnMpOworICBzdHJjYXQgKHN5c2ZzX3Bh
dGgsICIvc3Vic3lzdGVtIik7CisgIHN5c2ZzX3BhdGggPSB4cmVhbHBhdGggKHN5c2ZzX3BhdGgp
OworICBkcCA9IG9wZW5kaXIgKHN5c2ZzX3BhdGgpOworICBpZiAoIWRwKQorICAgIHJldHVybiBO
VUxMOworCisgIHB0ciA9IG11bHRpcGF0aF9ib290ID0geG1hbGxvYyAoQk9PVERFVl9CVUZGRVIp
OworICB3aGlsZSAoKGVwID0gcmVhZGRpciAoZHApKSAhPSBOVUxMKQorICAgIHsKKyAgICAgIGNo
YXIgKnBhdGg7CisgICAgICBpZiAoZ3J1Yl9zdHJzdHIgKGVwLT5kX25hbWUsICJudm1lIikpCisg
ICAgICAgIHsKKyAgICAgICAgICBwYXRoID0geGFzcHJpbnRmICgiJXMlcyV4ICIsIGdldF9vZnBh
dGhuYW1lIChlcC0+ZF9uYW1lKSwgIi9uYW1lc3BhY2VAIiwgbnNpZCk7CisgICAgICAgICAgaWYg
KChzdHJsZW4gKG11bHRpcGF0aF9ib290KSArIHN0cmxlbiAocGF0aCkpID4gQk9PVERFVl9CVUZG
RVIpCisgICAgICAgICAgICB7CisgICAgICAgICAgICAgIGdydWJfdXRpbF93YXJuIChfKCJNYXhp
bXVtIGZpdmUgZW50cmllcyBhcmUgYWxsb3dlZCBpbiB0aGUgYm9vdGxpc3QiKSk7CisgICAgICAg
ICAgICAgIGZyZWUgKHBhdGgpOworICAgICAgICAgICAgICBicmVhazsKKyAgICAgICAgICAgIH0K
KyAgICAgICAgICBzdHJuY3B5IChwdHIsIHBhdGgsIHN0cmxlbiAocGF0aCkpOworICAgICAgICAg
IHB0ciArPSBzdHJsZW4gKHBhdGgpOworICAgICAgICAgIGZyZWUgKHBhdGgpOworICAgICAgICB9
CisgICAgfQorCisgICotLXB0ciA9ICdcMCc7CisgIGNsb3NlZGlyIChkcCk7CisKKyAgcmV0dXJu
IG11bHRpcGF0aF9ib290OworfQorCiB2b2lkCiBncnViX2luc3RhbGxfcmVnaXN0ZXJfaWVlZTEy
NzUgKGludCBpc19wcmVwLCBjb25zdCBjaGFyICppbnN0YWxsX2RldmljZSwKIAkJCQlpbnQgcGFy
dG5vLCBjb25zdCBjaGFyICpyZWxwYXRoKQpAQCAtMjE1LDggKzI2OCwxOSBAQCBncnViX2luc3Rh
bGxfcmVnaXN0ZXJfaWVlZTEyNzUgKGludCBpc19wcmVwLCBjb25zdCBjaGFyICppbnN0YWxsX2Rl
dmljZSwKIAl9CiAgICAgICAqcHRyID0gJ1wwJzsKICAgICB9CisgIGVsc2UgaWYgKGdydWJfc3Ry
c3RyIChpbnN0YWxsX2RldmljZSwgIm52bWUiKSkKKyAgICB7CisgICAgICBib290X2RldmljZSA9
IGFkZF9tdWx0aXBsZV9udm1lX2Jvb3RkZXZpY2VzIChpbnN0YWxsX2RldmljZSk7CisgICAgfQog
ICBlbHNlCi0gICAgYm9vdF9kZXZpY2UgPSBnZXRfb2ZwYXRobmFtZSAoaW5zdGFsbF9kZXZpY2Up
OworICAgIHsKKyAgICAgIGJvb3RfZGV2aWNlID0gZ2V0X29mcGF0aG5hbWUgKGluc3RhbGxfZGV2
aWNlKTsKKyAgICAgIGlmIChncnViX3N0cnN0ciAoYm9vdF9kZXZpY2UsICJudm1lLW9mIikpCisg
ICAgICAgIHsKKyAgICAgICAgICBmcmVlIChib290X2RldmljZSk7CisgICAgICAgICAgYm9vdF9k
ZXZpY2UgPSBhZGRfbXVsdGlwbGVfbnZtZV9ib290ZGV2aWNlcyAoaW5zdGFsbF9kZXZpY2UpOwor
ICAgICAgICB9CisgICAgfQogCiAgIGlmIChncnViX3V0aWxfZXhlYyAoKGNvbnN0IGNoYXIgKiBb
XSl7ICJudnNldGVudiIsICJib290LWRldmljZSIsCiAJICBib290X2RldmljZSwgTlVMTCB9KSkK
ZGlmZiAtLWdpdCBhL2dydWItY29yZS9vc2RlcC9saW51eC9vZnBhdGguYyBiL2dydWItY29yZS9v
c2RlcC9saW51eC9vZnBhdGguYwppbmRleCA3NTgyZGQ2Li5kMzczODkyIDEwMDY0NAotLS0gYS9n
cnViLWNvcmUvb3NkZXAvbGludXgvb2ZwYXRoLmMKKysrIGIvZ3J1Yi1jb3JlL29zZGVwL2xpbnV4
L29mcGF0aC5jCkBAIC0yMDksNyArMjA5LDcgQEAgZmluZF9vYnBwYXRoIChjb25zdCBjaGFyICpz
eXNmc19wYXRoX29yaWcpCiAgICAgfQogfQogCi1zdGF0aWMgY2hhciAqCitjaGFyICoKIHhyZWFs
cGF0aCAoY29uc3QgY2hhciAqaW4pCiB7CiAgIGNoYXIgKm91dDsKQEAgLTIyNCw3ICsyMjQsNyBA
QCB4cmVhbHBhdGggKGNvbnN0IGNoYXIgKmluKQogICByZXR1cm4gb3V0OwogfQogCi1zdGF0aWMg
Y2hhciAqCitjaGFyICoKIGJsb2NrX2RldmljZV9nZXRfc3lzZnNfcGF0aF9hbmRfbGluayhjb25z
dCBjaGFyICpkZXZpY2Vub2RlKQogewogICBjaGFyICpycGF0aDsKQEAgLTY0Niw3ICs2NDYsNyBA
QCBvZl9wYXRoX2dldF9udm1lX25zaWQoY29uc3QgY2hhciogZGV2bmFtZSkKICAgcmV0dXJuIG5z
aWQ7CiB9CiAKLXN0YXRpYyBjaGFyICoKK2NoYXIgKgogbnZtZV9nZXRfc3lzcGF0aCAoY29uc3Qg
Y2hhciAqbnZtZWRldikKIHsKICAgY2hhciAqc3lzZnNfcGF0aCwgKmNvbnRyb2xsZXJfbm9kZTsK
ZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi91dGlsL2luc3RhbGwuaCBiL2luY2x1ZGUvZ3J1Yi91
dGlsL2luc3RhbGwuaAppbmRleCA1MWYzYjEzLi5hNjdlMjI1IDEwMDY0NAotLS0gYS9pbmNsdWRl
L2dydWIvdXRpbC9pbnN0YWxsLmgKKysrIGIvaW5jbHVkZS9ncnViL3V0aWwvaW5zdGFsbC5oCkBA
IC0yMzUsNiArMjM1LDkgQEAgZ3J1Yl9pbnN0YWxsX3JlZ2lzdGVyX2VmaSAoZ3J1Yl9kZXZpY2Vf
dCBlZmlkaXJfZ3J1Yl9kZXYsCiAJCQkgICBjb25zdCBjaGFyICplZmlmaWxlX3BhdGgsCiAJCQkg
ICBjb25zdCBjaGFyICplZmlfZGlzdHJpYnV0b3IpOwogCitjaGFyICoKK2FkZF9tdWx0aXBsZV9u
dm1lX2Jvb3RkZXZpY2VzIChjb25zdCBjaGFyICppbnN0YWxsX2RldmljZSk7CisKIHZvaWQKIGdy
dWJfaW5zdGFsbF9yZWdpc3Rlcl9pZWVlMTI3NSAoaW50IGlzX3ByZXAsIGNvbnN0IGNoYXIgKmlu
c3RhbGxfZGV2aWNlLAogCQkJCWludCBwYXJ0bm8sIGNvbnN0IGNoYXIgKnJlbHBhdGgpOwpkaWZm
IC0tZ2l0IGEvaW5jbHVkZS9ncnViL3V0aWwvb2ZwYXRoLmggYi9pbmNsdWRlL2dydWIvdXRpbC9v
ZnBhdGguaAppbmRleCA1OTYyMzIyLi43OGU3OGU3IDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIv
dXRpbC9vZnBhdGguaAorKysgYi9pbmNsdWRlL2dydWIvdXRpbC9vZnBhdGguaApAQCAtMzAsNSAr
MzAsOSBAQCBpbnQgYWRkX2ZpbGVuYW1lX3RvX3BpbGUgKGNoYXIgKmZpbGVuYW1lLCBzdHJ1Y3Qg
b2ZwYXRoX2ZpbGVzX2xpc3Rfcm9vdCogcm9vdCk7CiB2b2lkIGZpbmRfZmlsZSAoY2hhciogZmls
ZW5hbWUsIGNoYXIqIGRpcmVjdG9yeSwgc3RydWN0IG9mcGF0aF9maWxlc19saXN0X3Jvb3QqIHJv
b3QsIGludCBtYXhfZGVwdGgsIGludCBkZXB0aCk7CiBjaGFyKiBvZl9maW5kX2ZjX2hvc3QgKGNo
YXIqIGhvc3Rfd3dwbik7CiB2b2lkIGZyZWVfb2ZwYXRoX2ZpbGVzX2xpc3QgKHN0cnVjdCBvZnBh
dGhfZmlsZXNfbGlzdF9yb290KiByb290KTsKK2NoYXIqIG52bWVfZ2V0X3N5c3BhdGggKGNvbnN0
IGNoYXIgKm52bWVkZXYpOworY2hhciogYmxvY2tfZGV2aWNlX2dldF9zeXNmc19wYXRoX2FuZF9s
aW5rIChjb25zdCBjaGFyICpkZXZpY2Vub2RlKTsKK2NoYXIqIHhyZWFscGF0aCAoY29uc3QgY2hh
ciAqaW4pOwordW5zaWduZWQgaW50IG9mX3BhdGhfZ2V0X252bWVfbnNpZCAoY29uc3QgY2hhciog
ZGV2bmFtZSk7CiAKICNlbmRpZiAvKiAhIEdSVUJfT0ZQQVRIX01BQ0hJTkVfVVRJTF9IRUFERVIg
Ki8KLS0gCjIuMzkuMwoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
