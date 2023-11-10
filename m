Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 41435C4332F
	for <grub-devel@archiver.kernel.org>; Fri, 10 Nov 2023 14:26:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r1SS4-0001ow-Vv; Fri, 10 Nov 2023 09:25:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r1SS3-0001lr-QO
 for grub-devel@gnu.org; Fri, 10 Nov 2023 09:25:39 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r1SS1-0004PD-RP
 for grub-devel@gnu.org; Fri, 10 Nov 2023 09:25:39 -0500
Received: from pps.filterd (m0353726.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AADkPI1031285; Fri, 10 Nov 2023 14:25:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=message-id : date :
 subject : to : cc : references : from : in-reply-to : content-type :
 content-transfer-encoding : mime-version; s=pp1;
 bh=47Kygt4qrXccClbnjncFpdEpZtALMnisHgPaQp8bG3M=;
 b=R4dPeyMFqOj6FljYKf1OJgGsnLnc7pD1cq4AFHDoRIXoBMxoDV49cAG109h62K1ccavd
 nrj0Yh3RB5zC1wEmTc8iE3VnS/HQ5K8UME48ljjw+9AsiQYWxF/ySPZG0Ly/oiHUknrt
 hQQA3NXpstmB+8muAPl6Prktj6mfPM9ALIjcisTgiAPoSO8axOcACuD1zmBCA9I2Ayl7
 iE7c2n4TgvuHZHnPmtucZrjOY6ij1LCLggquWCheV+p67p+CbPgEw9XTZvfGiGeQWxFp
 SU3yqwVLgkIbxRZ46jzHpDG3ixiDM2/o9MlgJl9jE3Zh6bZnVQj5qBYpCx1TfmQOSzqO Mg== 
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3u9mpbbfka-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 10 Nov 2023 14:25:33 +0000
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AADp4Kf003440; Fri, 10 Nov 2023 14:25:32 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 3u7w22bbx5-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 10 Nov 2023 14:25:32 +0000
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com
 [10.241.53.103])
 by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3AAEPT9W54133002
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 10 Nov 2023 14:25:29 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 25D7A58056;
 Fri, 10 Nov 2023 14:25:29 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A783058052;
 Fri, 10 Nov 2023 14:25:28 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTPS;
 Fri, 10 Nov 2023 14:25:28 +0000 (GMT)
Message-ID: <fe4e2b50-9e85-4f77-95c3-b33cb8cc331c@linux.ibm.com>
Date: Fri, 10 Nov 2023 09:25:28 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6/9] kern/ieee1275/init: ppc64: Implement
 alloc_mem_restricted
Content-Language: en-US
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Hari Bathini <hbathini@linux.ibm.com>
Cc: dkiper@net-space.pl, Pavithra Prakash <pavrampu@in.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Carolyn Scherrer
 <cpscherr@us.ibm.com>, Mahesh Salgaonkar <mahesh@linux.ibm.com>,
 Sourabh Jain <sourabhjain@linux.ibm.com>
References: <20231031175031.370824-1-stefanb@linux.ibm.com>
 <20231031175031.370824-7-stefanb@linux.ibm.com>
 <731922f7-b782-7d89-ff42-af7e33448e4f@linux.ibm.com>
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <731922f7-b782-7d89-ff42-af7e33448e4f@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: xRmBlpVV-NxOioYrFgNzzGpTm0AZ3S1E
X-Proofpoint-ORIG-GUID: xRmBlpVV-NxOioYrFgNzzGpTm0AZ3S1E
X-Proofpoint-UnRewURL: 0 URL was un-rewritten
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-10_11,2023-11-09_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 mlxscore=0 adultscore=0
 mlxlogscore=999 clxscore=1015 lowpriorityscore=0 malwarescore=0
 bulkscore=0 phishscore=0 suspectscore=0 priorityscore=1501 impostorscore=0
 spamscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2311060000 definitions=main-2311100119
Received-SPF: pass client-ip=148.163.156.1; envelope-from=stefanb@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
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

