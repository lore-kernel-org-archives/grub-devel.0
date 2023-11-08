Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D6F80C4332F
	for <grub-devel@archiver.kernel.org>; Wed,  8 Nov 2023 14:28:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r0jX3-0008Hk-1n; Wed, 08 Nov 2023 09:27:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchauras@linux.ibm.com>)
 id 1r0jWy-0008FJ-HA
 for grub-devel@gnu.org; Wed, 08 Nov 2023 09:27:44 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchauras@linux.ibm.com>)
 id 1r0jWw-0004nJ-2W
 for grub-devel@gnu.org; Wed, 08 Nov 2023 09:27:44 -0500
Received: from pps.filterd (m0353723.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3A8EEm13007671 for <grub-devel@gnu.org>; Wed, 8 Nov 2023 14:27:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : mime-version : content-transfer-encoding; s=pp1;
 bh=V7WO+t0jbEBaqYDUKs/p//87XCmHetV/PGhgYkHCzlc=;
 b=Mdox4BeDznQPqhD9ZzIA+vqEpo9Y2B2isYiUNZk2khp1sAgz3dqF+eyULqSqowEaDung
 qQXKO93Hxi4LqapfhWNFtdhiPXUMVwD+iURyQT8F/4hslDT9dSnie6+smLr0DfM542SC
 baF3nCfUqFyMArFm6y2dnB2AFehqES405068v5ZlTum4zbBgrGXpFd+SS3CGSBqJ+HmL
 24P6nTv9pLpGyu6C+iELEKT4qghOOGrXKIwboKIIeLg96BPSfyKYGM/G5zMp/MsNzuVh
 jD2nHqKkYszzXProYt17wvUMilFoE3k8wfczAX6dMPUyrwiUQTNEp+Cjd4vmZTyd4Gnw xw== 
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3u8bsn8r1j-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Wed, 08 Nov 2023 14:27:31 +0000
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 3A8E5bAJ019256 for <grub-devel@gnu.org>; Wed, 8 Nov 2023 14:27:30 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 3u7w23w98j-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Wed, 08 Nov 2023 14:27:30 +0000
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3A8ERRjA8061652
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 8 Nov 2023 14:27:27 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id C54D420040;
 Wed,  8 Nov 2023 14:27:27 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 4948E2004D;
 Wed,  8 Nov 2023 14:27:26 +0000 (GMT)
Received: from li-e1dea04c-3555-11b2-a85c-f57333552245.ibm.com.com (unknown
 [9.79.186.80]) by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Wed,  8 Nov 2023 14:27:26 +0000 (GMT)
From: Mukesh Kumar Chaurasiya <mchauras@linux.ibm.com>
To: grub-devel@gnu.org
Cc: meghanaprakash@in.ibm.com, avnish@linux.vnet.ibm.com,
 brking@linux.vnet.ibm.com, mamatha4@linux.vnet.ibm.com,
 mchauras@linux.vnet.ibm.com,
 Mukesh Kumar Chaurasiya <mchauras@linux.ibm.com>,
 Diego Domingos <diegodo@linux.vnet.ibm.com>
Subject: [PATCH v4] ieee1275/ofdisk: retry on open and read failure
Date: Wed,  8 Nov 2023 19:56:38 +0530
Message-ID: <20231108142637.327052-2-mchauras@linux.ibm.com>
X-Mailer: git-send-email 2.41.0
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: ARgaZ2qXWWmGvjoqkdS_NsuQhrlJwHbG
X-Proofpoint-ORIG-GUID: ARgaZ2qXWWmGvjoqkdS_NsuQhrlJwHbG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-08_02,2023-11-08_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1011
 mlxscore=0 impostorscore=0 lowpriorityscore=0 malwarescore=0
 priorityscore=1501 phishscore=0 bulkscore=0 suspectscore=0 spamscore=0
 mlxlogscore=999 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2311060000 definitions=main-2311080119
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=mchauras@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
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

U29tZXRpbWVzLCB3aGVuIGJvb3RpbmcgZnJvbSBhIHZlcnkgYnVzeSBTQU4sIHRoZSBhY2Nlc3Mg
dG8gdGhlCmRpc2sgY2FuIGZhaWwgYW5kIHRoZW4gR1JVQiB3aWxsIGV2ZW50dWFsbHkgZHJvcCB0
byBHUlVCIHByb21wdC4KVGhpcyBzY2VuYXJpbyBpcyBtb3JlIGZyZXF1ZW50IHdoZW4gZGVwbG95
aW5nIG1hbnkgbWFjaGluZXMgYXQKdGhlIHNhbWUgdGltZSB1c2luZyB0aGUgc2FtZSBTQU4uClRo
aXMgcGF0Y2ggYWltcyB0byBmb3JjZSB0aGUgb2ZkaXNrIG1vZHVsZSB0byByZXRyeSB0aGUgb3Bl
biBvcgpyZWFkIGZ1bmN0aW9uIGZvciBuZXR3b3JrIGRpc2tzIGV4Y2x1ZGluZyBhZnRlciBpdCBm
YWlscy4gV2UgdXNlCkRFRkFVTFRfUkVUUllfVElNRU9VVCwgd2hpY2ggaXMgMTUgc2Vjb25kcyB0
byBzcGVjaWZ5IHRoZSB0aW1lIGl0J2xsCnJldHJ5IHRvIGFjY2VzcyB0aGUgZGlzayBiZWZvcmUg
aXQgZGVmaW5pdGVseSBmYWlscy4gVGhlIHRpbWVvdXQgY2FuIGJlCmNoYW5nZWQgYnkgc2V0dGlu
ZyB0aGUgZW52aXJvbm1lbnQgdmFyaWFibGUgb2ZkaXNrX3JldHJ5X3RpbWVvdXQuCklmIHRoZSBl
bnZpcm9ubWVudCB2YXJpYWJsZSBmYWlscyB0byByZWFkLCBHUlVCIHdpbGwgY29uc2lkZXIgdGhl
CmRlZmF1bHQgdmFsdWUgb2YgMTUgc2Vjb25kcy4KClNpZ25lZC1vZmYtYnk6IERpZWdvIERvbWlu
Z29zIDxkaWVnb2RvQGxpbnV4LnZuZXQuaWJtLmNvbT4KU2lnbmVkLW9mZi1ieTogTXVrZXNoIEt1
bWFyIENoYXVyYXNpeWEgPG1jaGF1cmFzQGxpbnV4LmlibS5jb20+Ci0tLQogZG9jcy9ncnViLnRl
eGkgICAgICAgICAgICAgICAgICAgfCAgOCArKysrCiBncnViLWNvcmUvZGlzay9pZWVlMTI3NS9v
ZmRpc2suYyB8IDgyICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKystCiAyIGZpbGVzIGNo
YW5nZWQsIDg4IGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZG9j
cy9ncnViLnRleGkgYi9kb2NzL2dydWIudGV4aQppbmRleCBhM2U5Y2UyZDEuLjdhMTZmOGRmNSAx
MDA2NDQKLS0tIGEvZG9jcy9ncnViLnRleGkKKysrIGIvZG9jcy9ncnViLnRleGkKQEAgLTMzMzYs
NiArMzMzNiw3IEBAIFRoZXNlIHZhcmlhYmxlcyBoYXZlIHNwZWNpYWwgbWVhbmluZyB0byBHUlVC
LgogKiBuZXRfZGVmYXVsdF9pcDo6CiAqIG5ldF9kZWZhdWx0X21hYzo6CiAqIG5ldF9kZWZhdWx0
X3NlcnZlcjo6CisqIG9mZGlza19yZXRyeV90aW1lb3V0OjoKICogcGFnZXI6OgogKiBwcmVmaXg6
OgogKiBweGVfYmxrc2l6ZTo6CkBAIC0zNzU4LDYgKzM3NTksMTMgQEAgVGhlIGRlZmF1bHQgaXMg
dGhlIHZhbHVlIG9mIEBzYW1we2NvbG9yX25vcm1hbH0gKEBweHJlZntjb2xvcl9ub3JtYWx9KS4K
IEB4cmVme05ldHdvcmt9LgogCiAKK0Bub2RlIG9mZGlza19yZXRyeV90aW1lb3V0CitAc3Vic2Vj
dGlvbiBvZmRpc2tfcmV0cnlfdGltZW91dAorCitUaGUgdGltZSBpbiBzZWNvbmRzIHRpbGwgd2hp
Y2ggdGhlIGdydWIgd2lsbCByZXRyeSB0byBvcGVuIG9yIHJlYWQgYSBkaXNrIGluCitjYXNlIG9m
IGZhaWx1cmUgdG8gZG8gc28uIFRoaXMgdmFsdWUgZGVmYXVsdHMgdG8gMTUgc2Vjb25kcy4KKwor
CiBAbm9kZSBwYWdlcgogQHN1YnNlY3Rpb24gcGFnZXIKIApkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3Jl
L2Rpc2svaWVlZTEyNzUvb2ZkaXNrLmMgYi9ncnViLWNvcmUvZGlzay9pZWVlMTI3NS9vZmRpc2su
YwppbmRleCBjNmNiYTBjOGEuLmZlMDI0MjFkZCAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2Rpc2sv
aWVlZTEyNzUvb2ZkaXNrLmMKKysrIGIvZ3J1Yi1jb3JlL2Rpc2svaWVlZTEyNzUvb2ZkaXNrLmMK
QEAgLTI0LDYgKzI0LDkgQEAKICNpbmNsdWRlIDxncnViL2llZWUxMjc1L29mZGlzay5oPgogI2lu
Y2x1ZGUgPGdydWIvaTE4bi5oPgogI2luY2x1ZGUgPGdydWIvdGltZS5oPgorI2luY2x1ZGUgPGdy
dWIvZW52Lmg+CisKKyNkZWZpbmUgUkVUUllfREVGQVVMVF9USU1FT1VUIDE1CiAKIHN0YXRpYyBj
aGFyICpsYXN0X2RldnBhdGg7CiBzdGF0aWMgZ3J1Yl9pZWVlMTI3NV9paGFuZGxlX3QgbGFzdF9p
aGFuZGxlOwpAQCAtNDUyLDcgKzQ1NSw3IEBAIGNvbXB1dGVfZGV2X3BhdGggKGNvbnN0IGNoYXIg
Km5hbWUpCiB9CiAKIHN0YXRpYyBncnViX2Vycl90Ci1ncnViX29mZGlza19vcGVuIChjb25zdCBj
aGFyICpuYW1lLCBncnViX2Rpc2tfdCBkaXNrKQorZ3J1Yl9vZmRpc2tfb3Blbl9yZWFsIChjb25z
dCBjaGFyICpuYW1lLCBncnViX2Rpc2tfdCBkaXNrKQogewogICBncnViX2llZWUxMjc1X3BoYW5k
bGVfdCBkZXY7CiAgIGNoYXIgKmRldnBhdGg7CkBAIC01MjUsNiArNTI4LDU3IEBAIGdydWJfb2Zk
aXNrX29wZW4gKGNvbnN0IGNoYXIgKm5hbWUsIGdydWJfZGlza190IGRpc2spCiAgIHJldHVybiAw
OwogfQogCitzdGF0aWMgZ3J1Yl91aW50NjRfdAorZ3J1Yl9vZmRpc2tfZGlza190aW1lb3V0IChn
cnViX2Rpc2tfdCBkaXNrKQoreworICBncnViX3VpbnQ2NF90IHJldHJ5ID0gUkVUUllfREVGQVVM
VF9USU1FT1VUOworICBjb25zdCBjaGFyICp0aW1lb3V0ID0gZ3J1Yl9lbnZfZ2V0ICgib2ZkaXNr
X3JldHJ5X3RpbWVvdXQiKTsKKyAgY29uc3QgY2hhciAqdGltZW91dF9lbmQ7CisKKyAgaWYgKGdy
dWJfc3Ryc3RyIChkaXNrLT5uYW1lLCAiZmlicmUtY2hhbm5lbEAiKSA9PSBOVUxMICYmCisgICAg
ICBncnViX3N0cnN0ciAoZGlzay0+bmFtZSwgInZmYy1jbGllbnQiKSA9PSBOVUxMICYmCisgICAg
ICBncnViX3N0cnN0ciAoZGlzay0+bmFtZSwgIm52bWUtb2YiKSAhPSBOVUxMKQorICAgIHsKKyAg
ICAgIC8qIERvIG5vdCByZXRyeSBpbiBjYXNlIG9mIG5vbi1uZXR3b3JrIGRyaXZlcyAqLworICAg
ICAgcmV0dXJuIDA7CisgICAgfQorCisgIGlmICh0aW1lb3V0ICE9IE5VTEwpCisgICAgeworICAg
ICAgIHJldHJ5ID0gZ3J1Yl9zdHJ0b3VsICh0aW1lb3V0LCAmdGltZW91dF9lbmQsIDEwKTsKKyAg
ICAgICAvLyBJZ25vcmUgYWxsIGVycm9ycyBhbmQgcmV0dXJuIGRlZmF1bHQgdGltZW91dAorICAg
ICAgIGlmIChncnViX2Vycm5vICE9IEdSVUJfRVJSX05PTkUpCisgICAgICAgICB7CisgICAgICAg
ICAgIGdydWJfZXJybm8gPSBHUlVCX0VSUl9OT05FOworICAgICAgICAgICByZXR1cm4gUkVUUllf
REVGQVVMVF9USU1FT1VUOworICAgICAgICAgfQorICAgIH0KKyAgcmV0dXJuIHJldHJ5OworfQor
CitzdGF0aWMgZ3J1Yl9lcnJfdAorZ3J1Yl9vZmRpc2tfb3BlbiAoY29uc3QgY2hhciAqbmFtZSwg
Z3J1Yl9kaXNrX3QgZGlzaykKK3sKKyAgZ3J1Yl9lcnJfdCBlcnI7CisgIGdydWJfdWludDY0X3Qg
dGltZW91dCA9IGdydWJfZ2V0X3RpbWVfbXMgKCkgKyAoZ3J1Yl9vZmRpc2tfZGlza190aW1lb3V0
IChkaXNrKSAqIDEwMDApOworICBncnViX3VpbnQxNl90IGluYyA9IDA7CisKKyAgZG8KKyAgICB7
CisgICAgICBlcnIgPSBncnViX29mZGlza19vcGVuX3JlYWwgKG5hbWUsIGRpc2spOworICAgICAg
aWYgKGdydWJfZ2V0X3RpbWVfbXMgKCkgPj0gdGltZW91dCkKKwlicmVhazsKKyAgICAgIGlmIChl
cnIgPT0gR1JVQl9FUlJfVU5LTk9XTl9ERVZJQ0UpCisgICAgICAgIHsKKyAgICAgICAgICBncnVi
X2RwcmludGYgKCJvZmRpc2siLCAiRmFpbGVkIHRvIG9wZW4gZGlzayAlcy4gUmV0cnlpbmcuLi5c
biIsIG5hbWUpOworICAgICAgICAgIGdydWJfZXJybm8gPSBHUlVCX0VSUl9OT05FOworICAgICAg
ICB9CisgICAgICAvLyBJbmNyZWFzZSBpbiB3YWl0IHRpbWUgZm9yIHN1YnNlcXVlbnQgcmVxdWVz
dHMKKyAgICAgIGdydWJfbWlsbGlzbGVlcCAoMTAwMCAqICsraW5jKTsKKyAgICB9IHdoaWxlICgx
KTsKKyAgcmV0dXJuIGVycjsKK30KKwogc3RhdGljIHZvaWQKIGdydWJfb2ZkaXNrX2Nsb3NlIChn
cnViX2Rpc2tfdCBkaXNrKQogewpAQCAtNTY4LDcgKzYyMiw3IEBAIGdydWJfb2ZkaXNrX3ByZXBh
cmUgKGdydWJfZGlza190IGRpc2ssIGdydWJfZGlza19hZGRyX3Qgc2VjdG9yKQogfQogCiBzdGF0
aWMgZ3J1Yl9lcnJfdAotZ3J1Yl9vZmRpc2tfcmVhZCAoZ3J1Yl9kaXNrX3QgZGlzaywgZ3J1Yl9k
aXNrX2FkZHJfdCBzZWN0b3IsCitncnViX29mZGlza19yZWFkX3JlYWwgKGdydWJfZGlza190IGRp
c2ssIGdydWJfZGlza19hZGRyX3Qgc2VjdG9yLAogCQkgIGdydWJfc2l6ZV90IHNpemUsIGNoYXIg
KmJ1ZikKIHsKICAgZ3J1Yl9lcnJfdCBlcnI7CkBAIC01ODcsNiArNjQxLDMwIEBAIGdydWJfb2Zk
aXNrX3JlYWQgKGdydWJfZGlza190IGRpc2ssIGdydWJfZGlza19hZGRyX3Qgc2VjdG9yLAogICBy
ZXR1cm4gMDsKIH0KIAorc3RhdGljIGdydWJfZXJyX3QKK2dydWJfb2ZkaXNrX3JlYWQgKGdydWJf
ZGlza190IGRpc2ssIGdydWJfZGlza19hZGRyX3Qgc2VjdG9yLAorCQkgIGdydWJfc2l6ZV90IHNp
emUsIGNoYXIgKmJ1ZikKK3sKKyAgZ3J1Yl9lcnJfdCBlcnI7CisgIGdydWJfdWludDY0X3QgdGlt
ZW91dCA9IGdydWJfZ2V0X3RpbWVfbXMgKCkgKyAoZ3J1Yl9vZmRpc2tfZGlza190aW1lb3V0IChk
aXNrKSAqIDEwMDApOworICBncnViX3VpbnQxNl90IGluYyA9IDA7CisKKyAgZG8KKyAgICB7Cisg
ICAgICBlcnIgPSBncnViX29mZGlza19yZWFkX3JlYWwgKGRpc2ssIHNlY3Rvciwgc2l6ZSwgYnVm
KTsKKyAgICAgIGlmIChncnViX2dldF90aW1lX21zICgpID49IHRpbWVvdXQpCisJYnJlYWs7Cisg
ICAgICBpZiAoZXJyID09IEdSVUJfRVJSX1VOS05PV05fREVWSUNFKQorICAgICAgICB7CisgICAg
ICAgICAgZ3J1Yl9kcHJpbnRmICgib2ZkaXNrIiwgIkZhaWxlZCB0byByZWFkIGRpc2sgJXMuIFJl
dHJ5aW5nLi4uXG4iLCAoY2hhciopZGlzay0+ZGF0YSk7CisgICAgICAgICAgZ3J1Yl9lcnJubyA9
IEdSVUJfRVJSX05PTkU7CisgICAgICAgIH0KKyAgICAgIC8vIEluY3JlYXNlIGluIHdhaXQgdGlt
ZSBmb3Igc3Vic2VxdWVudCByZXF1ZXN0cworICAgICAgZ3J1Yl9taWxsaXNsZWVwICgxMDAwICog
KytpbmMpOworICAgIH0gd2hpbGUgKDEpOworICByZXR1cm4gZXJyOworfQorCiBzdGF0aWMgZ3J1
Yl9lcnJfdAogZ3J1Yl9vZmRpc2tfd3JpdGUgKGdydWJfZGlza190IGRpc2ssIGdydWJfZGlza19h
ZGRyX3Qgc2VjdG9yLAogCQkgICBncnViX3NpemVfdCBzaXplLCBjb25zdCBjaGFyICpidWYpCi0t
IAoyLjQxLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
