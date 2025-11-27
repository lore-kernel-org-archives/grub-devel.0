Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7EE2DCFD2F6
	for <grub-devel@archiver.kernel.org>; Thu, 27 Nov 2025 05:39:08 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vOUhy-000418-9G; Thu, 27 Nov 2025 00:38:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vOUhv-0003zH-L0
 for grub-devel@gnu.org; Thu, 27 Nov 2025 00:38:20 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vOUhs-0002gE-UC
 for grub-devel@gnu.org; Thu, 27 Nov 2025 00:38:18 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5AR28OnK019716;
 Thu, 27 Nov 2025 05:38:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=GSfpKC
 WJL5Ekq39ClO+exiJN2sUw2LaOf/sOmYGtles=; b=XBaqlO3zE/RKjeY5amdcLp
 22A+CKUbsRgn4zFUeNq7ooCwFdVeCuySP/HEtVdRy6t1BdP4KXa9MpX0ChJkB3MH
 Wbo0MAK9Kg5WdUDXDiIF3G+nYWHaCQMY7hF/vgyJq2seXg/MOHSaaLDfkH2GPZyF
 pB/iLPJo9RzcmcutS/8RsBsWMFVtj50Eh0diu18qMiegg18IDgONAato2rYVrCJv
 HZUQzN5AB40gi60abnErRZe/KrqLsDMjLTKpGXe44XJF/2NTJ8svVpiXsEmxy4lk
 0JOmn6v/qPkdamABhjA4aDydUWO0KJPO+Xv06ly/neWgMJ3T8/NIBWxW0XjFIS6A
 ==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4ak4uvfx0t-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 27 Nov 2025 05:38:12 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5AR1Ustc000857;
 Thu, 27 Nov 2025 05:38:11 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4akqvy6hh9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 27 Nov 2025 05:38:11 +0000
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com
 [10.20.54.102])
 by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5AR5c7Mx56164728
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 27 Nov 2025 05:38:07 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 5871620043;
 Thu, 27 Nov 2025 05:38:07 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 9BAE020040;
 Thu, 27 Nov 2025 05:38:06 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.124.218.171])
 by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Thu, 27 Nov 2025 05:38:06 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.200.81.1.6\))
Subject: Re: [PATCH] efiemu/loadcore: Add grub_calloc failure check
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <20251126065102.47479-1-avnish@linux.ibm.com>
Date: Thu, 27 Nov 2025 11:07:54 +0530
Cc: daniel.kiper@oracle.com, Avnish Chouhan <avnish@linux.ibm.com>
Message-Id: <B65C33DC-3F2F-4DF2-8772-F61A0CD8156C@linux.ibm.com>
References: <20251126065102.47479-1-avnish@linux.ibm.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3864.200.81.1.6)
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTIyMDAyMSBTYWx0ZWRfX22jvODE2j3l3
 69u1x3R3bVT9DUYPlaOf83XCTTwIjqj6Xvw2ceFefZdtGziugUF/A+r/ldlhVoSMKGiZgaDLuvi
 nD15UfyKanq8W/Q95jRp9WMoOighQC3YmjCjscGvr75/cZlRujJ4RHxpjAWrBQbbYWZgUPvlas0
 QKJ8Vde28iL94qcRF0UfxJ4VMbCHQez5Lo7DKOeUgoEh4rnqjPicnVoK4j7wheUZui9NgDrUpKf
 SeMjo1yV3NjnNKbG7CgZAOP0vekOtUGwxBVVVxYh1qHrey0PeuBkqXxVTb4COQutViAdIJeJqu2
 sBbjNhCvDDInVLyL2ac4IoBdlLDK1/HAzhyxewHdw2wWxKcl8qSZKAobhy9t2cbA2xGVW65j1+m
 waZRRvUMIBAfvvrx/qRAwHv8ixmtGQ==
X-Authority-Analysis: v=2.4 cv=PLoCOPqC c=1 sm=1 tr=0 ts=6927e3c4 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=6UeiqGixMTsA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=mDV3o1hIAAAA:8 a=VnNF1IyMAAAA:8 a=9yYhPW_kftiLtjSqpYwA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: XIXFI8U2RAom7RXgLMAmpd0CZxT_TRNx
X-Proofpoint-GUID: XIXFI8U2RAom7RXgLMAmpd0CZxT_TRNx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-25_02,2025-11-26_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 spamscore=0 adultscore=0 impostorscore=0
 priorityscore=1501 bulkscore=0 malwarescore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2510240000 definitions=main-2511220021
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

