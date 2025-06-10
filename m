Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 530C6C5B552
	for <grub-devel@archiver.kernel.org>; Tue, 10 Jun 2025 19:11:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uP4Nj-0004EW-0l; Tue, 10 Jun 2025 15:11:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1uP4Ni-0004EO-0G
 for grub-devel@gnu.org; Tue, 10 Jun 2025 15:11:34 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1uP4Ng-0001hc-2o
 for grub-devel@gnu.org; Tue, 10 Jun 2025 15:11:33 -0400
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 55AFirsQ021394;
 Tue, 10 Jun 2025 19:11:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=gwdomE
 BhhfPMTPYS0JsKjYuqTsmAxyZzQdKnlr2t7ZM=; b=cyjaM4i7Pqpq+lIXY20/ke
 2cnXdtGpOCpSkgXV/5skGPdepjWc/nrUhy7UU1yLrHgQWzeIx5Qisg0MaHq0XE0k
 fVmRi0Qin3+CMN9Tt/hWCrXnZbs+FO1TdjhDKGPXPCwAfJPiJYt99VlPhWWHfh+Z
 CXDQdhZvm2oDWK35hyJJMpKwdc6RH8ZmGAHGGMrRLbsFiiRH88C/fTE0SQVFHHaE
 hydL5f2xu64wZ77PmdlIDNHa6pownzesSzRLMfvNvkLsl/HRNxKAUObov/WoMRC8
 2jUKY6DaCwFY80TvAejNhpdLf7lhIAKmSZ8LrzX9QPzVyaLA0eypUjkl3xM37usQ
 ==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 474dv7g7f1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 10 Jun 2025 19:11:30 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 55AFtIBY021905;
 Tue, 10 Jun 2025 19:11:29 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 47504yv42j-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 10 Jun 2025 19:11:29 +0000
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com
 [10.241.53.100])
 by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 55AJBSIg26346228
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 10 Jun 2025 19:11:28 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 5D8B358057;
 Tue, 10 Jun 2025 19:11:28 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 1485B58063;
 Tue, 10 Jun 2025 19:11:28 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 10 Jun 2025 19:11:27 +0000 (GMT)
Message-ID: <3a387e91-2a53-47da-8ea7-0758edc93ca5@linux.ibm.com>
Date: Tue, 10 Jun 2025 15:11:27 -0400
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] tests/tpm2_key_protector_test: Add tests for SHA384
 PCR bank
To: Gary Lin <glin@suse.com>, The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, mchang@suse.com,
 patrick.colp@oracle.com
References: <20250609074620.10129-1-glin@suse.com>
 <20250609074620.10129-4-glin@suse.com>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20250609074620.10129-4-glin@suse.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: ivXIFAp5H4aa530WSzc5fD_i4oITNlWd
X-Proofpoint-GUID: ivXIFAp5H4aa530WSzc5fD_i4oITNlWd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNjEwMDE1MyBTYWx0ZWRfX0EX3XpkqHTIX
 Op1Q0Ge3RyU0xiQcCyj5NLb4fZ0JOPJr+/KFFrv14BJejHcTSBPqEaevkUVun+CR1xsrVc7fVRw
 2DoSbL6YwKaSK7AWiAKlbULmLr+XpHr2Nj8Rv4478i6Gnt9uwaDKaRWiaCWysBOUVpEyVDPvaV4
 W8PnPg3o/ObuQaWACne+KJgdWtSiOZDZazB673udZ7nBgz9oCO/8G+62KtRgagysy3lDMIEVJ47
 QBc5J8zJHZB+39TjOnHFERuGobdl/PMsRMjHVfib1CpqUGOaPngIIsnVeMu3Frsys3HHT4BMPGP
 +NzfOOEd6j4+yfFmiYRbSuZqxXDlWqcLvyqNFhoire8viK2Y8RMzzKgZnq6+j5NH1ULGPjojowA
 zOdvLgJ9CjBGIleaQ+dt1ksZZ1ycEJDE6qeTSGbkKdEcatHrixwd5tyZ6xJQGdpGLD6Q1ogn
