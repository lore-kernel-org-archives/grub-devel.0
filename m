Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A23A7CA0FE9
	for <grub-devel@archiver.kernel.org>; Mon, 25 Aug 2025 11:17:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uqVBj-000838-Du; Mon, 25 Aug 2025 07:16:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uqVAr-0007Y4-Ms
 for grub-devel@gnu.org; Mon, 25 Aug 2025 07:15:42 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uqVAo-0003fP-4n
 for grub-devel@gnu.org; Mon, 25 Aug 2025 07:15:41 -0400
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 57OMHb00032447;
 Mon, 25 Aug 2025 11:15:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=GAunukOMepFTPNdro
 +3DKZx2R0akHh6rcvpMA5RSVLU=; b=Xcgz2rUV2EIaHvgFGmWV7EPQZuJMao7VK
 XVy5dSwcMvydaI4jk/kgmoBPolnGosBA0GW1tSGjiJeBn2GRpRdgrSdGQWVZ2S9P
 yTCK6ra7rMrauy+MaNF4uZ0tXNKkPtSsc7zwiEopTgvl3ynFBoH/zMVsWtdqeqEQ
 oTI6MtrPflakk7l+jXmnSktogkCSSiZShj9aQIHUuxhTLwXjEwwh5bJsu1ZY1goo
 KFYxviBxcdPDCdaqDUvYdLBWoldxCpYFAV5taCki3X3FPLzF7amQ8tjqalE6gePd
 kdLhJRYMRbSc9qCKgBHWrCTAUSAHEVfxc1vAwRSm/uXNtVRysj6Bw==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 48q557rjh7-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 25 Aug 2025 11:15:33 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 57PBCOc1017989;
 Mon, 25 Aug 2025 11:15:32 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 48qtp357c0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 25 Aug 2025 11:15:32 +0000
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com
 [10.20.54.102])
 by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 57PBFTDU41353584
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 25 Aug 2025 11:15:29 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 20CC420040;
 Mon, 25 Aug 2025 11:15:29 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 5F26120043;
 Mon, 25 Aug 2025 11:15:26 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.39.23.29])
 by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 25 Aug 2025 11:15:26 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 mlewando@redhat.com, stefanb@linux.ibm.com, avnish@linux.ibm.com,
 nayna@linux.ibm.com, ssrish@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>, sridharm@linux.ibm.com,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v9 14/21] appended signatures: Using db and dbx lists for
 signature verification
Date: Mon, 25 Aug 2025 16:38:36 +0530
Message-Id: <20250825110843.82675-15-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20250825110843.82675-1-sudhakar@linux.ibm.com>
References: <20250825110843.82675-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: 9uH6HHpvgxD9uQr3yxL0r7QOpqviZF9P
X-Proofpoint-ORIG-GUID: 9uH6HHpvgxD9uQr3yxL0r7QOpqviZF9P
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwODIzMDAyMSBTYWx0ZWRfXwcvR2DxhxKD2
 ssATpFy2kABr9xjro+rNKJ1QfjYNMjUmSTtw5LQyRI4vMFwi3t6lBxcc19wCyLA9T0iHcljMCOd
 zJ5CD65kj8U8C24nhwiKX/ZpmqZLpo7rPiue4G1l9xXD5wyNU4i/4AD7MWmkmxBljXcC1W5C6e/
 iu2Ov5qqdn82ZMmKNCwJ8EUQrdT5+WAUBb4Pjo40sjQWTNCpWCrBKAoJMo1GExYaWxzXQfki2um
 JTwFZMvJSMgYWq9XepacO1ykovKWGG4HOzRl4k81+5k394PXMPGvRK4/4lDy5ZQuZ8/FOrfMwhU
 6yffZw0orp65j3u4ABI6GK7xOGC5YGduh/Zm+Ut5KaMavw1OaC752ymldHD2toUiZtvLOrQ3IIm
 nUqzHvh2
