Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D8DC0E77197
	for <grub-devel@archiver.kernel.org>; Thu,  9 Jan 2025 18:04:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tVwt0-0002r3-M3; Thu, 09 Jan 2025 13:04:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tVwsz-0002qs-A1
 for grub-devel@gnu.org; Thu, 09 Jan 2025 13:04:01 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tVwsx-0007cy-DC
 for grub-devel@gnu.org; Thu, 09 Jan 2025 13:04:01 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 509ElPI4005236;
 Thu, 9 Jan 2025 18:03:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=rL5lxo
 bZVT5AuG4NLl55vgLZusKI49Gabe9ZRKhX8o8=; b=BYdfXXmo+dUelkv3EJzTwA
 BZgCqe1X9hjQ2c+CUEurUsVItwU41vh4BUUd2acr0vAnpgutxk39MDYC3Pg5lq+L
 2RGFTgt7HFV/N2VoE/65awn8fGKjNxwJEYEpFn4hsFgjbGgfntd79MLtRq062iPZ
 2Lt8I6dcfZhq3nc/LPa/dspMHastLymSo3YO+LafLYuqCdAzYp92jz/JE7EY1Mkx
 WW/Jfodo2eno0GDvHO7EzW/9eZMFDu29A1ttonHKDCna5Rk7O/IuBlH5M8KHyyxi
 1Wk/0cqkyysU8DN8h2DtdH0FPAbV9J8uiWzzTyUjxqw36J0274sAycouF+Frf7Rg
 ==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4426xcbm8h-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 09 Jan 2025 18:03:57 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 509GmRVs013571;
 Thu, 9 Jan 2025 18:03:56 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 43ygap6bbu-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 09 Jan 2025 18:03:56 +0000
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com
 [10.39.53.230])
 by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 509I3tJj29360846
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 9 Jan 2025 18:03:55 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id AFFD55805D;
 Thu,  9 Jan 2025 18:03:55 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 26AAE5805A;
 Thu,  9 Jan 2025 18:03:55 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Thu,  9 Jan 2025 18:03:55 +0000 (GMT)
Message-ID: <23410230-a05c-4a48-b0d9-bfa079384df3@linux.ibm.com>
Date: Thu, 9 Jan 2025 13:03:54 -0500
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 07/10] tpm2_key_protector: Support NV index handles
To: Gary Lin <glin@suse.com>, The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, mchang@suse.com,
 patrick.colp@oracle.com, jejb@linux.ibm.com
References: <20250109035835.22002-1-glin@suse.com>
 <20250109035835.22002-8-glin@suse.com>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20250109035835.22002-8-glin@suse.com>
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: wP0dCNlSFv99Jhgpd7L7KTpAiPrs2PVw
X-Proofpoint-ORIG-GUID: wP0dCNlSFv99Jhgpd7L7KTpAiPrs2PVw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-15_01,2024-10-11_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015
 priorityscore=1501 phishscore=0 suspectscore=0 adultscore=0
 impostorscore=0 mlxscore=0 malwarescore=0 spamscore=0 bulkscore=0
 mlxlogscore=999 lowpriorityscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.19.0-2411120000 definitions=main-2501090142
Received-SPF: pass client-ip=148.163.156.1; envelope-from=stefanb@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=-0.001, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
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

