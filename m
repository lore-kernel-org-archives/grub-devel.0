Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8E912CDD541
	for <grub-devel@archiver.kernel.org>; Wed, 18 Sep 2024 15:23:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sqwVs-0003DH-6l; Wed, 18 Sep 2024 11:22:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1sqwVr-0003D3-8O
 for grub-devel@gnu.org; Wed, 18 Sep 2024 11:22:39 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1sqwVb-0004SA-MA
 for grub-devel@gnu.org; Wed, 18 Sep 2024 11:22:38 -0400
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 48IEZGmW032717;
 Wed, 18 Sep 2024 15:22:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=
 message-id:date:mime-version:subject:to:cc:references:from
 :in-reply-to:content-type:content-transfer-encoding; s=pp1; bh=o
 YKJbU1ksfkml7iavrztIgD2MROmGUYUr2IKSgPaqh4=; b=sYlwA9bmsFZ2Fe38x
 Xms57VwQC8W+LyQz4YR9aho1qXOxxWDK48fTrp9qiPUo5aT10iZqs4QN7reSSmh5
 Th0OopogsiJrqfIcamK0HBmFDXqDxLqe1m0OHD0GC/65dVGq2mvgVBqo5LO4/Kkb
 9A21RE+RMDlLDNZ/pW9PQrxwyOybJkKIua6IZuj1Ivi+D/gJ+O1aTKo3QYYQSFj9
 mcjCsEx17uv3YoErfZrCysf09inpAI8Ie77L/A2YEZhPBiEremDMhl4F3uOCba1t
 pdmoqIuuI+LQr4NR/0l5csnjFyf+MIiAJ6hK5UhM6SOdBHgLOlLBNve18hSd9KeY
 ePEyQ==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 41pht8p5y4-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 18 Sep 2024 15:22:21 +0000 (GMT)
Received: from m0353725.ppops.net (m0353725.ppops.net [127.0.0.1])
 by pps.reinject (8.18.0.8/8.18.0.8) with ESMTP id 48IFMKCx010012;
 Wed, 18 Sep 2024 15:22:20 GMT
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 41pht8p5xw-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 18 Sep 2024 15:22:20 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 48ID29ud002338;
 Wed, 18 Sep 2024 15:22:19 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 41nmtuv4bd-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 18 Sep 2024 15:22:19 +0000
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com
 [10.241.53.105])
 by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 48IFMJdo36831686
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 18 Sep 2024 15:22:19 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 180F55805E;
 Wed, 18 Sep 2024 15:22:19 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 7ADFA58043;
 Wed, 18 Sep 2024 15:22:16 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 18 Sep 2024 15:22:16 +0000 (GMT)
Message-ID: <45528d55-0471-433f-804e-d0f4ee216f64@linux.ibm.com>
Date: Wed, 18 Sep 2024 11:22:16 -0400
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v19 22/33] key_protector: Add TPM2 Key Protector
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Vladimir Serbinenko <phcoder@gmail.com>
References: <20240906091125.11570-1-glin@suse.com>
 <20240906091125.11570-23-glin@suse.com>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20240906091125.11570-23-glin@suse.com>
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: vMYD56Ybnh_91hZPRgX3tArmNx9qD29f
X-Proofpoint-ORIG-GUID: gDqZJq4OFdDLsOIoRqi5v7bslaZvHpbB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.60.29
 definitions=2024-09-18_10,2024-09-18_01,2024-09-02_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0
 phishscore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 mlxlogscore=999 mlxscore=0 clxscore=1015 malwarescore=0 spamscore=0
 impostorscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2408220000 definitions=main-2409180098
Received-SPF: pass client-ip=148.163.158.5; envelope-from=stefanb@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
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

