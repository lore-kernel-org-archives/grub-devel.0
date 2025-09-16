Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 42899CAC599
	for <grub-devel@archiver.kernel.org>; Tue, 16 Sep 2025 14:08:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uyWM2-0008WV-99; Tue, 16 Sep 2025 10:08:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uyWM0-0008Va-O4
 for grub-devel@gnu.org; Tue, 16 Sep 2025 10:08:20 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uyWLs-0005hu-KM
 for grub-devel@gnu.org; Tue, 16 Sep 2025 10:08:16 -0400
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 58G7GL4P020054;
 Tue, 16 Sep 2025 14:07:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=8dtGOa
 +kLJ25aHltfJuau3uy1HukOcYDzBRfwKHt6bU=; b=UFwsyZfZNUNCJpN9eTa4hJ
 ehw+c5VdkRbkmrG36i0gbX5rfm4U0kUdSbOpMEvmLFGaYYygpad9j2bqK0q7HXpJ
 fQVdiXlxmiFOnx38CMgIvMhs6Tez4GH939XmXb6wLOMp/8pJo78/p7au3+sPaQ5G
 M6C+tQx/+XSQozKxYmXmVPKYlogeQYFEPcZkvW/mbeDpK3Q9qyBAXLzmARQIad8W
 qy03t9Jmee2PH2UHIi0KiZ8fhzu97Xoi1CtdqQM1GV0a6o4xjWYcMjNcdtn9pPQ2
 bmdsTIS5ELpUHq0aE9R55JCigFJv3hWGqOs88pdmVXYODfw0/fuJ8dZaEOO0/JOA
 ==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 496gat81h0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 16 Sep 2025 14:07:57 +0000 (GMT)
Received: from m0360083.ppops.net (m0360083.ppops.net [127.0.0.1])
 by pps.reinject (8.18.1.12/8.18.0.8) with ESMTP id 58GE6Ysb001650;
 Tue, 16 Sep 2025 14:07:57 GMT
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 496gat81gu-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 16 Sep 2025 14:07:56 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 58GBEVQ6018637;
 Tue, 16 Sep 2025 14:07:55 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 495n5mc00r-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 16 Sep 2025 14:07:54 +0000
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 58GE7p3J48955678
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 16 Sep 2025 14:07:51 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 40F192004F;
 Tue, 16 Sep 2025 14:07:51 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 0710D20040;
 Tue, 16 Sep 2025 14:07:49 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.124.213.115])
 by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Tue, 16 Sep 2025 14:07:48 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3826.700.81\))
Subject: Re: [PATCH] docs/grub.texi: Fix build warnings in libgcrypt and
 blsuki doc
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <20250915072259.6274-1-sridharm@linux.ibm.com>
Date: Tue, 16 Sep 2025 19:37:36 +0530
Cc: grub-devel@gnu.org, daniel.kiper@oracle.com, phcoder@gmail.com,
 stefanb@linux.ibm.com, nayna@linux.ibm.com, ssrish@linux.ibm.com
Message-Id: <236DF15C-D0D3-4AE0-8B90-887E87D32149@linux.ibm.com>
References: <20250915072259.6274-1-sridharm@linux.ibm.com>
To: Sridhar Markonda <sridharm@linux.ibm.com>
X-Mailer: Apple Mail (2.3826.700.81)
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=BKWzrEQG c=1 sm=1 tr=0 ts=68c96f3d cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=yJojWOMRYYMA:10 a=nv23E9fyAAAA:8 a=VnNF1IyMAAAA:8
 a=4RdfoIAmtbCGKmWsMOsA:9 a=QEXdDO2ut3YA:10 a=ehkDpipTsgk7cDPTKqUC:22