Cgo+IE9uIDI2IE5vdiAyMDI1LCBhdCAxMjoyMeKAr1BNLCBBdm5pc2ggQ2hvdWhhbiA8YXZuaXNo
QGxpbnV4LmlibS5jb20+IHdyb3RlOgo+IAo+IEFkZGluZyBhIGZhaWx1cmUgY2hlY2sgaW4gZ3J1
Yl9jYWxsb2MoKS4gSWYgZ3J1Yl9jYWxsb2MgZmFpbHMsCj4gKGUuZy4sIGR1ZSB0byBtZW1vcnkg
YWxsb2NhdGlvbiBmYWlsdXJlKSwgaXQgcmV0dXJucyBOVUxMLiAKPiBUaGVuLCB1c2luZyBncnVi
X2VmaWVtdV9lbGZzeW1zICh3aGljaCB3b3VsZCBiZSBOVUxMKQo+IGxhdGVyIHdpbGwgcmVzdWx0
IGluIGEgbnVsbCBwb2ludGVyIGRlcmVmZXJlbmNlLAo+IGFuZCBjYW4gY2F1c2UgYW4gdW5kZWZp
bmVkIGJlaGF2aW9yLgo+IAo+IFNpZ25lZC1vZmYtYnk6IEF2bmlzaCBDaG91aGFuIDxhdm5pc2hA
bGludXguaWJtLmNvbT4KClJldmlld2VkLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2Fy
QGxpbnV4LmlibS5jb20+CgpUaGFua3MsClN1ZGhha2FyICAKPiAtLS0KPiBncnViLWNvcmUvZWZp
ZW11L2xvYWRjb3JlLmMgfCAzICsrKwo+IDEgZmlsZSBjaGFuZ2VkLCAzIGluc2VydGlvbnMoKykK
PiAKPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2VmaWVtdS9sb2FkY29yZS5jIGIvZ3J1Yi1jb3Jl
L2VmaWVtdS9sb2FkY29yZS5jCj4gaW5kZXggMmI5MjQ2Mi4uNWE2ZDI0NCAxMDA2NDQKPiAtLS0g
YS9ncnViLWNvcmUvZWZpZW11L2xvYWRjb3JlLmMKPiArKysgYi9ncnViLWNvcmUvZWZpZW11L2xv
YWRjb3JlLmMKPiBAQCAtMjAzLDYgKzIwMyw5IEBAIGdydWJfZWZpZW11X2NvdW50X3N5bWJvbHMg
KGNvbnN0IEVsZl9FaGRyICplKQo+ICAgZ3J1Yl9lZmllbXVfZWxmc3ltcyA9IChzdHJ1Y3QgZ3J1
Yl9lZmllbXVfZWxmX3N5bSAqKQo+ICAgICBncnViX2NhbGxvYyAoZ3J1Yl9lZmllbXVfbmVsZnN5
bXMsIHNpemVvZiAoc3RydWN0IGdydWJfZWZpZW11X2VsZl9zeW0pKTsKPiAKPiArICBpZiAoZ3J1
Yl9lZmllbXVfZWxmc3ltcyA9PSBOVUxMKQo+ICsgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJf
RVJSX09VVF9PRl9NRU1PUlksIE5fKCJvdXQgb2YgbWVtb3J5IikpOwo+ICsKPiAgIC8qIFJlbG9j
YXRvcnMgKi8KPiAgIGZvciAoaSA9IDAsIHMgPSAoRWxmX1NoZHIgKikgKChjaGFyICopIGUgKyBl
LT5lX3Nob2ZmKTsKPiAgICAgICAgaSA8IGUtPmVfc2hudW07Cj4gLS0gCj4gMi40Ni4wCj4gCj4g
Cj4gX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KPiBHcnVi
LWRldmVsIG1haWxpbmcgbGlzdAo+IEdydWItZGV2ZWxAZ251Lm9yZwo+IGh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwKCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnVi
LWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1
Yi1kZXZlbAo=
