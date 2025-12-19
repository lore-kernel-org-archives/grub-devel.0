Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D4B87D74961
	for <grub-devel@archiver.kernel.org>; Fri, 19 Dec 2025 07:07:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vWUaE-0008I2-Te; Fri, 19 Dec 2025 02:07:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vWUaD-0008H9-7j
 for grub-devel@gnu.org; Fri, 19 Dec 2025 02:07:25 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vWUaB-0002pF-OV
 for grub-devel@gnu.org; Fri, 19 Dec 2025 02:07:24 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5BIJmmsM008007;
 Fri, 19 Dec 2025 07:07:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=eWyJQH
 YL0VbgPcgbIpLq1mzG8tudapO3RFJs/eiRnLQ=; b=acCbCcxy2dudQxJGLm3q/o
 xxI1XcSHcupT27btSZ89aqyfAUy2b5zHYZ7DDc1zgZY1AH/d0aqyeuuXVx7c8lP+
 GCfMfItO44km4SGtlDVkr1jLoJoZww1rYPio7W9CwozweUgD0aW3PMfI7zPUnTxv
 pgvVCtipLoXJNB4CcQFK+c27fW2xa9FqX4t1TWPHYCONFYhVqnziJxR5XASrbSVy
 M4UcJjG/Et9TOOOdLDAMvPu3EGgqH1wJ/b6JL0R5b7e6uQ1+Damt3jzJfTCtgIF9
 Y/DX8N0OLaDw3zAiwqZyMtIFgI4rOQ7lclWqmoH921UUBaiekYJznulCb937Ju6w
 ==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4b4r3qa54f-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 19 Dec 2025 07:07:22 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5BJ3VdDb001224;
 Fri, 19 Dec 2025 07:07:21 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4b4qvpjg94-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 19 Dec 2025 07:07:21 +0000
Received: from smtpav01.fra02v.mail.ibm.com (smtpav01.fra02v.mail.ibm.com
 [10.20.54.100])
 by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5BJ77Hpn24445684
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 19 Dec 2025 07:07:18 GMT
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id C8E5F2004B;
 Fri, 19 Dec 2025 07:07:17 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id EE7BF20040;
 Fri, 19 Dec 2025 07:07:16 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.124.209.81])
 by smtpav01.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Fri, 19 Dec 2025 07:07:16 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.300.41.1.7\))
Subject: Re: [PATCH] aros/hostdisk: Fix use-after-free bug during MsgPort
 deletion
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <20251208102129.705955-1-ssrish@linux.ibm.com>
Date: Fri, 19 Dec 2025 12:37:05 +0530
Cc: grub-devel@gnu.org, daniel.kiper@oracle.com, sridharm@linux.ibm.com
Message-Id: <F73477CC-7444-43F4-BBF0-91B9F0B48ABB@linux.ibm.com>
References: <20251208102129.705955-1-ssrish@linux.ibm.com>
To: Srish Srinivasan <ssrish@linux.ibm.com>
X-Mailer: Apple Mail (2.3864.300.41.1.7)
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: sjnOR6iPoUD1fD_MkbHGgYMeDjrZzhzb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMjE5MDA1NCBTYWx0ZWRfX6XRogoAJLNEL
 gmLrKmY9WTt2/1oomlQ/QtsfTpLMRrNKvVcZ+FNbf4Ktxw5gMC8QE+4zSL6GupNGvwBGJO32ZQF
 Td0JvQIdmEsCb8FC5GHntFhcpVvv8fquModFc7dTajxrkDc+ObXVDYQSlEKHtJWink7p8K4hjm5
 J3XkuIGPkna//D3jJ9u6mWE+fFlE7vuWBHbgbb5k8IGJcDbeQX9jLYF90zV8TIuXfF0wMmWAAWP
 ty82OjVC0jh2yO8jMoNWz8qLXFGtAQomuMWcqYsySfeFi4pd1AopZEkI9nZrf9V2x5nwCi1cIb8
 P9Pn/iiHO6AubCbT9SmD8xs6ipK2zLh75F1/mU9cAtzAxIv3gLXpGGXJKnOaqQ63vTyLXISGUqs
 raqplcwk7zSOC3gNgYwFx2bqdNJuaX1Ek9oJcxCT0sc+Iuh7sGYCpm9zPpIKi4tzQoPLb3MRW8N
 v/N2EX4pZomAh8xxurw==
