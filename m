Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 46FCEC36002
	for <grub-devel@archiver.kernel.org>; Mon, 24 Mar 2025 14:20:43 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1twif2-0000gd-LY; Mon, 24 Mar 2025 10:20:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1twieq-0000eY-CL
 for grub-devel@gnu.org; Mon, 24 Mar 2025 10:20:05 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1twien-0006vH-Mf
 for grub-devel@gnu.org; Mon, 24 Mar 2025 10:20:03 -0400
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 52O3k25p013576;
 Mon, 24 Mar 2025 14:19:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=a/3cdv
 c6HGIODkv+28Jd+xjfUvmZrIL9qPscmAxfKec=; b=Fc3Xgsyiftaww/wpSuSxqg
 VIJ+nFNr1O9EN7lF8KfHUcu/0Iokm3/Ur46sKuVqu/OfB7CUn9UtQXz3ZpZJbL0m
 ZWTXnNNAckQeinhvEYDhYK5HIKzqSwou/WoLRWv+BtD7LHUVPLSVXpLxxoTuH6oL
 V1wR5yrlg0lKuZ7Q0C5vgzgIUBt7pRZ3TmH/wgHDn2Xk8nTwaN3VgSjcaJXKNi9j
 F+YOG9ygw7lqQk5aThCEYz51Bh2w5x5MyM7DJKzTcP3RzrZKjC2+F1Kzv0FfcfSz
 HgOVQrLe+NZoRJAnAcJuNGfbPA0qwU9x6d2Y1eHmLT8uw4EsVaL9CxM2PDD2qSQg
 ==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 45jys92xth-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 24 Mar 2025 14:19:57 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 52OD4Sl6012359;
 Mon, 24 Mar 2025 14:19:56 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 45j91kxgkb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 24 Mar 2025 14:19:55 +0000
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com
 [10.39.53.231])
 by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 52OEJtOs32637590
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 24 Mar 2025 14:19:55 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id E1AC858052;
 Mon, 24 Mar 2025 14:19:54 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 20E1558050;
 Mon, 24 Mar 2025 14:19:54 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 24 Mar 2025 14:19:54 +0000 (GMT)
Message-ID: <791b95bb-0492-4679-bf54-1d35d7e927b6@linux.ibm.com>
Date: Mon, 24 Mar 2025 10:19:53 -0400
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 10/12] tests/tpm2_key_protector_test: Add more NV index
 mode tests
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 mchang@suse.com, patrick.colp@oracle.com, jejb@linux.ibm.com,
 Glenn Washburn <development@efficientek.com>
References: <20250321075908.10523-1-glin@suse.com>
 <20250321075908.10523-11-glin@suse.com>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20250321075908.10523-11-glin@suse.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: iE5RYnfFF2mrOe2EjYXoxubk9Snbo1ce
X-Proofpoint-GUID: iE5RYnfFF2mrOe2EjYXoxubk9Snbo1ce
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1093,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-03-24_04,2025-03-21_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0
 phishscore=0 bulkscore=0 spamscore=0 mlxlogscore=999 priorityscore=1501
 lowpriorityscore=0 mlxscore=0 adultscore=0 impostorscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.19.0-2502280000
 definitions=main-2503240101
Received-SPF: pass client-ip=148.163.156.1; envelope-from=stefanb@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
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

