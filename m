Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 01B56D59F7C
	for <grub-devel@archiver.kernel.org>; Wed,  6 Nov 2024 23:49:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t8plj-0005US-Db; Wed, 06 Nov 2024 18:48:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1t8plh-0005UG-W0
 for grub-devel@gnu.org; Wed, 06 Nov 2024 18:48:58 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1t8plf-0005oE-Qz
 for grub-devel@gnu.org; Wed, 06 Nov 2024 18:48:57 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 4A6Nejxr022391;
 Wed, 6 Nov 2024 23:48:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=UWk9dl
 GJmVlVg1uGzJ36dVHvzjqdzH9LV7+S+v9uAQU=; b=GzEtxmgb7L05DQUjNhLjN/
 xeHGBS7zMcrSpibGrnStqQ2xpYhOCdeCJVwRMUIfJwXwwqIcTaKAfiOruUjNhVBL
 5P9it+yyXLclhEvR3Up+TfuDTAtmtR9Emvo4wTbtltPd3LIWoHYUBu1sZmjAnsJj
 CayUbnmWb0FYS5pl+u+p4fy0wMTnoA/f9+oJRNKQRbewk8AUflu4UJ4ccNw37e6R
 gGxVBdb3mZbVq8phpsUsx+1pnovYYa5A1ntrxscqULzbT2x55exlQrwHPh49cXId
 0eK0ghelt335Depzy7svemFp69NJOVDlTai0sVVgYJknmmKCwoZ++hbudJa9TIUg
 ==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 42rjb0r1av-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 06 Nov 2024 23:48:50 +0000 (GMT)
Received: from m0353729.ppops.net (m0353729.ppops.net [127.0.0.1])
 by pps.reinject (8.18.0.8/8.18.0.8) with ESMTP id 4A6NmoVr007602;
 Wed, 6 Nov 2024 23:48:50 GMT
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 42rjb0r1at-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 06 Nov 2024 23:48:50 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 4A6NiDVu008453;
 Wed, 6 Nov 2024 23:48:49 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 42nywm0ghh-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 06 Nov 2024 23:48:49 +0000
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com
 [10.241.53.103])
 by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 4A6Nmmw751642762
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 6 Nov 2024 23:48:48 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 55F4458062;
 Wed,  6 Nov 2024 23:48:48 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 6BBA358052;
 Wed,  6 Nov 2024 23:48:47 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed,  6 Nov 2024 23:48:47 +0000 (GMT)
Message-ID: <7453827a-e6d0-4a5c-a03c-4324511cfdb5@linux.ibm.com>
Date: Wed, 6 Nov 2024 18:48:46 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v21 33/33] docs: Document TPM2 key protector
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Vladimir Serbinenko <phcoder@gmail.com>
References: <20241104073208.8692-1-glin@suse.com>
 <20241104073208.8692-34-glin@suse.com>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20241104073208.8692-34-glin@suse.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: A5o4G2CJ0fwHLbhis0xlAruALXXkK5aU
X-Proofpoint-GUID: tjxkIlhvDfVe8Bb-uUL2hHKhKhv_dXbl
X-Proofpoint-UnRewURL: 0 URL was un-rewritten
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-15_01,2024-10-11_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 mlxlogscore=926
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 mlxscore=0 priorityscore=1501 malwarescore=0
 bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2409260000 definitions=main-2411060182
Received-SPF: pass client-ip=148.163.156.1; envelope-from=stefanb@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

