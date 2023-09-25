Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 45F6DCE7A81
	for <grub-devel@archiver.kernel.org>; Mon, 25 Sep 2023 12:58:43 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qkl88-0007yK-JX; Mon, 25 Sep 2023 08:56:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hbathini@linux.ibm.com>)
 id 1qkcYY-0005oE-0O
 for grub-devel@gnu.org; Sun, 24 Sep 2023 23:46:46 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hbathini@linux.ibm.com>)
 id 1qkcYV-0006QE-Ma
 for grub-devel@gnu.org; Sun, 24 Sep 2023 23:46:45 -0400
Received: from pps.filterd (m0353728.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 38OMb3ne016042; Mon, 25 Sep 2023 03:46:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=message-id : date :
 mime-version : subject : to : cc : references : from : in-reply-to :
 content-type : content-transfer-encoding; s=pp1;
 bh=C7nTzinap2FOOyH3AJASESgkKcNiJ/qikT77ALUT6g0=;
 b=VHwMFfoLZjA92VMQkoqRnJP/KuklkefVZC9sKVws9PG+5WEluA2dWZnGvp/P0wPeNAZX
 QMFwR/GBkU9z2Y3WuGZVWMnFpnVDFCToguQ9UWpRwqobJ4zEkzrCAxsmlqvFJlHY0aIf
 8Xv6lu7AQrzX9mXqpBQAmAkiDpeZhltaOUm1zCvNEif8e+Aoj3h/uC8px8vSjm8GDVF1
 OyGCSDQk7RrYG2pWpHMXIo30NkEg3IhNBkyw/Mi0QFx0BoOjtlKrpVA4Giuah1ThsMms
 cd+0EgVuanXdnhTdRobFkGw2uJjw08055Ruf3ulSDtMkSIEbVFxY3Tn4f89uKE1U3Ah9 Yw== 
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3ta1swvkvs-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 25 Sep 2023 03:46:36 +0000
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 38P1bpwq008463; Mon, 25 Sep 2023 03:46:35 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 3taabs7m09-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 25 Sep 2023 03:46:35 +0000
Received: from smtpav01.fra02v.mail.ibm.com (smtpav01.fra02v.mail.ibm.com
 [10.20.54.100])
 by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 38P3kVFA5374702
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 25 Sep 2023 03:46:31 GMT
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 555FD2004B;
 Mon, 25 Sep 2023 03:46:31 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 84CD020043;
 Mon, 25 Sep 2023 03:46:29 +0000 (GMT)
Received: from [9.43.37.89] (unknown [9.43.37.89])
 by smtpav01.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 25 Sep 2023 03:46:29 +0000 (GMT)
Message-ID: <810c4ca2-89bf-9b5e-d050-23885db9215d@linux.ibm.com>
Date: Mon, 25 Sep 2023 09:16:28 +0530
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.13.0
Subject: Re: [PATCH] kern/ieee1275/init: ppc64: Restrict high memory in
 presence of fadump
To: Daniel Kiper <dkiper@net-space.pl>, Stefan Berger <stefanb@linux.ibm.com>
Cc: grub-devel@gnu.org, Pavithra Prakash <pavrampu@in.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Carolyn Scherrer
 <cpscherr@us.ibm.com>, Mahesh Salgaonkar <mahesh@linux.ibm.com>,
 Sourabh Jain <sourabhjain@linux.ibm.com>
References: <20230802154819.1171435-1-stefanb@linux.ibm.com>
 <20230922171818.g45idr3zantcse2h@tomti.i.net-space.pl>
Content-Language: en-US
From: Hari Bathini <hbathini@linux.ibm.com>
In-Reply-To: <20230922171818.g45idr3zantcse2h@tomti.i.net-space.pl>
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: FPbqZg8LKrqTBFkPcDvprc19QHWlkkVv
X-Proofpoint-ORIG-GUID: FPbqZg8LKrqTBFkPcDvprc19QHWlkkVv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.267,Aquarius:18.0.980,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-09-24_21,2023-09-21_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0
 phishscore=0 adultscore=0 mlxscore=0 clxscore=1011 spamscore=0
 priorityscore=1501 malwarescore=0 suspectscore=0 impostorscore=0
 bulkscore=0 mlxlogscore=999 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.12.0-2309180000 definitions=main-2309250023
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=hbathini@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -34
X-Spam_score: -3.5
X-Spam_bar: ---
X-Spam_report: (-3.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, NICE_REPLY_A=-1.473,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 25 Sep 2023 08:56:02 -0400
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

SGkgRGFuaWVsLAoKT24gMjIvMDkvMjMgMTA6NDggcG0sIERhbmllbCBLaXBlciB3cm90ZToKPiBP
biBXZWQsIEF1ZyAwMiwgMjAyMyBhdCAxMTo0ODoxOEFNIC0wNDAwLCBTdGVmYW4gQmVyZ2VyIHdy
b3RlOgo+PiBXaGVuIGEga2VybmVsIGR1bXAgaXMgcHJlc2VudCB0aGVuIHJlc3RyaWN0IHRoZSBo
aWdoIG1lbW9yeSByZWdpb25zIHRvCj4+IGF2b2lkIGFsbG9jYXRpbmcgbWVtb3J5IHdoZXJlIHRo
ZSBrZXJuZWwgZHVtcCByZXNpZGVzLiBVc2UgdGhlCj4+IGlibSxrZXJuZWwtZHVtcCBub2RlIHVu
ZGVyIC9ydGFzIHRvIGRldGVybWluZSB3aGV0aGVyIGEga2VybmVsIGR1bXAgZXhpc3RzCj4+IGFu
ZCB1cCB0byB3aGljaCBsaW1pdCBncnViIGNhbiB1c2UgYXZhaWxhYmxlIG1lbW9yeS4gU2V0IHRo
ZQo+PiB1cHBlcl9tZW1fbGltaXQgdG8gdGhlIHNpemUgb2YgdGhlIGtlcm5lbCBkdW1wIHNlY3Rp
b24gb2YgdHlwZQo+PiAnUkVBTF9NT0RFX1JFR0lPTicgYW5kIHRoZXJlZm9yZSBvbmx5IGFsbG93
IGdydWIncyBtZW1vcnkgdXNhZ2UgZm9yIGhpZ2gKPj4gYWRkcmVzc2VzIGZyb20gUk1PX0FERFJf
TUFYIHRvICd1cHBlcl9tZW1fbGltaXQnLiBUaGlzIG1lYW5zIHRoYXQgZ3J1YiBjYW4KPj4gdXNl
IGhpZ2ggbWVtb3J5IGluIHRoZSByYW5nZSBvZiBSTU9fQUREUl9NQVggKDc2OE1CKSB0byB1cHBl
cl9tZW1fbGltaXQgYW5kCj4+IHRoZSBrZXJuZWwtZHVtcCBtZW1vcnkgcmVnaW9ucyBhYm92ZSAn
dXBwZXJfbWVtX2xpbWl0JyByZW1haW4gdW50b3VjaGVkLgo+PiBUaGlzIGNoYW5nZSBoYXMgbm8g
ZWZmZWN0IG9uIG1lbW9yeSBhbGxvY2F0aW9ucyBiZWxvdyAnbGludXhfcm1vX3NhdmUnCj4+ICh0
eXBpY2FsbHkgYXQgNjQwTUIpLgo+Pgo+PiBBbHNvLCBmYWxsIGJhY2sgdG8gYWxsb2NhdGluZyBi
ZWxvdyBybW9fbGludXhfc2F2ZSBpbiBjYXNlIHRoZSBjaHVuayBvZgo+PiBtZW1vcnkgdGhlcmUg
d291bGQgYmUgbGFyZ2VyIHRoYW4gdGhlIGNodW5rIG9mIG1lbW9yeSBhYm92ZSBSTU9fQUREUl9N
QVguCj4+IFRoaXMgY2FuIGZvciBleGFtcGxlIG9jY3VyIGlmIGEgZnJlZSBtZW1vcnkgYXJlYSBp
cyBmb3VuZCBzdGFydGluZyBhdCAzMDBNQgo+PiBleHRlbmRpbmcgdXAgdG8gMUdCIGJ1dCBhIGtl
cm5lbCBkdW1wIGlzIGxvY2F0ZWQgYXQgNzY4TUIgYW5kIHRoZXJlZm9yZQo+PiBkb2VzIG5vdCBh
bGxvdyB0aGUgYWxsb2NhdGlvbiBvZiB0aGUgaGlnaCBtZW1vcnkgYXJlYSBidXQgcmVxdWlyaW5n
IHRvIHVzZQo+PiB0aGUgY2h1bmsgc3RhcnRpbmcgYXQgMzAwTUIgdG8gYXZvaWQgYW4gdW5uZWNl
c3Nhcnkgb3V0LW9mLW1lbW9yeQo+PiBjb25kaXRpb24uCj4+Cj4+IFNpZ25lZC1vZmYtYnk6IFN0
ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGludXguaWJtLmNvbT4KCj4gCj4gUGxlYXNlIGRvIG5vdCBh
ZGQgUkJzIG9mIGZvbGtzIHdobyBoYXMgbm90IHJlcGx5IHRvIGFuIGVtYWlsIHB1YmxpY2x5Cj4g
d2l0aCB0aGVpciBvd24gUkIuIEkgd2lsbCB0YWtlIHRoaXMgcGF0Y2ggd2l0aCBIYXJpJ3MgUkIg
d2hlbiBoZQo+IGNvbmZpcm1zIGl0IGhlcmUuCgpUaGUgY2hhbmdlIGxvb2tzIGdvb2QgdG8gbWUu
IFdpdGggdGhlIGNoYW5nZSBhcHBsaWVkLCBwb3NzaWJsZQprZXJuZWwgZHVtcCBjb3JydXB0aW9u
IGlzIGF2b2lkZWQuCgpSZXZpZXdlZC1ieTogSGFyaSBCYXRoaW5pIDxoYmF0aGluaUBsaW51eC5p
Ym0uY29tPgoKPiAKPj4gQ2M6IFBhdml0aHJhIFByYWthc2ggPHBhdnJhbXB1QGluLmlibS5jb20+
Cj4+IENjOiBNaWNoYWVsIEVsbGVybWFuIDxtcGVAZWxsZXJtYW4uaWQuYXU+Cj4+IENjOiBDYXJv
bHluIFNjaGVycmVyIDxjcHNjaGVyckB1cy5pYm0uY29tPgo+PiBDYzogTWFoZXNoIFNhbGdhb25r
YXIgPG1haGVzaEBsaW51eC5pYm0uY29tPgo+PiBDYzogU291cmFiaCBKYWluIDxzb3VyYWJoamFp
bkBsaW51eC5pYm0uY29tPgo+IAo+IC4uLiBvdGhlcndpc2UgUmV2aWV3ZWQtYnk6IERhbmllbCBL
aXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Li4uCj4gCj4gRGFuaWVsCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