CgpPbiAzLzIxLzI1IDM6NTkgQU0sIEdhcnkgTGluIHZpYSBHcnViLWRldmVsIHdyb3RlOgo+IFR3
byBtb3JlIE5WIGluZGV4IHRlc3QgY2FzZXMgYXJlIGFkZGVkIHRvIHRlc3Qga2V5IHNlYWxpbmcg
YW5kCj4gdW5zZWFsaW5nIHdpdGggdGhlIE5WIGluZGV4IGhhbmRsZSAweDEwMDAwMDAuCj4gCj4g
U2lnbmVkLW9mZi1ieTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+Cj4gLS0tCj4gICB0ZXN0cy90
cG0yX2tleV9wcm90ZWN0b3JfdGVzdC5pbiB8IDU1ICsrKysrKysrKysrKysrKysrKysrKystLS0t
LS0tLS0tCj4gICAxIGZpbGUgY2hhbmdlZCwgMzkgaW5zZXJ0aW9ucygrKSwgMTYgZGVsZXRpb25z
KC0pCj4gCj4gZGlmZiAtLWdpdCBhL3Rlc3RzL3RwbTJfa2V5X3Byb3RlY3Rvcl90ZXN0LmluIGIv
dGVzdHMvdHBtMl9rZXlfcHJvdGVjdG9yX3Rlc3QuaW4KPiBpbmRleCAwZDExMTVlMDIuLjFiYTcw
YTNkNSAxMDA2NDQKPiAtLS0gYS90ZXN0cy90cG0yX2tleV9wcm90ZWN0b3JfdGVzdC5pbgo+ICsr
KyBiL3Rlc3RzL3RwbTJfa2V5X3Byb3RlY3Rvcl90ZXN0LmluCj4gQEAgLTIyNiw3ICsyMjYsMjMg
QEAgRU9GCj4gICB9Cj4gICAKPiAgIHRwbTJfc2VhbF91bnNlYWxfbnYoKSB7Cj4gLSAgICBudl9p
bmRleD0iMHg4MTAwMDAwMCIKPiArICAgIGhhbmRsZV90eXBlPSIkMSIKPiArICAgIGtleV90eXBl
PSIkMiIKPiArCj4gKyAgICBleHRyYV9vcHQ9IiIKPiArICAgIGV4dHJhX2dydWJfb3B0PSIiCj4g
Kwo+ICsgICAgaWYgWyAiJGhhbmRsZV90eXBlIiA9PSAibnZpbmRleCIgXTsgdGhlbgoKU2hvdWxk
IGJlIHNpbmdsZSAnPScuCgo+ICsJbnZfaW5kZXg9IjB4MTAwMDAwMCIKPiArICAgIGVsc2UKPiAr
CW52X2luZGV4PSIweDgxMDAwMDAwIgo+ICsgICAgZmkKPiArCj4gKyAgICBpZiBbICIka2V5X3R5
cGUiID09ICJ0cG0ya2V5IiBdOyB0aGVuCgpTYW1lIGhlcmUuCgo+ICsJZXh0cmFfb3B0PSItLXRw
bTJrZXkiCj4gKyAgICBlbHNlCj4gKwlleHRyYV9ncnViX29wdD0iLS1wY3JzPTAsMSIKPiArICAg
IGZpCj4gICAKPiAgICAgICBncnViX2NmZz0ke3RwbTJ0ZXN0ZGlyfS90ZXN0Y2FzZS5jZmcKPiAg
IAo+IEBAIC0yNDcsNyArMjYzLDcgQEAgdHBtMl9zZWFsX3Vuc2VhbF9udigpIHsKPiAgICAgICAj
IFdyaXRlIHRoZSBUUE0gdW5zZWFsaW5nIHNjcmlwdAo+ICAgICAgIGNhdCA+ICR7Z3J1Yl9jZmd9
IDw8RU9GCj4gICBsb29wYmFjayBsdWtzIChob3N0KSR7bHVrc2ZpbGV9Cj4gLXRwbTJfa2V5X3By
b3RlY3Rvcl9pbml0IC0tbW9kZT1udiAtLW52aW5kZXg9JHtudl9pbmRleH0gLS1wY3JzPTAsMQo+
ICt0cG0yX2tleV9wcm90ZWN0b3JfaW5pdCAtLW1vZGU9bnYgLS1udmluZGV4PSR7bnZfaW5kZXh9
ICR7ZXh0cmFfZ3J1Yl9vcHR9Cj4gICBpZiBjcnlwdG9tb3VudCAtYSAtLXByb3RlY3RvciB0cG0y
OyB0aGVuCj4gICAgICAgY2F0IChjcnlwdG8wKSsxCj4gICBmaQo+IEBAIC0yODgsMjYgKzMwNCwz
MyBAQCBzcmt0ZXN0cys9KCJFQ0MgdHJhbnNpZW50IGZhbGxiYWNrX3NyayIpCj4gICBmb3IgaSBp
biAiJHshc3JrdGVzdHNbQF19IjsgZG8KPiAgICAgICB0cG0yX3NlYWxfdW5zZWFsICR7c3JrdGVz
dHNbJGldfSB8fCByZXQ9JD8KPiAgICAgICBpZiBbICIke3JldH0iIC1lcSAwIF07IHRoZW4KPiAt
ICAgICAgICBlY2hvICJUUE0yIFske3Nya3Rlc3RzWyRpXX1dOiBQQVNTIgo+ICsJZWNobyAiVFBN
MiBbU1JLXVske3Nya3Rlc3RzWyRpXX1dOiBQQVNTIgo+ICAgICAgIGVsaWYgWyAiJHtyZXR9IiAt
ZXEgMSBdOyB0aGVuCj4gLSAgICAgICAgZWNobyAiVFBNMiBbJHtzcmt0ZXN0c1skaV19XTogRkFJ
TCIKPiArCWVjaG8gIlRQTTIgW1NSS11bJHtzcmt0ZXN0c1skaV19XTogRkFJTCIKPiAgIAlyZXQ9
MAo+ICAgICAgIGVsc2UKPiAtCWVjaG8gIlVuZXhwZWN0ZWQgZmFpbHVyZSBbJHtzcmt0ZXN0c1sk
aV19XSIgPiYyCj4gKwllY2hvICJVbmV4cGVjdGVkIGZhaWx1cmUgW1NSS11bJHtzcmt0ZXN0c1sk
aV19XSIgPiYyCj4gICAJZXhpdCAke3JldH0KPiAgICAgICBmaQo+ICAgZG9uZQo+ICAgCj4gLSMg
VGVzdGNhc2UgZm9yIE5WIGluZGV4IG1vZGUKPiAtdHBtMl9zZWFsX3Vuc2VhbF9udiB8fCByZXQ9
JD8KPiAtaWYgWyAiJHtyZXR9IiAtZXEgMCBdOyB0aGVuCj4gLSAgICBlY2hvICJUUE0yIFtOViBJ
bmRleF06IFBBU1MiCj4gLWVsaWYgWyAiJHtyZXR9IiAtZXEgMSBdOyB0aGVuCj4gLSAgICBlY2hv
ICJUUE0yIFtOViBJbmRleF06IEZBSUwiCj4gLSAgICByZXQ9MAo+IC1lbHNlCj4gLSAgICBlY2hv
ICJVbmV4cGVjdGVkIGZhaWx1cmUgW05WIGluZGV4XSIgPiYyCj4gLSAgICBleGl0ICR7cmV0fQo+
IC1maQo+ICsjIFRlc3RjYXNlcyBmb3IgTlYgaW5kZXggbW9kZQo+ICtkZWNsYXJlIC1hIG52dGVz
dHM9KCkKPiArbnZ0ZXN0cys9KCJwZXJzaXN0ZW50IHJhdyIpCj4gK252dGVzdHMrPSgibnZpbmRl
eCByYXciKQo+ICtudnRlc3RzKz0oIm52aW5kZXggdHBtMmtleSIpCj4gKwo+ICtmb3IgaSBpbiAi
JHshbnZ0ZXN0c1tAXX0iOyBkbwo+ICsgICAgdHBtMl9zZWFsX3Vuc2VhbF9udiAke252dGVzdHNb
JGldfSB8fCByZXQ9JD8KPiArICAgIGlmIFsgIiR7cmV0fSIgLWVxIDAgXTsgdGhlbgo+ICsJZWNo
byAiVFBNMiBbTlYgSW5kZXhdWyR7bnZ0ZXN0c1skaV19XTogUEFTUyIKPiArICAgIGVsaWYgWyAi
JHtyZXR9IiAtZXEgMSBdOyB0aGVuCj4gKwllY2hvICJUUE0yIFtOViBJbmRleF1bJHtudnRlc3Rz
WyRpXX1dOiBGQUlMIgo+ICsJcmV0PTAKPiArICAgIGVsc2UKPiArCWVjaG8gIlVuZXhwZWN0ZWQg
ZmFpbHVyZSBbTlYgaW5kZXhdWyR7bnZ0ZXN0c1skaV19XSIgPiYyCj4gKwlleGl0ICR7cmV0fQo+
ICsgICAgZmkKPiArZG9uZQo+ICAgCj4gICBleGl0IDAKCldpdGggdGhlIGFib3ZlIDIgZml4ZXM6
CgpSZXZpZXdlZC1ieTogU3RlZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgoKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
