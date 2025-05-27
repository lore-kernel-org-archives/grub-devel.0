Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5F4B6C54F30
	for <grub-devel@archiver.kernel.org>; Tue, 27 May 2025 11:01:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uJs2h-0007td-5z; Tue, 27 May 2025 07:00:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1uJs2c-0007tA-O3; Tue, 27 May 2025 07:00:19 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1uJs2W-00051t-P5; Tue, 27 May 2025 07:00:18 -0400
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 54R6fcWT021538;
 Tue, 27 May 2025 11:00:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=Vg5itt
 GTRRHx4TJ0HfY9CEVM7GOmiwFFbN8WVq+89cs=; b=qm9LpxU07sy/GXsUHFHoqi
 PXqBiONdjo7i+3cF3EdJytNZn5pbMfFXIacPI8j7BC5CoFksKPhp0b18jsCH4iQq
 wx5DXF9epSSVSE8FflG4LuWfIOjaOaCo8J1VXz/BZfWo5kkdA93A8Ov84og7jeoC
 w6sn5OZK6lUn1jfc7IMgK0615UEqOlK6mPqY5EayvKCH8c1nEO3pgLLmZ/apC6wp
 mHTZA6qFdh17ZtPzCUS4Y/wZG1lh85AHZcWyPY5ZtyqM0rbxviTY4Rdw1+robD65
 7Pve7aULOzSEqkjW9dJaBW+UrFHjkNZMxWxlB6y2ShwxE2JvPzBzDBhqrl/w4VFw
 ==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 46u5t0nsvj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 27 May 2025 11:00:08 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 54R9JfUQ007970;
 Tue, 27 May 2025 11:00:07 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 46uu531yqg-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 27 May 2025 11:00:07 +0000
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com
 [10.39.53.233])
 by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 54RB072466519308
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 27 May 2025 11:00:07 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 2783658056;
 Tue, 27 May 2025 11:00:07 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id B1E8C5803F;
 Tue, 27 May 2025 11:00:06 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 27 May 2025 11:00:06 +0000 (GMT)
MIME-Version: 1.0
Date: Tue, 27 May 2025 16:30:06 +0530
From: Avnish Chouhan <avnish@linux.ibm.com>
To: projects@jwo.cz
Cc: grub-devel-request@gnu.org, grub-devel@gnu.org
Subject: Re: [PATCH 2/3] Option to set title of submenus
In-Reply-To: <mailman.5394.1748289237.3672.grub-devel@gnu.org>
References: <mailman.5394.1748289237.3672.grub-devel@gnu.org>
Message-ID: <88a22fdaedaa4bd56ed4c51fe204600a@linux.ibm.com>
X-Sender: avnish@linux.ibm.com
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNTI3MDA4NiBTYWx0ZWRfXyjwekjMeMofM
 hPJQ+QCSoYyOQ7gltlZANZZXsyCgr+K+tsIjkmt4ezsEJnUj7AWoafuySljD4e7jr82NJPiD+i0
 3QsXb4gULVPl8Ze0U6+yearSykjYLJwmPNNABrvlC5rkcjYP4n9Oi+K6NpgLropdx0M+TCGMo3D
 DM64TevnuqNkvoYVAYYlTekDQxv59sFel3ckoqWAogW0vyYEew12NDpGAAj0eveTzVRTd2XaTpM
 YyZRT4wtMk/smnD634gFw3nE2+r6kwj1PtVBE/nHX0VPe2Pnc+SRamzIdtRu8wocwB3igWQIGqH
 j6t9pIYdJkVJwWg8N76j08v6Jv40564MEpsepH+IB+ifEzc+aFnRXxq3Vky+/jiRvVmCcneWtmr
 kiiptNx28IXTKk2DuZs3z87TldZgi3NK6VnZiNt/YMnC6UwMaKKYP6ltCN9/QQmq9p8A1xQF
X-Authority-Analysis: v=2.4 cv=INACChvG c=1 sm=1 tr=0 ts=68359b38 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=dt9VzEwgFbYA:10 a=mDV3o1hIAAAA:8 a=D1Vf7fYSobVZBBfSw5cA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: pR0DCigFxbkDzHbyxe4EkuqJD17UOGgx
X-Proofpoint-GUID: pR0DCigFxbkDzHbyxe4EkuqJD17UOGgx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-05-27_05,2025-05-26_02,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0
 clxscore=1011 phishscore=0 mlxscore=0 malwarescore=0 impostorscore=0
 suspectscore=0 adultscore=0 mlxlogscore=994 priorityscore=1501
 lowpriorityscore=0 classifier=spam authscore=0 authtc=n/a authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2505160000
 definitions=main-2505270086
Received-SPF: pass client-ip=148.163.156.1; envelope-from=avnish@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

