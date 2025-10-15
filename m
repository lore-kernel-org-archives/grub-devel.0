Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 791B5CCD193
	for <grub-devel@archiver.kernel.org>; Wed, 15 Oct 2025 10:57:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v8zBp-00084w-MI; Wed, 15 Oct 2025 06:57:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1v8zBn-00083N-2l
 for grub-devel@gnu.org; Wed, 15 Oct 2025 06:57:03 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1v8zBh-0006UD-D1
 for grub-devel@gnu.org; Wed, 15 Oct 2025 06:57:02 -0400
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 59F9wsL3001958;
 Wed, 15 Oct 2025 10:56:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=KmEboq
 fxvaHHiCXsCyaYVTuXWWp7gCa9fpULtNYXLiU=; b=oesnI32wzbDsmzZqCa4AWq
 RBE5IcWw6x/12BCdpzoSFIAGvaRVRJbsxejEOuXFbcbZkRXOEV6IJwzXbh2gSvFp
 JyKNuVls8mZitCnBAW9eciol4YbPJ/lrNW2nD3iQoYZiFXEAxD3QSarhUZ+Cdkr9
 HLkoPM8jJ6CRiMxYcwQk8OhfV9Ea0aYS9u5u5lEQkuHTdObmP+0TLJhw3ogGLCAN
 BWVcIoi9rU5z27x2F52D9uR2+dJQrDMqDagHZyQmzrog05rRQahwvYZB6IvigCWo
 9ktMsERRbOl8+Jx0K86m13aiUssQycULX6vMSFaQJ4TNn51hflDDnTQv02kKXzaA
 ==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 49qew0360a-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 15 Oct 2025 10:56:49 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 59F7wTOd018336;
 Wed, 15 Oct 2025 10:56:48 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 49s3rf9fsa-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 15 Oct 2025 10:56:48 +0000
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com
 [10.241.53.104])
 by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 59FAulPW32309996
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 15 Oct 2025 10:56:47 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 71B1358068;
 Wed, 15 Oct 2025 10:56:47 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 378BB5805D;
 Wed, 15 Oct 2025 10:56:47 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 15 Oct 2025 10:56:47 +0000 (GMT)
MIME-Version: 1.0
Date: Wed, 15 Oct 2025 16:26:46 +0530
From: Avnish Chouhan <avnish@linux.ibm.com>
To: mchang@suse.com
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH] ieee1275: Use net config for boot location instead of
 firmware bootpath
In-Reply-To: <mailman.10458.1760350090.1111.grub-devel@gnu.org>
References: <mailman.10458.1760350090.1111.grub-devel@gnu.org>
Message-ID: <bb4493c55ba379e52c53ba7fefacc450@linux.ibm.com>
X-Sender: avnish@linux.ibm.com
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: NeREExY_LmPvnwOV-cCjnkCDMbO6Knvs
X-Authority-Analysis: v=2.4 cv=eJkeTXp1 c=1 sm=1 tr=0 ts=68ef7df1 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=x6icFKpwvdMA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=mDV3o1hIAAAA:8 a=iox4zFpeAAAA:8 a=VnNF1IyMAAAA:8 a=WKzpoQXrq4qFDI3XLo8A:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=WzC6qhA0u3u7Ye7llzcV:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMDExMDAxNCBTYWx0ZWRfX40disX5xJ/QK
 q2hCOwj1tvkMB284MHP+YGLO3TgNn5PGkAW1s0MH8ydX13wUb7thAdIEaxDG4V4NglXcMEOFgLj
 5duowIufpQv0btbMZZ5/INXKefRHuqRMkiPO0/z4q/euasQyIVeIlb9z6ZfqU77z5k8uMA178XC
 w2Y2SajQ8bfyp/Tfd9ODTKzp8JZc/3QPsrG3YqiYdbsdt7Xm07V8wVr/g0vdV6ars1jvuO5/0+d
 vTeSf4+3oh8pYtfb+xj9kIAtIPUMz6pA1QKWBBB0FlMuAY2g9ZzIR+SbP8A6+u19LyRyqW7hrVD
 9tQv6kA0diYvHgTkvUQ31HawjZWdDQAJkJ8KjrheuM0pB7KUiz0l95N4tnvsqd2ZppSe15NEC7l
 b5w81Ukf1N66+xro9wm3J5MF0MWZQg==
X-Proofpoint-GUID: NeREExY_LmPvnwOV-cCjnkCDMbO6Knvs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-15_04,2025-10-13_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0
 phishscore=0 malwarescore=0 adultscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2510020000 definitions=main-2510110014
