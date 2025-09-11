Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A456FCAC58D
	for <grub-devel@archiver.kernel.org>; Thu, 11 Sep 2025 12:26:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uwgMs-0000jc-Qm; Thu, 11 Sep 2025 08:25:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1uwgMn-0000jA-2C
 for grub-devel@gnu.org; Thu, 11 Sep 2025 08:25:33 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1uwgMb-0001uh-If
 for grub-devel@gnu.org; Thu, 11 Sep 2025 08:25:32 -0400
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 58B3Wnnv024098;
 Thu, 11 Sep 2025 12:25:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=koESIW
 3AlCdmR9q1rYtlS+RDFtk5RD0CPSP5zvlVOAs=; b=eV1xxcSzBjrWVqON+H+2wD
 bFbT4vo5+F+JPRXAW103IEQtdIJeToYoTjLJSWXf8DODPIlho5jfQ/vndYYUzRJc
 0qu/j0FGU/aQLSBhFR3wQcN25UnUqF//jMOTu5OvzkxGyV0D9MbDi3hPx8AstxC/
 MKDyxgiX4b5GTDyMRu/om30TgF/e82OPOBTdCZ21LNcHOBpfb9up6hAO+cKUIQEJ
 e2Cj0XT9IG2YmOTbtyS+20wYTg67WT48B/VR5jGwMGxAVmnaBjtgZre4fDTEhzak
 p5kqVk6ozYyMMEBnu5N/6YEmdn5+y7nBwbvUPEIv5tC1EYN0EuKWw4RosAmpksQA
 ==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 490acrc00q-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 11 Sep 2025 12:25:16 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 58B9fWth007895;
 Thu, 11 Sep 2025 12:25:16 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 49109pwrxb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 11 Sep 2025 12:25:16 +0000
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com
 [10.39.53.230])
 by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 58BCPFNK27722468
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 11 Sep 2025 12:25:15 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id CEBB758062;
 Thu, 11 Sep 2025 12:25:15 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 72B865805A;
 Thu, 11 Sep 2025 12:25:15 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Thu, 11 Sep 2025 12:25:15 +0000 (GMT)
MIME-Version: 1.0
Date: Thu, 11 Sep 2025 17:55:15 +0530
From: Avnish Chouhan <avnish@linux.ibm.com>
To: mchang@suse.com
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH] efi/sb: Fix boot failure when shim validation is disabled
In-Reply-To: <mailman.277.1757320267.1172.grub-devel@gnu.org>
References: <mailman.277.1757320267.1172.grub-devel@gnu.org>
Message-ID: <c77ef22bf969885387ebccd9e4b280b2@linux.ibm.com>
X-Sender: avnish@linux.ibm.com
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: Dp_xzWdA29jBCWYL6dyp-MGf3UizUN3Q
X-Authority-Analysis: v=2.4 cv=Mp1S63ae c=1 sm=1 tr=0 ts=68c2bfac cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=yJojWOMRYYMA:10 a=mDV3o1hIAAAA:8 a=iox4zFpeAAAA:8
 a=VnNF1IyMAAAA:8 a=vtkPt8AYcnacQ3IV9ywA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=WzC6qhA0u3u7Ye7llzcV:22
X-Proofpoint-ORIG-GUID: Dp_xzWdA29jBCWYL6dyp-MGf3UizUN3Q
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwOTA2MDAwMCBTYWx0ZWRfX/6Hh+SpNohLY
 e3CFmPgTCdbuePK2bzqdca5t3ENL4J8Ur9y0dohfNQJhGoDAPj+eYA0SgaiHdTMpxjsQVNFup25
 Bc9nw3iVsJKZ2AcA14+QxHVnFhOgoPVWUmcD54XF9qSpv+Gi4SsoJREr/qEF/+dK4y22D8qI3Lv
 iXNozlNR4zUCo0RjjZYtHLi9D2aRRQcwRc3sNdeqDsui+1tLwP+8OX6ckZNOYUNuaDfriL3SIcA
 Pfi1WHBUz84hlHyRixLxhToHURHVOmNGrIvev33RFbT6xzEaG4nIREJcjpmIXrzNM0GzxA8tAZP
 EbIC16DwOWAFrTYAwnpulljI+Vplp0lWYUdtQxkKtTCZYYxnpefvDX3/3KhZ/gXJmZoMF/Te3VK
 xh36DOLG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-09-10_04,2025-09-11_02,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 clxscore=1015 phishscore=0 spamscore=0
 adultscore=0 priorityscore=1501 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2507300000 definitions=main-2509060000
Received-SPF: pass client-ip=148.163.158.5; envelope-from=avnish@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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

