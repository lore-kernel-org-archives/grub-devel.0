Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B8C19C4332F
	for <grub-devel@archiver.kernel.org>; Fri, 10 Nov 2023 15:51:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r1Tn7-0005K7-5E; Fri, 10 Nov 2023 10:51:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r1Tn4-0005Jo-Q2
 for grub-devel@gnu.org; Fri, 10 Nov 2023 10:51:26 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r1Tn2-0008DX-GG
 for grub-devel@gnu.org; Fri, 10 Nov 2023 10:51:26 -0500
Received: from pps.filterd (m0353722.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AAEVjIx009477; Fri, 10 Nov 2023 15:51:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=message-id : date :
 subject : to : cc : references : from : in-reply-to : content-type :
 content-transfer-encoding : mime-version; s=pp1;
 bh=7173r5wRSVucxQJr0DbcGcGld1JMsLe9/QewKfP5eTY=;
 b=o0ZwHLSW0ULAqnmq1cLNljIrxk6qRgUuONxcA0whuiapHSVC1/UEjAH2b76IsrKGQzoZ
 dDdZSvvZnEJ6AuiFGk2QqsERsKyesmHma2WTOUHW57qTy2QgoeSqaMCZgNbDyONGB312
 lv5QWE5zi4SFmR2ZMnbLBLXRZjffEjFDvKSQ4j2PZZhXJ+bFYpRkmBc+0HsGGCHzJqkC
 R0vsHSUiwkKSed5hm9MrJqEeKaF5s9QuDw5sRf/CJeAQ7k6hio0t6B7HXtC3VMG9Xytg
 nGKpiIvyVi8l6jtsLtmZCnj3M/WJPleb71HSpbaDPvmMj6HpEwbZPWqY2j4I6ah2wR80 AQ== 
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3u9p2a2we2-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 10 Nov 2023 15:51:17 +0000
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AADp4r2003440; Fri, 10 Nov 2023 15:51:16 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 3u7w22btpd-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 10 Nov 2023 15:51:16 +0000
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com
 [10.241.53.103])
 by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3AAFpEjl23396880
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 10 Nov 2023 15:51:14 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id E885A58056;
 Fri, 10 Nov 2023 15:51:13 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 57F2458052;
 Fri, 10 Nov 2023 15:51:13 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTPS;
 Fri, 10 Nov 2023 15:51:13 +0000 (GMT)
Message-ID: <2868f146-6d2a-473e-bd02-1a0be6f3f1fc@linux.ibm.com>
Date: Fri, 10 Nov 2023 10:51:12 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6/9] kern/ieee1275/init: ppc64: Implement
 alloc_mem_restricted
Content-Language: en-US
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <dkiper@net-space.pl>, Hari Bathini <hbathini@linux.ibm.com>
Cc: Pavithra Prakash <pavrampu@in.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Carolyn Scherrer
 <cpscherr@us.ibm.com>, Mahesh Salgaonkar <mahesh@linux.ibm.com>,
 Sourabh Jain <sourabhjain@linux.ibm.com>
References: <20231031175031.370824-1-stefanb@linux.ibm.com>
 <20231031175031.370824-7-stefanb@linux.ibm.com>
 <731922f7-b782-7d89-ff42-af7e33448e4f@linux.ibm.com>
 <20231110131852.pc76lhpapngtj2on@tomti.i.net-space.pl>
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20231110131852.pc76lhpapngtj2on@tomti.i.net-space.pl>
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: d9HL3YC7BlB0RHVR7BsI95OybNzqBuj6
X-Proofpoint-ORIG-GUID: d9HL3YC7BlB0RHVR7BsI95OybNzqBuj6
X-Proofpoint-UnRewURL: 0 URL was un-rewritten
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-10_12,2023-11-09_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 mlxscore=0 phishscore=0
 mlxlogscore=999 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 spamscore=0 malwarescore=0 impostorscore=0
 suspectscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2311060000 definitions=main-2311100131
Received-SPF: pass client-ip=148.163.158.5; envelope-from=stefanb@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

