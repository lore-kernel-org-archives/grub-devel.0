Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AA5E1C19F2E
	for <grub-devel@archiver.kernel.org>; Thu, 27 Feb 2025 15:27:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tnfn0-0006QO-N8; Thu, 27 Feb 2025 10:27:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1tnfmy-0006G7-7E
 for grub-devel@gnu.org; Thu, 27 Feb 2025 10:27:04 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1tnfmv-0000Xy-UE
 for grub-devel@gnu.org; Thu, 27 Feb 2025 10:27:03 -0500
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51RFNiO9009263;
 Thu, 27 Feb 2025 15:26:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=SVIHzE
 vIdzc59PgolC0HCngExM90PtPn3OA0dTyVQaQ=; b=lAteCTSndx75c8lxaggMZV
 wYz4LPvGr8QUS46NQyzQHzLWC4Wt3+gYLJP0PwFiiDh27GPHvbM7+gsJIrC51phl
 ZZj4U1K9ZRmyxlZbtJE7vujvpPYA3fzA6soayExOLP1QnT9OqC1H9MaXHVOokgAL
 Wx3AuEqn/w3ewmW4wCUnD60eYeoIJeBE3jQtAT/s9G/OV+xh5wyOXyHySXHCszt8
 9g8oJ4qNrMkUzryFcrv8GGMHxut+yRTuOhJwb1f2LiKq5sQfrkUHDi6OCmYXolyW
 dFH6C7ERzsQXUba1o0buEc6rtNkTj+Wr1BDfsPOcJuvuWDGiDPheb35zn2yCDmpA
 ==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 452js6thp8-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 27 Feb 2025 15:26:58 +0000 (GMT)
Received: from m0356516.ppops.net (m0356516.ppops.net [127.0.0.1])
 by pps.reinject (8.18.0.8/8.18.0.8) with ESMTP id 51RFOgMB001423;
 Thu, 27 Feb 2025 15:26:57 GMT
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 452js6thp5-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 27 Feb 2025 15:26:57 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 51RC7HEK012507;
 Thu, 27 Feb 2025 15:26:57 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 44ys9ysh1t-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 27 Feb 2025 15:26:57 +0000
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com
 [10.241.53.104])
 by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 51RFQtin34341602
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 27 Feb 2025 15:26:55 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 6EC5F58065;
 Thu, 27 Feb 2025 15:26:55 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id DEF635805D;
 Thu, 27 Feb 2025 15:26:54 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Thu, 27 Feb 2025 15:26:54 +0000 (GMT)
MIME-Version: 1.0
Date: Thu, 27 Feb 2025 20:56:54 +0530
From: sudhakar <sudhakar@linux.ibm.com>
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, dja@axtens.net,
 jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, stefanb@linux.ibm.com,
 avnish@linux.ibm.com, nayna@linux.ibm.com, ssrish@linux.ibm.com
Subject: Re: [PATCH v1 05/21] pgp: factor out rsa_pad
In-Reply-To: <CAEaD8JOJ6EHDv8pzKNwX0c3CbO4CjM0uNj_7ATLvsr5iEj7V1Q@mail.gmail.com>
References: <20241218145647.1390837-1-sudhakar@linux.ibm.com>
 <20241218145647.1390837-6-sudhakar@linux.ibm.com>
 <CAEaD8JOJ6EHDv8pzKNwX0c3CbO4CjM0uNj_7ATLvsr5iEj7V1Q@mail.gmail.com>
Message-ID: <10cdca68e567184c576a5b5f0148f1af@linux.ibm.com>
X-Sender: sudhakar@linux.ibm.com
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: 0ipVU_1y__Bbwq0I-pQQfYWIaUoqRNEx
X-Proofpoint-ORIG-GUID: YQD4b9pjXC4SBKVevw_4CIZRd2EKUgMS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-27_06,2025-02-27_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0
 priorityscore=1501 phishscore=0 spamscore=0 suspectscore=0 mlxscore=0
 adultscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 mlxlogscore=999 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2502100000 definitions=main-2502270114
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=0.001, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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

