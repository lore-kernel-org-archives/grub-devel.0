Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D7A0CCA0FED
	for <grub-devel@archiver.kernel.org>; Wed, 27 Aug 2025 16:27:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1urIzv-0008Qo-0H; Wed, 27 Aug 2025 12:27:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1urIzq-0008PX-Ln
 for grub-devel@gnu.org; Wed, 27 Aug 2025 12:27:38 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1urIzn-0002lj-KM
 for grub-devel@gnu.org; Wed, 27 Aug 2025 12:27:38 -0400
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 57R7VqXK028164;
 Wed, 27 Aug 2025 16:27:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=JRGQ5W
 csCIq3r9sQlvKFQ+noxgRksSxhn2o9pE+8Cp8=; b=gS7VaXedo9m3x02fOve8kD
 1thWSLlyO1eqqcTwov7hSyoAg6eC39pcsOv95y/NVz5PjI0vNFjnxHcKvwrG981r
 cKdTJ4iMm4QOn56jdaVL+lsyEbrlLVgqz/neqMJC+M/THXP+pvssLuVxLczeFHgB
 erPmu6m7z1oQqZYqEuAn8hMgFRiB5pfI85/wp5AquflCt2oPVlcPbT1w/Fdrqa70
 HWSWKNVuPOxnsPN6qAHoJsFKXQiVIfoTnQ7eaj+660qii8NTKvtyXO13hy8TUsdC
 Lg8WY0t3RIMoOD6DZC2lGOaSivFrNJib+buqwc24kiYbiuw9f6QpBlS7MU5yxI+w
 ==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 48q42j51y4-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 27 Aug 2025 16:27:29 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 57RG7mrX002543;
 Wed, 27 Aug 2025 16:27:28 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 48qryprsut-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 27 Aug 2025 16:27:28 +0000
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 57RGRO6F48759132
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 27 Aug 2025 16:27:24 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 7506420049;
 Wed, 27 Aug 2025 16:27:24 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 10C2820040;
 Wed, 27 Aug 2025 16:27:22 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.124.215.75])
 by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Wed, 27 Aug 2025 16:27:21 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3826.700.81\))
Subject: Re: [PATCH v9 10/21] appended signatures: Support verifying appended
 signatures
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <20250827151356.fnxiby74yyq6pner@tomti.i.net-space.pl>
Date: Wed, 27 Aug 2025 21:57:10 +0530
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, msuchanek@suse.com, mlewando@redhat.com,
 stefanb@linux.ibm.com, avnish@linux.ibm.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com, sridharm@linux.ibm.com
Message-Id: <49060D81-96A6-4A47-B45B-F90FC50D8525@linux.ibm.com>
References: <20250825110843.82675-1-sudhakar@linux.ibm.com>
 <20250825110843.82675-11-sudhakar@linux.ibm.com>
 <20250827151356.fnxiby74yyq6pner@tomti.i.net-space.pl>
To: Daniel Kiper <dkiper@net-space.pl>
X-Mailer: Apple Mail (2.3826.700.81)
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwODIzMDAxMCBTYWx0ZWRfXzxnkMxmIEpSZ
 xwQkVOx0/UzY068y0KWk0s5dOiFRhSC0UumWZUVkmN4qnNRduzxAXFsAr+/UmKq5X3kNBm20oyS
 OMn58CQMX4MUv+p+33rHm+kqBBTH5fntMDG+uq1TSfzuDYm+JSrl4RRk8aEo4cbJmjoGig/UDiE
 2KW3+PWlvZba9bf0Kpkk4BVyFSz+tI7isxPcREgl8BfMiY0yPSdy9ckdIxAbWpKtqnZYc8gQGQZ
 QXRxGMAuoVb7fxcG0VupGr5EkI4z4koinntS6oCR5rjXUCRggnxJzXtwlnH4rK59amI2NkzGRmJ
 PXw+5GXmtYrl0hoz0p8moNb0JJcMTJvBNV+dj232YBOX381XyxFWQ+Y1pxFgbbUM40W1Vn7o6Xu
 2e8zX6DH
