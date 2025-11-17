Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 89A9FCE8D6B
	for <grub-devel@archiver.kernel.org>; Mon, 17 Nov 2025 11:40:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vKxan-00038F-6p; Mon, 17 Nov 2025 06:40:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vKxag-00036T-SP
 for grub-devel@gnu.org; Mon, 17 Nov 2025 06:40:15 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vKxae-0002D2-PF
 for grub-devel@gnu.org; Mon, 17 Nov 2025 06:40:14 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5AGLjIML002633;
 Mon, 17 Nov 2025 11:40:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=g9l4bW
 FiXiIor7yWZ72dVJzsIDLGFxU/ZdolQ8m/+yI=; b=ZeFxUNOPCocCH80f2r3SeI
 IqlWpa3qkAtnKV7B/Hm4Eq1odeJWk6/OURBCil0vPn93vXvIezmvXMTpLRYBILuA
 DT4YzS4X5ZkpcLgKmPwrQq4tDOFbTbuZHO1xvUocKkNAh4GCjEzBNWTMHgHAiMXA
 Mz09lUdfG5/pwSImSpZqLstfEdLHg+5n24C3BtvJFQu2H67tu2mX5tHpsmlOIp9b
 Dripb99pHXM8OhbXFa9JCA5R94t/TzSWbYD04kx7cbu1dGXsjMWSuCjpeCgazKFz
 pf47G29A24moH+U65oO6Pkmjxw5/KRbVIb3rjwNGjPbPZqoPumCXOZzRvdIoenxQ
 ==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4aejk15u82-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 17 Nov 2025 11:40:09 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5AH8xsGS017335;
 Mon, 17 Nov 2025 11:40:08 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4af6j1d7au-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 17 Nov 2025 11:40:08 +0000
Received: from smtpav05.fra02v.mail.ibm.com (smtpav05.fra02v.mail.ibm.com
 [10.20.54.104])
 by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5AHBe67Q40304988
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 17 Nov 2025 11:40:06 GMT
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 6024120040;
 Mon, 17 Nov 2025 11:40:06 +0000 (GMT)
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 074CF2004B;
 Mon, 17 Nov 2025 11:40:05 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.124.213.119])
 by smtpav05.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Mon, 17 Nov 2025 11:40:04 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.200.81.1.6\))
Subject: Re: [PATCH 1/2] mmap/mmap: Fix resource leak
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <20251117071115.4029271-2-alec.r.brown@oracle.com>
Date: Mon, 17 Nov 2025 17:09:52 +0530
Cc: Alec Brown <alec.r.brown@oracle.com>, daniel.kiper@oracle.com,
 lidong.chen@oracle.com, ross.philipson@oracle.com
Message-Id: <731C7BD5-22E9-4EAF-932F-0F2D239680E6@linux.ibm.com>
References: <20251117071115.4029271-1-alec.r.brown@oracle.com>
 <20251117071115.4029271-2-alec.r.brown@oracle.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3864.200.81.1.6)
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=C/nkCAP+ c=1 sm=1 tr=0 ts=691b0999 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=6UeiqGixMTsA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=mDV3o1hIAAAA:8 a=yPCof4ZbAAAA:8 a=VnNF1IyMAAAA:8 a=GlyNKqwXzN1xg2VdBSUA:9
 a=QEXdDO2ut3YA:10 a=cPQSjfK2_nFv0Q5t_7PE:22
X-Proofpoint-GUID: qgWs8pMG1k4UuSLFR1xeYstLJG7YkrzY
X-Proofpoint-ORIG-GUID: qgWs8pMG1k4UuSLFR1xeYstLJG7YkrzY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTE1MDAzMiBTYWx0ZWRfXwCVilTS+aopI
 7I73cMU8bnKhXpkS4U3rt6EmgMHj9sUet+k/ciHIKeBcjlZgaATwVgdbzQcZAAoGgHupOHkHFpw
 Aeka6/SA8CyHWk4cotm1EsHJPRH7W+GkBxE3Jds4JYU5VhoxQPLPip4DxTkM8HJYb3TIfS79uEc
 sLFXRQpEWxrPn1XGXHqMu2FuWJreosROjYk2DOAgYSUcFPRZ/by7+KUkrVeazt+0acRtnDhSmlu
 5YDhlbGwrqWerTHx0l6G1HKKzeTC2T3k5m8XtN4KmPcbzHz+yvHcS7o36QjM+aoNa9PxHWBTrlh
 gUlPY7wpflsUMgkyfkwcAMr1Xklg9Esv/FRm06XdnFMhG4HSFhAEa5Siv9BGAIj5/BSWKDAaXzB
 Yl/bWBtchAWyBe9xOC28/fN5qQF/Xg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-17_02,2025-11-13_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 spamscore=0 impostorscore=0 bulkscore=0
 malwarescore=0 suspectscore=0 clxscore=1011 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2510240000 definitions=main-2511150032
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

