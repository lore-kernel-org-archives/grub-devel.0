Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6D86DC4345F
	for <grub-devel@archiver.kernel.org>; Fri, 12 Apr 2024 20:56:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rvNwy-0001Bk-Uo; Fri, 12 Apr 2024 16:56:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1rvNwv-0001BY-65
 for grub-devel@gnu.org; Fri, 12 Apr 2024 16:56:41 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1rvNws-0008I8-VB
 for grub-devel@gnu.org; Fri, 12 Apr 2024 16:56:40 -0400
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 43CI0HCn021052; Fri, 12 Apr 2024 20:56:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=message-id : date :
 mime-version : subject : to : cc : references : from : in-reply-to :
 content-type : content-transfer-encoding; s=pp1;
 bh=9CwDKBGxcMh2RLtyhosJH9SyTu7AFZO+Qq4PCmKaSjk=;
 b=a0GI1WVfsqRoiQ2ZqRWWT+CZcqPZDhWuKmodx4vdejZR+aCGQdKLcWf+MVLwefHmktUJ
 Ym3PaIgxm9wP/LSovXCyb1/DUIeTkH9g0I44LE2UJc9FqHcI/r221fOJyvaRN+ugg4KM
 nvIUHbBvL+M0/24/mN4mxA+iz0EMwSnEP20zkHuNshQwSabetbYIISRIjWJdqoD9sU65
 slwlmHa5SRi/1hrAAmg+H5FttpGdwGqYx4/wpqenB6qrXm6TAEiYOGM7yzLOaWywTk9P
 FkW1vxlCsvbFhgUPVVkXYR/ayo2Ae7aipmuuAvWqv116b4N8YjAXbN4/qFiAdYiKpDVs AA== 
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3xf5du8xgm-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 12 Apr 2024 20:56:36 +0000
Received: from m0353725.ppops.net (m0353725.ppops.net [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 43CKuZgH013545;
 Fri, 12 Apr 2024 20:56:35 GMT
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3xf5du8xgj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 12 Apr 2024 20:56:35 +0000
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 43CI8hQS029894; Fri, 12 Apr 2024 20:56:34 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3xbj7mv2s9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 12 Apr 2024 20:56:34 +0000
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com
 [10.39.53.228])
 by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 43CKuWQb19661478
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 12 Apr 2024 20:56:34 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 630165804B;
 Fri, 12 Apr 2024 20:56:32 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id DBB6E58067;
 Fri, 12 Apr 2024 20:56:28 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 12 Apr 2024 20:56:28 +0000 (GMT)
Message-ID: <262312b5-d810-47b9-b41c-fa55364b08bd@linux.ibm.com>
Date: Fri, 12 Apr 2024 16:56:28 -0400
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 15/20] tpm2: Implement NV index
Content-Language: en-US
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com,
 jaredz@redhat.com, development@efficientek.com, jejb@linux.ibm.com,
 mchang@suse.com, patrick.colp@oracle.com
References: <20240412084000.4864-1-glin@suse.com>
 <20240412084000.4864-16-glin@suse.com>
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20240412084000.4864-16-glin@suse.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: 6oe3qssLAaDffumDypMXL9H4BjnoItUb
X-Proofpoint-GUID: y07YJO62GX2l96RJ0eeXfit605afCqyQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.1011,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2024-04-12_16,2024-04-09_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0
 priorityscore=1501 mlxscore=0 suspectscore=0 malwarescore=0 bulkscore=0
 clxscore=1015 adultscore=0 mlxlogscore=999 impostorscore=0
 lowpriorityscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2404010000 definitions=main-2404120149
Received-SPF: pass client-ip=148.163.158.5; envelope-from=stefanb@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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

