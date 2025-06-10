Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7A398C61DB2
	for <grub-devel@archiver.kernel.org>; Tue, 10 Jun 2025 19:04:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uP4GZ-0002FJ-Ds; Tue, 10 Jun 2025 15:04:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1uP4GX-0002F4-Em
 for grub-devel@gnu.org; Tue, 10 Jun 2025 15:04:09 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1uP4GV-0000oW-H3
 for grub-devel@gnu.org; Tue, 10 Jun 2025 15:04:09 -0400
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 55ACSvn6032598;
 Tue, 10 Jun 2025 19:04:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=3oYY1T
 ikUPGDvA13lJSI0drAzxKVbo/San1sXtYnjZY=; b=rS5PZpajMG8JFR5BNrqYpO
 A3y844PRE4MfIK233flAdW5BA9PqZWeDiyVrIEPgKLyIwBT/s29E7HFYny3N3LuE
 SQA8XAgZVXqtEjrTiV91D8TUFI5LAyYqx3UVoX7ahq9gMwesgqIZ3Oth+e15vUx7
 ytJ0TVdzvvSMQ9wopUpKxupjkIEaBSGLBud+GClakGyFwjeQRtJODRZXgChcxenX
 YdOyfZlR6hQ1VV0S0dScNXMDcqtRf1LD+GHiiHemS2Z2dvLYNlHDYR3U9OfGlXPD
 /sLpTKs0kcBvwdWR5flvJFuFuRCGgskNKsX+hkIGYM+uiT68w1NdV3gGvxs8oClQ
 ==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4769wymxcq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 10 Jun 2025 19:04:05 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 55AHcnZf003367;
 Tue, 10 Jun 2025 19:04:04 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4751ykkreu-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 10 Jun 2025 19:04:04 +0000
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com
 [10.241.53.100])
 by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 55AJ43mB49086758
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 10 Jun 2025 19:04:04 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id B924058059;
 Tue, 10 Jun 2025 19:04:03 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 6774258062;
 Tue, 10 Jun 2025 19:04:03 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 10 Jun 2025 19:04:03 +0000 (GMT)
Message-ID: <c59af49e-e7b0-4814-8db9-659cd8f1a8b9@linux.ibm.com>
Date: Tue, 10 Jun 2025 15:04:02 -0400
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] tpm2_key_protector: Dump the PCR bank for key
 unsealing
To: Gary Lin <glin@suse.com>, The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, mchang@suse.com,
 patrick.colp@oracle.com
References: <20250609074620.10129-1-glin@suse.com>
 <20250609074620.10129-3-glin@suse.com>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20250609074620.10129-3-glin@suse.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: qX9HsR7gxTMFyc-tQwMHgO8eTASQz7eF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNjEwMDE1MyBTYWx0ZWRfX9LnwlobqadM7
 b8JGZQmj5hfwc7oFIlx/EhtyPrOp61fe+qB/grF2M+Qx+zZtoddNe9FygHORWXMOFm7V9mZys3k
 nb9I+G74C67Do4KOj1XbA9xEwsvR6cfSTb4N9u994dtvl+bPbxTiAT0HN+4++29BHN/Z19gw+xx
 YVuiYv+UQ0T8A2Z4Hb6wEproru524tKg2gIAHSalwZO4jSDddzXmWK89Iz0p+v7Nd/7ISmzW6QA
 fls7zfvqg1eR3tTkTnvFcDPsjR+qKkhoIKOu1+1YJk75B1773Hu+XCT3YzSRDIsRnKpNpibqufD
 kl10l65ilhCusNx4VcPWI7QhhF9uET8Sl86wYVT0ZlfsY1menUBNUS7xDckhL2HJH50tTF90fih
 LVHNlnKEOf/cIvpYixNh3wYyuZv4pftD4QZy4lzvOqKRPNh3vOIwSNcmqQFMBmxFMgNEKtZl
X-Authority-Analysis: v=2.4 cv=YKGfyQGx c=1 sm=1 tr=0 ts=684881a5 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=6IFa9wvqVegA:10 a=iox4zFpeAAAA:8 a=VnNF1IyMAAAA:8
 a=drV18caRLfL8pqNf3xgA:9 a=QEXdDO2ut3YA:10
 a=WzC6qhA0u3u7Ye7llzcV:22
