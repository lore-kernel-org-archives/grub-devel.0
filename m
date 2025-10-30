Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 797C8CCF9F0
	for <grub-devel@archiver.kernel.org>; Thu, 30 Oct 2025 08:38:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vEOAS-0003Qu-Bf; Thu, 30 Oct 2025 04:38:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vEOAL-0003P5-Rh
 for grub-devel@gnu.org; Thu, 30 Oct 2025 04:37:53 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vEOAI-000651-Qw
 for grub-devel@gnu.org; Thu, 30 Oct 2025 04:37:53 -0400
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 59TLv9I3003476
 for <grub-devel@gnu.org>; Thu, 30 Oct 2025 08:37:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=Tdsl14
 ggXnga5yHHaMG1E9dMGKp4cc0opuIYYf2oaQY=; b=q99o/S+VgxCrISgT20EhwX
 1gNE7jVdKDQrdKJQvw9aLAKqADwtGJHklUlAK7YwZLrXVrZwrRZ69GvBEyiM9GtI
 rfp3IjsO2nHt9NbCVDoPJuOjmC0mWfuZB7f6F8CwV7QbmVoJpyU/GS51N2kxwXfj
 FRa1stLQ5J1GFCfIuMLPYtwEtI3Em/PYa3RsDp5sSzyePTpdqUwNfd1S2x/zg4Rf
 /8phG0IOadXmbUwjMzpDdpEwofCRnElWhqHqfRax9rDPmO+sz1SYBrgrCdMVseN0
 g8RcYpuGx19U2Wgmcu30wxuR7LmuvlBizzwktmPNryW7OnuudR/PKq5ZhNYVpQTQ
 ==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4a34a8qehe-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Thu, 30 Oct 2025 08:37:42 +0000 (GMT)
Received: from m0360083.ppops.net (m0360083.ppops.net [127.0.0.1])
 by pps.reinject (8.18.1.12/8.18.0.8) with ESMTP id 59U8bg2c010477;
 Thu, 30 Oct 2025 08:37:42 GMT
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4a34a8qeha-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 30 Oct 2025 08:37:42 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 59U5rRMj030753;
 Thu, 30 Oct 2025 08:37:41 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4a33wwqmpy-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 30 Oct 2025 08:37:41 +0000
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com
 [10.20.54.101])
 by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 59U8bdxJ50594298
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 30 Oct 2025 08:37:39 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 180D32004B;
 Thu, 30 Oct 2025 08:37:39 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 89A6B20043;
 Thu, 30 Oct 2025 08:37:38 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.124.211.83])
 by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Thu, 30 Oct 2025 08:37:38 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.100.1.1.5\))
Subject: Re: [PATCH] configure.ac: avoid bashisms
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <20251030063159.11177-1-polynomial-c@gmx.de>
Date: Thu, 30 Oct 2025 14:07:26 +0530
Cc: Lars Wendler <polynomial-c@gmx.de>
Message-Id: <7FE2673E-6B3C-45B1-A016-E005E6A241B6@linux.ibm.com>
References: <yvcber47feftacagpslbbfrs3wf53wvalwlyynpjsqjolbajg7@qkqzxkqxz4gt>
 <20251030063159.11177-1-polynomial-c@gmx.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3864.100.1.1.5)
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=DYkaa/tW c=1 sm=1 tr=0 ts=690323d6 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=x6icFKpwvdMA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=mDV3o1hIAAAA:8 a=VnNF1IyMAAAA:8 a=IcvoMjabCQTAeH2qQVcA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: Ob6l83U_QQqjHZVGfN7VXsHzLqXTwCbz
X-Proofpoint-ORIG-GUID: -3dpnjj-Ca-sMk4YxVv7sUsDK1aCX8Tk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMDI4MDE2NiBTYWx0ZWRfX0IbesEgBWcsu
 /syIV+hl/xPjMVqVyV5lv4AxUG/4C57j3NCKPf1DRgPv1QR3DgDuAmiOjZvICxsdhyDdHFgc9fj
 7y6tDBtHwQhoJAGZXb6XECO9luB+QOj/3m0DukA+3Urp2DTr+gHDIhxgx0h7c6qdCeeK9b2AMIT
 cZYyWrb1t6uL6lQlflVgTSd2egyzxOVN9VvKRzIcT8WgZGM3fHsRJ5E/vKG4crJLmCPQ32+1DMk
 jxT2eHpzTdMAj2crceGBjlGlY377OTpUrOE/WaTWQw1z32sF0zqtjAs1YrLCmEOlusJ672Isi2h
 r3rRQb+7EYQK7EKXODMx3IwWCckCJKQmwRuDCoBMpaU0HhUCyJT5KZkWUPZ0dZYSG8bSVVis/qi
 76dPpmEKTTBiK9u5KyuTsQNUV/eP2g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-10-30_02,2025-10-29_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0 impostorscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 phishscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2510240000
 definitions=main-2510280166
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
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