CgpPbiAxMS8xMC8yMyAwODoxOCwgRGFuaWVsIEtpcGVyIHdyb3RlOgo+IE9uIEZyaSwgTm92IDEw
LCAyMDIzIGF0IDA2OjM5OjU2UE0gKzA1MzAsIEhhcmkgQmF0aGluaSB3cm90ZToKPj4gT24gMzEv
MTAvMjMgMTE6MjAgcG0sIFN0ZWZhbiBCZXJnZXIgd3JvdGU6Cj4+PiBJbXBsZW1lbnQgYWxsb2Nf
bWVtX3Jlc3RyaWN0ZWQgdGhhdCB1c2VzIHJlZ2lvbnNfY2xhaW0oKSBmb3IgbWVtb3J5Cj4+PiBh
bGxvY2F0aW9uLiBUaGUgaWVlZTEyNzUgbG9hZGVyIHdpbGwgdXNlIHRoaXMgZnVuY3Rpb24gb24g
UG93ZXJWTQo+Pj4gYW5kIFBvd2VyS1ZNIGFuZCB0aHVzIGF2b2lkIHVzYWdlIG9mIG1lbW9yeSB0
aGF0IGl0IGlzIG5vdCBhbGxvd2VkCj4+PiB0byB1c2UuCj4+Pgo+Pj4gU2lnbmVkLW9mZi1ieTog
U3RlZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgo+Pj4gQ2M6IEhhcmkgQmF0aGlu
aSA8aGJhdGhpbmlAbGludXguaWJtLmNvbT4KPj4+IENjOiBQYXZpdGhyYSBQcmFrYXNoIDxwYXZy
YW1wdUBpbi5pYm0uY29tPgo+Pj4gQ2M6IE1pY2hhZWwgRWxsZXJtYW4gPG1wZUBlbGxlcm1hbi5p
ZC5hdT4KPj4+IENjOiBDYXJvbHluIFNjaGVycmVyIDxjcHNjaGVyckB1cy5pYm0uY29tPgo+Pj4g
Q2M6IE1haGVzaCBTYWxnYW9ua2FyIDxtYWhlc2hAbGludXguaWJtLmNvbT4KPj4+IENjOiBTb3Vy
YWJoIEphaW4gPHNvdXJhYmhqYWluQGxpbnV4LmlibS5jb20+Cj4+PiAtLS0KPj4+ICAgIGdydWIt
Y29yZS9rZXJuL2llZWUxMjc1L2luaXQuYyAgICAgICAgfCA3ICsrKysrKysKPj4+ICAgIGluY2x1
ZGUvZ3J1Yi9wb3dlcnBjL2llZWUxMjc1L2FsbG9jLmggfCAzICsrKwo+Pj4gICAgMiBmaWxlcyBj
aGFuZ2VkLCAxMCBpbnNlcnRpb25zKCspCj4+Pgo+Pj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9r
ZXJuL2llZWUxMjc1L2luaXQuYyBiL2dydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQuYwo+Pj4g
aW5kZXggNTQyYTRjNTk1Li42YTM1MzJhYTcgMTAwNjQ0Cj4+PiAtLS0gYS9ncnViLWNvcmUva2Vy
bi9pZWVlMTI3NS9pbml0LmMKPj4+ICsrKyBiL2dydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQu
Ywo+Pj4gQEAgLTU4NSw2ICs1ODUsMTMgQEAgcmVnaW9uX2NsYWltIChncnViX3VpbnQ2NF90IGFk
ZHIsIGdydWJfdWludDY0X3QgbGVuLCBncnViX21lbW9yeV90eXBlX3QgdHlwZSwKPj4+ICAgICAg
cmV0dXJuIHJldDsKPj4+ICAgIH0KPj4+ICtpbnQKPj4+ICthbGxvY19tZW1fcmVzdHJpY3RlZCAo
Z3J1Yl91aW50NjRfdCBhZGRyLCBncnViX3VpbnQ2NF90IGxlbiwgZ3J1Yl9tZW1vcnlfdHlwZV90
IHR5cGUsCj4+PiArICAgICAgICAgICAgICAgICAgICAgIHZvaWQgKmN0eCkKPj4+ICt7Cj4+PiAr
ICByZXR1cm4gcmVnaW9uc19jbGFpbSAoYWRkciwgbGVuLCB0eXBlLCBjdHgpOwo+Pj4gK30KPj4+
ICsKPj4+ICAgIHN0YXRpYyBncnViX2Vycl90Cj4+PiAgICBncnViX2llZWUxMjc1X21tX2FkZF9y
ZWdpb24gKGdydWJfc2l6ZV90IHNpemUsIHVuc2lnbmVkIGludCBmbGFncykKPj4+ICAgIHsKPj4+
IGRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvcG93ZXJwYy9pZWVlMTI3NS9hbGxvYy5oIGIvaW5j
bHVkZS9ncnViL3Bvd2VycGMvaWVlZTEyNzUvYWxsb2MuaAo+Pj4gaW5kZXggNmJmZDNkOTg2Li4x
NGUzNzkwOGUgMTAwNjQ0Cj4+PiAtLS0gYS9pbmNsdWRlL2dydWIvcG93ZXJwYy9pZWVlMTI3NS9h
bGxvYy5oCj4+PiArKysgYi9pbmNsdWRlL2dydWIvcG93ZXJwYy9pZWVlMTI3NS9hbGxvYy5oCj4+
PiBAQCAtMTQsNCArMTQsNyBAQCBzdHJ1Y3QgcmVnaW9uc19jbGFpbV9yZXF1ZXN0IHsKPj4+ICAg
ICAgZ3J1Yl9zaXplX3QgYWxpZ247ICAgICAgLyogYWxpZ25tZW50IHJlc3RyaWN0aW9ucyAqLwo+
Pj4gICAgfTsKPj4+ICtpbnQgRVhQT1JUX0ZVTkMoYWxsb2NfbWVtX3Jlc3RyaWN0ZWQpIChncnVi
X3VpbnQ2NF90IGFkZHIsIGdydWJfdWludDY0X3QgbGVuLAo+Pj4gKyAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgIGdydWJfbWVtb3J5X3R5cGVfdCB0eXBlLCB2b2lkICpjdHgp
Owo+Pj4gKwo+Pgo+PiBXaHkgbm90IGV4cG9ydCByZWdpb25zX2NsYWltKCkgaXRzZWxmIGluc3Rl
YWQgb2YgaW50cm9kdWNpbmcgdGhpcwo+PiBuZXcgZnVuY3Rpb24/Cj4gCj4gWWVhaCwgZ29vZCBw
b2ludC4gQnkgdGhlIHdheSwgYWxsIGV4cG9ydGVkIGZ1bmN0aW9ucyBoYXZlIHRvIGJlIHByZWZp
eGVkCj4gd2l0aCAiZ3J1Yl8iLgoKT2ssIGNvbnZpbmNlZCwgZXhwb3J0aW5nIGdydWJfcmVnaW9u
c19jbGFpbSgpIG5vdy4KCj4gCj4gRGFuaWVsCj4gCj4gX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KPiBHcnViLWRldmVsIG1haWxpbmcgbGlzdAo+IEdydWIt
ZGV2ZWxAZ251Lm9yZwo+IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dy
dWItZGV2ZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
