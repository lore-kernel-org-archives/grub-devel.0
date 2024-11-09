Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 415CBD5C0C7
	for <grub-devel@archiver.kernel.org>; Sat,  9 Nov 2024 05:50:43 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t9eMS-0003gb-Dz; Sat, 09 Nov 2024 00:50:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@imap.linux.ibm.com>)
 id 1t9eMQ-0003gR-9J
 for grub-devel@gnu.org; Sat, 09 Nov 2024 00:50:14 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@imap.linux.ibm.com>)
 id 1t9eMO-0005mC-GO
 for grub-devel@gnu.org; Sat, 09 Nov 2024 00:50:14 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 4A95g416028009;
 Sat, 9 Nov 2024 05:50:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=aWGZ9c
 aSrWkGFf091PuyG46ucS+WBpL9HS59/Ho3/1I=; b=fXF2t4otFYTZhq9yq7o+S5
 9LuxRuOYZPhnyud3mOYtWQMCqqvrabw35ieCejexcM0wG8+EGj5lZ29f6C8Hy/Rc
 DxhF4klpvnIjvlpsg1x+XhDFgUWtCPwVbmCJ46ILUHhp0e1jE9KZ5r2Vm1YJOdlc
 HuJlB1E03JruMRqX9l972u3Wq0pfidnDQfSN18apqLa1J4bG4JDHrd7SDljpyqtG
 477hBP772S47uKeS+yoLCWzz/Uk7jL1gDGh06WRb5gUlCXfTKezmPm5inZsHFQuJ
 LocBhn65dgq0s/SQWWJdqWmrQzaZ3L6obpF29NFthV3yvV85ZxemvQQq6zFKsVfA
 ==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 42t1sr00p1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Sat, 09 Nov 2024 05:50:10 +0000 (GMT)
Received: from m0353725.ppops.net (m0353725.ppops.net [127.0.0.1])
 by pps.reinject (8.18.0.8/8.18.0.8) with ESMTP id 4A95oAED010955;
 Sat, 9 Nov 2024 05:50:10 GMT
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 42t1sr00nx-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Sat, 09 Nov 2024 05:50:10 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 4A8K6MbD032065;
 Sat, 9 Nov 2024 05:50:10 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 42nydmujt3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Sat, 09 Nov 2024 05:50:09 +0000
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 4A95o9D053149980
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Sat, 9 Nov 2024 05:50:09 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 3756A58061;
 Sat,  9 Nov 2024 05:50:09 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id EE4FA58056;
 Sat,  9 Nov 2024 05:50:08 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Sat,  9 Nov 2024 05:50:08 +0000 (GMT)
Date: Sat, 09 Nov 2024 11:20:08 +0530
From: avnish <avnish@imap.linux.ibm.com>
To: grub-devel@gnu.org
Cc: grub-devel-request@gnu.org, phcoder@gmail.com, msuchanek@suse.com,
 mchang@suse.com
Subject: Re: [PATCH] Mandatory install device check for PowerPC
In-Reply-To: <mailman.4423.1731067669.1513.grub-devel@gnu.org>
References: <mailman.4423.1731067669.1513.grub-devel@gnu.org>
Message-ID: <513e1d4f2e2e30af17d0dc47792dbec4@imap.linux.ibm.com>
X-Sender: avnish@imap.linux.ibm.com
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: 3y_eAW_18k5NguaABmOEfx68ICMVE86y
X-Proofpoint-ORIG-GUID: GO3AcGrHPSSxYjuCjmBwOasnlc_BN2tl
X-Proofpoint-UnRewURL: 0 URL was un-rewritten
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-15_01,2024-10-11_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501
 adultscore=0 mlxlogscore=999 lowpriorityscore=0 impostorscore=0
 bulkscore=0 mlxscore=0 spamscore=0 phishscore=0 suspectscore=0
 malwarescore=0 clxscore=1034 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.19.0-2409260000 definitions=main-2411090044
Received-SPF: none client-ip=148.163.158.5;
 envelope-from=avnish@imap.linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_ADSP_NXDOMAIN=0.9,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, NO_DNS_FOR_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_NONE=0.001 autolearn=no autolearn_force=no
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

