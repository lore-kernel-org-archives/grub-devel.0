Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CA8D3EDA689
	for <grub-devel@archiver.kernel.org>; Tue,  3 Mar 2026 15:21:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vxRYS-0002kF-Ne; Tue, 03 Mar 2026 10:21:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vxRYG-0002UI-RU
 for grub-devel@gnu.org; Tue, 03 Mar 2026 10:20:49 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vxRYB-0005sz-OH
 for grub-devel@gnu.org; Tue, 03 Mar 2026 10:20:47 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6236F9tM2560406; Tue, 3 Mar 2026 15:20:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=h//kGg
 eMJZ6rdSt67xDhBar1AMlRFWrAgD7ef44Qprc=; b=UPHXbeBRbPuxXO/GVjQ0Zt
 SDAy0QnM/8TUQmuG5JTe3/bwTuW0uU7Q2wxkG4lYaVvm1ScGt1ZXhGjqgeBb/PxV
 l85/bMbIt54ZdBz+OlbkMlQu/RWNQ/np5Y3RJ0M0B0pSbBOXIyXDxInaAUaBvTId
 sq3h1O1+3f6oTVu/s5bsiNOaGLnL0nd+U1bdXx1ApyWv2qvr5WFeR/1dSHS8+PT/
 PXfjQ1QffzwDIIPeqEyffKkOzN/2lQl1PvT3QLa0MuR7SPAe1BJ+0N0Li5GwmIWr
 u8DVW7FW4Z7U/60W4usaHp5wPgSUToASziPLEti82sdYqf1DJgdEoeHjnu/HAhzQ
 ==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4cksrj3kej-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 03 Mar 2026 15:20:40 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 623EWoEM010335;
 Tue, 3 Mar 2026 15:20:39 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4cmc6k2smm-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 03 Mar 2026 15:20:38 +0000
Received: from smtpav01.fra02v.mail.ibm.com (smtpav01.fra02v.mail.ibm.com
 [10.20.54.100])
 by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 623FKY1U50004230
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 3 Mar 2026 15:20:34 GMT
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 930D02004B;
 Tue,  3 Mar 2026 15:20:34 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 2061720040;
 Tue,  3 Mar 2026 15:20:33 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.124.210.190])
 by smtpav01.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Tue,  3 Mar 2026 15:20:32 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.400.21\))
Subject: Re: [PATCH] powerpc_ieee1275: Excluding the PKS for grub-emu on
 32-bit PowerPC
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <CAEaD8JPrDY4aKZUNmmYEkMjT9no0RVXvDnaAEFC9-3-=GHqsJg@mail.gmail.com>
Date: Tue, 3 Mar 2026 20:50:21 +0530
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>, sridharm@linux.ibm.com,
 ssrish@linux.ibm.com, Marta Lewandowska <mlewando@redhat.com>,
 Stefan Berger <stefanb@linux.ibm.com>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Message-Id: <0BDF339B-5F0F-4D4E-A65A-7199C4F2EA03@linux.ibm.com>
References: <20260227134143.72746-1-sudhakar@linux.ibm.com>
 <CAEaD8JPrDY4aKZUNmmYEkMjT9no0RVXvDnaAEFC9-3-=GHqsJg@mail.gmail.com>
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
X-Mailer: Apple Mail (2.3864.400.21)
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=Rp/I7SmK c=1 sm=1 tr=0 ts=69a6fc48 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=Yq5XynenixoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=pGLkceISAAAA:8
 a=VnNF1IyMAAAA:8 a=CdqRcTH0VvPgf502sYsA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYwMzAzMDEyMSBTYWx0ZWRfX1hakntkSOW3b
 Ca9/IBt9H4xAOXGq43bg4i4OJPNXnYW2oH9mAJwA+jy22oC9doJsuIfvk5MBkk8DceVrY43O0qd
 agQIC2sA9ROuZP5/+Ypyc5TyTpg9SO7H+pcxnRoUQEmTqBQhpSNj6q+ZRk7dgWcMR9FIfgro8Z6
 WJBz+Z1xT0PVvomIa+JUYGnbKsGEZKyV5BzSz/q2B7mdLM0FnVsgOJ86FbFQImnoq4qOyWD1ccM
 g3FoBsZgUFbnVOcaYSZydyZuLtdhJDFdu3EAYAVGSpK4HZOXKhCU9t9lgABFTde+8eNc4BssdhY
 7B7D/9ypWmUowTeBJ5m+YFThPkVtOHii3kMTBAzjE242Hf+QOIk88TbxHoEt93OnVgLBUAOfS/n
 37RdXINxnIrPqv/ohhPVfvj422eJ6lnjujUexlwokdOvG0uIgHcVuOl/8VpZLuST5bYVkpY/c/6
 PtNo8hg+L8vrALUjEPw==