X-Authority-Analysis: v=2.4 cv=CfMI5Krl c=1 sm=1 tr=0 ts=68488362 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=6IFa9wvqVegA:10 a=iox4zFpeAAAA:8 a=DCANTTSha16lBYHHVTkA:9
 a=QEXdDO2ut3YA:10 a=WzC6qhA0u3u7Ye7llzcV:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-06-10_09,2025-06-10_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 mlxscore=0
 suspectscore=0 mlxlogscore=869 adultscore=0 malwarescore=0
 lowpriorityscore=0 classifier=spam authscore=0 authtc=n/a authcc=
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

CgpPbiA2LzkvMjUgMzo0NiBBTSwgR2FyeSBMaW4gd3JvdGU6Cj4gQWRkIGEgZmV3IG1vcmUgdGVz
dHMgdG8gc2VhbCBhbmQgdW5zZWFsIHRoZSBrZXkgd2l0aCB0aGUgU0hBMzg0IFBDUgo+IGJhbmsg
aW5zdGVhZCBvZiB0aGUgZGVmYXVsdCBTSEEyNTYgUENSIGJhbmsuCj4gCj4gU2lnbmVkLW9mZi1i
eTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+Cj4gLS0tCj4gICB0ZXN0cy90cG0yX2tleV9wcm90
ZWN0b3JfdGVzdC5pbiB8IDM0ICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrLS0tCj4gICAx
IGZpbGUgY2hhbmdlZCwgMzEgaW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkKPiAKPiBkaWZm
IC0tZ2l0IGEvdGVzdHMvdHBtMl9rZXlfcHJvdGVjdG9yX3Rlc3QuaW4gYi90ZXN0cy90cG0yX2tl
eV9wcm90ZWN0b3JfdGVzdC5pbgo+IGluZGV4IGZhZTI3ZjllNC4uNTI3NTNkMTkxIDEwMDY0NAo+
IC0tLSBhL3Rlc3RzL3RwbTJfa2V5X3Byb3RlY3Rvcl90ZXN0LmluCj4gKysrIGIvdGVzdHMvdHBt
Ml9rZXlfcHJvdGVjdG9yX3Rlc3QuaW4KPiBAQCAtMTM2LDE2ICsxMzYsMjggQEAgZG9uZQo+ICAg
IyBFeHBvcnQgdGhlIFRDVEkgdmFyaWFibGUgZm9yIHRwbTItdG9vbHMKPiAgIGV4cG9ydCBUUE0y
VE9PTFNfVENUST0iZGV2aWNlOiR7dHBtMmRldn0iCj4gICAKPiArIyBDaGVjayBpZiB0aGUgc2hh
Mzg0IGJhbmsgaXMgYXZhaWxhYmxlCj4gK2lmIFsgIiQodHBtMl9nZXRjYXAgcGNycyB8IGdyZXAg
c2hhMzg0KSIgIT0gIiIgXTsgdGhlbgo+ICsgICAgd2l0aF9zaGEzODQ9dHJ1ZQo+ICtmaQo+ICsK
PiAgICMgRXh0ZW5kIFBDUiAwCj4gICB0cG0yX3BjcmV4dGVuZCAwOnNoYTI1Nj0kKGVjaG8gInRl
c3QwIiB8IHNoYTI1NnN1bSB8IGN1dCAtZCAnICcgLWYgMSkgfHwgZXhpdCA5OQo+ICtpZiBbICIk
e3dpdGhfc2hhMzg0fSIgPSAidHJ1ZSIgXTsgdGhlbgo+ICsgICAgdHBtMl9wY3JleHRlbmQgMDpz
aGEzODQ9JChlY2hvICJ0ZXN0MCIgfCBzaGEzODRzdW0gfCBjdXQgLWQgJyAnIC1mIDEpIHx8IGV4
aXQgOTkKPiArZmkKPiAgIAo+ICAgIyBFeHRlbmQgUENSIDEKPiAgIHRwbTJfcGNyZXh0ZW5kIDE6
c2hhMjU2PSQoZWNobyAidGVzdDEiIHwgc2hhMjU2c3VtIHwgY3V0IC1kICcgJyAtZiAxKSB8fCBl
eGl0IDk5Cj4gK2lmIFsgIiR7d2l0aF9zaGEzODR9IiA9ICJ0cnVlIiBdOyB0aGVuCj4gKyAgICB0
cG0yX3BjcmV4dGVuZCAxOnNoYTM4ND0kKGVjaG8gInRlc3QxIiB8IHNoYTM4NHN1bSB8IGN1dCAt
ZCAnICcgLWYgMSkgfHwgZXhpdCA5OQo+ICtmaQo+ICAgCj4gICB0cG0yX3NlYWxfdW5zZWFsKCkg
ewo+ICAgICAgIHNya19hbGc9IiQxIgo+ICAgICAgIGhhbmRsZV90eXBlPSIkMiIKPiAgICAgICBz
cmtfdGVzdD0iJDMiCj4gKyAgICBwY3JfYmFuaz0iJDQiCgpJIHdvdWxkIG5vdyBhZGp1c3QgYWxs
IGV4aXN0aW5nIGNhbGxlcnMgdG8gcGFzcyBhIDR0aCBhcmd1bWVudCAiIiBzbyAKdGhhdCB0aGUg
bnVtYmVyIG9mIGFyZ3VtZW50cyBtYXRjaC4KCj4gICAKPiAgICAgICBncnViX3Nya19hbGc9JHtz
cmtfYWxnfQo+ICAgCj4gQEAgLTE2NCwxMyArMTc2LDE3IEBAIHRwbTJfc2VhbF91bnNlYWwoKSB7
Cj4gICAJZXh0cmFfb3B0PSIke2V4dHJhX29wdH0gLS10cG0yLWFzeW1tZXRyaWM9JHtzcmtfYWxn
fSIKPiAgICAgICBmaQo+ICAgCj4gKyAgICBpZiBbICIke3Bjcl9iYW5rfSIgPSAiIiBdOyB0aGVu
Cj4gKyAgICAgICAgcGNyX2Jhbms9InNoYTI1NiIKPiArICAgIGZpCj4gKwoKVG8gYXZvaWQgdGhp
cyB0aGUgNHRoIGFyZ3VtZW50IHNob3VsZCBwcm9iYWJseSBiZSAic2hhMjU2IiBmb3IgYWxsIApl
eGlzdGluZyBjYWxsZXJzLgoKPiAgICAgICAjIFNlYWwgdGhlIHBhc3N3b3JkIHdpdGggZ3J1Yi1w
cm90ZWN0Cj4gICAgICAgZ3J1Yi1wcm90ZWN0ICR7ZXh0cmFfb3B0fSBcCj4gICAJLS10cG0yLWRl
dmljZT0iJHt0cG0yZGV2fSIgXAo+ICAgCS0tYWN0aW9uPWFkZCBcCj4gICAJLS1wcm90ZWN0b3I9
dHBtMiBcCj4gICAJLS10cG0ya2V5IFwKPiAtCS0tdHBtMi1iYW5rPXNoYTI1NiBcCj4gKwktLXRw
bTItYmFuaz0iJHtwY3JfYmFua30iIFwKPiAgIAktLXRwbTItcGNycz0wLDEgXAo+ICAgCS0tdHBt
Mi1rZXlmaWxlPSIke2x1a3NrZXlmaWxlfSIgXAo+ICAgCS0tdHBtMi1vdXRmaWxlPSIke3NlYWxl
ZGtleX0iIHx8IHJldD0kPwo+IEBAIC0yMjgsNiArMjQ0LDcgQEAgRU9GCj4gICB0cG0yX3NlYWxf
dW5zZWFsX252KCkgewo+ICAgICAgIGhhbmRsZV90eXBlPSIkMSIKPiAgICAgICBrZXlfdHlwZT0i
JDIiCj4gKyAgICBwY3JfYmFuaz0iJDMiCgpTYW1lIGNvbW1lbnRzIGhlcmUuLi4KCj4gICAKPiAg
ICAgICBleHRyYV9vcHQ9IiIKPiAgICAgICBleHRyYV9ncnViX29wdD0iIgo+IEBAIC0yMzgsMTAg
KzI1NSwxNCBAQCB0cG0yX3NlYWxfdW5zZWFsX252KCkgewo+ICAgCW52X2luZGV4PSIweDgxMDAw
MDAwIgo+ICAgICAgIGZpCj4gICAKPiArICAgIGlmIFsgIiR7cGNyX2Jhbmt9IiA9ICIiIF07IHRo
ZW4KPiArICAgICAgICBwY3JfYmFuaz0ic2hhMjU2Igo+ICsgICAgZmkKPiArCi4uLiBhbmQgaGVy
ZS4KCj4gICAgICAgaWYgWyAiJGtleV90eXBlIiA9ICJ0cG0ya2V5IiBdOyB0aGVuCj4gICAJZXh0
cmFfb3B0PSItLXRwbTJrZXkiCj4gICAgICAgZWxzZQo+IC0JZXh0cmFfZ3J1Yl9vcHQ9Ii0tcGNy
cz0wLDEiCj4gKwlleHRyYV9ncnViX29wdD0iLS1wY3JzPTAsMSAtYiAke3Bjcl9iYW5rfSIKPiAg
ICAgICBmaQo+ICAgCj4gICAgICAgZ3J1Yl9jZmc9JHt0cG0ydGVzdGRpcn0vdGVzdGNhc2UuY2Zn
Cj4gQEAgLTI1MSw3ICsyNzIsNyBAQCB0cG0yX3NlYWxfdW5zZWFsX252KCkgewo+ICAgCS0tdHBt
Mi1kZXZpY2U9IiR7dHBtMmRldn0iIFwKPiAgIAktLWFjdGlvbj1hZGQgXAo+ICAgCS0tcHJvdGVj
dG9yPXRwbTIgXAo+IC0JLS10cG0yLWJhbms9c2hhMjU2IFwKPiArCS0tdHBtMi1iYW5rPSIke3Bj
cl9iYW5rfSIgXAo+ICAgCS0tdHBtMi1wY3JzPTAsMSBcCj4gICAJLS10cG0yLWtleWZpbGU9IiR7
bHVrc2tleWZpbGV9IiBcCj4gICAJLS10cG0yLW52aW5kZXg9IiR7bnZfaW5kZXh9IiB8fCByZXQ9
JD8KPiBAQCAtMzAwLDYgKzMyMSw5IEBAIHNya3Rlc3RzKz0oIlJTQSBwZXJzaXN0ZW50IG5vX2Zh
bGxiYWNrX3NyayIpCj4gICBzcmt0ZXN0cys9KCJFQ0MgcGVyc2lzdGVudCBub19mYWxsYmFja19z
cmsiKQo+ICAgc3JrdGVzdHMrPSgiUlNBIHRyYW5zaWVudCBmYWxsYmFja19zcmsiKQo+ICAgc3Jr
dGVzdHMrPSgiRUNDIHRyYW5zaWVudCBmYWxsYmFja19zcmsiKQo+ICtpZiBbICIke3dpdGhfc2hh
Mzg0fSIgPSAidHJ1ZSIgXTsgdGhlbgo+ICsgICAgc3JrdGVzdHMrPSgiZGVmYXVsdCB0cmFuc2ll
bnQgbm9fZmFsbGJhY2tfc3JrIHNoYTM4NCIpCj4gK2ZpCj4gICAKPiAgIGV4aXRfc3RhdHVzPTAK
PiAgIAo+IEBAIC0zMjIsNiArMzQ2LDEwIEBAIGRlY2xhcmUgLWEgbnZ0ZXN0cz0oKQo+ICAgbnZ0
ZXN0cys9KCJwZXJzaXN0ZW50IHJhdyIpCj4gICBudnRlc3RzKz0oIm52aW5kZXggcmF3IikKPiAg
IG52dGVzdHMrPSgibnZpbmRleCB0cG0ya2V5IikKPiAraWYgWyAiJHt3aXRoX3NoYTM4NH0iID0g
InRydWUiIF07IHRoZW4KPiArICAgIG52dGVzdHMrPSgicGVyc2lzdGVudCByYXcgc2hhMzg0IikK
PiArICAgIG52dGVzdHMrPSgibnZpbmRleCB0cG0ya2V5IHNoYTM4NCIpCj4gK2ZpCj4gICAKPiAg
IGZvciBpIGluICIkeyFudnRlc3RzW0BdfSI7IGRvCj4gICAgICAgdHBtMl9zZWFsX3Vuc2VhbF9u
diAke252dGVzdHNbJGldfSB8fCByZXQ9JD8KCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdu
dS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
