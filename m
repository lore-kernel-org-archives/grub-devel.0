Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2E5B0CCFA02
	for <grub-devel@archiver.kernel.org>; Sun,  2 Nov 2025 14:55:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vFZTb-0002zh-R9; Sun, 02 Nov 2025 09:54:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vFZTZ-0002zT-EJ
 for grub-devel@gnu.org; Sun, 02 Nov 2025 09:54:37 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vFZTX-0006Dk-3Y
 for grub-devel@gnu.org; Sun, 02 Nov 2025 09:54:37 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5A2Au1dO025460;
 Sun, 2 Nov 2025 14:54:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=lc36DW
 LjG264Kj6KSictq7BnKJGFZSqA4C+5b83tzQM=; b=BAIu44I94nZpV8acEPNShB
 XoD+dJhvwlfPQ4d4Asv2JF23n7Z/90M8mJCWHCvMXBBX7K5JjeQOQYavdG+FmxbP
 /tDPL+3NPxaR51uiws54dJtgkzs4MhL8u/UCs1PP/x3rKeeaD0PooIGPRDcVRqHb
 8LUVWNCPXrD24Vp4OMB4s4R3gmcNFqfxsbnJ1ibcWcDT0OIC5ka3Chw/8wCXn93a
 f7yG5pSepEu4hKbaPtga4GShUXYV+W1ktWhMjBm8gOfJgKWsHssLVqpwdmDyk9AM
 9+e0fbvpieBFsTpi1rj5rxVDp7HvEAyZjvxnooM32Kc4UIbWDBMGXqsvYGXpSxzA
 ==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4a59xbkjuu-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Sun, 02 Nov 2025 14:54:30 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5A2DaKI5027375;
 Sun, 2 Nov 2025 14:54:29 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4a5vwy1vsy-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Sun, 02 Nov 2025 14:54:29 +0000
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5A2EsPXY61210982
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Sun, 2 Nov 2025 14:54:25 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id C361820049;
 Sun,  2 Nov 2025 14:54:25 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 1C02420040;
 Sun,  2 Nov 2025 14:54:25 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.39.31.69])
 by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Sun,  2 Nov 2025 14:54:24 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.100.1.1.5\))
Subject: Re: [PATCH 1/4] normal: Adding a grub_malloc failure check in
 completion.c
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <20251028163202.63905-2-avnish@linux.ibm.com>
Date: Sun, 2 Nov 2025 20:24:12 +0530
Cc: daniel.kiper@oracle.com, Avnish Chouhan <avnish@linux.ibm.com>
Message-Id: <60D79E63-04D0-4F01-8A42-2C14F0C2DFC5@linux.ibm.com>
References: <20251028163202.63905-1-avnish@linux.ibm.com>
 <20251028163202.63905-2-avnish@linux.ibm.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3864.100.1.1.5)
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTAxMDAyMSBTYWx0ZWRfX77PmK5W2FEVe
 XxjBKtNneWkWn1YvtHLvWg49qFFddlm0d00iRDP0PltNHbk15cPRcDAT96dZh/lKK7iUrQxgahV
 ftvVOp3f2QL8PdIIRDV/w45jjdPHToZb6xOJEo7AmFK2AUop9vzBvbdSZyslWQTeUpumhjPYIea
 aj49DK2ZMZY36tRbXIrz5b9QUGNryu/4QVO2K7c3PJUGZJDQrQNn2yUKGCpmdytW2AsW1Q7JOoX
 mDVbmRniTG05UaqpOD8nykT+PoCU2JXQFyhM5RNEp59yvfnRlFwCqClpzsE4/GXatCNf67RFeTq
 I5cv3p2xN1e1h451wM47Y0Z4AqdARB0OFiC1NeEpPC6NAOuP9nvY/SVsSSKePGn1OPXZ8fHpO04
 s20c7tQtKcjC+O08dCTSu5cE6A6aYQ==
