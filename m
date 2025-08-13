Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4DB71C87FCF
	for <grub-devel@archiver.kernel.org>; Wed, 13 Aug 2025 14:49:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1umCnB-00078Y-7I; Wed, 13 Aug 2025 10:49:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1umCn9-00078H-3o
 for grub-devel@gnu.org; Wed, 13 Aug 2025 10:49:27 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1umCn2-0000iV-R1
 for grub-devel@gnu.org; Wed, 13 Aug 2025 10:49:26 -0400
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 57DC65hT015954;
 Wed, 13 Aug 2025 14:49:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=ll4TsI
 sccKK4sxCmoGubhs5jzJw2+p7pJo5tXi4Ojz8=; b=Kodg5PpEdL4F79cWRxp40c
 IiiQ03bAMtPN6kQKu63nBm1gfwB0HE/fQB1E0C+Ci7tBztDHmsY8PieZ2Pb2Xr0w
 EtnNiEsll+MHMzMOCqFMtSgad1JDvDh8YBZK+uHWU2jj1CtqFMJvpAT1ws97xHxt
 hkphn2CmtXKVDqzsBFK/HIYPKsVYTVYIZVzBJRvyVWS45tc67joss58tdW0pl0zW
 y+8ufD1M0QE61UH3XOksUF4xVK9bX7HKsG+eiAV4ffkC6SssbVlIPVAZNm6PBLob
 8mWx5l+574/I9xo8pYnSlhf0yCqhhsz6fAjH6xZUEELYGWlXVnG/ofl/XFzlt3VQ
 ==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 48dx14n143-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 13 Aug 2025 14:49:10 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 57DCL72Z028582;
 Wed, 13 Aug 2025 14:49:09 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 48ej5n7m7j-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 13 Aug 2025 14:49:09 +0000
Received: from smtpav04.fra02v.mail.ibm.com (smtpav04.fra02v.mail.ibm.com
 [10.20.54.103])
 by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 57DEn58K43188618
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 13 Aug 2025 14:49:05 GMT
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 45B5820043;
 Wed, 13 Aug 2025 14:49:05 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 2B23120040;
 Wed, 13 Aug 2025 14:49:03 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.39.16.44])
 by smtpav04.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Wed, 13 Aug 2025 14:49:02 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3826.700.81\))
Subject: Re: [PATCH v6 10/20] appended signatures: Support verifying appended
 signatures
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <20250813143342.d5chkvslcjkfbque@tomti.i.net-space.pl>
Date: Wed, 13 Aug 2025 20:18:51 +0530
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, msuchanek@suse.com, mlewando@redhat.com,
 stefanb@linux.ibm.com, avnish@linux.ibm.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com
Message-Id: <20392367-ED09-4DBB-9A2D-520CD2567115@linux.ibm.com>
References: <20250729145156.3522-1-sudhakar@linux.ibm.com>
 <20250729145156.3522-11-sudhakar@linux.ibm.com>
 <20250811155436.m7tbkoyrmq4xis7b@tomti.i.net-space.pl>
 <70DBFD97-AE75-465E-BEB3-66A03875DCE1@linux.ibm.com>
 <20250812113021.2n5mhftglikwqf5j@tomti.i.net-space.pl>
 <515E354F-4363-439D-ACEA-31DC398AF516@linux.ibm.com>
 <20250813143342.d5chkvslcjkfbque@tomti.i.net-space.pl>
To: Daniel Kiper <dkiper@net-space.pl>
X-Mailer: Apple Mail (2.3826.700.81)
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: pe7Tf37NYcbmt8rnIXvz7m74CV8kRMe5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwODEyMDIyNCBTYWx0ZWRfX3vGmqNrrUROp
 7Dj+EK8Lx8CZOu+N4Bx7hF2kozGr5jdtWtUyGuZ0zdBK/jdDFfrZiLJq3U6vVfFhidIS2LqHVWr
 GP+MEeO6Xl9EstDs1470wRF6aVBHQpdtb++goYMvkxYWXrYrf6wSTpC83LzcYmm8/nlwmoDEK8a
 Oy9cOev0KD1ZjcSmvef4rWj4FwnSdLtBN4bZpCQ/93xi1Vj2iF0BHpGFwwVHQq6xD7mTzjQDmMJ
 X+K4zlb1lrqzzE36oNHyt8HbdCqpZvqu+wxx/7w/VLtYKmJLYVP+upcx0d2QI62zbhgQja/h1sC
 tOR3+gNGJIewqNbEQrPNwPgwOOKLVqcNfr4kmWKv7M4b2E2G2KyQaK2ar9eKYk4ZQ7Hq0l4pimo
 uyK3pUG6
X-Proofpoint-GUID: pe7Tf37NYcbmt8rnIXvz7m74CV8kRMe5
X-Authority-Analysis: v=2.4 cv=fLg53Yae c=1 sm=1 tr=0 ts=689ca5e6 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=2OwXVqhp2XgA:10 a=i0mLYCnuDvGIUOxWQCcA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-08-13_01,2025-08-11_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501 impostorscore=0
 phishscore=0 malwarescore=0 bulkscore=0 suspectscore=0 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.19.0-2507300000 definitions=main-2508120224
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