X-Proofpoint-GUID: UL-AS5s-7mILVxQKxTIvrKnsenv7XsxE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwOTE1MDA4NiBTYWx0ZWRfX8MWbVtoIMuIe
 sNMJ6OJUcfEB3fc2Nb4cGSWYsbb+NNdaCfpGbS6XHYgwkmwp6vbSK3J2CtSroClvq/OUkW7FDMr
 LMmIBWXQawK/MCA9IYY3gnKTKFT3i5fw0RTVh+rGyV70Q3K9iVw16e+jE2wLyJmQq1BM2U7oiHU
 oGPt19BtH9xuUePa3AZ1kskGrP+B/AdfxSx1mDrdIskXZ2BKY1qOxJDS4MJ/rNFqN9RRKTemH23
 svjEyEzX72oFUpikYn1SOAnR8PJxlaWPTSsIsdRkvryC1+DvEjBULI8TsMS4OBgIvOJCVQChpt1
 1keZ3MxsOeeoxW4yR0QQ20ss0dC1FQ+o+YbgJOeLB+ajbL6AuJ7M4rVxY/S99wb707kHV0/uhnP
 Fhvog7Y3
X-Proofpoint-ORIG-GUID: imIo5AWXj9z7hWY89C4uVZsYnOOzVvWX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-09-16_02,2025-09-12_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501 adultscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2507300000 definitions=main-2509150086
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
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