X-Proofpoint-ORIG-GUID: 2VO4YZdFid3Mioi1Biy1x6tojrQgfpZl
X-Proofpoint-GUID: 2VO4YZdFid3Mioi1Biy1x6tojrQgfpZl
X-Authority-Analysis: v=2.4 cv=evffzppX c=1 sm=1 tr=0 ts=68af31f1 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=2OwXVqhp2XgA:10 a=mDV3o1hIAAAA:8 a=JuTF4qcAAAAA:8
 a=VnNF1IyMAAAA:8 a=yPCof4ZbAAAA:8 a=tS9LNFF7RNLZGseSkiUA:9 a=QEXdDO2ut3YA:10
 a=WlT8qwTXB_Kj6um4hl3b:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-08-27_04,2025-08-26_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 malwarescore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2507300000 definitions=main-2508230010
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

VGhhbmsgeW91IERhbmllbCBmb3IgdGhlIHJldmlldy4KCj4gT24gMjcgQXVnIDIwMjUsIGF0IDg6
NDPigK9QTSwgRGFuaWVsIEtpcGVyIDxka2lwZXJAbmV0LXNwYWNlLnBsPiB3cm90ZToKPiAKPiBP
biBNb24sIEF1ZyAyNSwgMjAyNSBhdCAwNDozODozMlBNICswNTMwLCBTdWRoYWthciBLdXBwdXNh
bXkgd3JvdGU6Cj4+IEJ1aWxkaW5nIG9uIHRoZSBwYXJzZXJzIGFuZCB0aGUgYWJpbGl0eSB0byBl
bWJlZCBYLjUwOSBjZXJ0aWZpY2F0ZXMsIGFzCj4+IHdlbGwgYXMgdGhlIGV4aXN0aW5nIGdjcnlw
dCBmdW5jdGlvbmFsaXR5LCBhZGQgYSBtb2R1bGUgZm9yIHZlcmlmeWluZwo+PiBhcHBlbmRlZCBz
aWduYXR1cmVzLgo+PiAKPj4gVGhpcyBpbmNsdWRlcyBhIHNpZ25hdHVyZSB2ZXJpZmllciB0aGF0
IHJlcXVpcmVzIHRoYXQgdGhlIExpbnV4IGtlcm5lbCBhbmQKPj4gR1JVQiBtb2R1bGVzIGhhdmUg
YXBwZW5kZWQgc2lnbmF0dXJlcyBmb3IgdmVyaWZpY2F0aW9uLgo+PiAKPj4gU2lnbmF0dXJlIHZl
cmlmaWNhdGlvbiBtdXN0IGJlIGVuYWJsZWQgYnkgc2V0dGluZyBjaGVja19hcHBlbmRlZF9zaWdu
YXR1cmVzLgo+PiBJZiBzZWN1cmUgYm9vdCBpcyBlbmFibGVkIHdpdGggZW5mb3JjZWQgbW9kZSB3
aGVuIHRoZSBhcHBlbmRlZHNpZwo+PiBtb2R1bGUgaXMgbG9hZGVkLCBzaWduYXR1cmUgdmVyaWZp
Y2F0aW9uIHdpbGwgYmUgZW5hYmxlZCwgYW5kIHRydXN0ZWQKPj4ga2V5cyB3aWxsIGJlIGV4dHJh
Y3RlZCBmcm9tIHRoZSBHUlVCIEVMRiBOb3RlIGFuZCBzdG9yZWQgaW4gdGhlIGRiIGFuZAo+PiBs
b2NrZWQgYXV0b21hdGljYWxseS4KPj4gCj4+IFNpZ25lZC1vZmYtYnk6IERhbmllbCBBeHRlbnMg
PGRqYUBheHRlbnMubmV0Pgo+PiBTaWduZWQtb2ZmLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1
ZGhha2FyQGxpbnV4LmlibS5jb20+Cj4gCj4gRXhjZXB0IHR3byBuaXRzIGJlbG93IFJldmlld2Vk
LWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPi4uLgo+IAo+IFsuLi5d
Cj4gCj4+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvY29tbWFuZHMvYXBwZW5kZWRzaWcvYXBwZW5k
ZWRzaWcuYyBiL2dydWItY29yZS9jb21tYW5kcy9hcHBlbmRlZHNpZy9hcHBlbmRlZHNpZy5jCj4+
IG5ldyBmaWxlIG1vZGUgMTAwNjQ0Cj4+IGluZGV4IDAwMDAwMDAwMC4uNWViN2I3NjhhCj4+IC0t
LSAvZGV2L251bGwKPj4gKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVuZGVkc2lnL2FwcGVu
ZGVkc2lnLmMKPj4gQEAgLTAsMCArMSw1OTcgQEAKPj4gKy8qCj4+ICsgKiAgR1JVQiAgLS0gIEdS
YW5kIFVuaWZpZWQgQm9vdGxvYWRlcgo+PiArICogIENvcHlyaWdodCAoQykgMjAyMCwgMjAyMSwg
MjAyMiBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KPj4gKyAqICBDb3B5cmlnaHQgKEMp
IDIwMjAsIDIwMjEsIDIwMjIsIDIwMjUgSUJNIENvcnBvcmF0aW9uCj4+ICsgKgo+PiArICogIEdS
VUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlm
eQo+PiArICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExp
Y2Vuc2UgYXMgcHVibGlzaGVkIGJ5Cj4+ICsgKiAgdGhlIEZyZWUgU29mdHdhcmUgRm91bmRhdGlv
biwgZWl0aGVyIHZlcnNpb24gMyBvZiB0aGUgTGljZW5zZSwgb3IKPj4gKyAqICAoYXQgeW91ciBv
cHRpb24pIGFueSBsYXRlciB2ZXJzaW9uLgo+PiArICoKPj4gKyAqICBHUlVCIGlzIGRpc3RyaWJ1
dGVkIGluIHRoZSBob3BlIHRoYXQgaXQgd2lsbCBiZSB1c2VmdWwsCj4+ICsgKiAgYnV0IFdJVEhP
VVQgQU5ZIFdBUlJBTlRZOyB3aXRob3V0IGV2ZW4gdGhlIGltcGxpZWQgd2FycmFudHkgb2YKPj4g
KyAqICBNRVJDSEFOVEFCSUxJVFkgb3IgRklUTkVTUyBGT1IgQSBQQVJUSUNVTEFSIFBVUlBPU0Uu
ICBTZWUgdGhlCj4+ICsgKiAgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgZm9yIG1vcmUgZGV0
YWlscy4KPj4gKyAqCj4+ICsgKiAgWW91IHNob3VsZCBoYXZlIHJlY2VpdmVkIGEgY29weSBvZiB0
aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UKPj4gKyAqICBhbG9uZyB3aXRoIEdSVUIuICBJ
ZiBub3QsIHNlZSA8aHR0cDovL3d3dy5nbnUub3JnL2xpY2Vuc2VzLz4uCj4+ICsgKi8KPj4gKwo+
PiArI2luY2x1ZGUgPGdydWIvdHlwZXMuaD4KPj4gKyNpbmNsdWRlIDxncnViL21pc2MuaD4KPj4g
KyNpbmNsdWRlIDxncnViL21tLmg+Cj4+ICsjaW5jbHVkZSA8Z3J1Yi9lcnIuaD4KPj4gKyNpbmNs
dWRlIDxncnViL2RsLmg+Cj4+ICsjaW5jbHVkZSA8Z3J1Yi9maWxlLmg+Cj4+ICsjaW5jbHVkZSA8
Z3J1Yi9jb21tYW5kLmg+Cj4+ICsjaW5jbHVkZSA8Z3J1Yi9jcnlwdG8uaD4KPj4gKyNpbmNsdWRl
IDxncnViL2kxOG4uaD4KPj4gKyNpbmNsdWRlIDxncnViL2djcnlwdC9nY3J5cHQuaD4KPj4gKyNp
bmNsdWRlIDxncnViL2tlcm5lbC5oPgo+PiArI2luY2x1ZGUgPGdydWIvZXh0Y21kLmg+Cj4+ICsj
aW5jbHVkZSA8Z3J1Yi92ZXJpZnkuaD4KPj4gKyNpbmNsdWRlIDxsaWJ0YXNuMS5oPgo+PiArI2lu
Y2x1ZGUgPGdydWIvZW52Lmg+Cj4+ICsjaW5jbHVkZSA8Z3J1Yi9sb2NrZG93bi5oPgo+PiArCj4+
ICsjaW5jbHVkZSAiYXBwZW5kZWRzaWcuaCIKPj4gKwo+PiArR1JVQl9NT0RfTElDRU5TRSAoIkdQ
THYzKyIpOwo+PiArCj4+ICsvKiBNYXggc2l6ZSBvZiBoYXNoIGRhdGEuICovCj4+ICsjZGVmaW5l
IE1BWF9IQVNIX1NJWkUgICAgICA2NAo+PiArCj4+ICsvKiBQdWJsaWMga2V5IHR5cGUuICovCj4+
ICsjZGVmaW5lIFBLRVlfSURfUEtDUzcgICAgICAyCj4+ICsKPj4gKy8qIEFwcGVuZGVkIHNpZ25h
dHVyZSBtYWdpYyBzdHJpbmcgYW5kIHNpemUuICovCj4+ICsjZGVmaW5lIFNJR19NQUdJQyAgICAg
ICAgICAifk1vZHVsZSBzaWduYXR1cmUgYXBwZW5kZWR+XG4iCj4+ICsjZGVmaW5lIFNJR19NQUdJ
Q19TSVpFICAgICAoKHNpemVvZihTSUdfTUFHSUMpIC0gMSkpCj4+ICsKPj4gKy8qCj4+ICsgKiBU
aGlzIHN0cnVjdHVyZSBpcyBleHRyYWN0ZWQgZnJvbSBzY3JpcHRzL3NpZ24tZmlsZS5jIGluIHRo
ZSBsaW51eCBrZXJuZWwKPj4gKyAqIHNvdXJjZS4gSXQgd2FzIGxpY2Vuc2VkIGFzIExHUEx2Mi4x
Kywgd2hpY2ggaXMgR1BMdjMrIGNvbXBhdGlibGUuCj4+ICsgKi8KPj4gK3N0cnVjdCBtb2R1bGVf
c2lnbmF0dXJlCj4+ICt7Cj4+ICsgIGdydWJfdWludDhfdCBhbGdvOyAgICAgICAvKiBQdWJsaWMt
a2V5IGNyeXB0byBhbGdvcml0aG0gWzBdLiAqLwo+PiArICBncnViX3VpbnQ4X3QgaGFzaDsgICAg
ICAgLyogRGlnZXN0IGFsZ29yaXRobSBbMF0uICovCj4+ICsgIGdydWJfdWludDhfdCBpZF90eXBl
OyAgICAvKiBLZXkgaWRlbnRpZmllciB0eXBlIFtHUlVCX1BLRVlfSURfUEtDUzddLiAqLwo+PiAr
ICBncnViX3VpbnQ4X3Qgc2lnbmVyX2xlbjsgLyogTGVuZ3RoIG9mIHNpZ25lcidzIG5hbWUgWzBd
LiAqLwo+PiArICBncnViX3VpbnQ4X3Qga2V5X2lkX2xlbjsgLyogTGVuZ3RoIG9mIGtleSBpZGVu
dGlmaWVyIFswXS4gKi8KPj4gKyAgZ3J1Yl91aW50OF90IF9fcGFkWzNdOwo+PiArICBncnViX3Vp
bnQzMl90IHNpZ19sZW47ICAgLyogTGVuZ3RoIG9mIHNpZ25hdHVyZSBkYXRhLiAqLwo+PiArfSBH
UlVCX1BBQ0tFRDsKPj4gKwo+PiArI2RlZmluZSBTSUdfTUVUQURBVEFfU0laRSAgKHNpemVvZiAo
c3RydWN0IG1vZHVsZV9zaWduYXR1cmUpKQo+PiArI2RlZmluZSBBUFBFTkRFRF9TSUdfU0laRShw
a2NzN19kYXRhX3NpemUpIFwKPj4gKyAgICAgICAgICAgICAgICAgICAgICAgICAgIChwa2NzN19k
YXRhX3NpemUgKyBTSUdfTUFHSUNfU0laRSArIFNJR19NRVRBREFUQV9TSVpFKQo+PiArCj4+ICsv
KiBUaGlzIHJlcHJlc2VudHMgYW4gZW50aXJlLCBwYXJzZWQsIGFwcGVuZGVkIHNpZ25hdHVyZS4g
Ki8KPj4gK3N0cnVjdCBncnViX2FwcGVuZGVkX3NpZ25hdHVyZQo+PiArewo+PiArICBncnViX3Np
emVfdCBzaWduYXR1cmVfbGVuOyAgICAgICAgICAgIC8qIExlbmd0aCBvZiBQS0NTIzcgZGF0YSAr
IG1ldGFkYXRhICsgbWFnaWMuICovCj4+ICsgIHN0cnVjdCBtb2R1bGVfc2lnbmF0dXJlIHNpZ19t
ZXRhZGF0YTsgLyogTW9kdWxlIHNpZ25hdHVyZSBtZXRhZGF0YS4gKi8KPj4gKyAgc3RydWN0IHBr
Y3M3X3NpZ25lZERhdGEgcGtjczc7ICAgICAgICAvKiBQYXJzZWQgUEtDUyM3IGRhdGEuICovCj4+
ICt9Owo+PiArCj4+ICsvKiBUaGlzIHJlcHJlc2VudHMgYSB0cnVzdGVkIGNlcnRpZmljYXRlcy4g
Ki8KPj4gK3N0cnVjdCBncnViX2RhdGFiYXNlCj4+ICt7Cj4+ICsgIHN0cnVjdCB4NTA5X2NlcnRp
ZmljYXRlICpjZXJ0czsgLyogQ2VydGlmaWNhdGVzLiAqLwo+PiArICBncnViX3VpbnQzMl90IGNl
cnRfZW50cmllczsgICAgIC8qIE51bWJlciBvZiBjZXJ0aWZpY2F0ZXMuICovCj4+ICt9Owo+PiAr
Cj4+ICsvKiBUaGUgZGIgbGlzdCBpcyB1c2VkIHRvIHZhbGlkYXRlIGFwcGVuZGVkIHNpZ25hdHVy
ZXMuICovCj4+ICtzdHJ1Y3QgZ3J1Yl9kYXRhYmFzZSBkYiA9IHsuY2VydHMgPSBOVUxMLCAuY2Vy
dF9lbnRyaWVzID0gMH07Cj4+ICsKPj4gKy8qCj4+ICsgKiBTaWduYXR1cmUgdmVyaWZpY2F0aW9u
IGZsYWcgKGNoZWNrX3NpZ3MpLgo+PiArICogY2hlY2tfc2lnczogZmFsc2UKPj4gKyAqICAtIE5v
IHNpZ25hdHVyZSB2ZXJpZmljYXRpb24uIFRoaXMgaXMgdGhlIGRlZmF1bHQuCj4+ICsgKiBjaGVj
a19zaWdzOiB0cnVlCj4+ICsgKiAgLSBFbmZvcmNlIHNpZ25hdHVyZSB2ZXJpZmljYXRpb24sIGFu
ZCBpZiBzaWduYXR1cmUgdmVyaWZpY2F0aW9uIGZhaWxzLAo+PiArICogICAgcG9zdCB0aGUgZXJy
b3JzIGFuZCBzdG9wIHRoZSBib290Lgo+PiArICovCj4+ICtzdGF0aWMgYm9vbCBjaGVja19zaWdz
ID0gZmFsc2U7Cj4+ICsKPj4gK3N0YXRpYyBncnViX3NzaXplX3QKPj4gK3BzZXVkb19yZWFkIChz
dHJ1Y3QgZ3J1Yl9maWxlICpmaWxlLCBjaGFyICpidWYsIGdydWJfc2l6ZV90IGxlbikKPj4gK3sK
Pj4gKyAgZ3J1Yl9tZW1jcHkgKGJ1ZiwgKGdydWJfdWludDhfdCAqKSBmaWxlLT5kYXRhICsgZmls
ZS0+b2Zmc2V0LCBsZW4pOwo+PiArICByZXR1cm4gbGVuOwo+PiArfQo+PiArCj4+ICsvKiBGaWxl
c3lzdGVtIGRlc2NyaXB0b3IuICovCj4+ICtzdGF0aWMgc3RydWN0IGdydWJfZnMgcHNldWRvX2Zz
ID0gewo+PiArICAubmFtZSA9ICJwc2V1ZG8iLAo+PiArICAuZnNfcmVhZCA9IHBzZXVkb19yZWFk
Cj4+ICt9Owo+PiArCj4+ICtzdGF0aWMgdm9pZAo+PiArYWRkX2NlcnRfZmluZ2VycHJpbnQgKGNv
bnN0IGdydWJfdWludDhfdCAqZGF0YSwgY29uc3QgZ3J1Yl9zaXplX3QgZGF0YV9zaXplLAo+PiAr
ICAgICAgICAgICAgICAgICAgICAgIHN0cnVjdCB4NTA5X2NlcnRpZmljYXRlICpjb25zdCBjZXJ0
KQo+PiArewo+PiArICBnY3J5X21kX3NwZWNfdCAqaGFzaF9mdW5jID0gTlVMTDsKPj4gKwo+PiAr
ICAvKiBBZGQgU0hBMjU2IGhhc2ggb2YgY2VydGlmaWNhdGUuICovCj4+ICsgIGhhc2hfZnVuYyA9
ICZfZ2NyeV9kaWdlc3Rfc3BlY19zaGEyNTY7Cj4+ICsgIGdydWJfbWVtc2V0ICgmY2VydC0+Zmlu
Z2VycHJpbnRbMF0sIDAsIE1BWF9IQVNIX1NJWkUpOwo+PiArICBncnViX2NyeXB0b19oYXNoICho
YXNoX2Z1bmMsICZjZXJ0LT5maW5nZXJwcmludFswXSwgZGF0YSwgZGF0YV9zaXplKTsKPiAKPiBn
cnViX2NyeXB0b19oYXNoICgoZ2NyeV9tZF9zcGVjX3QgKikgJl9nY3J5X2RpZ2VzdF9zcGVjX3No
YTI1NiwgLi4uCj4gCj4gQW5kIHlvdSBjYW4gZHJvcCBoYXNoX2Z1bmMgdmFpYWJsZSB0aGVu4oCm
ClN1cmUsIHdpbGwgZG8gaXQuCj4gCj4+ICt9Cj4gCj4gWy4uLl0KPiAKPj4gK3N0YXRpYyBjaGFy
ICoKPj4gK2dydWJfZW52X3dyaXRlX3NlYyAoc3RydWN0IGdydWJfZW52X3ZhciAqdmFyIF9fYXR0
cmlidXRlX18gKCh1bnVzZWQpKSwgY29uc3QgY2hhciAqdmFsKQo+PiArewo+PiArICBjaGFyICpy
ZXQ7Cj4+ICsKPj4gKyAgLyoKPj4gKyAgICogRG8gbm90IGFsbG93IHRoZSB2YWx1ZSB0byBiZSBj
aGFuZ2VkIElmIHNpZ25hdHVyZSB2ZXJpZmljYXRpb24gaXMKPiAKPiBzL0lmL2lmLwpTdXJlLCB3
aWxsIGNoYW5nZSBpdC4KClRoYW5rcywKU3VkaGFrYXIKPiAKPj4gKyAgICogKGNoZWNrX3NpZ3Mg
aXMgc2V0IHRvIGVuZm9yY2UpIGVuYWJsZWQgYW5kIEdSVUIgaXMgbG9ja2VkIGRvd24uCj4+ICsg
ICAqLwo+PiArICBpZiAoY2hlY2tfc2lncyA9PSB0cnVlICYmIGdydWJfaXNfbG9ja2Rvd24gKCkg
PT0gR1JVQl9MT0NLRE9XTl9FTkFCTEVEKQo+PiArICAgIHsKPj4gKyAgICAgIHJldCA9IGdydWJf
c3RyZHVwICgiZW5mb3JjZSIpOwo+PiArICAgICAgaWYgKHJldCA9PSBOVUxMKQo+PiArICAgICAg
ICBncnViX2Vycm9yIChHUlVCX0VSUl9PVVRfT0ZfTUVNT1JZLCAiY291bGQgbm90IGR1cGxpY2F0
ZSBhIHN0cmluZyBlbmZvcmNlIik7Cj4+ICsKPj4gKyAgICAgIHJldHVybiByZXQ7Cj4+ICsgICAg
fQo+PiArCj4+ICsgIGlmICgoKnZhbCA9PSAnMScpIHx8ICgqdmFsID09ICdlJykpCj4+ICsgICAg
Y2hlY2tfc2lncyA9IHRydWU7Cj4+ICsgIGVsc2UgaWYgKCgqdmFsID09ICcwJykgfHwgKCp2YWwg
PT0gJ24nKSkKPj4gKyAgICBjaGVja19zaWdzID0gZmFsc2U7Cj4+ICsKPj4gKyAgcmV0ID0gZ3J1
Yl9zdHJkdXAgKGdydWJfZW52X3JlYWRfc2VjIChOVUxMLCBOVUxMKSk7Cj4+ICsgIGlmIChyZXQg
PT0gTlVMTCkKPj4gKyAgICBncnViX2Vycm9yIChHUlVCX0VSUl9PVVRfT0ZfTUVNT1JZLCAiY291
bGQgbm90IGR1cGxpY2F0ZSBhIHN0cmluZyAlcyIsCj4+ICsgICAgICAgICAgICAgICAgZ3J1Yl9l
bnZfcmVhZF9zZWMgKE5VTEwsIE5VTEwpKTsKPj4gKwo+PiArICByZXR1cm4gcmV0Owo+PiArfQo+
IAo+IERhbmllbAoKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
