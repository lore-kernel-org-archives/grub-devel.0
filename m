Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 95B26C4167B
	for <grub-devel@archiver.kernel.org>; Mon, 27 Nov 2023 15:09:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r7dEg-0004fu-LG; Mon, 27 Nov 2023 10:09:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r7dEf-0004fX-6P
 for grub-devel@gnu.org; Mon, 27 Nov 2023 10:09:21 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r7dEc-0007Fp-NA
 for grub-devel@gnu.org; Mon, 27 Nov 2023 10:09:20 -0500
Received: from pps.filterd (m0353724.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AREjk8a012640; Mon, 27 Nov 2023 15:09:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=message-id : date :
 subject : from : to : cc : reply-to : references : in-reply-to :
 content-type : content-transfer-encoding : mime-version; s=pp1;
 bh=enjhjr0QmPEl4aWQK7UvAKV9y6yPw8wygczPu4yLGG4=;
 b=q5Vbz7jfO/OI8YIZBmU7y4Tyi6nlzloSJT7V4dLZsFDWSh/UqpKRhdYYjuoQzZyU0h2M
 9Bp+PiGBndAv4nVCVilEenYQITLX+76J8UOv7bWlTMh3d1y++OGW5HqGkMXCd6D4TaX+
 Wh3NAKUL8FAcQGVJXhaVimSEndNtRauR6Ah3oCk1hOiW4F2RG8zTbN2+lVLF2KHducOS
 88oj3TpcHZ/go6pfd297t9Xa1ECgrAWBWQgcx8urGPARy3MpDgxkwQ0OhbkOZ1W6MXYI
 BmvY064t3p6YZO8qmqxBA7DtRiH81AXIph/qhWMIGJXVXiWI40qrz19DuWb6j1AbqoBN 2g== 
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3umw5frxfa-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 27 Nov 2023 15:09:08 +0000
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AREJdIl001730; Mon, 27 Nov 2023 15:09:07 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 3ukwy1gwf4-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 27 Nov 2023 15:09:07 +0000
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com
 [10.39.53.233])
 by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3ARF93OU22807288
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 27 Nov 2023 15:09:03 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 6DDB25803F;
 Mon, 27 Nov 2023 15:09:03 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 5D8CC5804E;
 Mon, 27 Nov 2023 15:09:02 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 27 Nov 2023 15:09:02 +0000 (GMT)
Message-ID: <84f5be73-cae8-40ca-902d-03c154c515b5@linux.ibm.com>
Date: Mon, 27 Nov 2023 10:09:01 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 00/10] ppc64: Restrict memory allocations for kernel
 and initrd
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
To: The development of GNU GRUB <grub-devel@gnu.org>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: dkiper@net-space.pl, hbathini@linux.ibm.com, pavrampu@in.ibm.com,
 mpe@ellerman.id.au, cpscherr@us.ibm.com, mahesh@linux.ibm.com,
 sourabhjain@linux.ibm.com, avnish.chouhan@ibm.com
References: <20231127115853.718827-1-stefanb@linux.ibm.com>
 <323eec5d4552d174ef242c62dee78808720bcf32.camel@physik.fu-berlin.de>
 <30e32e70-79b0-4b0f-9927-219281fde641@linux.ibm.com>
In-Reply-To: <30e32e70-79b0-4b0f-9927-219281fde641@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: rRv2rIGUT_4wi6z955rD6NLkVvql8xtj
X-Proofpoint-GUID: rRv2rIGUT_4wi6z955rD6NLkVvql8xtj
X-Proofpoint-UnRewURL: 0 URL was un-rewritten
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-27_13,2023-11-27_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 suspectscore=0
 priorityscore=1501 mlxlogscore=999 phishscore=0 lowpriorityscore=0
 mlxscore=0 spamscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2311060000 definitions=main-2311270103
Received-SPF: pass client-ip=148.163.158.5; envelope-from=stefanb@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

