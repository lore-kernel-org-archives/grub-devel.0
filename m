Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C2E4DC4332F
	for <grub-devel@archiver.kernel.org>; Fri, 10 Nov 2023 13:09:48 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r1RGd-0005OC-CE; Fri, 10 Nov 2023 08:09:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hbathini@linux.ibm.com>)
 id 1r1RGb-0005Nu-Rm
 for grub-devel@gnu.org; Fri, 10 Nov 2023 08:09:45 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hbathini@linux.ibm.com>)
 id 1r1RGa-0007F0-8w
 for grub-devel@gnu.org; Fri, 10 Nov 2023 08:09:45 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AACgMeP031891; Fri, 10 Nov 2023 13:09:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=message-id : date :
 mime-version : from : subject : to : cc : references : in-reply-to :
 content-type : content-transfer-encoding; s=pp1;
 bh=gJ25DbHfoKZCMMl3v0XxCmfVMZZn9Izl7BO8cs3djWI=;
 b=oafXeDr9SyhlaxIFqrHHSSBII+W7t0V1Y8QFrGZ2lAZ/XlcP6peR3T+XxYORuktUIa8k
 aeWB8e4vwh+PD35I2PCXeaoMQ1B0F5HxP6QwDB7zs6Ak386soM8ko1ngGmzOvudDFeEb
 Vuq6aOCL1rD6HfSICPkIxjXX8l/ol4JCoHj30gGD6ePEkdWI2OTfMCfCcYO+Kw/4yJb5
 qyweed7bzP+obW22crWB+SN/SmmdYIes2RPLU1VMQXZbA6QFTlI2srRb6C3EQUEgBH9C
 Sy3gmZexV4roMuOK0PrRYJkNTgN84wyQ9jGTuXAwxgyep1ZraVlfOaUIfYkUwArS4/aw Nw== 
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3u9mrp0s7f-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 10 Nov 2023 13:09:40 +0000
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AAB531l000657; Fri, 10 Nov 2023 13:09:38 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3u7w23ayf7-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 10 Nov 2023 13:09:38 +0000
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3AAD9WX940239380
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 10 Nov 2023 13:09:32 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 6CB6420049;
 Fri, 10 Nov 2023 13:09:32 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id BD1E020040;
 Fri, 10 Nov 2023 13:09:30 +0000 (GMT)
Received: from [9.43.122.177] (unknown [9.43.122.177])
 by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 10 Nov 2023 13:09:30 +0000 (GMT)
Message-ID: <35aaf2cb-cd55-9cac-30c3-5e53778b0c42@linux.ibm.com>
Date: Fri, 10 Nov 2023 18:39:29 +0530
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.15.1
From: Hari Bathini <hbathini@linux.ibm.com>
Subject: Re: [PATCH 5/9] kern/ieee1275/init: ppc64: Add support for alignment
 requirements
To: Stefan Berger <stefanb@linux.ibm.com>, grub-devel@gnu.org
Cc: dkiper@net-space.pl, Pavithra Prakash <pavrampu@in.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Carolyn Scherrer
 <cpscherr@us.ibm.com>, Mahesh Salgaonkar <mahesh@linux.ibm.com>,
 Sourabh Jain <sourabhjain@linux.ibm.com>
References: <20231031175031.370824-1-stefanb@linux.ibm.com>
 <20231031175031.370824-6-stefanb@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <20231031175031.370824-6-stefanb@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: V3qgN_JvUqdMqwjxyIbs3nBytNdnOQg1
X-Proofpoint-GUID: V3qgN_JvUqdMqwjxyIbs3nBytNdnOQg1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-10_09,2023-11-09_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0
 spamscore=0 suspectscore=0 impostorscore=0 mlxscore=0 bulkscore=0
 mlxlogscore=999 clxscore=1015 malwarescore=0 priorityscore=1501
 phishscore=0 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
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