Cgo+IE9uIDEzIEF1ZyAyMDI1LCBhdCA4OjAz4oCvUE0sIERhbmllbCBLaXBlciA8ZGtpcGVyQG5l
dC1zcGFjZS5wbD4gd3JvdGU6Cj4gCj4gT24gVHVlLCBBdWcgMTIsIDIwMjUgYXQgMDU6MTY6MjJQ
TSArMDUzMCwgU3VkaGFrYXIgS3VwcHVzYW15IHdyb3RlOgo+Pj4gT24gMTIgQXVnIDIwMjUsIGF0
IDU6MDDigK9QTSwgRGFuaWVsIEtpcGVyIDxka2lwZXJAbmV0LXNwYWNlLnBsPiB3cm90ZToKPj4+
IE9uIFR1ZSwgQXVnIDEyLCAyMDI1IGF0IDEwOjMwOjU1QU0gKzA1MzAsIFN1ZGhha2FyIEt1cHB1
c2FteSB3cm90ZToKPj4+PiBUaGFuayB5b3UgRGFuaWVsLgo+Pj4+IAo+Pj4+PiBPbiAxMSBBdWcg
MjAyNSwgYXQgOToyNOKAr1BNLCBEYW5pZWwgS2lwZXIgPGRraXBlckBuZXQtc3BhY2UucGw+IHdy
b3RlOgo+Pj4+PiBPbiBUdWUsIEp1bCAyOSwgMjAyNSBhdCAwODoyMTo0NlBNICswNTMwLCBTdWRo
YWthciBLdXBwdXNhbXkgd3JvdGU6Cj4+PiAKPj4+IFsuLi5dCj4+PiAKPj4+Pj4+ICsgIGlmIChp
c19jZXJ0X3JlbW92ZWRfZnJvbV9kYiAoY2VydCkgPT0gZmFsc2UpCj4+Pj4+PiArICAgIGVyciA9
IGdydWJfZXJyb3IgKEdSVUJfRVJSX0VPRiwKPj4+Pj4+ICsgICAgICAgICAgICAgICAgICAgICAg
Im5vdCBmb3VuZCBjZXJ0aWZpY2F0ZSB3aXRoIENOOiVzIGluIHRoZSBkYiBsaXN0IiwgY2VydC0+
c3ViamVjdCk7Cj4+Pj4+IAo+Pj4+PiBGaXJzdCBvZiBhbGwsIEkgYW0gbm90IGNvbnZpbmNlZCB0
aGUgY2VydCBzaG91bGQgYmUgcmVtb3ZlZCBhdXRvbWF0aWNhbGx5Cj4+Pj4+IGZyb20gdGhlIGRi
LiBJIHRoaW5rIGl0IHdvdWxkIGJlIGJldHRlciBpZiBpdCBpcyBkb2N1bWVudGVkIGl0IHNob3Vs
ZCBiZQo+Pj4+PiBkb25lIG1hbnVhbGx5LiBIb3dldmVyLCBpZiB5b3UgY29udmluY2UgbWUgaXQg
c2hvdWxkIGJlIGRvbmUgYXV0b21hdGljYWxseQo+Pj4+PiBoZXJlIHRoZW4gbGFjayBvZiBjZXJ0
IGluIHRoZSBkYiBzaG91bGQgbm90IHRyaWdnZXIgYW4gZXJyb3IuLi4KPj4+PiAKPj4+PiBJdCBp
cyBub3QgYXV0b21hdGljYWxseSByZW1vdmluZyB0aGUgY2VydCBmcm9tIHRoZSBkYiBidXQgZG9l
cyBpdCBtYW51YWxseQo+Pj4+IHdoZW4gdXNlciB0cnkgdG8gcmVtb3ZlIGRpc3RydXN0ZWQgY2Vy
dCB2aWEgYXBwZW5kX3JtX2RieF9jZXJ0IGNvbW1hbmQuCj4+PiAKPj4+IFNvLCBJIG1lYW4gaXQg
c2hvdWxkIG5vdCBoYXBwZW4gdGhlbi4uLgo+PiAKPj4gVGhlIHJlbW92YWwgb2YgY2VydGlmaWNh
dGUgaGVyZSBpcyBub3QgcGVyc2lzdCBhY2Nyb3NzIHRoZSBib290cywgaXQgaXMgb25seSBmb3Ig
dGhlIGN1cnJlbnQgYm9vdC4KPiAKPiBBaGhoLi4uIE9LLi4uIFlvdSBjYW4gaWdub3JlIG15IGNv
bW1lbnQgdGhlbi4gVGhvdWdoIEkgdGhpbmsgaXQgbWVhbnMKPiBjb21tZW50cyBhbmQvb3IgY29k
ZSBzaG91bGQgYmUgbW9yZSBjbGVhciBhYm91dCBpdC4uLgoKU3VyZS4gV2lsbCBhZGQgY2xlYXIg
Y29tbWVudHMuCj4gCj4+IEFsc28sIHRoaXMgY29tbWFuZCBhY2NlcHRzIG9ubHkgc2lnbmVkIGNl
cnRpZmljYXRlcyB3aGVuIHNlY3VyZSBib290IGlzIHNldCB0byBlbmFibGVkLgo+PiAKPj4gSSBk
byBub3QgdW5kZXJzdGFuZCDigJxhdXRvbWF0aWMiIGFuZCDigJxtYW51YWzigJ0gZnJvbSB5b3Vy
IHByZXZpb3VzIGNvbW1lbnRzLgo+PiBDb3VsZCB5b3UgcGxlYXNlIGVsYWJhcmF0ZSBpdC4KPiAK
PiBXaGVuIEkgc2F5ICJhdXRvbWF0aWMiIEkgbWVhbiBoZXJlIHRoZSBjb21tYW5kIGF0IG9uY2Ug
aW5zZXJ0cyBhIGdpdmVuCj4gY2VydCBpbnRvIGRieCBhbmQgcmVtb3ZlcyBpdCBmcm9tIHRoZSBk
Yi4KClRoYW5rIHlvdSBEYW5pZWwuCj4gCj4gRGFuaWVsCgoKCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWIt
ZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnVi
LWRldmVsCg==
