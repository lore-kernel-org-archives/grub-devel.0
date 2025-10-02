Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C5CCDCAC5B0
	for <grub-devel@archiver.kernel.org>; Thu,  2 Oct 2025 13:04:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v4Ixr-00086G-0y; Thu, 02 Oct 2025 09:03:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1v4Ixi-00084Y-RP
 for grub-devel@gnu.org; Thu, 02 Oct 2025 09:03:11 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1v4IxX-0005vD-IZ
 for grub-devel@gnu.org; Thu, 02 Oct 2025 09:03:10 -0400
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5925R42J022950;
 Thu, 2 Oct 2025 13:02:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=vLvD5Q
 hGRO6pKN0oKES/FJFBoz5rxF6paaq9v+3kQ08=; b=tSKwAP1psqakC69/KN4jEA
 kR0Prcb+joJ833v64rWFbVK40Y3C5FY9pSssFSiVe18hAoIobnrmlFPoNAhw7dLV
 d4RF7jGsm+FsgNB+2auuqG2OpowXsAsVTrAOW9T16abpueheW4kF5KxnHLxV0qD1
 2TLK3LBZkOw5t+C4R/CvYgsFAgyKN20v3VF9L5yjHUq8PW/5XCY1yqERjHoZy3hi
 ILo5Ykmyowmu9kXr47aT8Dr7MXvixwgIPD7Sod+FwaNJZMS3oWqM0Cm6Edne0Muh
 AzA3gran+WgSmntlLKy+h5vz2kPTlQXw6KZ83OpYfSzsFe674zgTtzc+lj80FDRA
 ==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 49e7e7nk1q-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 02 Oct 2025 13:02:46 +0000 (GMT)
Received: from m0360083.ppops.net (m0360083.ppops.net [127.0.0.1])
 by pps.reinject (8.18.1.12/8.18.0.8) with ESMTP id 592CvP1d023060;
 Thu, 2 Oct 2025 13:02:45 GMT
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 49e7e7nk1k-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 02 Oct 2025 13:02:45 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5928Ymnm007331;
 Thu, 2 Oct 2025 13:02:44 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 49eurk5xye-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 02 Oct 2025 13:02:44 +0000
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 592D2gMY31982090
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 2 Oct 2025 13:02:43 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 844BA5806A;
 Thu,  2 Oct 2025 13:02:42 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id C879B58060;
 Thu,  2 Oct 2025 13:02:41 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Thu,  2 Oct 2025 13:02:41 +0000 (GMT)
Message-ID: <d299cf48-2cc5-4c89-95a6-dd39d9f4b4c0@linux.ibm.com>
Date: Thu, 2 Oct 2025 09:02:41 -0400
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v14 02/20] crypto: Move storage for grub_crypto_pk_* to
 crypto.c
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>, grub-devel@gnu.org
References: <20251002123118.29276-1-sudhakar@linux.ibm.com>
 <20251002123118.29276-3-sudhakar@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <20251002123118.29276-3-sudhakar@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: OmW-o_IKNonNr-4vLpGqCDtYaUtRmS1x
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwOTI3MDAyMCBTYWx0ZWRfX6jSPI6aiTsOy
 549iu+76QJrPRh6kTosBBc3c3nZRXx57GT1Y1rl6ikSlNsSviOVQ0oLGfZw4jtodNOgcQ1CYc3P
 bLxHZHa861s+WO8cw9f0DT/eGnoO43SB+tA/OezLKVV4pV3GLOnVN1pLAmAXwKyxwMm5i47bGCE
 ExtTRHpf+wfy6SSIAqTx4R1U2C0n06Q4o4iifkrrEsbdFyruMbTthLkqRJjtXWDYbANkyVMqU8y
 0han52MWpiyjtJRSolQ7lHnkAlPG28eVTGKWJVCqVWjgNrX1Tdr1SJzy1gLZlSC2T6/Y+CzE6CI
 nrCEp6O7WHSGSQz6Wj7rL9UMJAub8/ZLF+WEK1zsygDZiOJBKzXdowBHIaXljFEzY3UbTYbtqps
 FPBD9ZcJw1kO5TsGW3K2Gk0ocJIT3g==
