Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 204C2C36002
	for <grub-devel@archiver.kernel.org>; Mon, 24 Mar 2025 13:48:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1twiAB-0003Un-OB; Mon, 24 Mar 2025 09:48:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1twiA6-0003UN-0t
 for grub-devel@gnu.org; Mon, 24 Mar 2025 09:48:18 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1twiA4-0002bN-78
 for grub-devel@gnu.org; Mon, 24 Mar 2025 09:48:17 -0400
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 52O9ai9P014374;
 Mon, 24 Mar 2025 13:48:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=4IgFHq
 LdNeN/81vY8GffzXza9gkivY3Ls1B1TO0Ev3A=; b=qklJwnM6TWOhFjH8j2dYNL
 EYaFF/X7lEoccjDyW6u8lW5fFRabjELsc8Ii+EcymEd9gv2jn5CXYjKtap+jk/Kb
 FzSIxTaDUaJYcYWIWqrlRdw6UtULnQRFmpXcs3b3sk6Al6FNGXGI0p+72ZsbsGzv
 GSXyup8Awn0CdMvIkXmhBtcDkpH73sLf6YOlrBBmh6QgpIYfiIDZOzm2rir8TSw0
 EkADIZNTLX8bDLmCph/1+6GYp9mdNegU9tEw4M9KJs8OYbMevVM6VCXCcek8xfl6
 2qZvBgnfWcr9aef2klT19Z3grj1V+uMbPSVzDLK3fVlU2i715sCMBUOhMrF1/vXQ
 ==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 45jsh03u0q-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 24 Mar 2025 13:48:12 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 52O9mBhJ005865;
 Mon, 24 Mar 2025 13:48:11 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 45ja8263x8-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 24 Mar 2025 13:48:11 +0000
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com
 [10.39.53.231])
 by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 52ODmBDu64881086
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 24 Mar 2025 13:48:11 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id E0D1758045;
 Mon, 24 Mar 2025 13:48:10 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 5106058052;
 Mon, 24 Mar 2025 13:48:10 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 24 Mar 2025 13:48:10 +0000 (GMT)
Message-ID: <64aabedc-dd24-4b1a-9c55-bd7daf78d6ef@linux.ibm.com>
Date: Mon, 24 Mar 2025 09:48:09 -0400
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 09/12] tests/tpm2_key_protector_test: Reset 'ret' on
 fail
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 mchang@suse.com, patrick.colp@oracle.com, jejb@linux.ibm.com,
 Glenn Washburn <development@efficientek.com>
References: <20250321075908.10523-1-glin@suse.com>
 <20250321075908.10523-10-glin@suse.com>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20250321075908.10523-10-glin@suse.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: fjSf29k0gE6ds7ZPBmQYdoQNDSKxGMTU
X-Proofpoint-GUID: fjSf29k0gE6ds7ZPBmQYdoQNDSKxGMTU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1093,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-03-24_04,2025-03-21_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0
 mlxlogscore=972 suspectscore=0 lowpriorityscore=0 spamscore=0
 priorityscore=1501 bulkscore=0 clxscore=1011 malwarescore=0
 impostorscore=0 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2502280000 definitions=main-2503240097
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

CgpPbiAzLzIxLzI1IDM6NTkgQU0sIEdhcnkgTGluIHZpYSBHcnViLWRldmVsIHdyb3RlOgo+IFJl
c2V0ICdyZXQnIHRvIDAgd2hlbiBhIHRlc3QgY2FzZSBmYWlscyBzbyB0aGF0IHRoZSBvdGhlciB0
ZXN0IGNhc2VzCj4gY291bGQgY29udGludWUuCj4gCj4gU2lnbmVkLW9mZi1ieTogR2FyeSBMaW4g
PGdsaW5Ac3VzZS5jb20+Cj4gLS0tCj4gICB0ZXN0cy90cG0yX2tleV9wcm90ZWN0b3JfdGVzdC5p
biB8IDIgKysKPiAgIDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKykKPiAKPiBkaWZmIC0t
Z2l0IGEvdGVzdHMvdHBtMl9rZXlfcHJvdGVjdG9yX3Rlc3QuaW4gYi90ZXN0cy90cG0yX2tleV9w
cm90ZWN0b3JfdGVzdC5pbgo+IGluZGV4IDA3NDc3YmEyYS4uMGQxMTE1ZTAyIDEwMDY0NAo+IC0t
LSBhL3Rlc3RzL3RwbTJfa2V5X3Byb3RlY3Rvcl90ZXN0LmluCj4gKysrIGIvdGVzdHMvdHBtMl9r
ZXlfcHJvdGVjdG9yX3Rlc3QuaW4KPiBAQCAtMjkxLDYgKzI5MSw3IEBAIGZvciBpIGluICIkeyFz
cmt0ZXN0c1tAXX0iOyBkbwo+ICAgICAgICAgICBlY2hvICJUUE0yIFske3Nya3Rlc3RzWyRpXX1d
OiBQQVNTIgo+ICAgICAgIGVsaWYgWyAiJHtyZXR9IiAtZXEgMSBdOyB0aGVuCj4gICAgICAgICAg
IGVjaG8gIlRQTTIgWyR7c3JrdGVzdHNbJGldfV06IEZBSUwiCj4gKwlyZXQ9MAo+ICAgICAgIGVs
c2UKPiAgIAllY2hvICJVbmV4cGVjdGVkIGZhaWx1cmUgWyR7c3JrdGVzdHNbJGldfV0iID4mMgo+
ICAgCWV4aXQgJHtyZXR9Cj4gQEAgLTMwMyw2ICszMDQsNyBAQCBpZiBbICIke3JldH0iIC1lcSAw
IF07IHRoZW4KPiAgICAgICBlY2hvICJUUE0yIFtOViBJbmRleF06IFBBU1MiCj4gICBlbGlmIFsg
IiR7cmV0fSIgLWVxIDEgXTsgdGhlbgo+ICAgICAgIGVjaG8gIlRQTTIgW05WIEluZGV4XTogRkFJ
TCIKPiArICAgIHJldD0wCj4gICBlbHNlCj4gICAgICAgZWNobyAiVW5leHBlY3RlZCBmYWlsdXJl
IFtOViBpbmRleF0iID4mMgo+ICAgICAgIGV4aXQgJHtyZXR9CgpSZXZpZXdlZC1ieTogU3RlZmFu
IEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgoKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2
ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCg==
