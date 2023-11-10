Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 92C4FC4332F
	for <grub-devel@archiver.kernel.org>; Fri, 10 Nov 2023 13:10:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r1RH3-0005cS-Q8; Fri, 10 Nov 2023 08:10:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hbathini@linux.ibm.com>)
 id 1r1RH1-0005bT-Ls
 for grub-devel@gnu.org; Fri, 10 Nov 2023 08:10:11 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hbathini@linux.ibm.com>)
 id 1r1RGz-0007Vr-Pl
 for grub-devel@gnu.org; Fri, 10 Nov 2023 08:10:11 -0500
Received: from pps.filterd (m0353726.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AACbEGr003343; Fri, 10 Nov 2023 13:10:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=message-id : date :
 mime-version : from : subject : to : cc : references : in-reply-to :
 content-type : content-transfer-encoding; s=pp1;
 bh=m5vAHEzmK3GzqY+0hsftT0GkFs/UysBJ48Xa/LyeZlU=;
 b=kNbi26sUoQtKnhTHs1mZLyK27MwuQ3cBXgATckn/yu/+lvyjLrvJ6xMd+gkMJBt1NvcE
 B6RCp7t/6eDXj2nWN1vOi0fSin0Vk6/bjmTh92RbZghhlfS/ZrhcRi0rDF0MmV4H6YfO
 R0WOyEE70QiCBPoPsqkk/gjCaL5QOTQmdmEX9o8xuy5AYSbu2JDoqeb5OuNsCED6NNmB
 o5YFxC8MDqNKx0SutibnECEK4K2dxDQx3bdKR3t1Yr4AT0tzOBuqun8K6qOIkUDp3Oki
 7rYTI8SlBJMHabmsSA1rp3xAs9ipE0GSTZqyFDdTYYShoqi+afQrVypzucezo3VNOPIT 2A== 
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3u9mpb98cm-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 10 Nov 2023 13:10:06 +0000
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AAAJtJ3004132; Fri, 10 Nov 2023 13:10:05 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 3u7w21ayda-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 10 Nov 2023 13:10:05 +0000
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3AAD9w9250004454
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 10 Nov 2023 13:09:58 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id B767420049;
 Fri, 10 Nov 2023 13:09:58 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 3136E20040;
 Fri, 10 Nov 2023 13:09:57 +0000 (GMT)
Received: from [9.43.122.177] (unknown [9.43.122.177])
 by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 10 Nov 2023 13:09:57 +0000 (GMT)
Message-ID: <731922f7-b782-7d89-ff42-af7e33448e4f@linux.ibm.com>
Date: Fri, 10 Nov 2023 18:39:56 +0530
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.15.1
From: Hari Bathini <hbathini@linux.ibm.com>
Subject: Re: [PATCH 6/9] kern/ieee1275/init: ppc64: Implement
 alloc_mem_restricted
To: Stefan Berger <stefanb@linux.ibm.com>, grub-devel@gnu.org
Cc: dkiper@net-space.pl, Pavithra Prakash <pavrampu@in.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Carolyn Scherrer
 <cpscherr@us.ibm.com>, Mahesh Salgaonkar <mahesh@linux.ibm.com>,
 Sourabh Jain <sourabhjain@linux.ibm.com>
References: <20231031175031.370824-1-stefanb@linux.ibm.com>
 <20231031175031.370824-7-stefanb@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <20231031175031.370824-7-stefanb@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: lQYh1O4CUqmKqOTTqkdHHggueGjsEa-D
X-Proofpoint-ORIG-GUID: lQYh1O4CUqmKqOTTqkdHHggueGjsEa-D
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-10_09,2023-11-09_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 mlxscore=0 adultscore=0
 mlxlogscore=999 clxscore=1015 lowpriorityscore=0 malwarescore=0
 bulkscore=0 phishscore=0 suspectscore=0 priorityscore=1501 impostorscore=0
 spamscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2311060000 definitions=main-2311100108
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=hbathini@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -52
X-Spam_score: -5.3
X-Spam_bar: -----
X-Spam_report: (-5.3 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, NICE_REPLY_A=-3.265,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

CgpPbiAzMS8xMC8yMyAxMToyMCBwbSwgU3RlZmFuIEJlcmdlciB3cm90ZToKPiBJbXBsZW1lbnQg
YWxsb2NfbWVtX3Jlc3RyaWN0ZWQgdGhhdCB1c2VzIHJlZ2lvbnNfY2xhaW0oKSBmb3IgbWVtb3J5
Cj4gYWxsb2NhdGlvbi4gVGhlIGllZWUxMjc1IGxvYWRlciB3aWxsIHVzZSB0aGlzIGZ1bmN0aW9u
IG9uIFBvd2VyVk0KPiBhbmQgUG93ZXJLVk0gYW5kIHRodXMgYXZvaWQgdXNhZ2Ugb2YgbWVtb3J5
IHRoYXQgaXQgaXMgbm90IGFsbG93ZWQKPiB0byB1c2UuCj4gCj4gU2lnbmVkLW9mZi1ieTogU3Rl
ZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgo+IENjOiBIYXJpIEJhdGhpbmkgPGhi
YXRoaW5pQGxpbnV4LmlibS5jb20+Cj4gQ2M6IFBhdml0aHJhIFByYWthc2ggPHBhdnJhbXB1QGlu
LmlibS5jb20+Cj4gQ2M6IE1pY2hhZWwgRWxsZXJtYW4gPG1wZUBlbGxlcm1hbi5pZC5hdT4KPiBD
YzogQ2Fyb2x5biBTY2hlcnJlciA8Y3BzY2hlcnJAdXMuaWJtLmNvbT4KPiBDYzogTWFoZXNoIFNh
bGdhb25rYXIgPG1haGVzaEBsaW51eC5pYm0uY29tPgo+IENjOiBTb3VyYWJoIEphaW4gPHNvdXJh
YmhqYWluQGxpbnV4LmlibS5jb20+Cj4gLS0tCj4gICBncnViLWNvcmUva2Vybi9pZWVlMTI3NS9p
bml0LmMgICAgICAgIHwgNyArKysrKysrCj4gICBpbmNsdWRlL2dydWIvcG93ZXJwYy9pZWVlMTI3
NS9hbGxvYy5oIHwgMyArKysKPiAgIDIgZmlsZXMgY2hhbmdlZCwgMTAgaW5zZXJ0aW9ucygrKQo+
IAo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUva2Vybi9pZWVlMTI3NS9pbml0LmMgYi9ncnViLWNv
cmUva2Vybi9pZWVlMTI3NS9pbml0LmMKPiBpbmRleCA1NDJhNGM1OTUuLjZhMzUzMmFhNyAxMDA2
NDQKPiAtLS0gYS9ncnViLWNvcmUva2Vybi9pZWVlMTI3NS9pbml0LmMKPiArKysgYi9ncnViLWNv
cmUva2Vybi9pZWVlMTI3NS9pbml0LmMKPiBAQCAtNTg1LDYgKzU4NSwxMyBAQCByZWdpb25fY2xh
aW0gKGdydWJfdWludDY0X3QgYWRkciwgZ3J1Yl91aW50NjRfdCBsZW4sIGdydWJfbWVtb3J5X3R5
cGVfdCB0eXBlLAo+ICAgICByZXR1cm4gcmV0Owo+ICAgfQo+ICAgCj4gK2ludAo+ICthbGxvY19t
ZW1fcmVzdHJpY3RlZCAoZ3J1Yl91aW50NjRfdCBhZGRyLCBncnViX3VpbnQ2NF90IGxlbiwgZ3J1
Yl9tZW1vcnlfdHlwZV90IHR5cGUsCj4gKyAgICAgICAgICAgICAgICAgICAgICB2b2lkICpjdHgp
Cj4gK3sKPiArICByZXR1cm4gcmVnaW9uc19jbGFpbSAoYWRkciwgbGVuLCB0eXBlLCBjdHgpOwo+
ICt9Cj4gKwo+ICAgc3RhdGljIGdydWJfZXJyX3QKPiAgIGdydWJfaWVlZTEyNzVfbW1fYWRkX3Jl
Z2lvbiAoZ3J1Yl9zaXplX3Qgc2l6ZSwgdW5zaWduZWQgaW50IGZsYWdzKQo+ICAgewo+IGRpZmYg
LS1naXQgYS9pbmNsdWRlL2dydWIvcG93ZXJwYy9pZWVlMTI3NS9hbGxvYy5oIGIvaW5jbHVkZS9n
cnViL3Bvd2VycGMvaWVlZTEyNzUvYWxsb2MuaAo+IGluZGV4IDZiZmQzZDk4Ni4uMTRlMzc5MDhl
IDEwMDY0NAo+IC0tLSBhL2luY2x1ZGUvZ3J1Yi9wb3dlcnBjL2llZWUxMjc1L2FsbG9jLmgKPiAr
KysgYi9pbmNsdWRlL2dydWIvcG93ZXJwYy9pZWVlMTI3NS9hbGxvYy5oCj4gQEAgLTE0LDQgKzE0
LDcgQEAgc3RydWN0IHJlZ2lvbnNfY2xhaW1fcmVxdWVzdCB7Cj4gICAgIGdydWJfc2l6ZV90IGFs
aWduOyAgICAgIC8qIGFsaWdubWVudCByZXN0cmljdGlvbnMgKi8KPiAgIH07Cj4gICAKPiAraW50
IEVYUE9SVF9GVU5DKGFsbG9jX21lbV9yZXN0cmljdGVkKSAoZ3J1Yl91aW50NjRfdCBhZGRyLCBn
cnViX3VpbnQ2NF90IGxlbiwKPiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgZ3J1Yl9tZW1vcnlfdHlwZV90IHR5cGUsIHZvaWQgKmN0eCk7Cj4gKwoKV2h5IG5vdCBleHBv
cnQgcmVnaW9uc19jbGFpbSgpIGl0c2VsZiBpbnN0ZWFkIG9mIGludHJvZHVjaW5nIHRoaXMKbmV3
IGZ1bmN0aW9uPwoKVGhhbmtzCkhhcmkKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