T24gMzAgT2N0IDIwMjUsIGF0IDEyOjAx4oCvUE0sIExhcnMgV2VuZGxlciB2aWEgR3J1Yi1kZXZl
bCA8Z3J1Yi1kZXZlbEBnbnUub3JnPiB3cm90ZToKPiAKPiBvciBlbHNlIGNvbmZpZ3VyZSBjaGVj
ayBkb2Vzbid0IHN1Y2NlZWQgd2l0aCBub24tYmFzaCBzaGVsbCAoZS5nLiBkYXNoKToKPiAKPiAg
Y2hlY2tpbmcgd2hldGhlciB0byBlbmFibGUgQU1ENjQgYXMoMSkgZmVhdHVyZSBkZXRlY3Rpb24u
Li4gL3Zhci90bXAvcG9ydGFnZS9zeXMtYm9vdC9ncnViLTIuMTRfcmMxL3dvcmsvZ3J1Yi0yLjE0
fnJjMS9jb25maWd1cmU6IDM5MTc2OiB0ZXN0OiB4eDg2XzY0OiB1bmV4cGVjdGVkIG9wZXJhdG9y
Cj4gIG5vCj4gCj4gYW5kIGxhdGVyIGJ1aWxkIGZhaWxzIHdpdGgKPiAKPiAgL3Zhci90bXAvcG9y
dGFnZS9zeXMtYm9vdC9ncnViLTIuMTRfcmMxL3dvcmsvZ3J1Yi0yLjE0fnJjMS9ncnViLWNvcmUv
bGliL2xpYmdjcnlwdC1ncnViL3NyYy9od2YteDg2LmM6IEluIGZ1bmN0aW9uIOKAmGRldGVjdF94
ODZfZ251Y+KAmToKPiAgL3Zhci90bXAvcG9ydGFnZS9zeXMtYm9vdC9ncnViLTIuMTRfcmMxL3dv
cmsvZ3J1Yi0yLjE0fnJjMS9ncnViLWNvcmUvbGliL2xpYmdjcnlwdC1ncnViL3NyYy9od2YteDg2
LmM6MjUyOjE3OiBlcnJvcjog4oCYSFdGX0lOVEVMX0NQVeKAmSB1bmRlY2xhcmVkIChmaXJzdCB1
c2UgaW4gdGhpcyBmdW5jdGlvbikKPiAgICAyNTIgfCAgICAgICByZXN1bHQgfD0gSFdGX0lOVEVM
X0NQVTsKPiAgICAgICAgfCAgICAgICAgICAgICAgICAgXn5+fn5+fn5+fn5+fgo+IAo+IGFuZCBv
dGhlciBjb3JyZXNwb25kaW5nIEhXRl9JTlRFTF8qIGRlZmluaXRpb25zIGJlY2F1c2UgSEFWRV9D
UFVfQVJDSF9YODYgd2FzCj4gZXJyb25lb3VzbHkgbm90IGRlZmluZWQgYnkgY29uZmlndXJlIHNj
cmlwdC4KPiAKPiBTaWduZWQtb2ZmLWJ5OiBMYXJzIFdlbmRsZXIgPHBvbHlub21pYWwtY0BnbXgu
ZGU+CgpSZXZpZXdlZC1ieTogU3VkaGFrYXIgS3VwcHVzYW15IDxzdWRoYWthckBsaW51eC5pYm0u
Y29tPgoKPiAtLS0KPiBjb25maWd1cmUuYWMgfCAyICstCj4gMSBmaWxlIGNoYW5nZWQsIDEgaW5z
ZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCj4gCj4gZGlmZiAtLWdpdCBhL2NvbmZpZ3VyZS5hYyBi
L2NvbmZpZ3VyZS5hYwo+IGluZGV4IDhhNzJjMDc4ZS4uMTc5MzdiYWY0IDEwMDY0NAo+IC0tLSBh
L2NvbmZpZ3VyZS5hYwo+ICsrKyBiL2NvbmZpZ3VyZS5hYwo+IEBAIC0xMTUwLDcgKzExNTAsNyBA
QCBmaQo+IAo+ICMgSW1wbGVtZW50YXRpb24gb2YgdGhlIC0tZGlzYWJsZS1hbWQ2NC1hcy1mZWF0
dXJlLWRldGVjdGlvbiBzd2l0Y2guCj4gQUNfTVNHX0NIRUNLSU5HKFt3aGV0aGVyIHRvIGVuYWJs
ZSBBTUQ2NCBhcygxKSBmZWF0dXJlIGRldGVjdGlvbl0pCj4gLWlmIHRlc3QgeCR0YXJnZXRfY3B1
ID09IHh4ODZfNjQgLWEgeCRwbGF0Zm9ybSA9PSB4ZWZpOyB0aGVuCj4gK2lmIHRlc3QgeCR0YXJn
ZXRfY3B1ID0geHg4Nl82NCAtYSB4JHBsYXRmb3JtID0geGVmaTsgdGhlbgo+ICAgQ1BQRkxBR1Nf
R0NSWV9BU009Ii1EX194ODZfNjQgLURIQVZFX0NQVV9BUkNIX1g4NiIKPiAgIEFDX0FSR19FTkFC
TEUoYW1kNjQtYXMtZmVhdHVyZS1kZXRlY3Rpb24sCj4gICAgIEFTX0hFTFBfU1RSSU5HKFstLWRp
c2FibGUtYW1kNjQtYXMtZmVhdHVyZS1kZXRlY3Rpb25dLAo+IC0tIAo+IDIuNTEuMgo+IAo+IAo+
IF9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCj4gR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKPiBHcnViLWRldmVsQGdudS5vcmcKPiBodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCgoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1k
ZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwK
