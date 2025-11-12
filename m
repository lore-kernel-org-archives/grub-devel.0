Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 94623CCFA1A
	for <grub-devel@archiver.kernel.org>; Wed, 12 Nov 2025 10:31:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vJ88U-0003uB-Cu; Wed, 12 Nov 2025 05:31:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vJ87X-0003PX-Ow
 for grub-devel@gnu.org; Wed, 12 Nov 2025 05:30:49 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vJ87T-0003QU-60
 for grub-devel@gnu.org; Wed, 12 Nov 2025 05:30:33 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5ABK5Xl4010862;
 Wed, 12 Nov 2025 10:30:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=Th060k
 A1WQNL4u753Q0xrW+T38+9ZE2/Nr5UMemKVUU=; b=AhgqMcOJQ09PUrpJZe9unp
 xw2cTHz4b0AVJ+TeievMPeXNUmrz1g6l4sld/sMYkd9kqwVSjUQwdaF5sUj5oxm8
 rWjxizrO5Y1nBBRtsdhrVWfyKAlHlibvvgufqKvaS4UQVRmOUba3CKJe+2MBwETA
 qlNcLptFYYSzpgNA7FIOti6OhFBeDetoW4373xQwZMHRNXkfH6tHNPcQOKhULUC/
 GyzhbI+/32NfTOJ3zL936IQKfnRI5cr5DPyNvK/Y891qRJqgNkmiyatZZeoFtTRr
 XImU9vd2scXtB5bIB0b3mCZmb16xrcKGLggoa9YLcyVdli7ZPNvvpac4UDuBL0Ew
 ==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4a9wc7a01s-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 12 Nov 2025 10:30:01 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5AC9shbh028978;
 Wed, 12 Nov 2025 10:30:00 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4aag6sfsdd-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 12 Nov 2025 10:30:00 +0000
Received: from smtpav07.fra02v.mail.ibm.com (smtpav07.fra02v.mail.ibm.com
 [10.20.54.106])
 by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5ACATvAa14811616
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 12 Nov 2025 10:29:57 GMT
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 031672004D;
 Wed, 12 Nov 2025 10:29:57 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 2713F20043;
 Wed, 12 Nov 2025 10:29:56 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.124.218.51])
 by smtpav07.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Wed, 12 Nov 2025 10:29:55 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.200.81.1.6\))
Subject: Re: [PATCH 1/4] ieee1275/openfw: add missing grub_strdup failure
 checks
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <20251110145722.55123-2-avnish@linux.ibm.com>
Date: Wed, 12 Nov 2025 15:59:43 +0530
Cc: daniel.kiper@oracle.com, Avnish Chouhan <avnish@linux.ibm.com>
Message-Id: <16D99FBF-4CAE-4395-8470-8AFE02426333@linux.ibm.com>
References: <20251110145722.55123-1-avnish@linux.ibm.com>
 <20251110145722.55123-2-avnish@linux.ibm.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3864.200.81.1.6)
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTA4MDAxOCBTYWx0ZWRfX0GOXN/vxh+yS
 oVvxPet5cOSIS6wmzgKNbbvhcIBAVGUKo+ph0rejq5LIrVLWEAwx880KWDiACX1ZyNzqzV4m4Jt
 47NWhVT//ROcpjHBnAQfKJSO7Y212OmOgHhGOgwg8Q0Kg3BbDuEmRlSz+E5jWUnb6vk2dHbX1Xx
 598WHjP2rkhCYYR99x7n/wFkXTTP5E/knJ0T2YPz+jWjrrekHc+AN1ar93+97j/2/6N4ajxw7P9
 OsDTHLAzG/awmP/iJtqQEmzsz4NF2Z2eg3GlYvXiS1RUsX1FMjA9pxePbIMNrC+vYCN2Adpd2Na
 fsD52Cs2xBFRl0mob/jwZMJu7taBP+Ar0EM+T/8f/SsrZx+QO8TBmlHS8JmV/noMx3Exm30pmZ8
 b3NhumHfVXqJSvpRb3W/htDFPN7Swg==
X-Authority-Analysis: v=2.4 cv=GcEaXAXL c=1 sm=1 tr=0 ts=691461a9 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=6UeiqGixMTsA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=mDV3o1hIAAAA:8 a=VnNF1IyMAAAA:8 a=9yYhPW_kftiLtjSqpYwA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: 79QlMaX-iJhJSSjawqgBOCxre-Bna4xK
X-Proofpoint-ORIG-GUID: 79QlMaX-iJhJSSjawqgBOCxre-Bna4xK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-12_03,2025-11-11_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 clxscore=1015 spamscore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2510240000 definitions=main-2511080018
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

