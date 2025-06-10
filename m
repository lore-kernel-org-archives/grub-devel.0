Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D4CFCC677C4
	for <grub-devel@archiver.kernel.org>; Tue, 10 Jun 2025 17:48:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uP34h-00086T-Ha; Tue, 10 Jun 2025 13:47:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uP34V-00085C-Id
 for grub-devel@gnu.org; Tue, 10 Jun 2025 13:47:44 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uP34P-0000Sz-Ic
 for grub-devel@gnu.org; Tue, 10 Jun 2025 13:47:38 -0400
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 55AC6ojV027173;
 Tue, 10 Jun 2025 17:47:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=X1BaNi
 YgYlkXWNEQfC88bAaj5uNL/Wn9qT7Y8LYiWrY=; b=LIIa+QzBb7+ZO8KC36JG7h
 3K946ewhBPsNZeel+8OCTWeunD8tp2ygg0dO21V1kv5TTgyZi9wyIiXG/svPDsqV
 lYXqAfbHt6vtpnR0UiW1OnAVz3F1a/1wmFK8RFI/97ow9OGo333SKP4JHkz7fA8j
 yRqcjLmG4ZVvfL2m5fdnOgs5GXM6pE8iiuKNXWlyYqJ4mgLZeOzjwaNyzUZRGfvn
 +zIWmHsh4j9razwhwTVGLLCO/tu63SR8uGdFGLgzUy+i74ljhKOUR8B1+NCt/z8t
 mw17YBgoPpp5ziRYSA7WhbJnJCdyiWFCBC5XYPYt3T72AUqf/EovbJWI3f16QtwQ
 ==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 474x4m51qu-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 10 Jun 2025 17:47:31 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 55AEOsDs003329;
 Tue, 10 Jun 2025 17:47:31 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4751ykkeec-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 10 Jun 2025 17:47:31 +0000
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com
 [10.39.53.231])
 by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 55AHlUbK32047666
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 10 Jun 2025 17:47:31 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A6F7658050;
 Tue, 10 Jun 2025 17:47:30 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 48C1E58054;
 Tue, 10 Jun 2025 17:47:30 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 10 Jun 2025 17:47:30 +0000 (GMT)
