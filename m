Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E5105C4345F
	for <grub-devel@archiver.kernel.org>; Fri, 19 Apr 2024 13:21:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rxoAt-00013m-PB; Fri, 19 Apr 2024 09:21:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1rxoAs-00013b-M9
 for grub-devel@gnu.org; Fri, 19 Apr 2024 09:21:06 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1rxoAq-0002RM-VB
 for grub-devel@gnu.org; Fri, 19 Apr 2024 09:21:06 -0400
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 43JDHxk3017368
 for <grub-devel@gnu.org>; Fri, 19 Apr 2024 13:21:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=message-id : date :
 mime-version : subject : to : references : from : in-reply-to :
 content-type : content-transfer-encoding; s=pp1;
 bh=spcca3HhkMAphMZOkEkRRRqOJfuR4tZB5aPUPI7GpGo=;
 b=cTvSgy9Aiac4UZciHcnK5xidezTLL9vFb1jc9FxjAabXSsS8SeA7u2Be9jzj2cHwgk51
 UBD/GWdjdfF5Y7HHxnANo3mzUCGw/4xmxfs72/QaAe0WV5bAWijbqi1GXYYwX1NpbHhc
 h1NabnkSbLH33J8VYYRsicOHLC3odG4UHDe5wbEPbFin2UATdw5+D02kZMWlQNNQsxRr
 +CjC1oLIOcuKq9yvhFIGingXRKPUe28GODvawfYb8HWhdgzX9o7kKkKRydG1ccprtBuG
 kL0u1koywJxufpPHi8P9GKi500te2VxwIsd01rZkbQAcl/dLqn9EZnbGAu/PPc/LiPSC 5Q== 
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3xks16r2jt-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Fri, 19 Apr 2024 13:21:02 +0000
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 43JCQ1EG022547
 for <grub-devel@gnu.org>; Fri, 19 Apr 2024 13:21:01 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3xkbk93sv4-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Fri, 19 Apr 2024 13:21:01 +0000
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com
 [10.39.53.228])
 by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 43JDKxrh38469916
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Fri, 19 Apr 2024 13:21:01 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 87A7958055
 for <grub-devel@gnu.org>; Fri, 19 Apr 2024 13:20:59 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 55C655804B
 for <grub-devel@gnu.org>; Fri, 19 Apr 2024 13:20:59 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP
 for <grub-devel@gnu.org>; Fri, 19 Apr 2024 13:20:59 +0000 (GMT)
Message-ID: <6b6228f4-5549-4436-9ca0-51393e83818c@linux.ibm.com>
Date: Fri, 19 Apr 2024 09:20:58 -0400
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v12 18/20] diskfilter: look up cryptodisk devices first
Content-Language: en-US
To: grub-devel@gnu.org
References: <20240419083104.22350-1-glin@suse.com>
 <20240419083104.22350-19-glin@suse.com>
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20240419083104.22350-19-glin@suse.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: DL-J90EFfJbhtIQHXRu9JfP9YMLlUq-l
X-Proofpoint-GUID: DL-J90EFfJbhtIQHXRu9JfP9YMLlUq-l
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1011,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2024-04-19_09,2024-04-19_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0
 mlxscore=0 lowpriorityscore=0 malwarescore=0 priorityscore=1501
 spamscore=0 suspectscore=0 bulkscore=0 adultscore=0 phishscore=0
 mlxlogscore=999 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2404010000 definitions=main-2404190100
Received-SPF: pass client-ip=148.163.158.5; envelope-from=stefanb@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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