CgpPbiAzMS8xMC8yMyAxMToyMCBwbSwgU3RlZmFuIEJlcmdlciB3cm90ZToKPiBBZGQgc3VwcG9y
dCBmb3IgbWVtb3J5IGFsaWdubWVudCByZXF1aXJlbWVudHMgYW5kIGFkanVzdCBhIGNhbmRpZGF0
ZQo+IGFkZHJlc3MgdG8gaXQgYmVmb3JlIGNoZWNraW5nIHdoZXRoZXIgdGhlIGJsb2NrIGlzIGxh
cmdlIGVub3VnaC4gVGhpcwo+IG11c3QgYmUgZG9uZSBpbiB0aGlzIG9yZGVyIHNpbmNlIHRoZSBh
bGlnbm1lbnQgYWRqdXN0bWVudCBjYW4gbWFrZSBhCj4gYmxvY2sgc21hbGxlciB0aGFuIHdoYXQg
d2FzIHJlcXVlc3RlZC4KPiAKPiBOb25lIG9mIHRoZSBjdXJyZW50IGNhbGxlcnMgaGFzIG1lbW9y
eSBhbGlnbm1lbnQgcmVxdWlyZW1lbnRzIGJ1dCB0aGUKPiBpZWVlMTI3NSBsb2FkZXIgZm9yIGtl
cm5lbCBhbmQgaW5pdHJkIHdpbGwgdXNlIGl0IHRvIGNvbnZleSB0aGVtLgo+IAo+IFNpZ25lZC1v
ZmYtYnk6IHN0ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGludXguaWJtLmNvbT4KPiBDYzogSGFyaSBC
YXRoaW5pIDxoYmF0aGluaUBsaW51eC5pYm0uY29tPgo+IENjOiBQYXZpdGhyYSBQcmFrYXNoIDxw
YXZyYW1wdUBpbi5pYm0uY29tPgo+IENjOiBNaWNoYWVsIEVsbGVybWFuIDxtcGVAZWxsZXJtYW4u
aWQuYXU+Cj4gQ2M6IENhcm9seW4gU2NoZXJyZXIgPGNwc2NoZXJyQHVzLmlibS5jb20+Cj4gQ2M6
IE1haGVzaCBTYWxnYW9ua2FyIDxtYWhlc2hAbGludXguaWJtLmNvbT4KPiBDYzogU291cmFiaCBK
YWluIDxzb3VyYWJoamFpbkBsaW51eC5pYm0uY29tPgo+IC0tLQo+ICAgZ3J1Yi1jb3JlL2tlcm4v
aWVlZTEyNzUvaW5pdC5jICAgICAgICB8IDE0ICsrKysrKysrKysrKysrCj4gICBpbmNsdWRlL2dy
dWIvcG93ZXJwYy9pZWVlMTI3NS9hbGxvYy5oIHwgIDEgKwo+ICAgMiBmaWxlcyBjaGFuZ2VkLCAx
NSBpbnNlcnRpb25zKCspCj4gCj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL2llZWUxMjc1
L2luaXQuYyBiL2dydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQuYwo+IGluZGV4IGEwY2U5ZDU1
ZS4uNTQyYTRjNTk1IDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQu
Ywo+ICsrKyBiL2dydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQuYwo+IEBAIC01MDYsNiArNTA2
LDIwIEBAIHJlZ2lvbnNfY2xhaW0gKGdydWJfdWludDY0X3QgYWRkciwgZ3J1Yl91aW50NjRfdCBs
ZW4sIGdydWJfbWVtb3J5X3R5cGVfdCB0eXBlLAo+ICAgICAgICAgICAgICAgfQo+ICAgICAgICAg
ICB9Cj4gICAgICAgfQo+ICsKPiArICAvKiBIb25vciBhbGlnbm1lbnQgcmVzdHJpY3Rpb25zIG9u
IGNhbmRpZGF0ZSBhZGRyICovCj4gKyAgaWYgKHJjci0+YWxpZ24pCj4gKyAgICB7Cj4gKyAgICAg
IGdydWJfdWludDY0X3QgYWxpZ25fYWRkciA9IEFMSUdOX1VQIChhZGRyLCByY3ItPmFsaWduKTsK
PiArICAgICAgZ3J1Yl91aW50NjRfdCBkID0gYWxpZ25fYWRkciAtIGFkZHI7Cj4gKwo+ICsgICAg
ICBpZiAoZCA+IGxlbikKPiArICAgICAgICByZXR1cm4gMDsKPiArCgo+ICsgICAgICBsZW4gLT0g
ZDsKCkN1cmlvdXMuLiBJcyAnbGVuJyBoZXJlIGxlbmd0aCBvZiB0aGUgcmVnaW9uIG9yIHRoZSBj
bGFpbSByZXF1ZXN0IHNpemU/CklmIGxhdHRlciwgd2h5IHNob3VsZCAnbGVuJyBoYXZlIGFueSBp
bXBhY3QgaGVyZT8/CgpUaGFua3MKSGFyaQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
