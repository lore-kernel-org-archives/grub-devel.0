Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 193B3C8303C
	for <grub-devel@archiver.kernel.org>; Tue,  8 Jul 2025 20:44:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uZF9x-00016f-Vp; Tue, 08 Jul 2025 16:43:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1uZDVS-0003Fb-IX
 for grub-devel@gnu.org; Tue, 08 Jul 2025 14:57:56 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1uZDVE-0000vI-Ld
 for grub-devel@gnu.org; Tue, 08 Jul 2025 14:57:26 -0400
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5687wN5p020724;
 Tue, 8 Jul 2025 16:27:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=sZSbyC
 p3sm4x5mQSPoEdJE9qCRggsC3KKcGUOfelGjs=; b=QJ8lyLe5H322tOGXvA7nRl
 pmY8nfgH1spZoa34VODWYFkHnrH9TBtUA09TtY+kAKvd1C9YCasN+zPI8y2aCxCd
 aNhG+msgHOI18y8wPs4XPflEFeAqFSl4nkY+PQL2s+z5RKudJrYMTCGl5royjauE
 ZtegvTk816fxaDeN7CLK8uAqJQFUiIlzAkvKpy0DXIK/iYXs2HGB7tlXhrarEHu1
 dyNA8JvkQHE11arzHiitlQfvL5oMtiZs3NMJZLK2g078LQLs50jYScIBrLBxacTb
 zgHD4exVEFsTRKvx5/G+3rGCKHYGYJX/u8p4nhruUS99LUzJBezm4ssIAtpJdWEg
 ==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 47pur714ue-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 08 Jul 2025 16:27:11 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 568DxDMf021522;
 Tue, 8 Jul 2025 16:27:10 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 47qectm1p9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 08 Jul 2025 16:27:10 +0000
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 568GR9DX9765546
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 8 Jul 2025 16:27:10 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D2B195805A;
 Tue,  8 Jul 2025 16:27:09 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 8A70E5803F;
 Tue,  8 Jul 2025 16:27:09 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Tue,  8 Jul 2025 16:27:09 +0000 (GMT)
Message-ID: <844c274c-9d8b-46b9-b15e-0fb993f4ecb5@linux.ibm.com>
Date: Tue, 8 Jul 2025 12:27:09 -0400
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/7] tss2: Implement grub_tcg2_cap_pcr() for EFI
To: Gary Lin <glin@suse.com>, The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, mchang@suse.com,
 patrick.colp@oracle.com
References: <20250708083135.14809-1-glin@suse.com>
 <20250708083135.14809-4-glin@suse.com>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20250708083135.14809-4-glin@suse.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNzA4MDEzNyBTYWx0ZWRfX4Mn97ddhwJfm
 gi6szOXONzd5/eiq7DWkRITr6GEC13o4hBT6We0hdxCikmMwG+kMqutvDlcV9AeIrp05FzF2NYQ
 Or37igs1DbxlaHHTbznapgHsQsRCWLfR2II6s8rmKtY+7hw3r2epYMoCnp3OKNkFHFuuTqUYvbu
 TMO4TIIwId1bmv6cn7dddxexnovNOh0+IBMaSJGFPZVrfMW6D11m3IReoOaN73KxGLgmPjEsNCt
 hBkBkVRbihI7LiuJDh1QZ6nF8q4M/ers5ignc6R8bzzhiumyh+6EiTtVeF60qrHcCsOZ5Sp7C2G
 jrTL447PAUv3iYdRzB+eBGnwYL9ZXmQrNJmnk4X833gNa05CmEt6rnVsxHoTyKCPHjt6zup4G5F
 6t8JOeeBdZ0A4ic2rK8u42BBTrp0swICwmnCYE49qxZJ3B4gYCDmK5b/vgxwFgVJb8/JgQKH