CgpPbiAxMS8xMC8yMyAwODowOSwgSGFyaSBCYXRoaW5pIHdyb3RlOgo+IAo+IAo+IE9uIDMxLzEw
LzIzIDExOjIwIHBtLCBTdGVmYW4gQmVyZ2VyIHdyb3RlOgo+PiBJbXBsZW1lbnQgYWxsb2NfbWVt
X3Jlc3RyaWN0ZWQgdGhhdCB1c2VzIHJlZ2lvbnNfY2xhaW0oKSBmb3IgbWVtb3J5Cj4+IGFsbG9j
YXRpb24uIFRoZSBpZWVlMTI3NSBsb2FkZXIgd2lsbCB1c2UgdGhpcyBmdW5jdGlvbiBvbiBQb3dl
clZNCj4+IGFuZCBQb3dlcktWTSBhbmQgdGh1cyBhdm9pZCB1c2FnZSBvZiBtZW1vcnkgdGhhdCBp
dCBpcyBub3QgYWxsb3dlZAo+PiB0byB1c2UuCj4+Cj4+IFNpZ25lZC1vZmYtYnk6IFN0ZWZhbiBC
ZXJnZXIgPHN0ZWZhbmJAbGludXguaWJtLmNvbT4KPj4gQ2M6IEhhcmkgQmF0aGluaSA8aGJhdGhp
bmlAbGludXguaWJtLmNvbT4KPj4gQ2M6IFBhdml0aHJhIFByYWthc2ggPHBhdnJhbXB1QGluLmli
bS5jb20+Cj4+IENjOiBNaWNoYWVsIEVsbGVybWFuIDxtcGVAZWxsZXJtYW4uaWQuYXU+Cj4+IENj
OiBDYXJvbHluIFNjaGVycmVyIDxjcHNjaGVyckB1cy5pYm0uY29tPgo+PiBDYzogTWFoZXNoIFNh
bGdhb25rYXIgPG1haGVzaEBsaW51eC5pYm0uY29tPgo+PiBDYzogU291cmFiaCBKYWluIDxzb3Vy
YWJoamFpbkBsaW51eC5pYm0uY29tPgo+PiAtLS0KPj4gwqAgZ3J1Yi1jb3JlL2tlcm4vaWVlZTEy
NzUvaW5pdC5jwqDCoMKgwqDCoMKgwqAgfCA3ICsrKysrKysKPj4gwqAgaW5jbHVkZS9ncnViL3Bv
d2VycGMvaWVlZTEyNzUvYWxsb2MuaCB8IDMgKysrCj4+IMKgIDIgZmlsZXMgY2hhbmdlZCwgMTAg
aW5zZXJ0aW9ucygrKQo+Pgo+PiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUv
aW5pdC5jIAo+PiBiL2dydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQuYwo+PiBpbmRleCA1NDJh
NGM1OTUuLjZhMzUzMmFhNyAxMDA2NDQKPj4gLS0tIGEvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUv
aW5pdC5jCj4+ICsrKyBiL2dydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQuYwo+PiBAQCAtNTg1
LDYgKzU4NSwxMyBAQCByZWdpb25fY2xhaW0gKGdydWJfdWludDY0X3QgYWRkciwgZ3J1Yl91aW50
NjRfdCAKPj4gbGVuLCBncnViX21lbW9yeV90eXBlX3QgdHlwZSwKPj4gwqDCoMKgIHJldHVybiBy
ZXQ7Cj4+IMKgIH0KPj4gK2ludAo+PiArYWxsb2NfbWVtX3Jlc3RyaWN0ZWQgKGdydWJfdWludDY0
X3QgYWRkciwgZ3J1Yl91aW50NjRfdCBsZW4sIAo+PiBncnViX21lbW9yeV90eXBlX3QgdHlwZSwK
Pj4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCB2b2lkICpjdHgp
Cj4+ICt7Cj4+ICvCoCByZXR1cm4gcmVnaW9uc19jbGFpbSAoYWRkciwgbGVuLCB0eXBlLCBjdHgp
Owo+PiArfQo+PiArCj4+IMKgIHN0YXRpYyBncnViX2Vycl90Cj4+IMKgIGdydWJfaWVlZTEyNzVf
bW1fYWRkX3JlZ2lvbiAoZ3J1Yl9zaXplX3Qgc2l6ZSwgdW5zaWduZWQgaW50IGZsYWdzKQo+PiDC
oCB7Cj4+IGRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvcG93ZXJwYy9pZWVlMTI3NS9hbGxvYy5o
IAo+PiBiL2luY2x1ZGUvZ3J1Yi9wb3dlcnBjL2llZWUxMjc1L2FsbG9jLmgKPj4gaW5kZXggNmJm
ZDNkOTg2Li4xNGUzNzkwOGUgMTAwNjQ0Cj4+IC0tLSBhL2luY2x1ZGUvZ3J1Yi9wb3dlcnBjL2ll
ZWUxMjc1L2FsbG9jLmgKPj4gKysrIGIvaW5jbHVkZS9ncnViL3Bvd2VycGMvaWVlZTEyNzUvYWxs
b2MuaAo+PiBAQCAtMTQsNCArMTQsNyBAQCBzdHJ1Y3QgcmVnaW9uc19jbGFpbV9yZXF1ZXN0IHsK
Pj4gwqDCoMKgIGdydWJfc2l6ZV90IGFsaWduO8KgwqDCoMKgwqAgLyogYWxpZ25tZW50IHJlc3Ry
aWN0aW9ucyAqLwo+PiDCoCB9Owo+PiAraW50IEVYUE9SVF9GVU5DKGFsbG9jX21lbV9yZXN0cmlj
dGVkKSAoZ3J1Yl91aW50NjRfdCBhZGRyLCAKPj4gZ3J1Yl91aW50NjRfdCBsZW4sCj4+ICvCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgIGdydWJfbWVtb3J5X3R5cGVfdCB0eXBlLCB2b2lkIAo+PiAqY3R4KTsK
Pj4gKwo+IAo+IFdoeSBub3QgZXhwb3J0IHJlZ2lvbnNfY2xhaW0oKSBpdHNlbGYgaW5zdGVhZCBv
ZiBpbnRyb2R1Y2luZyB0aGlzCj4gbmV3IGZ1bmN0aW9uPwoKU29tZXRoaW5nIG5lZWRzIHRvIGJl
IGV4cG9ydGVkIGFuZCBJIHdhbnRlZCBhbGwgY2FsbGVycyB0byAKcmVnaW9uc19jbGFpbSgpIHRv
IGJlIGxvY2FsIHRvIGluaXQuYy4gU28sIEkgZXhwb3J0ZWQgdGhlIG5ldyBmdW5jdGlvbi4KCgo+
IAo+IFRoYW5rcwo+IEhhcmkKPiAKPiBfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwo+IEdydWItZGV2ZWwgbWFpbGluZyBsaXN0Cj4gR3J1Yi1kZXZlbEBnbnUu
b3JnCj4gaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