X-Proofpoint-GUID: qX9HsR7gxTMFyc-tQwMHgO8eTASQz7eF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-06-10_09,2025-06-10_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 priorityscore=1501 phishscore=0 mlxscore=0
 lowpriorityscore=0 impostorscore=0 adultscore=0 mlxlogscore=999
 suspectscore=0 classifier=spam authscore=0 authtc=n/a authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2505280000
 definitions=main-2506100153
Received-SPF: pass client-ip=148.163.156.1; envelope-from=stefanb@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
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

CgpPbiA2LzkvMjUgMzo0NiBBTSwgR2FyeSBMaW4gd3JvdGU6Cj4gVFBNIDIuMCBLZXkgRmlsZSBm
b3JtYXQgc3RvcmVzIHRoZSBQQ1Igc2VsZWN0aW9uIGluIHRoZSBwYXJhbWV0ZXJzCj4gZm9yICdU
UE0yX1BvbGljeVBDUicgYW5kIGl0IGFscmVhZHkgY29udGFpbnMgdGhlIHNlbGVjdGVkIFBDUiBi
YW5rLgo+IEN1cnJlbnRseSwgInRwbTJfa2V5X3Byb3RlY3RvciIgZHVtcGVkIHRoZSBQQ1IgYmFu
ayBzcGVjaWZpZWQgYnkgdGhlCj4gJy0tYmFuaycgb3B0aW9uLCBhbmQgaXQgbWF5IG5vdCBiZSB0
aGUgUENSIGJhbmsgZm9yIGtleSB1bnNlYWxpbmcuCj4gCj4gVG8gZHVtcCB0aGUgcmVhbCBQQ1Ig
YmFuayBmb3Iga2V5IHVuc2VhbGluZywgdGhpcyBjb21taXQgcmVjb3JkcyB0aGUgUENSCj4gYmFu
ayB1c2VkIGJ5ICdUUE0yX1BvbGljeVBDUicgYW5kIGR1bXBzIFBDUiB2YWx1ZXMgZnJvbSB0aGF0
IGJhbmsgd2hlbgo+IG5lY2Vzc2FyeS4KPiAKPiBTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xp
bkBzdXNlLmNvbT4KPiAtLS0KPiAgIGdydWItY29yZS9jb21tYW5kcy90cG0yX2tleV9wcm90ZWN0
b3IvbW9kdWxlLmMgfCAxMSArKysrKysrKystLQo+ICAgMSBmaWxlIGNoYW5nZWQsIDkgaW5zZXJ0
aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKPiAKPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1h
bmRzL3RwbTJfa2V5X3Byb3RlY3Rvci9tb2R1bGUuYyBiL2dydWItY29yZS9jb21tYW5kcy90cG0y
X2tleV9wcm90ZWN0b3IvbW9kdWxlLmMKPiBpbmRleCA4NTdmMzc1M2YuLjAwNDNkOGJkNyAxMDA2
NDQKPiAtLS0gYS9ncnViLWNvcmUvY29tbWFuZHMvdHBtMl9rZXlfcHJvdGVjdG9yL21vZHVsZS5j
Cj4gKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL3RwbTJfa2V5X3Byb3RlY3Rvci9tb2R1bGUuYwo+
IEBAIC0xNjIsNiArMTYyLDggQEAgc3RhdGljIHRwbTJfcHJvdGVjdG9yX2NvbnRleHRfdCB0cG0y
X3Byb3RlY3Rvcl9jdHggPSB7MH07Cj4gICAKPiAgIHN0YXRpYyBncnViX2NvbW1hbmRfdCB0cG0y
X2R1bXBfcGNyX2NtZDsKPiAgIAo+ICtzdGF0aWMgVFBNX0FMR19JRF90IHRwbTJfZHVtcF9iYW5r
Owo+ICsKPiAgIHN0YXRpYyBncnViX2Vycl90Cj4gICB0cG0yX3Byb3RlY3Rvcl9zcmtfcmVhZF9m
aWxlIChjb25zdCBjaGFyICpmaWxlcGF0aCwgdm9pZCAqKmJ1ZmZlciwgZ3J1Yl9zaXplX3QgKmJ1
ZmZlcl9zaXplKQo+ICAgewo+IEBAIC02NTQsNiArNjU2LDkgQEAgdHBtMl9wcm90ZWN0b3JfcG9s
aWN5cGNyIChUUE1JX1NIX0FVVEhfU0VTU0lPTl90IHNlc3Npb24sIHN0cnVjdCBncnViX3RwbTJf
YnVmZmUKPiAgICAgaWYgKGNtZF9idWYtPmVycm9yICE9IDApCj4gICAgICAgcmV0dXJuIGdydWJf
ZXJyb3IgKEdSVUJfRVJSX0JBRF9BUkdVTUVOVCwgImZhaWxlZCB0byB1bm1hcnNoYWwgY29tbWFu
ZFBvbGljeSBmb3IgVFBNMl9Qb2xpY3lQQ1IiKTsKPiAgIAo+ICsgIC8qIFJlY29yZCB0aGUgY2hv
c2VuIFBDUiBiYW5rICovCj4gKyAgdHBtMl9kdW1wX2JhbmsgPSBwY3Jfc2VsLnBjclNlbGVjdGlv
bnNbMF0uaGFzaDsKPiArCj4gICAgIHJjID0gZ3J1Yl90cG0yX3BvbGljeXBjciAoc2Vzc2lvbiwg
TlVMTCwgJnBjcl9kaWdlc3QsICZwY3Jfc2VsLCBOVUxMKTsKPiAgICAgaWYgKHJjICE9IFRQTV9S
Q19TVUNDRVNTKQo+ICAgICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfREVWSUNF
LCAiZmFpbGVkIHRvIHN1Ym1pdCBQQ1IgcG9saWN5IChUUE0yX1BvbGljeVBDUjogMHgleCkiLCBy
Yyk7Cj4gQEAgLTEwOTEsNyArMTA5Niw3IEBAIHRwbTJfcHJvdGVjdG9yX2tleV9mcm9tX2J1ZmZl
ciAoY29uc3QgdHBtMl9wcm90ZWN0b3JfY29udGV4dF90ICpjdHgsCj4gICAgIGlmIChkdW1wX3Bj
ciA9PSB0cnVlKQo+ICAgICAgIHsKPiAgICAgICAgIGdydWJfcHJpbnRmICgiUENSIE1pc21hdGNo
ISBDaGVjayBmaXJtd2FyZSBhbmQgYm9vdGxvYWRlciBiZWZvcmUgdHlwaW5nIHBhc3NwaHJhc2Uh
XG4iKTsKPiAtICAgICAgdHBtMl9wcm90ZWN0b3JfZHVtcF9wY3IgKGN0eC0+YmFuayk7Cj4gKyAg
ICAgIHRwbTJfcHJvdGVjdG9yX2R1bXBfcGNyICh0cG0yX2R1bXBfYmFuayk7Cj4gICAgICAgfQo+
ICAgCj4gICAgZXhpdDI6Cj4gQEAgLTExNTEsNyArMTE1Niw3IEBAIHRwbTJfcHJvdGVjdG9yX2xv
YWRfcGVyc2lzdGVudCAoY29uc3QgdHBtMl9wcm90ZWN0b3JfY29udGV4dF90ICpjdHgsIFRQTV9I
QU5ETEVfCj4gICAgIGlmIChkdW1wX3BjciA9PSB0cnVlKQo+ICAgICAgIHsKPiAgICAgICAgIGdy
dWJfcHJpbnRmICgiUENSIE1pc21hdGNoISBDaGVjayBmaXJtd2FyZSBhbmQgYm9vdGxvYWRlciBi
ZWZvcmUgdHlwaW5nIHBhc3NwaHJhc2UhXG4iKTsKPiAtICAgICAgdHBtMl9wcm90ZWN0b3JfZHVt
cF9wY3IgKGN0eC0+YmFuayk7Cj4gKyAgICAgIHRwbTJfcHJvdGVjdG9yX2R1bXBfcGNyICh0cG0y
X2R1bXBfYmFuayk7Cj4gICAgICAgfQo+ICAgCj4gICAgZXhpdDoKPiBAQCAtMTI3Myw2ICsxMjc4
LDggQEAgdHBtMl9wcm90ZWN0b3JfY2hlY2tfYXJncyAodHBtMl9wcm90ZWN0b3JfY29udGV4dF90
ICpjdHgpCj4gICAgIGlmIChjdHgtPmJhbmsgPT0gVFBNX0FMR19FUlJPUikKPiAgICAgICBjdHgt
PmJhbmsgPSBUUE1fQUxHX1NIQTI1NjsKPiAgIAo+ICsgIHRwbTJfZHVtcF9iYW5rID0gY3R4LT5i
YW5rOwo+ICsKPiAgICAgaWYgKGN0eC0+cGNyX2NvdW50ID09IDApCj4gICAgICAgewo+ICAgICAg
ICAgY3R4LT5wY3JzWzBdID0gNzsKClJldmlld2VkLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5i
QGxpbnV4LmlibS5jb20+CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
