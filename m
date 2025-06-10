Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 62FD9C5B552
	for <grub-devel@archiver.kernel.org>; Tue, 10 Jun 2025 16:24:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uP1lw-0005K2-6o; Tue, 10 Jun 2025 12:24:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uP1ib-0004GU-W5
 for grub-devel@gnu.org; Tue, 10 Jun 2025 12:20:58 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uP1ia-0003PD-7J
 for grub-devel@gnu.org; Tue, 10 Jun 2025 12:20:57 -0400
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 55AAkfH3006836;
 Tue, 10 Jun 2025 16:20:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=Drb4CQ
 qBZYMfI3pWdca2zB4DSlOkKfEgdvb83LciKFc=; b=ixHYYRzp2gKkYOK2RsppuB
 vDxfmqvyA4qn/g86aRkU/RU//F+bVGzrdAAqD5igeTg6TEaOeH4QjuFiMJFDmq/B
 RBRzbS69Tffzbq6XZQG6pKSZVGTBYcwV5UbxPCfqj/n664noZ7fF+m7+6ZFZRv/f
 uoh8xjiznyRzvcRXRxSgmGXaqW5h4AI5gUZIc+A5I2V1/nRET05AGfLjyuO9BO1+
 SWrHJQGNGG862GZ6SijEZ/Zk1+PF0u3vHrerHrkSTD+N3p/jEOuYT9QMfhsskbxS
 CFUpPK3MgMB44MCsDNDKvLRihnZhiVXGltqnv2UtEb+o+UirGGyc29ojclE5Qb0Q
 ==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 474x4m4ma6-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 10 Jun 2025 16:20:53 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 55ADQ39i015369;
 Tue, 10 Jun 2025 16:20:53 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4750rp39jn-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 10 Jun 2025 16:20:53 +0000
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com
 [10.241.53.104])
 by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 55AGKpT624248828
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 10 Jun 2025 16:20:52 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 9C5925805D;
 Tue, 10 Jun 2025 16:20:51 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id DFE8358052;
 Tue, 10 Jun 2025 16:20:50 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 10 Jun 2025 16:20:50 +0000 (GMT)
MIME-Version: 1.0
Date: Tue, 10 Jun 2025 21:50:50 +0530
From: sudhakar <sudhakar@linux.ibm.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, msuchanek@suse.com, mlewando@redhat.com,
 stefanb@linux.ibm.com, avnish@linux.ibm.com, nayna@linux.ibm.com,
 ltcgcw@linux.vnet.ibm.com, ssrish@linux.ibm.com
Subject: Re: [PATCH v2 08/21] appended signatures: import GNUTLS's ASN.1
 description files
In-Reply-To: <20250528155513.4isfozt2trnw73z4@tomti.i.net-space.pl>
References: <20250326193242.703506-1-sudhakar@linux.ibm.com>
 <20250326193242.703506-9-sudhakar@linux.ibm.com>
 <20250528155513.4isfozt2trnw73z4@tomti.i.net-space.pl>
Message-ID: <d24b135dfabe9aeb0ceca77412458f0c@linux.ibm.com>
X-Sender: sudhakar@linux.ibm.com
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=Y4X4sgeN c=1 sm=1 tr=0 ts=68485b65 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=kj9zAlcOel0A:10 a=6IFa9wvqVegA:10 a=NEAV23lmAAAA:8 a=JuTF4qcAAAAA:8
 a=VnNF1IyMAAAA:8 a=Xyl4tBJ2dcBe5JjixxwA:9
 a=CjuIK1q_8ugA:10 a=WlT8qwTXB_Kj6um4hl3b:22