X-Proofpoint-GUID: dAH4__GUsbZvCbG76r7fWq2w_Xumxg-m
X-Authority-Analysis: v=2.4 cv=Jvj8bc4C c=1 sm=1 tr=0 ts=68de77f6 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=x6icFKpwvdMA:10 a=JuTF4qcAAAAA:8 a=VnNF1IyMAAAA:8
 a=pGLkceISAAAA:8 a=yPCof4ZbAAAA:8 a=MyCk58jH_Jno6iXObMIA:9 a=QEXdDO2ut3YA:10
 a=WlT8qwTXB_Kj6um4hl3b:22 a=cPQSjfK2_nFv0Q5t_7PE:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-02_05,2025-10-02_03,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 phishscore=0 bulkscore=0 clxscore=1011 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2509150000
 definitions=main-2509270020
Received-SPF: pass client-ip=148.163.156.1; envelope-from=stefanb@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_PASS=-0.001, T_SPF_HELO_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
From: Stefan Berger via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Stefan Berger <stefanb@linux.ibm.com>, dja@axtens.net,
 jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 mlewando@redhat.com, avnish@linux.ibm.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com, sridharm@linux.ibm.com,
 Vladimir Serbinenko <phcoder@gmail.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

CgpPbiAxMC8yLzI1IDg6MzAgQU0sIFN1ZGhha2FyIEt1cHB1c2FteSB3cm90ZToKPiBGcm9tOiBE
YW5pZWwgQXh0ZW5zIDxkamFAYXh0ZW5zLm5ldD4KPiAKPiBUaGUgd2F5IGdjcnlfcnNhIGFuZCBm
cmllbmRzICh0aGUgYXN5bW1ldHJpYyBjaXBoZXJzKSBhcmUgbG9hZGVkIGZvciB0aGUKPiBwZ3Ag
bW9kdWxlIGlzIGEgYml0IHF1aXJreS4KPiAKPiBpbmNsdWRlL2dydWIvY3J5cHRvLmggY29udGFp
bnM6Cj4gICAgZXh0ZXJuIHN0cnVjdCBnY3J5X3BrX3NwZWMgKmdydWJfY3J5cHRvX3BrX3JzYTsK
PiAKPiBjb21tYW5kcy9wZ3AuYyBjb250YWlucyB0aGUgYWN0dWFsIHN0b3JhZ2U6Cj4gICAgc3Ry
dWN0IGdjcnlfcGtfc3BlYyAqZ3J1Yl9jcnlwdG9fcGtfcnNhOwo+IAo+IEFuZCB0aGUgbW9kdWxl
IGl0c2VsZiBzYXZlcyB0byB0aGUgc3RvcmFnZSBpbiBwZ3AuYzoKPiAgICBHUlVCX01PRF9JTklU
KGdjcnlfcnNhKQo+ICAgIHsKPiAgICAgIGdydWJfY3J5cHRvX3BrX3JzYSA9ICZfZ2NyeV9wdWJr
ZXlfc3BlY19yc2E7Cj4gICAgfQo+IAo+IFRoaXMgaXMgYW5ub3lpbmc6IGdjcnlfcnNhIG5vdyBo
YXMgYSBkZXBlbmRlbmN5IG9uIHBncCEKPiAKPiBXZSB3YW50IHRvIGJlIGFibGUgdG8gYnJpbmcg
aW4gZ2NyeV9yc2Egd2l0aG91dCBicmluZ2luZyBpbiBQR1AsIHNvIG1vdmUgdGhlCj4gc3RvcmFn
ZSB0byBjcnlwdG8uYy4KPiAKPiBQcmV2aW91c2x5LCBnY3J5X3JzYSBkZXBlbmRlZCBvbiBwZ3Ag
YW5kIG1waS4gTm93IGl0IGRlcGVuZHMgb24gY3J5cHRvIGFuZCBtcGkuCj4gQXMgcGdwIGRlcGVu
ZHMgb24gY3J5cHRvLCB0aGlzIGRvZXNuJ3QgYWRkIGFueSBuZXcgbW9kdWxlIGRlcGVuZGVuY2ll
cyB1c2luZwo+IHRoZSBQR1AgdmVyZmllci4KPiAKPiBbRldJVywgdGhlIHN0b3J5IGlzIGRpZmZl
cmVudCBmb3IgdGhlIHN5bW1ldHJpYyBjaXBoZXJzLiBjcnlwdG9kaXNrIGFuZCBmcmllbmRzCj4g
KHpmcyBlbmNyeXB0aW9uIGV0YykgdXNlIGdydWJfY3J5cHRvX2xvb2t1cF9jaXBoZXJfYnlfbmFt
ZSgpIHRvIGdldCBhIGNpcGhlcgo+IGhhbmRsZS4gVGhhdCBkZXBlbmRzIG9uIGdydWJfY2lwaGVy
cyBiZWluZyBwb3B1bGF0ZWQgYnkgcGVvcGxlIGNhbGxpbmcKPiBncnViX2NpcGhlcl9yZWdpc3Rl
ci4gaW1wb3J0X2djcnkucHkgZW5zdXJlcyB0aGF0IHRoZSBzeW1tZXRyaWMgY2lwaGVycyBjYWxs
IGl0Ll0KPiAKPiBTaWduZWQtb2ZmLWJ5OiBEYW5pZWwgQXh0ZW5zIDxkamFAYXh0ZW5zLm5ldD4K
PiBTaWduZWQtb2ZmLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5j
b20+Cj4gUmV2aWV3ZWQtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGludXguaWJtLmNvbT4K
PiBSZXZpZXdlZC1ieTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Cj4g
UmV2aWV3ZWQtYnk6IEF2bmlzaCBDaG91aGFuIDxhdm5pc2hAbGludXguaWJtLmNvbT4KPiBSZXZp
ZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KPiAtLS0KPiAg
IGdydWItY29yZS9jb21tYW5kcy9wZ3AuYyB8IDQgLS0tLQo+ICAgZ3J1Yi1jb3JlL2xpYi9jcnlw
dG8uYyAgIHwgNCArKysrCj4gICAyIGZpbGVzIGNoYW5nZWQsIDQgaW5zZXJ0aW9ucygrKSwgNCBk
ZWxldGlvbnMoLSkKPiAKPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL3BncC5jIGIv
Z3J1Yi1jb3JlL2NvbW1hbmRzL3BncC5jCj4gaW5kZXggZTYxODg3ODYyLi4yNTFlZDFiMDYgMTAw
NjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL3BncC5jCj4gKysrIGIvZ3J1Yi1jb3JlL2Nv
bW1hbmRzL3BncC5jCj4gQEAgLTEzNiwxMCArMTM2LDYgQEAgc3RydWN0IHNpZ25hdHVyZV92NF9o
ZWFkZXIKPiAgICAgZ3J1Yl91aW50MTZfdCBoYXNoZWRfc3ViOwo+ICAgfSBHUlVCX1BBQ0tFRDsK
PiAgIAo+IC1zdHJ1Y3QgZ2NyeV9wa19zcGVjICpncnViX2NyeXB0b19wa19kc2E7Cj4gLXN0cnVj
dCBnY3J5X3BrX3NwZWMgKmdydWJfY3J5cHRvX3BrX2VjZHNhOwo+IC1zdHJ1Y3QgZ2NyeV9wa19z
cGVjICpncnViX2NyeXB0b19wa19yc2E7Cj4gLQo+ICAgc3RydWN0Cj4gICB7Cj4gICAgIGNvbnN0
IGNoYXIgKm5hbWU7Cj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9saWIvY3J5cHRvLmMgYi9ncnVi
LWNvcmUvbGliL2NyeXB0by5jCj4gaW5kZXggZGQ2MGRkNGFjLi4yOTJiNzQ3YjIgMTAwNjQ0Cj4g
LS0tIGEvZ3J1Yi1jb3JlL2xpYi9jcnlwdG8uYwo+ICsrKyBiL2dydWItY29yZS9saWIvY3J5cHRv
LmMKPiBAQCAtMTcwLDYgKzE3MCwxMCBAQCBncnViX21kX3VucmVnaXN0ZXIgKGdjcnlfbWRfc3Bl
Y190ICpjaXBoZXIpCj4gICAgICAgICB9Cj4gICB9Cj4gICAKPiArc3RydWN0IGdjcnlfcGtfc3Bl
YyAqZ3J1Yl9jcnlwdG9fcGtfZHNhOwo+ICtzdHJ1Y3QgZ2NyeV9wa19zcGVjICpncnViX2NyeXB0
b19wa19lY2RzYTsKPiArc3RydWN0IGdjcnlfcGtfc3BlYyAqZ3J1Yl9jcnlwdG9fcGtfcnNhOwo+
ICsKPiAgIHZvaWQKPiAgIGdydWJfY3J5cHRvX2hhc2ggKGNvbnN0IGdjcnlfbWRfc3BlY190ICpo
YXNoLCB2b2lkICpvdXQsIGNvbnN0IHZvaWQgKmluLAo+ICAgCQkgIGdydWJfc2l6ZV90IGlubGVu
KQoKQWdhaW4sClJldmlld2VkLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4LmlibS5j
b20+CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnVi
LWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUu
b3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
