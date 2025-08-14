Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5AC21CA0EDC
	for <grub-devel@archiver.kernel.org>; Thu, 14 Aug 2025 06:55:19 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1umRrD-0001vS-Vp; Thu, 14 Aug 2025 02:54:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1umRrA-0001uh-GR
 for grub-devel@gnu.org; Thu, 14 Aug 2025 02:54:36 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1umRr7-0001g5-DN
 for grub-devel@gnu.org; Thu, 14 Aug 2025 02:54:36 -0400
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 57DMU4wk016005;
 Thu, 14 Aug 2025 06:54:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=T3zbRB
 +O8LyVaSBuVLFkBUh4F0jOEpgydtm2XNsCvyY=; b=E+TNt7WL8IcI2DnCRUo/y6
 EqLyz9uPejxVLmSQx07mAjhjatgOGH9ezflXYJiFi+ygEUkitDSIClcLnFW52ph6
 66eFrNS/xhIfFclxRTdimLMvEiHjzjcwZ8a/7aPkqcEoBfQ8e7qczHK36a6AMRuo
 vGi2iCRuzJSurPpXQLbbNXmdMsA3QGuUNz/a36y+z137I4zleLWG0iN8VNK0xC89
 JnHJ5tEMrpHZqte8qyqTW6f5i4i6EtVwEEnYfT7YGPxatIAy/NuIvCMjjAWPj/I6
 oXmDi8iUf8uYZ4UhV4gGlb9rKgMmGfTcZVfgHMWYTGYlr+xYf1fDqal63CvYuHMw
 ==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 48dvrp8d92-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 14 Aug 2025 06:54:28 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 57E1xU6G017617;
 Thu, 14 Aug 2025 06:54:27 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 48ekc3tnp7-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 14 Aug 2025 06:54:27 +0000
Received: from smtpav01.fra02v.mail.ibm.com (smtpav01.fra02v.mail.ibm.com
 [10.20.54.100])
 by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 57E6sNKM37093872
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 14 Aug 2025 06:54:23 GMT
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A031A20043;
 Thu, 14 Aug 2025 06:54:23 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 6BD0B20040;
 Thu, 14 Aug 2025 06:54:21 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.39.31.82])
 by smtpav01.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Thu, 14 Aug 2025 06:54:21 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3826.700.81\))
Subject: Re: [PATCH v6 19/20] docs/grub: Document signing GRUB with an
 appended signature
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <20250813164545.dnw6wrxt3labww2r@tomti.i.net-space.pl>
Date: Thu, 14 Aug 2025 12:24:09 +0530
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, msuchanek@suse.com, mlewando@redhat.com,
 stefanb@linux.ibm.com, avnish@linux.ibm.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com
Message-Id: <852797D0-E431-4EF7-A91A-FF32F99F5A49@linux.ibm.com>
References: <20250729145156.3522-1-sudhakar@linux.ibm.com>
 <20250729145156.3522-20-sudhakar@linux.ibm.com>
 <20250813164545.dnw6wrxt3labww2r@tomti.i.net-space.pl>
To: Daniel Kiper <dkiper@net-space.pl>
X-Mailer: Apple Mail (2.3826.700.81)
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwODEyMDIxOSBTYWx0ZWRfX4rFGsyTdvL4w
 y6ZU+6ONG5FpCUR97skpHYeHsFcXO0pViyaMXc1dEdldaOslTM0sk7lLe/3u039bUCUmS4Tqkjy
 1mswRgLo52InNjQovUaS3ZM5VHxQTQmF2v8Lz3fD9QSwipeAovViQYqKwGA8KDjOiFBIvZ8ukVK
 +Sb5WvyTBNlAXuV6/mMIY6PJ+/r+IGbiMVpRcqST784D+Mq8dstsaCjhZ9ei41ljBduuW0V+Ak7
 5NeX86thePxtexI2PeqlSK8hZva91GO0zBw2bvJDPslMyRadrK3NlZed3IX/qfE+LjbyrAa4uoS
 Bu4HN7B3JoPKJMyIteropeSX+4B/uOT9c0xnJM0VEoIJfeozr0kqayIyLQk0tDXVxgd+ye/5CR5
 5O3a+j7Z