T24gMjAyNS0wOS0wOCAxNDowMSwgZ3J1Yi1kZXZlbC1yZXF1ZXN0QGdudS5vcmcgd3JvdGU6Cj4g
TWVzc2FnZTogNAo+IERhdGU6IE1vbiwgIDggU2VwIDIwMjUgMTY6MzA6MjAgKzA4MDAKPiBGcm9t
OiBNaWNoYWVsIENoYW5nIDxtY2hhbmdAc3VzZS5jb20+Cj4gVG86IFRoZSBkZXZlbG9wbWVudCBv
ZiBHTlUgR1JVQiA8Z3J1Yi1kZXZlbEBnbnUub3JnPgo+IFN1YmplY3Q6IFtQQVRDSF0gZWZpL3Ni
OiBGaXggYm9vdCBmYWlsdXJlIHdoZW4gc2hpbSB2YWxpZGF0aW9uIGlzCj4gCWRpc2FibGVkCj4g
TWVzc2FnZS1JRDogPDIwMjUwOTA4MDgzMDIwLjM1MjgxMy0xLW1jaGFuZ0BzdXNlLmNvbT4KPiAK
PiBXaGVuIHNoaW0gaXMgc3dpdGNoZWQgdG8gaW5zZWN1cmUgbW9kZSB2aWEgIm1va3V0aWwKPiAt
LWRpc2FibGUtdmFsaWRhdGlvbiIsIEdSVUIgYWJvcnRzIG1pZHdheSB3aGVuIGF0dGVtcHRpbmcg
dG8gYm9vdCB0aGUKPiBrZXJuZWwuIFdpdGggZGVidWcgb3V0cHV0IGVuYWJsZWQsIHRoZSBmb2xs
b3dpbmcgZXJyb3IgaXMgc2hvd246Cj4gCj4gICBlcnJvcjogLi4vLi4vZ3J1Yi1jb3JlL2xvYWRl
ci9lZmkvbGludXguYzoyMTk6IGNhbm5vdCBsb2FkIGltYWdlLgo+IAo+IFRoZSBmYWlsdXJlIG9j
Y3VycyBiZWNhdXNlIFVFRkkgU2VjdXJlIEJvb3QgaXRzZWxmIHJlbWFpbnMgZW5hYmxlZCwgYnV0
Cj4gdGhlIGtlcm5lbCBpcyBkZWxlZ2F0ZWQgdG8gdGhlIGZpcm13YXJlIExvYWRJbWFnZSgpIHBh
dGggc2luY2UgYm90aCB0aGUKPiBzaGltX2xvYWQgYW5kIHNoaW1fbG9jayBwcm90b2NvbHMgYXBw
ZWFyIHRvIGJlIGFic2VudC4gVGhpcyBkZWxlZ2F0aW9uCj4gd2FzIGludHJvZHVjZWQgd2hlbiBH
UlVCIGdhaW5lZCBzdXBwb3J0IGZvciBzaGltX2xvYWQsIGFsbG93aW5nIGtlcm5lbHMKPiB0byB0
YWtlIGFkdmFudGFnZSBvZiB0aGUgTG9hZEZpbGUyIHByb3RvY29sLiBUaGF0IGxvZ2ljIGFzc3Vt
ZWQgYm90aAo+IHNoaW0gcHJvdG9jb2xzIHdlcmUgbWlzc2luZy4KPiAKPiBJbiBmYWN0LCB0aGUg
c2hpbSBwcm90b2NvbHMgYXJlIHN0aWxsIHByZXNlbnQgYnV0IGJlY29tZSBpbnZpc2libGUgdG8K
PiBHUlVCIGJlY2F1c2UgcHJvYmluZyBpbiB0aGUgc2hpbSB2ZXJpZmllciBpcyBza2lwcGVkLiBU
aGlzIGhhcHBlbnMKPiBiZWNhdXNlIGdydWJfZWZpX2dldF9zZWN1cmVib290KCkgY29uc2lkZXJz
IE1va1NCU3RhdGUuIFdoZW4gdXNlcnMKPiBkaXNhYmxlIHNoaW0gdmFsaWRhdGlvbiwgU2VjdXJl
IEJvb3QgaXMgZGV0ZWN0ZWQgYXMgIm9mZiIgYW5kIGFzIGEKPiByZXN1bHQgdGhlIHNoaW0gcHJv
dG9jb2xzIGFyZSBuZXZlciBwcm9jZXNzZWQuCj4gCj4gVGhpcyBwYXRjaCBmaXhlcyB0aGUgaXNz
dWUgYnkgaW50cm9kdWNpbmcKPiBncnViX2VmaV9nZXRfc2VjdXJlYm9vdF9yZWFsKCksIHdoaWNo
IGFsbG93cyBieXBhc3NpbmcgTW9rU0JTdGF0ZSB3aGVuCj4gZGVjaWRpbmcgd2hldGhlciB0byBz
ZXQgdXAgdGhlIHNoaW0gdmVyaWZpZXIuIFRoaXMgZW5zdXJlcyB0aGF0IHRoZSAKPiBzaGltCj4g
cHJvdG9jb2xzIGFyZSBzdGlsbCBjb3JyZWN0bHkgZGlzY292ZXJlZCBhbmQgdXNlZCBldmVuIGlm
IHNoaW0gaXMgCj4gcGxhY2VkCj4gaW50byBpbnNlY3VyZSBtb2RlLiBBdCB0aGUgc2FtZSB0aW1l
LCBncnViX2VmaV9nZXRfc2VjdXJlYm9vdCgpCj4gY29udGludWVzIHRvIHByZXNlcnZlIHRoZSBs
b2dpYyB0aGF0IG1hdGNoZXMgdGhlIExpbnV4IGtlcm5lbAo+IGltcGxlbWVudGF0aW9uLCBrZWVw
aW5nIHRoZSB0d28gY29uc2lzdGVudC4KPiAKPiBTaWduZWQtb2ZmLWJ5OiBNaWNoYWVsIENoYW5n
IDxtY2hhbmdAc3VzZS5jb20+Cj4gLS0tCgpSZXZpZXdlZC1ieTrCoEF2bmlzaMKgQ2hvdWhhbsKg
PGF2bmlzaEBsaW51eC5pYm0uY29tPgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