X-Proofpoint-GUID: m90zBaviQe7da8PeLVW_rPjF7QHvCzAh
X-Proofpoint-ORIG-GUID: m90zBaviQe7da8PeLVW_rPjF7QHvCzAh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNjEwMDEzMSBTYWx0ZWRfX30gyccYCdYc1
 j0IRCJQSasXgmhbnVlBRzNE6Iz7aRbWNNsg0F0FPhbkoYsWqwEWLGpIwbeRa5+ypuxap1jxaCYp
 fLLj7MjC9Lba1m15+gFH6PuJ/9fqpGBbyPLFxSpfUlOxkJqbPiBMpZ+VTCfZyYg97xyMriCkX9C
 x/S5RK3Jby01b4fiyt21RWaqGsTaHLxiik4P1hkmhr9dH9WzaC/ki2Ln4ksWfjTG+VPVemjExZ9
 meUZ6VlJYTKONpAmuqQ37zWBoK8DNixHYjow7Q9DAowtDaJHK4EbjVCzT5fLTy5FNsSHVjKbGfA
 QMFvMFpIh2KxEy7RY3jC+j6fGVADVh92LgEY3FwbMnOklMm3QVl1bQZXatKApDnH43BxBtiQfjT
 Zp9ehfp1/7JnsYuaa+4PVnn7FodisqbBJGyi/GvkRXA91silGorZ026dvJcYZjqL2Bz/Z81a
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-06-10_07,2025-06-10_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 mlxlogscore=999 spamscore=0
 clxscore=1015 lowpriorityscore=0 malwarescore=0 bulkscore=0 adultscore=0
 impostorscore=0 suspectscore=0 phishscore=0 mlxscore=0 priorityscore=1501
 classifier=spam authscore=0 authtc=n/a authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2505280000
 definitions=main-2506100131
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGkgRGFuaWVsLAoKVGhhbmsgeW91IGZvciB5b3VyIHZhbHVhYmxlIHJldmlldy4gYWRkcmVzc2Vk
IGFsbCB0aGUgYmVsb3cgcmV2aWV3IApjb21tZW50cyBpbiB2My4KClRoYW5rcywKU3VkaGFrYXIg
S3VwcHVzbWF5CgpPbiAyMDI1LTA1LTI4IDIxOjI1LCBEYW5pZWwgS2lwZXIgd3JvdGU6Cj4gT24g
VGh1LCBNYXIgMjcsIDIwMjUgYXQgMDE6MDI6MjlBTSArMDUzMCwgU3VkaGFrYXIgS3VwcHVzYW15
IHdyb3RlOgo+PiBGcm9tOiBEYW5pZWwgQXh0ZW5zIDxkamFAYXh0ZW5zLm5ldD4KPj4gCj4+IElu
IG9yZGVyIHRvIHBhcnNlIFBLQ1MjNyBtZXNzYWdlcyBhbmQgWC41MDkgY2VydGlmaWNhdGVzIHdp
dGggCj4+IGxpYnRhc24xLAo+PiB3ZSBuZWVkIHNvbWUgaW5mb3JtYXRpb24gYWJvdXQgaG93IHRo
ZXkgYXJlIGVuY29kZWQuCj4+IAo+PiBXZSBnZXQgdGhlc2UgZnJvbSBHTlVUTFMsIHdoaWNoIGhh
cyB0aGUgYmVuZWZpdCB0aGF0IHRoZXkgc3VwcG9ydCB0aGUKPj4gZmVhdHVyZXMgd2UgbmVlZCBh
bmQgYXJlIHdlbGwgdGVzdGVkLgo+PiAKPj4gVGhlIEdOVVRMUyBmaWxlcyBhcmUgZnJvbToKPj4g
Cj4+IC0gCj4+IGh0dHBzOi8vZ2l0aHViLmNvbS9nbnV0bHMvZ251dGxzL2Jsb2IvODU3NTQzY2My
NDExNDQzMWRkNWRkZTBlODNjMmM0NGI5YjdlNjA1MC9saWIvZ251dGxzX2FzbjFfdGFiLmMKPj4g
LSAKPj4gaHR0cHM6Ly9naXRodWIuY29tL2dudXRscy9nbnV0bHMvYmxvYi84NTc1NDNjYzI0MTE0
NDMxZGQ1ZGRlMGU4M2MyYzQ0YjliN2U2MDUwL2xpYi9wa2l4X2FzbjFfdGFiLmMKPiAKPiBEbyB3
ZSBpbXBvcnQgbGF0ZXN0IHZlcnNpb25zPwoKaW1wb3J0ZWQgbGF0ZXN0IHZlcnNpb24gaW4gdjMK
Cj4+IFRoZSBHTlVUTFMgbGljZW5zZSBpcyBMR1BMdjIuMSssIHdoaWNoIGlzIEdQTHYzIGNvbXBh
dGlibGUsIGFsbG93aW5nCj4+IHVzIHRvIGltcG9ydCBpdCB3aXRob3V0IGlzc3VlLgo+PiAKPj4g
U2lnbmVkLW9mZi1ieTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+Cj4+IFNpZ25lZC1v
ZmYtYnk6IFN1ZGhha2FyIEt1cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4KPj4gUmV2
aWV3ZWQtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGludXguaWJtLmNvbT4KPj4gUmV2aWV3
ZWQtYnk6IEF2bmlzaCBDaG91aGFuIDxhdm5pc2hAbGludXguaWJtLmNvbT4KPj4gLS0tCj4+ICAu
Li4vY29tbWFuZHMvYXBwZW5kZWRzaWcvZ251dGxzX2FzbjFfdGFiLmMgICAgfCAxMjEgKysrKysK
Pj4gIC4uLi9jb21tYW5kcy9hcHBlbmRlZHNpZy9wa2l4X2FzbjFfdGFiLmMgICAgICB8IDQ4NCAK
Pj4gKysrKysrKysrKysrKysrKysrCj4+ICAyIGZpbGVzIGNoYW5nZWQsIDYwNSBpbnNlcnRpb25z
KCspCj4+ICBjcmVhdGUgbW9kZSAxMDA2NDQgZ3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVuZGVkc2ln
L2dudXRsc19hc24xX3RhYi5jCj4+ICBjcmVhdGUgbW9kZSAxMDA2NDQgZ3J1Yi1jb3JlL2NvbW1h
bmRzL2FwcGVuZGVkc2lnL3BraXhfYXNuMV90YWIuYwo+PiAKPj4gZGlmZiAtLWdpdCBhL2dydWIt
Y29yZS9jb21tYW5kcy9hcHBlbmRlZHNpZy9nbnV0bHNfYXNuMV90YWIuYyAKPj4gYi9ncnViLWNv
cmUvY29tbWFuZHMvYXBwZW5kZWRzaWcvZ251dGxzX2FzbjFfdGFiLmMKPj4gbmV3IGZpbGUgbW9k
ZSAxMDA2NDQKPj4gaW5kZXggMDAwMDAwMDAwLi5kZGQxMzE0ZTYKPj4gLS0tIC9kZXYvbnVsbAo+
PiArKysgYi9ncnViLWNvcmUvY29tbWFuZHMvYXBwZW5kZWRzaWcvZ251dGxzX2FzbjFfdGFiLmMK
Pj4gQEAgLTAsMCArMSwxMjEgQEAKPj4gKyNpbmNsdWRlIDxncnViL21tLmg+Cj4+ICsjaW5jbHVk
ZSA8Z3J1Yi9saWJ0YXNuMS5oPgo+PiArCj4+ICtjb25zdCBhc24xX3N0YXRpY19ub2RlIGdudXRs
c19hc24xX3RhYltdID0gewo+IAo+IHMvZ251dGxzX2FzbjFfdGFiL2dydWJfZ251dGxzX2FzbjFf
dGFiL2cKPiAKPiBbLi4uXQo+IAo+PiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2Fw
cGVuZGVkc2lnL3BraXhfYXNuMV90YWIuYyAKPj4gYi9ncnViLWNvcmUvY29tbWFuZHMvYXBwZW5k
ZWRzaWcvcGtpeF9hc24xX3RhYi5jCj4+IG5ldyBmaWxlIG1vZGUgMTAwNjQ0Cj4+IGluZGV4IDAw
MDAwMDAwMC4uYWRlZjY5ZDk1Cj4+IC0tLSAvZGV2L251bGwKPj4gKysrIGIvZ3J1Yi1jb3JlL2Nv
bW1hbmRzL2FwcGVuZGVkc2lnL3BraXhfYXNuMV90YWIuYwo+PiBAQCAtMCwwICsxLDQ4NCBAQAo+
PiArI2luY2x1ZGUgPGdydWIvbW0uaD4KPj4gKyNpbmNsdWRlIDxncnViL2xpYnRhc24xLmg+Cj4+
ICsKPj4gK2NvbnN0IGFzbjFfc3RhdGljX25vZGUgcGtpeF9hc24xX3RhYltdID0gewo+IAo+IHMv
Z251dGxzX2FzbjFfdGFiL2dydWJfcGtpeF9hc24xX3RhYi9nCj4gCj4gRGFuaWVsCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