Cgo+IE9uIDE1IFNlcCAyMDI1LCBhdCAxMjo1MuKAr1BNLCBTcmlkaGFyIE1hcmtvbmRhIDxzcmlk
aGFybUBsaW51eC5pYm0uY29tPiB3cm90ZToKPiAKPiBGb2xsb3dpbmcgd2FybmluZ3MgdGhyb3du
IGR1cmluZyBidWlsZCBsaWJncmN5cHQgYW5kIGJsdXNraSBkb2MKPiAKPiBncnViLnRleGk6NDc0
NDogd2FybmluZzogbm9kZSBuZXh0IHBvaW50ZXIgZm9yIGBnY3J5X2FyY2ZvdXJfbW9kdWxlJyBp
cyBgZ2NyeV9ibGFrZTJfbW9kdWxlJyBidXQgbmV4dCBpcyBgZ2NyeV9hcmlhX21vZHVsZScgaW4g
bWVudQo+IGdydWIudGV4aTo0NzQ0OiB3YXJuaW5nOiBub2RlIHByZXYgcG9pbnRlciBmb3IgYGdj
cnlfYXJjZm91cl9tb2R1bGUnIGlzIGBnY3J5X2FyaWFfbW9kdWxlJyBidXQgcHJldiBpcyBgZnVu
Y3Rpb25hbF90ZXN0X21vZHVsZScgaW4gbWVudQo+IGdydWIudGV4aTo0NzUxOiB3YXJuaW5nOiBu
b2RlIHByZXYgcG9pbnRlciBmb3IgYGdjcnlfYmxha2UyX21vZHVsZScgaXMgYGdjcnlfYXJjZm91
cl9tb2R1bGUnIGJ1dCBwcmV2IGlzIGBnY3J5X2FyaWFfbW9kdWxlJyBpbiBtZW51Cj4gZ3J1Yi50
ZXhpOjg1MzI6IHdhcm5pbmc6IG5vZGUgbmV4dCBwb2ludGVyIGZvciBgdHJ1c3QnIGlzIGB1bnNl
dCcgYnV0IG5leHQgaXMgYHVraScgaW4gbWVudQo+IGdydWIudGV4aTo4NTQ5OiB3YXJuaW5nOiBu
b2RlIG5leHQgcG9pbnRlciBmb3IgYHVuc2V0JyBpcyBgdWtpJyBidXQgbmV4dCBpcyBgdmVyaWZ5
X2RldGFjaGVkJyBpbiBtZW51Cj4gZ3J1Yi50ZXhpOjg1NDk6IHdhcm5pbmc6IG5vZGUgcHJldiBw
b2ludGVyIGZvciBgdW5zZXQnIGlzIGB0cnVzdCcgYnV0IHByZXYgaXMgYHVraScgaW4gbWVudQo+
IGdydWIudGV4aTo4NTU3OiB3YXJuaW5nOiBub2RlIG5leHQgcG9pbnRlciBmb3IgYHVraScgaXMg
YHZlcmlmeV9kZXRhY2hlZCcgYnV0IG5leHQgaXMgYHVuc2V0JyBpbiBtZW51Cj4gZ3J1Yi50ZXhp
Ojg1NTc6IHdhcm5pbmc6IG5vZGUgcHJldiBwb2ludGVyIGZvciBgdWtpJyBpcyBgdW5zZXQnIGJ1
dCBwcmV2IGlzIGB0cnVzdCcgaW4gbWVudQo+IGdydWIudGV4aTo4NjAwOiB3YXJuaW5nOiBub2Rl
IHByZXYgcG9pbnRlciBmb3IgYHZlcmlmeV9kZXRhY2hlZCcgaXMgYHVraScgYnV0IHByZXYgaXMg
YHVuc2V0JyBpbiBtZW51Cj4gCj4gRml4IG9yZGVyIG9mIGdjcnlfYXJpYV9tb2R1bGUgYW5kIHVu
c2V0IG5vZGVzCj4gCj4gU2lnbmVkLW9mZi1ieTogU3JpZGhhciBNYXJrb25kYSA8c3JpZGhhcm1A
bGludXguaWJtLmNvbT4KClJldmlld2VkLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2Fy
QGxpbnV4LmlibS5jb20+Cgo+IC0tLQo+IGRvY3MvZ3J1Yi50ZXhpIHwgMjYgKysrKysrKysrKysr
Ky0tLS0tLS0tLS0tLS0KPiAxIGZpbGUgY2hhbmdlZCwgMTMgaW5zZXJ0aW9ucygrKSwgMTMgZGVs
ZXRpb25zKC0pCj4gCj4gZGlmZiAtLWdpdCBhL2RvY3MvZ3J1Yi50ZXhpIGIvZG9jcy9ncnViLnRl
eGkKPiBpbmRleCBiODFlYjFkOTMuLmQ2N2FlYjg4NiAxMDA2NDQKPiAtLS0gYS9kb2NzL2dydWIu
dGV4aQo+ICsrKyBiL2RvY3MvZ3J1Yi50ZXhpCj4gQEAgLTQ3MTAsMTEgKzQ3MTAsNiBAQCBUaGlz
IG1vZHVsZSBwcm92aWRlcyBzdXBwb3J0IGZ1bmN0aW9ucyAoaGVscGVyIGZ1bmN0aW9ucykgZm9y
IGZpbGUgc3lzdGVtcy4KPiBUaGlzIG1vZHVsZSBwcm92aWRlcyBzdXBwb3J0IGZvciBydW5uaW5n
IHRoZSBHUlVCIGZ1bmN0aW9uYWwgdGVzdHMgdXNpbmcKPiBjb21tYW5kcyBAY29tbWFuZHtmdW5j
dGlvbmFsX3Rlc3R9IGFuZCBAY29tbWFuZHthbGxfZnVuY3Rpb25hbF90ZXN0fS4KPiAKPiAtQG5v
ZGUgZ2NyeV9hcmlhX21vZHVsZQo+IC1Ac2VjdGlvbiBnY3J5X2FyaWEKPiAtVGhpcyBtb2R1bGUg
cHJvdmlkZXMgc3VwcG9ydCBmb3IgdGhlIEFSSUEgY2lwaGVyLgo+IC1UaGlzIEdSVUIgbW9kdWxl
IGlzIGJhc2VkIG9uIGxpYmdjcnlwdC4KPiAtCj4gQG5vZGUgZ2NyeV9hcmNmb3VyX21vZHVsZQo+
IEBzZWN0aW9uIGdjcnlfYXJjZm91cgo+IFRoaXMgbW9kdWxlIHByb3ZpZGVzIHN1cHBvcnQgZm9y
IHRoZSBhcmNmb3VyIHN0cmVhbSBjaXBoZXIgYWxzbyBrbm93biBhcyBSQzQuCj4gQEAgLTQ3MjIs
NiArNDcxNywxMSBAQCBJZiBzZWN1cml0eSBpcyBhIGNvbmNlcm4sIFJDNCAvIGFyY2ZvdXIgY2lw
aGVyIGlzIGNvbnNpZGVyIGJyb2tlbiAobXVsdGlwbGUKPiBrbm93biB2dWxuZXJhYmlsaXRpZXMg
bWFrZSB0aGlzIGluc2VjdXJlKS4KPiBUaGlzIEdSVUIgbW9kdWxlIGlzIGJhc2VkIG9uIGxpYmdj
cnlwdC4KPiAKPiArQG5vZGUgZ2NyeV9hcmlhX21vZHVsZQo+ICtAc2VjdGlvbiBnY3J5X2FyaWEK
PiArVGhpcyBtb2R1bGUgcHJvdmlkZXMgc3VwcG9ydCBmb3IgdGhlIEFSSUEgY2lwaGVyLgo+ICtU
aGlzIEdSVUIgbW9kdWxlIGlzIGJhc2VkIG9uIGxpYmdjcnlwdC4KPiArCj4gQG5vZGUgZ2NyeV9i
bGFrZTJfbW9kdWxlCj4gQHNlY3Rpb24gZ2NyeV9ibGFrZTIKPiBUaGlzIG1vZHVsZSBwcm92aWRl
cyBzdXBwb3J0IGZvciB0aGUgQkxBS0UyYiBhbmQgQkxBS0UycyBtZXNzYWdlIGRpZ2VzdHMuCj4g
QEAgLTgzNzIsMTQgKzgzNzIsNiBAQCBpbmZvcm1hdGlvbi4KPiBAZW5kIGRlZmZuCj4gCj4gCj4g
LUBub2RlIHVuc2V0Cj4gLUBzdWJzZWN0aW9uIHVuc2V0Cj4gLQo+IC1AZGVmZm4gQ29tbWFuZCB1
bnNldCBlbnZ2YXIKPiAtVW5zZXQgdGhlIGVudmlyb25tZW50IHZhcmlhYmxlIEB2YXJ7ZW52dmFy
fS4KPiAtQGVuZCBkZWZmbgo+IC0KPiAtCj4gQG5vZGUgdWtpCj4gQHN1YnNlY3Rpb24gdWtpCj4g
Cj4gQEAgLTg0MTIsNiArODQwNCwxNCBAQCB3aWxsIGJlIGFkZGVkIHRvIHRoZSBHUlVCIG1lbnUu
Cj4gRm9yIG1vcmUgaW5mb3JtYXRpb24gb24gVUtJLCBzZWU6IEB1cmVme2h0dHBzOi8vdWFwaS1n
cm91cC5vcmcvc3BlY2lmaWNhdGlvbnMvc3BlY3MvdW5pZmllZF9rZXJuZWxfaW1hZ2UvLCBUaGUg
VW5pZmllZCBLZXJuZWwgSW1hZ2UgU3BlY2lmaWNhdGlvbn0KPiBAZW5kIGRlZmZuCj4gCj4gK0Bu
b2RlIHVuc2V0Cj4gK0BzdWJzZWN0aW9uIHVuc2V0Cj4gKwo+ICtAZGVmZm4gQ29tbWFuZCB1bnNl
dCBlbnZ2YXIKPiArVW5zZXQgdGhlIGVudmlyb25tZW50IHZhcmlhYmxlIEB2YXJ7ZW52dmFyfS4K
PiArQGVuZCBkZWZmbgo+ICsKPiArCj4gQGlnbm9yZQo+IEBub2RlIHZiZWluZm8KPiBAc3Vic2Vj
dGlvbiB2YmVpbmZvCj4gLS0gCj4gMi41MS4wCj4gCgoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
