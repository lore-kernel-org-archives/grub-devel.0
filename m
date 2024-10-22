Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3BB3DD1CDB4
	for <grub-devel@archiver.kernel.org>; Tue, 22 Oct 2024 08:33:05 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t3AJo-0008PY-Sp; Tue, 22 Oct 2024 04:32:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1t3AJP-0008Jc-K8
 for grub-devel@gnu.org; Tue, 22 Oct 2024 04:32:22 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1t3AJN-0000sX-GS
 for grub-devel@gnu.org; Tue, 22 Oct 2024 04:32:19 -0400
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 49M2HI4D009445;
 Tue, 22 Oct 2024 08:32:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=FIG6yU
 pRb0zS8+MG9Z5/yp9bxnkcWHNWLjrHl0DLCCc=; b=pujSZcZA2YjlsXOZMGQxdj
 homnDeLPEaKFLMwQSblj8ypLSCeq9+b0zmjRwTRhm05JfUz4vUX9Uy8ZSSnstqEt
 EW31SMixg1gfkxPJV22lfnpjsd/GJparhjpZBT2P7CGzQUMuGjXRqNCnldZw/a3C
 R4Nq4cVZGxinUmFhgEyJ6sfMu/K61OvXDB5xQA3aWR2R+7bAv9i2wsQFxnAgC2dv
 Xo2frONIAV7xHZu0CG6zNLg1/7yzh1h7uxDTrMQbVLX05A65pbt6uXZDHzaEVgUg
 UvaKy4j7hJoNSB/TMzz8AfUBctWpj0gYxu1ZQXvB6v4qZGCeNvfO+KaCezitUlQA
 ==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 42c5hmdmh2-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 22 Oct 2024 08:32:10 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 49M4x3DJ009312;
 Tue, 22 Oct 2024 08:32:09 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 42cr3mtca4-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 22 Oct 2024 08:32:09 +0000
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com
 [10.39.53.228])
 by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 49M8W8A648759084
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 22 Oct 2024 08:32:08 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 8790D58066;
 Tue, 22 Oct 2024 08:32:08 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id E5F695805B;
 Tue, 22 Oct 2024 08:32:07 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 22 Oct 2024 08:32:07 +0000 (GMT)
MIME-Version: 1.0
Date: Tue, 22 Oct 2024 14:02:07 +0530
From: sudhakar <sudhakar@linux.ibm.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com, pjones@redhat.com
Subject: Re: [PATCH v3 2/2] mkimage: adding sbat metadata into sbat ELF Note
 on powerpc
In-Reply-To: <20241016151231.sipv7rbw7bcsmap2@tomti.i.net-space.pl>
References: <20240913112759.3055065-1-sudhakar@linux.ibm.com>
 <20240913112759.3055065-3-sudhakar@linux.ibm.com>
 <20241016151231.sipv7rbw7bcsmap2@tomti.i.net-space.pl>
Message-ID: <43f54ea914cf2dfcd96ada2e0d03faae@linux.ibm.com>
X-Sender: sudhakar@linux.ibm.com
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: SrEeuNOqdcZ2v_zmLrsIRiYf3Z7RPpJm
X-Proofpoint-GUID: SrEeuNOqdcZ2v_zmLrsIRiYf3Z7RPpJm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-15_01,2024-10-11_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1011
 phishscore=0 impostorscore=0 priorityscore=1501 lowpriorityscore=0
 bulkscore=0 mlxscore=0 adultscore=0 mlxlogscore=999 suspectscore=0
 malwarescore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2409260000 definitions=main-2410220054
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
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