Received-SPF: pass client-ip=148.163.158.5; envelope-from=avnish@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gMjAyNS0xMC0xMyAxNTozOCwgZ3J1Yi1kZXZlbC1yZXF1ZXN0QGdudS5vcmcgd3JvdGU6Cj4g
TWVzc2FnZTogMQo+IERhdGU6IE1vbiwgMTMgT2N0IDIwMjUgMTQ6NTI6MjQgKzA4MDAKPiBGcm9t
OiBNaWNoYWVsIENoYW5nIDxtY2hhbmdAc3VzZS5jb20+Cj4gVG86IFRoZSBkZXZlbG9wbWVudCBv
ZiBHTlUgR1JVQiA8Z3J1Yi1kZXZlbEBnbnUub3JnPgo+IFN1YmplY3Q6IFtQQVRDSF0gaWVlZTEy
NzU6IFVzZSBuZXQgY29uZmlnIGZvciBib290IGxvY2F0aW9uIGluc3RlYWQgb2YKPiAJZmlybXdh
cmUgYm9vdHBhdGgKPiBNZXNzYWdlLUlEOiA8MjAyNTEwMTMwNjUyMjQuNDEzODgtMS1tY2hhbmdA
c3VzZS5jb20+Cj4gCj4gT24gbmV0d29yayBib290cywgZ3J1Yl9pZWVlMTI3NV9uZXRfY29uZmln
KCkgaXMgdXNlZCB0byBkZXRlcm1pbmUgdGhlCj4gYm9vdCBkZXZpY2UsIGJ1dCB0aGUgcGF0aCBj
b250aW51ZXMgdG8gYmUgdGFrZW4gZnJvbSB0aGUgT3BlbiBGaXJtd2FyZQo+IC9jaG9zZW4vYm9v
dHBhdGggcHJvcGVydHkuIFRoaXMgYXNzdW1lcyB0aGUgZGV2aWNlIG5vZGUgZm9sbG93cyB0aGUK
PiBnZW5lcmljIElFRUUtMTI3NSBzeW50YXgsIHdoaWNoIGlzIG5vdCBhbHdheXMgdGhlIGNhc2Uu
IERpZmZlcmVudAo+IGRyaXZlcnMgbWF5IGV4dGVuZCBvciByZWRlZmluZSB0aGUgZm9ybWF0LCBh
bmQgR1JVQiBtYXkgdGhlbgo+IG1pc2ludGVycHJldCB0aGUgYXJndW1lbnQgYXMgYSBmaWxlbmFt
ZSBhbmQgc2V0ICRwcmVmaXggaW5jb3JyZWN0bHkuCj4gCj4gVGhlIGdlbmVyaWMgT3BlbiBGaXJt
d2FyZSBkZXZpY2UgcGF0aCBmb3JtYXQgaXM6Cj4gCj4gICBkZXZpY2UtbmFtZVs6ZGV2aWNlLWFy
Z3VtZW50XQo+ICAgZGV2aWNlLWFyZ3VtZW50IDo9IFtwYXJ0aXRpb25dWyxbZmlsZW5hbWVdXQo+
IAo+IEZvciBleGFtcGxlLCBhIGJvb3RwYXRoIHN1Y2ggYXM6Cj4gCj4gCj4gL3ZkZXZpY2UvbC1s
YW5AMzAwMDAwMDI6c3BlZWQ9YXV0byxkdXBsZXg9YXV0bywxLjIuMjQzLjM0NSwsOS44Ljc2LjU0
MywxLjIuMzQuNSw1LDUsMjU1LjI1NS4yNTUuMCw1MTIKPiAKPiBkb2VzIG5vdCBmb2xsb3cgdGhp
cyBmb3JtLiBUaGUgc2VjdGlvbiBhZnRlciB0aGUgY29sb24gKHRoZQo+IGRldmljZS1hcmd1bWVu
dCkgY29udGFpbnMgZHJpdmVyLXNwZWNpZmljIG9wdGlvbnMgYW5kIG5ldHdvcmsKPiBwYXJhbWV0
ZXJzLCBub3QgYSB2YWxpZCBmaWxlbmFtZS4gR1JVQiBpbnRlcnByZXRzIHRoaXMgc3RyaW5nIGFz
IGEKPiBmaWxlbmFtZSwgd2hpY2ggcmVzdWx0cyBpbiAkcHJlZml4IGJlaW5nIHNldCB0byAiLyIs
IGVmZmVjdGl2ZWx5IGxvc2luZwo+IHRoZSBpbnRlbmRlZCBib290IGRpcmVjdG9yeS4KPiAKPiBU
aGUgZmlybXdhcmUgaXMgbm90IGF0IGZhdWx0IGhlcmUsIHNpbmNlIGludGVycHJldGF0aW9uIG9m
IGRldmljZSBub2Rlcwo+IGlzIGRyaXZlci1zcGVjaWZpYy4gSW5zdGVhZCwgR1JVQiBzaG91bGQg
dXNlIHRoZSBmaWxlbmFtZSBwcm92aWRlZCBpbgo+IHRoZSBjYWNoZWQgREhDUCBwYWNrZXQsIHdo
aWNoIGlzIGNvbnNpc3RlbnQgYW5kIHJlbGlhYmxlLiBUaGlzIGlzIGFsc28KPiB0aGUgc2FtZSBt
ZWNoYW5pc20gYWxyZWFkeSB1c2VkIG9uIFVFRkkgYW5kIGxlZ2FjeSBCSU9TIHBsYXRmb3Jtcy4K
PiAKPiBUaGlzIHBhdGNoIHVwZGF0ZXMgZ3J1Yl9tYWNoaW5lX2dldF9ib290bG9jYXRpb24oKSB0
byBwcmVmZXIgdGhlIHJlc3VsdAo+IGZyb20gZ3J1Yl9pZWVlMTI3NV9uZXRfY29uZmlnKCkgd2hl
biBjb21wbGV0ZSwgYW5kIG9ubHkgZmFsbCBiYWNrIHRvIAo+IHRoZQo+IGZpcm13YXJlIGJvb3Rw
YXRoIG90aGVyd2lzZS4KPiAKPiBTaWduZWQtb2ZmLWJ5OiBNaWNoYWVsIENoYW5nIDxtY2hhbmdA
c3VzZS5jb20+CgpSZXZpZXdlZC1ieTrCoEF2bmlzaMKgQ2hvdWhhbsKgPGF2bmlzaEBsaW51eC5p
Ym0uY29tPgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
