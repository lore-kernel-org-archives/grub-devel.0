Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6919CCF2570
	for <grub-devel@archiver.kernel.org>; Wed, 19 Nov 2025 05:57:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vLbBj-0004CI-MD; Wed, 19 Nov 2025 00:57:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vLbBh-0004Bv-5X
 for grub-devel@gnu.org; Wed, 19 Nov 2025 00:57:05 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vLbBe-0001JS-LV
 for grub-devel@gnu.org; Wed, 19 Nov 2025 00:57:04 -0500
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5AIHAO1X027269;
 Wed, 19 Nov 2025 05:56:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=M+7or1
 Zo6JJlhITjt9Eo0+GIaShT5mYXXiuVGeQ1SJg=; b=iQuvA0ttVnAyc/GBHxI4ix
 18VKDrKqDWlpn1ceb2Se/8x9DdlCebWPUoD+dvpHvxse0xSXF42XGy9TN1YoofOz
 hxMLId2bZwXXuSzYuG++j6/puC4tg1TCpCi5W98Jgw4u0lBdF6Jr7uZ8lR7vDXMF
 jZ/ipaWe2LyRbd+GQTOfOb34JZFbYJZQyQ+iyMCIkusFsD6LwcpMOHg5kYAuEpT2
 8kY4qQ61LonXehuMMM6R9Wjq0bb1avlE7H3+BifMRLgqAVQZW21bq+Ck8AAeRKVV
 Fs6t1asOBLW6RGcMQTAxmMoecGadHTYdbBtNwqIqi1rz6H3wYI2Cxc5kBaglQKhg
 ==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4aejgwx2s0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 19 Nov 2025 05:56:59 +0000 (GMT)
Received: from m0356516.ppops.net (m0356516.ppops.net [127.0.0.1])
 by pps.reinject (8.18.1.12/8.18.0.8) with ESMTP id 5AJ5oFme003981;
 Wed, 19 Nov 2025 05:56:58 GMT
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4aejgwx2rx-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 19 Nov 2025 05:56:58 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5AJ3i0Tv005133;
 Wed, 19 Nov 2025 05:56:58 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4af5bk71w5-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 19 Nov 2025 05:56:57 +0000
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5AJ5uuNm36110720
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 19 Nov 2025 05:56:56 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 0C95020049;
 Wed, 19 Nov 2025 05:56:56 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 2AEEC20040;
 Wed, 19 Nov 2025 05:56:54 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.39.25.137])
 by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Wed, 19 Nov 2025 05:56:53 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.200.81.1.6\))
Subject: Re: [SECURITY PATCH 0/8] GRUB2 vulnerabilities - 2025/11/18
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <20251118180021.2890-1-daniel.kiper@oracle.com>
Date: Wed, 19 Nov 2025 11:26:42 +0530
Cc: oss-security@lists.openwall.com, Daniel Kiper <daniel.kiper@oracle.com>,
 alec.r.brown@oracle.com, glin@suse.com, mbenatto@redhat.com,
 mchang@suse.com, meissner@suse.com, tf@miray.de, volticks@gmail.com
