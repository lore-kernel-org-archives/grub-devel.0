Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 70631CF8864
	for <grub-devel@archiver.kernel.org>; Thu, 20 Nov 2025 15:13:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vM6LH-0007q1-In; Thu, 20 Nov 2025 10:13:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vM6LC-0007nX-19
 for grub-devel@gnu.org; Thu, 20 Nov 2025 10:12:58 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vM6L8-0005JM-4N
 for grub-devel@gnu.org; Thu, 20 Nov 2025 10:12:57 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5AKCNm8k002692;
 Thu, 20 Nov 2025 15:12:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=qVggPE
 GRNYZED3oBhJXJ1ectETTZ0fUwzci2mExcdBo=; b=qWVTR/uvIrw7ktjT0NF3DF
 IUbR6rC5rD7AtX/bQz+p0BZoX0SI3cSaJ9U7+GCk/9aHNjlMVsxP+8V6ftpXkJzZ
 hM4R7+ulov2FPg91tzKk8WH6oq3mtkiByzsjY0A7b1MYGJ1LQCazRyAKY1LMUC0v
 Az0wkDxdPYKedxcKK31Ds5zqBGqKqbk8GbNOCzigunDa74P1ZiH3Y6+JzxcHy8yB
 zruTzDAYF5idIEAA63r4yQzfKg2HH5Ex4bV7uB3ebnGGSr3tuViBOVgKnNMTuoA3
 1yNUABCtZMjQQsZraxH5ZoTxKVOAE30P4ch1K1kP9Kjz9FE0YNHlEKWnWsFNRGCw
 ==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4aejju5mar-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 20 Nov 2025 15:12:42 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5AKF6YZi017318;
 Thu, 20 Nov 2025 15:12:41 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4af6j1xqax-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 20 Nov 2025 15:12:41 +0000
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com
 [10.241.53.103])
 by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5AKFCdkL57213250
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 20 Nov 2025 15:12:39 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 8C3CE5805E;
 Thu, 20 Nov 2025 15:12:39 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 48E1758052;
 Thu, 20 Nov 2025 15:12:39 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Thu, 20 Nov 2025 15:12:39 +0000 (GMT)
MIME-Version: 1.0
Date: Thu, 20 Nov 2025 20:42:38 +0530
From: Avnish Chouhan <avnish@linux.ibm.com>
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, daniel.kiper@oracle.com
Subject: Re: [PATCH] normal/cmdline: fix hist_lines state loss and grub calloc
 failure check
In-Reply-To: <2D856DA1-BF43-4643-929C-92F9FA320552@linux.ibm.com>
References: <20251120081141.12904-1-avnish@linux.ibm.com>
 <2D856DA1-BF43-4643-929C-92F9FA320552@linux.ibm.com>
Message-ID: <7f6b1faf67e2f74fef297c767cd499c5@linux.ibm.com>
X-Sender: avnish@linux.ibm.com
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: LEQqn_YwNKChkRweWMJ7gZ_XBta-nZlr
X-Proofpoint-ORIG-GUID: LEQqn_YwNKChkRweWMJ7gZ_XBta-nZlr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTE1MDAzMiBTYWx0ZWRfX0SvKfmevDV1l
 kApn0ACawxP5VnPTNQ+bCkBiIFXxpw+jybJQqAx+whUjRuddCanMB0mwOLiOz3OvJadpg9X7rYL
 9hkBovzMJm+0cstgN/c5r3B+/v0D2zHoYiVm/0UZ6aQdQRzQjBilNoaBNI5nb6kue7Avx36aJwe
 A97bEgGbrRXx7sihMMcqn1fM/d0phKXOViR2efBLmekB1UV7AKeSVWqEw/hapFGtCYE3P7Khycp
 aWb+Bf7r1w3o/lJfNmMCDDlQm9yvUOGL9MYjGIw69RYhl8DsgIJCcMuLp8NUfImgZKLIu3ePFdQ
 Nx65fegzNaogIBqm8APsQKpuRkmswezpoBEB0i+zXhK3eD7VLPwAV2aZydJFVW/dA9UIycyVNal
 5M+zO3K6d+CMtd6KlpFDk7pQ7JaFVw==
X-Authority-Analysis: v=2.4 cv=SvOdKfO0 c=1 sm=1 tr=0 ts=691f2fea cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=6UeiqGixMTsA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=mDV3o1hIAAAA:8 a=VnNF1IyMAAAA:8 a=-NKQ5jqj6BW9JBsQxtsA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-20_05,2025-11-20_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 spamscore=0 clxscore=1015
 suspectscore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2510240000
 definitions=main-2511150032
Received-SPF: pass client-ip=148.163.158.5; envelope-from=avnish@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

