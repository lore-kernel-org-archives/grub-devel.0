Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9DADBCA0FED
	for <grub-devel@archiver.kernel.org>; Tue,  9 Sep 2025 08:23:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uvtck-0006fz-3b; Tue, 09 Sep 2025 04:22:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uvtcf-0006fM-Ef
 for grub-devel@gnu.org; Tue, 09 Sep 2025 04:22:41 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uvtcX-0000ub-Qw
 for grub-devel@gnu.org; Tue, 09 Sep 2025 04:22:40 -0400
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5893cEcL011537;
 Tue, 9 Sep 2025 08:22:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=9dXZTm
 nw/3eyHT0uefsxR+ZORPmDOfI5UGbVXuY0h8c=; b=CmH505zj7gv4JOwx01hj3a
 9KP/vJCVfevT8lkazvygK/zuFkIEIQmqgBFKDPGpXndjSsXuBX8W+VrwJb3V/w1F
 saZLSy/atvfXRCOu4fZxch6Kxk5C4jk4HvlfRhjslghmaO3Ogw4D2Lxr98jgxHAn
 i73nuX7Qux9vFEvFCKXZ+6EeIULJuUigq5sPkHjknchjN0uoDnkW/py0MfZ8wW5r
 kTTxSs4y9sbKn41ZrLQpxPHJlHBBMg42VaLSgrwB6R9Ch2KeiB8Cmbh52yzyFQGf
 bIyECTF3HsbVcnvizogPq1lDYkFZI/mG3B3dbkXBHrGwViKJRQyvxv45/s3e/N4g
 ==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 490acqxcwy-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 09 Sep 2025 08:22:29 +0000 (GMT)
Received: from m0356516.ppops.net (m0356516.ppops.net [127.0.0.1])
 by pps.reinject (8.18.1.12/8.18.0.8) with ESMTP id 5898KOZm030952;
 Tue, 9 Sep 2025 08:22:29 GMT
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 490acqxcww-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 09 Sep 2025 08:22:29 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5896GRJb007912;
 Tue, 9 Sep 2025 08:22:28 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 49109pj5ge-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 09 Sep 2025 08:22:28 +0000
Received: from smtpav07.fra02v.mail.ibm.com (smtpav07.fra02v.mail.ibm.com
 [10.20.54.106])
 by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5898MOTt47120666
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 9 Sep 2025 08:22:24 GMT
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A9A4F2004B;
 Tue,  9 Sep 2025 08:22:24 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A1A7F20040;
 Tue,  9 Sep 2025 08:22:22 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.124.223.219])
 by smtpav07.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Tue,  9 Sep 2025 08:22:22 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3826.700.81\))
Subject: Re: [PATCH v2] kern: perform NULL check in unregister paths
 (command/extcmd)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <20250909065555.227847-1-ssrish@linux.ibm.com>
Date: Tue, 9 Sep 2025 13:52:10 +0530
Cc: grub-devel@gnu.org, daniel.kiper@oracle.com, phcoder@gmail.com,
 stefanb@linux.ibm.com, nayna@linux.ibm.com, sridharm@linux.ibm.com
Message-Id: <8894604F-F852-4EBE-A3A8-E13030661E97@linux.ibm.com>
References: <20250909065555.227847-1-ssrish@linux.ibm.com>
To: Srish Srinivasan <ssrish@linux.ibm.com>
X-Mailer: Apple Mail (2.3826.700.81)
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: WMa_F5h5FvcELUqVQyqT9jRrijteTbeb
X-Authority-Analysis: v=2.4 cv=Mp1S63ae c=1 sm=1 tr=0 ts=68bfe3c5 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=yJojWOMRYYMA:10 a=VnNF1IyMAAAA:8 a=uvUe2HJhiMFT306XSxoA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: ijzWDLGkHzgtv3fjobJhGnNXDLJp0W3e
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwOTA2MDAwMCBTYWx0ZWRfX3wHugjV5awsY
 GVH6RXKg/BsKe2nLjcJOl2dto7btJc5AWMEz2UQxr9UY5VfJH3lZMk8jG1Zj+q+81enMNjIFtQb
 DBNDI2Bu+Xij0X2EdFykWGwVGx4x3AglMn0AVwGEMyNOGnRfeaJ6UtQrw9MckL6YSlDHHF4zBWL
 R91EYA4C68f4gyY4cQe03ZF7ZjySvKp7R1A2Vu+tEWsyAKypcwwx4R11rn4SjR+b/ElzjgfFxl+
 x1QxFlkFV5KV0GcMlLmCO6v6jWM/8G0xmhRChHJ/Ep/u1EwsjS9uhNyAGbrUWgApvgbyM1ggTAV
 FgwJQh87rS6T4I4S/gV1jnba6Kvg53R9g96kuNUIA8TC7J556AGRU2Y6MGWHoFlVSJfzX/4tC1f
 dv2ZbBVz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-09-08_06,2025-09-08_02,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 clxscore=1015 phishscore=0 spamscore=0
 adultscore=0 priorityscore=1501 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2507300000 definitions=main-2509060000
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