X-Proofpoint-GUID: NdZ5UETSN-COshSoVhTsrjTpydSnyItY
X-Authority-Analysis: v=2.4 cv=OdCVzxTY c=1 sm=1 tr=0 ts=690770a6 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=6UeiqGixMTsA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=mDV3o1hIAAAA:8 a=VnNF1IyMAAAA:8 a=9yYhPW_kftiLtjSqpYwA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: NdZ5UETSN-COshSoVhTsrjTpydSnyItY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-02_02,2025-10-29_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 spamscore=0 suspectscore=0 impostorscore=0
 lowpriorityscore=0 priorityscore=1501 clxscore=1015 phishscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2510240000 definitions=main-2511010021
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gMjggT2N0IDIwMjUsIGF0IDEwOjAx4oCvUE0sIEF2bmlzaCBDaG91aGFuIDxhdm5pc2hAbGlu
dXguaWJtLmNvbT4gd3JvdGU6Cj4gCj4gVGhpcyBwYXRjaCBhZGRzIGEgTlVMTCBjaGVjayBpbiBn
cnViX21hbGxvYygpLiBNaXNzaW5nIGEgZmFpbHVyZSBjaGVjawo+IGFmdGVyIGNhbGxpbmcgZ3J1
Yl9tYWxsb2MoKSBjYW4gbGVhZCB0byB1bmRlZmluZWQgYmVoYXZpb3IuIElmIHRoZSBhbGxvY2F0
aW9uCj4gZmFpbHMgYW5kIHJldHVybnMgTlVMTCwgc3Vic2VxdWVudCBkZXJlZmVyZW5jaW5nIG9y
IHdyaXRpbmcgdG8gdGhlIHBvaW50ZXIKPiB3aWxsIGxpa2VseSByZXN1bHQgaW4gYSBydW50aW1l
IGVycm9yIHN1Y2ggYXMgYSBzZWdtZW50YXRpb24gZmF1bHQuCj4gCj4gU2lnbmVkLW9mZi1ieTog
QXZuaXNoIENob3VoYW4gPGF2bmlzaEBsaW51eC5pYm0uY29tPgoKUmV2aWV3ZWQtYnk6IFN1ZGhh
a2FyIEt1cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4KClRoYW5rcywKU3VkaGFrYXIg
IAo+IC0tLQo+IGdydWItY29yZS9ub3JtYWwvY29tcGxldGlvbi5jIHwgMyArKysKPiAxIGZpbGUg
Y2hhbmdlZCwgMyBpbnNlcnRpb25zKCspCj4gCj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9ub3Jt
YWwvY29tcGxldGlvbi5jIGIvZ3J1Yi1jb3JlL25vcm1hbC9jb21wbGV0aW9uLmMKPiBpbmRleCAx
OGNhZGZhLi40MDU4ZTBhIDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9ub3JtYWwvY29tcGxldGlv
bi5jCj4gKysrIGIvZ3J1Yi1jb3JlL25vcm1hbC9jb21wbGV0aW9uLmMKPiBAQCAtNDkwLDYgKzQ5
MCw5IEBAIGdydWJfbm9ybWFsX2RvX2NvbXBsZXRpb24gKGNoYXIgKmJ1ZiwgaW50ICpyZXN0b3Jl
LAo+ICBzcGFjZXMrKzsKPiAKPiAgICAgICByZXQgPSBncnViX21hbGxvYyAobWF0Y2hfbGVuIC0g
Y3VycmVudF9sZW4gKyBncnViX3N0cmxlbiAoc3VmZml4KSArIHNwYWNlcyArIDEpOwo+ICsgICAg
ICBpZiAocmV0ID09IE5VTEwpCj4gKyAgICAgICAgZ290byBmYWlsOwo+ICsKPiAgICAgICBuZXdz
dHIgPSByZXQ7Cj4gICAgICAgZm9yIChlc2NzdHIgPSBtYXRjaCArIGN1cnJlbnRfbGVuOyAqZXNj
c3RyOyBlc2NzdHIrKykKPiB7Cj4gLS0gCj4gMi40Ny4xCj4gCj4gCj4gX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KPiBHcnViLWRldmVsIG1haWxpbmcgbGlz
dAo+IEdydWItZGV2ZWxAZ251Lm9yZwo+IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0
cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
