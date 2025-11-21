Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2238FCFC518
	for <grub-devel@archiver.kernel.org>; Sat, 22 Nov 2025 02:55:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vMck4-0000tf-Ko; Fri, 21 Nov 2025 20:48:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vMbPd-0004OR-Tz
 for grub-devel@gnu.org; Fri, 21 Nov 2025 19:23:38 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vMbPT-0002bZ-AF
 for grub-devel@gnu.org; Fri, 21 Nov 2025 19:23:34 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5ALECg7Z021998;
 Fri, 21 Nov 2025 14:41:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=sIB7kZ
 GNxUBPEC/csVdd4Ttol8zeSgoSs2IEWgAkuCU=; b=lq/PN2MYvQILBW9OwTWUSf
 J04Vzl0GGnCojYMdspqeanif/GzF/KDRcflh1U+orV564T0VHb91BMyvvNoW4jbL
 tIhR0iPv8lL4dzhhrG6uo3w7PICGXli6pcnqAVp8zhGHYHCcS3OjOYaI+/dPGsFs
 xXO28mnfs2Qd3MDz/WHFX2AXEKrWSdVNwm9HsRwvCqkvn6WSRMIAxwIOuKZxhDXm
 sEi4QRRxv5TEoAPuLSxSFox/NZ+NP5/OWgOue79aoCaLf7R/0Cov+wlQmj1mu/kM
 sYlt2CdsmUDf3W8SRK423UfY/jaZe/G67npyzY5YrKr6P02TVx9Bb2ogzg3KdyPQ
 ==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4aejjwmfrb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 21 Nov 2025 14:41:05 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5ALBUBYk030837;
 Fri, 21 Nov 2025 14:41:04 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4af47ycskx-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 21 Nov 2025 14:41:04 +0000
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com
 [10.20.54.102])
 by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5ALEf2t540501684
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 21 Nov 2025 14:41:02 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 135CD2004B;
 Fri, 21 Nov 2025 14:41:02 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 3CB5320043;
 Fri, 21 Nov 2025 14:41:01 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.124.217.13])
 by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Fri, 21 Nov 2025 14:41:00 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.200.81.1.6\))
Subject: Re: [PATCH] tests: Fix nonnative tests labeled as native
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <20251121052941.1276855-1-development@efficientek.com>
Date: Fri, 21 Nov 2025 20:10:48 +0530
Cc: Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>
Message-Id: <2E4D7063-986C-40D6-A62D-69C4910A76A5@linux.ibm.com>
References: <20251121052941.1276855-1-development@efficientek.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3864.200.81.1.6)
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=BanVE7t2 c=1 sm=1 tr=0 ts=69207a01 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=6UeiqGixMTsA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=mDV3o1hIAAAA:8 a=mDawjr_wAAAA:8 a=VnNF1IyMAAAA:8 a=uTw2e0WmZukasTKRyhIA:9
 a=QEXdDO2ut3YA:10 a=PQcbNEmgcmiE31l78FTG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTE1MDAzMiBTYWx0ZWRfXxQJFGSHm419N
 cXp/+GUeOyzxsQHo+S8jmX7YV15pSgnVABnMdJIm8gMaWPYR/0IbIlm72S6R4w5F+OijV8Tse4A
 8UbryN4jj1xhwJsTItZX/a/G7KCfjFqRnFknhPghzT3+wjk+b6rqXUCnK3PXSdh0pPS9COeG0qS
 CrTWUciHtaxkaJnk1y7lS1rHXTlCoLOEVmo0iDyymBskwNqDwisxsuvBduJdXluGIXo0D+spOn0
 C1H5hKcAxlrzUYmrPepp6nMZUx8haQYBzIwl9yvBzGIArmZXkb4Vq6ueR1P7fzXoZI7ww0Rrhem
 EQ6Yh7H0DKWLvlvxamEL/ZCtWw/dmCeUNXV9s2Y8TWqMUFCZ/iWwoOEjgwKs8SRQZcIMQCtn4va
 Zz1LYWjBi8qyJoNc7V3AxpAbvCPjAw==
