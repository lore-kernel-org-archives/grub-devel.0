Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BD766C83F17
	for <grub-devel@archiver.kernel.org>; Thu, 10 Jul 2025 16:58:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uZub1-0007T1-DN; Thu, 10 Jul 2025 12:58:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uZuLB-000476-Ej
 for grub-devel@gnu.org; Thu, 10 Jul 2025 12:41:45 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uZuL8-00019o-Rp
 for grub-devel@gnu.org; Thu, 10 Jul 2025 12:41:45 -0400
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 56A9oBIS006587;
 Thu, 10 Jul 2025 16:41:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=5BLbx2
 7P1r1yrCR0OoyBGjucAT8yKw4DHT3pUatzruM=; b=qOUO2VF7d/+2PtCRnUfeRO
 VH6R5j/V+Fwp8t7bi1cW7y0gnKw/4SJAte24T4mfe7rJDVLQMdyLtonLMUlue5JO
 Hpcq9kN+I6/WSVFSvDbKLZkfZxYFYIQTtsl/OyGafTQuVgTh5t8ZRrtClDnv8tO8
 AOJihhMghJNGcUNtJ0BzoIsaQmI9XjuActStvtpxIflcuFUAhcBbpK5h5EnNBQ1C
 UTv8B57r/Sh5b2s7JVLWFNBwl5g6xwujWJyZPQqmQR/Sc8FTspNaaxwXP3rt51HA
 uWshEo/cSxPYM5rR8xBUabTWDdZ96tQDrzVFXxSK0W95KCtRjnYsiJQyaeu7YEnw
 ==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 47puk4e4rf-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 10 Jul 2025 16:41:40 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 56AFmNPm024317;
 Thu, 10 Jul 2025 16:41:39 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 47qh32p96x-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 10 Jul 2025 16:41:39 +0000
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 56AGfbST58458550
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 10 Jul 2025 16:41:37 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id C188920040;
 Thu, 10 Jul 2025 16:41:37 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 42AE62004B;
 Thu, 10 Jul 2025 16:41:37 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.124.215.126])
 by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Thu, 10 Jul 2025 16:41:37 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3826.600.51.1.1\))
Subject: Re: [PATCH] arm64/xen: Consider alignment calling
 grub_arch_efi_linux_boot_image
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <20250704140619.352303-1-frediano.ziglio@cloud.com>
Date: Thu, 10 Jul 2025 22:11:25 +0530
Cc: Frediano Ziglio <frediano.ziglio@cloud.com>
Message-Id: <538CC9A2-CC40-43C4-A876-297F5CBBA7CE@linux.ibm.com>
References: <20250704140619.352303-1-frediano.ziglio@cloud.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3826.600.51.1.1)
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNzEwMDEzOSBTYWx0ZWRfX+Gsa2G2aFHbE
 O3VvbbQBt8DxiW+EsPQ4oSR3yS0jmOvXYd/jIf4JqyaDl1O8SLF2VsIPmwJJwf0XQMpoIwnZJWD
 gdHPtOSW17MhuBa7csiETnGYux2tVv0RgapX9zP2XIX79DZLQ3nKv/U7T6CiYaLeH7KJCfcKqr2
 VtSkc1ai6nXzAeXDDuORkbOBH7iElITJaKDZIFrk9XMYBevFYUplsfxzvwkZ0B5Ht5KU6KnimuN
 Wdh5sa5mh4xmVQgsUFbXyU+xZX7keWyI48Asf21dbIZ721lqJmS4s8USLVS3moUWAb9ZtEcmhr/
 J0ErBi9SEAb0dfevRfdSXyKQ0NxzpOMtvuJmLw40Hol50MF/ZUm5+aNLR0oM4sxWqCcyA8qBq4e
 zPnlKuOc02OomsPqHjW4jUy7Hin7NZS1oRQgV3kOexbfdKMGBXUWh7E0zZCqUyz2j5mf4LLa
X-Authority-Analysis: v=2.4 cv=XYeJzJ55 c=1 sm=1 tr=0 ts=686fed44 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=Wb1JkmetP80A:10 a=mDV3o1hIAAAA:8 a=I779YDaTAAAA:8
 a=VnNF1IyMAAAA:8 a=LeTbqRop6qV4zhQfAZIA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: 89poNwghKoZrrISSxO25hjDyqbf4x1hJ
