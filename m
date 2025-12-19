Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E9159D74960
	for <grub-devel@archiver.kernel.org>; Fri, 19 Dec 2025 07:06:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vWUYu-0005f2-N1; Fri, 19 Dec 2025 02:06:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vWUYp-0005Jb-Pk
 for grub-devel@gnu.org; Fri, 19 Dec 2025 02:05:59 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vWUYl-0002c7-CA
 for grub-devel@gnu.org; Fri, 19 Dec 2025 02:05:57 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5BIJm3hY003215
 for <grub-devel@gnu.org>; Fri, 19 Dec 2025 07:05:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=4U16ui
 8C1RW/d8HB2FzrPaocbJijRPEYTp0JTc7W8lM=; b=GDzk7XRBjvkKaEAmxe0YPa
 OViDPFvOpECNiQmPoci/bGESUD4Zt5CO0osOiZNtPmjkSOYGYDJnehrBYUekCFsd
 sjmrTnVkesmHcbkndFyQToxpl7UssrHuERaf5GNaAPCgcVaCMRfAGoybA48BuhSA
 Ea2g/kfn2x+xlBtj6RC8vWNYeQeNb2xqKpql+B8b+ukOutXN6lamv+3eO07M23S/
 BOp0Cxr0776ZOTDHmXCqtr2YHFnb4Q+yInq0muIWiQaZrh9qHFIJtRKxQIuwbkFo
 wE7ugKYWsPCLyj9fVNIArQCOEzM2CO0OQ/G11jtfoNHDeZsrmkbNe0oeaKdZyNDw
 ==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4b4r3aj8q7-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Fri, 19 Dec 2025 07:05:53 +0000 (GMT)
Received: from m0353729.ppops.net (m0353729.ppops.net [127.0.0.1])
 by pps.reinject (8.18.1.12/8.18.0.8) with ESMTP id 5BJ74QkW012057
 for <grub-devel@gnu.org>; Fri, 19 Dec 2025 07:05:52 GMT
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4b4r3aj8q4-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 19 Dec 2025 07:05:52 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5BJ3ZPmf016361;
 Fri, 19 Dec 2025 07:05:51 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4b4qvr2fya-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 19 Dec 2025 07:05:51 +0000
Received: from smtpav01.fra02v.mail.ibm.com (smtpav01.fra02v.mail.ibm.com
 [10.20.54.100])
 by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5BJ75oE441484624
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 19 Dec 2025 07:05:50 GMT
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 0091F2004B;
 Fri, 19 Dec 2025 07:05:50 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 732E920040;
 Fri, 19 Dec 2025 07:05:49 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.124.209.81])
 by smtpav01.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Fri, 19 Dec 2025 07:05:49 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.300.41.1.7\))
Subject: Re: [RESEND PATCH] UEFI: Fix several memory leaks of UEFI handles
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <20251215165956.240152-1-khaliidcaliy@gmail.com>
Date: Fri, 19 Dec 2025 12:35:37 +0530
Cc: Khalid Ali <khaliidcaliy@gmail.com>
Message-Id: <9F0B0DE9-AE81-4AB9-9AE6-D2058B35D323@linux.ibm.com>
References: <20251215165956.240152-1-khaliidcaliy@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3864.300.41.1.7)
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: 8TSFi3MIb4k2fgFmzU95WdL8BTRBzBBc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMjE5MDA1NCBTYWx0ZWRfX8iy56wb33Zjr
 CdFhlaf9SW3kXsmw86psz88evdPE+SU/WCqCv/lYTdjbVg/GodgohTvBVW5b/SrN8APnFX0jrzl
 BYGbmQ2EzuZseO/Vk/TSf1hAj3+sUnVjOhUdjQMtnvhYXikArqNlhcftore1d7fS/wFNbcvbuXS
 rKoLlpVFaMtgwLcaPL0u5Rkb2dIYKbgMhRpKbLOvEKrD64uyPv2+6vWSF6ZhzJLAaiIKy/7Cb9i
 l76+CFqNl+WJ4bY+MnGj2yJZC7Hmk/JG3SBJHMG+A+TnKppRx0tDZpWiKC0KuMtvZhWfVEhWLU5
 nCB2x5FCwzjYaqbM32FY8Ve6xhj0Ebe+gUi4/JcgbX5BqfDX5WPH7bOmlS94oosaGtxPALSvkVx
 YvVLtbMvJrMfmI2jtEPfRSrvzF9QQUVMjMIMILkqshsUCOH4RQKZS5cUvJU1gxn2dRlv8qmZvYB
 C07GNhZl0Ph4g8Xv7gg==
