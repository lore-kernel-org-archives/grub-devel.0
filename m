Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 63D74C9EC94
	for <grub-devel@archiver.kernel.org>; Mon, 12 Jan 2026 14:25:22 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vfIqt-0006tz-Ky; Mon, 12 Jan 2026 09:25:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vfIqr-0006sJ-8D
 for grub-devel@gnu.org; Mon, 12 Jan 2026 09:25:01 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vfIqp-0005nh-Ht
 for grub-devel@gnu.org; Mon, 12 Jan 2026 09:25:00 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 60C6U3q4022573;
 Mon, 12 Jan 2026 14:24:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=GUT+7V
 BjWTERfWl88zoGKdhEkUhxa4v37U4cecsl7+Y=; b=F8cMV/etTyn72ATyHipmuS
 SD+yA1+B7gzwwF+waYAxUg6lMZS+BDqM9oXyOKhak4aI649UTxfjn/8etXiU66fs
 xp7SkigJawWYJ320LqszXPnhNqwqVF9ahE1B/sYg9un7d6ZBtCiGsQXW1Ah4pm3c
 uuXZfyaAEAlc37BTGvreAHNac8mF2BP9/K8bqayc50EfpKWEF4bM1Ac5TAfXjyp8
 MCx3CtP8iUl9T5lPW5Y6aYOrGC3IbXvwsyofZVbje+C4m6lDlFcVeU85tAMfs5ED
 zBqp4WEWWjJo/D3ZHOMwjVAIODCMXzge2rzF0ai26K1Gl3OBlWnKk+CFcXpKkn1w
 ==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4bkeg47dj4-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 12 Jan 2026 14:24:57 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 60CDb6Jb025877;
 Mon, 12 Jan 2026 14:24:56 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4bm2kk6aks-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 12 Jan 2026 14:24:56 +0000
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com
 [10.241.53.101])
 by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 60CEOtba28115590
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 12 Jan 2026 14:24:55 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D3D7E5805E;
 Mon, 12 Jan 2026 14:24:55 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 9D2545805A;
 Mon, 12 Jan 2026 14:24:55 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 12 Jan 2026 14:24:55 +0000 (GMT)
MIME-Version: 1.0
Date: Mon, 12 Jan 2026 19:54:55 +0530
From: Avnish Chouhan <avnish@linux.ibm.com>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v3] ieee1275 : Add a check for invalid partition number
In-Reply-To: <aWT77rzbICiPaLYU@tomti.i.net-space.pl>
References: <20260112132900.23648-1-avnish@linux.ibm.com>
 <aWT77rzbICiPaLYU@tomti.i.net-space.pl>
Message-ID: <bf4f9918c618f41dce7fffc3b2bbff4f@linux.ibm.com>
X-Sender: avnish@linux.ibm.com
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYwMTEyMDExNSBTYWx0ZWRfX9ZHJ578FoPgq
 /+2faFIWMOCsr79IgTQn9m+W0HOIpxM/fUjuQ9LT2ECVPjVpn81tXu/QQt1koR447FleRdyP97P
 2eFLnGCAy4xXWC8eMMML8IqohqGL2D0uWahLYru5vBXYgDU9cTRaSym1wJCgdQOqSojSTtIBmPX
 e5c7axjAyffnffkFVbKC9X3zppSP2AQQEHd4l2HzB+fFeoTsLWjiXe27tJ3DdAXFxPVtDXz+Ntr
 DVhLP9AMly7kdvt1R/NMfLAqld1ET/iomxN6yTaOBf7f/S3XWH5UxXWQ20ycYspnnc+gc+P1paQ
 TvU+sUmJQcH/mmf6SGRnifwLKrsVtt5X2zK29W25kaSi6g/rkdrKETuc9ElIW9Zu9hJLTZu9Sx4
 ZUC/7WHKCKAcbLM6uVW4r5GL1faUUYF7/0eRjERw+HQxRijyZzIcIYIEljYpF3j35B55bIR3uuE
 IlaxhCaX6Wu6k4zVmbQ==
X-Proofpoint-ORIG-GUID: Lkx7qlXgsHe1J1u58tBqLVyrSnxEc7Pq
X-Authority-Analysis: v=2.4 cv=B/60EetM c=1 sm=1 tr=0 ts=69650439 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=kj9zAlcOel0A:10 a=vUbySO9Y5rIA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=VnNF1IyMAAAA:8 a=kFR5YROUqb7-9FqS-gcA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: Lkx7qlXgsHe1J1u58tBqLVyrSnxEc7Pq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2026-01-12_04,2026-01-09_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 malwarescore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2512120000 definitions=main-2601120115
Received-SPF: pass client-ip=148.163.156.1; envelope-from=avnish@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