X-Authority-Analysis: v=2.4 cv=GrpC+l1C c=1 sm=1 tr=0 ts=689d8824 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=2OwXVqhp2XgA:10 a=JuTF4qcAAAAA:8 a=VnNF1IyMAAAA:8
 a=XE5LaP85t6CA0N9ndE8A:9 a=QEXdDO2ut3YA:10 a=WlT8qwTXB_Kj6um4hl3b:22
X-Proofpoint-GUID: b-KaOk3hv447uOqJ1bXJtYmC3_Si-Iyk
X-Proofpoint-ORIG-GUID: b-KaOk3hv447uOqJ1bXJtYmC3_Si-Iyk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-08-13_02,2025-08-11_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 spamscore=0 impostorscore=0 suspectscore=0
 phishscore=0 bulkscore=0 priorityscore=1501 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2507300000 definitions=main-2508120219
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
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

VGhhbmsgeW91IERhbmllbC4KCj4gT24gMTMgQXVnIDIwMjUsIGF0IDEwOjE14oCvUE0sIERhbmll
bCBLaXBlciA8ZGtpcGVyQG5ldC1zcGFjZS5wbD4gd3JvdGU6Cj4gCj4gT24gVHVlLCBKdWwgMjks
IDIwMjUgYXQgMDg6MjE6NTVQTSArMDUzMCwgU3VkaGFrYXIgS3VwcHVzYW15IHdyb3RlOgo+PiBT
aWduaW5nIEdSVUIgZm9yIGZpcm13YXJlIHRoYXQgdmVyaWZpZXMgYW4gYXBwZW5kZWQgc2lnbmF0
dXJlIGlzIGEKPj4gYml0IGZpZGRseS4gSSBkb24ndCB3YW50IHBlb3BsZSB0byBoYXZlIHRvIGZp
Z3VyZSBpdCBvdXQgZnJvbSBzY3JhdGNoCj4+IHNvIGRvY3VtZW50IGl0IGhlcmUuCj4+IAo+PiBT
aWduZWQtb2ZmLWJ5OiBEYW5pZWwgQXh0ZW5zIDxkamFAYXh0ZW5zLm5ldD4KPj4gU2lnbmVkLW9m
Zi1ieTogU3VkaGFrYXIgS3VwcHVzYW15IDxzdWRoYWthckBsaW51eC5pYm0uY29tPgo+PiBSZXZp
ZXdlZC1ieTogU3RlZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgo+PiBSZXZpZXdl
ZC1ieTogQXZuaXNoIENob3VoYW4gPGF2bmlzaEBsaW51eC5pYm0uY29tPgo+PiAtLS0KPj4gZG9j
cy9ncnViLnRleGkgfCA5OCArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrKwo+PiAxIGZpbGUgY2hhbmdlZCwgOTggaW5zZXJ0aW9ucygrKQo+PiAKPj4gZGlm
ZiAtLWdpdCBhL2RvY3MvZ3J1Yi50ZXhpIGIvZG9jcy9ncnViLnRleGkKPj4gaW5kZXggNzJlZThk
MDhjLi4yZmY4NjdjYzUgMTAwNjQ0Cj4+IC0tLSBhL2RvY3MvZ3J1Yi50ZXhpCj4+ICsrKyBiL2Rv
Y3MvZ3J1Yi50ZXhpCj4+IEBAIC05Mzc5LDYgKzkzNzksMTA0IEBAIGltYWdlIHdvcmtzIHVuZGVy
IFVFRkkgc2VjdXJlIGJvb3QgYW5kIGNhbiBtYWludGFpbiB0aGUgc2VjdXJlLWJvb3QgY2hhaW4u
IEl0Cj4+IHdpbGwgYWxzbyBiZSBuZWNlc3NhcnkgdG8gZW5yb2xsIHRoZSBwdWJsaWMga2V5IHVz
ZWQgaW50byBhIHJlbGV2YW50IGZpcm13YXJlCj4+IGtleSBkYXRhYmFzZS4KPj4gCj4+ICtAc2Vj
dGlvbiBTaWduaW5nIEdSVUIgd2l0aCBhbiBhcHBlbmRlZCBzaWduYXR1cmUKPj4gK1RoZSBAZmls
ZXtjb3JlLmVsZn0gaXRzZWxmIGNhbiBiZSBzaWduZWQgd2l0aCBhIExpbnV4IGtlcm5lbCBtb2R1
bGUtc3R5bGUKPj4gK2FwcGVuZGVkIHNpZ25hdHVyZS4KPj4gK1RvIHN1cHBvcnQgSUVFRTEyNzUg
cGxhdGZvcm1zIHdoZXJlIHRoZSBib290IGltYWdlIGlzIG9mdGVuIGxvYWRlZCBkaXJlY3RseQo+
PiArZnJvbSBhIGRpc2sgcGFydGl0aW9uIHJhdGhlciB0aGFuIGZyb20gYSBmaWxlIHN5c3RlbSwg
dGhlIEBmaWxle2NvcmUuZWxmfQo+PiArY2FuIHNwZWNpZnkgdGhlIHNpemUgYW5kIGxvY2F0aW9u
IG9mIHRoZSBhcHBlbmRlZCBzaWduYXR1cmUgd2l0aCBhbiBFTEYKPj4gK05vdGUgYWRkZWQgYnkg
QGNvbW1hbmR7Z3J1Yi1pbnN0YWxsfSBvciBAY29tbWFuZHtncnViLW1raW1hZ2V9Lgo+PiArQW4g
aW1hZ2UgY2FuIGJlIHNpZ25lZCB0aGlzIHdheSB1c2luZyB0aGUgQGNvbW1hbmR7c2lnbi1maWxl
fSBjb21tYW5kIGZyb20KPj4gK3RoZSBMaW51eCBrZXJuZWw6Cj4+ICsKPj4gK0BpdGVtaXplCj4+
ICtAaXRlbSBTaWduaW5nIGEgR1JVQiBpbWFnZSB1c2luZyBzaW5nbGUgc2lnbmVyIGtleS4gVGhl
IGdydWIua2V5IGlzIHlvdXIKPj4gK3ByaXZhdGUga2V5LCBjZXJ0aWZpY2F0ZS5kZXIgaXMgeW91
ciBHUlVCIHNpZ25pbmcgcHVibGljIGtleSwgYW5kCj4gCj4gSSB3b3VsZCBiZSBtb3JlIGNvbnNp
c3RlbnQgYW5kIHVzZSBncnViLmRlciBpbnN0ZWFkIG9mIGNlcnRpZmljYXRlLmRlcgo+IGhlcmUg
YW5kIGJlbG93Li4uCj4gCj4gQW5kIEkgd291bGQgcHJvcG9zZSB1cGRhdGVkIHNlbnRlbmNlLi4u
Cj4gCj4gU2lnbmluZyBhIEdSVUIgaW1hZ2UgdXNpbmcgc2luZ2xlIHNpZ25lciBrZXkuIFRoZSBn
cnViLmtleSBpcyB5b3VyCj4gcHJpdmF0ZSBrZXkgdXNlZCBmb3IgR1JVQiBzaWduaW5nLCBncnVi
LmRlciBpcyBjb3JyZXNwb25kaW5nIHB1YmxpYyBrZXkKPiAoY2VydGlmaWNhdGUpIHVzZWQgZm9y
IEdSVUIgc2lnbmF0dXJlIHZlcmlmaWNhdGlvbiwgYW5kIGtlcm5lbC5kZXIgaXMKPiB5b3VyIHB1
YmxpYyBrZXkgKGNlcnRpZmljYXRlKSB1c2VkIGZvciBrZXJuZWwgc2lnbmF0dXJlIHZlcmlmaWNh
dGlvbi4KClN1cmUsIHdpbGwgZG8gaXQuIFRoYW5rIHlvdSBEYW5pZWwgZm9yIHRoZSB1cGRhdGVk
IHNlbnRlbmNlLgo+IAo+PiAra2VybmVsLmRlciBpcyB5b3VyIGtlcm5lbCBzaWduaW5nIHB1Ymxp
YyBrZXkuCj4+ICtAZXhhbXBsZQo+PiArQGdyb3VwCj4+ICsjIERldGVybWluZSB0aGUgc2l6ZSBv
ZiB0aGUgYXBwZW5kZWQgc2lnbmF0dXJlLiBJdCBkZXBlbmRzIG9uIHRoZQo+PiArIyBzaWduaW5n
IGNlcnRpZmljYXRlIGFuZCB0aGUgaGFzaCBhbGdvcml0aG0uCj4gCj4gcy9jZXJ0aWZpY2F0ZS9r
ZXkgKGNlcnRpZmljYXRlKS8KV2lsbCBkbyBpdC4KPiAKPj4gKyMKPj4gKyMgU2lnbmluZyB0aGUg
L2Rldi9udWxsIHdpdGggYW4gYXBwZW5kZWQgc2lnbmF0dXJlLgo+PiArCj4+ICtzaWduLWZpbGUg
U0hBMjU2IGdydWIua2V5IGNlcnRpZmljYXRlLmRlciAvZGV2L251bGwgLi9lbXB0eS5zaWcKPj4g
Kwo+PiArIyBHZXQgdGhlIHNpemUgb2YgdGhlIHNpZ25hdHVyZS4KPj4gKwo+PiArRU1QVFlfU0lH
X1NJWkU9YHN0YXQgLWMgJyVzJyAuL2VtcHR5LnNpZ2AKPj4gKwo+PiArIyBSZW1vdmUgdGhlIGVt
cHR5IGZpbGUgc2lnbmF0dXJlLgo+PiArCj4+ICtybSAuL2VtcHR5LnNpZwo+PiArCj4+ICsjIEJ1
aWxkIGEgR1JVQiBpbWFnZSB3aXRoICRFTVBUWV9TSUdfU0laRSByZXNlcnZlZCBmb3IgdGhlIHNp
Z25hdHVyZS4KPj4gKwo+PiArZ3J1Yi1pbnN0YWxsIC0tYXBwZW5kZWQtc2lnbmF0dXJlLXNpemUg
JEVNUFRZX1NJR19TSVpFIFwKPj4gKyAgLS1tb2R1bGVzPSJhcHBlbmRlZHNpZyAuLi4iIC4uLgo+
PiArICAgICAgICAgICAgICAgICAgICAgIG9yCj4+ICtncnViLW1raW1hZ2UgLU8gcG93ZXJwYy1p
ZWVlMTI3NSAtbyBjb3JlLmVsZi51bnNpZ25lZCAteCBrZXJuZWwuZGVyIFwKPj4gKyAgLXAgL2dy
dWIgLS1hcHBlbmRlZC1zaWduYXR1cmUtc2l6ZSAkRU1QVFlfU0lHX1NJWkUgXAo+PiArICAtLW1v
ZHVsZXM9ImFwcGVuZGVkc2lnIC4uLiIgLi4uCj4+ICsKPj4gKyMgU2lnbmluZyBhIEdSVUIgaW1h
Z2Ugd2l0aCBhbiBhcHBlbmRlZCBzaWduYXR1cmUuCj4+ICsKPj4gK3NpZ24tZmlsZSBTSEEyNTYg
Z3J1Yi5rZXkgY2VydGlmaWNhdGUuZGVyIGNvcmUuZWxmLnVuc2lnbmVkIGNvcmUuZWxmLnNpZ25l
ZAo+PiArCj4+ICtAZW5kIGdyb3VwCj4+ICtAZW5kIGV4YW1wbGUKPj4gK0BpdGVtIFNpZ25pbmcg
YSBHUlVCIGltYWdlIHVzaW5nIG1vcmUgdGhhbiBvbmUgc2lnbmVyIGtleS4gVGhlIGdydWIxLmtl
eSBhbmQKPj4gK2dydWIyLmtleSBhcmUgeW91ciBwcml2YXRlIGtleXMsIGNlcnRpZmljYXRlMS5k
ZXIgYW5kIGNlcnRpZmljYXRlMi5kZXIKPj4gK2FyZSB5b3VyIEdSVUIgc2lnbmluZyBwdWJsaWMg
a2V5cy4ga2VybmVsLmRlciBhbmQga2VybmVsMi5kZXIgYXJlIHlvdXIKPj4gK2tlcm5lbCBzaWdu
aW5nIHB1YmxpYyBrZXkuCj4gCj4gVGhlc2Ugc2VudGVuY2VzIGFyZSBjb21wbGV0ZSBtZXNzLiBQ
bGVhc2UgZml4IHRoZW0uIFlvdSBoYXZlIGFuIGV4YW1wbGUgaG93Cj4gaXQgc2hvdWxkIGJlIGRv
bmUgcHJvcGVybHkgYWJvdmXigKYKU3VyZSwgd2lsbCBkbyBpdC4KPiAKPj4gK0BleGFtcGxlCj4+
ICtAZ3JvdXAKPj4gKyMgR2VuZXJhdGUgYSByYXcgc2lnbmF0dXJlIGZvciAvZGV2L251bGwgc2ln
bmluZyB1c2luZyBPcGVuU1NMLgo+PiArCj4+ICtvcGVuc3NsIGNtcyAtc2lnbiAtYmluYXJ5IC1u
b2NlcnRzIC1pbiAvZGV2L251bGwgLXNpZ25lciBcCj4+ICsgIGNlcnRpZmljYXRlMS5wZW0gLWlu
a2V5IGdydWIxLmtleSAtc2lnbmVyIGNlcnRpZmljYXRlMi5wZW0gXAo+IAo+IFlvdSBzYXkgKi5k
ZXIgYWJvdmUgYW5kIGhlcmUgaXMgKi5wZW0uLi4gU29tZXRoaW5nIGlzIG9mZi4uLgo+IFNhbWUg
YmVsb3cuLi4gV2hhdCBhYm91dCBlYXJsaWVyIGV4YW1wbGVzPwoKT2ggc29ycnkgdHlwbyBlcnJv
ci4gV2lsbCBjb3JyZWN0IGl0LgoKSSBhbSBkb2N1bWVudGluZyB0d28gZXhhbXBsZXMgZm9yIEdS
VUIgaW1hZ2Ugc2lnbmluZywgd2hpY2ggYXJlIENvcmUgSW1hZ2UKc2lnbmluZyB3aXRoIGEgc2lu
Z2xlIHNpZ25lciBrZXkgYW5kIENvcmUgSW1hZ2Ugc2lnbmluZyB3aXRoIG1vcmUgdGhhbiBvbmUg
c2lnbmVyIGtleS4KQW4gZWFybGllciBleGFtcGxlIGlzIEdSVUIgaW1hZ2Ugc2lnbmluZyB1c2lu
ZyBhIHNpbmdsZSBzaWduZXIga2V5LgpUaGlzIGV4YW1wbGUgaXMgR1JVQiBpbWFnZSBzaWduaW5n
IHVzaW5nIG1vcmUgdGhhbiBvbmUgc2lnbmVyIGtleS4KCgo+IAo+PiArICAtaW5rZXkgZ3J1YjIu
a2V5IC1vdXQgLi9lbXB0eS5wN3MgLW91dGZvcm0gREVSIC1ub2F0dHIgLW1kIHNoYTI1Ngo+PiAr
Cj4+ICsjIFNpZ25pbmcgdGhlIC9kZXYvbnVsbCB3aXRoIGFuIGFwcGVuZGVkIHNpZ25hdHVyZS4K
Pj4gKwo+PiArc2lnbi1maWxlIC1zIC4vZW1wdHkucDdzIHNoYTI1NiAvZGV2L251bGwgL2Rldi9u
dWxsIC4vZW1wdHkuc2lnbmVkCj4+ICsKPj4gKyMgR2V0IHRoZSBzaXplIG9mIHRoZSBzaWduYXR1
cmUuCj4+ICsKPj4gK0VNUFRZX1NJR19TSVpFPWBzdGF0IC1jICclcycgLi9lbXB0eS5zaWduZWRg
Cj4+ICsKPj4gKyMgUmVtb3ZlIHRoZSBlbXB0eSBmaWxlIHNpZ25hdHVyZXMuCj4+ICsKPj4gK3Jt
IC4vZW1wdHkuc2lnbmVkIC4vZW1wdHkucDdzCj4+ICsKPj4gKyMgQnVpbGQgYSBHUlVCIGltYWdl
IHdpdGggJEVNUFRZX1NJR19TSVpFIHJlc2VydmVkIGZvciB0aGUgc2lnbmF0dXJlLgo+PiArCj4+
ICtncnViLWluc3RhbGwgLS1hcHBlbmRlZC1zaWduYXR1cmUtc2l6ZSAkRU1QVFlfU0lHX1NJWkUg
XAo+PiArICAtLW1vZHVsZXM9ImFwcGVuZGVkc2lnIC4uLiIgLi4uCj4+ICsgICAgICAgICAgICAg
ICAgICAgICAgICAgb3IKPj4gK2dydWItbWtpbWFnZSAtTyBwb3dlcnBjLWllZWUxMjc1IC1vIGNv
cmUuZWxmLnVuc2lnbmVkIC14IGtlcm5lbC5kZXIgXAo+PiArICAtcCAvZ3J1YiAtLWFwcGVuZGVk
LXNpZ25hdHVyZS1zaXplICRFTVBUWV9TSUdfU0laRSBcCj4+ICsgIC0tbW9kdWxlcz0iYXBwZW5k
ZWRzaWcgLi4uIiAuLi4KPj4gKwo+PiArIyBHZW5lcmF0ZSBhIHJhdyBzaWduYXR1cmUgZm9yIEdS
VUIgaW1hZ2Ugc2lnbmluZyB1c2luZyBPcGVuU1NMLgo+PiArCj4+ICtvcGVuc3NsIGNtcyAtc2ln
biAtYmluYXJ5IC1ub2NlcnRzIC1pbiBjb3JlLmVsZi51bnNpZ25lZCAtc2lnbmVyIFwKPj4gKyAg
Y2VydGlmaWNhdGUucGVtIC1pbmtleSBncnViLmtleSAtc2lnbmVyIGNlcnRpZmljYXRlMS5wZW0g
LWlua2V5IFwKPj4gKyAgZ3J1YjEua2V5IC1vdXQgY29yZS5wN3MgLW91dGZvcm0gREVSIC1ub2F0
dHIgLW1kIHNoYTI1Ngo+PiArCj4+ICsjIFNpZ25pbmcgYSBHUlVCIGltYWdlIHdpdGggYW4gYXBw
ZW5kZWQgc2lnbmF0dXJlLgo+PiArCj4+ICtzaWduLWZpbGUgLXMgY29yZS5wN3Mgc2hhMjU2IC9k
ZXYvbnVsbCBjb3JlLmVsZi51bnNpZ25lZCBjb3JlLmVsZi5zaWduZWQKPj4gKwo+PiArQGVuZCBn
cm91cAo+PiArQGVuZCBleGFtcGxlCj4+ICtAaXRlbSBEb24ndCBmb3JnZXQgdG8gaW5zdGFsbCB0
aGUgc2lnbmVkIGltYWdlIGFzIHJlcXVpcmVkCj4+ICsoZS5nLiBvbiBwb3dlcnBjLWllZWUxMjc1
LCB0byB0aGUgUFJlUCBwYXJ0aXRpb24pLgo+PiArQGVuZCBpdGVtaXplCj4+ICsKPj4gK0FzIHdp
dGggVUVGSSBzZWN1cmUgYm9vdCwgaXQgaXMgbmVjZXNzYXJ5IHRvIGJ1aWxkLWluIHRoZSByZXF1
aXJlZCBtb2R1bGVzLAo+PiArb3Igc2lnbiB0aGVtIHNlcGFyYXRlbHkuCj4gCj4gcy9zZXBhcmF0
ZWx5L2lmIHRoZXkgYXJlIG5vdCBwYXJ0IG9mIHRoZSBHUlVCIGltYWdlLwpXaWxsIGRvIGl0LgoK
VGhhbmtzLApTdWRoYWthcgo+IAo+IERhbmllbAoKCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVs
QGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAo=
