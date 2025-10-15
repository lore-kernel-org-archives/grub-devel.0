Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 69CBBCCD193
	for <grub-devel@archiver.kernel.org>; Wed, 15 Oct 2025 08:53:30 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v8xFQ-00022u-I4; Wed, 15 Oct 2025 04:52:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1v8xFJ-0001yX-6j
 for grub-devel@gnu.org; Wed, 15 Oct 2025 04:52:34 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1v8xFF-00048t-R1
 for grub-devel@gnu.org; Wed, 15 Oct 2025 04:52:32 -0400
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 59EKd2gh010164;
 Wed, 15 Oct 2025 08:52:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=BuCj2u
 YdnOC9VtgPYORYiG+AaxA4tZhcYMFX1Xy3fDo=; b=ehmxSUh+MCl5BoYXpBbNBb
 zYAHwA0Sn2O2k9so0rynO1zCJXzmIUyXz4Vay3Hd2L9n3doLmMUK7omW3T0grqDF
 6FNlulb/FRlyjTMin15DHwsKMlhYaOrUldQMuCIDYWNSz5ylaS4gQiRGJVEiBfLU
 slLnQmuLAYLGsvRZpUEi/gq8S2Wu76bg8OCe5/kDkkJ8qt8BEjPrWryM2bNS568b
 x8MJjOPU/2dHMIUFQB9QR8efkym9dRqykcOLFPF7MPsIktLZCiUF8F+SxU+MhFUb
 T/oy5mqQQ6VkwCQynU53Uap5jkPXhY/zbtHm1ODneNo4MtqWT42pwySM9Wx8RvLg
 ==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 49qewu3fuy-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 15 Oct 2025 08:52:22 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 59F75aMk016742;
 Wed, 15 Oct 2025 08:52:21 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 49r32jyaex-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 15 Oct 2025 08:52:21 +0000
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 59F8qJFT35193426
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 15 Oct 2025 08:52:19 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 92C4358056;
 Wed, 15 Oct 2025 08:52:19 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 327F05805A;
 Wed, 15 Oct 2025 08:52:19 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 15 Oct 2025 08:52:19 +0000 (GMT)
MIME-Version: 1.0
Date: Wed, 15 Oct 2025 14:22:18 +0530
From: Avnish Chouhan <avnish@linux.ibm.com>
To: =?UTF-8?Q?Michal_Such=C3=A1nek?= <msuchanek@suse.de>
Cc: grub-devel@gnu.org, daniel.kiper@oracle.com, brking@linux.ibm.com,
 meghanaprakash@in.ibm.com, mchang@suse.com
Subject: Re: [PATCH v3] Mandatory install device check for PowerPC
In-Reply-To: <aOzPfbCx3gcbtemj@kitsune.suse.cz>
References: <20251013093959.25163-1-avnish@linux.ibm.com>
 <aOzPfbCx3gcbtemj@kitsune.suse.cz>
Message-ID: <fb5fa3f6fbbbe785546049d3dae37e47@linux.ibm.com>
X-Sender: avnish@linux.ibm.com
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: 8lNKf6KasrFYRuVAPGHlYlFnTeco-kvR
X-Authority-Analysis: v=2.4 cv=Kr1AGGWN c=1 sm=1 tr=0 ts=68ef60c6 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=x6icFKpwvdMA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=VnNF1IyMAAAA:8 a=4M425q1vPfUbRCw9uf0A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=HhbK4dLum7pmb74im6QT:22
X-Proofpoint-ORIG-GUID: 8lNKf6KasrFYRuVAPGHlYlFnTeco-kvR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMDExMDAxNCBTYWx0ZWRfX8hYLuQP/RJnf
 Y+PmfyXrExtNiLZ3DDrrvfL4uZba4lwHDCNUuIzogXefnJy9bwzESqbox1LTjEePRaIHDV+lbrU
 O7DRSaehHPGXlYsHtfFgtEssS1TsPmBELROgUQ0KkMx8TB6T6+FWVYZ/d2Oaoc019DVijAfJD1H
 xd/nVCKo2mBOtDPwd7FliaxcEQczv87bDBPGCbcsN/fg5WjoFPfvO5u1HeRYzqcjFCbhL545E1j
 nXZC+qSc1imIVxMHqfmjKPiivfKNlb5xDOOqlF5TTE6ipXW5LUTDMdn7TPa/UCu+vuSiRp4VAIx
 tczL+wciRTyqdNabg8x/PEpUfXHq6GY0we/IHEo+8g9E1jl/7gJKspwSh5aPxxFabWBJ+5Lm+3K
 Fc/nhixPCaWZ8G1RKPawlMr7IPkNmg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-15_04,2025-10-13_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 priorityscore=1501 lowpriorityscore=0 bulkscore=0 adultscore=0
 phishscore=0 suspectscore=0 malwarescore=0 clxscore=1011 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2510020000 definitions=main-2510110014