CgpPbiA0LzEyLzI0IDA0OjM5LCBHYXJ5IExpbiB2aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiBGcm9t
OiBQYXRyaWNrIENvbHAgPHBhdHJpY2suY29scEBvcmFjbGUuY29tPgo+IAo+IEN1cnJlbnRseSB3
aXRoIHRoZSBUUE0yIHByb3RlY3Rvciwgb25seSBTUksgbW9kZSBpcyBzdXBwb3J0ZWQgYW5kCj4g
TlYgaW5kZXggc3VwcG9ydCBpcyBqdXN0IGEgc3R1Yi4gSW1wbGVtZW50IHRoZSBOViBpbmRleCBv
cHRpb24uCj4gCj4gTm90ZTogVGhpcyBvbmx5IGV4dGVuZHMgc3VwcG9ydCBvbiB0aGUgdW5zZWFs
IHBhdGguIGdydWIyX3Byb3RlY3QKPiBoYXMgbm90IGJlZW4gdXBkYXRlZC4gdHBtMi10b29scyBj
YW4gYmUgdXNlZCB0byBpbnNlcnQgYSBrZXkgaW50bwo+IHRoZSBOViBpbmRleC4KPiAKPiBBbiBl
eGFtcGxlIG9mIGluc2VydGluZyBhIGtleSB1c2luZyB0cG0yLXRvb2xzOgo+IAo+ICAgICMgR2V0
IHJhbmRvbSBrZXkuCj4gICAgdHBtMl9nZXRyYW5kb20gMzIgPiBrZXkuZGF0Cj4gCj4gICAgIyBD
cmVhdGUgcHJpbWFyeSBvYmplY3QuCj4gICAgdHBtMl9jcmVhdGVwcmltYXJ5IC1DIG8gLWcgc2hh
MjU2IC1HIGVjYyAtYyBwcmltYXJ5LmN0eAo+IAo+ICAgICMgQ3JlYXRlIHBvbGljeSBvYmplY3Qu
IGBwY3JzLmRhdGAgY29udGFpbnMgdGhlIFBDUiB2YWx1ZXMgdG8gc2VhbCBhZ2FpbnN0Lgo+ICAg
IHRwbTJfc3RhcnRhdXRoc2Vzc2lvbiAtUyBzZXNzaW9uLmRhdAo+ICAgIHRwbTJfcG9saWN5cGNy
IC1TIHNlc3Npb24uZGF0IC1sIHNoYTI1Njo3LDExIC1mIHBjcnMuZGF0IC1MIHBvbGljeS5kYXQK
PiAgICB0cG0yX2ZsdXNoY29udGV4dCBzZXNzaW9uLmRhdAo+IAo+ICAgICMgU2VhbCBrZXkgaW50
byBUUE0uCj4gICAgY2F0IGtleS5kYXQgfCB0cG0yX2NyZWF0ZSAtQyBwcmltYXJ5LmN0eCAtdSBr
ZXkucHViIC1yIGtleS5wcml2IC1MIHBvbGljeS5kYXQgLWktCj4gICAgdHBtMl9sb2FkIC1DIHBy
aW1hcnkuY3R4IC11IGtleS5wdWIgLXIga2V5LnByaXYgLW4gc2VhbGluZy5uYW1lIC1jIHNlYWxp
bmcuY3R4Cj4gICAgdHBtMl9ldmljdGNvbnRyb2wgLUMgbyAtYyBzZWFsaW5nLmN0eCAweDgxMDAw
MDAwCj4gCj4gVGhlbiB0byB1bnNlYWwgdGhlIGtleSBpbiBncnViLCBhZGQgdGhpcyB0byBncnVi
LmNmZzoKPiAKPiAgICB0cG0yX2tleV9wcm90ZWN0b3JfaW5pdCAtLW1vZGU9bnYgLS1udmluZGV4
PTB4ODEwMDAwMDAgLS1wY3JzPTcsMTEKPiAgICBjcnlwdG9tb3VudCAtdSA8VVVJRD4gLS1wcm90
ZWN0b3IgdHBtMgo+IAo+IFNpZ25lZC1vZmYtYnk6IFBhdHJpY2sgQ29scCA8cGF0cmljay5jb2xw
QG9yYWNsZS5jb20+Cj4gU2lnbmVkLW9mZi1ieTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+CgpS
ZXZpZXdlZC1ieTogU3RlZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgoKPiAtLS0K
PiAgIGdydWItY29yZS90cG0yL21vZHVsZS5jIHwgMjUgKysrKysrKysrKysrKysrKysrKystLS0t
LQo+ICAgMSBmaWxlIGNoYW5nZWQsIDIwIGluc2VydGlvbnMoKyksIDUgZGVsZXRpb25zKC0pCj4g
Cj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS90cG0yL21vZHVsZS5jIGIvZ3J1Yi1jb3JlL3RwbTIv
bW9kdWxlLmMKPiBpbmRleCAwZWQ4ZjI2ODIuLmI0ZDU4OGIwYyAxMDA2NDQKPiAtLS0gYS9ncnVi
LWNvcmUvdHBtMi9tb2R1bGUuYwo+ICsrKyBiL2dydWItY29yZS90cG0yL21vZHVsZS5jCj4gQEAg
LTEwMjIsMTIgKzEwMjIsMjcgQEAgc3RhdGljIGdydWJfZXJyX3QKPiAgIGdydWJfdHBtMl9wcm90
ZWN0b3JfbnZfcmVjb3ZlciAoY29uc3Qgc3RydWN0IGdydWJfdHBtMl9wcm90ZWN0b3JfY29udGV4
dCAqY3R4LAo+ICAgCQkJCWdydWJfdWludDhfdCAqKmtleSwgZ3J1Yl9zaXplX3QgKmtleV9zaXpl
KQo+ICAgewo+IC0gICh2b2lkKWN0eDsKPiAtICAodm9pZClrZXk7Cj4gLSAgKHZvaWQpa2V5X3Np
emU7Cj4gKyAgVFBNX0hBTkRMRSBzZWFsZWRfaGFuZGxlID0gY3R4LT5udjsKPiArICB0cG0ya2V5
X3BvbGljeV90IHBvbGljeV9zZXEgPSBOVUxMOwo+ICsgIGdydWJfZXJyX3QgZXJyOwo+ICsKPiAr
ICAvKiBDcmVhdGUgYSBiYXNpYyBwb2xpY3kgc2VxdWVuY2UgYmFzZWQgb24gdGhlIGdpdmVuIFBD
UiBzZWxlY3Rpb24gKi8KPiArICBlcnIgPSBncnViX3RwbTJfcHJvdGVjdG9yX3NpbXBsZV9wb2xp
Y3lfc2VxIChjdHgsICZwb2xpY3lfc2VxKTsKPiArICBpZiAoZXJyICE9IEdSVUJfRVJSX05PTkUp
Cj4gKyAgICBnb3RvIGV4aXQ7Cj4gKwo+ICsgIGVyciA9IGdydWJfdHBtMl9wcm90ZWN0b3JfdW5z
ZWFsIChwb2xpY3lfc2VxLCBzZWFsZWRfaGFuZGxlLCBrZXksIGtleV9zaXplKTsKPiArCj4gKyAg
LyogUG9wIGVycm9yIG1lc3NhZ2VzIG9uIHN1Y2Nlc3MgKi8KPiArICBpZiAoZXJyID09IEdSVUJf
RVJSX05PTkUpCj4gKyAgICB3aGlsZSAoZ3J1Yl9lcnJvcl9wb3AgKCkpOwo+ICsKPiArZXhpdDoK
PiArICBUUE0yX0ZsdXNoQ29udGV4dCAoc2VhbGVkX2hhbmRsZSk7Cj4gICAKPiAtICByZXR1cm4g
Z3J1Yl9lcnJvciAoR1JVQl9FUlJfTk9UX0lNUExFTUVOVEVEX1lFVCwKPiAtCQkgICAgIE5fKCJO
ViBJbmRleCBtb2RlIGlzIG5vdCBpbXBsZW1lbnRlZCB5ZXQiKSk7Cj4gKyAgZ3J1Yl90cG0ya2V5
X2ZyZWVfcG9saWN5X3NlcSAocG9saWN5X3NlcSk7Cj4gKwo+ICsgIHJldHVybiBlcnI7Cj4gICB9
Cj4gICAKPiAgIHN0YXRpYyBncnViX2Vycl90CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdu
dS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