PiBNZXNzYWdlOiAyCj4gRGF0ZTogTW9uLCAyNiBNYXkgMjAyNSAyMDoxODoyNiArMDIwMAo+IEZy
b206IEppxZnDrSBXb2xrZXIgPHByb2plY3RzQGp3by5jej4KPiBUbzogZ3J1Yi1kZXZlbEBnbnUu
b3JnCj4gQ2M6IEppxZnDrSAnYmluZGlmZicgV29sa2VyIDxwcm9qZWN0c0Bqd28uY3o+Cj4gU3Vi
amVjdDogW1BBVENIIDIvM10gT3B0aW9uIHRvIHNldCB0aXRsZSBvZiBzdWJtZW51cwo+IE1lc3Nh
Z2UtSUQ6IDw4N2N5YnZkeW1sLmZzZkBnbmF0Lm1haWwtaG9zdC1hZGRyZXNzLWlzLW5vdC1zZXQ+
Cj4gQ29udGVudC1UeXBlOiB0ZXh0L3BsYWluOyBjaGFyc2V0PXV0Zi04Cj4gCj4gLS0tCj4gIGdy
dWItY29yZS9jb21tYW5kcy9tZW51ZW50cnkuYyB8IDUwICsrKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysKPiAgMSBmaWxlIGNoYW5nZWQsIDUwIGluc2VydGlvbnMoKykKPiAKPiBkaWZm
IC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL21lbnVlbnRyeS5jIAo+IGIvZ3J1Yi1jb3JlL2Nv
bW1hbmRzL21lbnVlbnRyeS5jCj4gaW5kZXggNzIwZTZkOGVhLi5jNDBiMjdkOGIgMTAwNjQ0Cj4g
LS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL21lbnVlbnRyeS5jCj4gKysrIGIvZ3J1Yi1jb3JlL2Nv
bW1hbmRzL21lbnVlbnRyeS5jCj4gQEAgLTQzLDYgKzQzLDkgQEAgc3RhdGljIGNvbnN0IHN0cnVj
dCBncnViX2FyZ19vcHRpb24gb3B0aW9uc1tdID0KPiAgICAgICAgIGFueW9uZSBjYW4gYm9vdCBp
dC4gICovCj4gICAgICB7InVucmVzdHJpY3RlZCIsIDAsIDAsIE5fKCJUaGlzIGVudHJ5IGNhbiBi
ZSBib290ZWQgYnkgYW55IAo+IHVzZXIuIiksCj4gICAgICAgMCwgQVJHX1RZUEVfTk9ORX0sCj4g
KyAgICB7Im1lbnV0aXRsZSIsIDAsIDAsCj4gKyAgICAgTl8oIlVzZSBTVFJJTkcgYXMgbWVudSB0
aXRsZS4gV2hlbiBvbWl0dGVkLCB1c2UgdGhlIGVudHJ5IAo+IGxhYmVsLiIpLAo+ICsgICAgIE5f
KCJUSVRMRSIpLCBBUkdfVFlQRV9TVFJJTkd9LAo+ICAgICAgezAsIDAsIDAsIDAsIDAsIDB9Cj4g
ICAgfTsKPiAKPiBAQCAtMjUyLDEyICsyNTUsNDYgQEAgc2V0cGFyYW1zX3ByZWZpeCAoaW50IGFy
Z2MsIGNoYXIgKiphcmdzKQo+ICAgIHJldHVybiByZXN1bHQ7Cj4gIH0KPiAKPiArc3RhdGljIGNo
YXIgKgo+ICttZW51dGl0bGVfcHJlZml4IChjaGFyICpvbGRfcHJlZml4LCBjb25zdCBjaGFyICp0
aXRsZSkKPiArewo+ICsgIGNvbnN0IGNoYXIgKnQ7Cj4gKyAgY2hhciAqcDsKPiArICBjaGFyICpy
ZXN1bHQ7Cj4gKyAgZ3J1Yl9zaXplX3QgbGVuID0gMjI7Cj4gKyAgZ3J1Yl9zaXplX3Qgb2xkX2xl
biA9IGdydWJfc3RybGVuIChvbGRfcHJlZml4KTsKPiArCj4gKyAgLyogQ291bnQgcmVzdWx0aW5n
IHN0cmluZyBsZW5ndGguICovCj4gKyAgZm9yICh0ID0gdGl0bGU7ICp0OyB0KyspCj4gKyAgICB7
Cj4gKyAgICAgIGxlbiArPSAoKnQrKyA9PSAnXCcnID8gNCA6IDEpOwo+ICsgICAgfQo+ICsKPiAr
ICByZXN1bHQgPSBncnViX21hbGxvYyAob2xkX2xlbiArIGxlbiArIDIpOwo+ICsgIGlmICghIHJl
c3VsdCkKPiArICAgIHJldHVybiAwOwo+ICsKPiArICBwID0gcmVzdWx0Owo+ICsgIGdydWJfc3Ry
Y3B5IChwLCBvbGRfcHJlZml4KTsKPiArICBwID0gcmVzdWx0ICsgb2xkX2xlbjsKPiArICBncnVi
X3N0cmNweSAocCwgInNldCBncnViX21lbnVfdGl0bGU9JyIpOwo+ICsgIHAgKz0gMjE7Cj4gKwo+
ICsgIHAgPSBncnViX3N0cmNocnN1YiAocCwgdGl0bGUsICdcJycsICInXFwnJyIpOwo+ICsgICpw
KysgPSAnXCcnOwo+ICsgICpwKysgPSAnXG4nOwo+ICsgICpwID0gJ1wwJzsKPiArCj4gKyAgcmV0
dXJuIHJlc3VsdDsKPiArfQo+ICsKPiAgc3RhdGljIGdydWJfZXJyX3QKPiAgZ3J1Yl9jbWRfbWVu
dWVudHJ5IChncnViX2V4dGNtZF9jb250ZXh0X3QgY3R4dCwgaW50IGFyZ2MsIGNoYXIgKiphcmdz
KQo+ICB7Cj4gICAgY2hhciBjaDsKPiAgICBjaGFyICpzcmM7Cj4gICAgY2hhciAqcHJlZml4Owo+
ICsgIGNoYXIgKm9sZF9wcmVmaXg7Cj4gICAgdW5zaWduZWQgbGVuOwo+ICAgIGdydWJfZXJyX3Qg
cjsKPiAgICBjb25zdCBjaGFyICp1c2VyczsKPiBAQCAtMjk5LDYgKzMzNiwxOSBAQCBncnViX2Nt
ZF9tZW51ZW50cnkgKGdydWJfZXh0Y21kX2NvbnRleHRfdCBjdHh0LAo+IGludCBhcmdjLCBjaGFy
ICoqYXJncykKPiAgICBpZiAoISBwcmVmaXgpCj4gICAgICByZXR1cm4gZ3J1Yl9lcnJubzsKPiAK
PiArICAvKiBQcmVwZW5kIHRoZSBtZW51IHRpdGxlIGxpbmUuICovCj4gKyAgaWYgKGN0eHQtPnN0
YXRlWzZdLmFyZykKPiArICAgIHsKPiArICAgICAgb2xkX3ByZWZpeCA9IHByZWZpeDsKPiArICAg
ICAgcHJlZml4ID0gbWVudXRpdGxlX3ByZWZpeCAob2xkX3ByZWZpeCwKPiArCQkJCSAoY3R4dC0+
c3RhdGVbNl0uYXJnCj4gKwkJCQkgICYmIGdydWJfc3RybGVuKGN0eHQtPnN0YXRlWzZdLmFyZykg
PiAwKQo+ICsJCQkJID8gY3R4dC0+c3RhdGVbNl0uYXJnIDogYXJnc1swXSk7CgpIaSBKacWZw60s
CgpTb21ldGhpbmcgbGlrZSB0aGlzIGJlbG93IG1pZ2h0IGJlIGJldHRlciBoZXJlIQoKcHJlZml4
ID0gbWVudXRpdGxlX3ByZWZpeCAob2xkX3ByZWZpeCwgKGN0eHQtPnN0YXRlWzZdLmFyZwogICAg
ICAgICAgICAgICAgICAgICAgICAgICAgJiYgZ3J1Yl9zdHJsZW4oY3R4dC0+c3RhdGVbNl0uYXJn
KSA+IDApCiAgICAgICAgICAgICAgICAgICAgICAgICAgICA/IGN0eHQtPnN0YXRlWzZdLmFyZyA6
IGFyZ3NbMF0pOwoKPiArICAgICAgaWYgKCEgcHJlZml4KQo+ICsJcmV0dXJuIGdydWJfZXJybm87
CgpJbmRlbnRpb24gc2VlbXMgb2ZmIQoKPiArICAgICAgZ3J1Yl9mcmVlKG9sZF9wcmVmaXgpOwoK
Z3J1Yl9mcmVlIChvbGRfcHJlZml4KTsKClRoYW5rIHlvdSwKClJlZ2FyZHMsCkF2bmlzaCBDaG91
aGFuCgo+ICsgICAgfQo+ICsKPiAgICByID0gZ3J1Yl9ub3JtYWxfYWRkX21lbnVfZW50cnkgKGFy
Z2MgLSAxLCAoY29uc3QgY2hhciAqKikgYXJncywKPiAgCQkJCSAgY3R4dC0+c3RhdGVbMF0uYXJn
cywgY3R4dC0+c3RhdGVbNF0uYXJnLAo+ICAJCQkJICB1c2VycywKPiAtLQo+IDIuNDUuMwo+IAo+
IAo+IAo+IAo+IC0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLQoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QK
R3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2dydWItZGV2ZWwK
