Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9E9C5C71148
	for <grub-devel@archiver.kernel.org>; Fri, 13 Jun 2025 16:10:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uQ6yy-0008KD-9h; Fri, 13 Jun 2025 12:10:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1uQ6yl-0008Ed-0A
 for grub-devel@gnu.org; Fri, 13 Jun 2025 12:10:09 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1uQ6yh-0001UH-Ju
 for grub-devel@gnu.org; Fri, 13 Jun 2025 12:10:06 -0400
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 55DAlkb3027642;
 Fri, 13 Jun 2025 16:10:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=1F+P4D
 uxHOd28vg6gFLaYcuMCXnl6VqwT2MAIuLDHkk=; b=YdTaKY6uhbeR2QDLIJEfhH
 xOCkmrD4deDwoPytdH6FVwwSpU3AuXpj3XkLDM6cQ8hSN2IPmx+nEMJkvBnMmcEI
 PQxduDf3HM8og5i9mBGwgynhAX5udvVHoA6tN9/lyXQcLwn7vlqLtZadWgGOIC+c
 e5ZeaK0uNDwMxOQcLPdmS5byjZh+839zUAPNW8WTGkO2D1viJotuC6ZKrbuia6j8
 zu2xPs3712AvIB8q1y09VaofTNszZusvipEDZIU0Y8O+Ro7AJ1IqSRN6Cn7oycDc
 hzwaIdUH3r0kOPf8d1zKOG5ABQxx8hWRo85VP8yx6cnrtPCpC3QKdXRMY3XLxwdg
 ==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 474x4mq4ys-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 13 Jun 2025 16:10:00 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 55DEdRvm027927;
 Fri, 13 Jun 2025 16:09:58 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 47518mtqbw-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 13 Jun 2025 16:09:58 +0000
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com
 [10.241.53.100])
 by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 55DG9wJA20578622
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 13 Jun 2025 16:09:58 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id DD99C58057;
 Fri, 13 Jun 2025 16:09:57 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 8020958059;
 Fri, 13 Jun 2025 16:09:57 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 13 Jun 2025 16:09:57 +0000 (GMT)
Message-ID: <bf805d5f-d8a4-4cb4-a73b-a98a16fa26f0@linux.ibm.com>
Date: Fri, 13 Jun 2025 12:09:56 -0400
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/3] tests/tpm2_key_protector_test: Add tests for
 SHA384 PCR bank
To: Gary Lin <glin@suse.com>, The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, mchang@suse.com,
 patrick.colp@oracle.com, Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
References: <20250613070235.25749-1-glin@suse.com>
 <20250613070235.25749-4-glin@suse.com>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20250613070235.25749-4-glin@suse.com>
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=Y4X4sgeN c=1 sm=1 tr=0 ts=684c4d58 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=6IFa9wvqVegA:10 a=iox4zFpeAAAA:8 a=VnNF1IyMAAAA:8
 a=n5D2kuygUlvic9YNgYwA:9 a=QEXdDO2ut3YA:10
 a=WzC6qhA0u3u7Ye7llzcV:22
X-Proofpoint-GUID: oI9u13GLR_mm8K--_YYAYhvLR41heHyI
X-Proofpoint-ORIG-GUID: oI9u13GLR_mm8K--_YYAYhvLR41heHyI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNjEzMDExNSBTYWx0ZWRfX0p8EFL/r40Uv
 o9xtYbwqX2zyvbIpEWp7agN/JAOM2SixjECwjoHZBaDrnLUtkWWWAlmMKqnH0jqjX2/HaCq9r2S
 5ehooEmPYW/O05GS3k5dR2BvB6jdEZ7RtIyskufnURXykVYVMqsd7w1gJ7Xgttdsu5lVJYOnxRe
 ByMn+Sn5fzNNIiTxObM90pD6u2ZQFXAyODQV62GbRIvm0jsAhpGTL+yjLmVB4TY4rtXFBonuryG
 FdSgwdJUTRkOROscYxxWUhTPW5q1ra0AlWR3WeOG8O0bD2cpdajLle1P4y26Fb2sD16/x1na6Mo
 Y9L94saEaJnBWmqiPhai519bKFaKuFgBENsYERyjf1PMpm41MeSr6lifmSSUMi1zjwPDf+xFuqi
 ftw6l+J2BxuRWTe6Z1sSrPm+myMu8QT6c65VzYioto5RYEe8wWpDSpWxIQvM986EyTAkIXjD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-06-13_01,2025-06-13_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 mlxlogscore=962 spamscore=0
 clxscore=1015 lowpriorityscore=0 malwarescore=0 bulkscore=0 adultscore=0
 impostorscore=0 suspectscore=0 phishscore=0 mlxscore=0 priorityscore=1501
 classifier=spam authscore=0 authtc=n/a authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2505280000
 definitions=main-2506130115
Received-SPF: pass client-ip=148.163.158.5; envelope-from=stefanb@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