X-Proofpoint-GUID: 89poNwghKoZrrISSxO25hjDyqbf4x1hJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.7,FMLib:17.12.80.40
 definitions=2025-07-10_04,2025-07-09_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 suspectscore=0
 mlxscore=0 impostorscore=0 phishscore=0 bulkscore=0 clxscore=1015
 spamscore=0 mlxlogscore=999 classifier=spam authscore=0 authtc=n/a authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2505280000
 definitions=main-2507100139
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

Cgo+IE9uIDQgSnVsIDIwMjUsIGF0IDc6MzbigK9QTSwgRnJlZGlhbm8gWmlnbGlvIHZpYSBHcnVi
LWRldmVsIDxncnViLWRldmVsQGdudS5vcmc+IHdyb3RlOgo+IAo+IFRoZSBYZW4gaW1hZ2UgaXMg
bG9hZGVkIGFsaWdubWVudCwgbm90IGFsd2F5cyBhdCAic3RhcnQiLgo+IAo+IFNpZ25lZC1vZmYt
Ynk6IEZyZWRpYW5vIFppZ2xpbyA8ZnJlZGlhbm8uemlnbGlvQGNsb3VkLmNvbT4KPiAtLS0KClJl
dmlld2VkLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+Cgo+
ICBncnViLWNvcmUvbG9hZGVyL2FybTY0L3hlbl9ib290LmMgfCAxMCArKysrKysrLS0tCj4gMSBm
aWxlIGNoYW5nZWQsIDcgaW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkKPiAKPiBkaWZmIC0t
Z2l0IGEvZ3J1Yi1jb3JlL2xvYWRlci9hcm02NC94ZW5fYm9vdC5jIGIvZ3J1Yi1jb3JlL2xvYWRl
ci9hcm02NC94ZW5fYm9vdC5jCj4gaW5kZXggOGRiMWQ5ZGIwLi4yNmZmZDk3OTQgMTAwNjQ0Cj4g
LS0tIGEvZ3J1Yi1jb3JlL2xvYWRlci9hcm02NC94ZW5fYm9vdC5jCj4gKysrIGIvZ3J1Yi1jb3Jl
L2xvYWRlci9hcm02NC94ZW5fYm9vdC5jCj4gQEAgLTI0NywxMyArMjQ3LDE3IEBAIGZhaWw6Cj4g
c3RhdGljIGdydWJfZXJyX3QKPiB4ZW5fYm9vdCAodm9pZCkKPiB7Cj4gKyAgZ3J1Yl9hZGRyX3Qg
c3RhcnQ7Cj4gKwo+ICAgZ3J1Yl9lcnJfdCBlcnIgPSBmaW5hbGl6ZV9wYXJhbXNfeGVuX2Jvb3Qg
KCk7Cj4gICBpZiAoZXJyKQo+ICAgICByZXR1cm4gZXJyOwo+IAo+IC0gIHJldHVybiBncnViX2Fy
Y2hfZWZpX2xpbnV4X2Jvb3RfaW1hZ2UgKHhlbl9oeXBlcnZpc29yLT5zdGFydCwKPiAtCQkJCQkg
IHhlbl9oeXBlcnZpc29yLT5zaXplLAo+IC0JCQkJCSAgeGVuX2h5cGVydmlzb3ItPmNtZGxpbmUp
Owo+ICsgIHN0YXJ0ID0geGVuX2Jvb3RfYWRkcmVzc19hbGlnbiAoeGVuX2h5cGVydmlzb3ItPnN0
YXJ0LAo+ICsJCQkJICB4ZW5faHlwZXJ2aXNvci0+YWxpZ24pOwo+ICsgIHJldHVybiBncnViX2Fy
Y2hfZWZpX2xpbnV4X2Jvb3RfaW1hZ2UgKHN0YXJ0LAo+ICsJCQkJCSB4ZW5faHlwZXJ2aXNvci0+
c2l6ZSwKPiArCQkJCQkgeGVuX2h5cGVydmlzb3ItPmNtZGxpbmUpOwo+IH0KPiAKPiBzdGF0aWMg
dm9pZAo+IC0tIAo+IDIuNDMuMAo+IAo+IAo+IF9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCj4gR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKPiBHcnViLWRldmVs
QGdudS5vcmcKPiBodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1
Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