X-Proofpoint-GUID: miMmuU2N3vAy9G2R_aO3qLSJzJhKK-qg
X-Proofpoint-ORIG-GUID: miMmuU2N3vAy9G2R_aO3qLSJzJhKK-qg
X-Authority-Analysis: v=2.4 cv=W/M4VQWk c=1 sm=1 tr=0 ts=686d46df cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=Wb1JkmetP80A:10 a=iox4zFpeAAAA:8 a=VnNF1IyMAAAA:8
 a=PX8j7HDqYPPKqnk5UUEA:9 a=QEXdDO2ut3YA:10
 a=WzC6qhA0u3u7Ye7llzcV:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.7,FMLib:17.12.80.40
 definitions=2025-07-08_04,2025-07-07_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0
 mlxscore=0 priorityscore=1501 adultscore=0 clxscore=1015 suspectscore=0
 spamscore=0 lowpriorityscore=0 mlxlogscore=999 bulkscore=0 impostorscore=0
 classifier=spam authscore=0 authtc=n/a authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2505280000
 definitions=main-2507080137
Received-SPF: pass client-ip=148.163.156.1; envelope-from=stefanb@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

CgpPbiA3LzgvMjUgNDozMSBBTSwgR2FyeSBMaW4gd3JvdGU6Cj4gVGhpcyBjb21taXQgaW1wbGVt
ZW50cyBncnViX3RjZzJfY2FwX3BjcigpIGZvciBFRkkgYnkgdXNpbmcgdGhlIFVFRkkKPiBUQ0cy
IHByb3RvY29sLCBIYXNoTG9nRXh0ZW5kRXZlbnQsIHRvIGV4dGVuZCB0aGUgc3BlY2lmaWVkIFBD
UiB3aXRoIGEKPiBTRVBBUkFUT1IgZXZlbnQgYW5kIGVuc3VyZSB0aGUgZXZlbnQgd2lsbCBiZSBy
ZWNvcmRlZCBwcm9wZXJseSBpbiB0aGUKCkVWX1NFUEFSQVRPUiA/Cgo+IFRQTSBldmVudCBsb2cu
Cj4gCj4gU2lnbmVkLW9mZi1ieTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+Cj4gLS0tCj4gICBn
cnViLWNvcmUvbGliL2VmaS90Y2cyLmMgfCA0MSArKysrKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysrCj4gICAxIGZpbGUgY2hhbmdlZCwgNDEgaW5zZXJ0aW9ucygrKQo+IAo+IGRp
ZmYgLS1naXQgYS9ncnViLWNvcmUvbGliL2VmaS90Y2cyLmMgYi9ncnViLWNvcmUvbGliL2VmaS90
Y2cyLmMKPiBpbmRleCA4NDFiZjUwYmIuLjgxZjVkZWEyNCAxMDA2NDQKPiAtLS0gYS9ncnViLWNv
cmUvbGliL2VmaS90Y2cyLmMKPiArKysgYi9ncnViLWNvcmUvbGliL2VmaS90Y2cyLmMKPiBAQCAt
MjIsNiArMjIsNyBAQAo+ICAgI2luY2x1ZGUgPGdydWIvZWZpL3RwbS5oPgo+ICAgI2luY2x1ZGUg
PGdydWIvbW0uaD4KPiAgIAo+ICsjaW5jbHVkZSA8dHNzMl90eXBlcy5oPgo+ICAgI2luY2x1ZGUg
PHRjZzIuaD4KPiAgIAo+ICAgc3RhdGljIGdydWJfZXJyX3QKPiBAQCAtMTQxLDMgKzE0Miw0MyBA
QCBncnViX3RjZzJfc3VibWl0X2NvbW1hbmQgKGdydWJfc2l6ZV90IGlucHV0X3NpemUsCj4gICAK
PiAgICAgcmV0dXJuIEdSVUJfRVJSX05PTkU7Cj4gICB9Cj4gKwo+ICtncnViX2Vycl90Cj4gK2dy
dWJfdGNnMl9jYXBfcGNyIChncnViX3VpbnQ4X3QgcGNyKQo+ICt7Cj4gKyAgZ3J1Yl9lcnJfdCBl
cnI7Cj4gKyAgZ3J1Yl9lZmlfc3RhdHVzX3Qgc3RhdHVzOwo+ICsgIGdydWJfZWZpX3RwbTJfcHJv
dG9jb2xfdCAqcHJvdG9jb2w7Cj4gKyAgRUZJX1RDRzJfRVZFTlQgKmV2ZW50Owo+ICsgIGdydWJf
dWludDhfdCBzZXBhcmF0b3JbNF0gPSB7MH07Cj4gKwo+ICsgIGlmIChwY3IgPj0gVFBNX01BWF9Q
Q1JTKQo+ICsgICAgcmV0dXJuIEdSVUJfRVJSX0JBRF9BUkdVTUVOVDsKPiArCj4gKyAgZXJyID0g
dGNnMl9nZXRfcHJvdG9jb2wgKCZwcm90b2NvbCk7Cj4gKyAgaWYgKGVyciAhPSBHUlVCX0VSUl9O
T05FKQo+ICsgICAgcmV0dXJuIGVycjsKPiArCj4gKyAgZXZlbnQgPSBncnViX3phbGxvYyAoc2l6
ZW9mIChFRklfVENHMl9FVkVOVCkgKyBzaXplb2YgKHNlcGFyYXRvcikpOwo+ICsgIGlmICghZXZl
bnQpCj4gKyAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfT1VUX09GX01FTU9SWSwKPiAr
CQkgICAgICAgTl8oImNhbm5vdCBhbGxvY2F0ZSBUUE0gZXZlbnQgYnVmZmVyIikpOwo+ICsKPiAr
ICBldmVudC0+SGVhZGVyLkhlYWRlclNpemUgPSBzaXplb2YgKEVGSV9UQ0cyX0VWRU5UX0hFQURF
Uik7Cj4gKyAgZXZlbnQtPkhlYWRlci5IZWFkZXJWZXJzaW9uID0gMTsKPiArICBldmVudC0+SGVh
ZGVyLlBDUkluZGV4ID0gcGNyOwo+ICsgIGV2ZW50LT5IZWFkZXIuRXZlbnRUeXBlID0gRVZfU0VQ
QVJBVE9SOwo+ICsgIGV2ZW50LT5TaXplID0gc2l6ZW9mICgqZXZlbnQpIC0gc2l6ZW9mIChldmVu
dC0+RXZlbnQpICsgc2l6ZW9mIChzZXBhcmF0b3IpOwo+ICsgIGdydWJfbWVtY3B5IChldmVudC0+
RXZlbnQsIHNlcGFyYXRvciwgc2l6ZW9mIChzZXBhcmF0b3IpKTsKPiArCj4gKwoKT25lIHRvbyBt
YW55IGVtcHR5IGxpbmVzLgoKPiArICBzdGF0dXMgPSBwcm90b2NvbC0+aGFzaF9sb2dfZXh0ZW5k
X2V2ZW50IChwcm90b2NvbCwgMCwKPiArCQkJCQkgICAgKGdydWJfYWRkcl90KSBzZXBhcmF0b3Is
Cj4gKwkJCQkJICAgIHNpemVvZiAoc2VwYXJhdG9yKSwgZXZlbnQpOwo+ICsgIGdydWJfZnJlZSAo
ZXZlbnQpOwo+ICsKPiArICBpZiAoc3RhdHVzICE9IEdSVUJfRUZJX1NVQ0NFU1MpCj4gKyAgICBy
ZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0RFVklDRSwgTl8oImNhbm5vdCBjYXAgUENS
ICV1IiksIHBjcik7Cj4gKwo+ICsgIHJldHVybiBHUlVCX0VSUl9OT05FOwo+ICt9CgpXaXRoIG5p
dCBmaXhlZDoKClJldmlld2VkLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4LmlibS5j
b20+CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1
Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