CgpPbiAxLzgvMjUgMTA6NTggUE0sIEdhcnkgTGluIHdyb3RlOgo+IFByZXZpb3VzbHksIE5WIGlu
ZGV4IG1vZGUgb25seSBzdXBwb3J0ZWQgcGVyc2lzdGVudCBoYW5kbGVzIHdoaWNoIGFyZQo+IG9u
bHkgZm9yIFRQTSBvYmplY3RzLgo+IAo+IE9uIHRoZSBvdGhlciBoYW5kLCB0aGUgIk5WIGluZGV4
IiBoYW5kbGUgYWxsb3dzIHRoZSB1c2VyLWRlZmluZWQgZGF0YSwKPiBzbyBpdCBjYW4gYmUgYW4g
YWx0ZXJuYXRpdmUgdG8gdGhlIGtleSBmaWxlIGFuZCBzdXBwb3J0IFRQTSAyLjAgS2V5Cj4gRmls
ZSBmb3JtYXQgaW1tZWRpYXRlbHkuCj4gCj4gVGhlIGZvbGxvd2luZyB0cG0yLXRvb2xzIGNvbW1h
bmRzIHN0b3JlIHRoZSBnaXZlbiBrZXkgZmlsZSwgc2VhbGVkLnRwbSwKPiBpbiBlaXRoZXIgVFBN
IDIuMCBLZXkgRmlsZSBmb3JtYXQgb3IgdGhlIHJhdyBmb3JtYXQgaW50byB0aGUgTlYgaW5kZXgK
PiBoYW5kbGUgMHgxMDAwMDAwLgo+IAo+ICAgICMgdHBtMl9udmRlZmluZSAtQyBvIFwKPiAgICAg
ICAgLWEgIm93bmVycmVhZHxvd25lcndyaXRlIiBcCj4gICAgICAgIC1zICQoc3RhdCAtYyAlcyBz
ZWFsZWQudHBtKSBcCj4gICAgICAgIDB4MTAwMDAwMAo+ICAgICMgdHBtMl9udndyaXRlIC1DIG8g
LWkgc2VhbGVkLnRwbSAweDEwMDAwMDAKPiAKPiBUbyB1bnNlYWwgdGhlIGtleSBpbiBHUlVCLCBh
ZGQgdGhlICd0cG0yX2tleV9wcm90ZWN0b3JfaW5pdCcgY29tbWFuZCB0bwo+IGdydWIuY2ZnOgo+
IAo+ICAgIHRwbTJfa2V5X3Byb3RlY3Rvcl9pbml0IC0tbW9kZT1udiAtLW52aW5kZXg9MHgxMDAw
MDAwCj4gICAgY3J5cHRvbW91bnQgLXUgPFVVSUQ+IC0tcHJvdGVjdG9yIHRwbTIKPiAKPiBUbyBy
ZW1vdmUgdGhlIE5WIGluZGV4IGhhbmRsZToKPiAKPiAgICAjIHRwbTJfbnZ1bmRlZmluZSAtQyBv
IDB4MTAwMDAwMAo+IAo+IFNpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgo+
IC0tLQo+ICAgLi4uL2NvbW1hbmRzL3RwbTJfa2V5X3Byb3RlY3Rvci9tb2R1bGUuYyAgICAgIHwg
NzAgKysrKysrKysrKysrKysrKy0tLQo+ICAgMSBmaWxlIGNoYW5nZWQsIDYwIGluc2VydGlvbnMo
KyksIDEwIGRlbGV0aW9ucygtKQo+IAo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvY29tbWFuZHMv
dHBtMl9rZXlfcHJvdGVjdG9yL21vZHVsZS5jIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL3RwbTJfa2V5
X3Byb3RlY3Rvci9tb2R1bGUuYwo+IGluZGV4IDhlYzE0MzU0Mi4uNTZiNDQwMTJjIDEwMDY0NAo+
IC0tLSBhL2dydWItY29yZS9jb21tYW5kcy90cG0yX2tleV9wcm90ZWN0b3IvbW9kdWxlLmMKPiAr
KysgYi9ncnViLWNvcmUvY29tbWFuZHMvdHBtMl9rZXlfcHJvdGVjdG9yL21vZHVsZS5jCj4gQEAg
LTExMzMsMTAgKzExMzMsOSBAQCB0cG0yX3Byb3RlY3Rvcl9zcmtfcmVjb3ZlciAoY29uc3QgdHBt
Ml9wcm90ZWN0b3JfY29udGV4dF90ICpjdHgsCj4gICB9Cj4gICAKPiAgIHN0YXRpYyBncnViX2Vy
cl90Cj4gLXRwbTJfcHJvdGVjdG9yX252X3JlY292ZXIgKGNvbnN0IHRwbTJfcHJvdGVjdG9yX2Nv
bnRleHRfdCAqY3R4LAo+IC0JCQkgICBncnViX3VpbnQ4X3QgKiprZXksIGdydWJfc2l6ZV90ICpr
ZXlfc2l6ZSkKPiArdHBtMl9wcm90ZWN0b3JfdW5zZWFsX3BlcnNpc3RlbnQgKGNvbnN0IHRwbTJf
cHJvdGVjdG9yX2NvbnRleHRfdCAqY3R4LCBUUE1fSEFORExFX3Qgc2VhbGVkX2hhbmRsZSwKPiAr
CQkJCSAgZ3J1Yl91aW50OF90ICoqa2V5LCBncnViX3NpemVfdCAqa2V5X3NpemUpCj4gICB7Cj4g
LSAgVFBNX0hBTkRMRV90IHNlYWxlZF9oYW5kbGUgPSBjdHgtPm52Owo+ICAgICB0cG0ya2V5X3Bv
bGljeV90IHBvbGljeV9zZXEgPSBOVUxMOwo+ICAgICBib29sIGR1bXBfcGNyID0gZmFsc2U7Cj4g
ICAgIGdydWJfZXJyX3QgZXJyOwo+IEBAIC0xMTYzLDYgKzExNjIsNTEgQEAgdHBtMl9wcm90ZWN0
b3JfbnZfcmVjb3ZlciAoY29uc3QgdHBtMl9wcm90ZWN0b3JfY29udGV4dF90ICpjdHgsCj4gICAg
IHJldHVybiBlcnI7Cj4gICB9Cj4gICAKPiArc3RhdGljIGdydWJfZXJyX3QKPiArdHBtMl9wcm90
ZWN0b3JfdW5zZWFsX252aW5kZXggKGNvbnN0IHRwbTJfcHJvdGVjdG9yX2NvbnRleHRfdCAqY3R4
LCBUUE1fSEFORExFX3QgbnZpbmRleCwKCkkgZG91YnQgeW91IGFyZSB1bnNlYWxpbmcgYW4gbnZp
bmRleC4gWW91IHNlZW0gdG8gYmUgcmVhZGluZyBhIGtleSBmcm9tIAp0aGUgbnZpbmRleCBhbmQg
dGhlbiB0aGUga2V5IHdpbGwgYmUgbG9hZGVkIGludG8gdGhlIFRQTSBhbmQgZmFpbCBpZiB0aGUg
ClBDUnMgZG8gbm90IG1hdGNoLCByaWdodD8KCi0+IHNob3VsZCB0aGlzIG5vdCByYXRoZXIgYmUg
J3RwbTJfcHJvdGVjdG9yX2tleV9mcm9tX252aW5kZXgnPwoKPiArCQkJICAgICAgIGdydWJfdWlu
dDhfdCAqKmtleSwgZ3J1Yl9zaXplX3QgKmtleV9zaXplKQo+ICt7Cj4gKyAgVFBNU19BVVRIX0NP
TU1BTkRfdCBhdXRoQ21kID0gezB9Owo+ICsgIFRQTTJCX05WX1BVQkxJQ190IG52X3B1YmxpYzsK
PiArICBUUE0yQl9OQU1FX3QgbnZfbmFtZTsKPiArICBncnViX3VpbnQxNl90IGRhdGFfc2l6ZTsK
PiArICBUUE0yQl9NQVhfTlZfQlVGRkVSX3QgZGF0YTsKPiArICBUUE1fUkNfdCByYzsKPiArCj4g
KyAgLyogR2V0IHRoZSBkYXRhIHNpemUgaW4gdGhlIE5WIGluZGV4IGhhbmRsZSAqLwo+ICsgIHJj
ID0gZ3J1Yl90cG0yX252X3JlYWRwdWJsaWMgKG52aW5kZXgsIE5VTEwsICZudl9wdWJsaWMsICZu
dl9uYW1lKTsKPiArICBpZiAocmMgIT0gVFBNX1JDX1NVQ0NFU1MpCj4gKyAgICByZXR1cm4gZ3J1
Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0FSR1VNRU5ULCAiZmFpbGVkIHRvIHJldHJpZXZlIGluZm8g
ZnJvbSAweCV4IChUUE0yX05WX1JlYWRQdWJsaWM6IDB4JXgpIiwgbnZpbmRleCwgcmMpOwo+ICsK
PiArICBkYXRhX3NpemUgPSBudl9wdWJsaWMubnZQdWJsaWMuZGF0YVNpemU7Cj4gKyAgaWYgKGRh
dGFfc2l6ZSA+IFRQTV9NQVhfTlZfQlVGRkVSX1NJWkUpCj4gKyAgICByZXR1cm4gZ3J1Yl9lcnJv
ciAoR1JVQl9FUlJfQkFEX0FSR1VNRU5ULCAiaW5zdWZmaWNpZW50IGRhdGEgYnVmZmVyIik7Cj4g
Kwo+ICsgIC8qIFJlYWQgdGhlIGRhdGEgZnJvbSB0aGUgTlYgaW5kZXggaGFuZGxlICovCj4gKyAg
YXV0aENtZC5zZXNzaW9uSGFuZGxlID0gVFBNX1JTX1BXOwo+ICsgIHJjID0gZ3J1Yl90cG0yX252
X3JlYWQgKFRQTV9SSF9PV05FUiwgbnZpbmRleCwgJmF1dGhDbWQsIGRhdGFfc2l6ZSwgMCwgJmRh
dGEpOwo+ICsgIGlmIChyYyAhPSBUUE1fUkNfU1VDQ0VTUykKPiArICAgIHJldHVybiBncnViX2Vy
cm9yIChHUlVCX0VSUl9CQURfQVJHVU1FTlQsICJmYWlsZWQgdG8gcmVhZCBkYXRhIGZyb20gMHgl
eCAoVFBNMl9OVl9SZWFkOiAweCV4KSIsIG52aW5kZXgsIHJjKTsKPiArCj4gKyAgcmV0dXJuIHRw
bTJfcHJvdGVjdG9yX3Vuc2VhbF9idWZmZXIgKGN0eCwgZGF0YS5idWZmZXIsIGRhdGFfc2l6ZSwg
a2V5LCBrZXlfc2l6ZSk7Cgp0cG0yX3Byb3RlY3Rvcl9rZXlfZnJvbV9idWZmZXIgKCkgID8KCj4g
K30KPiArCj4gK3N0YXRpYyBncnViX2Vycl90Cj4gK3RwbTJfcHJvdGVjdG9yX252X3JlY292ZXIg
KGNvbnN0IHRwbTJfcHJvdGVjdG9yX2NvbnRleHRfdCAqY3R4LAo+ICsJCQkgICBncnViX3VpbnQ4
X3QgKiprZXksIGdydWJfc2l6ZV90ICprZXlfc2l6ZSkKPiArewo+ICsgIGdydWJfZXJyX3QgZXJy
Owo+ICsKPiArICBpZiAoVFBNX0hUX0lTX1BFUlNJU1RFTlQgKGN0eC0+bnYpID09IHRydWUpCj4g
KyAgICBlcnIgPSB0cG0yX3Byb3RlY3Rvcl91bnNlYWxfcGVyc2lzdGVudCAoY3R4LCBjdHgtPm52
LCBrZXksIGtleV9zaXplKTsKCnRwbTJfcHJvdGVjdG9yX2xvYWRfcGVyc2lzdGVudCAoKSA/Cgo+
ICsgIGVsc2UgaWYgKFRQTV9IVF9JU19OVklOREVYIChjdHgtPm52KSA9PSB0cnVlKQo+ICsgICAg
ZXJyID0gdHBtMl9wcm90ZWN0b3JfdW5zZWFsX252aW5kZXggKGN0eCwgY3R4LT5udiwga2V5LCBr
ZXlfc2l6ZSk7Cj4gKyAgZWxzZQo+ICsgICAgZXJyID0gR1JVQl9FUlJfQkFEX0FSR1VNRU5UOwo+
ICsKPiArICByZXR1cm4gZXJyOwo+ICt9Cj4gKwo+ICAgc3RhdGljIGdydWJfZXJyX3QKPiAgIHRw
bTJfcHJvdGVjdG9yX3JlY292ZXIgKGNvbnN0IHRwbTJfcHJvdGVjdG9yX2NvbnRleHRfdCAqY3R4
LAo+ICAgCQkJZ3J1Yl91aW50OF90ICoqa2V5LCBncnViX3NpemVfdCAqa2V5X3NpemUpCj4gQEAg
LTEyMTUsMTQgKzEyNTksMTUgQEAgdHBtMl9wcm90ZWN0b3JfY2hlY2tfYXJncyAodHBtMl9wcm90
ZWN0b3JfY29udGV4dF90ICpjdHgpCj4gICAKPiAgICAgaWYgKGN0eC0+bW9kZSA9PSBUUE0yX1BS
T1RFQ1RPUl9NT0RFX05WICYmCj4gICAgICAgICAoY3R4LT50cG0ya2V5ICE9IE5VTEwgfHwgY3R4
LT5rZXlmaWxlICE9IE5VTEwpKQo+IC0gICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JB
RF9BUkdVTUVOVCwgTl8oImluIE5WIEluZGV4IG1vZGUsIGEga2V5ZmlsZSBjYW5ub3QgYmUgc3Bl
Y2lmaWVkIikpOwo+ICsgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9BUkdVTUVO
VCwgTl8oImEga2V5IGZpbGUgY2Fubm90IGJlIHNwZWNpZmllZCB3aGVuIHVzaW5nIE5WIGluZGV4
IG1vZGUiKSk7Cj4gICAKPiAtICBpZiAoY3R4LT5tb2RlID09IFRQTTJfUFJPVEVDVE9SX01PREVf
TlYgJiYgY3R4LT5zcmsgIT0gMCkKPiAtICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9C
QURfQVJHVU1FTlQsIE5fKCJpbiBOViBJbmRleCBtb2RlLCBhbiBTUksgY2Fubm90IGJlIHNwZWNp
ZmllZCIpKTsKPiArICBpZiAoY3R4LT5tb2RlID09IFRQTTJfUFJPVEVDVE9SX01PREVfTlYgJiYg
VFBNX0hUX0lTX1BFUlNJU1RFTlQgKGN0eC0+bnYpID09IHRydWUgJiYKPiArICAgICAgKGN0eC0+
c3JrICE9IDAgfHwgY3R4LT5zcmtfdHlwZS50eXBlICE9IFRQTV9BTEdfRVJST1IpKQo+ICsgICAg
cmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9BUkdVTUVOVCwgTl8oImFuIFNSSyBjYW5u
b3QgYmUgc3BlY2lmaWVkIHdoZW4gdXNpbmcgTlYgaW5kZXggbW9kZSB3aXRoIGEgcGVyc2lzdGVu
dCBoYW5kbGUiKSk7Cj4gICAKPiAgICAgaWYgKGN0eC0+bW9kZSA9PSBUUE0yX1BST1RFQ1RPUl9N
T0RFX05WICYmCj4gLSAgICAgIGN0eC0+c3JrX3R5cGUudHlwZSAhPSBUUE1fQUxHX0VSUk9SKQo+
IC0gICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9BUkdVTUVOVCwgTl8oImluIE5W
IEluZGV4IG1vZGUsIGFuIGFzeW1tZXRyaWMga2V5IHR5cGUgY2Fubm90IGJlIHNwZWNpZmllZCIp
KTsKPiArICAgICAgKFRQTV9IVF9JU19QRVJTSVNURU5UIChjdHgtPm52KSA9PSBmYWxzZSAmJiBU
UE1fSFRfSVNfTlZJTkRFWCAoY3R4LT5udikgPT0gZmFsc2UpKQo+ICsgICAgcmV0dXJuIGdydWJf
ZXJyb3IgKEdSVUJfRVJSX0JBRF9BUkdVTUVOVCwgTl8oImFuIE5WIGluZGV4IG11c3QgYmUgZWl0
aGVyIGEgcGVyc2lzdGVudCBoYW5kbGUgb3IgYW4gTlYgaW5kZXggaGFuZGxlIHdoZW4gdXNpbmcg
TlYgaW5kZXggbW9kZSIpKTsKPiAgIAo+ICAgICAvKiBEZWZhdWx0cyBhc3NpZ25tZW50ICovCj4g
ICAgIGlmIChjdHgtPmJhbmsgPT0gVFBNX0FMR19FUlJPUikKPiBAQCAtMTIzNCw4ICsxMjc5LDEz
IEBAIHRwbTJfcHJvdGVjdG9yX2NoZWNrX2FyZ3MgKHRwbTJfcHJvdGVjdG9yX2NvbnRleHRfdCAq
Y3R4KQo+ICAgICAgICAgY3R4LT5wY3JfY291bnQgPSAxOwo+ICAgICAgIH0KPiAgIAo+IC0gIGlm
IChjdHgtPm1vZGUgPT0gVFBNMl9QUk9URUNUT1JfTU9ERV9TUksgJiYKPiAtICAgICAgY3R4LT5z
cmtfdHlwZS50eXBlID09IFRQTV9BTEdfRVJST1IpCj4gKyAgLyoKPiArICAgKiBTZXQgRUNDX05J
U1RfUDI1NiBhcyB0aGUgZGVmYXVsdCBTUksgd2hlbiB1c2luZyBTUksgbW9kZSBvciBOViBtb2Rl
IHdpdGgKPiArICAgKiBhbiBOViBpbmRleCBoYW5kbGUKPiArICAgKi8KPiArICBpZiAoY3R4LT5z
cmtfdHlwZS50eXBlID09IFRQTV9BTEdfRVJST1IgJiYKPiArICAgICAgKGN0eC0+bW9kZSA9PSBU
UE0yX1BST1RFQ1RPUl9NT0RFX1NSSyB8fAo+ICsgICAgICAgKGN0eC0+bW9kZSA9PSBUUE0yX1BS
T1RFQ1RPUl9NT0RFX05WICYmIFRQTV9IVF9JU19OVklOREVYIChjdHgtPm52KSA9PSB0cnVlKSkp
Cj4gICAgICAgewo+ICAgICAgICAgY3R4LT5zcmtfdHlwZS50eXBlID0gVFBNX0FMR19FQ0M7Cj4g
ICAgICAgICBjdHgtPnNya190eXBlLmRldGFpbC5lY2NfY3VydmUgPSBUUE1fRUNDX05JU1RfUDI1
NjsKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnVi
LWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUu
b3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