X-Authority-Analysis: v=2.4 cv=XuX3+FF9 c=1 sm=1 tr=0 ts=6944f951 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=wP3pNCr1ah4A:10 a=VkNPw1HP01LnGYTKEx00:22
 a=mDV3o1hIAAAA:8 a=pGLkceISAAAA:8 a=VnNF1IyMAAAA:8 a=JmupVQ6iSHXz7fuVlloA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: obZ76Vf36efg2WXj5kD6nPhpS3qJcW0A
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-12-19_02,2025-12-17_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 priorityscore=1501 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2512120000 definitions=main-2512190054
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

Cgo+IE9uIDE1IERlYyAyMDI1LCBhdCAxMDoyOeKAr1BNLCBLaGFsaWQgQWxpIDxraGFsaWlkY2Fs
aXlAZ21haWwuY29tPiB3cm90ZToKPiAKPiBGaXggcG9zc2libGUgYW5kIGFic29sdXRlIG1lbW9y
eSBsZWFrcyBvZiAiaGFuZGxlcyIKPiByZXR1cm5lZCBieSBncnViX2VmaV9sb2NhdGVfaGFuZGxl
KCkgdXNpbmcgZ3J1Yl9tYWxsb2MoKS4KPiAKPiBTaWduZWQtb2ZmLWJ5OiBLaGFsaWQgQWxpIDxr
aGFsaWlkY2FsaXlAZ21haWwuY29tPgoKUmV2aWV3ZWQtYnk6IFN1ZGhha2FyIEt1cHB1c2FteSA8
c3VkaGFrYXJAbGludXguaWJtLmNvbT4KClRoYW5rcywKU3VkaGFrYXIgIAo+IC0tLQo+IGdydWIt
Y29yZS9jb21tYW5kcy9lZmkvbHNlZmkuYyB8IDEgKwo+IGdydWItY29yZS9jb21tYW5kcy9lZmkv
dHBtLmMgICB8IDIgKysKPiBncnViLWNvcmUvdGVybS9lZmkvc2VyaWFsLmMgICAgfCA0ICsrLS0K
PiBncnViLWNvcmUvdmlkZW8vZWZpX2dvcC5jICAgICAgfCAyICstCj4gNCBmaWxlcyBjaGFuZ2Vk
LCA2IGluc2VydGlvbnMoKyksIDMgZGVsZXRpb25zKC0pCj4gCj4gZGlmZiAtLWdpdCBhL2dydWIt
Y29yZS9jb21tYW5kcy9lZmkvbHNlZmkuYyBiL2dydWItY29yZS9jb21tYW5kcy9lZmkvbHNlZmku
Ywo+IGluZGV4IDdiODMxNmQ0MS4uZjRjMTAzOTJkIDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9j
b21tYW5kcy9lZmkvbHNlZmkuYwo+ICsrKyBiL2dydWItY29yZS9jb21tYW5kcy9lZmkvbHNlZmku
Ywo+IEBAIC0xMjksNiArMTI5LDcgQEAgZ3J1Yl9jbWRfbHNlZmkgKGdydWJfY29tbWFuZF90IGNt
ZCBfX2F0dHJpYnV0ZV9fICgodW51c2VkKSksCj4gCj4gICAgIH0KPiAKPiArICBncnViX2ZyZWUg
KGhhbmRsZXMpOwo+ICAgcmV0dXJuIDA7Cj4gfQo+IAo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUv
Y29tbWFuZHMvZWZpL3RwbS5jIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS90cG0uYwo+IGluZGV4
IGNiYWM2OTg2Ni4uY2IzOWI3YmJhIDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9jb21tYW5kcy9l
ZmkvdHBtLmMKPiArKysgYi9ncnViLWNvcmUvY29tbWFuZHMvZWZpL3RwbS5jCj4gQEAgLTExMiw2
ICsxMTIsNyBAQCBncnViX3RwbV9oYW5kbGVfZmluZCAoZ3J1Yl9lZmlfaGFuZGxlX3QgKnRwbV9o
YW5kbGUsCj4gICAgICAgZ3J1Yl90cG1fdmVyc2lvbiA9IDE7Cj4gICAgICAgKnByb3RvY29sX3Zl
cnNpb24gPSAxOwo+ICAgICAgIGdydWJfZHByaW50ZiAoInRwbSIsICJUUE0gaGFuZGxlIEZvdW5k
LCB2ZXJzaW9uOiAxXG4iKTsKPiArICAgICAgZ3J1Yl9mcmVlIChoYW5kbGVzKTsKPiAgICAgICBy
ZXR1cm4gMTsKPiAgICAgfQo+IAo+IEBAIC0xMjQsNiArMTI1LDcgQEAgZ3J1Yl90cG1faGFuZGxl
X2ZpbmQgKGdydWJfZWZpX2hhbmRsZV90ICp0cG1faGFuZGxlLAo+ICAgICAgIGdydWJfdHBtX3Zl
cnNpb24gPSAyOwo+ICAgICAgICpwcm90b2NvbF92ZXJzaW9uID0gMjsKPiAgICAgICBncnViX2Rw
cmludGYgKCJ0cG0iLCAiVFBNIGhhbmRsZSBGb3VuZCwgdmVyc2lvbjogMlxuIik7Cj4gKyAgICAg
IGdydWJfZnJlZSAoaGFuZGxlcyk7Cj4gICAgICAgcmV0dXJuIDE7Cj4gICAgIH0KPiAKPiBkaWZm
IC0tZ2l0IGEvZ3J1Yi1jb3JlL3Rlcm0vZWZpL3NlcmlhbC5jIGIvZ3J1Yi1jb3JlL3Rlcm0vZWZp
L3NlcmlhbC5jCj4gaW5kZXggNWRmZDJkODZjLi5lNDA5YjhkNWUgMTAwNjQ0Cj4gLS0tIGEvZ3J1
Yi1jb3JlL3Rlcm0vZWZpL3NlcmlhbC5jCj4gKysrIGIvZ3J1Yi1jb3JlL3Rlcm0vZWZpL3Nlcmlh
bC5jCj4gQEAgLTE2OSwxMyArMTY5LDEzIEBAIGdydWJfZWZpc2VyaWFsX2luaXQgKHZvaWQpCj4g
Cj4gICAgICAgcG9ydCA9IGdydWJfemFsbG9jIChzaXplb2YgKCpwb3J0KSk7Cj4gICAgICAgaWYg
KCFwb3J0KQo+IC0gcmV0dXJuOwo+ICsgYnJlYWs7Cj4gCj4gICAgICAgcG9ydC0+bmFtZSA9IGdy
dWJfbWFsbG9jIChzaXplb2YgKCJlZmlYWFhYWFhYWFhYWFhYWFhYWFhYWCIpKTsKPiAgICAgICBp
ZiAoIXBvcnQtPm5hbWUpCj4gewo+ICBncnViX2ZyZWUgKHBvcnQpOwo+IC0gIHJldHVybjsKPiAr
ICBicmVhazsKPiB9Cj4gICAgICAgZ3J1Yl9zbnByaW50ZiAocG9ydC0+bmFtZSwgc2l6ZW9mICgi
ZWZpWFhYWFhYWFhYWFhYWFhYWFhYWFgiKSwKPiAgICAgImVmaSVkIiwgbnVtX3NlcmlhbCsrKTsK
PiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL3ZpZGVvL2VmaV9nb3AuYyBiL2dydWItY29yZS92aWRl
by9lZmlfZ29wLmMKPiBpbmRleCA5NDUyZjVlNTguLjFhZDJlNzA5ZCAxMDA2NDQKPiAtLS0gYS9n
cnViLWNvcmUvdmlkZW8vZWZpX2dvcC5jCj4gKysrIGIvZ3J1Yi1jb3JlL3ZpZGVvL2VmaV9nb3Au
Ywo+IEBAIC05NCw3ICs5NCw3IEBAIGNoZWNrX3Byb3RvY29sICh2b2lkKQo+ICAgZ29wX2hhbmRs
ZSA9IDA7Cj4gCj4gICBncnViX2RwcmludGYgKCJ2aWRlbyIsICJHT1A6IG5vIHVzYWJsZSBtb2Rl
XG4iKTsKPiAtCj4gKyAgZ3J1Yl9mcmVlIChoYW5kbGVzKTsKPiAgIHJldHVybiAwOwo+IH0KPiAK
PiAtLSAKPiAyLjQ5LjAKPiAKPiAKPiBfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwo+IEdydWItZGV2ZWwgbWFpbGluZyBsaXN0Cj4gR3J1Yi1kZXZlbEBnbnUu
b3JnCj4gaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAoK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
