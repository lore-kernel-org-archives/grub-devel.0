Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 84983CE8D6B
	for <grub-devel@archiver.kernel.org>; Mon, 17 Nov 2025 11:47:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vKxgl-00023R-FH; Mon, 17 Nov 2025 06:46:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vKxgh-00021D-Ls
 for grub-devel@gnu.org; Mon, 17 Nov 2025 06:46:27 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vKxgf-0003pM-Rm
 for grub-devel@gnu.org; Mon, 17 Nov 2025 06:46:27 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5AGMjrZf008569;
 Mon, 17 Nov 2025 11:46:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=22mMgv
 95bP+Yv8cjnS0Z1wwRxwG2U5dNki5MoGuOT/s=; b=QiLVkT//O9PfNbH2j3RV7v
 jtlkQ8CRkRcXotKl1z+J92EA31tA6SCKV98rfvOokTLF+1r8jbYynvM9VRtgVbGB
 4oXZVcryMSV3+TZObjhGniEr7yDvKU0YMOyRSeQzbGmKYflK7UkAQhd7qGoK5Cf3
 Tv4zFNp6QiFmLd9T31lqmeftPYyO/Z0Ntf10YHxb8zWYHSp0faF7trXDBheYFo5N
 iroatRFIEtSlPZN19uaTKFAa3mzewKwJ0vIW4Chk+cs68QPUZ1sILpfK/DwuJtpN
 SXi3DmydSwmOwVUK/ScSriIr18KoYOxZbfcVALqGltEXa8P319QSo119T6CZDeZQ
 ==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4aejk15usy-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 17 Nov 2025 11:46:22 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5AHArRZi010506;
 Mon, 17 Nov 2025 11:46:21 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4af3urwnum-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 17 Nov 2025 11:46:21 +0000
Received: from smtpav05.fra02v.mail.ibm.com (smtpav05.fra02v.mail.ibm.com
 [10.20.54.104])
 by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5AHBkJtN49349060
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 17 Nov 2025 11:46:20 GMT
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D877520043;
 Mon, 17 Nov 2025 11:46:19 +0000 (GMT)
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 05F1820040;
 Mon, 17 Nov 2025 11:46:19 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.124.213.119])
 by smtpav05.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Mon, 17 Nov 2025 11:46:18 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.200.81.1.6\))
Subject: Re: [PATCH] util/grub-mkrescue: Fix copy/paste issue referencing mdadm
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <20251117065308.887948-1-development@efficientek.com>
Date: Mon, 17 Nov 2025 17:16:06 +0530
Cc: Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>
Message-Id: <3194A17D-3E74-4AD6-99A5-62F5498C6BFB@linux.ibm.com>
References: <20251117065308.887948-1-development@efficientek.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3864.200.81.1.6)
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=C/nkCAP+ c=1 sm=1 tr=0 ts=691b0b0e cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=6UeiqGixMTsA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=mDV3o1hIAAAA:8 a=mDawjr_wAAAA:8 a=VnNF1IyMAAAA:8 a=k1dfgvaNrxyrez8Cz8YA:9
 a=QEXdDO2ut3YA:10 a=PQcbNEmgcmiE31l78FTG:22
X-Proofpoint-GUID: saohPsrbv_Fha11fGssZrfqcsYXs1q6Z
X-Proofpoint-ORIG-GUID: saohPsrbv_Fha11fGssZrfqcsYXs1q6Z
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTE1MDAzMiBTYWx0ZWRfX69huRARAZb47
 dqlnIppzk5Krnp6EcrJ1V/NE1AP56wLLg26PBMmB6PvwhQ1x2Bp3sOF6NUvpCPqlsYu1qET4Hil
 7IkjOs2ZCASSw8V+BvfRgWWvP1h+Ka+DVzQcseGgI6H4tdT48oTVTCQJFmp+L8rSmF07A2QQ8a4
 j24Zu1fcgN+kT4bbNVRgUJqJC5SQ0NbsJ62Lt00c+QE3ULokzqbF1GZ7Ks6huPXty57Hziog8sQ
 IXgFepdfDP0Hu8hU9x2ET7LNyi9GoHkKag75i81peBkuoMjuDZ83FNJa+0FDPm1uFDLf5nFGVlo
 yGvZhTvBPJ9fpp3Mdmy2IMSKJTa/fp5S0Fmhzju8D+HGWarWpTH95am1NvzL1F15vXiCxgGmxPC
 mzkVmZl2lRUV826vE9nQNaicxilpGg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-17_02,2025-11-13_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 spamscore=0 impostorscore=0 bulkscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2510240000 definitions=main-2511150032
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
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