X-Proofpoint-GUID: XEE8DIP9h6KVhz3i2-rlp0yE1fuziH0r
X-Proofpoint-ORIG-GUID: rEzaaS1X8poivb3fWyP9ypeBzI69K8UE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.51,FMLib:17.12.100.49
 definitions=2026-03-02_05,2026-03-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 spamscore=0 phishscore=0 adultscore=0
 bulkscore=0 clxscore=1015 impostorscore=0 malwarescore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2602130000 definitions=main-2603030121
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -11
X-Spam_score: -1.2
X-Spam_bar: -
X-Spam_report: (-1.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.322, RCVD_IN_VALIDITY_SAFE_BLOCKED=1.141,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

Cgo+IE9uIDI4IEZlYiAyMDI2LCBhdCAzOjQ54oCvQU0sIFZsYWRpbWlyICdwaGNvZGVyJyBTZXJi
aW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNvbT4gd3JvdGU6Cj4gCj4gVGhpcyBNZXNzYWdlIElzIEZy
b20gYW4gRXh0ZXJuYWwgU2VuZGVyCj4gVGhpcyBtZXNzYWdlIGNhbWUgZnJvbSBvdXRzaWRlIHlv
dXIgb3JnYW5pemF0aW9uLgo+IFJlcG9ydCBTdXNwaWNpb3VzCj4gVGhlIGhlYWRlciBpcyB1bmRl
ciBwb3dlcnBjL2llZWUxMjc1LiBIb3cgZG9lcyBpdCBnZXQgaW5jbHVkZWQgaW4gdGhlIGZpcnN0
IHBsYWNlPyBUaGUgcHJvYmxlbSBpcyB3aXRoIGl0J3MgaW5jbHVkaW5nIGluIGVtdSwgbm90IGl0
cyBjb250ZW50cwoKVGhhbmsgeW91IGZvciB5b3VyIHJldmlldywgVmxhZGltaXIuCgpZZXMuIFlv
dSBhcmUgcmlnaHQuIEknbGwgZml4IGl0IGluIHYyLgoKVGhhbmtzLApTdWRoYWthcgo+IAo+IFJl
Z2FyZHMKPiAKPiBMZSB2ZW4uIDI3IGbDqXZyLiAyMDI2LCAxNjo0MiwgU3VkaGFrYXIgS3VwcHVz
YW15IDxzdWRoYWthckBsaW51eC5pYm0uY29tPiBhIMOpY3JpdCA6Cj4gQ29uZmlndXJpbmcgdGhl
IGJ1aWxkIHdpdGggLS13aXRoLXBsYXRmb3JtPWVtdSBmYWlscyBvbiAzMi1iaXQgUG93ZXJQQyB3
aXRoOgo+IAo+IC91c3IvYmluL2xkOiBhcHBlbmRlZHNpZy5tb2R1bGU6IGluIGZ1bmN0aW9uIGBn
cnViX21vZF9pbml0JzoKPiAvaG9tZS9nbGF1Yml0ei9ncnViL2dydWItY29yZS9jb21tYW5kcy9h
cHBlbmRlZHNpZy9hcHBlbmRlZHNpZy5jOjE2MTU6KC50ZXh0KzB4MmFiNCk6IHVuZGVmaW5lZCBy
ZWZlcmVuY2UgdG8gYGdydWJfcGtzX2dldF9rZXlzdG9yZScKPiAvdXNyL2Jpbi9sZDogYXBwZW5k
ZWRzaWcubW9kdWxlOiBpbiBmdW5jdGlvbiBgY3JlYXRlX2Ric19mcm9tX3Brcyc6Cj4gL2hvbWUv
Z2xhdWJpdHovZ3J1Yi9ncnViLWNvcmUvY29tbWFuZHMvYXBwZW5kZWRzaWcvYXBwZW5kZWRzaWcu
YzoxNDAwOigudGV4dCsweDJjM2MpOiB1bmRlZmluZWQgcmVmZXJlbmNlIHRvIGBncnViX3Brc19m
cmVlX2RhdGEnCj4gY29sbGVjdDI6IGVycm9yOiBsZCByZXR1cm5lZCAxIGV4aXQgc3RhdHVzCj4g
Cj4gRml4aW5nIHRoaXMgYnkgZXhjbHVkaW5nIHRoZSBQbGF0Zm9ybSBLZXlzdG9yZSAoUEtTKSBm
b3IgZ3J1Yi1lbXUgb24gMzItYml0IFBvd2VyUEMuCj4gCj4gUmVwb3J0ZWQtYnk6IEpvaG4gUGF1
bCBBZHJpYW4gR2xhdWJpdHogPGdsYXViaXR6QHBoeXNpay5mdS1iZXJsaW4uZGU+Cj4gU2lnbmVk
LW9mZi1ieTogU3VkaGFrYXIgS3VwcHVzYW15IDxzdWRoYWthckBsaW51eC5pYm0uY29tPgo+IC0t
LQo+ICBpbmNsdWRlL2dydWIvcG93ZXJwYy9pZWVlMTI3NS9wbGF0Zm9ybV9rZXlzdG9yZS5oIHwg
MiArLQo+ICAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKPiAK
PiBkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL3Bvd2VycGMvaWVlZTEyNzUvcGxhdGZvcm1fa2V5
c3RvcmUuaCBiL2luY2x1ZGUvZ3J1Yi9wb3dlcnBjL2llZWUxMjc1L3BsYXRmb3JtX2tleXN0b3Jl
LmgKPiBpbmRleCA5MzFhZGEyMjQuLjNiZmI1OTRhMyAxMDA2NDQKPiAtLS0gYS9pbmNsdWRlL2dy
dWIvcG93ZXJwYy9pZWVlMTI3NS9wbGF0Zm9ybV9rZXlzdG9yZS5oCj4gKysrIGIvaW5jbHVkZS9n
cnViL3Bvd2VycGMvaWVlZTEyNzUvcGxhdGZvcm1fa2V5c3RvcmUuaAo+IEBAIC05Niw3ICs5Niw3
IEBAIHN0cnVjdCBncnViX3Brcwo+ICB9Owo+ICB0eXBlZGVmIHN0cnVjdCBncnViX3BrcyBncnVi
X3Brc190Owo+IAo+IC0jaWYgZGVmaW5lZChfX3Bvd2VycGNfXykKPiArI2lmIGRlZmluZWQoX19w
b3dlcnBjX18pICYmICEoR1JVQl9NQUNISU5FX0VNVSkKPiAgLyogSW5pdGlhbGl6YXRpb24gb2Yg
dGhlIFBsYXRmb3JtIEtleXN0b3JlLiAqLwo+ICBleHRlcm4gdm9pZAo+ICBncnViX3Brc19rZXlz
dG9yZV9pbml0ICh2b2lkKTsKPiAtLSAKPiAyLjUwLjEgKEFwcGxlIEdpdC0xNTUpCgoKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