CgpPbiA5LzYvMjQgNToxMSBBTSwgR2FyeSBMaW4gdmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4gRnJv
bTogSGVybmFuIEdhdHRhIDxoZWdhdHRhQGxpbnV4Lm1pY3Jvc29mdC5jb20+Cj4gCj4gVGhlIFRQ
TTIga2V5IHByb3RlY3RvciBpcyBhIG1vZHVsZSB0aGF0IGVuYWJsZXMgdGhlIGF1dG9tYXRpYyBy
ZXRyaWV2YWwKPiBvZiBhIGZ1bGx5LWVuY3J5cHRlZCBkaXNrJ3MgdW5sb2NraW5nIGtleSBmcm9t
IGEgVFBNIDIuMC4KPiAKPiBUaGUgdGhlb3J5IG9mIG9wZXJhdGlvbiBpcyBzdWNoIHRoYXQgdGhl
IG1vZHVsZSBhY2NlcHRzIHZhcmlvdXMKPiBhcmd1bWVudHMsIG1vc3Qgb2Ygd2hpY2ggYXJlIG9w
dGlvbmFsIGFuZCB0aGVyZWZvcmUgcG9zc2VzcyByZWFzb25hYmxlCj4gZGVmYXVsdHMuIE9uZSBv
ZiB0aGVzZSBhcmd1bWVudHMgaXMgdGhlIGtleWZpbGUvdHBtMmtleSBwYXJhbWV0ZXIsIHdoaWNo
Cj4gaXMgbWFuZGF0b3J5LiBUaGVyZSBhcmUgdHdvIHN1cHBvcnRlZCBrZXkgZm9ybWF0czoKPiAK
Cj4gK30KPiArCj4gK2dydWJfZXJyX3QKPiArZ3J1Yl90cG0yX3Byb3RlY3Rvcl9wYXJzZV90cG1f
aGFuZGxlIChjb25zdCBjaGFyICp2YWx1ZSwgVFBNX0hBTkRMRV90ICpoYW5kbGUpCj4gK3sKPiAr
ICBncnViX3VpbnQ2NF90IG51bTsKPiArICBjb25zdCBjaGFyICpzdHJfZW5kOwo+ICsKPiArICBn
cnViX2Vycm5vID0gR1JVQl9FUlJfTk9ORTsKPiArICBudW0gPSBncnViX3N0cnRvdWwgKHZhbHVl
LCAmc3RyX2VuZCwgMCk7Cj4gKyAgaWYgKCp2YWx1ZSA9PSAnXDAnIHx8ICpzdHJfZW5kICE9ICdc
MCcpCj4gKyAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX05VTUJFUiwgIlRQTSBo
YW5kbGUgdmFsdWUgJyVzJyBpcyBub3QgYSBudW1iZXIiLCB2YWx1ZSk7Cj4gKwo+ICsgIGlmIChu
dW0gPiBHUlVCX1VJTlRfTUFYKQo+ICsgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX09V
VF9PRl9SQU5HRSwgIlZhbHVlICVsdSBpcyB0b28gbGFyZ2UgdG8gYmUgYSBUUE0gaGFuZGxlLCBU
UE0gaGFuZGxlcyBhcmUgdW5zaWduZWQgMzItYml0IGludGVnZXJzIiwgbnVtKTsKCmNvbW1hbmRz
L3RwbTJfa2V5X3Byb3RlY3Rvci9hcmdzLmM6IEluIGZ1bmN0aW9uIArigJhncnViX3RwbTJfcHJv
dGVjdG9yX3BhcnNlX3RwbV9oYW5kbGXigJk6CmNvbW1hbmRzL3RwbTJfa2V5X3Byb3RlY3Rvci9h
cmdzLmM6MTI0OjU2OiBlcnJvcjogZm9ybWF0IOKAmCVsdeKAmSBleHBlY3RzIAphcmd1bWVudCBv
ZiB0eXBlIOKAmGxvbmcgdW5zaWduZWQgaW504oCZLCBidXQgYXJndW1lbnQgMyBoYXMgdHlwZSAK
4oCYZ3J1Yl91aW50NjRfdOKAmSB7YWthIOKAmGxvbmcgbG9uZyB1bnNpZ25lZCBpbnTigJl9IFst
V2Vycm9yPWZvcm1hdD1dCiAgIDEyNCB8ICAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJf
T1VUX09GX1JBTkdFLCAiVmFsdWUgJWx1IGlzIHRvbyAKbGFyZ2UgdG8gYmUgYSBUUE0gaGFuZGxl
LCBUUE0gaGFuZGxlcyBhcmUgdW5zaWduZWQgMzItYml0IGludGVnZXJzIiwgbnVtKTsKICAgICAg
IHwgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICB+
fl4gCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICB+fn4KICAgICAgIHwgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgIHwgCiAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICB8CiAgICAgICB8ICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBsb25n
IAp1bnNpZ25lZCBpbnQgCmdydWJfdWludDY0X3Qge2FrYSBsb25nIGxvbmcgdW5zaWduZWQgaW50
fQogICAgICAgfCAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICVsbHUKY2MxOiBhbGwgd2FybmluZ3MgYmVpbmcgdHJlYXRlZCBhcyBlcnJvcnMKCgpD
aGFuZ2luZyB0aGlzIHRvICVsbHUgbGVhZHMgdG86CgpncnViLWNvcmUvY29tbWFuZHMvdHBtMl9r
ZXlfcHJvdGVjdG9yL2FyZ3MuYzogSW4gZnVuY3Rpb24gCuKAmGdydWJfdHBtMl9wcm90ZWN0b3Jf
cGFyc2VfdHBtX2hhbmRsZeKAmToKZ3J1Yi1jb3JlL2NvbW1hbmRzL3RwbTJfa2V5X3Byb3RlY3Rv
ci9hcmdzLmM6MTI0OjU3OiBlcnJvcjogZm9ybWF0IArigJglbGx14oCZIGV4cGVjdHMgYXJndW1l
bnQgb2YgdHlwZSDigJhsb25nIGxvbmcgdW5zaWduZWQgaW504oCZLCBidXQgYXJndW1lbnQgMyAK
aGFzIHR5cGUg4oCYZ3J1Yl91aW50NjRfdOKAmSB7YWthIOKAmGxvbmcgdW5zaWduZWQgaW504oCZ
fSBbLVdlcnJvcj1mb3JtYXQ9XQogICAxMjQgfCAgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJf
RVJSX09VVF9PRl9SQU5HRSwgIlZhbHVlICVsbHUgaXMgCnRvbyBsYXJnZSB0byBiZSBhIFRQTSBo
YW5kbGUsIFRQTSBoYW5kbGVzIGFyZSB1bnNpZ25lZCAzMi1iaXQgaW50ZWdlcnMiLCAKbnVtKTsK
ICAgICAgIHwgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICB+fn5eIAogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgIH5+fgogICAgICAgfCAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHwgCiAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgfAog
ICAgICAgfCAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgIGxvbmcgCmxvbmcgdW5zaWduZWQgaW50IApncnViX3VpbnQ2NF90IHtha2EgbG9uZyB1
bnNpZ25lZCBpbnR9CiAgICAgICB8ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgJWx1CmNjMTogYWxsIHdhcm5pbmdzIGJlaW5nIHRyZWF0ZWQgYXMg
ZXJyb3JzCgoKQ2FuJ3Qgd2luIC4gVGhpcyB3b3JrczoKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUv
Y29tbWFuZHMvdHBtMl9rZXlfcHJvdGVjdG9yL2FyZ3MuYyAKYi9ncnViLWNvcmUvY29tbWFuZHMv
dHBtMl9rZXlfcHJvdGVjdG9yL2FyZ3MuYwppbmRleCBjNThjYmUzMDcuLjc0OWRiODFhNSAxMDA2
NDQKLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL3RwbTJfa2V5X3Byb3RlY3Rvci9hcmdzLmMKKysr
IGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL3RwbTJfa2V5X3Byb3RlY3Rvci9hcmdzLmMKQEAgLTEyMSw3
ICsxMjEsNyBAQCBncnViX3RwbTJfcHJvdGVjdG9yX3BhcnNlX3RwbV9oYW5kbGUgKGNvbnN0IGNo
YXIgCip2YWx1ZSwgVFBNX0hBTkRMRV90ICpoYW5kbGUpCiAgICAgIHJldHVybiBncnViX2Vycm9y
IChHUlVCX0VSUl9CQURfTlVNQkVSLCAiVFBNIGhhbmRsZSB2YWx1ZSAnJXMnIGlzIApub3QgYSBu
dW1iZXIiLCB2YWx1ZSk7CgogICAgaWYgKG51bSA+IEdSVUJfVUlOVF9NQVgpCi0gICAgcmV0dXJu
IGdydWJfZXJyb3IgKEdSVUJfRVJSX09VVF9PRl9SQU5HRSwgIlZhbHVlICVsdSBpcyB0b28gbGFy
Z2UgCnRvIGJlIGEgVFBNIGhhbmRsZSwgVFBNIGhhbmRsZXMgYXJlIHVuc2lnbmVkIDMyLWJpdCBp
bnRlZ2VycyIsIG51bSk7CisgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX09VVF9PRl9S
QU5HRSwgIlZhbHVlICVsdSBpcyB0b28gbGFyZ2UgCnRvIGJlIGEgVFBNIGhhbmRsZSwgVFBNIGhh
bmRsZXMgYXJlIHVuc2lnbmVkIDMyLWJpdCBpbnRlZ2VycyIsICh1bnNpZ25lZCAKbG9uZyludW0p
OwoKICAgICpoYW5kbGUgPSAoVFBNX0hBTkRMRV90KSBudW07CgoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1
Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dy
dWItZGV2ZWwK