Cgo+IE9uIDEwIE5vdiAyMDI1LCBhdCA4OjI34oCvUE0sIEF2bmlzaCBDaG91aGFuIDxhdm5pc2hA
bGludXguaWJtLmNvbT4gd3JvdGU6Cj4gCj4gQWRkaW5nIGEgZmFpbHVyZSBjaGVjayBpbiBncnVi
X3N0cmR1cC4gSWYgZ3J1Yl9zdHJkdXAoKSBmYWlscywKPiBpdCByZXR1cm5zIE5VTEwgYW5kIHBh
c3NpbmcgTlVMTCB0byBhIGdydWJfaWVlZTEyNzVfbmV4dF9wcm9wZXJ0eSgpCj4gY2FuIGxlYWQg
dG8gc2VnbWVudGF0aW9uIGZhdWx0cyBvciB1bmRlZmluZWQgYmVoYXZpb3IuCj4gCj4gU2lnbmVk
LW9mZi1ieTogQXZuaXNoIENob3VoYW4gPGF2bmlzaEBsaW51eC5pYm0uY29tPgoKUmV2aWV3ZWQt
Ynk6IFN1ZGhha2FyIEt1cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4KClRoYW5rcywK
U3VkaGFrYXIgIAo+IC0tLQo+IGdydWItY29yZS9rZXJuL2llZWUxMjc1L29wZW5mdy5jIHwgMTcg
KysrKysrKysrKysrKystLS0KPiAxIGZpbGUgY2hhbmdlZCwgMTQgaW5zZXJ0aW9ucygrKSwgMyBk
ZWxldGlvbnMoLSkKPiAKPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvb3Bl
bmZ3LmMgYi9ncnViLWNvcmUva2Vybi9pZWVlMTI3NS9vcGVuZncuYwo+IGluZGV4IDExYjJiZWIu
LmJhMzMwN2QgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvb3BlbmZ3LmMK
PiArKysgYi9ncnViLWNvcmUva2Vybi9pZWVlMTI3NS9vcGVuZncuYwo+IEBAIC0yMDEsNiArMjAx
LDExIEBAIGdydWJfaWVlZTEyNzVfZGV2YWxpYXNfbmV4dCAoc3RydWN0IGdydWJfaWVlZTEyNzVf
ZGV2YWxpYXMgKmFsaWFzKQo+ICBhbGlhcy0+cGF0aCA9IDA7Cj4gfQo+ICAgICAgIHRtcCA9IGdy
dWJfc3RyZHVwIChhbGlhcy0+bmFtZSk7Cj4gKyAgICAgIGlmICh0bXAgPT0gTlVMTCkKPiArICAg
ICAgICB7Cj4gKyAgICAgICAgICBncnViX2llZWUxMjc1X2RldmFsaWFzX2ZyZWUgKGFsaWFzKTsK
PiArICAgICAgICAgIHJldHVybiAwOwo+ICsgICAgICAgIH0KPiAgICAgICBpZiAoZ3J1Yl9pZWVl
MTI3NV9uZXh0X3Byb3BlcnR5IChhbGlhcy0+cGFyZW50X2RldiwgdG1wLAo+ICAgICAgIGFsaWFz
LT5uYW1lKSA8PSAwKQo+IHsKPiBAQCAtNDMyLDkgKzQzNywxNSBAQCBncnViX2llZWUxMjc1X3Bh
cnNlX2FyZ3MgKGNvbnN0IGNoYXIgKnBhdGgsIGVudW0gZ3J1Yl9pZWVlMTI3NV9wYXJzZV90eXBl
IHB0eXBlKQo+ICByZXQgPSBncnViX3N0cmR1cCAoYXJncyk7Cj4gZWxzZQo+ICByZXQgPSBncnVi
X3N0cm5kdXAgKGFyZ3MsIChncnViX3NpemVfdCkoY29tbWEgLSBhcmdzKSk7Cj4gLSAvKiBDb25z
aXN0ZW50bHkgcHJvdmlkZSBudW1iZXJlZCBwYXJ0aXRpb25zIHRvIEdSVUIuCj4gLSAgIE9wZW5C
T09UIHRyYWRpdGlvbmFsbHkgdXNlcyBhbHBoYWJldGljYWwgcGFydGl0aW9uCj4gLSAgIHNwZWNp
ZmllcnMuICAqLwo+ICsKPiArICAgICAgICBpZiAocmV0ID09IE5VTEwpCj4gKyAgICAgICAgICBy
ZXR1cm4gMDsKPiArCj4gKyAgICAgICAgLyoKPiArICAgICAgICAgKiBDb25zaXN0ZW50bHkgcHJv
dmlkZSBudW1iZXJlZCBwYXJ0aXRpb25zIHRvIEdSVUIuCj4gKyAgICAgICAgICogT3BlbkJPT1Qg
dHJhZGl0aW9uYWxseSB1c2VzIGFscGhhYmV0aWNhbCBwYXJ0aXRpb24KPiArICAgICAgICAgKiBz
cGVjaWZpZXJzLgo+ICsgICAgICAgICAqLwo+IGlmIChyZXRbMF0gPj0gJ2EnICYmIHJldFswXSA8
PSAneicpCj4gICAgcmV0WzBdID0gJzEnICsgKHJldFswXSAtICdhJyk7Cj4gZ3J1Yl9mcmVlIChh
cmdzKTsKPiAtLSAKPiAyLjQ3LjEKPiAKPiAKPiBfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwo+IEdydWItZGV2ZWwgbWFpbGluZyBsaXN0Cj4gR3J1Yi1kZXZl
bEBnbnUub3JnCj4gaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
