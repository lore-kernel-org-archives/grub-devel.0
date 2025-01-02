Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 41C81E7718B
	for <grub-devel@archiver.kernel.org>; Thu,  2 Jan 2025 18:21:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tTPhJ-0001vu-Er; Thu, 02 Jan 2025 13:13:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tTPh1-0001eb-If
 for grub-devel@gnu.org; Thu, 02 Jan 2025 13:13:15 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tTPgz-0006VX-Qg
 for grub-devel@gnu.org; Thu, 02 Jan 2025 13:13:11 -0500
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 502HVgbO029441;
 Thu, 2 Jan 2025 18:13:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=Gw/mHF
 to+n/6PeJrPLLunEhLejIdKZOcnkwl+SdTp3w=; b=fD4pspgI2881LHTIFFrPjF
 VINr2JCmiZz4AREL+3Ju7TmPVonwOztKi8ndk8yUC5yVudHajBrarlKnUI5oLBi/
 JpKO+u9r/7lmEp4Fj50VejqhyiFZPNymrcBAc3iDjyYCXEofb9Y//yyI9s1kayje
 pWsT5md0n9gbXT2OAcwhbFSFAd6bCcWJzj/fhwkhkJRHmaO7MsWj/FicWf4D83q2
 jVzDxr51i8PEa8ml3F+amf/cyz07kLu/j1gpRhsxcO+lFNwq6sXvlRCMqieyanIA
 l3V7qLFP1/wtTMHdP3fia/QZlxD2VF+mCaBdgvu8V+dcG3fw3Aqq/2OfLFkac/jg
 ==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 43wfhabcu5-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 02 Jan 2025 18:13:08 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 502EQXB9014615;
 Thu, 2 Jan 2025 18:13:07 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 43tunsu9vw-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 02 Jan 2025 18:13:07 +0000
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com
 [10.39.53.230])
 by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 502ID65w30147118
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 2 Jan 2025 18:13:06 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 15E2E5805A;
 Thu,  2 Jan 2025 18:13:07 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 7F56458054;
 Thu,  2 Jan 2025 18:13:06 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Thu,  2 Jan 2025 18:13:06 +0000 (GMT)
Message-ID: <6e1aed56-395c-49bd-bb87-506c3019035e@linux.ibm.com>
Date: Thu, 2 Jan 2025 13:13:06 -0500
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 04/10] tss2: Fix the missing authCommand
To: Gary Lin <glin@suse.com>, The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, mchang@suse.com,
 patrick.colp@oracle.com, jejb@linux.ibm.com
References: <20241219081220.22076-1-glin@suse.com>
 <20241219081220.22076-5-glin@suse.com>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20241219081220.22076-5-glin@suse.com>
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: 003aJ1E-k6FJxjb7NAkvEkyS42HrsjHp
X-Proofpoint-ORIG-GUID: 003aJ1E-k6FJxjb7NAkvEkyS42HrsjHp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-15_01,2024-10-11_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0
 impostorscore=0 mlxlogscore=999 suspectscore=0 phishscore=0
 lowpriorityscore=0 clxscore=1015 adultscore=0 mlxscore=0 bulkscore=0
 spamscore=0 priorityscore=1501 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.19.0-2411120000 definitions=main-2501020158
Received-SPF: pass client-ip=148.163.158.5; envelope-from=stefanb@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=-0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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