MIME-Version: 1.0
Date: Tue, 10 Jun 2025 23:17:29 +0530
From: sudhakar <sudhakar@linux.ibm.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: =?UTF-8?Q?Renaud_M=C3=A9trich?= <rmetrich@redhat.com>, dkiper@net-space.pl
Subject: Re: [PATCH v1] lsefi: fixed memory leaks
In-Reply-To: <20250610095239.93779-1-rmetrich@redhat.com>
References: <20250610095239.93779-1-rmetrich@redhat.com>
Message-ID: <3d664fcb19b51a19c451e5033fc9e878@linux.ibm.com>
X-Sender: sudhakar@linux.ibm.com
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=Y4X4sgeN c=1 sm=1 tr=0 ts=68486fb4 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=6IFa9wvqVegA:10 a=20KFwNOVAAAA:8 a=G7Ncnnb_KBA4CC-weSgA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: rEHJn-8db0EKGFria3c8DR9YwEd-BhV6
X-Proofpoint-ORIG-GUID: rEHJn-8db0EKGFria3c8DR9YwEd-BhV6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNjEwMDE0MCBTYWx0ZWRfX43mLx+YXQ8nW
 EgKw3XN7Y2MRz3XnHCZjgbPd9qJdOMJXE6V1Iwu5ATjAddcnoVu2oYH/PkTFCD8NUJbEeu+nltu
 tj1ezFE2rid1/G7uVfFvFoxBIbb4EmNXw5mJSy5IggjkJ4iCu+N6LsviBGULJHnKgi5p1q68o7F
 qx8SUzHrTf2XAkIVpbtPvg9MugVx4cYPEeG2Yr49gptgOvhwtujIPrfrHIjdzVEOVbBRQEy5dU7
 RawI7BvGbZsJ0lCjctfAHMnemM3w+TBivFQl463/lWWZySUfkyuZCDZRaPvCfbplFXqHYqW4zOF
 5cYDzX9ZMj+AZVv0HZj6Mx5TSFK2spb9jGCjKdyrGOUp2cLqmvOQ1KrlA01d3DyXz2Rwkc1+BL2
 FpNzfSKujqXxQzQoGBWSjT+jvffZAigs7DBp13m1AAPFkUE9XOnAmmLYOA9+tTT+GLYF9tNX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-06-10_08,2025-06-10_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 mlxlogscore=999 spamscore=0
 clxscore=1015 lowpriorityscore=0 malwarescore=0 bulkscore=0 adultscore=0
 impostorscore=0 suspectscore=0 phishscore=0 mlxscore=0 priorityscore=1501
 classifier=spam authscore=0 authtc=n/a authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2505280000
 definitions=main-2506100140
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -23
X-Spam_score: -2.4
X-Spam_bar: --
X-Spam_report: (-2.4 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001,
 RCVD_IN_MSPIKE_WL=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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

T24gMjAyNS0wNi0xMCAxNToyMiwgUmVuYXVkIE3DqXRyaWNoIHZpYSBHcnViLWRldmVsIHdyb3Rl
Ogo+IFNpZ25lZC1vZmYtYnk6IFJlbmF1ZCBNw6l0cmljaCA8cm1ldHJpY2hAcmVkaGF0LmNvbT4K
PiAtLS0KPiAgZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS9sc2VmaS5jIHwgNiArKysrKy0KPiAgMSBm
aWxlIGNoYW5nZWQsIDUgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQo+IAo+IGRpZmYgLS1n
aXQgYS9ncnViLWNvcmUvY29tbWFuZHMvZWZpL2xzZWZpLmMgCj4gYi9ncnViLWNvcmUvY29tbWFu
ZHMvZWZpL2xzZWZpLmMKPiBpbmRleCA3YjgzMTZkNDEuLmE3MGYyNDNkMCAxMDA2NDQKPiAtLS0g
YS9ncnViLWNvcmUvY29tbWFuZHMvZWZpL2xzZWZpLmMKPiArKysgYi9ncnViLWNvcmUvY29tbWFu
ZHMvZWZpL2xzZWZpLmMKPiBAQCAtMSw2ICsxLDYgQEAKPiAgLyoKPiAgICogIEdSVUIgIC0tICBH
UmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKPiAtICogIENvcHlyaWdodCAoQykgMjAxMiAgRnJlZSBT
b2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCj4gKyAqICBDb3B5cmlnaHQgKEMpIDIwMjUgIEZyZWUg
U29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgo+ICAgKgo+ICAgKiAgR1JVQiBpcyBmcmVlIHNvZnR3
YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5Cj4gICAqICBpdCB1bmRl
ciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hl
ZCAKPiBieQo+IEBAIC0xMjcsOCArMTI3LDEyIEBAIGdydWJfY21kX2xzZWZpIChncnViX2NvbW1h
bmRfdCBjbWQgX19hdHRyaWJ1dGVfXwo+ICgodW51c2VkKSksCj4gIAkgICAgZ3J1Yl9wcmludGYg
KCIgICVwR1xuIiwgcHJvdG9jb2xzW2pdKTsKPiAgCX0KPiAKPiArICAgICAgaWYgKHByb3RvY29s
cykKPiArCWdydWJfZWZpX2ZyZWVfcG9vbCAocHJvdG9jb2xzKTsKCkhpIFJlbmF1ZCBNw6l0cmlj
aCwKCmJldHRlciB0byB1c2UgbGlrZSB0aGlzCgogICAgICBpZiAocHJvdG9jb2xzICE9IE5VTEwp
CiAgICAgICAgZ3J1Yl9lZmlfZnJlZV9wb29sIChwcm90b2NvbHMpOwoKdGhhbmtzLApTdWRoYWth
cgoKPiAgICAgIH0KPiAKPiArICBncnViX2ZyZWUgKGhhbmRsZXMpOwo+ICsKPiAgICByZXR1cm4g
MDsKPiAgfQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