CgpPbiAxMS8yNy8yMyAwOTo0NiwgU3RlZmFuIEJlcmdlciB3cm90ZToKPiAKPiAKPiBPbiAxMS8y
Ny8yMyAwNzoxMCwgSm9obiBQYXVsIEFkcmlhbiBHbGF1Yml0eiB3cm90ZToKPj4gSGVsbG8gU3Rl
ZmFuIQo+Pgo+PiBPbiBNb24sIDIwMjMtMTEtMjcgYXQgMDY6NTggLTA1MDAsIFN0ZWZhbiBCZXJn
ZXIgd3JvdGU6Cj4+PiBUaGlzIHNlcmllcyBvZiBwYXRjaGVzIGNvbnZlcnRzIHRoZSBQb3dlclBD
IGllZWUxMjc1IG1lbW9yeSBhbGxvY2F0b3IKPj4+IGZvciBrZXJuZWwgYW5kIGluaXRyZCB0byB1
c2UgdGhlIChQb3dlclBDKSByZWdpb25zX2NsYWltIG1lbW9yeSAKPj4+IGFsbG9jYXRvcgo+Pj4g
dGhhdCB0YWtlcyBpbnRvIGFjY291bnQgbWVtb3J5IHJlZ2lvbnMgdGhhdCBhcmUgbm90IGFsbG93
ZWQgdG8gYmUgdXNlZCwKPj4+IHN1Y2ggYXMgdGhlIGdhcCBiZXR3ZWVuIDY0ME1CIGFuZCA3NjhN
QiBhcyB3ZWxsIGFzIG1lbW9yeSByZWdpb25zIGJleW9uZAo+Pj4gYW4gYWRkcmVzcyBpbiBjYXNl
IGFuIGZhZHVtcCBpcyBwcmVzZW50LiBPdGhlcndpc2UgdGhvc2UgdHdvIGNvdWxkIGJlCj4+PiBs
b2FkZWQgaW50byByZXN0cmljdGVkIG1lbW9yeSByZWdpb25zIGFuZCBlaXRoZXIgY2F1c2UgYSBj
cmFzaCBvcgo+Pj4gY29ycnVwdGlvbiBvZiB0aGUgZmFkdW1wLgo+Pgo+PiBJcyB0aGlzIHJlZ2lv
bnNfY2xhaW1zIG1lbW9yeSBhbGxvY2F0b3IgYXZhaWxhYmxlIG9uIGFsbCBQb3dlclBDIHRhcmdl
dHMKPj4gb3Igb25seSBvbiBuZXdlciBQT1dFUiBtYWNoaW5lcz8KPiAKPiBJdCdzIG5vdCBhdmFp
bGFibGUgZm9yIFBvd2VyTUFDcyBidXQgZm9yIFBvd2VyVk0gYW5kIEtWTSBvbiBQb3dlciAKPiBz
eXN0ZW1zIGFzIHdlbGwgYXMgaTM4Ni9pZWVlMTI3NS4KPiAKCkFjdHVhbGx5LCBsZXQgbWUgY2xh
cmlmeS4gVGhlIHJlZ2lvbnNfY2xhaW1zIG1lbW9yeSBhbGxvY2F0b3IgaXMgCidhdmFpbGFibGUn
IHRvIGFsbCBvZiB0aGVtIGJ1dCBvbmx5IGJlaW5nIHVzZWQgYnkgUG93ZXJWTSBhbmQgS1ZNIG9u
IApQb3dlci4gVGhlIDJuZCBwYXJhZ3JhcGggc3RhdGVzOgoKPiBJIGFkanVzdGVkIHRoZSBrZXJu
ZWwgYW5kIGluaXRyZCBsb2FkIGluIGxvYWRlci9wb3dlcnBjL2llZWUxMjc1IHRvIHVzZQo+IHRo
ZSBuZXcgbWVtb3J5IGFsbG9jYXRvciBvbmx5IG9uIFBvd2VyVk0gYW5kIFBvd2VyS1ZNIHNpbmNl
IHRoaXMgY29kZSBpcwo+IHNoYXJlZCB3aXRoIG90aGVyIHBsYXRmb3Jtcywgc3VjaCBhcyBvbGQg
UG93ZXJNQUNzIGFuZCBpMzg2LgoKCgo+ICDCoMKgIFN0ZWZhbgo+IAo+Pgo+PiBUaGFua3MsCj4+
IEFkcmlhbgo+Pgo+IAo+IF9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCj4gR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKPiBHcnViLWRldmVsQGdudS5vcmcKPiBo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