CgpPbiAxMi8xOS8yNCAzOjEyIEFNLCBHYXJ5IExpbiB3cm90ZToKPiBncnViX3RwbTJfcmVhZHB1
YmxpYygpIGFuZCBncnViX3RwbTJfdGVzdHBhcm1zKCkgZGlkbid0IGNoZWNrCj4gJ2F1dGhDb21t
YW5kJyB3aGVuIG1hcnNoYWxpbmcgdGhlIGlucHV0IGRhdGEgYnVmZmVyLiBDdXJyZW50bHksIHRo
ZXJlIGlzCj4gbm8gY2FsbGVyIHVzaW5nIG5vbi1OVUxMICdhdXRoQ29tbWFuZCcuIEhvd2V2ZXIs
IHRvIGF2b2lkIHRoZSBwb3RlbnRpYWwKPiBpc3N1ZSwgdGhlIGNvbmRpdGlvbmFsIGNoZWNrIGlz
IGFkZGVkIHRvIGluc2VydCAnYXV0aENvbW1hbmQnIGludG8gdGhlCj4gaW5wdXQgYnVmZmVyIGlm
IG5lY2Vzc2FyeS4KPiAKPiBBbHNvIGZpeCBhIGZldyBwb2ludGVyIGNoZWNrcy4KPiAKPiBTaWdu
ZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KPiAtLS0KPiAgIGdydWItY29yZS9s
aWIvdHNzMi90cG0yX2NtZC5jIHwgMTAgKysrKysrKy0tLQo+ICAgMSBmaWxlIGNoYW5nZWQsIDcg
aW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkKPiAKPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3Jl
L2xpYi90c3MyL3RwbTJfY21kLmMgYi9ncnViLWNvcmUvbGliL3RzczIvdHBtMl9jbWQuYwo+IGlu
ZGV4IGNkMGM2ZmQzMS4uMjExZDgwN2Q1IDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9saWIvdHNz
Mi90cG0yX2NtZC5jCj4gKysrIGIvZ3J1Yi1jb3JlL2xpYi90c3MyL3RwbTJfY21kLmMKPiBAQCAt
MzQxLDYgKzM0MSw4IEBAIGdydWJfdHBtMl9yZWFkcHVibGljIChjb25zdCBUUE1JX0RIX09CSkVD
VF90IG9iamVjdEhhbmRsZSwKPiAgICAgLyogTWFyc2hhbCAqLwo+ICAgICBncnViX3RwbTJfYnVm
ZmVyX2luaXQgKCZpbik7Cj4gICAgIGdydWJfdHBtMl9idWZmZXJfcGFja191MzIgKCZpbiwgb2Jq
ZWN0SGFuZGxlKTsKPiArICBpZiAoYXV0aENvbW1hbmQgIT0gTlVMTCkKPiArICAgIGdydWJfVHNz
Ml9NVV9UUE1TX0FVVEhfQ09NTUFORF9NYXJzaGFsICgmaW4sIGF1dGhDb21tYW5kKTsKPiAgICAg
aWYgKGluLmVycm9yICE9IDApCj4gICAgICAgcmV0dXJuIFRQTV9SQ19GQUlMVVJFOwo+ICAgCj4g
QEAgLTM5OCw3ICs0MDAsNyBAQCBncnViX3RwbTJfbG9hZCAoY29uc3QgVFBNSV9ESF9PQkpFQ1Rf
dCBwYXJlbnRfaGFuZGxlLAo+ICAgICAvKiBNYXJzaGFsICovCj4gICAgIGdydWJfdHBtMl9idWZm
ZXJfaW5pdCAoJmluKTsKPiAgICAgZ3J1Yl90cG0yX2J1ZmZlcl9wYWNrX3UzMiAoJmluLCBwYXJl
bnRfaGFuZGxlKTsKPiAtICBpZiAoYXV0aENvbW1hbmQpCj4gKyAgaWYgKGF1dGhDb21tYW5kICE9
IE5VTEwpCj4gICAgICAgZ3J1Yl9Uc3MyX01VX1RQTVNfQVVUSF9DT01NQU5EX01hcnNoYWwgKCZp
biwgYXV0aENvbW1hbmQpOwo+ICAgICBncnViX1RzczJfTVVfVFBNMkJfTWFyc2hhbCAoJmluLCBp
blByaXZhdGUtPnNpemUsIGluUHJpdmF0ZS0+YnVmZmVyKTsKPiAgICAgZ3J1Yl9Uc3MyX01VX1RQ
TTJCX1BVQkxJQ19NYXJzaGFsICgmaW4sIGluUHVibGljKTsKPiBAQCAtNDYxLDkgKzQ2Myw5IEBA
IGdydWJfdHBtMl9sb2FkZXh0ZXJuYWwgKGNvbnN0IFRQTVNfQVVUSF9DT01NQU5EX3QgKmF1dGhD
b21tYW5kLAo+ICAgCj4gICAgIC8qIE1hcnNoYWwgKi8KPiAgICAgZ3J1Yl90cG0yX2J1ZmZlcl9p
bml0ICgmaW4pOwo+IC0gIGlmIChhdXRoQ29tbWFuZCkKPiArICBpZiAoYXV0aENvbW1hbmQgIT0g
TlVMTCkKPiAgICAgICBncnViX1RzczJfTVVfVFBNU19BVVRIX0NPTU1BTkRfTWFyc2hhbCAoJmlu
LCBhdXRoQ29tbWFuZCk7Cj4gLSAgaWYgKGluUHJpdmF0ZSkKPiArICBpZiAoaW5Qcml2YXRlICE9
IE5VTEwpCj4gICAgICAgZ3J1Yl9Uc3MyX01VX1RQTTJCX1NFTlNJVElWRV9NYXJzaGFsICgmaW4s
IGluUHJpdmF0ZSk7Cj4gICAgIGVsc2UKPiAgICAgICBncnViX3RwbTJfYnVmZmVyX3BhY2tfdTE2
ICgmaW4sIDApOwo+IEBAIC0xMDIzLDYgKzEwMjUsOCBAQCBncnViX3RwbTJfdGVzdHBhcm1zIChj
b25zdCBUUE1UX1BVQkxJQ19QQVJNU190ICpwYXJtcywKPiAgICAgLyogTWFyc2hhbCAqLwo+ICAg
ICBncnViX3RwbTJfYnVmZmVyX2luaXQgKCZpbik7Cj4gICAgIGdydWJfVHNzMl9NVV9UUE1UX1BV
QkxJQ19QQVJNU19NYXJzaGFsICgmaW4sIHBhcm1zKTsKPiArICBpZiAoYXV0aENvbW1hbmQgIT0g
TlVMTCkKPiArICAgIGdydWJfVHNzMl9NVV9UUE1TX0FVVEhfQ09NTUFORF9NYXJzaGFsICgmaW4s
IGF1dGhDb21tYW5kKTsKPiAgICAgaWYgKGluLmVycm9yICE9IDApCj4gICAgICAgcmV0dXJuIFRQ
TV9SQ19GQUlMVVJFOwo+ICAgCgpSZXZpZXdlZC1ieTogU3RlZmFuIEJlcmdlciA8c3RlZmFuYkBs
aW51eC5pYm0uY29tPgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