Cgo+IE9uIDE3IE5vdiAyMDI1LCBhdCAxMjoyM+KAr1BNLCBHbGVubiBXYXNoYnVybiA8ZGV2ZWxv
cG1lbnRAZWZmaWNpZW50ZWsuY29tPiB3cm90ZToKPiAKPiBUaGUgY2hlY2tfeG9ycmlzbygpIGZ1
bmN0aW9uIGFwcGVhcnMgdG8gaGF2ZSBiZWVuIGNvcHkvcGFzdGVkIGZyb20KPiBzb21ld2hlcmUg
dGhhdCB3YXMgb3JpZ2luYWxseSBjaGVja2luZyB0aGUgbWRhZG0gY29tbWFuZC4gU28gdGhlIGZp
bGUKPiBoYW5kbGUgdG8gdGhlIG91dHB1dCBvZiB0aGUgeG9ycmlzbyBjb21tYW5kIGlzIG5hbWVk
ICdtZGFkbScuIEluc3RlYWQKPiByZW5hbWUgaXQgdG8gdGhlIG1vcmUgZ2VuZXJpYyAnZm91dCcu
IEFsc28gY2hhbmdlIGEgY29tbWVudCByZWZlcmVuY2luZwo+IG1kYWRtIHRvIHJlZmVyZW5jZSB4
b3JyaXNvLgo+IAo+IFNpZ25lZC1vZmYtYnk6IEdsZW5uIFdhc2hidXJuIDxkZXZlbG9wbWVudEBl
ZmZpY2llbnRlay5jb20+CgpSZXZpZXdlZC1ieTogU3VkaGFrYXIgS3VwcHVzYW15IDxzdWRoYWth
ckBsaW51eC5pYm0uY29tPgoKClRoYW5rcywKU3VkaGFrYXIgIAo+IC0tLQo+IHV0aWwvZ3J1Yi1t
a3Jlc2N1ZS5jIHwgMTAgKysrKystLS0tLQo+IDEgZmlsZSBjaGFuZ2VkLCA1IGluc2VydGlvbnMo
KyksIDUgZGVsZXRpb25zKC0pCj4gCj4gZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi1ta3Jlc2N1ZS5j
IGIvdXRpbC9ncnViLW1rcmVzY3VlLmMKPiBpbmRleCA2ZGM3MWE4YTE2MjguLjk1MWIxN2I4ZWRi
OSAxMDA2NDQKPiAtLS0gYS91dGlsL2dydWItbWtyZXNjdWUuYwo+ICsrKyBiL3V0aWwvZ3J1Yi1t
a3Jlc2N1ZS5jCj4gQEAgLTMzOSw3ICszMzksNyBAQCBjaGVja194b3JyaXNvIChjb25zdCBjaGFy
ICp2YWwpCj4gICBjb25zdCBjaGFyICphcmd2WzVdOwo+ICAgaW50IGZkOwo+ICAgcGlkX3QgcGlk
Owo+IC0gIEZJTEUgKm1kYWRtOwo+ICsgIEZJTEUgKmZvdXQ7Cj4gICBjaGFyICpidWYgPSBOVUxM
Owo+ICAgc2l6ZV90IGxlbiA9IDA7Cj4gICBpbnQgcmV0ID0gMDsKPiBAQCAtMzU2LDEyICszNTYs
MTIgQEAgY2hlY2tfeG9ycmlzbyAoY29uc3QgY2hhciAqdmFsKQo+ICAgaWYgKCFwaWQpCj4gICAg
IHJldHVybiAwOwo+IAo+IC0gIC8qIFBhcmVudC4gIFJlYWQgbWRhZG0ncyBvdXRwdXQuICAqLwo+
IC0gIG1kYWRtID0gZmRvcGVuIChmZCwgInIiKTsKPiAtICBpZiAoISBtZGFkbSkKPiArICAvKiBQ
YXJlbnQuICBSZWFkIHhvcnJpc28ncyBvdXRwdXQuICAqLwo+ICsgIGZvdXQgPSBmZG9wZW4gKGZk
LCAiciIpOwo+ICsgIGlmICghIGZvdXQpCj4gICAgIHJldHVybiAwOwo+IAo+IC0gIHdoaWxlIChn
ZXRsaW5lICgmYnVmLCAmbGVuLCBtZGFkbSkgPiAwKQo+ICsgIHdoaWxlIChnZXRsaW5lICgmYnVm
LCAmbGVuLCBmb3V0KSA+IDApCj4gICAgIHsKPiAgICAgICBpZiAoZ3J1Yl9zdHJzdHIgKGJ1Ziwg
dmFsKSkKPiByZXQgPSAxOwo+IC0tIAo+IDIuMzQuMQo+IAo+IAo+IF9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCj4gR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QK
PiBHcnViLWRldmVsQGdudS5vcmcKPiBodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