X-Authority-Analysis: v=2.4 cv=A8ZsP7WG c=1 sm=1 tr=0 ts=68ac45d5 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=2OwXVqhp2XgA:10 a=VnNF1IyMAAAA:8 a=yPCof4ZbAAAA:8 a=BlRlUMKLR4rfvJ7WqM8A:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-08-25_05,2025-08-20_03,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.19.0-2507300000 definitions=main-2508230021
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

U2lnbmF0dXJlIHZlcmlmaWNhdGlvbjogdmVyaWZ5IHRoZSBrZXJuZWwgYWdhaW5zdCBsaXN0cyBv
ZiBoYXNoZXMKdGhhdCBhcmUgZWl0aGVyIGluIGRieCBvciBkYiBsaXN0LiBJZiBpdCBpcyBub3Qg
aW4gdGhlIGRieCBsaXN0CnRoZW4gdGhlIHRydXN0ZWQga2V5cyBmcm9tIHRoZSBkYiBsaXN0IGFy
ZSB1c2VkIHRvIHZlcmlmeSB0aGUgc2lnbmF0dXJlLgoKU2lnbmVkLW9mZi1ieTogU3VkaGFrYXIg
S3VwcHVzYW15IDxzdWRoYWthckBsaW51eC5pYm0uY29tPgpSZXZpZXdlZC1ieTogU3RlZmFuIEJl
cmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgpSZXZpZXdlZC1ieTogQXZuaXNoIENob3VoYW4g
PGF2bmlzaEBsaW51eC5pYm0uY29tPgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwu
a2lwZXJAb3JhY2xlLmNvbT4KLS0tCiBncnViLWNvcmUvY29tbWFuZHMvYXBwZW5kZWRzaWcvYXBw
ZW5kZWRzaWcuYyB8IDk0ICsrKysrKysrKysrKysrKysrKystCiAxIGZpbGUgY2hhbmdlZCwgOTMg
aW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21t
YW5kcy9hcHBlbmRlZHNpZy9hcHBlbmRlZHNpZy5jIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVu
ZGVkc2lnL2FwcGVuZGVkc2lnLmMKaW5kZXggZmFmNTRjMzc0Li44M2U5NzgxNGEgMTAwNjQ0Ci0t
LSBhL2dydWItY29yZS9jb21tYW5kcy9hcHBlbmRlZHNpZy9hcHBlbmRlZHNpZy5jCisrKyBiL2dy
dWItY29yZS9jb21tYW5kcy9hcHBlbmRlZHNpZy9hcHBlbmRlZHNpZy5jCkBAIC02ODUsNiArNjg1
LDgzIEBAIGV4dHJhY3RfYXBwZW5kZWRfc2lnbmF0dXJlIChjb25zdCBncnViX3VpbnQ4X3QgKmJ1
ZiwgZ3J1Yl9zaXplX3QgYnVmc2l6ZSwKICAgcmV0dXJuIHBhcnNlX3BrY3M3X3NpZ25lZERhdGEg
KHNpZ25lZF9kYXRhLCBhcHBlbmRlZHNpZ19wa2NzN19zaXplLCAmc2lnLT5wa2NzNyk7CiB9CiAK
K3N0YXRpYyBncnViX2Vycl90CitnZXRfYmluYXJ5X2hhc2ggKGNvbnN0IGdydWJfc2l6ZV90IGJp
bmFyeV9oYXNoX3NpemUsIGNvbnN0IGdydWJfdWludDhfdCAqZGF0YSwKKyAgICAgICAgICAgICAg
ICAgY29uc3QgZ3J1Yl9zaXplX3QgZGF0YV9zaXplLCBncnViX3VpbnQ4X3QgKmhhc2gsIGdydWJf
c2l6ZV90ICpoYXNoX3NpemUpCit7CisgIGdydWJfcGFja2VkX2d1aWRfdCBndWlkID0geyAwIH07
CisKKyAgLyogc3VwcG9ydCBTSEEyNTYsIFNIQTM4NCBhbmQgU0hBNTEyIGZvciBiaW5hcnkgaGFz
aCAqLworICBpZiAoYmluYXJ5X2hhc2hfc2l6ZSA9PSAzMikKKyAgICBncnViX21lbWNweSAoJmd1
aWQsICZHUlVCX1BLU19DRVJUX1NIQTI1Nl9HVUlELCBHUlVCX1BBQ0tFRF9HVUlEX1NJWkUpOwor
ICBlbHNlIGlmIChiaW5hcnlfaGFzaF9zaXplID09IDQ4KQorICAgIGdydWJfbWVtY3B5ICgmZ3Vp
ZCwgJkdSVUJfUEtTX0NFUlRfU0hBMzg0X0dVSUQsIEdSVUJfUEFDS0VEX0dVSURfU0laRSk7Cisg
IGVsc2UgaWYgKGJpbmFyeV9oYXNoX3NpemUgPT0gNjQpCisgICAgZ3J1Yl9tZW1jcHkgKCZndWlk
LCAmR1JVQl9QS1NfQ0VSVF9TSEE1MTJfR1VJRCwgR1JVQl9QQUNLRURfR1VJRF9TSVpFKTsKKyAg
ZWxzZQorICAgIHsKKyAgICAgIGdydWJfZHByaW50ZiAoImFwcGVuZGVkc2lnIiwgInVuc3VwcG9y
dGVkIGhhc2ggdHlwZSAoJSIgUFJJdUdSVUJfU0laRSAiKSBhbmQgIgorICAgICAgICAgICAgICAg
ICAgICAic2tpcHBlZFxuIiwgYmluYXJ5X2hhc2hfc2l6ZSk7CisgICAgICByZXR1cm4gR1JVQl9F
UlJfVU5LTk9XTl9DT01NQU5EOworICAgIH0KKworICByZXR1cm4gZ2V0X2hhc2ggKCZndWlkLCBk
YXRhLCBkYXRhX3NpemUsIGhhc2gsIGhhc2hfc2l6ZSk7Cit9CisKKy8qCisgKiBWZXJpZnkgYmlu
YXJ5IGhhc2ggYWdhaW5zdCB0aGUgZGIgYW5kIGRieCBsaXN0LgorICogVGhlIGZvbGxvd2luZyBl
cnJvcnMgY2FuIG9jY3VyOgorICogIC0gR1JVQl9FUlJfQkFEX1NJR05BVFVSRTogaW5kaWNhdGVz
IHRoYXQgdGhlIGhhc2ggaXMgaW4gZGJ4IGxpc3QuCisgKiAgLSBHUlVCX0VSUl9FT0Y6IHRoZSBo
YXNoIGNvdWxkIG5vdCBiZSBmb3VuZCBpbiB0aGUgZGIgYW5kIGRieCBsaXN0LgorICogIC0gR1JV
Ql9FUlJfTk9ORTogdGhlIGhhc2ggaXMgZm91bmQgaW4gZGIgbGlzdC4KKyAqLworc3RhdGljIGdy
dWJfZXJyX3QKK3ZlcmlmeV9iaW5hcnlfaGFzaCAoY29uc3QgZ3J1Yl91aW50OF90ICpkYXRhLCBj
b25zdCBncnViX3NpemVfdCBkYXRhX3NpemUpCit7CisgIGdydWJfZXJyX3QgcmMgPSBHUlVCX0VS
Ul9OT05FOworICBncnViX3VpbnQzMl90IGk7CisgIGdydWJfc2l6ZV90IGhhc2hfc2l6ZSA9IDA7
CisgIGdydWJfdWludDhfdCBoYXNoW01BWF9IQVNIX1NJWkVdID0geyAwIH07CisKKyAgZm9yIChp
ID0gMDsgaSA8IGRieC5oYXNoX2VudHJpZXM7IGkrKykKKyAgICB7CisgICAgICBpZiAoZGJ4Lmhh
c2hlc1tpXSA9PSBOVUxMKQorICAgICAgICBjb250aW51ZTsKKworICAgICAgcmMgPSBnZXRfYmlu
YXJ5X2hhc2ggKGRieC5oYXNoX3NpemVbaV0sIGRhdGEsIGRhdGFfc2l6ZSwgaGFzaCwgJmhhc2hf
c2l6ZSk7CisgICAgICBpZiAocmMgIT0gR1JVQl9FUlJfTk9ORSkKKyAgICAgICAgY29udGludWU7
CisKKyAgICAgIGlmIChoYXNoX3NpemUgPT0gZGJ4Lmhhc2hfc2l6ZVtpXSAmJgorICAgICAgICAg
IGdydWJfbWVtY21wIChkYnguaGFzaGVzW2ldLCBoYXNoLCBoYXNoX3NpemUpID09IDApCisgICAg
ICAgIHsKKyAgICAgICAgICBncnViX2RwcmludGYgKCJhcHBlbmRlZHNpZyIsICJ0aGUgaGFzaCAo
JTAyeCUwMnglMDJ4JTAyeCkgaXMgcHJlc2VudCBpbiB0aGUgZGJ4IGxpc3RcbiIsCisgICAgICAg
ICAgICAgICAgICAgICAgICBoYXNoWzBdLCBoYXNoWzFdLCBoYXNoWzJdLCBoYXNoWzNdKTsKKyAg
ICAgICAgICByZXR1cm4gR1JVQl9FUlJfQkFEX1NJR05BVFVSRTsKKyAgICAgICAgfQorICAgIH0K
KworICBmb3IgKGkgPSAwOyBpIDwgZGIuaGFzaF9lbnRyaWVzOyBpKyspCisgICAgeworICAgICAg
aWYgKGRiLmhhc2hlc1tpXSA9PSBOVUxMKQorICAgICAgICBjb250aW51ZTsKKworICAgICAgcmMg
PSBnZXRfYmluYXJ5X2hhc2ggKGRiLmhhc2hfc2l6ZVtpXSwgZGF0YSwgZGF0YV9zaXplLCBoYXNo
LCAmaGFzaF9zaXplKTsKKyAgICAgIGlmIChyYyAhPSBHUlVCX0VSUl9OT05FKQorICAgICAgICBj
b250aW51ZTsKKworICAgICAgaWYgKGhhc2hfc2l6ZSA9PSBkYi5oYXNoX3NpemVbaV0gJiYKKyAg
ICAgICAgICBncnViX21lbWNtcCAoZGIuaGFzaGVzW2ldLCBoYXNoLCBoYXNoX3NpemUpID09IDAp
CisgICAgICAgIHsKKyAgICAgICAgICBncnViX2RwcmludGYgKCJhcHBlbmRlZHNpZyIsICJ2ZXJp
ZmllZCB3aXRoIGEgdHJ1c3RlZCBoYXNoICglMDJ4JTAyeCUwMnglMDJ4KVxuIiwKKyAgICAgICAg
ICAgICAgICAgICAgICAgIGhhc2hbMF0sIGhhc2hbMV0sIGhhc2hbMl0sIGhhc2hbM10pOworICAg
ICAgICAgIHJldHVybiBHUlVCX0VSUl9OT05FOworICAgICAgICB9CisgICAgfQorCisgIHJldHVy
biBHUlVCX0VSUl9FT0Y7Cit9CisKIC8qCiAgKiBHaXZlbiBhIGhhc2ggdmFsdWUgJ2h2YWwnLCBv
ZiBoYXNoIHNwZWNpZmljYXRpb24gJ2hhc2gnLCBwcmVwYXJlCiAgKiB0aGUgUy1leHByZXNzaW9u
cyAoc2V4cCkgYW5kIHBlcmZvcm0gdGhlIHNpZ25hdHVyZSB2ZXJpZmljYXRpb24uCkBAIC03Mjks
NyArODA2LDcgQEAgZ3J1Yl92ZXJpZnlfYXBwZW5kZWRfc2lnbmF0dXJlIChjb25zdCBncnViX3Vp
bnQ4X3QgKmJ1ZiwgZ3J1Yl9zaXplX3QgYnVmc2l6ZSkKICAgc3RydWN0IHBrY3M3X3NpZ25lcklu
Zm8gKnNpOwogICBncnViX3VpbnQzMl90IGk7CiAKLSAgaWYgKCFkYi5jZXJ0X2VudHJpZXMpCisg
IGlmICghZGIuY2VydF9lbnRyaWVzICYmICFkYi5oYXNoX2VudHJpZXMpCiAgICAgcmV0dXJuIGdy
dWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9TSUdOQVRVUkUsICJubyB0cnVzdGVkIGtleXMgdG8gdmVy
aWZ5IGFnYWluc3QiKTsKIAogICBlcnIgPSBleHRyYWN0X2FwcGVuZGVkX3NpZ25hdHVyZSAoYnVm
LCBidWZzaXplLCAmc2lnKTsKQEAgLTczOSw2ICs4MTYsMjEgQEAgZ3J1Yl92ZXJpZnlfYXBwZW5k
ZWRfc2lnbmF0dXJlIChjb25zdCBncnViX3VpbnQ4X3QgKmJ1ZiwgZ3J1Yl9zaXplX3QgYnVmc2l6
ZSkKICAgYXBwZW5kX3NpZ19sZW4gPSBzaWcuc2lnbmF0dXJlX2xlbjsKICAgZGF0YXNpemUgPSBi
dWZzaXplIC0gc2lnLnNpZ25hdHVyZV9sZW47CiAKKyAgLyoKKyAgICogSWYgc2lnbmF0dXJlIHZl
cmlmaWNhdGlvbiBpcyBlbmFibGVkIHdpdGggZHluYW1pYyBrZXkgbWFuYWdlbWVudCBtb2RlLAor
ICAgKiBWZXJpZnkgYmluYXJ5IGhhc2ggYWdhaW5zdCB0aGUgZGIgYW5kIGRieCBsaXN0LgorICAg
Ki8KKyAgaWYgKGdydWJfcGtzX2tleXN0b3JlLnVzZV9rZXlzdG9yZSA9PSB0cnVlKQorICAgIHsK
KyAgICAgIGVyciA9IHZlcmlmeV9iaW5hcnlfaGFzaCAoYnVmLCBkYXRhc2l6ZSk7CisgICAgICBp
ZiAoZXJyID09IEdSVUJfRVJSX0JBRF9TSUdOQVRVUkUpCisgICAgICAgIHsKKyAgICAgICAgICBw
a2NzN19zaWduZWREYXRhX3JlbGVhc2UgKCZzaWcucGtjczcpOworICAgICAgICAgIHJldHVybiBn
cnViX2Vycm9yIChlcnIsCisgICAgICAgICAgICAgICAgICAgICAgICAgICAgICJmYWlsZWQgdG8g
dmVyaWZ5IHRoZSBiaW5hcnkgaGFzaCBhZ2FpbnN0IGEgdHJ1c3RlZCBiaW5hcnkgaGFzaCIpOwor
ICAgICAgICB9CisgICAgfQorCiAgIC8qIFZlcmlmeSBzaWduYXR1cmUgdXNpbmcgdHJ1c3RlZCBr
ZXlzIGZyb20gZGIgbGlzdC4gKi8KICAgZm9yIChpID0gMDsgaSA8IHNpZy5wa2NzNy5zaWduZXJJ
bmZvX2NvdW50OyBpKyspCiAgICAgewotLSAKMi4zOS41IChBcHBsZSBHaXQtMTU0KQoKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
