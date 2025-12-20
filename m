Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0B9F6E668B1
	for <grub-devel@archiver.kernel.org>; Sat, 20 Dec 2025 16:54:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vX0D5-0002rw-MZ; Sat, 20 Dec 2025 11:53:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vX0D4-0002rm-IY
 for grub-devel@gnu.org; Sat, 20 Dec 2025 11:53:38 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vX0D3-0000fk-1Z
 for grub-devel@gnu.org; Sat, 20 Dec 2025 11:53:38 -0500
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5BK0OHtl022017;
 Sat, 20 Dec 2025 16:53:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=3hkZ7c
 G/gV2MyP/dpwS8vxeXym3IpzbpoX/t/GLkHtI=; b=Rgx7vTXT/avogpidlJLvXN
 Envmt8fSez9xGJ6ELtUOyrNe0S+4LbVwEx0YVDLgap+eUfhimLu4L54xdvlGQo10
 FswP1CY2cL+mIgrj2vNhVaYxUckmfBV2bnDxqJ8cc7gRasX7D4dUyXUlkpB16+gJ
 2J40k+gWClnQVFCJAG8caGbnZndqbkSHO6qMj/ONjAqwRQhFtMvyFuDuwmDN80nO
 Qy2meEEcvu79PWLYyH80BYsryKgWH7hczYiWN4Y2wgpgMWxWG+b3MKBbMSm7wWhD
 q93gwvhe/HuUOkA1uSiMwDG+UDmzjhewl1BEJIXtA0EArkKXYZcvKTuo5fRGHrzQ
 ==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4b5h7hj3q3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Sat, 20 Dec 2025 16:53:34 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5BKEoqeY003473;
 Sat, 20 Dec 2025 16:53:33 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4b4qvus2u1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Sat, 20 Dec 2025 16:53:33 +0000
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5BKGrTTC14483900
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Sat, 20 Dec 2025 16:53:29 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 2219420049;
 Sat, 20 Dec 2025 16:53:29 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 1F33620040;
 Sat, 20 Dec 2025 16:53:28 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.39.21.142])
 by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Sat, 20 Dec 2025 16:53:27 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.300.41.1.7\))
Subject: Re: [PATCH] grub-mkimage: Add SBAT metadata check
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <20251220142014.mzvk2luwuxn5emlh@tomti.i.net-space.pl>
Date: Sat, 20 Dec 2025 22:23:16 +0530
Cc: grub-devel@gnu.org, sridharm@linux.ibm.com, ssrish@linux.ibm.com,
 stefanb@linux.ibm.com
Message-Id: <0C39CEDE-1D23-44E2-B5B1-D812F08DFF07@linux.ibm.com>
References: <20251219100218.73961-1-sudhakar@linux.ibm.com>
 <20251220142014.mzvk2luwuxn5emlh@tomti.i.net-space.pl>
To: Daniel Kiper <dkiper@net-space.pl>
X-Mailer: Apple Mail (2.3864.300.41.1.7)
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMjIwMDE0NiBTYWx0ZWRfX/KM9AicWaw89
 7ocrTOq2t5MW2vIzoGbFkHCojEmZUzDLrNSxRSI2ra9CHbSuWbdzfexT10u37cNQIlDZyDODxlU
 BmT6GK0clcuqygsIV5+5ufIZn/7eAZTt6NMhZNnWh+rRPtmjTiDGG2IF9zXcYkP57lN1QmhGHB8
 hQijQR6RX9RhgSgjW3OeEfNJOdTfLihnUepgUsnuXj29MCcxiWTiD/gqwF5yHfnEoKKsQ0xDnkG
 Vw4Ps7JFANwT8XMdiNiIW8F0mpy+L+Ot8ZzsydY2PU/6xGLy62JR6GFOiOGaqpy9m2EffEErhxJ
 tKBvp4RIBFn2JPtLi4htmDEjtWoHlS8ugSGjEdInq5/+6WV9edTtMWazNOHTV4qE+onehxeJOKL
 q9hkXx2GPA02mNYRgzPvzpILxIBcKG7ByRBXcOtAY9/6G8n7hoXu9mAhJ65Mx8x+VeA9vmVnFU7
 L0GQ09ofir/do86mCEg==
X-Authority-Analysis: v=2.4 cv=Ba3VE7t2 c=1 sm=1 tr=0 ts=6946d48e cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=wP3pNCr1ah4A:10 a=VkNPw1HP01LnGYTKEx00:22
 a=VnNF1IyMAAAA:8 a=GUSfb25MKGDZzUZSL6UA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: AhU0dA9q8mUl8yAYQmyXBiUhNYimNH_8