X-Proofpoint-ORIG-GUID: sjnOR6iPoUD1fD_MkbHGgYMeDjrZzhzb
X-Authority-Analysis: v=2.4 cv=C/HkCAP+ c=1 sm=1 tr=0 ts=6944f9aa cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=wP3pNCr1ah4A:10 a=VkNPw1HP01LnGYTKEx00:22
 a=VnNF1IyMAAAA:8 a=9yYhPW_kftiLtjSqpYwA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-12-19_02,2025-12-17_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 adultscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2512120000 definitions=main-2512190054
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

Cgo+IE9uIDggRGVjIDIwMjUsIGF0IDM6NTHigK9QTSwgU3Jpc2ggU3Jpbml2YXNhbiA8c3NyaXNo
QGxpbnV4LmlibS5jb20+IHdyb3RlOgo+IAo+IEluc2lkZSBncnViX3V0aWxfZmRfb3BlbiwgYSBm
YWlsdXJlIHdoaWxlIGNyZWF0aW5nIGFuIElPCj4gcmVxdWVzdCBvciBvcGVuaW5nIGEgZGV2aWNl
IGZyZWVzIHJldCAodGhlIGZkKSBiZWZvcmUgaXRzCj4gTXNnUG9ydCBpcyBkZWxldGVkLiBUaGlz
IGxlYWRzIHRvIGEgdXNlLWFmdGVyLWZyZWUgc2NlbmFyaW8uCj4gCj4gRml4IHRoaXMgYnkgZnJl
ZWluZyByZXQgYWZ0ZXIgaXRzIE1zZ1BvcnQgaGFzIGJlZW4gZGVsZXRlZC4KPiAKPiBTaWduZWQt
b2ZmLWJ5OiBTcmlzaCBTcmluaXZhc2FuIDxzc3Jpc2hAbGludXguaWJtLmNvbT4KClJldmlld2Vk
LWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+CgpUaGFua3Ms
ClN1ZGhha2FyICAKPiAtLS0KPiBncnViLWNvcmUvb3NkZXAvYXJvcy9ob3N0ZGlzay5jIHwgNiAr
KystLS0KPiAxIGZpbGUgY2hhbmdlZCwgMyBpbnNlcnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQo+
IAo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvb3NkZXAvYXJvcy9ob3N0ZGlzay5jIGIvZ3J1Yi1j
b3JlL29zZGVwL2Fyb3MvaG9zdGRpc2suYwo+IGluZGV4IDA4NzIzYmQ0NS4uYzc1NDc0OTMzIDEw
MDY0NAo+IC0tLSBhL2dydWItY29yZS9vc2RlcC9hcm9zL2hvc3RkaXNrLmMKPiArKysgYi9ncnVi
LWNvcmUvb3NkZXAvYXJvcy9ob3N0ZGlzay5jCj4gQEAgLTIwNyw4ICsyMDcsOCBAQCBncnViX3V0
aWxfZmRfb3BlbiAoY29uc3QgY2hhciAqZGV2LCBpbnQgZmxnKQo+IHNpemVvZihzdHJ1Y3QgSU9F
eHRURCkpOwo+ICAgaWYgKCFyZXQtPmlvcmVxKQo+ICAgICB7Cj4gLSAgICAgIGZyZWUgKHJldCk7
Cj4gICAgICAgRGVsZXRlTXNnUG9ydCAocmV0LT5tcCk7Cj4gKyAgICAgIGZyZWUgKHJldCk7Cj4g
ICAgICAgcmV0dXJuIE5VTEw7Cj4gICAgIH0KPiAKPiBAQCAtMjI1LDkgKzIyNSw5IEBAIGdydWJf
dXRpbF9mZF9vcGVuIChjb25zdCBjaGFyICpkZXYsIGludCBmbGcpCj4gICBpZiAoT3BlbkRldmlj
ZSAoKHVuc2lnbmVkIGNoYXIgKikgdG1wLCB1bml0LAo+ICAoc3RydWN0IElPUmVxdWVzdCAqKSBy
ZXQtPmlvcmVxLCBmbGFncykpCj4gICAgIHsKPiAtICAgICAgZnJlZSAodG1wKTsKPiAtICAgICAg
ZnJlZSAocmV0KTsKPiAgICAgICBEZWxldGVNc2dQb3J0IChyZXQtPm1wKTsKPiArICAgICAgZnJl
ZSAocmV0KTsKPiArICAgICAgZnJlZSAodG1wKTsKPiAgICAgICByZXR1cm4gTlVMTDsKPiAgICAg
fQo+ICAgZnJlZSAodG1wKTsKPiAtLSAKPiAyLjQzLjAKCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