CgpPbiAxMS80LzI0IDI6MzIgQU0sIEdhcnkgTGluIHZpYSBHcnViLWRldmVsIHdyb3RlOgo+IFVw
ZGF0ZSB0aGUgdXNlciBtYW51YWwgdG8gYWRkcmVzcyBUUE0yIGtleSBwcm90ZWN0b3IgaW5jbHVk
aW5nIHRoZSB0d28KPiByZWxhdGVkIGNvbW1hbmRzLCB0cG0yX2tleV9wcm90ZWN0b3JfaW5pdCBh
bmQgdHBtMl9rZXlfcHJvdGVjdG9yX2NsZWFyLAo+IGFuZCB0aGUgdXNlci1zcGFjZSB1dGlsaXR5
OiBncnViLXByb3RlY3QuCj4gCj4gU2lnbmVkLW9mZi1ieTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5j
b20+Cj4gLS0tCgo+ICtAZXhhbXBsZQo+ICsjIEBrYmR7ZGQgaWY9L2Rldi91cmFuZG9tIG9mPWx1
a3Mua2V5IGJzPTEgY291bnQ9MTI4fQo+ICsjIEBrYmR7Y3J5cHRzZXR1cCBsdWtzQWRkS2V5IC9k
ZXYvc2RhMiBsdWtzLmtleSAtLXBia2RmPXBia2RmMiAtLWhhc2g9c2hhNTEyfQo+ICtAZW5kIGV4
YW1wbGUKPiArCj4gK0BzdWJzZWN0aW9uIFNSSyBtb2RlCj4gKwo+ICtUbyB1bmxvY2sgdGhlIHBh
cnRpdGlvbiB3aXRoIFNSSyBtb2RlLCBhc3N1bWUgdGhhdCB0aGUgc2VhbGVkIGtleSBpcyBpbgo+
ICtAZmlsZXsoaGQwLGdwdDEpL2VmaS9ncnViL3NlYWxlZC50cG19LCB0aGUgZm9sbG93aW5nIEdS
VUIgY29tbWFuZHMKPiArdW5zZWFsIHRoZSBkaXNrIGtleSB3aXRoIFNSSyBtb2RlIGFuZCBzdXBw
bHkgaXQgdG8gQGNvbW1hbmR7Y3J5cHRvbW91bnR9Lgo+ICsKPiArQGV4YW1wbGUKPiArZ3J1Yj4g
QGtiZHt0cG0yX2tleV9wcm90ZWN0b3JfaW5pdCAtLWtleWZpbGU9KGhkMCxncHQxKS9lZmkvZ3J1
Yi9zZWFsZWQudHBtfQo+ICtncnViPiBAa2Jke2NyeXB0b21vdW50IC11IDxVVUlEPiAtUCB0cG0y
fQo+ICtAZW5kIGV4YW1wbGUKCllvdSBtYXkgYWxzbyB3YW50IHRvIGdpdmUgYW4gZXhhbXBsZSB3
aXRoIC0tdHBtMmtleT0gYmVjYXVzZSBpdCB3aWxsIGdvIAphbG9uZyB3aXRoIHRoZSBncnViLXBy
b3RlY3QgLS10cG0ya2V5IG9wdGlvbiB0aGF0IHlvdSBzaG93LiBBbmQgeW91IG1heSAKd2FudCB0
byBwb2ludCB0aGF0IG91dCB0byB0aGUgdXNlciBvbmUgd2hlbiBzaG93aW5nIGdydWItcHJvdGVj
dCB3aXRoIAotLXRwbTJrZXksIGJlY2F1c2Ugb3RoZXJ3aXNlIHRoZSBrZXkgY3JlYXRlZCBieSBn
cnViLXByb3RlY3QgLS10cG0ya2V5IApjYW5ub3QgYmUgcmVhZCBzaW5jZSB0aGUga2V5IGZvcm1h
dHMgKHRoZXJlIGFyZSAyIGtleSBmb3JtYXRzKSBkbyBub3QgCm1hdGNoIGFuZCB5b3UnZCBuZWVk
IHNvbWUgc29ydCBvZiB0cm91YmxlIHNob290aW5nIHNlY3Rpb24uLi4KCkZvciBteSB0ZXN0cyBv
biBwcGM2NCBJIGhhdmUgYmVlbiB1c2luZyB0aGlzIGhlcmUgb24gTGludXg6CgpzdWRvIGdydWIt
cHJvdGVjdCBcCgktLWFjdGlvbj1hZGQgXAoJLS1wcm90ZWN0b3I9dHBtMiBcCgktLXRwbTItcGNy
cz0xLDIsMyBcCgktLXRwbTJrZXkgXAoJLS10cG0yLWtleWZpbGU9bHVrcy5rZXkgXAoJLS10cG0y
LW91dGZpbGU9L2Jvb3QvZ3J1Yi9zZWFsZWQudHBtIFwKCS0tdHBtMi1hc3ltbWV0cmljPVJTQTIw
NDgKCmFuZCB0aGlzIGhlcmUgaW4gZ3J1Yi5jZmc6CgogICAgICAgICBpbnNtb2Qga2V5X3Byb3Rl
Y3RvcgogICAgICAgICBpbnNtb2QgbHVrczIKCiAgICAgICAgIHRwbTJfa2V5X3Byb3RlY3Rvcl9p
bml0IAotLXRwbTJrZXk9KGllZWUxMjc1L2Rpc2ssZ3B0MikvZ3J1Yi9zZWFsZWQudHBtCiAgICAg
ICAgIGNyeXB0b21vdW50IC11IDNmZTUzM2VlLWQxY2MtNDY0ZC04MWRjLTI4MThlNzkzOWZjOSAt
UCB0cG0yCgoKdGhpcyBoZXJlIG9uIFJIRUwgb24gcFNlcmllcyBwYXJ0aXRpb246CgoJdHBtMl9r
ZXlfcHJvdGVjdG9yX2luaXQgCi0tdHBtMmtleT0oaWVlZTEyNzUvL3ZkZXZpY2Uvdi1zY3NpQDMw
MDAwMDZiL2Rpc2tAODEwMDAwMDAwMDAwMDAwMCxtc2RvczIpL2dydWIyL3NlYWxlZC50cG0KCj4g
Kwo+ICtUaGVyZSBhcmUgdHdvIHByb2dyYW1zIHRvIGNyZWF0ZSB0aGUgc2VhbGVkIGtleSBmb3Ig
U1JLIG1vZGU6IEBjb21tYW5ke2dydWItcHJvdGVjdH0KPiArYW5kIEBjb21tYW5ke3Bjci1vcmFj
bGV9IChAdXJse2h0dHBzOi8vZ2l0aHViLmNvbS9va2lyY2gvcGNyLW9yYWNsZX0pLgo+ICsKPiAr
VGhlIGZvbGxvd2luZyBzYW1wbGUgY29tbWFuZCB1c2VzIEBjb21tYW5ke2dydWItcHJvdGVjdH0g
dG8gc2VhbCB0aGUgcmFuZG9tCj4gK2tleSwgQGZpbGV7bHVrcy5rZXl9LCB3aXRoIFBDUiAwLCAy
LCA0IGFuZCA3IGluIFRQTSAyLjAgS2V5IEZpbGUgZm9ybWF0Lgo+ICsKPiArQGV4YW1wbGUKPiAr
QGdyb3VwCj4gKyMgQGtiZHtncnViLXByb3RlY3QgLS1hY3Rpb249YWRkIFwKPiArICAgICAgICAg
ICAgICAgLS1wcm90ZWN0b3I9dHBtMiBcCj4gKyAgICAgICAgICAgICAgIC0tdHBtMi1wY3JzPTAs
Miw0LDcgXAo+ICsgICAgICAgICAgICAgICAtLXRwbTJrZXkgXAo+ICsgICAgICAgICAgICAgICAt
LXRwbTIta2V5ZmlsZT1sdWtzLmtleSBcCj4gKyAgICAgICAgICAgICAgIC0tdHBtMi1vdXRmaWxl
PS9ib290L2VmaS9lZmkvZ3J1Yi9zZWFsZWQudHBtfQo+ICtAZW5kIGdyb3VwCj4gK0BlbmQgZXhh
bXBsZQo+ICsKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