X-Proofpoint-GUID: AhU0dA9q8mUl8yAYQmyXBiUhNYimNH_8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-12-20_03,2025-12-19_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 bulkscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2512120000 definitions=main-2512200146
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Cgo+IE9uIDIwIERlYyAyMDI1LCBhdCA3OjUw4oCvUE0sIERhbmllbCBLaXBlciA8ZGtpcGVyQG5l
dC1zcGFjZS5wbD4gd3JvdGU6Cj4gCj4gT24gRnJpLCBEZWMgMTksIDIwMjUgYXQgMDM6MzI6MThQ
TSArMDUzMCwgU3VkaGFrYXIgS3VwcHVzYW15IHdyb3RlOgo+PiBUaGUgZ3J1Yi1ta2ltYWdlIGRv
ZXMgbm90IGNoZWNrIGlmIHRoZSBTQkFUIG1ldGFkYXRhIGZpbGUgaXMgZW1wdHkgb3Igbm90IHdo
ZW4KPj4gY3JlYXRpbmcgY29yZSBpbWFnZSB3aXRoIHRoZSBTQkFUIG1ldGFkYXRhIGZpbGUuIEl0
IGxlYWRzIHRvIGFkZGluZyB0aGUgZW1wdHkgU0JBVAo+PiBFTEYgbm90ZSBmb3IgUG93ZXJQQyBh
bmQgdGhlIC5zYmF0IHNlY3Rpb24gZm9yIEVGSS4gRml4aW5nIHRoaXMgYnkgY2hlY2tpbmcgdGhl
Cj4+IFNCQVQgbWV0YWRhdGEgZmlsZSBzaXplIGJlZm9yZSBhZGRpbmcgaXQgdG8gdGhlIEVMRiBu
b3RlIG9yIC5zYmF0IHNlY3Rpb24uCj4+IAo+PiBTaWduZWQtb2ZmLWJ5OiBTdWRoYWthciBLdXBw
dXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+Cj4+IC0tLQo+PiB1dGlsL21raW1hZ2UuYyB8
IDkgKysrKysrKy0tCj4+IDEgZmlsZSBjaGFuZ2VkLCA3IGluc2VydGlvbnMoKyksIDIgZGVsZXRp
b25zKC0pCj4+IAo+PiBkaWZmIC0tZ2l0IGEvdXRpbC9ta2ltYWdlLmMgYi91dGlsL21raW1hZ2Uu
Ywo+PiBpbmRleCBmMzY0YTU3MTguLjdjYTU4MGU5OCAxMDA2NDQKPj4gLS0tIGEvdXRpbC9ta2lt
YWdlLmMKPj4gKysrIGIvdXRpbC9ta2ltYWdlLmMKPj4gQEAgLTk2Myw2ICs5NjMsMTIgQEAgZ3J1
Yl9pbnN0YWxsX2dlbmVyYXRlX2ltYWdlIChjb25zdCBjaGFyICpkaXIsIGNvbnN0IGNoYXIgKnBy
ZWZpeCwKPj4gCj4+ICAgaWYgKHNiYXRfcGF0aCAhPSBOVUxMICYmIChpbWFnZV90YXJnZXQtPmlk
ICE9IElNQUdFX0VGSSAmJiBpbWFnZV90YXJnZXQtPmlkICE9IElNQUdFX1BQQykpCj4+ICAgICBn
cnViX3V0aWxfZXJyb3IgKF8oIlNCQVQgZGF0YSBjYW4gYmUgYWRkZWQgb25seSB0byBFRkkgb3Ig
cG93ZXJwYy1pZWVlMTI3NSBpbWFnZXMiKSk7Cj4+ICsgIGVsc2UgaWYgKHNiYXRfcGF0aCAhPSBO
VUxMKQo+PiArICAgIHsKPj4gKyAgICAgIHNiYXRfc2l6ZSA9IGdydWJfdXRpbF9nZXRfaW1hZ2Vf
c2l6ZSAoc2JhdF9wYXRoKTsKPj4gKyAgICAgIGlmICghc2JhdF9zaXplKQo+IAo+IEkgdGhpbmsg
aXQgaXMgbm90IGZ1bGx5IGNvcnJlY3QuIFNCQVQgc2hvdWxkIGNvbnRhaW4gYXQgbGVhc3QgaGVh
ZGVyLgoKWWVzLCB5b3UgYXJlIGNvcnJlY3QuCgpUaGFuayB5b3UgRGFuaWVsLiBJIHdpbGwgY29y
cmVjdCBpdCBvbiB2MQoKVGhhbmtzLApTdWRoYWthcgoKPiAKPiBEYW5pZWwKCgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
