Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E68FCC0032E
	for <grub-devel@archiver.kernel.org>; Sat, 28 Oct 2023 13:12:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qwj6M-0006e8-N9; Sat, 28 Oct 2023 09:11:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1qwj6J-0006aX-M5
 for grub-devel@gnu.org; Sat, 28 Oct 2023 09:11:39 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1qwj6H-00077S-Ep
 for grub-devel@gnu.org; Sat, 28 Oct 2023 09:11:39 -0400
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 39SDAA0Q029511; Sat, 28 Oct 2023 13:11:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=message-id : date :
 mime-version : subject : to : cc : references : from : in-reply-to :
 content-type : content-transfer-encoding; s=pp1;
 bh=cOFQ8aI+zIlqc4fed1Mp6tHmRRqvswiz53qW64RmsYA=;
 b=FQF92QT+UMn5xaPUCfU7iMDJAv2qGdc9tLd8IjRBYigpXl36lLkGmitkmMpWo0IUkJMT
 WDka7MEosLAdPm6Kya0XYXaSmkqQQ30+ptZME3yF3BvxglRqd7D3YLfHZXBqkD+zuzoI
 rFdKtZq7A7qDuORIJAXa71g+DsE5/Yx6Tqgq/+cWludOS62JkHVat5z3IswLgyImpmlQ
 DAn8xoskOvg9qRSvmg21NJlwSlTRaEY28OhlzUk3wFUVwEdXpVbZIk7kCyhCZZPJMcOz
 1WwXTT3Lmx0G3GwF60BI7PCRci2VMhmr9C53dbjpnnsOFkefjHWKuo0dyjOs3A7v3xBk +w== 
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3u12xk0186-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Sat, 28 Oct 2023 13:11:31 +0000
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 39SB383k008438; Sat, 28 Oct 2023 13:11:31 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 3tywqqbwp8-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Sat, 28 Oct 2023 13:11:31 +0000
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 39SDBTuM12386836
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Sat, 28 Oct 2023 13:11:29 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 1D6D458056;
 Sat, 28 Oct 2023 13:11:29 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 8F4865803F;
 Sat, 28 Oct 2023 13:11:28 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTPS;
 Sat, 28 Oct 2023 13:11:28 +0000 (GMT)
Message-ID: <6378f0b5-1433-25d7-7752-fc048d9c9d4f@linux.ibm.com>
Date: Sat, 28 Oct 2023 09:11:27 -0400
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.13.0
Subject: Re: [PATCH 5/8] kern/ieee1275/init: ppc64: Add support for alignment
 requirements
Content-Language: en-US
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: dkiper@net-space.pl, Hari Bathini <hbathini@linux.ibm.com>,
 Pavithra Prakash <pavrampu@in.ibm.com>, Michael Ellerman
 <mpe@ellerman.id.au>, Carolyn Scherrer <cpscherr@us.ibm.com>,
 Mahesh Salgaonkar <mahesh@linux.ibm.com>,
 Sourabh Jain <sourabhjain@linux.ibm.com>
References: <20231027141411.822827-1-stefanb@linux.ibm.com>
 <20231027141411.822827-6-stefanb@linux.ibm.com>
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20231027141411.822827-6-stefanb@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: hQ9pKEoG9PnnmWYMWTGrtLjalRRmOje-
X-Proofpoint-GUID: hQ9pKEoG9PnnmWYMWTGrtLjalRRmOje-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-10-28_11,2023-10-27_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 mlxscore=0
 clxscore=1015 bulkscore=0 mlxlogscore=999 spamscore=0 lowpriorityscore=0
 phishscore=0 priorityscore=1501 suspectscore=0 impostorscore=0
 malwarescore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2310240000 definitions=main-2310280103