CgpPbiA0LzE5LzI0IDA0OjMxLCBHYXJ5IExpbiB2aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiBXaGVu
IHVzaW5nIGRpc2sgYXV0by11bmxvY2tpbmcgd2l0aCBUUE0gMi4wLCB0aGUgdHlwaWNhbCBncnVi
LmNmZyBtYXkKPiBsb29rIGxpa2UgdGhpczoKPiAKPiAgICB0cG0yX2tleV9wcm90ZWN0b3JfaW5p
dCAtLXRwbTJrZXk9KGhkMCxncHQxKS9ib290L2dydWIyL3NlYWxlZC50cG0KPiAgICBjcnlwdG9t
b3VudCAtdSA8UEFSVC1VVUlEPiAtUCB0cG0yCj4gICAgc2VhcmNoIC0tZnMtdXVpZCAtLXNldD1y
b290IDxGUy1VVUlEPgo+IAo+IFNpbmNlIHRoZSBkaXNrIHNlYXJjaCBvcmRlciBpcyBiYXNlZCBv
biB0aGUgb3JkZXIgb2YgbW9kdWxlIGxvYWRpbmcsIHRoZQo+IGF0dGFja2VyIGNvdWxkIGluc2Vy
dCBhIG1hbGljaW91cyBkaXNrIHdpdGggdGhlIHNhbWUgRlMtVVVJRCByb290IHRvCj4gdHJpY2sg
Z3J1YjIgdG8gYm9vdCBpbnRvIHRoIG1hbGljaW91cyByb290IGFuZCBmdXJ0aGVyIGR1bXAgbWVt
b3J5IHRvCgpzL3RoIC90aGUgLwoKPiBzdGVhbCB0aGUgdW5zZWFsZWQga2V5Lgo+IAo+IFRvIGRl
ZmVuZCBzdWNoIGF0dGFjaywgd2UgY2FuIHNwZWNpZnkgdGhlIGhpbnQgcHJvdmlkZWQgYnkgJ2dy
dWItcHJvYmUnCkRvIGRlZmVuZCBhZ2FpbnN0IHN1Y2ggYW4gYXR0YWNrCgo+IHRvIHNlYXJjaCB0
aGUgZW5jcnlwdGVkIHBhcnRpdGlvbiBmaXJzdDoKPiAKPiBzZWFyY2ggLS1mcy11dWlkIC0tc2V0
PXJvb3QgLS1oaW50PSdjcnlwdG91dWlkLzxQQVJULVVVSUQ+JyA8RlMtVVVJRD4KPiAKPiBIb3dl
dmVyLCBmb3IgTFZNIG9uIGEgZW5jcnlwdGVkIHBhcnRpdGlvbiwgdGhlIHNlYXJjaCBoaW50IHBy
b3ZpZGVkIGJ5CgpzL2EgL2FuIC8KCj4gJ2dydWItcHJvYmUnIGlzOgo+IAo+ICAgIC0taGludD0n
bHZtaWQvPFZHLVVVSUQ+LzxMVi1VVUlEPicKPiAKPiBJdCBkb2Vzbid0IGd1YXJhbnRlZSB0byBs
b29rIHVwIHRoZSBsb2dpY2FsIHZvbHVtZSBmcm9tIHRoZSBlbmNyeXB0ZWQKPiBwYXJ0aXRpb24s
IHNvIHRoZSBhdHRhY2tlciBtYXkgaGF2ZSB0aGUgY2hhbmNlIHRvIGZvb2wgZ3J1YjIgdG8gYm9v
dAo+IGludG8gdGhlIG1hbGljaW91cyBkaXNrLgo+IAo+IFRvIG1pbmluaXplIHRoZSBhdHRhY2sg
c3VyZmFjZSwgdGhpcyBjb21taXQgdHdlYWtzIHRoZSBkaXNrIGRldmljZSBzZWFyY2gKCm1pbmlt
aXplCgo+IGluIGRpc2tmaWx0ZXIgdG8gbG9vayB1cCBjcnlwdG9kaXNrIGRldmljZXMgZmlyc3Qg
YW5kIHRoZW4gb3RoZXJzLCBzbwo+IHRoYXQgdGhlIGF1dG8tdW5sb2NrZWQgZGlzayB3aWxsIGJl
IGZvdW5kIGZpcnN0LCBub3QgdGhlIGF0dGFja2VyJ3MgZGlzay4KPiAKPiBTaWduZWQtb2ZmLWJ5
OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KPiBDYzogRmFiaWFuIFZvZ3QgPGZ2b2d0QHN1c2Uu
Y29tPgoKUmV2aWV3ZWQtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGludXguaWJtLmNvbT4K
Cj4gLS0tCj4gICBncnViLWNvcmUvZGlzay9kaXNrZmlsdGVyLmMgfCAzNSArKysrKysrKysrKysr
KysrKysrKysrKysrKy0tLS0tLS0tLQo+ICAgMSBmaWxlIGNoYW5nZWQsIDI2IGluc2VydGlvbnMo
KyksIDkgZGVsZXRpb25zKC0pCj4gCj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9kaXNrL2Rpc2tm
aWx0ZXIuYyBiL2dydWItY29yZS9kaXNrL2Rpc2tmaWx0ZXIuYwo+IGluZGV4IDIxZTIzOTUxMS4u
ZGYxOTkyMzA1IDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9kaXNrL2Rpc2tmaWx0ZXIuYwo+ICsr
KyBiL2dydWItY29yZS9kaXNrL2Rpc2tmaWx0ZXIuYwo+IEBAIC0yMjYsMTUgKzIyNiwzMiBAQCBz
Y2FuX2RldmljZXMgKGNvbnN0IGNoYXIgKmFybmFtZSkKPiAgICAgaW50IG5lZWRfcmVzY2FuOwo+
ICAgCj4gICAgIGZvciAocHVsbCA9IDA7IHB1bGwgPCBHUlVCX0RJU0tfUFVMTF9NQVg7IHB1bGwr
KykKPiAtICAgIGZvciAocCA9IGdydWJfZGlza19kZXZfbGlzdDsgcDsgcCA9IHAtPm5leHQpCj4g
LSAgICAgIGlmIChwLT5pZCAhPSBHUlVCX0RJU0tfREVWSUNFX0RJU0tGSUxURVJfSUQKPiAtCSAg
JiYgcC0+ZGlza19pdGVyYXRlKQo+IC0Jewo+IC0JICBpZiAoKHAtPmRpc2tfaXRlcmF0ZSkgKHNj
YW5fZGlza19ob29rLCBOVUxMLCBwdWxsKSkKPiAtCSAgICByZXR1cm47Cj4gLQkgIGlmIChhcm5h
bWUgJiYgaXNfbHZfcmVhZGFibGUgKGZpbmRfbHYgKGFybmFtZSksIDEpKQo+IC0JICAgIHJldHVy
bjsKPiAtCX0KPiArICAgIHsKPiArICAgICAgLyogbG9vayB1cCB0aGUgY3J5dG9kaXNrIGRldmlj
ZXMgZmlyc3QgKi8KPiArICAgICAgZm9yIChwID0gZ3J1Yl9kaXNrX2Rldl9saXN0OyBwOyBwID0g
cC0+bmV4dCkKPiArCWlmIChwLT5pZCA9PSBHUlVCX0RJU0tfREVWSUNFX0NSWVBUT0RJU0tfSUQK
PiArCSAgICAmJiBwLT5kaXNrX2l0ZXJhdGUpCj4gKwkgIHsKPiArCSAgICBpZiAoKHAtPmRpc2tf
aXRlcmF0ZSkgKHNjYW5fZGlza19ob29rLCBOVUxMLCBwdWxsKSkKPiArCSAgICAgIHJldHVybjsK
PiArCSAgICBpZiAoYXJuYW1lICYmIGlzX2x2X3JlYWRhYmxlIChmaW5kX2x2IChhcm5hbWUpLCAx
KSkKPiArCSAgICAgIHJldHVybjsKPiArCSAgICBicmVhazsKPiArCSAgfQo+ICsKPiArICAgICAg
LyogY2hlY2sgdGhlIGRldmljZXMgb3RoZXIgdGhhbiBjcnl0b2Rpc2sgKi8KPiArICAgICAgZm9y
IChwID0gZ3J1Yl9kaXNrX2Rldl9saXN0OyBwOyBwID0gcC0+bmV4dCkKPiArCWlmIChwLT5pZCA9
PSBHUlVCX0RJU0tfREVWSUNFX0NSWVBUT0RJU0tfSUQpCj4gKwkgIGNvbnRpbnVlOwo+ICsJZWxz
ZSBpZiAocC0+aWQgIT0gR1JVQl9ESVNLX0RFVklDRV9ESVNLRklMVEVSX0lECj4gKwkgICAgJiYg
cC0+ZGlza19pdGVyYXRlKQo+ICsJICB7Cj4gKwkgICAgaWYgKChwLT5kaXNrX2l0ZXJhdGUpIChz
Y2FuX2Rpc2tfaG9vaywgTlVMTCwgcHVsbCkpCj4gKwkgICAgICByZXR1cm47Cj4gKwkgICAgaWYg
KGFybmFtZSAmJiBpc19sdl9yZWFkYWJsZSAoZmluZF9sdiAoYXJuYW1lKSwgMSkpCj4gKwkgICAg
ICByZXR1cm47Cj4gKwkgIH0KPiArICAgIH0KPiAgIAo+ICAgICBzY2FuX2RlcHRoID0gMDsKPiAg
ICAgbmVlZF9yZXNjYW4gPSAxOwoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0
dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
