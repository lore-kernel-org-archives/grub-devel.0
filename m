Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 05079CF3186
	for <grub-devel@archiver.kernel.org>; Wed, 19 Nov 2025 09:54:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vLetF-0000fU-Qq; Wed, 19 Nov 2025 04:54:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vLetC-0000eV-5K
 for grub-devel@gnu.org; Wed, 19 Nov 2025 04:54:14 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vLetA-0005n3-DT
 for grub-devel@gnu.org; Wed, 19 Nov 2025 04:54:13 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5AJ5ZE47017282;
 Wed, 19 Nov 2025 09:54:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=+WPoep
 g+Tt/oep9zzjb1JPUEPahCop911Ko535RFqn4=; b=C6JoGufHMtX6zIh2ReY0zm
 Ol5YJ9O0hk1N9L2nAjllhuNFw7M6Jd/rMS6y25A9suL111vFe3ofnN6uec4Vw60A
 Jf2L7EmjhpxdXd5p9EyBQOCOcVaoejhYatFtbMAoECXMDcMHQUTMSpaWuKOMw24u
 TQynHvCVbZBvSoCCJrID0cfmGDg7Fb1Z16zSjKdibpmbSRq7RI3tf0ZiIwJ7Kom+
 rML19Chi3sBPcgkK0+DCt0UiL4WtSzw7bSp4LI+9ozMHJ/z1CdhMeH+V3WTEzvWg
 epGu0gihscRgIKOJIIyMZPb5HWgg40UW7rrNPycck6U4TTtugOKXx+ctDXCukFCQ
 ==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4aejjtxx9j-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 19 Nov 2025 09:54:10 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5AJ6ltVo030795;
 Wed, 19 Nov 2025 09:54:10 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4af47y01wr-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 19 Nov 2025 09:54:09 +0000
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com
 [10.20.54.102])
 by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5AJ9s51r39322000
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 19 Nov 2025 09:54:05 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id C9FA520043;
 Wed, 19 Nov 2025 09:54:05 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 27C2B20040;
 Wed, 19 Nov 2025 09:54:05 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.39.26.40])
 by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Wed, 19 Nov 2025 09:54:04 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.200.81.1.6\))
Subject: Re: [PATCH] linux/ofpath: Add missing strdup failure checks
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <af4acc714c7c5a9b72f7894d06489ece@linux.ibm.com>
Date: Wed, 19 Nov 2025 15:23:53 +0530
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>
Message-Id: <32521E84-8444-40E9-9A0F-8AA374051B4A@linux.ibm.com>
References: <mailman.57.1763485283.27328.grub-devel@gnu.org>
 <af4acc714c7c5a9b72f7894d06489ece@linux.ibm.com>
To: Avnish Chouhan <avnish@linux.ibm.com>
X-Mailer: Apple Mail (2.3864.200.81.1.6)
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: 3f9FjiQC4wCN6L8d_Yq8rsFeSRnszTTa
X-Proofpoint-ORIG-GUID: 3f9FjiQC4wCN6L8d_Yq8rsFeSRnszTTa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTE1MDAzMiBTYWx0ZWRfX4Z691pFNvVbr
 Rw/O1rEDiOT91xE2gbYg2GVkbNrHvthYAwDN5WfveX/lvHEpkyG9mEZ+S6mepmszHKBaE0hdRNM
 qTA29ysTqVA6zcCYi9AstXnkhmbD0HDqWDU2xHTn/atOiOkfc9gjLRBz7vUjBOiYxI8VPgfnwJB
 45r8ZtwGs8mbA0Ca5v0JHU8JSGsADRCksiBPdxCrkr45nxvsFmbpL/IdYmKvzOPUFeOQd7sICmH
 1k254edKWnhmWywy9lHOntJ1zqXCWadqesOFDIxtQr0iln86ZTRjpuYC3U5LDGcLUcW+OCbfvBF
 sZP7cwYp66fLk6L7axRw2QzqutuuxExn9BYRgsX+6hi2pEFLM34WGQ6O1sKch2ki95aZ1EJay6s
 6/Wmi1YaJpEETlyn+RZ2p0P9G/SQ1A==
X-Authority-Analysis: v=2.4 cv=SvOdKfO0 c=1 sm=1 tr=0 ts=691d93c2 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=6UeiqGixMTsA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=VnNF1IyMAAAA:8 a=mDV3o1hIAAAA:8 a=DbV8VltjpNRCGNG3py0A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-19_02,2025-11-18_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 spamscore=0 clxscore=1015
 suspectscore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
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