SGkgVmxhZGltaXIsClRoYW5rIHlvdSBzbyBtdWNoIGZvciB5b3VyIHJlc3BvbnNlIQoKSSBoYXZl
IGZpbmUgdHVuZWQgdGhlIHBhdGNoIGFzIHBlciB0aGUgbGFzdCBkaXNjdXNzaW9uIChzb3JyeSwg
SSBtaXNzZWQgCnRoZSB2MiB0YWcpLiBUaGlzIGxhdGVzdCBwYXRjaCB3aWxsIGFkZCBpbnN0YWxs
IGRldmljZSBjaGVjayBvbmx5IHRvIApQb3dlclBDIG1hY2hpbmVzLiBQb3dlck1hY3MgYXJlbid0
IGFmZmVjdGVkIGJ5IHRoaXMgY2hhbmdlLiBUaGUgY2hlY2sgaXMgCmFkZGVkIHdoZW4gcGxhdGZv
cm0gaXMgZGV0ZWN0ZWQgYXMgCiJHUlVCX0lOU1RBTExfUExBVEZPUk1fUE9XRVJQQ19JRUVFMTI3
NSIgYWxvbmcgd2l0aCBtYWNoaW5lIGRldGVjdGVkIGFzIApub24gUG93ZXJNYWMuIEFzIHBlciBt
eSBQb3dlciBwbGF0Zm9ybSBhbmFseXNpcywgY3VycmVudGx5IGluIAoiZ3J1Yl9pbnN0YWxsLmMi
LCBpdCBkZXRlY3RzIFBvd2VyTWFjcyBiYXNlZCBvbiB0aGUgZmlsZSBzeXN0ZW0gZGV0ZWN0ZWQg
CihIRlMgb3IgSEZTKykgYW5kIHNldCB0aGUgImlzX3ByZXAiIGFzIDAgYmFzZWQgb24gdGhpcyBm
aW5kaW5nLiBUaGlzIG5ldyAKY2hlY2sgd2lsbCBvbmx5IGJlIGFwcGxpY2FibGUgdG8gUG93ZXJQ
Qy4gQW5kIGluIGNhc2Ugb2YgUG93ZXJNYWNzLCBpdCAKd2lsbCBhbGxvdyBncnViX2luc3RhbGwg
ZXZlbiB3aXRob3V0IG1lbnRpb25pbmcgdGhlIGluc3RhbGwgZGV2aWNlLgpUaGFuayB5b3UhCgoK
UmVnYXJkcywKQXZuaXNoIENob3VoYW4KPiAtLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0K
PiAKPiBNZXNzYWdlOiA1Cj4gRGF0ZTogRnJpLCA4IE5vdiAyMDI0IDE1OjA3OjI5ICswMzAwCj4g
RnJvbTogIlZsYWRpbWlyICdwaGNvZGVyJyBTZXJiaW5lbmtvIiA8cGhjb2RlckBnbWFpbC5jb20+
Cj4gVG86IFRoZSBkZXZlbG9wbWVudCBvZiBHTlUgR1JVQiA8Z3J1Yi1kZXZlbEBnbnUub3JnPgo+
IFN1YmplY3Q6IFJlOiBbUEFUQ0hdIE1hbmRhdG9yeSBpbnN0YWxsIGRldmljZSBjaGVjayBmb3Ig
UG93ZXJQQwo+IE1lc3NhZ2UtSUQ6Cj4gCTxDQUVhRDhKTXFQNF91UDVjWnV0U01HV3ZHTXhiSEF2
TmgxMFZDTU80WmNicXZMQVE5endAbWFpbC5nbWFpbC5jb20+Cj4gQ29udGVudC1UeXBlOiB0ZXh0
L3BsYWluOyBjaGFyc2V0PSJ1dGYtOCIKPiAKPiBBcyBkaXNjdXNzZWQgaW4gYW5vdGhlciB0aHJl
YWQsIHRoaXMgYnJlYWtzIGluc3RhbGxpbmcgZnJvbSB4ODYgb250bwo+IHJlbW92YWJsZSBkaXNr
IGZvciBQUEMgTWFjIHdoaWNoIGlzIGEgc3VwcG9ydGVkIHdvcmtmbG93Cj4gCj4gTGUgdmVuLiA4
IG5vdi4gMjAyNCwgMTQ6MTMsIEF2bmlzaCBDaG91aGFuIDxhdm5pc2hAbGludXguaWJtLmNvbT4g
YSAKPiDDqWNyaXQgOgo+IAo+PiBUaGlzIHBhdGNoIGFkZHMgYSBjaGVjayBvbiBpbnN0YWxsX2Rl
dmljZSB3aGlsZSBpbnN0YWxsaW5nIGdydWIgZm9yCj4+IFBvd2VyUEMuCj4+IElmIGluc3RhbGxf
ZGV2aWNlIGlzIG5vdCBtZW50aW9uZWQgaW4gZ3J1YjItaW5zdGFsbCBhbmQgbWFjaGluZSBpcyAK
Pj4gZGV0ZWN0ZWQKPj4gYXMgUG93ZXJQQywgdGhlIGVycm9yIHdpbGwgYmUgdGhyb3duIGFuZCBp
dCB3aWxsIHRlcm1pbmF0ZXMgdGhlCj4+IGdydWIyLWluc3RhbGwKPj4gb3BlcmF0aW9uLiBSdW5u
aW5nIGdydWIyLWluc3RhbGwgb24gUG93ZXJQQyB3aXRob3V0IHRoZSBpbnN0YWxsX2RldmljZSAK
Pj4gbWF5Cj4+IHJlc3VsdCBpbiBib290bGlzdCBjb3JydXB0aW9uLiBXaGVuIG5vIGluc3RhbGwg
ZGV2aWNlIGlzIHNwZWNpZmllZCwgaXQKPj4gYXR0ZW1wdHMKPj4gdG8gbG9hZCBpbWFnZXMgZnJv
bSB0aGUgZmlsZXN5c3RlbSwgd2hpY2ggbGVhZHMgdG8gbnZyYW0gYm9vdGxpc3QKPj4gY29ycnVw
dGlvbi4KPj4gVGhlIGlkZWEgaXMgdG8gZmFpbCB0aGUgb3BlcmF0aW9uIGFuZCBhdm9pZCBjcmVh
dGluZyB0aGUgaW52YWxpZCBib290Cj4+IGVudHJ5Lgo+PiAKPj4gU2lnbmVkLW9mZi1ieTogQXZu
aXNoIENob3VoYW4gPGF2bmlzaEBsaW51eC5pYm0uY29tPgo+PiAtLS0KPj4gIGdydWItaW5zdGFs
bC5jIHwgMTEgKysrKysrKysrKysKPj4gIDEgZmlsZSBjaGFuZ2VkLCAxMSBpbnNlcnRpb25zKCsp
Cj4+IAo+PiBkaWZmIC0tZ2l0IGEvdXRpbC9ncnViLWluc3RhbGwuYyBiL3V0aWwvZ3J1Yi1pbnN0
YWxsLmMKPj4gaW5kZXggN2RjNTY1Ny4uYTA0OWY1MyAxMDA2NDQKPj4gLS0tIGEvdXRpbC9ncnVi
LWluc3RhbGwuYwo+PiArKysgYi91dGlsL2dydWItaW5zdGFsbC5jCj4+IEBAIC0xMjg5LDYgKzEy
ODksMTcgQEAgbWFpbiAoaW50IGFyZ2MsIGNoYXIgKmFyZ3ZbXSkKPj4gICAgICAgICAgICAgICBp
c19wcmVwID0gMDsKPj4gICAgICAgICAgICAgfQo+PiAgICAgICAgIH0KPj4gKyAgICAgIGVsc2UK
Pj4gKyAgICAgICAgewo+PiArICAgICAgICAgLyoKPj4gKyAgICAgICAgICAqIEFzIHRoZSBtYWNo
aW5lIGhhcyBiZWVuIGRldGVjdGVkIGFzIFBvd2VyUEMgYW5kIG5vdCB0aGUKPj4gUG93ZXJNYWMu
IFdlIG5lZWQgdG8gY2hlY2sKPj4gKyAgICAgICAgICAqIHdoZXRoZXIgdGhlIGluc3RhbGxfZGV2
aWNlIGhhcyBiZWVuIG1lbnRpb25lZCB3aGlsZQo+PiBpbnN0YWxsaW5nLiBJZiBubyBkZXZpY2Ug
aGFzIGJlZW4KPj4gKyAgICAgICAgICAqIG1lbnRpb25lZCwgd2UgbmVlZCB0byBleGl0IGFuZCBt
YXJrIGl0IGFzIGFuIGVycm9yIGFzIHRoZQo+PiBpbnN0YWxsX2RldmljZSBpcyByZXF1aXJlZCBm
b3IKPj4gKyAgICAgICAgICAqIFBvd2VyUEMgaW5zdGFsbGF0aW9uLiBBbiBpbnN0YWxsYXRpb24g
d2l0aCBubyBkZXZpY2UKPj4gbWVudGlvbmVkIG1heSBsZWFkIHRvIGNvcnJ1cHRpb25zLgo+PiAr
ICAgICAgICAgICovCj4+ICsgICAgICAgICAgIGlmICghaW5zdGFsbF9kZXZpY2UpCj4+ICsgICAg
ICAgICAgICAgZ3J1Yl91dGlsX2Vycm9yICgiJXMiLCBfKCJpbnN0YWxsIGRldmljZSBpc24ndCBz
cGVjaWZpZWQKPj4gcmVxdWlyZWQgZm9yIFBvd2VyUEMiKSk7Cj4+ICsgICAgICAgIH0KPj4gICAg
ICB9Cj4+IAo+PiAgICBzaXplX3QgbmRldiA9IDA7Cj4+IC0tCj4+IDIuMzkuMwo+PiAKPj4gCj4+
IF9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCj4+IEdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0Cj4+IEdydWItZGV2ZWxAZ251Lm9yZwo+PiBodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCj4+IAo+IC0tLS0tLS0tLS0tLS0t
IG5leHQgcGFydCAtLS0tLS0tLS0tLS0tLQo+IEFuIEhUTUwgYXR0YWNobWVudCB3YXMgc2NydWJi
ZWQuLi4KPiBVUkw6Cj4gPGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9hcmNoaXZlL2h0bWwvZ3J1Yi1k
ZXZlbC9hdHRhY2htZW50cy8yMDI0MTEwOC8yMmU4YjYyYS9hdHRhY2htZW50Lmh0bT4KPiAKPiAt
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0KPiAKPiBTdWJqZWN0OiBEaWdlc3QgRm9vdGVy
Cj4gCj4gX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KPiBH
cnViLWRldmVsIG1haWxpbmcgbGlzdAo+IEdydWItZGV2ZWxAZ251Lm9yZwo+IGh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwKPiAKPiAKPiAtLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0KPiAKPiBFbmQgb2YgR3J1Yi1kZXZlbCBEaWdlc3QsIFZvbCAy
NDksIElzc3VlIDMwCj4gKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioq
KgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
