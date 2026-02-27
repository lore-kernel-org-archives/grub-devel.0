Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A5785FEFB50
	for <grub-devel@archiver.kernel.org>; Fri, 27 Feb 2026 13:53:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vvyHB-0004oH-Eo; Fri, 27 Feb 2026 08:53:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vvyH7-0004kQ-9x
 for grub-devel@gnu.org; Fri, 27 Feb 2026 08:53:01 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vvyH5-0005nw-Gg
 for grub-devel@gnu.org; Fri, 27 Feb 2026 08:53:01 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 61R5dZUj961544; Fri, 27 Feb 2026 13:52:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=iQJL6Q
 5Asqrup5UGao50KdMIboZqTYoifSU7FHTa5M0=; b=YSLW7cBdgyV1kK7Yac0IIg
 Rkxvc6muwDuviCNAhv6HcFnoJ1W55DWbKq5MLx/dZBXNVyQAEDGQ8oF3rQdgM69N
 B2mHQAE5BhujNDFBlLI6FaEKRO13+wGOjIr+QEbS6ljh0+RmMQCOAFrG4c9Nmalm
 NCBG+u1F+4GRQXT47Akn3YZdrpEpZyF4zH573l1XnV/5pfh+z8AqhxTQOth9TvZA
 q5K0kQqLc4pvvhZga4ERoAbHojDO3QCWX3xlndw5PIQrzV+J709/E+w6jad1rpEM
 J8SczRYRh9mwOFqlgMpYlPBKpyffETfOCD47g/bZiankTR4tnf+VFxxeAAstAnSw
 ==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4cf4crcydr-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 27 Feb 2026 13:52:55 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 61RALPmm015962;
 Fri, 27 Feb 2026 13:52:54 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4cfq1t2jks-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 27 Feb 2026 13:52:54 +0000
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 61RDqopj14025146
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 27 Feb 2026 13:52:50 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 7262C20049;
 Fri, 27 Feb 2026 13:52:50 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 083D920040;
 Fri, 27 Feb 2026 13:52:47 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.124.210.22])
 by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Fri, 27 Feb 2026 13:52:46 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.400.21\))
Subject: Re: [PATCH v18 11/20] powerpc_ieee1275: Read the db and dbx secure
 boot variables
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <a6569e7cb403b2be9b28417869ee6ce0b3760107.camel@physik.fu-berlin.de>
Date: Fri, 27 Feb 2026 19:22:35 +0530
Cc: The development of GNU GRUB <grub-devel@gnu.org>, dja@axtens.net,
 jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 mlewando@redhat.com, stefanb@linux.ibm.com, avnish@linux.ibm.com,
 nayna@linux.ibm.com, ssrish@linux.ibm.com, sridharm@linux.ibm.com,
 Daniel Kiper <daniel.kiper@oracle.com>
Message-Id: <5655D83C-D5E3-45C1-9EA1-0CD10EE53F3E@linux.ibm.com>
References: <20251006072508.19088-1-sudhakar@linux.ibm.com>
 <20251006072508.19088-12-sudhakar@linux.ibm.com>
 <a6569e7cb403b2be9b28417869ee6ce0b3760107.camel@physik.fu-berlin.de>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
X-Mailer: Apple Mail (2.3864.400.21)
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: 9OggUFf6Waq00OyYsoGmHjl1C_EYh5ym
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYwMjI3MDEyMSBTYWx0ZWRfX5eSkf5Pw+yNx
 zboX630A/AOT4x3bdu/HUHOqIMizvbuZqHOGmUTj1pZ5TMwi0QzeRpQC0I1CvLzGtuxdDgnhOz8
 ZjUKUgmChewI8yxlC7Yo0z5SX0Lw4sKyfpMsK3qu9080xFbMgStXAAT7geWMQf6DotUtY7ayPiQ
 f+kJvcKYpeWlkNh8FgeQoA5XTHsVrCUDN9QKrM9dO8k/5ck2sd1jlPAifEKlTzSg8TohHxIbX8J
 F2co2B3p0qElXxh9XCuuPu0Vx0bS30d682l5UwPmMmyfYWN0ZTczAIV0JNBLkk6nPB6IDOtyhSK
 aTI1B0NqRM7nkIvJkA0JJiH2mHK8uI91SbUyvKEuKBgBKz9+UbYr9ycRg+VSOA9k+jebu3KSEOn
 Ig+eVSt7Ildq+NlwKJ2TKsOI2tStotAZPeMzSb8cjG9+2kDOOkL7vJiyuPmORnfwpNZhbPdjB6x
 UtKS0AdQ6o+zND8UW2Q==