X-Proofpoint-GUID: dvfjr_VusmCZk9avu5GSOhNl0znConYu
X-Proofpoint-ORIG-GUID: dvfjr_VusmCZk9avu5GSOhNl0znConYu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-21_03,2025-11-21_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 suspectscore=0 spamscore=0 impostorscore=0
 priorityscore=1501 clxscore=1015 phishscore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2510240000 definitions=main-2511150032
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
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

Cgo+IE9uIDIxIE5vdiAyMDI1LCBhdCAxMDo1OeKAr0FNLCBHbGVubiBXYXNoYnVybiA8ZGV2ZWxv
cG1lbnRAZWZmaWNpZW50ZWsuY29tPiB3cm90ZToKPiAKPiBUaGUgdGVzdHMgYXNuMV90ZXN0IGFu
ZCB0cG0yX2tleV9wcm90ZWN0b3JfdGVzdCBzaG91bGQgYmUgbGFiZWxsZWQgYXMKPiBub25uYXRp
dmUgdGVzdHMgYmVjYXVzZSB0aGV5IHJ1biB0ZXN0cyBvbiB0aGUgdGFyZ2V0LiBBIGNsdWUgdGhh
dAo+IGluZGljYXRlcyBhIG5vbm5hdGl2ZSB0ZXN0IGlzIHRoZSB1c2FnZSBvZiB0aGUgZ3J1Yi1z
aGVsbCBzY3JpcHQuCj4gCj4gU2lnbmVkLW9mZi1ieTogR2xlbm4gV2FzaGJ1cm4gPGRldmVsb3Bt
ZW50QGVmZmljaWVudGVrLmNvbT4KClJldmlld2VkLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1
ZGhha2FyQGxpbnV4LmlibS5jb20+CgpUaGFua3MsClN1ZGhha2FyCiAgCj4gLS0tCj4gTWFrZWZp
bGUudXRpbC5kZWYgfCA0ICsrLS0KPiAxIGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspLCAy
IGRlbGV0aW9ucygtKQo+IAo+IGRpZmYgLS1naXQgYS9NYWtlZmlsZS51dGlsLmRlZiBiL01ha2Vm
aWxlLnV0aWwuZGVmCj4gaW5kZXggZTU5ZjA4ZjU3OTE3Li4wNDE0NmZmMDM3ZGIgMTAwNjQ0Cj4g
LS0tIGEvTWFrZWZpbGUudXRpbC5kZWYKPiArKysgYi9NYWtlZmlsZS51dGlsLmRlZgo+IEBAIC0x
MzAwLDEzICsxMzAwLDEzIEBAIHNjcmlwdCA9IHsKPiB9Owo+IAo+IHNjcmlwdCA9IHsKPiAtICB0
ZXN0Y2FzZSA9IG5hdGl2ZTsKPiArICB0ZXN0Y2FzZSA9IG5vbm5hdGl2ZTsKPiAgIG5hbWUgPSBh
c24xX3Rlc3Q7Cj4gICBjb21tb24gPSB0ZXN0cy9hc24xX3Rlc3QuaW47Cj4gfTsKPiAKPiBzY3Jp
cHQgPSB7Cj4gLSAgdGVzdGNhc2UgPSBuYXRpdmU7Cj4gKyAgdGVzdGNhc2UgPSBub25uYXRpdmU7
Cj4gICBuYW1lID0gdHBtMl9rZXlfcHJvdGVjdG9yX3Rlc3Q7Cj4gICBjb21tb24gPSB0ZXN0cy90
cG0yX2tleV9wcm90ZWN0b3JfdGVzdC5pbjsKPiB9Owo+IC0tIAo+IDIuMzQuMQo+IAo+IAo+IF9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCj4gR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKPiBHcnViLWRldmVsQGdudS5vcmcKPiBodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCgoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
