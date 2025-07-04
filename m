Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 657FEC83F03
	for <grub-devel@archiver.kernel.org>; Fri,  4 Jul 2025 15:20:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uXiCw-0006dV-SY; Fri, 04 Jul 2025 11:20:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uXiCu-0006bX-EJ
 for grub-devel@gnu.org; Fri, 04 Jul 2025 11:20:08 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uXiCs-0007ii-DD
 for grub-devel@gnu.org; Fri, 04 Jul 2025 11:20:08 -0400
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 564DJs3a008708;
 Fri, 4 Jul 2025 15:20:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=TJoJmx
 dgB7rcmDrL8fH8itKt4AiMWeLmM11AfAOpQGE=; b=AYOz3wvIeKwrZ8INGn7EAu
 48WHWlq40e7R8yteH64Imwmkv/kpF/KWpoF0LCrq6ZgttoxnhZMF9BRmqZnhHSPd
 kUPyDCdWP9MnlCBwvSMpGmWlpgFa6ZojdWsxMf5p6rYA4il0xtZ/o9Julu+hbw1k
 YcDrlL2vVkcMSdmI+4bm5xyaWpO2on/ZESg7g1hqzLyY5xfO0ddDp2SBI9ahHS3H
 fSvWpob7Kyk6iIl3RK3M1M1po/jazvrZOYtj6i+iLHj+vfZUW3OihOyxEt/aPhmF
 xH5d9bIrZI4aDNx7qr4e0Nn+zVjIBE3ul/8LTho6/zKPdcSHM2rEu9lo/zeTOwlQ
 ==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 47j7ws2jtb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 04 Jul 2025 15:20:03 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 564BaGTW006830;
 Fri, 4 Jul 2025 15:20:02 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 47jvxmt8v1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 04 Jul 2025 15:20:02 +0000
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com
 [10.20.54.101])
 by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 564FK0Ao51118472
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 4 Jul 2025 15:20:00 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 7E1CB20043;
 Fri,  4 Jul 2025 15:20:00 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 097FC20040;
 Fri,  4 Jul 2025 15:20:00 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.124.214.106])
 by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Fri,  4 Jul 2025 15:19:59 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3826.600.51.1.1\))
Subject: Re: [PATCH] arm64/xen: Consider alignment calling
 grub_arch_efi_linux_boot_image
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <20250704140619.352303-1-frediano.ziglio@cloud.com>
Date: Fri, 4 Jul 2025 20:49:47 +0530
Cc: Frediano Ziglio <frediano.ziglio@cloud.com>
Message-Id: <FA2AF272-3E7D-44FB-98B3-3404DEE4F89C@linux.ibm.com>
References: <20250704140619.352303-1-frediano.ziglio@cloud.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3826.600.51.1.1)
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=E/PNpbdl c=1 sm=1 tr=0 ts=6867f123 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=Wb1JkmetP80A:10 a=mDV3o1hIAAAA:8 a=I779YDaTAAAA:8
 a=1XASz6PH3M2S6-EvNfYA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: fhgyk6orYizc8mZrt3hqXhITW8NKuszr
