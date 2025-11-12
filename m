Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2AB90CCFA1A
	for <grub-devel@archiver.kernel.org>; Wed, 12 Nov 2025 10:40:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vJ8Fy-0007nE-Vm; Wed, 12 Nov 2025 05:39:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vJ8CS-0006bi-E4
 for grub-devel@gnu.org; Wed, 12 Nov 2025 05:35:47 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vJ8CQ-0004ZB-Ho
 for grub-devel@gnu.org; Wed, 12 Nov 2025 05:35:40 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5ABMGmZW032510;
 Wed, 12 Nov 2025 10:35:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=hIL8cY
 Eoz9K5zOk18fv/DHre/ftFTrR2mPAOiHUU0Nc=; b=JRDSrT6YO7tSAXJ6ueyAIm
 HevsS3igAytEXPPS96phfy1OgEbYWM8StFnPXtEThuACF2m2oazg97Vsk6pyjfUT
 Z5Z/4QFkyOVzi03Mm9WSZXyopVbu+gdA5eF3BzHFX5KVwHvtwSrn5Q19s3m7o+iq
 bXXbsrBtNOEnmMhWLcX8I9qtgUXXOa91xw3Nq8GYkyxUkYmm6KTBw6plIDGjQKl+
 h2BAjYwlmP0CQhxWjRx1AtiF3Te838vGx9kPIP5YqBlU2x27fUSRidF/OAKzXagN
 7ua1nMu8xg4KB62Zpjb7O6BcVw4Hf2a/f3oVIczpmvFi9NL4uz5FQRp3PrqNlEfg
 ==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4a9wgx0k6x-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 12 Nov 2025 10:35:37 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5AC9shd6028978;
 Wed, 12 Nov 2025 10:35:36 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4aag6sft47-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 12 Nov 2025 10:35:36 +0000
Received: from smtpav07.fra02v.mail.ibm.com (smtpav07.fra02v.mail.ibm.com
 [10.20.54.106])
 by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5ACAZWSY48890256
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 12 Nov 2025 10:35:33 GMT
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D2DE42004E;
 Wed, 12 Nov 2025 10:35:32 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 0479220040;
 Wed, 12 Nov 2025 10:35:32 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.124.218.51])
 by smtpav07.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Wed, 12 Nov 2025 10:35:31 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.200.81.1.6\))
Subject: Re: [PATCH 4/4] osdep/linux/getroot: add missing strdup failure checks
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <20251110145722.55123-5-avnish@linux.ibm.com>
Date: Wed, 12 Nov 2025 16:05:19 +0530
Cc: daniel.kiper@oracle.com, Avnish Chouhan <avnish@linux.ibm.com>
Message-Id: <918A382F-FBB4-4E8B-AABE-3A6C90D45056@linux.ibm.com>
References: <20251110145722.55123-1-avnish@linux.ibm.com>
 <20251110145722.55123-5-avnish@linux.ibm.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3864.200.81.1.6)
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: CWD-oKtB80vFzT2_SKyflwCoRPvYQAa2
X-Proofpoint-ORIG-GUID: CWD-oKtB80vFzT2_SKyflwCoRPvYQAa2
X-Authority-Analysis: v=2.4 cv=VMPQXtPX c=1 sm=1 tr=0 ts=691462f9 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=6UeiqGixMTsA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=mDV3o1hIAAAA:8 a=VnNF1IyMAAAA:8 a=VYVXaSGEwdn_ZjvDJXcA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTA4MDAyMiBTYWx0ZWRfXy789kjwlJs5c
 JxmugOdwQ0aYY8wn3VV8lOqsJBXkck5LdIVaGt/3DUjlMaVXEPRWOu2AJ8dASxofFqR9jDfrdQY
 AzJ5JPLBT6t/+KgcNZQXz/trVLlMi7KzZLVxxPh1THMd/OQOn0/1R8Hr5L5JVHTfpFzBQEWVfEJ
 mDAPQe79DqzIKwxz48cBpgnxdatAVcywK5wlp9Jc4M8SEYCdbUwFAzlm65SB91FMj0IHKZmPYZa
 K6qIaszJpvqlp9z6fIwpoWdiEwqKQU+4ePPFNSPEvvM+ef8WlCtSDi0gJdvU2aY4B8mbAHoyQou
 +jvCxjgvLjufRSApCwOYO266c3KDCvPy9/8kXGMH1ExI8ji2l7XCpc1egidRscOpQM9tuQZFy1w
 mUNylKb1/n92QUFljWhFJLgo4GMIig==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-12_03,2025-11-11_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 lowpriorityscore=0 bulkscore=0
 clxscore=1015 phishscore=0 spamscore=0 malwarescore=0 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2510240000
 definitions=main-2511080022
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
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