Message-Id: <9E0748CD-4FAE-44CF-A04D-2EFC6B25F3B4@linux.ibm.com>
References: <20251118180021.2890-1-daniel.kiper@oracle.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3864.200.81.1.6)
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: 8RNI96kHIMYtlLaL6_qvOajVREPTgTWH
X-Authority-Analysis: v=2.4 cv=YqwChoYX c=1 sm=1 tr=0 ts=691d5c2b cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=6UeiqGixMTsA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=gR1thqXsAAAA:20 a=mDV3o1hIAAAA:8 a=VnNF1IyMAAAA:8 a=wQr5fyNPRetZXtEMfc8A:9
 a=QEXdDO2ut3YA:10 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-ORIG-GUID: wztWRT8BypeT9bMLeUeLQamP3BHcaW_X
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTE1MDAzMiBTYWx0ZWRfX3DWGjIwfgLod
 se7r2OuAJZLyTl1fMmP0IGC5F5s6Sn4CBpFDg78uHt9bE2YPHG9TXlWRgKIc4I2pQjW9iHsTxcy
 Oox1C9XXVVfQsv4h0kdl4WsPQyLsNfSQoGJurJJgFKlfSP90bqlKVGes7lRjAzd+hm0hwh0pKeJ
 OE9l7MWoOaB9aHmp4gYlXOtXuadoNO4aK/eAeT9jg7qwfhCyx4B+pzQoqA6HkbzMHLSf+cIxVfu
 nhrxhjf/GI8nnmPwtWr8s5GTLQ9XjiFMC5gbdsBMcdVPNyARjcqdl6wJD0vDhqPVQdEDN7nbiCx
 VcIkQQfrFwM/dCm8WHdYG8TjcYTSuQ3CEZwcCVf9M0PnRRaqWaIlNboXoqEUuNaBRe+F56A3LTF
 No4Q5iDAWEPfMDezqxhQq5Jx9vDP4g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-19_01,2025-11-18_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 malwarescore=0
 clxscore=1034 adultscore=0 bulkscore=0 phishscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2510240000
 definitions=main-2511150032
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Cgo+IE9uIDE4IE5vdiAyMDI1LCBhdCAxMTozMOKAr1BNLCBEYW5pZWwgS2lwZXIgdmlhIEdydWIt
ZGV2ZWwgPGdydWItZGV2ZWxAZ251Lm9yZz4gd3JvdGU6Cj4gCj4gSGkgYWxsLAo+IAo+IFRoaXMg
cGF0Y2ggc2V0IGNvbnRhaW5zIGEgYnVuZGxlIG9mIGZpeGVzIGZvciB2YXJpb3VzIHNlY3VyaXR5
IGZsYXdzCj4gZGlzY292ZXJlZCwgYXMgcGFydCBvZiBhIHByby1hY3RpdmUgaGFyZGVuaW5nIGVm
Zm9ydCwgaW4gdGhlIEdSVUIyIGNvZGUKPiByZWNlbnRseS4gVGhlIG1vc3Qgc2V2ZXJlIG9uZSwg
aS5lLiBwb3RlbnRpYWxseSBleHBsb2l0YWJsZSwgaGFzIENWRQo+IGFzc2lnbmVkIGFuZCBpcyBs
aXN0ZWQgYXQgdGhlIGVuZCBvZiB0aGlzIGVtYWlsLgo+IAo+IERldGFpbHMgb2YgZXhhY3RseSB3
aGF0IG5lZWRzIHVwZGF0aW5nIHdpbGwgYmUgcHJvdmlkZWQgYnkgdGhlIHJlc3BlY3RpdmUKPiBk
aXN0cm9zIGFuZCB2ZW5kb3JzIHdoZW4gdXBkYXRlcyBiZWNvbWUgYXZhaWxhYmxlLgo+IAo+IEZ1
bGwgbWl0aWdhdGlvbiBhZ2FpbnN0IENWRSB3aWxsIHJlcXVpcmUgdXBkYXRlZCBzaGltIHdpdGgg
bGF0ZXN0IFNCQVQKPiAoU2VjdXJlIEJvb3QgQWR2YW5jZWQgVGFyZ2V0aW5nKSBbMV0gZGF0YSBw
cm92aWRlZCBieSBkaXN0cm9zIGFuZCB2ZW5kb3JzLgo+IFRoaXMgdGltZSBVRUZJIHJldm9jYXRp
b24gbGlzdCAoZGJ4KSB3aWxsIG5vdCBiZSB1c2VkIGFuZCByZXZvY2F0aW9uIG9mIGJyb2tlbgo+
IGFydGlmYWN0cyB3aWxsIGJlIGRvbmUgd2l0aCBTQkFUIG9ubHkuIEZvciBpbmZvcm1hdGlvbiBv
biBob3cgdG8gYXBwbHkgdGhlCj4gbGF0ZXN0IFNCQVQgcmV2b2NhdGlvbnMsIHBsZWFzZSBzZWUg
bW9rdXRpbCgxKS4gVmVuZG9yIHNoaW1zIG1heSBleHBsaWNpdGx5Cj4gcGVybWl0IGtub3duIG9s
ZGVyIGJvb3QgYXJ0aWZhY3RzIHRvIGJvb3QuCj4gCj4gVXBkYXRlZCBHUlVCMiwgc2hpbSBhbmQg
b3RoZXIgYm9vdCBhcnRpZmFjdHMgZnJvbSBhbGwgdGhlIGFmZmVjdGVkIHZlbmRvcnMgd2lsbAo+
IGJlIG1hZGUgYXZhaWxhYmxlIHdoZW4gdGhlIGVtYmFyZ28gbGlmdHMgb3Igc29tZSB0aW1lIHRo
ZXJlYWZ0ZXIuCj4gCj4gSSBhbSBwb3N0aW5nIGFsbCB0aGUgR1JVQjIgdXBzdHJlYW0gcGF0Y2hl
cyB3aGljaCBmaXggYWxsIHNlY3VyaXR5IGJ1Z3MgZm91bmQKPiBhbmQgcmVwb3J0ZWQgdXAgdW50
aWwgbm93LiBBZmZlY3RlZCBMaW51eCBkaXN0cm9zIGNhcnJ5IG9yIHdpbGwgY2Fycnkgc29vbiBv
bmUKPiBmb3JtIG9yIGFub3RoZXIgb2YgdGhlc2UgcGF0Y2hlcy4gTm93IGFsbCB0aGUgR1JVQjIg
dXBzdHJlYW0gcGF0Y2hlcyBhcmUgaW4KPiB0aGUgR1JVQjIgZ2l0IHJlcG9zaXRvcnkgWzJdIHRv
by4KPiAKPiBJIHdvdWxkIGxpa2UgdG8gdGhhbmsgQWxlYyBCcm93biwgSmFtaWUgYW5kIFRob21h
cyBGcmF1ZW5kb3JmZXIgZm9yIHJlc3BvbnNpYmxlCj4gZGlzY2xvc3VyZSBhbmQgcHJlcGFyYXRp
b24gb2YgcGF0Y2hlcyBuZWVkZWQgdG8gZml4IGtub3duIGlzc3Vlcy4gTWFyY28gQmVuYXR0bwo+
IGhhcyBiZWVuIGhlbHBpbmcgd2l0aCBhc3NpZ25pbmcgQ1ZFcyBhbmQgc2NvcmVzIGZvciB0aGUg
aXNzdWVzLiBUaGFuayB5b3UhCj4gCj4gRGFuaWVsCj4gCj4gWzFdIGh0dHBzOi8vZ2l0aHViLmNv
bS9yaGJvb3Qvc2hpbS9ibG9iL21haW4vU0JBVC5tZAo+ICAgIGh0dHBzOi8vZ2l0aHViLmNvbS9y
aGJvb3Qvc2hpbS9ibG9iL21haW4vRGVsaXZlcmluZ19TYmF0X1Jldm9jYXRpb25zLm1kCj4gCj4g
WzJdIGh0dHBzOi8vZ2l0LnNhdmFubmFoLmdudS5vcmcvZ2l0d2ViLz9wPWdydWIuZ2l0Cj4gICAg
aHR0cHM6Ly9naXQuc2F2YW5uYWguZ251Lm9yZy9naXQvZ3J1Yi5naXQKPiAKPiAqKioqKioqKioq
KioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioq
KioqKioqKioqKioqCj4gCj4gQ1ZFLTIwMjUtNTQ3NzA6IE1pc3NpbmcgdW5yZWdpc3RlciBjYWxs
IGZvciBuZXRfc2V0X3ZsYW4gY29tbWFuZCBtYXkgbGVhZCB0byB1c2UtYWZ0ZXItZnJlZQo+IENW
U1M6My4xL0FWOkwvQUM6SC9QUjpOL1VJOk4vUzpVL0M6TC9JOkwvQTpMIC0gNC45Cj4gCj4gVGhl
IG5ldF9zZXRfdmxhbiBjb21tYW5kIGlzIHJlZ2lzdGVyZWQgaW4gdGhlIG5ldCBtb2R1bGUgZHVy
aW5nIGxvYWQuIEhvd2V2ZXIsCj4gdGhlIGNvbW1hbmQgaXMgbm90IHVucmVnaXN0ZXJlZCBhdCB0
aGUgbW9kdWxlIHVubG9hZC4gU28sIHRoaXMgbWF5IGxlYWQgdG8KPiB1c2UtYWZ0ZXItZnJlZSBp
c3N1ZSB3aGVuIHRoZSBuZXRfc2V0X3ZsYW4gY29tbWFuZCBpcyBpbnZva2VkIGFmdGVyIHRoZQo+
IG5ldCBtb2R1bGUgdW5sb2FkLgo+IAo+IFJlcG9ydGVkLWJ5OiBUaG9tYXMgRnJhdWVuZG9yZmVy
Cj4gCj4gKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioq
KioqKioqKioqKioqKioqKioqKioqKioqKioqKgo+IAo+IENWRS0yMDI1LTU0NzcxOiBncnViX2Zp
bGVfY2xvc2UoKSBkb2VzIG5vdCBwcm9wZXJseSBjb250cm9scyB0aGUgZnMgcmVmY291bnQKPiBD
VlNTOjMuMS9BVjpML0FDOkgvUFI6Ti9VSTpOL1M6VS9DOkwvSTpML0E6TCAtIDQuOQo+IAo+IFdo
ZW4gY2xvc2luZyBhIGZpbGUgdGhlIGdydWJfZmlsZV9jbG9zZSgpIG1pc3NlcyB0byBkZXJlZmVy
ZW5jZSB0aGUgZmlsZXN5c3RlbQo+IHN0cnVjdHVyZSBsZWFkaW5nIHRvIHBvc3NpYmxlIGludmFs
aWQgcmVmZXJlbmNlIHRvIHRoZSBmaWxlLT5mcy0+bW9kIHBvaW50ZXIuCj4gSXQgbWF5IGxlYWQg
dG8gYSB1c2UtYWZ0ZXItZnJlZSB2dWxuZXJhYmlsaXR5Lgo+IAo+IFJlcG9ydGVkLWJ5OiBUaG9t
YXMgRnJhdWVuZG9yZmVyCj4gCj4gKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioq
KioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKgo+IAo+IENWRS0yMDI1
LTYxNjYxOiBPdXQtb2YtYm91bmRzIHdyaXRlIGluIGdydWJfdXNiX2dldF9zdHJpbmcoKSBmdW5j
dGlvbgo+IENWU1M6My4xL0FWOlAvQUM6SC9QUjpOL1VJOk4vUzpVL0M6Ti9JOkwvQTpIIC0gNC44
Cj4gCj4gV2hlbiByZWFkaW5nIHN0cmluZ3MgZnJvbSBhIFVTQiBkZXZpY2UgaW4gZ3J1Yl91c2Jf
Z2V0X3N0cmluZygpIGZ1bmN0aW9uIHRoZQo+IGluaXRpYWwgbGVuZ3RoIGlzIHRha2VuIGZyb20g
Zmlyc3QgbWVzc2FnZSByZWFkLiBUaGVuIHRoaXMgdmFsdWUgaXMgdXNlZCB0bwo+IGFsbG9jYXRl
IG1lbW9yeSBmb3IgVVRGLTggZGVzdGluYXRpb24gc3RyaW5nLiBIb3dldmVyLCBkdXJpbmcgY29u
dmVyc2lvbiB0aGUKPiBsZW5ndGggdmFsdWUgaXMgdGFrZW4gZnJvbSB0aGUgc2Vjb25kIFVTQiBk
ZXZpY2UgcmVhZC4gVGhpcyBjYW4gYmUgZGFuZ2Vyb3VzCj4gaWYgbWFsaWNpb3VzIFVTQiBkZXZp
Y2VzIGFyZSBjb25uZWN0ZWQgYmVjYXVzZSB0aGV5IG1heSBleHBvc2Ugc21hbGxlciBpbml0aWFs
Cj4gbGVuZ3RoIHZhbHVlLCB1c2VkIGZvciBtZW1vcnkgYWxsb2NhdGlvbiwgYW5kIHN1YnNlcXVl
bnQgcmVhZCBtYXkgcHJvdmlkZQo+IGxhcmdlciBsZW5ndGgsIHVzZWQgZHVyaW5nIGNvbnZlcnNp
b24uIFN1Y2ggYmVoYXZpb3IgbWF5IGxlYWQgdG8gaGVhcCBvdmVyZmxvdwo+IGR1cmluZyBVVEYt
MTYgdG8gVVRGLTggY29udmVyc2lvbi4KPiAKPiBSZXBvcnRlZC1ieTogSmFtaWUKPiAKPiAqKioq
KioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioq
KioqKioqKioqKioqKioqKioqCj4gCj4gQ1ZFLTIwMjUtNjE2NjI6IE1pc3NpbmcgdW5yZWdpc3Rl
ciBjYWxsIGZvciBnZXR0ZXh0IGNvbW1hbmQgbWF5IGxlYWQgdG8gdXNlLWFmdGVyLWZyZWUKPiBD
VlNTOjMuMS9BVjpML0FDOkgvUFI6Ti9VSTpOL1M6VS9DOkwvSTpML0E6TCAtIDQuOQo+IAo+IFRo
ZSBnZXR0ZXh0IGNvbW1hbmQgaXMgcmVnaXN0ZXJlZCBpbiB0aGUgZ2V0dGV4dCBtb2R1bGUgZHVy
aW5nIGxvYWQuIEhvd2V2ZXIsCj4gdGhlIGNvbW1hbmQgaXMgbm90IHVucmVnaXN0ZXJlZCBhdCB0
aGUgbW9kdWxlIHVubG9hZC4gU28sIHRoaXMgbWF5IGxlYWQgdG8KPiB1c2UtYWZ0ZXItZnJlZSBp
c3N1ZSB3aGVuIHRoZSBnZXR0ZXh0IGNvbW1hbmQgaXMgaW52b2tlZCBhZnRlciB0aGUgZ2V0dGV4
dAo+IG1vZHVsZSB1bmxvYWQuCj4gCj4gUmVwb3J0ZWQtYnk6IEFsZWMgQnJvd24KPiAKPiAqKioq
KioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioq
KioqKioqKioqKioqKioqKioqCj4gCj4gQ1ZFLTIwMjUtNjE2NjM6IE1pc3NpbmcgdW5yZWdpc3Rl
ciBjYWxsIGZvciBub3JtYWwgY29tbWFuZHMgbWF5IGxlYWQgdG8gdXNlLWFmdGVyLWZyZWUKPiBD
VlNTOjMuMS9BVjpML0FDOkgvUFI6Ti9VSTpOL1M6VS9DOkwvSTpML0E6TCAtIDQuOQo+IAo+IFRo
ZSBub3JtYWwgY29tbWFuZCBpcyByZWdpc3RlcmVkIGluIHRoZSBub3JtYWwgbW9kdWxlIGR1cmlu
ZyBsb2FkLiBIb3dldmVyLCB0aGUKPiBjb21tYW5kIGlzIG5vdCB1bnJlZ2lzdGVyZWQgYXQgdGhl
IG1vZHVsZSB1bmxvYWQuIFNvLCB0aGlzIG1heSBsZWFkIHRvIHVzZS1hZnRlci1mcmVlCj4gaXNz
dWUgd2hlbiB0aGUgbm9ybWFsIGNvbW1hbmQgaXMgaW52b2tlZCBhZnRlciB0aGUgbm9ybWFsIG1v
ZHVsZSB1bmxvYWQuCj4gCj4gUmVwb3J0ZWQtYnk6IEFsZWMgQnJvd24KPiAKPiAqKioqKioqKioq
KioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioq
KioqKioqKioqKioqCj4gCj4gQ1ZFLTIwMjUtNjE2NjQ6IE1pc3NpbmcgdW5yZWdpc3RlciBjYWxs
IGZvciBub3JtYWxfZXhpdCBjb21tYW5kIG1heSBsZWFkIHRvIHVzZS1hZnRlci1mcmVlCj4gQ1ZT
UzozLjEvQVY6TC9BQzpIL1BSOk4vVUk6Ti9TOlUvQzpML0k6TC9BOkwgLSA0LjkKPiAKPiBUaGUg
bm9ybWFsX2V4aXQgY29tbWFuZCBpcyByZWdpc3RlcmVkIGluIHRoZSBub3JtYWwgbW9kdWxlIGR1
cmluZyBsb2FkLiBIb3dldmVyLAo+IHRoZSBjb21tYW5kIGlzIG5vdCB1bnJlZ2lzdGVyZWQgYXQg
dGhlIG1vZHVsZSB1bmxvYWQuIFNvLCB0aGlzIG1heSBsZWFkIHRvIHVzZS1hZnRlci1mcmVlCj4g
aXNzdWUgd2hlbiB0aGUgbm9ybWFsX2V4aXQgY29tbWFuZCBpcyBpbnZva2VkIGFmdGVyIHRoZSBu
b3JtYWwgbW9kdWxlIHVubG9hZC4KPiAKPiBSZXBvcnRlZC1ieTogQWxlYyBCcm93bgo+IAo+ICoq
KioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioq
KioqKioqKioqKioqKioqKioqKioKPiAKPiAqKiogU2VjdXJpdHkgcmVjb21tZW5kYXRpb24gKioq
Cj4gCj4gV2UgaGF2ZSBvYnNlcnZlZCB0aGUgc2FtZSBtaXNzaW5nIHVucmVnaXN0ZXIgYmVoYXZp
b3IgZm9yIHRoZSBmdW5jdGlvbmFsX3Rlc3QKPiBhbmQgYWxsX2Z1bmN0aW9uYWxfdGVzdCBjb21t
YW5kcy4gSG93ZXZlciwgYm90aCBjb21tYW5kcyBhcmUgcGFydCBvZiB0aGUgR1JVQidzCj4gdGVz
dCBsaWJyYXJ5IGFuZCBzaG91bGQgbm90IGJlIGluY2x1ZGVkIGluIEdSVUIgaW1hZ2VzIHRhcmdl
dGluZyBwcm9kdWN0aW9uCj4gZW52aXJvbm1lbnRzLiBHaXZlbiB0aGUgc3RhdGVtZW50IGFib3Zl
IHdlIG9wdGVkIHRvIG5vdCBhc3NpZ24gQ1ZFcyBmb3Igc3VjaAo+IGNhc2VzIGFuZCBpbnN0ZWFk
IHN0cm9uZ2x5IHJlY29tbWVuZCB0aGF0IEdSVUIncyB1c2VycyB0byBub3QgaW5jbHVkZSBib3Ro
Cj4gZnVuY3Rpb25sX3Rlc3QgYW5kIGFsbF9mdW5jdGlvbmFsX3Rlc3QgY29tbWFuZHMgaW4gdGhl
IHByb2R1Y3Rpb24gR1JVQiBpbWFnZXMuCj4gCj4gKioqKioqKioqKioqKioqKioqKioqKioqKioq
KioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKgo+IAo+
IGdydWItY29yZS9jb21tYW5kcy90ZXN0LmMgICAgICAgICAgICAgfCAgMiArLQo+IGdydWItY29y
ZS9jb21tYW5kcy91c2J0ZXN0LmMgICAgICAgICAgfCAgNCArKy0tCj4gZ3J1Yi1jb3JlL2dldHRl
eHQvZ2V0dGV4dC5jICAgICAgICAgICB8IDE5ICsrKysrKysrKysrKy0tLS0tLS0KPiBncnViLWNv
cmUva2Vybi9maWxlLmMgICAgICAgICAgICAgICAgIHwgIDYgKysrLS0tCj4gZ3J1Yi1jb3JlL25l
dC9uZXQuYyAgICAgICAgICAgICAgICAgICB8ICAxICsKPiBncnViLWNvcmUvbm9ybWFsL21haW4u
YyAgICAgICAgICAgICAgIHwgMTIgKysrKysrKy0tLS0tCj4gZ3J1Yi1jb3JlL3Rlc3RzL2xpYi9m
dW5jdGlvbmFsX3Rlc3QuYyB8ICA3ICsrKystLS0KPiA3IGZpbGVzIGNoYW5nZWQsIDMwIGluc2Vy
dGlvbnMoKyksIDIxIGRlbGV0aW9ucygtKQo+IAo+IEFsZWMgQnJvd24gKDMpOgo+ICAgICAgZ2V0
dGV4dC9nZXR0ZXh0OiBVbnJlZ2lzdGVyIGdldHRleHQgY29tbWFuZCBvbiBtb2R1bGUgdW5sb2Fk
Cj4gICAgICBub3JtYWwvbWFpbjogVW5yZWdpc3RlciBjb21tYW5kcyBvbiBtb2R1bGUgdW5sb2Fk
Cj4gICAgICB0ZXN0cy9saWIvZnVuY3Rpb25hbF90ZXN0OiBVbnJlZ2lzdGVyIGNvbW1hbmRzIG9u
IG1vZHVsZSB1bmxvYWQKPiAKPiBKYW1pZSAoMik6Cj4gICAgICBjb21tYW5kcy91c2J0ZXN0OiBV
c2UgY29ycmVjdCBzdHJpbmcgbGVuZ3RoIGZpZWxkCj4gICAgICBjb21tYW5kcy91c2J0ZXN0OiBF
bnN1cmUgc3RyaW5nIGxlbmd0aCBpcyBzdWZmaWNpZW50IGluIHVzYiBzdHJpbmcgcHJvY2Vzc2lu
Zwo+IAo+IFRob21hcyBGcmF1ZW5kb3JmZXIgfCBNaXJheSBTb2Z0d2FyZSAoMyk6Cj4gICAgICBj
b21tYW5kcy90ZXN0OiBGaXggZXJyb3IgaW4gcmVjdXJzaW9uIGRlcHRoIGNhbGN1bGF0aW9uCj4g
ICAgICBrZXJuL2ZpbGU6IENhbGwgZ3J1Yl9kbF91bnJlZigpIGFmdGVyIGZzLT5mc19jbG9zZSgp
Cj4gICAgICBuZXQvbmV0OiBVbnJlZ2lzdGVyIG5ldF9zZXRfdmxhbiBjb21tYW5kIG9uIHVubG9h
ZAo+IAoKClRoYW5rIHlvdSBmb3IgYWxsIG9mIHRoZSBmaXhlcy4KCkZvciBhbGwgdGhlIHBhdGNo
IFJldmlld2VkLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+
CgpUaGFua3MsClN1ZGhha2FyCiAgCj4gCj4gX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KPiBHcnViLWRldmVsIG1haWxpbmcgbGlzdAo+IEdydWItZGV2ZWxA
Z251Lm9yZwo+IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnVi
LWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUu
b3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