X-Proofpoint-ORIG-GUID: fhgyk6orYizc8mZrt3hqXhITW8NKuszr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNzA0MDExNiBTYWx0ZWRfXzeaJWouEFiug
 S4dBuSrXayRPfy1ax+VR5ipya2ogbsR+Dl177n9YaFZEOEEq7Vq159w0Z5VcHNcF/qm0/4JDwzh
 XDJUbC5LASiKtTsGHsW4djRXIBCPtbtbR33c7UG3I/cqBLt1heDmJtWQHDhLfuIR70JOr6B5JND
 lX3urUP2971IzKn8vlyNMdyGdEK5m9ZoawWgZAvsfDF83iuwlSRyWyZZr85u5aqU08wgTKuOLMm
 U+S+mSo8i+EW/ITpBqkKNwa/zWyEM8fnlkMmil3hjaOnF7DfR2NjARHn5YLsy7zwzv7DOe6wcDq
 rQdyS/RtBpX4beaypFpwbmzf1+iNT/ALAXajWthKY1oRw1ge5qSuYBFUgCyUrTCkaCQ3b1YPzFH
 O9J6FdPo8z5PpVI2cYEvHg0LPwmRDboBQxJkRn8Wg9zIQHM/+/niZeEHnvPQenZlR1YXz6Sv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.7,FMLib:17.12.80.40
 definitions=2025-07-04_06,2025-07-04_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0
 bulkscore=0 priorityscore=1501 phishscore=0 suspectscore=0 mlxlogscore=999
 lowpriorityscore=0 mlxscore=0 clxscore=1011 adultscore=0 impostorscore=0
 classifier=spam authscore=0 authtc=n/a authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2505280000
 definitions=main-2507040116
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -24
X-Spam_score: -2.5
X-Spam_bar: --
X-Spam_report: (-2.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.218, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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

Cgo+IE9uIDQgSnVsIDIwMjUsIGF0IDc6MzbigK9QTSwgRnJlZGlhbm8gWmlnbGlvIHZpYSBHcnVi
LWRldmVsIDxncnViLWRldmVsQGdudS5vcmc+IHdyb3RlOgo+IAo+IFRoZSBYZW4gaW1hZ2UgaXMg
bG9hZGVkIGFsaWdubWVudCwgbm90IGFsd2F5cyBhdCAic3RhcnQiLgo+IAo+IFNpZ25lZC1vZmYt
Ynk6IEZyZWRpYW5vIFppZ2xpbyA8ZnJlZGlhbm8uemlnbGlvQGNsb3VkLmNvbT4KPiAtLS0KPiBn
cnViLWNvcmUvbG9hZGVyL2FybTY0L3hlbl9ib290LmMgfCAxMCArKysrKysrLS0tCj4gMSBmaWxl
IGNoYW5nZWQsIDcgaW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkKPiAKPiBkaWZmIC0tZ2l0
IGEvZ3J1Yi1jb3JlL2xvYWRlci9hcm02NC94ZW5fYm9vdC5jIGIvZ3J1Yi1jb3JlL2xvYWRlci9h
cm02NC94ZW5fYm9vdC5jCj4gaW5kZXggOGRiMWQ5ZGIwLi4yNmZmZDk3OTQgMTAwNjQ0Cj4gLS0t
IGEvZ3J1Yi1jb3JlL2xvYWRlci9hcm02NC94ZW5fYm9vdC5jCj4gKysrIGIvZ3J1Yi1jb3JlL2xv
YWRlci9hcm02NC94ZW5fYm9vdC5jCj4gQEAgLTI0NywxMyArMjQ3LDE3IEBAIGZhaWw6Cj4gc3Rh
dGljIGdydWJfZXJyX3QKPiB4ZW5fYm9vdCAodm9pZCkKPiB7Cj4gKyAgZ3J1Yl9hZGRyX3Qgc3Rh
cnQ7Cj4gKwo+ICAgZ3J1Yl9lcnJfdCBlcnIgPSBmaW5hbGl6ZV9wYXJhbXNfeGVuX2Jvb3QgKCk7
Cj4gICBpZiAoZXJyKQo+ICAgICByZXR1cm4gZXJyOwo+IAo+IC0gIHJldHVybiBncnViX2FyY2hf
ZWZpX2xpbnV4X2Jvb3RfaW1hZ2UgKHhlbl9oeXBlcnZpc29yLT5zdGFydCwKPiAtCQkJCQkgIHhl
bl9oeXBlcnZpc29yLT5zaXplLAo+IC0JCQkJCSAgeGVuX2h5cGVydmlzb3ItPmNtZGxpbmUpOwo+
ICsgIHN0YXJ0ID0geGVuX2Jvb3RfYWRkcmVzc19hbGlnbiAoeGVuX2h5cGVydmlzb3ItPnN0YXJ0
LAo+ICsJCQkJICB4ZW5faHlwZXJ2aXNvci0+YWxpZ24pOwoKIGl0IHdvdWxkIGJlIGJldHRlciBs
aWtlIGJlbG93CgpzdGFydCA9IHhlbl9ib290X2FkZHJlc3NfYWxpZ24gKHhlbl9oeXBlcnZpc29y
LT5zdGFydCwgeGVuX2h5cGVydmlzb3ItPmFsaWduKTsKCgo+ICsgIHJldHVybiBncnViX2FyY2hf
ZWZpX2xpbnV4X2Jvb3RfaW1hZ2UgKHN0YXJ0LAo+ICsJCQkJCSB4ZW5faHlwZXJ2aXNvci0+c2l6
ZSwKPiArCQkJCQkgeGVuX2h5cGVydmlzb3ItPmNtZGxpbmUpOwoKClNvbWV0aGluZyBpcyBvZmYg
d2l0aCBpbmRlbnRpb24gaGVyZQoKVGhhbmtzLApTdWRoYWthcgo+IH0KPiAKPiBzdGF0aWMgdm9p
ZAo+IC0tIAo+IDIuNDMuMAo+IAo+IAo+IF9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCj4gR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKPiBHcnViLWRldmVsQGdu
dS5vcmcKPiBodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