Cgo+IE9uIDEwIE5vdiAyMDI1LCBhdCA4OjI34oCvUE0sIEF2bmlzaCBDaG91aGFuIDxhdm5pc2hA
bGludXguaWJtLmNvbT4gd3JvdGU6Cj4gCj4gQWRkaW5nIGEgZmFpbHVyZSBjaGVjayBpbiBzdHJk
dXAuIElmIHN0cmR1cCgpIGZhaWxzLAo+IGl0IHJldHVybnMgTlVMTCBhbmQgcGFzc2luZyBOVUxM
IHRvIGEgc3RyY2hyKCkgY2FuCj4gbGVhZCB0byBzZWdtZW50YXRpb24gZmF1bHRzIG9yIHVuZGVm
aW5lZCBiZWhhdmlvci4KPiAKPiBTaWduZWQtb2ZmLWJ5OiBBdm5pc2ggQ2hvdWhhbiA8YXZuaXNo
QGxpbnV4LmlibS5jb20+CgpSZXZpZXdlZC1ieTogU3VkaGFrYXIgS3VwcHVzYW15IDxzdWRoYWth
ckBsaW51eC5pYm0uY29tPgoKVGhhbmtzLApTdWRoYWthciAgCj4gLS0tCj4gZ3J1Yi1jb3JlL29z
ZGVwL2xpbnV4L2dldHJvb3QuYyB8IDEwICsrKysrKysrKysKPiAxIGZpbGUgY2hhbmdlZCwgMTAg
aW5zZXJ0aW9ucygrKQo+IAo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvb3NkZXAvbGludXgvZ2V0
cm9vdC5jIGIvZ3J1Yi1jb3JlL29zZGVwL2xpbnV4L2dldHJvb3QuYwo+IGluZGV4IDM4ZmUxMTAu
LmQ3MWMzNzMgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL29zZGVwL2xpbnV4L2dldHJvb3QuYwo+
ICsrKyBiL2dydWItY29yZS9vc2RlcC9saW51eC9nZXRyb290LmMKPiBAQCAtOTkxLDYgKzk5MSw4
IEBAIGdydWJfdXRpbF9nZXRfcmFpZF9ncnViX2RldiAoY29uc3QgY2hhciAqb3NfZGV2KQo+ICAg
ICAgIGNoYXIgKnAsICpxOwo+IAo+ICAgICAgIHAgPSBzdHJkdXAgKG9zX2RldiArIHNpemVvZiAo
Ii9kZXYvbWRfZCIpIC0gMSk7Cj4gKyAgICAgIGlmIChwID09IE5VTEwpCj4gKyAgICAgICAgcmV0
dXJuIE5VTEw7Cj4gCj4gICAgICAgcSA9IHN0cmNociAocCwgJ3AnKTsKPiAgICAgICBpZiAocSkK
PiBAQCAtMTAwNiw2ICsxMDA4LDggQEAgZ3J1Yl91dGlsX2dldF9yYWlkX2dydWJfZGV2IChjb25z
dCBjaGFyICpvc19kZXYpCj4gICAgICAgY2hhciAqcCwgKnE7Cj4gCj4gICAgICAgcCA9IHN0cmR1
cCAob3NfZGV2ICsgc2l6ZW9mICgiL2Rldi9tZC9kIikgLSAxKTsKPiArICAgICAgaWYgKHAgPT0g
TlVMTCkKPiArICAgICAgICByZXR1cm4gTlVMTDsKPiAKPiAgICAgICBxID0gc3RyY2hyIChwLCAn
cCcpOwo+ICAgICAgIGlmIChxKQo+IEBAIC0xMDE5LDYgKzEwMjMsOCBAQCBncnViX3V0aWxfZ2V0
X3JhaWRfZ3J1Yl9kZXYgKGNvbnN0IGNoYXIgKm9zX2RldikKPiAgICAgICBjaGFyICpwICwgKnE7
Cj4gCj4gICAgICAgcCA9IHN0cmR1cCAob3NfZGV2ICsgc2l6ZW9mICgiL2Rldi9tZCIpIC0gMSk7
Cj4gKyAgICAgIGlmIChwID09IE5VTEwpCj4gKyAgICAgICAgcmV0dXJuIE5VTEw7Cj4gCj4gICAg
ICAgcSA9IHN0cmNociAocCwgJ3AnKTsKPiAgICAgICBpZiAocSkKPiBAQCAtMTAzMiw2ICsxMDM4
LDggQEAgZ3J1Yl91dGlsX2dldF9yYWlkX2dydWJfZGV2IChjb25zdCBjaGFyICpvc19kZXYpCj4g
ICAgICAgY2hhciAqcCAsICpxOwo+IAo+ICAgICAgIHAgPSBzdHJkdXAgKG9zX2RldiArIHNpemVv
ZiAoIi9kZXYvbWQvIikgLSAxKTsKPiArICAgICAgaWYgKHAgPT0gTlVMTCkKPiArICAgICAgICBy
ZXR1cm4gTlVMTDsKPiAKPiAgICAgICBxID0gc3RyY2hyIChwLCAncCcpOwo+ICAgICAgIGlmIChx
KQo+IEBAIC0xMDQ2LDYgKzEwNTQsOCBAQCBncnViX3V0aWxfZ2V0X3JhaWRfZ3J1Yl9kZXYgKGNv
bnN0IGNoYXIgKm9zX2RldikKPiAgICAgICBjaGFyICpwICwgKnE7Cj4gCj4gICAgICAgcCA9IHN0
cmR1cCAob3NfZGV2ICsgc2l6ZW9mICgiL2Rldi9tZC8iKSAtIDEpOwo+ICsgICAgICBpZiAocCA9
PSBOVUxMKQo+ICsgICAgICAgIHJldHVybiBOVUxMOwo+IAo+ICAgICAgIHEgPSBzdHJjaHIgKHAs
ICdwJyk7Cj4gICAgICAgaWYgKHEpCj4gLS0gCj4gMi40Ny4xCj4gCj4gCj4gX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KPiBHcnViLWRldmVsIG1haWxpbmcg
bGlzdAo+IEdydWItZGV2ZWxAZ251Lm9yZwo+IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2dydWItZGV2ZWwKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