T24gMjAyNC0xMC0xNiAyMDo0MiwgRGFuaWVsIEtpcGVyIHdyb3RlOgo+IE9uIEZyaSwgU2VwIDEz
LCAyMDI0IGF0IDA0OjU3OjU5UE0gKzA1MzAsIFN1ZGhha2FyIEt1cHB1c2FteSB3cm90ZToKPj4g
VGhlIFNCQVQgbWV0YWRhdGEsIHdoaWNoIGlzIHJlYWQgZnJvbSAuY3N2IGZpbGUgYW5kIHRyYW5z
Zm9ybWVkIGludG8gCj4+IGFuIEVMRiBub3RlLAo+PiBpcyBtYWRlIGludG8gYW4gaW1hZ2UgdXNp
bmcgdGhlIC1zIG9wdGlvbi4KPj4gCj4+IFNpZ25lZC1vZmYtYnk6IFN1ZGhha2FyIEt1cHB1c2Ft
eSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4KPj4gQ28tYXV0aG9yZWQtYnk6IERhbmllbCBBeHRl
bnMgPGRqYUBheHRlbnMubmV0Pgo+IAo+IHMvQ28tYXV0aG9yZWQtYnkvU2lnbmVkLW9mZi1ieS8g
YW5kIHBsZWFzZSByZW9yZGVyIFNPQnMuLi4KPiAKPj4gLS0tCj4+ICB1dGlsL21raW1hZ2UuYyB8
IDEyICsrKysrKysrKystLQo+PiAgMSBmaWxlIGNoYW5nZWQsIDEwIGluc2VydGlvbnMoKyksIDIg
ZGVsZXRpb25zKC0pCj4+IAo+PiBkaWZmIC0tZ2l0IGEvdXRpbC9ta2ltYWdlLmMgYi91dGlsL21r
aW1hZ2UuYwo+PiBpbmRleCBlNjdmN2NlNzMuLmJhZmUxOTBiMCAxMDA2NDQKPj4gLS0tIGEvdXRp
bC9ta2ltYWdlLmMKPj4gKysrIGIvdXRpbC9ta2ltYWdlLmMKPj4gQEAgLTk0Myw4ICs5NDMsOSBA
QCBncnViX2luc3RhbGxfZ2VuZXJhdGVfaW1hZ2UgKGNvbnN0IGNoYXIgKmRpciwgCj4+IGNvbnN0
IGNoYXIgKnByZWZpeCwKPj4gICAgICAgIHRvdGFsX21vZHVsZV9zaXplICs9IGR0Yl9zaXplICsg
c2l6ZW9mIChzdHJ1Y3QgCj4+IGdydWJfbW9kdWxlX2hlYWRlcik7Cj4+ICAgICAgfQo+PiAKPj4g
LSAgaWYgKHNiYXRfcGF0aCAhPSBOVUxMICYmIGltYWdlX3RhcmdldC0+aWQgIT0gSU1BR0VfRUZJ
KQo+PiAtICAgIGdydWJfdXRpbF9lcnJvciAoXygiLnNiYXQgc2VjdGlvbiBjYW4gYmUgZW1iZWRk
ZWQgaW50byBFRkkgaW1hZ2VzIAo+PiBvbmx5IikpOwo+PiArICBpZiAoc2JhdF9wYXRoICE9IE5V
TEwgJiYgKGltYWdlX3RhcmdldC0+aWQgIT0gSU1BR0VfRUZJICYmIAo+PiBpbWFnZV90YXJnZXQt
PmlkICE9IElNQUdFX1BQQykpCj4+ICsgICAgZ3J1Yl91dGlsX2Vycm9yIChfKCIuc2JhdCBzZWN0
aW9uIGNhbiBiZSBlbWJlZGRlZCBpbnRvIEVGSSAKPj4gaW1hZ2VzLyIKPj4gKyAgICAgICAgICAg
ICAgICAgICAgICAgInNiYXQgRUxGIE5vdGUgY2FuIGJlIGFkZGVkIGludG8gCj4+IHBvd2VycGMt
aWVlZTEyNzUgaW1hZ2VzIG9ubHkiKSk7Cj4gCj4gSSB0aGluayAiU0JBVCBkYXRhIGNhbiBiZSBh
ZGRlZCBvbmx5IHRvIEVGSSBvciBwb3dlcnBjLWllZWUxMjc1IGltYWdlcyIKPiB3b3VsZCBiZSBt
dWNoIGJldHRlciBoZXJlLgo+IAo+IERhbmllbAoKClN1cmUgRGFuaWVsLiBXZSB3aWxsIG1ha2Ug
Y2hhbmdlcyBhbmQgcmVwb3N0IGl0CgpUaGFua3MsClN1ZGhha2FyIEt1cHB1c2FteQoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWls
aW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2dydWItZGV2ZWwK