CgpPbiA2LzEzLzI1IDM6MDIgQU0sIEdhcnkgTGluIHdyb3RlOgo+IEFkZCBhIGZldyBtb3JlIHRl
c3RzIHRvIHNlYWwgYW5kIHVuc2VhbCB0aGUga2V5IHdpdGggdGhlIFNIQTM4NCBQQ1IKPiBiYW5r
IGluc3RlYWQgb2YgdGhlIGRlZmF1bHQgU0hBMjU2IFBDUiBiYW5rLgo+IAo+IFNpZ25lZC1vZmYt
Ynk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgo+IFJldmlld2VkLWJ5OiBTdWRoYWthciBLdXBw
dXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+CgpSZXZpZXdlZC1ieTogU3RlZmFuIEJlcmdl
ciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgoKPiAtLS0KPiAgIHRlc3RzL3RwbTJfa2V5X3Byb3Rl
Y3Rvcl90ZXN0LmluIHwgNDYgKysrKysrKysrKysrKysrKysrKysrKystLS0tLS0tLS0KPiAgIDEg
ZmlsZSBjaGFuZ2VkLCAzMyBpbnNlcnRpb25zKCspLCAxMyBkZWxldGlvbnMoLSkKPiAKPiBkaWZm
IC0tZ2l0IGEvdGVzdHMvdHBtMl9rZXlfcHJvdGVjdG9yX3Rlc3QuaW4gYi90ZXN0cy90cG0yX2tl
eV9wcm90ZWN0b3JfdGVzdC5pbgo+IGluZGV4IGZhZTI3ZjllNC4uMWQ4MGQ1ZDI2IDEwMDY0NAo+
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
cmtfdGVzdD0iJDMiCj4gKyAgICBwY3JfYmFuaz0iJDQiCj4gICAKPiAgICAgICBncnViX3Nya19h
bGc9JHtzcmtfYWxnfQo+ICAgCj4gQEAgLTE3MCw3ICsxODIsNyBAQCB0cG0yX3NlYWxfdW5zZWFs
KCkgewo+ICAgCS0tYWN0aW9uPWFkZCBcCj4gICAJLS1wcm90ZWN0b3I9dHBtMiBcCj4gICAJLS10
cG0ya2V5IFwKPiAtCS0tdHBtMi1iYW5rPXNoYTI1NiBcCj4gKwktLXRwbTItYmFuaz0iJHtwY3Jf
YmFua30iIFwKPiAgIAktLXRwbTItcGNycz0wLDEgXAo+ICAgCS0tdHBtMi1rZXlmaWxlPSIke2x1
a3NrZXlmaWxlfSIgXAo+ICAgCS0tdHBtMi1vdXRmaWxlPSIke3NlYWxlZGtleX0iIHx8IHJldD0k
Pwo+IEBAIC0yMjgsNiArMjQwLDcgQEAgRU9GCj4gICB0cG0yX3NlYWxfdW5zZWFsX252KCkgewo+
ICAgICAgIGhhbmRsZV90eXBlPSIkMSIKPiAgICAgICBrZXlfdHlwZT0iJDIiCj4gKyAgICBwY3Jf
YmFuaz0iJDMiCj4gICAKPiAgICAgICBleHRyYV9vcHQ9IiIKPiAgICAgICBleHRyYV9ncnViX29w
dD0iIgo+IEBAIC0yNDEsNyArMjU0LDcgQEAgdHBtMl9zZWFsX3Vuc2VhbF9udigpIHsKPiAgICAg
ICBpZiBbICIka2V5X3R5cGUiID0gInRwbTJrZXkiIF07IHRoZW4KPiAgIAlleHRyYV9vcHQ9Ii0t
dHBtMmtleSIKPiAgICAgICBlbHNlCj4gLQlleHRyYV9ncnViX29wdD0iLS1wY3JzPTAsMSIKPiAr
CWV4dHJhX2dydWJfb3B0PSItLXBjcnM9MCwxIC1iICR7cGNyX2Jhbmt9Igo+ICAgICAgIGZpCj4g
ICAKPiAgICAgICBncnViX2NmZz0ke3RwbTJ0ZXN0ZGlyfS90ZXN0Y2FzZS5jZmcKPiBAQCAtMjUx
LDcgKzI2NCw3IEBAIHRwbTJfc2VhbF91bnNlYWxfbnYoKSB7Cj4gICAJLS10cG0yLWRldmljZT0i
JHt0cG0yZGV2fSIgXAo+ICAgCS0tYWN0aW9uPWFkZCBcCj4gICAJLS1wcm90ZWN0b3I9dHBtMiBc
Cj4gLQktLXRwbTItYmFuaz1zaGEyNTYgXAo+ICsJLS10cG0yLWJhbms9IiR7cGNyX2Jhbmt9IiBc
Cj4gICAJLS10cG0yLXBjcnM9MCwxIFwKPiAgIAktLXRwbTIta2V5ZmlsZT0iJHtsdWtza2V5Zmls
ZX0iIFwKPiAgIAktLXRwbTItbnZpbmRleD0iJHtudl9pbmRleH0iIHx8IHJldD0kPwo+IEBAIC0y
OTMsMTMgKzMwNiwxNiBAQCBFT0YKPiAgIAo+ICAgIyBUZXN0Y2FzZXMgZm9yIFNSSyBtb2RlCj4g
ICBkZWNsYXJlIC1hIHNya3Rlc3RzPSgpCj4gLXNya3Rlc3RzKz0oImRlZmF1bHQgdHJhbnNpZW50
IG5vX2ZhbGxiYWNrX3NyayIpCj4gLXNya3Rlc3RzKz0oIlJTQSB0cmFuc2llbnQgbm9fZmFsbGJh
Y2tfc3JrIikKPiAtc3JrdGVzdHMrPSgiRUNDIHRyYW5zaWVudCBub19mYWxsYmFja19zcmsiKQo+
IC1zcmt0ZXN0cys9KCJSU0EgcGVyc2lzdGVudCBub19mYWxsYmFja19zcmsiKQo+IC1zcmt0ZXN0
cys9KCJFQ0MgcGVyc2lzdGVudCBub19mYWxsYmFja19zcmsiKQo+IC1zcmt0ZXN0cys9KCJSU0Eg
dHJhbnNpZW50IGZhbGxiYWNrX3NyayIpCj4gLXNya3Rlc3RzKz0oIkVDQyB0cmFuc2llbnQgZmFs
bGJhY2tfc3JrIikKPiArc3JrdGVzdHMrPSgiZGVmYXVsdCB0cmFuc2llbnQgbm9fZmFsbGJhY2tf
c3JrIHNoYTI1NiIpCj4gK3Nya3Rlc3RzKz0oIlJTQSB0cmFuc2llbnQgbm9fZmFsbGJhY2tfc3Jr
IHNoYTI1NiIpCj4gK3Nya3Rlc3RzKz0oIkVDQyB0cmFuc2llbnQgbm9fZmFsbGJhY2tfc3JrIHNo
YTI1NiIpCj4gK3Nya3Rlc3RzKz0oIlJTQSBwZXJzaXN0ZW50IG5vX2ZhbGxiYWNrX3NyayBzaGEy
NTYiKQo+ICtzcmt0ZXN0cys9KCJFQ0MgcGVyc2lzdGVudCBub19mYWxsYmFja19zcmsgc2hhMjU2
IikKPiArc3JrdGVzdHMrPSgiUlNBIHRyYW5zaWVudCBmYWxsYmFja19zcmsgc2hhMjU2IikKPiAr
c3JrdGVzdHMrPSgiRUNDIHRyYW5zaWVudCBmYWxsYmFja19zcmsgc2hhMjU2IikKPiAraWYgWyAi
JHt3aXRoX3NoYTM4NH0iID0gInRydWUiIF07IHRoZW4KPiArICAgIHNya3Rlc3RzKz0oImRlZmF1
bHQgdHJhbnNpZW50IG5vX2ZhbGxiYWNrX3NyayBzaGEzODQiKQo+ICtmaQo+ICAgCj4gICBleGl0
X3N0YXR1cz0wCj4gICAKPiBAQCAtMzE5LDkgKzMzNSwxMyBAQCBkb25lCj4gICAKPiAgICMgVGVz
dGNhc2VzIGZvciBOViBpbmRleCBtb2RlCj4gICBkZWNsYXJlIC1hIG52dGVzdHM9KCkKPiAtbnZ0
ZXN0cys9KCJwZXJzaXN0ZW50IHJhdyIpCj4gLW52dGVzdHMrPSgibnZpbmRleCByYXciKQo+IC1u
dnRlc3RzKz0oIm52aW5kZXggdHBtMmtleSIpCj4gK252dGVzdHMrPSgicGVyc2lzdGVudCByYXcg
c2hhMjU2IikKPiArbnZ0ZXN0cys9KCJudmluZGV4IHJhdyBzaGEyNTYiKQo+ICtudnRlc3RzKz0o
Im52aW5kZXggdHBtMmtleSBzaGEyNTYiKQo+ICtpZiBbICIke3dpdGhfc2hhMzg0fSIgPSAidHJ1
ZSIgXTsgdGhlbgo+ICsgICAgbnZ0ZXN0cys9KCJwZXJzaXN0ZW50IHJhdyBzaGEzODQiKQo+ICsg
ICAgbnZ0ZXN0cys9KCJudmluZGV4IHRwbTJrZXkgc2hhMzg0IikKPiArZmkKPiAgIAo+ICAgZm9y
IGkgaW4gIiR7IW52dGVzdHNbQF19IjsgZG8KPiAgICAgICB0cG0yX3NlYWxfdW5zZWFsX252ICR7
bnZ0ZXN0c1skaV19IHx8IHJldD0kPwoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