T24gMjAyNi0wMS0xMiAxOToxOSwgRGFuaWVsIEtpcGVyIHdyb3RlOgo+IE9uIE1vbiwgSmFuIDEy
LCAyMDI2IGF0IDA2OjU5OjAwUE0gKzA1MzAsIEF2bmlzaCBDaG91aGFuIHdyb3RlOgo+PiBBZGRp
bmcgYSBjaGVjayBmb3IgaW52YWxpZCBwYXJ0aXRpb24gbnVtYmVyLiBncnViX3N0cnRvdWwoKSBj
YW4gZmFpbAo+IAo+IHMvQWRkaW5nL0FkZC8KPiBzL2Nhbi9tYXkvCj4gCj4+IGluIHNldmVyYWwg
c2NlbmFyaW9zIGxpa2UgaW52YWxpZCBpbnB1dCwgb3ZlcmZsb3csIGV0YyB3aWxsIHJlc3VsdCBp
bgo+IAo+IHMvZXRjL2V0Yy4vCj4gCj4+IGFuIGludmFsaWQgcGFydGl0aW9uIG51bWJlciB3aGlj
aCBjb3VsZCBsZWFkIHRvIGFuIHVuZGVmaW5lZCBiZWhhdmlvci4KPiAKPiBzL3dpbGwgcmVzdWx0
IGluIGFuIGludmFsaWQgcGFydGl0aW9uIG51bWJlciB3aGljaCBjb3VsZCBsZWFkIHRvIGFuCj4g
dW5kZWZpbmVkIGJlaGF2aW9yLgo+ICAvTGFjayBvZiBwcm9wZXIgY2hlY2sgbWF5IGxlYWQgdG8g
dW5leHBlY3RlZCBmYWlsdXJlcyBpbiB0aGUgY29kZSAKPiBmdXJ0aGVyLi8KPiAKCkhpIERhbmll
bCwKVGhhbmsgeW91IGZvciB0aGUgcmV2aWV3IQoKSSdsbCBjaGFuZ2UgdGhlc2UgYXMgc3VnZ2Vz
dGVkLgoKPj4gU2lnbmVkLW9mZi1ieTogQXZuaXNoIENob3VoYW4gPGF2bmlzaEBsaW51eC5pYm0u
Y29tPgo+PiAtLS0KPj4gIGdydWItY29yZS9rZXJuL2llZWUxMjc1L29wZW5mdy5jIHwgMTcgKysr
KysrKysrKysrKysrLS0KPj4gIDEgZmlsZSBjaGFuZ2VkLCAxNSBpbnNlcnRpb25zKCspLCAyIGRl
bGV0aW9ucygtKQo+PiAKPj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL2llZWUxMjc1L29w
ZW5mdy5jIAo+PiBiL2dydWItY29yZS9rZXJuL2llZWUxMjc1L29wZW5mdy5jCj4+IGluZGV4IDNi
NDkyZGQuLmY4YWU1MTUgMTAwNjQ0Cj4+IC0tLSBhL2dydWItY29yZS9rZXJuL2llZWUxMjc1L29w
ZW5mdy5jCj4+ICsrKyBiL2dydWItY29yZS9rZXJuL2llZWUxMjc1L29wZW5mdy5jCj4+IEBAIC01
MTIsNyArNTEyLDIwIEBAIGdydWJfaWVlZTEyNzVfZW5jb2RlX2Rldm5hbWUgKGNvbnN0IGNoYXIg
KnBhdGgpCj4+ICAgICAgfQo+PiAgICBpZiAocGFydGl0aW9uICYmIHBhcnRpdGlvblswXSkKPj4g
ICAgICB7Cj4+IC0gICAgICB1bnNpZ25lZCBpbnQgcGFydG5vID0gZ3J1Yl9zdHJ0b3VsIChwYXJ0
aXRpb24sIDAsIDApOwo+PiArICAgICAgY2hhciAqZW5kcHRyOwo+PiArCj4+ICsgICAgICB1bnNp
Z25lZCBsb25nIHBhcnRubyA9IGdydWJfc3RydG91bCAocGFydGl0aW9uLCAmZW5kcHRyLCAwKTsK
Pj4gKyAgICAgIGdydWJfZXJybm8gPSBHUlVCX0VSUl9OT05FOwo+IAo+IEkgd291bGQgZG8gdGhp
cwo+IAo+ICAgdW5zaWduZWQgbG9uZyBwYXJ0bm87Cj4gICBjaGFyICplbmRwdHI7Cj4gCj4gICBw
YXJ0bm8gPSBncnViX3N0cnRvdWwgKHBhcnRpdGlvbiwgJmVuZHB0ciwgMCk7Cj4gICBncnViX2Vy
cm5vID0gR1JVQl9FUlJfTk9ORTsKClN1cmUuIEknbGwgY2hhbmdlIGxpa2UgdGhpcy4KCj4gCj4+
ICsgICAgICBpZiAoKmVuZHB0ciAhPSAnXDAnIHx8IHBhcnRubyA+IDY1NTM1IHx8Cj4+ICsgICAg
ICAgICAgKHBhcnRubyA9PSAwICYmICEgZ3J1Yl9pZWVlMTI3NV90ZXN0X2ZsYWcgCj4+IChHUlVC
X0lFRUUxMjc1X0ZMQUdfMF9CQVNFRF9QQVJUSVRJT05TKSkpCj4+ICsgICAgICAgIHsKPj4gKyAg
ICAgICAgICBncnViX2ZyZWUgKHBhcnRpdGlvbik7Cj4+ICsgICAgICAgICAgZ3J1Yl9mcmVlIChk
ZXZpY2UpOwo+PiArICAgICAgICAgIGdydWJfZnJlZSAoZW5jb2RpbmcpOwo+PiArICAgICAgICAg
IGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9BUkdVTUVOVCwgTl8oImludmFsaWQgcGFydGl0aW9u
IAo+PiBudW1iZXIiKSk7Cj4+ICsgICAgICAgICAgcmV0dXJuIE5VTEw7Cj4+ICsgICAgICAgIH0K
Pj4gCj4+ICAgICAgICAqb3B0cisrID0gJywnOwo+PiAKPj4gQEAgLTUyMCw3ICs1MzMsNyBAQCBn
cnViX2llZWUxMjc1X2VuY29kZV9kZXZuYW1lIChjb25zdCBjaGFyICpwYXRoKQo+PiAgCS8qIEdS
VUIgcGFydGl0aW9uIDEgaXMgT0YgcGFydGl0aW9uIDAuICAqLwo+PiAgCXBhcnRubysrOwo+PiAK
Pj4gLSAgICAgIGdydWJfc25wcmludGYgKG9wdHIsIHNpemVvZiAoIlhYWFhYWFhYWFhYWCIpLCAi
JWQiLCBwYXJ0bm8pOwo+PiArICAgICAgZ3J1Yl9zbnByaW50ZiAob3B0ciwgc2l6ZW9mICgiWFhY
WFhYWFhYWFhYIiksICIlbHUiLCBwYXJ0bm8pOwo+IAo+IFdoeSBpcyB0aGlzIGNoYW5nZSBwYXJ0
IG9mIHRoZSBwYXRjaD8gRXZlbiBpZiBpdCBpcyB2YWxpZCBpdCBpcyAKPiBsb2dpY2FsbHkKPiBk
aWZmZXJlbnQgdGhpbmcuIEFuZCBJIHdvdWxkIHVzZSAiJXp1IiBpbnN0ZWFkLi4uCgpUaGlzIHdl
IG5lZWQgZHVlIHRvIGNoYW5nZSBmcm9tICJ1bnNpZ25lZCBpbnQgcGFydG5vIiB0byAidW5zaWdu
ZWQgbG9uZyAKcGFydG5vIi4gSW4gcHJlc2VudCBjb2RlLCBwYXJ0bm8gaXMgdW5zaWduZWQgaW50
LCBhbmQgd2Ugd2VyZSB1c2luZyB0aGUgCnNhbWUgKHRob3VnaCBpbiB0aGUgcHJlc2VudCBjb2Rl
LCBpdCBpcyB3cm9uZy4gSXQgbXVzdCBiZSAnJXUnIGluc3RlYWQgCm9mICclZCcgYW55d2F5KS4g
UmVhc29uIHdlIGRpZG4ndCBjaGFuZ2UgdGhpcyBpbiBlYXJsaWVyIHBhdGNoIHZlcnNpb25zLgoK
V2UnbGwgY2hhbmdlIGl0IHRvIHp1IGFzIHN1Z2dlc3RlZCEKClJlZ2FyZHMsCkF2bmlzaCBDaG91
aGFuCgo+IAo+IERhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