T24gMjAyNS0xMS0yMCAxNTozOCwgU3VkaGFrYXIgS3VwcHVzYW15IHdyb3RlOgo+PiBPbiAyMCBO
b3YgMjAyNSwgYXQgMTo0MeKAr1BNLCBBdm5pc2ggQ2hvdWhhbiA8YXZuaXNoQGxpbnV4LmlibS5j
b20+IAo+PiB3cm90ZToKPj4gCj4+IEFkZGluZyBhIGZpeCBmb3IgaGlzdF9saW5lcyBtZW1vcnkg
bGVhayBhbmQgc3RhdGUgbG9zcy4gSW4KPj4gY3VycmVudCBjb2RlLCB3ZSBvdmVyd3JpdGUgaGlz
dF9saW5lcyBiZWZvcmUgY2hlY2tpbmcgdGhlCj4+IGFsbG9jYXRpb24gcmVzdWx0LiBJZiBncnVi
X2NhbGxvYyBmYWlscywgaGlzdF9saW5lcyBiZWNvbWVzIE5VTEwKPj4gYW5kIHdlIGxvb3NlIHRo
ZSByZWZlcmVuY2UgdG8gdGhlIHByZXZpb3VzbHkgYWxsb2NhdGVkIGhpc3RfbGluZXMuCj4+IFdp
dGggdGhpcyBuZXcgY2hhbmdlLiBPbiBmYWlsdXJlLCBoaXN0X2xpbmVzIHJlbWFpbnMgcG9pbnRp
bmcgdG8KPj4gdGhlIG9sZCB2YWxpZCBtZW1vcnkuIE5vIGxlYWssIG5vIHN0YXRlIGNvcnJ1cHRp
b24uCj4+IAo+PiBBbG9uZyB3aXRoIHRoaXMsIGFkZGluZyBhIGZhaWx1cmUgY2hlY2sgaW4gZ3J1
Yl9jYWxsb2MoKS4gSWYKPj4gZ3J1Yl9jYWxsb2MgZmFpbHMsIChlLmcuLCBkdWUgdG8gbWVtb3J5
IGFsbG9jYXRpb24gZmFpbHVyZSksCj4+IGl0IHJldHVybnMgTlVMTC4gVGhlbiwgcGFzc2luZyBo
aXN0X2xpbmVzICh3aGljaCB3b3VsZCBiZSBOVUxMKQo+PiB0byBncnViX21lbW1vdmUoKSB3aWxs
IHJlc3VsdCBpbiBhIG51bGwgcG9pbnRlciBkZXJlZmVyZW5jZSwKPj4gYW5kIGNhbiBjYXVzZSBh
biB1bmRlZmluZWQgYmVoYXZpb3IuCj4gCj4gU29ycnksIEF2bmlzaC4gSSBkb27igJl0IHVuZGVy
c3RhbmQgdGhlIGFib3ZlIGNvbW1pdCBtZXNzYWdlLiBDb3VsZCB5b3UKPiBwbGVhc2UgcmVwaHJh
c2UgaXQuCj4gCj4gVGhhbmtzLAo+IFN1ZGhha2FyCgpUaGlzIGNvbW1pdCBtZXNzYWdlIGNsZWFy
bHkgZGVmaW5lcyB0aGUgcHJvYmxlbSBhbmQgdGhlIGludGVuZGVkIHB1cnBvc2UgCm9mIHRoaXMg
cGF0Y2ghCgo+PiAKPj4gU2lnbmVkLW9mZi1ieTogQXZuaXNoIENob3VoYW4gPGF2bmlzaEBsaW51
eC5pYm0uY29tPgo+PiAtLS0KPj4gZ3J1Yi1jb3JlL25vcm1hbC9jbWRsaW5lLmMgfCA3ICsrKysr
KysKPj4gMSBmaWxlIGNoYW5nZWQsIDcgaW5zZXJ0aW9ucygrKQo+PiAKPj4gZGlmZiAtLWdpdCBh
L2dydWItY29yZS9ub3JtYWwvY21kbGluZS5jIGIvZ3J1Yi1jb3JlL25vcm1hbC9jbWRsaW5lLmMK
Pj4gaW5kZXggOWM2ZDlhZC4uMTRhNDBhNCAxMDA2NDQKPj4gLS0tIGEvZ3J1Yi1jb3JlL25vcm1h
bC9jbWRsaW5lLmMKPj4gKysrIGIvZ3J1Yi1jb3JlL25vcm1hbC9jbWRsaW5lLmMKPj4gQEAgLTQy
LDcgKzQyLDE0IEBAIGdydWJfZXJyX3QKPj4gZ3J1Yl9zZXRfaGlzdG9yeSAoaW50IG5ld3NpemUp
Cj4+IHsKPj4gICBncnViX3VpbnQzMl90ICoqb2xkX2hpc3RfbGluZXMgPSBoaXN0X2xpbmVzOwo+
PiArCj4+ICAgaGlzdF9saW5lcyA9IGdydWJfY2FsbG9jIChuZXdzaXplLCBzaXplb2YgKGdydWJf
dWludDMyX3QgKikpOwo+PiArICBpZiAoaGlzdF9saW5lcyA9PSBOVUxMKQo+PiArICAgIHsKPj4g
KyAgICAgIC8qIFdlIG5lZWQgdG8gcmVzdG9yZSBoaXN0X2xpbmVzIHRvIGF2b2lkIG1lbW9yeSBs
ZWFrIGFuZCBzdGF0ZSAKPj4gbG9zcyAqLwo+PiArICAgICAgaGlzdF9saW5lcyA9IG9sZF9oaXN0
X2xpbmVzOwo+PiArICAgICAgcmV0dXJuIGdydWJfZXJybm87Cj4+ICsgICAgfQo+PiAKPj4gICAv
KiBDb3B5IHRoZSBvbGQgbGluZXMgaW50byB0aGUgbmV3IGJ1ZmZlci4gICovCj4+ICAgaWYgKG9s
ZF9oaXN0X2xpbmVzKQo+PiAtLQo+PiAyLjQ3LjEKPj4gCj4+IAo+PiBfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwo+PiBHcnViLWRldmVsIG1haWxpbmcgbGlz
dAo+PiBHcnViLWRldmVsQGdudS5vcmcKPj4gaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0
dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