Cgo+IE9uIDE3IE5vdiAyMDI1LCBhdCAxMjo0MeKAr1BNLCBBbGVjIEJyb3duIHZpYSBHcnViLWRl
dmVsIDxncnViLWRldmVsQGdudS5vcmc+IHdyb3RlOgo+IAo+IEluIHRoZSBmdW5jdGlvbiBncnVi
X21tYXBfaXRlcmF0ZSgpLCBtZW1vcnkgaXMgYWxsb2NhdGVkIHRvCj4gImN0eC5zY2FubGluZV9l
dmVudHMiIGFuZCAicHJlc2VudCIgYnV0IGlzbid0IGZyZWVkIHdoZW4gZXJyb3IgaGFuZGxpbmcK
PiBncnViX21hbGxvYygpLiBQcmlvciB0byByZXR1cm5pbmcgZ3J1Yl9lcnJubywgdGhlc2UgdmFy
aWFibGVzIHNob3VsZCBiZSBmcmVlZAo+IHRvIHByZXZlbnQgYSByZXNvdXJjZSBsZWFrLgo+IAo+
IEZpeGVzOiBDSUQgOTY2NTUKPiAKPiBTaWduZWQtb2ZmLWJ5OiBBbGVjIEJyb3duIDxhbGVjLnIu
YnJvd25Ab3JhY2xlLmNvbT4KClJldmlld2VkLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhh
a2FyQGxpbnV4LmlibS5jb20+CgoKVGhhbmtzLApTdWRoYWthciAgCj4gLS0tCj4gZ3J1Yi1jb3Jl
L21tYXAvbW1hcC5jIHwgOCArKysrKystLQo+IDEgZmlsZSBjaGFuZ2VkLCA2IGluc2VydGlvbnMo
KyksIDIgZGVsZXRpb25zKC0pCj4gCj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9tbWFwL21tYXAu
YyBiL2dydWItY29yZS9tbWFwL21tYXAuYwo+IGluZGV4IDhmMDNiNzc2NS4uN2M3ZDM5MTFjIDEw
MDY0NAo+IC0tLSBhL2dydWItY29yZS9tbWFwL21tYXAuYwo+ICsrKyBiL2dydWItY29yZS9tbWFw
L21tYXAuYwo+IEBAIC0yNDIsOCArMjQyLDEyIEBAIGdydWJfbW1hcF9pdGVyYXRlIChncnViX21l
bW9yeV9ob29rX3QgaG9vaywgdm9pZCAqaG9va19kYXRhKQo+ICBlbHNlCj4gICAgewo+ICAgICAg
c3RydWN0IG1tX2xpc3QgKm4gPSBncnViX21hbGxvYyAoc2l6ZW9mICgqbikpOwo+IC0gICAgICAg
ICAgICAgIGlmIChuID09IE5VTEwpCj4gLSAgICAgICAgICAgICAgICByZXR1cm4gZ3J1Yl9lcnJu
bzsKPiArICAgICAgaWYgKG4gPT0gTlVMTCkKPiArIHsKPiArICBncnViX2ZyZWUgKGN0eC5zY2Fu
bGluZV9ldmVudHMpOwo+ICsgIGdydWJfZnJlZSAocHJlc2VudCk7Cj4gKyAgcmV0dXJuIGdydWJf
ZXJybm87Cj4gKyB9Cj4gCj4gICAgICBuLT52YWwgPSBjdHguc2NhbmxpbmVfZXZlbnRzW2ldLm1l
bXR5cGU7Cj4gICAgICBuLT5wcmVzZW50ID0gMTsKPiAtLSAKPiAyLjI3LjAKPiAKPiAKPiBfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwo+IEdydWItZGV2ZWwg
bWFpbGluZyBsaXN0Cj4gR3J1Yi1kZXZlbEBnbnUub3JnCj4gaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