Received-SPF: pass client-ip=148.163.158.5; envelope-from=stefanb@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -52
X-Spam_score: -5.3
X-Spam_bar: -----
X-Spam_report: (-5.3 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, NICE_REPLY_A=-3.339,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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

Ck9uIDEwLzI3LzIzIDEwOjE0LCBTdGVmYW4gQmVyZ2VyIHdyb3RlOgo+IEFkZCBzdXBwb3J0IGZv
ciBtZW1vcnkgYWxpZ25tZW50IHJlcXVpcmVtZW50cyBhbmQgYWRqdXN0IGEgY2FuZGlkYXRlCj4g
YWRkcmVzcyB0byBpdCBiZWZvcmUgY2hlY2tpbmcgd2hldGhlciB0aGUgYmxvY2sgaXMgbGFyZ2Ug
ZW5vdWdoIHNpbmNlCj4gdGhlIGFsaWdubWVudCBhZGp1c3RtZW50IGNhbiBtYWtlIGEgYmxvY2sg
c21hbGxlciB0aGFuIHdoYXQgd2FzCj4gcmVxdWVzdGVkLgo+Cj4gU2lnbmVkLW9mZi1ieTogc3Rl
ZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgo+IENjOiBIYXJpIEJhdGhpbmkgPGhi
YXRoaW5pQGxpbnV4LmlibS5jb20+Cj4gQ2M6IFBhdml0aHJhIFByYWthc2ggPHBhdnJhbXB1QGlu
LmlibS5jb20+Cj4gQ2M6IE1pY2hhZWwgRWxsZXJtYW4gPG1wZUBlbGxlcm1hbi5pZC5hdT4KPiBD
YzogQ2Fyb2x5biBTY2hlcnJlciA8Y3BzY2hlcnJAdXMuaWJtLmNvbT4KPiBDYzogTWFoZXNoIFNh
bGdhb25rYXIgPG1haGVzaEBsaW51eC5pYm0uY29tPgo+IENjOiBTb3VyYWJoIEphaW4gPHNvdXJh
YmhqYWluQGxpbnV4LmlibS5jb20+Cj4gLS0tCj4gICBncnViLWNvcmUva2Vybi9pZWVlMTI3NS9p
bml0LmMgICAgICAgIHwgMTAgKysrKysrKysrKwo+ICAgaW5jbHVkZS9ncnViL3Bvd2VycGMvaWVl
ZTEyNzUvYWxsb2MuaCB8ICAxICsKPiAgIDIgZmlsZXMgY2hhbmdlZCwgMTEgaW5zZXJ0aW9ucygr
KQo+Cj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQuYyBiL2dydWIt
Y29yZS9rZXJuL2llZWUxMjc1L2luaXQuYwo+IGluZGV4IGEwY2U5ZDU1ZS4uNTQxNGY2NTljIDEw
MDY0NAo+IC0tLSBhL2dydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQuYwo+ICsrKyBiL2dydWIt
Y29yZS9rZXJuL2llZWUxMjc1L2luaXQuYwo+IEBAIC01MDYsNiArNTA2LDE2IEBAIHJlZ2lvbnNf
Y2xhaW0gKGdydWJfdWludDY0X3QgYWRkciwgZ3J1Yl91aW50NjRfdCBsZW4sIGdydWJfbWVtb3J5
X3R5cGVfdCB0eXBlLAo+ICAgICAgICAgICAgICAgfQo+ICAgICAgICAgICB9Cj4gICAgICAgfQo+
ICsKPiArICAvKiBIb25vciBhbGlnbm1lbnQgcmVzdHJpY3Rpb25zIG9uIGNhbmRpZGF0ZSBhZGRy
ICovCj4gKyAgaWYgKHJjci0+YWxpZ24pCj4gKyAgICB7Cj4gKyAgICAgIGdydWJfdWludDY0X3Qg
YWxpZ25fYWRkciA9IEFMSUdOX1VQIChhZGRyLCByY3ItPmFsaWduKTsKPiArCj4gKyAgICAgIGxl
biA9IGxlbiAtIChhbGlnbl9hZGRyIC0gYWRkcik7CgpJbiB2MiB0aGlzIHdpbGwgbG9vayBsaWtl
IHRoaXM6CgogwqDCoMKgwqDCoCBncnViX3VpbnQ2NF90IGFsaWduX2FkZHIgPSBBTElHTl9VUCAo
YWRkciwgcmNyLT5hbGlnbik7CiDCoMKgwqDCoMKgIGdydWJfdWludDY0X3QgZCA9IGFsaWduX2Fk
ZHIgLSBhZGRyOwoKIMKgwqDCoMKgwqAgaWYgKGQgPiBsZW4pCiDCoMKgwqDCoMKgwqDCoCByZXR1
cm4gMDsKCiDCoMKgwqDCoMKgIGxlbiAtPSBkOwoKPiArICAgICAgYWRkciA9IGFsaWduX2FkZHI7
Cj4gKyAgICB9Cj4gKwo+ICAgICBpZiAocmNyLT5mbGFncyAmIEdSVUJfTU1fQUREX1JFR0lPTl9D
T05TRUNVVElWRSAmJiBsZW4gPCByY3ItPnRvdGFsKQo+ICAgICAgIHJldHVybiAwOwo+ICAgCj4g
ZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9wb3dlcnBjL2llZWUxMjc1L2FsbG9jLmggYi9pbmNs
dWRlL2dydWIvcG93ZXJwYy9pZWVlMTI3NS9hbGxvYy5oCj4gaW5kZXggMTM2ZTFkZjBiLi5iM2Qx
NGYwOTUgMTAwNjQ0Cj4gLS0tIGEvaW5jbHVkZS9ncnViL3Bvd2VycGMvaWVlZTEyNzUvYWxsb2Mu
aAo+ICsrKyBiL2luY2x1ZGUvZ3J1Yi9wb3dlcnBjL2llZWUxMjc1L2FsbG9jLmgKPiBAQCAtMTEs
NiArMTEsNyBAQCBzdHJ1Y3QgcmVnaW9uc19jbGFpbV9yZXF1ZXN0IHsKPiAgICAgYm9vbCBpbml0
X3JlZ2lvbjsgICAgICAgLyogd2hldGhlciB0byBpbml0IHRoZSByZWdpb24gKi8KPiAgICAgZ3J1
Yl91aW50NjRfdCBhZGRyOyAgICAgLyogcmVzdWx0IGFkZHJlc3MgKi8KPiAgICAgZ3J1Yl91aW50
NjRfdCBsZW47ICAgICAgLyogbnVtYmVyIG9mIGJ5dGVzIGFsbG9jYXRlZCAqLwo+ICsgIGdydWJf
c2l6ZV90IGFsaWduOyAgICAgIC8qIGFsaWdubWVudCByZXN0cmljdGlvbnMgKi8KPiAgIH07Cj4g
ICAKPiAgICNlbmRpZiAvKiBHUlVCX1BPV0VSUENfSUVFRTEyNzVfQUxMT0NfSEVBREVSICovCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVs
IG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21h
aWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