Received-SPF: pass client-ip=148.163.156.1; envelope-from=avnish@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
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

T24gMjAyNS0xMC0xMyAxNTozNywgTWljaGFsIFN1Y2jDoW5layB3cm90ZToKPiBPbiBNb24sIE9j
dCAxMywgMjAyNSBhdCAwMzowOTo1OVBNICswNTMwLCBBdm5pc2ggQ2hvdWhhbiB3cm90ZToKPj4g
VGhpcyBwYXRjaCBhZGRzIGEgY2hlY2sgb24gaW5zdGFsbF9kZXZpY2Ugd2hpbGUgaW5zdGFsbGlu
ZyBncnViIGZvciAKPj4gUG93ZXJQQy4KPj4gSWYgaW5zdGFsbF9kZXZpY2UgaXMgbm90IG1lbnRp
b25lZCBpbiBncnViMi1pbnN0YWxsIGFuZCBtYWNoaW5lIGlzIAo+PiBkZXRlY3RlZAo+PiBhcyBQ
b3dlclBDLCB0aGUgZXJyb3Igd2lsbCBiZSB0aHJvd24gYW5kIGl0IHdpbGwgdGVybWluYXRlcyB0
aGUgCj4+IGdydWIyLWluc3RhbGwKPj4gb3BlcmF0aW9uLiBSdW5uaW5nIGdydWIyLWluc3RhbGwg
b24gUG93ZXJQQyB3aXRob3V0IHRoZSBpbnN0YWxsX2RldmljZSAKPj4gbWF5Cj4+IHJlc3VsdCBp
biBib290bGlzdCBjb3JydXB0aW9uLiBXaGVuIG5vIGluc3RhbGwgZGV2aWNlIGlzIHNwZWNpZmll
ZCwgaXQgCj4+IGF0dGVtcHRzCj4+IHRvIGxvYWQgaW1hZ2VzIGZyb20gdGhlIGZpbGVzeXN0ZW0s
IHdoaWNoIGxlYWRzIHRvIG52cmFtIGJvb3RsaXN0IAo+PiBjb3JydXB0aW9uLgo+PiBUaGUgaWRl
YSBpcyB0byBmYWlsIHRoZSBvcGVyYXRpb24gYW5kIGF2b2lkIGNyZWF0aW5nIHRoZSBpbnZhbGlk
IGJvb3QgCj4+IGVudHJ5Lgo+IAoKSGkgTWljaGFsLApIb3BlIHlvdSdyZSBkb2luZyB3b25kZXJm
dWwhClRoYW5rIHlvdSBzbyBtdWNoIGZvciB5b3VyIHJlc3BvbnNlIQoKU3VyZWx5IHRoZSBjaGFu
Z2VzIGNhbiBiZSBkb25lIHRoZSB3YXkgeW91IG1lbnRpb25lZC4gQnV0IGluIG15IGhvbmVzdCAK
b3Bpbmlvbiwga2VlcGluZyB0aGlzIGNoZWNrIGluICJlbHNlIiBtYWtlIHRoZSBjb2RlIGxvb2tz
IGxvdCBtb3JlIAp1bmRlcnN0YW5kYWJsZSAoaWYgd2Ugc2VlIHRoZSBjb21wbGV0ZSBpZiBlbHNl
IGNvbmRpdGlvbikuIEtlZXBpbmcgdGhpcyAKaW4gYXMgYWRkZWQgICJlbHNlIiBwYXJ0IGNsZWFy
bHkgc3RhdHMgdGhhdCB0aGlzIGNoZWNrIGlzIG9ubHkgc3BlY2lmaWMgCnRvIFBvd2VyUEMuIEFu
ZCBpdCBoYXMgbm8gaW1wYWN0IG9uIFBvd2VyTWFjLgpUaGFuayB5b3UhCgpSZWdhcmRzLApBdm5p
c2ggQ2hvdWhhbgoKPiBIZWxsbywKPiAKPiB0aGVyZSBpcyB0aGUgcGFydAo+IGlmIChpbnN0YWxs
X2RldmljZSkKPiAgIGlzX3ByZXAgPSAxOwo+IAo+IFRoZSBjaGVjayBhZGRlZCBieSB0aGlzIHBh
dGNoIG5vdyBhc3N1bWVzIFBSZVAuCj4gCj4gRm9yIGNvbnNpc3RlbmN5IHRoaXMgc2hvdWxkIGJl
IHNldCB1bmNvbmRpdGlvbmFsbHkgbm93Lgo+IAo+IAo+PiBTaWduZWQtb2ZmLWJ5OiBBdm5pc2gg
Q2hvdWhhbiA8YXZuaXNoQGxpbnV4LmlibS5jb20+Cj4+IC0tLQo+PiAgdXRpbC9ncnViLWluc3Rh
bGwuYyB8IDEzICsrKysrKysrKysrKysKPj4gIDEgZmlsZSBjaGFuZ2VkLCAxMyBpbnNlcnRpb25z
KCspCj4+IAo+PiBkaWZmIC0tZ2l0IGEvdXRpbC9ncnViLWluc3RhbGwuYyBiL3V0aWwvZ3J1Yi1p
bnN0YWxsLmMKPj4gaW5kZXggMDYwMjQ2NS4uZjczODliMyAxMDA2NDQKPj4gLS0tIGEvdXRpbC9n
cnViLWluc3RhbGwuYwo+PiArKysgYi91dGlsL2dydWItaW5zdGFsbC5jCj4+IEBAIC0xMjg5LDYg
KzEyODksMTkgQEAgbWFpbiAoaW50IGFyZ2MsIGNoYXIgKmFyZ3ZbXSkKPj4gIAkgICAgICBpc19w
cmVwID0gMDsKPj4gIAkgICAgfQo+PiAgCX0KPj4gKyNpZiBkZWZpbmVkKF9fcG93ZXJwY19fKQo+
PiArICAgICBlbHNlCj4+ICsgICAgICAgewo+PiArICAgICAgICAgLyoKPj4gKwkgICAqIEFzIHRo
ZSBtYWNoaW5lIGhhcyBiZWVuIGRldGVjdGVkIGFzIFBvd2VyUEMgYW5kIG5vdCB0aGUgCj4+IFBv
d2VyTWFjLiBXZSBuZWVkIHRvIGNoZWNrCj4+ICsJICAgKiB3aGV0aGVyIHRoZSBpbnN0YWxsX2Rl
dmljZSBoYXMgYmVlbiBtZW50aW9uZWQgd2hpbGUgaW5zdGFsbGluZy4gCj4+IElmIG5vIGRldmlj
ZSBoYXMgYmVlbgo+PiArCSAgICogbWVudGlvbmVkLCB3ZSBuZWVkIHRvIGV4aXQgYW5kIG1hcmsg
aXQgYXMgYW4gZXJyb3IgYXMgdGhlIAo+PiBpbnN0YWxsX2RldmljZSBpcyByZXF1aXJlZCBmb3IK
Pj4gKwkgICAqIFBvd2VyUEMgaW5zdGFsbGF0aW9uLiBBbiBpbnN0YWxsYXRpb24gd2l0aCBubyBk
ZXZpY2UgbWVudGlvbmVkIAo+PiBtYXkgbGVhZCB0byBjb3JydXB0aW9ucy4KPj4gKwkgICAqLwo+
PiArICAgICAgICAgIGlmICghaW5zdGFsbF9kZXZpY2UpCj4gVGhlbiBpbnN0ZWFkIG9mIG5lc3Rp
bmcgaW5zaWRlIGVsc2UgeW91IGNvdWxkIGNoYW5nZSB0aGUgY29uZGl0aW9uIHRvCj4gCj4gaWYg
KGlzX3ByZXAgJiYgIWluc3RhbGxfZGV2aWNlKQo+IAo+IFRoYXQgY2xhcmlmaWVzIHdoYXQgaXQg
aXMgY2hlY2tpbmcgZm9yLCBhbmQgd2lsbCBjb3ZlciB0aGUgY2FzZXMgd2hlbgo+IHRoZXJlIGlz
IGEgcGFydGl0aW9uIHRoYXQgaXMgY2hlY2tlZCBmb3IgbWFjcHBjIGNvbnRlbnQgYnV0IG5vbmUg
aXMKPiBmb3VuZC4KPiAKPiBUaGFua3MKPiAKPiBNaWNoYWwKPj4gKyAgICAgICAgICAgIGdydWJf
dXRpbF9lcnJvciAoIiVzIiwgXygiaW5zdGFsbCBkZXZpY2UgaXNuJ3Qgc3BlY2lmaWVkIAo+PiBy
ZXF1aXJlZCBmb3IgUG93ZXJQQyIpKTsKPiAKPiBJIHRoaW5rIHRoaXMgY2FuIGJlIHdvcmRlZCBi
ZXR0ZXIuCj4gCj4gU29tZXRoaW5nIGxpa2UgIk5vIGluc3RhbGwgZGV2aWNlIHNwZWNpZmllZCBh
bmQgbm8gUG93ZXJQQyBNYWMgCj4gcGFydGl0aW9uIGZvdW5kLiIKPiAKPiBUaGFua3MKPiAKPiBN
aWNoYWwKPiAKPj4gKyAgICAgICB9Cj4+ICsjZW5kaWYgLyogX19wb3dlcnBjX18gKi8KPj4gICAg
ICB9Cj4+IAo+PiAgICBzaXplX3QgbmRldiA9IDA7Cj4+IC0tCj4+IDIuNDcuMwo+PiAKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
