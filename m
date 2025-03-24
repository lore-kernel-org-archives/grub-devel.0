Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A0A85C36002
	for <grub-devel@archiver.kernel.org>; Mon, 24 Mar 2025 14:35:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1twiti-0005OT-BF; Mon, 24 Mar 2025 10:35:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1twitc-0005Ll-NL
 for grub-devel@gnu.org; Mon, 24 Mar 2025 10:35:21 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1twita-0001vq-GQ
 for grub-devel@gnu.org; Mon, 24 Mar 2025 10:35:20 -0400
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 52O6oQTM010705;
 Mon, 24 Mar 2025 14:35:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=WQDrqw
 92BAZGxciKtNNN+Thhsx8KbbLGS3Nux32biMs=; b=V7o0yxdXoY3gx4QWjvYbiZ
 05Fn8dNoCxFVgXfwnJ4xgnrpFxqfNh9chNAl0jCaYzxs6RupEZ4pIMHvuWWQSQ8e
 nYPNS77bhG8hQopYdy67KbipMMY/tWKE058VzNnkVnFMeMQrc+pHqoBg3enmRToV
 ejrJTIu49bMHL+zSJfUjm4TvHT/0sPyQXcfA1J4jZWiYsIst/6YJaw++Gk3JgYtC
 zxuL4g1rnsRSyXZLsZbjXv8dsrdFfFXL3Ir1sfZI+lnVNem8llvidPLnLZ1n/5/B
 XY7BJYpN/wosV1VenThxCEl1dv9zlYg7iDuUyStaonMPMWDocac5MQKb86sNIM/A
 ==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 45jpfwvkdj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 24 Mar 2025 14:35:16 +0000 (GMT)
Received: from m0360072.ppops.net (m0360072.ppops.net [127.0.0.1])
 by pps.reinject (8.18.0.8/8.18.0.8) with ESMTP id 52OE3c8Z032193;
 Mon, 24 Mar 2025 14:35:15 GMT
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 45jpfwvkde-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 24 Mar 2025 14:35:15 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 52OCZZNq012245;
 Mon, 24 Mar 2025 14:35:15 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 45j91kxj6f-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 24 Mar 2025 14:35:15 +0000
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com
 [10.39.53.231])
 by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 52OEZEkQ32572138
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 24 Mar 2025 14:35:14 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D3A5658050;
 Mon, 24 Mar 2025 14:35:14 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A29E158045;
 Mon, 24 Mar 2025 14:35:13 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 24 Mar 2025 14:35:13 +0000 (GMT)
Message-ID: <69b97baa-3422-4198-a65d-2b8a7245c028@linux.ibm.com>
Date: Mon, 24 Mar 2025 10:35:13 -0400
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 09/12] tests/tpm2_key_protector_test: Reset 'ret' on
 fail
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 Michael Chang <mchang@suse.com>, patrick.colp@oracle.com,
 jejb@linux.ibm.com, Glenn Washburn <development@efficientek.com>
References: <20250321075908.10523-1-glin@suse.com>
 <20250321075908.10523-10-glin@suse.com>
 <CAEaD8JN6U_Zk2XoLWw4ppFnwyoKU+jrXm7oekzvpByTddGbE0w@mail.gmail.com>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <CAEaD8JN6U_Zk2XoLWw4ppFnwyoKU+jrXm7oekzvpByTddGbE0w@mail.gmail.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: wL9CntLInJkWWmY5XE3oHm2h7v_dHv15
X-Proofpoint-GUID: 01lp1Ai2qKnAmFGBlI-_qAl8ZdkIJ7Fd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1093,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-03-24_04,2025-03-21_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 mlxlogscore=999 bulkscore=0
 mlxscore=0 priorityscore=1501 impostorscore=0 malwarescore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 phishscore=0 adultscore=0
 clxscore=1015 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2502280000 definitions=main-2503240105
Received-SPF: pass client-ip=148.163.158.5; envelope-from=stefanb@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=0.001, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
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