Cgo+IE9uIDkgU2VwIDIwMjUsIGF0IDEyOjI14oCvUE0sIFNyaXNoIFNyaW5pdmFzYW4gPHNzcmlz
aEBsaW51eC5pYm0uY29tPiB3cm90ZToKPiAKPiBNYW55IG1vZHVsZXMgY2FsbCBncnViX3VucmVn
aXN0ZXJfe2NvbW1hbmQoKSwgZXh0Y21kKCl9IGZyb20KPiBHUlVCX01PRF9GSU5JKCkgd2l0aG91
dCBjaGVja2luZyBmb3IgYSBmYWlsdXJlIGluIHJlZ2lzdHJhdGlvbi4KPiBUaGlzIGNvdWxkIGxl
YWQgdG8gYSBOVUxMIHBvaW50ZXIgZGVyZWZlcmVuY2UgaW4gdW5yZWdpc3RyYXRpb24uCj4gCj4g
UGVyZm9ybSBleHBsaWNpdCBOVUxMIGNoZWNrIGluIGJvdGggdGhlIHVucmVnaXN0ZXIgaGVscGVy
cy4KPiAKPiBTaWduZWQtb2ZmLWJ5OiBTcmlzaCBTcmluaXZhc2FuIDxzc3Jpc2hAbGludXguaWJt
LmNvbT4KClJldmlld2VkLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4Lmli
bS5jb20+Cgo+IC0tLQo+IGdydWItY29yZS9jb21tYW5kcy9leHRjbWQuYyB8IDMgKysrCj4gZ3J1
Yi1jb3JlL2tlcm4vY29tbWFuZC5jICAgIHwgMyArKysKPiAyIGZpbGVzIGNoYW5nZWQsIDYgaW5z
ZXJ0aW9ucygrKQo+IAo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvY29tbWFuZHMvZXh0Y21kLmMg
Yi9ncnViLWNvcmUvY29tbWFuZHMvZXh0Y21kLmMKPiBpbmRleCBjMjM2YmUxM2EuLjdmOGNiM2Y2
NyAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUvY29tbWFuZHMvZXh0Y21kLmMKPiArKysgYi9ncnVi
LWNvcmUvY29tbWFuZHMvZXh0Y21kLmMKPiBAQCAtMTM5LDYgKzEzOSw5IEBAIGdydWJfcmVnaXN0
ZXJfZXh0Y21kX2xvY2tkb3duIChjb25zdCBjaGFyICpuYW1lLCBncnViX2V4dGNtZF9mdW5jX3Qg
ZnVuYywKPiB2b2lkCj4gZ3J1Yl91bnJlZ2lzdGVyX2V4dGNtZCAoZ3J1Yl9leHRjbWRfdCBleHQp
Cj4gewo+ICsgIGlmIChleHQgPT0gTlVMTCkKPiArICAgIHJldHVybjsKPiArCj4gICBncnViX3Vu
cmVnaXN0ZXJfY29tbWFuZCAoZXh0LT5jbWQpOwo+ICAgZ3J1Yl9mcmVlIChleHQpOwo+IH0KPiBk
aWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4vY29tbWFuZC5jIGIvZ3J1Yi1jb3JlL2tlcm4vY29t
bWFuZC5jCj4gaW5kZXggNTgxMmUxMzFjLi5hMWI0YzgxYTkgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1j
b3JlL2tlcm4vY29tbWFuZC5jCj4gKysrIGIvZ3J1Yi1jb3JlL2tlcm4vY29tbWFuZC5jCj4gQEAg
LTEwNCw2ICsxMDQsOSBAQCBncnViX3JlZ2lzdGVyX2NvbW1hbmRfbG9ja2Rvd24gKGNvbnN0IGNo
YXIgKm5hbWUsCj4gdm9pZAo+IGdydWJfdW5yZWdpc3Rlcl9jb21tYW5kIChncnViX2NvbW1hbmRf
dCBjbWQpCj4gewo+ICsgIGlmIChjbWQgPT0gTlVMTCkKPiArICAgIHJldHVybjsKPiArCj4gICBp
ZiAoKGNtZC0+cHJpbyAmIEdSVUJfQ09NTUFORF9GTEFHX0FDVElWRSkgJiYgKGNtZC0+bmV4dCkp
Cj4gICAgIGNtZC0+bmV4dC0+cHJpbyB8PSBHUlVCX0NPTU1BTkRfRkxBR19BQ1RJVkU7Cj4gICBn
cnViX2xpc3RfcmVtb3ZlIChHUlVCX0FTX0xJU1QgKGNtZCkpOwo+IC0tIAo+IDIuNTEuMAo+IAoK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