T24gMjAyNS0wMS0wNSAwMDoxMCwgVmxhZGltaXIgJ3BoY29kZXInIFNlcmJpbmVua28gd3JvdGU6
Cj4gcnNhX3BhZCB3aWxsIGJlIHJlbW92ZWQgd2hlbiB3ZSB1cGRhdGUgbGliZ2NyeXB0IChzZWUg
cGVuZGluZyBwYXRjaCkuCj4gQ2FuIHdlIGFjY29tbW9kYXRlIGZvciB0aGlzPwo+IAo+IE9uIFdl
ZCwgRGVjIDE4LCAyMDI0IGF0IDU6NTjigK9QTSBTdWRoYWthciBLdXBwdXNhbXkKPiA8c3VkaGFr
YXJAbGludXguaWJtLmNvbT4gd3JvdGU6Cj4+IAo+PiBGcm9tOiBEYW5pZWwgQXh0ZW5zIDxkamFA
YXh0ZW5zLm5ldD4KPj4gCj4+IHJzYV9wYWQgZG9lcyB0aGUgUEtDUyMxIHYxLjUgcGFkZGluZyBm
b3IgdGhlIFJTQSBzaWduYXR1cmUgc2NoZW1lLgo+PiBXZSB3YW50IHRvIHVzZSBpdCBpbiBvdGhl
ciBSU0Egc2lnbmF0dXJlIHZlcmlmaWNhdGlvbiBhcHBsaWNhdGlvbnMuCj4+IAo+PiBJIGNvbnNp
ZGVyZWQgYW5kIHJlamVjdGVkIHB1dHRpbmcgaXQgaW4gbGliL2NyeXB0by5jLiBUaGF0IGZpbGUg
Cj4+IGRvZXNuJ3QKPj4gY3VycmVudGx5IHJlcXVpcmUgYW55IE1QSSBmdW5jdGlvbnMsIGJ1dCBy
c2FfcGFkIGRvZXMuIFRoYXQncyBub3Qgc28KPj4gbXVjaCBvZiBhIHByb2JsZW0gZm9yIHRoZSBn
cnViIGtlcm5lbCBhbmQgbW9kdWxlcywgYnV0IGNyeXB0by5jIGFsc28KPj4gZ2V0cyBidWlsdCBp
bnRvIGFsbCB0aGUgZ3J1YiB1dGlsaXRpZXMuIFNvIC0gZGVzcGl0ZSB0aGUgdXRpbHMgbm90Cj4+
IHVzaW5nIGFueSBhc3ltbWV0cmljIGNpcGhlcnMgLSAgd2Ugd291bGQgbmVlZCB0byBidWlsdCB0
aGUgZW50aXJlIE1QSQo+PiBpbmZyYXN0cnVjdHVyZSBpbiB0byB0aGVtLgo+PiAKPj4gQSBiZXR0
ZXIgYW5kIHNpbXBsZXIgc29sdXRpb24gaXMganVzdCB0byBzcGluIHJzYV9wYWQgb3V0IGludG8g
aXRzIG93bgo+PiBQS0NTIzEgdjEuNSBtb2R1bGUuCj4+IAo+PiBTaWduZWQtb2ZmLWJ5OiBEYW5p
ZWwgQXh0ZW5zIDxkamFAYXh0ZW5zLm5ldD4KPj4gU2lnbmVkLW9mZi1ieTogU3VkaGFrYXIgS3Vw
cHVzYW15IDxzdWRoYWthckBsaW51eC5pYm0uY29tPgo+PiAtLS0KPj4gIGdydWItY29yZS9NYWtl
ZmlsZS5jb3JlLmRlZiB8ICA4ICsrKysrCj4+ICBncnViLWNvcmUvY29tbWFuZHMvcGdwLmMgICAg
fCAyOCArKy0tLS0tLS0tLS0tLS0tLS0KPj4gIGdydWItY29yZS9saWIvcGtjczFfdjE1LmMgICB8
IDU5IAo+PiArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrCj4+ICBpbmNsdWRl
L2dydWIvcGtjczFfdjE1LmggICAgfCAyNyArKysrKysrKysrKysrKysrKwo+PiAgNCBmaWxlcyBj
aGFuZ2VkLCA5NiBpbnNlcnRpb25zKCspLCAyNiBkZWxldGlvbnMoLSkKPj4gIGNyZWF0ZSBtb2Rl
IDEwMDY0NCBncnViLWNvcmUvbGliL3BrY3MxX3YxNS5jCj4+ICBjcmVhdGUgbW9kZSAxMDA2NDQg
aW5jbHVkZS9ncnViL3BrY3MxX3YxNS5oCj4+IAo+PiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL01h
a2VmaWxlLmNvcmUuZGVmIGIvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCj4+IGluZGV4IGY3
MGUwMmU2OS4uNjBkYjJhZGM1IDEwMDY0NAo+PiAtLS0gYS9ncnViLWNvcmUvTWFrZWZpbGUuY29y
ZS5kZWYKPj4gKysrIGIvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCj4+IEBAIC0yNTQwLDYg
KzI1NDAsMTQgQEAgbW9kdWxlID0gewo+PiAgICBjcHBmbGFncyA9ICckKENQUEZMQUdTX0dDUlkp
JzsKPj4gIH07Cj4+IAo+PiArbW9kdWxlID0gewo+PiArICBuYW1lID0gcGtjczFfdjE1Owo+PiAr
ICBjb21tb24gPSBsaWIvcGtjczFfdjE1LmM7Cj4+ICsKPj4gKyAgY2ZsYWdzID0gJyQoQ0ZMQUdT
X0dDUlkpIC1Xbm8tcmVkdW5kYW50LWRlY2xzIC1Xbm8tc2lnbi1jb21wYXJlJzsKPj4gKyAgY3Bw
ZmxhZ3MgPSAnJChDUFBGTEFHU19HQ1JZKSc7Cj4+ICt9Owo+PiArCj4+ICBtb2R1bGUgPSB7Cj4+
ICAgIG5hbWUgPSBhbGxfdmlkZW87Cj4+ICAgIGNvbW1vbiA9IGxpYi9mYWtlX21vZHVsZS5jOwo+
PiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL3BncC5jIGIvZ3J1Yi1jb3JlL2NvbW1h
bmRzL3BncC5jCj4+IGluZGV4IGM2NzY2ZjA0NC4uYjA4NGRjOWEyIDEwMDY0NAo+PiAtLS0gYS9n
cnViLWNvcmUvY29tbWFuZHMvcGdwLmMKPj4gKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL3BncC5j
Cj4+IEBAIC0yNCw2ICsyNCw3IEBACj4+ICAjaW5jbHVkZSA8Z3J1Yi9maWxlLmg+Cj4+ICAjaW5j
bHVkZSA8Z3J1Yi9jb21tYW5kLmg+Cj4+ICAjaW5jbHVkZSA8Z3J1Yi9jcnlwdG8uaD4KPj4gKyNp
bmNsdWRlIDxncnViL3BrY3MxX3YxNS5oPgo+PiAgI2luY2x1ZGUgPGdydWIvaTE4bi5oPgo+PiAg
I2luY2x1ZGUgPGdydWIvZ2NyeXB0L2djcnlwdC5oPgo+PiAgI2luY2x1ZGUgPGdydWIvcHVia2V5
Lmg+Cj4+IEBAIC00MTEsMzIgKzQxMiw3IEBAIHN0YXRpYyBpbnQKPj4gIHJzYV9wYWQgKGdjcnlf
bXBpX3QgKmhtcGksIGdydWJfdWludDhfdCAqaHZhbCwKPj4gICAgICAgICAgY29uc3QgZ2NyeV9t
ZF9zcGVjX3QgKmhhc2gsIHN0cnVjdCBncnViX3B1YmxpY19zdWJrZXkgKnNrKQo+PiAgewo+PiAt
ICBncnViX3NpemVfdCB0bGVuLCBlbWxlbiwgZmZsZW47Cj4+IC0gIGdydWJfdWludDhfdCAqZW0s
ICplbXB0cjsKPj4gLSAgdW5zaWduZWQgbmJpdHMgPSBnY3J5X21waV9nZXRfbmJpdHMgKHNrLT5t
cGlzWzBdKTsKPj4gLSAgaW50IHJldDsKPj4gLSAgdGxlbiA9IGhhc2gtPm1kbGVuICsgaGFzaC0+
YXNubGVuOwo+PiAtICBlbWxlbiA9IChuYml0cyArIDcpIC8gODsKPj4gLSAgaWYgKGVtbGVuIDwg
dGxlbiArIDExKQo+PiAtICAgIHJldHVybiAxOwo+PiAtCj4+IC0gIGVtID0gZ3J1Yl9tYWxsb2Mg
KGVtbGVuKTsKPj4gLSAgaWYgKCFlbSkKPj4gLSAgICByZXR1cm4gMTsKPj4gLQo+PiAtICBlbVsw
XSA9IDB4MDA7Cj4+IC0gIGVtWzFdID0gMHgwMTsKPj4gLSAgZmZsZW4gPSBlbWxlbiAtIHRsZW4g
LSAzOwo+PiAtICBmb3IgKGVtcHRyID0gZW0gKyAyOyBlbXB0ciA8IGVtICsgMiArIGZmbGVuOyBl
bXB0cisrKQo+PiAtICAgICplbXB0ciA9IDB4ZmY7Cj4+IC0gICplbXB0cisrID0gMHgwMDsKPj4g
LSAgZ3J1Yl9tZW1jcHkgKGVtcHRyLCBoYXNoLT5hc25vaWQsIGhhc2gtPmFzbmxlbik7Cj4+IC0g
IGVtcHRyICs9IGhhc2gtPmFzbmxlbjsKPj4gLSAgZ3J1Yl9tZW1jcHkgKGVtcHRyLCBodmFsLCBo
YXNoLT5tZGxlbik7Cj4+IC0KPj4gLSAgcmV0ID0gZ2NyeV9tcGlfc2NhbiAoaG1waSwgR0NSWU1Q
SV9GTVRfVVNHLCBlbSwgZW1sZW4sIDApOwo+PiAtICBncnViX2ZyZWUgKGVtKTsKPj4gLSAgcmV0
dXJuIHJldDsKPj4gKyAgcmV0dXJuIGdydWJfY3J5cHRvX3JzYV9wYWQoaG1waSwgaHZhbCwgaGFz
aCwgc2stPm1waXNbMF0pOwo+PiAgfQo+PiAKPj4gIHN0cnVjdCBncnViX3B1YmtleV9jb250ZXh0
Cj4+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvbGliL3BrY3MxX3YxNS5jIGIvZ3J1Yi1jb3JlL2xp
Yi9wa2NzMV92MTUuYwo+PiBuZXcgZmlsZSBtb2RlIDEwMDY0NAo+PiBpbmRleCAwMDAwMDAwMDAu
LmRiYWNkNTYzZAo+PiAtLS0gL2Rldi9udWxsCj4+ICsrKyBiL2dydWItY29yZS9saWIvcGtjczFf
djE1LmMKPj4gQEAgLTAsMCArMSw1OSBAQAo+PiArLyoKPj4gKyAqICBHUlVCICAtLSAgR1JhbmQg
VW5pZmllZCBCb290bG9hZGVyCj4+ICsgKiAgQ29weXJpZ2h0IChDKSAyMDEzICBGcmVlIFNvZnR3
YXJlIEZvdW5kYXRpb24sIEluYy4KPj4gKyAqCj4+ICsgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJl
OiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5Cj4+ICsgKiAgaXQgdW5kZXIg
dGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQg
Cj4+IGJ5Cj4+ICsgKiAgdGhlIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgZWl0aGVyIHZlcnNp
b24gMyBvZiB0aGUgTGljZW5zZSwgb3IKPj4gKyAqICAoYXQgeW91ciBvcHRpb24pIGFueSBsYXRl
ciB2ZXJzaW9uLgo+PiArICoKPj4gKyAqICBHUlVCIGlzIGRpc3RyaWJ1dGVkIGluIHRoZSBob3Bl
IHRoYXQgaXQgd2lsbCBiZSB1c2VmdWwsCj4+ICsgKiAgYnV0IFdJVEhPVVQgQU5ZIFdBUlJBTlRZ
OyB3aXRob3V0IGV2ZW4gdGhlIGltcGxpZWQgd2FycmFudHkgb2YKPj4gKyAqICBNRVJDSEFOVEFC
SUxJVFkgb3IgRklUTkVTUyBGT1IgQSBQQVJUSUNVTEFSIFBVUlBPU0UuICBTZWUgdGhlCj4+ICsg
KiAgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgZm9yIG1vcmUgZGV0YWlscy4KPj4gKyAqCj4+
ICsgKiAgWW91IHNob3VsZCBoYXZlIHJlY2VpdmVkIGEgY29weSBvZiB0aGUgR05VIEdlbmVyYWwg
UHVibGljIExpY2Vuc2UKPj4gKyAqICBhbG9uZyB3aXRoIEdSVUIuICBJZiBub3QsIHNlZSA8aHR0
cDovL3d3dy5nbnUub3JnL2xpY2Vuc2VzLz4uCj4+ICsgKi8KPj4gKwo+PiArI2luY2x1ZGUgPGdy
dWIvZGwuaD4KPj4gKyNpbmNsdWRlIDxncnViL2djcnlwdC9nY3J5cHQuaD4KPj4gKwo+PiArR1JV
Ql9NT0RfTElDRU5TRSAoIkdQTHYzKyIpOwo+PiArCj4+ICsvKgo+PiArICogR2l2ZW4gYSBoYXNo
IHZhbHVlICdodmFsJywgb2YgaGFzaCBzcGVjaWZpY2F0aW9uICdoYXNoJywgcGVyZm9ybQo+PiAr
ICogdGhlIEVNU0EtUEtDUzEtdjFfNSBwYWRkaW5nIHN1aXRhYmxlIGZvciBhIGtleSB3aXRoIG1v
ZHVsdXMgJ21vZCcKPj4gKyAqIChzZWUgUkZDIDgwMTcgcyA5LjIpIGFuZCBwbGFjZSB0aGUgcmVz
dWx0IGluICdobXBpJy4KPj4gKyAqLwo+PiArZ2NyeV9lcnJfY29kZV90Cj4+ICtncnViX2NyeXB0
b19yc2FfcGFkIChnY3J5X21waV90ICogaG1waSwgZ3J1Yl91aW50OF90ICogaHZhbCwKPj4gKyAg
ICAgICAgICAgICAgICAgICAgY29uc3QgZ2NyeV9tZF9zcGVjX3QgKiBoYXNoLCBnY3J5X21waV90
IG1vZCkKPj4gK3sKPj4gKyAgZ3J1Yl9zaXplX3QgdGxlbiwgZW1sZW4sIGZmbGVuOwo+PiArICBn
cnViX3VpbnQ4X3QgKmVtLCAqZW1wdHI7Cj4+ICsgIHVuc2lnbmVkIG5iaXRzID0gZ2NyeV9tcGlf
Z2V0X25iaXRzIChtb2QpOwo+PiArICBpbnQgcmV0Owo+PiArICB0bGVuID0gaGFzaC0+bWRsZW4g
KyBoYXNoLT5hc25sZW47Cj4+ICsgIGVtbGVuID0gKG5iaXRzICsgNykgLyA4Owo+PiArICBpZiAo
ZW1sZW4gPCB0bGVuICsgMTEpCj4+ICsgICAgcmV0dXJuIEdQR19FUlJfVE9PX1NIT1JUOwo+PiAr
Cj4+ICsgIGVtID0gZ3J1Yl9tYWxsb2MgKGVtbGVuKTsKPj4gKyAgaWYgKCFlbSkKPj4gKyAgICBy
ZXR1cm4gMTsKPj4gKwo+PiArICBlbVswXSA9IDB4MDA7Cj4+ICsgIGVtWzFdID0gMHgwMTsKPj4g
KyAgZmZsZW4gPSBlbWxlbiAtIHRsZW4gLSAzOwo+PiArICBmb3IgKGVtcHRyID0gZW0gKyAyOyBl
bXB0ciA8IGVtICsgMiArIGZmbGVuOyBlbXB0cisrKQo+PiArICAgICplbXB0ciA9IDB4ZmY7Cj4+
ICsgICplbXB0cisrID0gMHgwMDsKPj4gKyAgZ3J1Yl9tZW1jcHkgKGVtcHRyLCBoYXNoLT5hc25v
aWQsIGhhc2gtPmFzbmxlbik7Cj4+ICsgIGVtcHRyICs9IGhhc2gtPmFzbmxlbjsKPj4gKyAgZ3J1
Yl9tZW1jcHkgKGVtcHRyLCBodmFsLCBoYXNoLT5tZGxlbik7Cj4+ICsKPj4gKyAgcmV0ID0gZ2Ny
eV9tcGlfc2NhbiAoaG1waSwgR0NSWU1QSV9GTVRfVVNHLCBlbSwgZW1sZW4sIDApOwo+PiArICBn
cnViX2ZyZWUgKGVtKTsKPj4gKyAgcmV0dXJuIHJldDsKPj4gK30KPj4gZGlmZiAtLWdpdCBhL2lu
Y2x1ZGUvZ3J1Yi9wa2NzMV92MTUuaCBiL2luY2x1ZGUvZ3J1Yi9wa2NzMV92MTUuaAo+PiBuZXcg
ZmlsZSBtb2RlIDEwMDY0NAo+PiBpbmRleCAwMDAwMDAwMDAuLjVjMzM4Yzg0YQo+PiAtLS0gL2Rl
di9udWxsCj4+ICsrKyBiL2luY2x1ZGUvZ3J1Yi9wa2NzMV92MTUuaAo+PiBAQCAtMCwwICsxLDI3
IEBACj4+ICsvKgo+PiArICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKPj4g
KyAqICBDb3B5cmlnaHQgKEMpIDIwMTMgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgo+
PiArICoKPj4gKyAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRl
IGl0IGFuZC9vciBtb2RpZnkKPj4gKyAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBH
ZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCAKPj4gYnkKPj4gKyAqICB0aGUgRnJl
ZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBlaXRoZXIgdmVyc2lvbiAzIG9mIHRoZSBMaWNlbnNlLCBv
cgo+PiArICogIChhdCB5b3VyIG9wdGlvbikgYW55IGxhdGVyIHZlcnNpb24uCj4+ICsgKgo+PiAr
ICogIEdSVUIgaXMgZGlzdHJpYnV0ZWQgaW4gdGhlIGhvcGUgdGhhdCBpdCB3aWxsIGJlIHVzZWZ1
bCwKPj4gKyAqICBidXQgV0lUSE9VVCBBTlkgV0FSUkFOVFk7IHdpdGhvdXQgZXZlbiB0aGUgaW1w
bGllZCB3YXJyYW50eSBvZgo+PiArICogIE1FUkNIQU5UQUJJTElUWSBvciBGSVRORVNTIEZPUiBB
IFBBUlRJQ1VMQVIgUFVSUE9TRS4gIFNlZSB0aGUKPj4gKyAqICBHTlUgR2VuZXJhbCBQdWJsaWMg
TGljZW5zZSBmb3IgbW9yZSBkZXRhaWxzLgo+PiArICoKPj4gKyAqICBZb3Ugc2hvdWxkIGhhdmUg
cmVjZWl2ZWQgYSBjb3B5IG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZQo+PiArICog
IGFsb25nIHdpdGggR1JVQi4gIElmIG5vdCwgc2VlIDxodHRwOi8vd3d3LmdudS5vcmcvbGljZW5z
ZXMvPi4KPj4gKyAqLwo+PiArCj4+ICsvKgo+PiArICogR2l2ZW4gYSBoYXNoIHZhbHVlICdodmFs
Jywgb2YgaGFzaCBzcGVjaWZpY2F0aW9uICdoYXNoJywgcGVyZm9ybQo+PiArICogdGhlIEVNU0Et
UEtDUzEtdjFfNSBwYWRkaW5nIHN1aXRhYmxlIGZvciBhIGtleSB3aXRoIG1vZHVsdXMgJ21vZCcK
Pj4gKyAqIChTZWUgUkZDIDgwMTcgcyA5LjIpCj4+ICsgKi8KPj4gK2djcnlfZXJyX2NvZGVfdAo+
PiArZ3J1Yl9jcnlwdG9fcnNhX3BhZCAoZ2NyeV9tcGlfdCAqIGhtcGksIGdydWJfdWludDhfdCAq
IGh2YWwsCj4+ICsgICAgICAgICAgICAgICAgICAgIGNvbnN0IGdjcnlfbWRfc3BlY190ICogaGFz
aCwgZ2NyeV9tcGlfdCBtb2QpOwo+PiArCj4+IC0tCj4+IDIuNDMuNQo+PiAKPj4gCj4+IF9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCj4+IEdydWItZGV2ZWwg
bWFpbGluZyBsaXN0Cj4+IEdydWItZGV2ZWxAZ251Lm9yZwo+PiBodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCgoKU3VyZS4gd2UgY2FuIGFjY29tbW9kYXRl
IGZvciB0aGlzLiBUaGFuayB5b3UgVmxhZGltaXIgZm9yIHRoZSAKaW5mb3JtYXRpb24uCgoKVGhh
bmtzLApTdWRoYWthciBLdXBwdXNhbXkKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