X-Proofpoint-GUID: 9OggUFf6Waq00OyYsoGmHjl1C_EYh5ym
X-Authority-Analysis: v=2.4 cv=bbBmkePB c=1 sm=1 tr=0 ts=69a1a1b7 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=HzLeVaNsDn8A:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Mpw57Om8IfrbqaoTuvik:22 a=GgsMoib0sEa3-_RKJdDe:22 a=mDV3o1hIAAAA:8
 a=xNf9USuDAAAA:8 a=VnNF1IyMAAAA:8 a=yPCof4ZbAAAA:8 a=eGMFUawUnHT_lDXvzCcA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.51,FMLib:17.12.100.49
 definitions=2026-02-27_02,2026-02-27_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 adultscore=0 impostorscore=0 lowpriorityscore=0
 priorityscore=1501 suspectscore=0 clxscore=1011 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2601150000 definitions=main-2602270121
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -15
X-Spam_score: -1.6
X-Spam_bar: -
X-Spam_report: (-1.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.706, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.401,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

Sm9obiBQYXVsIEFkcmlhbiBHbGF1Yml0eiwKClRoYW5rIHlvdSBmb3IgbWFraW5nIG1lIGF3YXJl
IG9mIHRoaXMuIEkgZml4ZWQgaXQgYXQgaHR0cHM6Ly9saXN0cy5nbnUub3JnL2FyY2hpdmUvaHRt
bC9ncnViLWRldmVsLzIwMjYtMDIvbXNnMDAwOTQuaHRtbC4KClRoYW5rcywKU3VkaGFrYXIKCgo+
IE9uIDI1IEZlYiAyMDI2LCBhdCAxMjoxN+KAr0FNLCBKb2huIFBhdWwgQWRyaWFuIEdsYXViaXR6
IDxnbGF1Yml0ekBwaHlzaWsuZnUtYmVybGluLmRlPiB3cm90ZToKPiAKPiBIZWxsbyBTdWRoYWth
ciwKPiAKPiBPbiBNb24sIDIwMjUtMTAtMDYgYXQgMTI6NTQgKzA1MzAsIFN1ZGhha2FyIEt1cHB1
c2FteSB3cm90ZToKPj4gRW5oYW5jaW5nIHRoZSBpbmZyYXN0cnVjdHVyZSB0byBlbmFibGUgdGhl
IFBsYXRmb3JtIEtleXN0b3JlIChQS1MpIGZlYXR1cmUsCj4+IHdoaWNoIHByb3ZpZGVzIGFjY2Vz
cyB0byB0aGUgU0JfVkVSU0lPTiwgZGIsIGFuZCBkYnggc2VjdXJlIGJvb3QgdmFyaWFibGVzCj4+
IGZyb20gUEtTLgo+PiAKPj4gSWYgUEtTIGlzIGVuYWJsZWQsIGl0IHdpbGwgcmVhZCBzZWN1cmUg
Ym9vdCB2YXJpYWJsZXMgc3VjaCBhcyBkYiBhbmQgZGJ4Cj4+IGZyb20gUEtTIGFuZCBleHRyYWN0
IEVGSSBTaWduYXR1cmUgTGlzdCAoRVNMKSBmcm9tIGl0LiBUaGUgRVNMcyB3b3VsZCBiZQo+PiBz
YXZlZCBpbiB0aGUgUGxhdGZvcm0gS2V5c3RvcmUgYnVmZmVyLCBhbmQgdGhlIGFwcGVuZGVkc2ln
IG1vZHVsZSB3b3VsZAo+PiByZWFkIGl0IGxhdGVyIHRvIGV4dHJhY3QgdGhlIGNlcnRpZmljYXRl
J3MgZGV0YWlscyBmcm9tIEVTTC4KPj4gCj4+IEluIHRoZSBmb2xsb3dpbmcgc2NlbmFyaW9zLCBz
dGF0aWMga2V5IG1hbmFnZW1lbnQgbW9kZSB3aWxsIGJlIGFjdGl2YXRlZDoKPj4gMS4gV2hlbiBT
ZWN1cmUgQm9vdCBpcyBlbmFibGVkIHdpdGggc3RhdGljIGtleSBtYW5hZ2VtZW50IG1vZGUKPj4g
Mi4gV2hlbiBTQl9WRVJTSU9OIGlzIHVuYXZhaWxhYmxlIGJ1dCBTZWN1cmUgQm9vdCBpcyBlbmFi
bGVkCj4+IDMuIFdoZW4gUEtTIHN1cHBvcnQgaXMgdW5hdmFpbGFibGUgYnV0IFNlY3VyZSBCb290
IGlzIGVuYWJsZWQKPj4gCj4+IE5vdGU6LQo+PiAKPj4gU0JfVkVSU0lPTjogS2V5IE1hbmFnZW1l
bnQgTW9kZQo+PiAxIC0gRW5hYmxlIGR5bmFtaWMga2V5IG1hbmFnZW1lbnQgbW9kZS4gUmVhZCB0
aGUgZGIgYW5kIGRieCB2YXJpYWJsZXMgZnJvbSBQS1MsCj4+ICAgICBhbmQgdXNlIHRoZW0gZm9y
IHNpZ25hdHVyZSB2ZXJpZmljYXRpb24uCj4+IDAgLSBFbmFibGUgc3RhdGljIGtleSBtYW5hZ2Vt
ZW50IG1vZGUuIFJlYWQga2V5cyBmcm9tIHRoZSBHUlVCIEVMRiBOb3RlIGFuZAo+PiAgICAgdXNl
IGl0IGZvciBzaWduYXR1cmUgdmVyaWZpY2F0aW9uLgo+PiAKPj4gU2lnbmVkLW9mZi1ieTogU3Vk
aGFrYXIgS3VwcHVzYW15IDxzdWRoYWthckBsaW51eC5pYm0uY29tPgo+PiBSZXZpZXdlZC1ieTog
QXZuaXNoIENob3VoYW4gPGF2bmlzaEBsaW51eC5pYm0uY29tPgo+PiBSZXZpZXdlZC1ieTogRGFu
aWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KPj4gKC4uLikKPiAKPiBJdCBzZWVt
cyB0aGF0IHRoaXMgcGFydGljdWxhciBjaGFuZ2UgYnJva2UgdGhlIGdydWItZW11IGJ1aWxkIG9u
IDMyLWJpdCBQb3dlclBDLgo+IAo+IENvbmZpZ3VyaW5nIHRoZSBidWlsZCB3aXRoIC0td2l0aC1w
bGF0Zm9ybT1lbXUgZmFpbHMgb24gMzItYml0IFBvd2VyUEMgd2l0aDoKPiAKPiAvdXNyL2Jpbi9s
ZDogYXBwZW5kZWRzaWcubW9kdWxlOiBpbiBmdW5jdGlvbiBgZ3J1Yl9tb2RfaW5pdCc6Cj4gL2hv
bWUvZ2xhdWJpdHovZ3J1Yi9ncnViLWNvcmUvY29tbWFuZHMvYXBwZW5kZWRzaWcvYXBwZW5kZWRz
aWcuYzoxNjE1OigudGV4dCsweDJhYjQpOiB1bmRlZmluZWQgcmVmZXJlbmNlIHRvIGBncnViX3Br
c19nZXRfa2V5c3RvcmUnCj4gL3Vzci9iaW4vbGQ6IGFwcGVuZGVkc2lnLm1vZHVsZTogaW4gZnVu
Y3Rpb24gYGNyZWF0ZV9kYnNfZnJvbV9wa3MnOgo+IC9ob21lL2dsYXViaXR6L2dydWIvZ3J1Yi1j
b3JlL2NvbW1hbmRzL2FwcGVuZGVkc2lnL2FwcGVuZGVkc2lnLmM6MTQwMDooLnRleHQrMHgyYzNj
KTogdW5kZWZpbmVkIHJlZmVyZW5jZSB0byBgZ3J1Yl9wa3NfZnJlZV9kYXRhJwo+IGNvbGxlY3Qy
OiBlcnJvcjogbGQgcmV0dXJuZWQgMSBleGl0IHN0YXR1cwo+IAo+IEJ1aWxkaW5nIHdpdGggLS13
aXRoLXBsYXRmb3JtPWllZWUxMjc1IHN1Y2NlZWRzLCBob3dldmVyLgo+IAo+IFBsZWFzZSBzZWUg
dGhlIGZ1bGwgYnVpbGQgbG9nIGluIFsxXS4KPiAKPiBJIHByZXZpb3VzbHkgYXR0cmlidXRlZCB0
aGlzIHRvIGJlIGEgYnVnIGluIHRoZSBEZWJpYW4gcGFja2FnZSBhcyBteSBmaXJzdCB0ZXN0IG9u
IHRoZQo+IHVwc3RyZWFtIGNvZGUgd2FzIGp1c3Qgd2l0aCAtLXdpdGgtcGxhdGZvcm09aWVlZTEy
NzUgYnV0IG5vdCB3aXRoIC0td2l0aC1wbGF0Zm9ybT1lbXUsCj4gc28gdGhhdCBJIGNvdWxkbid0
IHJlcHJvZHVjZSB0aGUgcHJvYmxlbSB3aXRoIHRoZSB1cHN0cmVhbSBnaXQgcmVwb3NpdG9yeSBj
b2RlIGZpcnN0IFsyXS4KPiAKPiBIb3dldmVyLCBpdCdzIGNvbmZpcm1lZCBub3cgdG8gYmUgYW4g
dXBzdHJlYW0gYnVnLgo+IAo+IENvdWxkIHlvdSBoYXZlIGEgbG9vayB3aGF0IGNvdWxkIGJlIHRo
ZSBwcm9ibGVtIHdpdGggZ3J1Yi1lbXUgb24gMzItYml0IFBvd2VyUEM/IEkgYXNzdW1lCj4gaXQn
cyBqdXN0IG1pc3NpbmcgYW4gb2JqZWN0IGZpbGUgaGVyZSBvbiB0aGUgbGlua2VyIGNvbW1hbmQg
bGluZSBvciB0d28gc3ltYm9scyB0aGF0IG5lZWQKPiB0byBiZSBleGNsdWRlZCBmb3IgZ3J1Yi1l
bXUuCj4gCj4gVGhhbmtzLAo+IEFkcmlhbgo+IAo+PiBbMV0gaHR0cHM6Ly9idWlsZGQuZGViaWFu
Lm9yZy9zdGF0dXMvZmV0Y2gucGhwP3BrZz1ncnViMiZhcmNoPXBvd2VycGMmdmVyPTIuMTQtMiZz
dGFtcD0xNzcwNzQxMjMxJnJhdz0wCj4+IFsyXSBodHRwczovL2xpc3RzLmdudS5vcmcvYXJjaGl2
ZS9odG1sL2dydWItZGV2ZWwvMjAyNi0wMi9tc2cwMDAwNC5odG1sCj4gCj4gLS0gCj4gLicnYC4g
IEpvaG4gUGF1bCBBZHJpYW4gR2xhdWJpdHoKPiA6IDonIDogIERlYmlhbiBEZXZlbG9wZXIKPiBg
LiBgJyAgIFBoeXNpY2lzdAo+ICBgLSAgICBHUEc6IDYyRkYgOEE3NSA4NEUwIDI5NTYgOTU0NiAg
MDAwNiA3NDI2IDNCMzcgRjVCNSBGOTEzCgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251
Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