CgpPbiAzLzI0LzI1IDEwOjI5IEFNLCBWbGFkaW1pciAncGhjb2RlcicgU2VyYmluZW5rbyB3cm90
ZToKPiBJcyB0aGVyZSBhIHJpc2sgaGVyZSBvZiBtaXNzaW5nIHRoZSBmYWlsdXJlcz8gSXQncyBj
b21tb24gdGhhdCBubyBvbmUgCj4gbG9va3MgYXQgdGhlIG91dHB1dCB1bmxlc3MgaXQgY2F1c2Vz
IGEgZmFpbGVkIGJ1aWxkIG9uIHNvbWUgQ0kvQ0QgTGUgCgpHb29kIHBvaW50LiBNYXliZSB0aGUg
dGVzdCBzY3JpcHQgc2hvdWxkIHJldHVybiAnMScgd2hlbiBhIHNpbmdsZSBlcnJvciAKb2NjdXJy
ZWQgYnV0IHJ1biBhbGwgdGVzdHMgbmV2ZXJ0aGVsZXNzPwoKPiB2ZW4uIDIxIG1hcnMgMjAyNSwg
MTE64oCKMDEsIEdhcnkgTGluIHZpYSBHcnViLWRldmVsIDxncnViLWRldmVsQOKAimdudS7igIog
Cj4gb3JnPiBhIMOpY3JpdMKgOiBSZXNldCAncmV0Jwo+IAo+IElzIHRoZXJlIGEgcmlzayBoZXJl
IG9mIG1pc3NpbmcgdGhlIGZhaWx1cmVzPyBJdCdzIGNvbW1vbiB0aGF0IG5vIG9uZSAKPiBsb29r
cyBhdCB0aGUgb3V0cHV0IHVubGVzcyBpdCBjYXVzZXMgYSBmYWlsZWQgYnVpbGQgb24gc29tZSBD
SS9DRAo+IAo+IExlIHZlbi4gMjEgbWFycyAyMDI1LCAxMTowMSwgR2FyeSBMaW4gdmlhIEdydWIt
ZGV2ZWwgPGdydWItZGV2ZWxAZ251Lm9yZyAKPiA8bWFpbHRvOmdydWItZGV2ZWxAZ251Lm9yZz4+
IGEgw6ljcml0wqA6Cj4gCj4gICAgIFJlc2V0ICdyZXQnIHRvIDAgd2hlbiBhIHRlc3QgY2FzZSBm
YWlscyBzbyB0aGF0IHRoZSBvdGhlciB0ZXN0IGNhc2VzCj4gICAgIGNvdWxkIGNvbnRpbnVlLgo+
IAo+ICAgICBTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbSA8bWFpbHRvOmds
aW5Ac3VzZS5jb20+Pgo+ICAgICAtLS0KPiAgICAgIMKgdGVzdHMvdHBtMl9rZXlfcHJvdGVjdG9y
X3Rlc3QuaW4gPGh0dHA6Ly8KPiAgICAgdHBtMl9rZXlfcHJvdGVjdG9yX3Rlc3QuaW4+IHwgMiAr
Kwo+ICAgICAgwqAxIGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspCj4gCj4gICAgIGRpZmYg
LS1naXQgYS90ZXN0cy90cG0yX2tleV9wcm90ZWN0b3JfdGVzdC5pbiA8aHR0cDovLwo+ICAgICB0
cG0yX2tleV9wcm90ZWN0b3JfdGVzdC5pbj4gYi90ZXN0cy90cG0yX2tleV9wcm90ZWN0b3JfdGVz
dC5pbgo+ICAgICA8aHR0cDovL3RwbTJfa2V5X3Byb3RlY3Rvcl90ZXN0LmluPgo+ICAgICBpbmRl
eCAwNzQ3N2JhMmEuLjBkMTExNWUwMiAxMDA2NDQKPiAgICAgLS0tIGEvdGVzdHMvdHBtMl9rZXlf
cHJvdGVjdG9yX3Rlc3QuaW4gPGh0dHA6Ly8KPiAgICAgdHBtMl9rZXlfcHJvdGVjdG9yX3Rlc3Qu
aW4+Cj4gICAgICsrKyBiL3Rlc3RzL3RwbTJfa2V5X3Byb3RlY3Rvcl90ZXN0LmluIDxodHRwOi8v
Cj4gICAgIHRwbTJfa2V5X3Byb3RlY3Rvcl90ZXN0LmluPgo+ICAgICBAQCAtMjkxLDYgKzI5MSw3
IEBAIGZvciBpIGluICIkeyFzcmt0ZXN0c1tAXX0iOyBkbwo+ICAgICAgwqAgwqAgwqAgwqAgwqBl
Y2hvICJUUE0yIFske3Nya3Rlc3RzWyRpXX1dOiBQQVNTIgo+ICAgICAgwqAgwqAgwqBlbGlmIFsg
IiR7cmV0fSIgLWVxIDEgXTsgdGhlbgo+ICAgICAgwqAgwqAgwqAgwqAgwqBlY2hvICJUUE0yIFsk
e3Nya3Rlc3RzWyRpXX1dOiBGQUlMIgo+ICAgICArwqAgwqAgwqAgwqByZXQ9MAo+ICAgICAgwqAg
wqAgwqBlbHNlCj4gICAgICDCoCDCoCDCoCDCoCBlY2hvICJVbmV4cGVjdGVkIGZhaWx1cmUgWyR7
c3JrdGVzdHNbJGldfV0iID4mMgo+ICAgICAgwqAgwqAgwqAgwqAgZXhpdCAke3JldH0KPiAgICAg
QEAgLTMwMyw2ICszMDQsNyBAQCBpZiBbICIke3JldH0iIC1lcSAwIF07IHRoZW4KPiAgICAgIMKg
IMKgIMKgZWNobyAiVFBNMiBbTlYgSW5kZXhdOiBQQVNTIgo+ICAgICAgwqBlbGlmIFsgIiR7cmV0
fSIgLWVxIDEgXTsgdGhlbgo+ICAgICAgwqAgwqAgwqBlY2hvICJUUE0yIFtOViBJbmRleF06IEZB
SUwiCj4gICAgICvCoCDCoCByZXQ9MAo+ICAgICAgwqBlbHNlCj4gICAgICDCoCDCoCDCoGVjaG8g
IlVuZXhwZWN0ZWQgZmFpbHVyZSBbTlYgaW5kZXhdIiA+JjIKPiAgICAgIMKgIMKgIMKgZXhpdCAk
e3JldH0KPiAgICAgLS0gCj4gICAgIDIuNDMuMAo+IAo+IAo+ICAgICBfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwo+ICAgICBHcnViLWRldmVsIG1haWxpbmcg
bGlzdAo+ICAgICBHcnViLWRldmVsQGdudS5vcmcgPG1haWx0bzpHcnViLWRldmVsQGdudS5vcmc+
Cj4gICAgIGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwg
PGh0dHBzOi8vCj4gICAgIGxpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Pgo+IAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