Cgo+IE9uIDE5IE5vdiAyMDI1LCBhdCAyOjI24oCvUE0sIEF2bmlzaCBDaG91aGFuIDxhdm5pc2hA
bGludXguaWJtLmNvbT4gd3JvdGU6Cj4gCj4gT24gMjAyNS0xMS0xOCAyMjozMSwgZ3J1Yi1kZXZl
bC1yZXF1ZXN0QGdudS5vcmcgd3JvdGU6Cj4+IE1lc3NhZ2U6IDIKPj4gRGF0ZTogVHVlLCAxOCBO
b3YgMjAyNSAxOTo1NTozOSArMDUzMAo+PiBGcm9tOiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhh
a2FyQGxpbnV4LmlibS5jb20+Cj4+IFRvOiBncnViLWRldmVsQGdudS5vcmcKPj4gQ2M6IFN1ZGhh
a2FyIEt1cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4sIHNzcmlzaEBsaW51eC5pYm0u
Y29tLAo+PiBzcmlkaGFybUBsaW51eC5pYm0uY29tLCBzdGVmYW5iQGxpbnV4LmlibS5jb20KPj4g
U3ViamVjdDogW1BBVENIXSBsaW51eC9vZnBhdGg6IEFkZCBtaXNzaW5nIHN0cmR1cCBmYWlsdXJl
IGNoZWNrcwo+PiBNZXNzYWdlLUlEOiA8MjAyNTExMTgxNDI1MzkuMzg0NjctMS1zdWRoYWthckBs
aW51eC5pYm0uY29tPgo+PiBTZWdtZW50YXRpb24gZmF1bHRzIG9yIHVuZGVmaW5lZCBiZWhhdmlv
dXIgbWF5IHJlc3VsdCBmcm9tIGEgbnVsbCBwb2ludGVyCj4+IGRlcmVmZXJlbmNlIGluIHN0cmlw
X3RyYWlsaW5nX2RpZ2l0cyBhbmQgZ3J1Yl91dGlsX2Rldm5hbWVfdG9fb2ZwYXRoIGlmCj4+IHN0
cmR1cCgpIGZhaWxzLiBUaGVyZWZvcmUsIEkgYWRkZWQgYSBOVUxMIGNoZWNrIHRvIGZpeCB0aGlz
Lgo+PiBTaWduZWQtb2ZmLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4Lmli
bS5jb20+Cj4+IC0tLQo+PiBncnViLWNvcmUvb3NkZXAvbGludXgvb2ZwYXRoLmMgfCAxMSArKysr
KysrKysrKwo+PiAxIGZpbGUgY2hhbmdlZCwgMTEgaW5zZXJ0aW9ucygrKQo+PiBkaWZmIC0tZ2l0
IGEvZ3J1Yi1jb3JlL29zZGVwL2xpbnV4L29mcGF0aC5jIGIvZ3J1Yi1jb3JlL29zZGVwL2xpbnV4
L29mcGF0aC5jCj4+IGluZGV4IGE2MTUzZDM1OS4uYWRlNTIyMGRiIDEwMDY0NAo+PiAtLS0gYS9n
cnViLWNvcmUvb3NkZXAvbGludXgvb2ZwYXRoLmMKPj4gKysrIGIvZ3J1Yi1jb3JlL29zZGVwL2xp
bnV4L29mcGF0aC5jCj4+IEBAIC02OTUsNiArNjk1LDkgQEAgc3RyaXBfdHJhaWxpbmdfZGlnaXRz
IChjb25zdCBjaGFyICpwKQo+PiAgIGNoYXIgKm5ldywgKmVuZDsKPj4gICBuZXcgPSBzdHJkdXAg
KHApOwo+PiArICBpZiAobmV3ID09IE5VTEwpCj4+ICsgICAgcmV0dXJuIE5VTEw7Cj4+ICsKPj4g
ICBlbmQgPSBuZXcgKyBzdHJsZW4obmV3KSAtIDE7Cj4+ICAgd2hpbGUgKGVuZCA+PSBuZXcpCj4+
ICAgICB7Cj4+IEBAIC03MTUsNyArNzE4LDE1IEBAIGdydWJfdXRpbF9kZXZuYW1lX3RvX29mcGF0
aCAoY29uc3QgY2hhciAqc3lzX2Rldm5hbWUpCj4+ICAgZGV2aWNlID0gZ2V0X2Jhc2VuYW1lIChu
YW1lX2J1Zik7Cj4+ICAgZGV2bm9kZSA9IHN0cmlwX3RyYWlsaW5nX2RpZ2l0cyAobmFtZV9idWYp
Owo+PiArICBpZiAoZGV2bm9kZSA9PSBOVUxMKQo+IAo+IEhpIFN1ZGhha2FyLAo+IAo+IFRoaXMg
Y2hhbmdlIHdpbGwgbGVhZCB0byBhIG1lbW9yeSBsZWFrLiBZb3UgbmVlZCB0byBhZGQgImZyZWUg
KG5hbWVfYnVmKTsiIGhlcmUgYmVmb3JlIHJldHVuaW5nIQo+IAo+PiArICAgIHJldHVybiBOVUxM
Owo+PiArCj4+ICAgZGV2aWNlbm9kZSA9IHN0cmlwX3RyYWlsaW5nX2RpZ2l0cyAoZGV2aWNlKTsK
Pj4gKyAgaWYgKGRldmljZW5vZGUgPT0gTlVMTCkKPj4gKyAgICB7Cj4+ICsgICAgICBmcmVlIChk
ZXZub2RlKTsKPiAKPiBBbmQgaGVyZSB0b28sICJmcmVlIChuYW1lX2J1Zik7Ii4uLi4uLgo+IAoK
VGhhbmsgeW91IEF2bmlzaCBmb3IgdGhlIHJldmlldy4gSSB3aWxsIGZpeCBpdCBvbiB2MS4KClRo
YW5rcywKU3VkaGFrYXIKCgo+IFRoYW5rIHlvdSEKPiAKPiBSZWdhcmRzLAo+IEF2bmlzaCBDaG91
aGFuCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1
Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
