Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1F491CAC5B8
	for <grub-devel@archiver.kernel.org>; Thu,  2 Oct 2025 13:22:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v4JFK-0001Lv-O8; Thu, 02 Oct 2025 09:21:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1v4JFH-0001IY-Qa
 for grub-devel@gnu.org; Thu, 02 Oct 2025 09:21:19 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1v4JF6-0000M4-Nx
 for grub-devel@gnu.org; Thu, 02 Oct 2025 09:21:19 -0400
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 592DC5RP011317;
 Thu, 2 Oct 2025 13:21:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=HG5/+R
 m1RcrHDNZ7t5f9xh1Vpsm0Va0qjsXp2CvdxmM=; b=GSZn+Q2MsuGebD8ArCDGx+
 zwQnVWy6sCJVr1MsdIQcRmXx17XZOhrMB8m2+NDw0z+xeAJre89PWpfuNuIyRxGU
 /G49SK45D00koEv2B/EVOPqKaapKL5O4L9KDz6LNSUOh48BTIK+jKmmyfcUi2iq4
 DOTW+YHlDHG71IS8qNQuqzSFmCc9bL6Hi9C7Fbg95DGtE5raRciSfAI5Is8mEEWI
 SXdN5UwnhVg++x+vVf6qN3bMACEHVJQJXixCbcGSj6NpVGm1cbeOsZjWxRSGhIQ4
 pQjT9BsF+ZIiMsKC+wKaG4mH1U0pGGIP2po1QK8pBuSvZftkoLXhP3wnqZn7mttQ
 ==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 49e6bhvpqn-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 02 Oct 2025 13:20:59 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5929VhN0024157;
 Thu, 2 Oct 2025 13:20:59 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 49evy1drvq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 02 Oct 2025 13:20:58 +0000
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 592DKuJ634538172
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 2 Oct 2025 13:20:57 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D080058060;
 Thu,  2 Oct 2025 13:20:56 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id C24FD5803F;
 Thu,  2 Oct 2025 13:20:55 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Thu,  2 Oct 2025 13:20:55 +0000 (GMT)
Message-ID: <b085f475-fcfe-4cfb-9f7a-71e3a2b3eb4f@linux.ibm.com>
Date: Thu, 2 Oct 2025 09:20:52 -0400
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v14 09/20] powerpc_ieee1275: Enter lockdown based on
 /ibm,secure-boot
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>, grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 mlewando@redhat.com, avnish@linux.ibm.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com, sridharm@linux.ibm.com,
 Daniel Kiper <daniel.kiper@oracle.com>
References: <20251002123118.29276-1-sudhakar@linux.ibm.com>
 <20251002123118.29276-10-sudhakar@linux.ibm.com>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20251002123118.29276-10-sudhakar@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=Se/6t/Ru c=1 sm=1 tr=0 ts=68de7c3b cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=x6icFKpwvdMA:10 a=JuTF4qcAAAAA:8 a=VnNF1IyMAAAA:8
 a=yPCof4ZbAAAA:8 a=4QSlRe5NWcH-jeq5rIkA:9 a=QEXdDO2ut3YA:10
 a=WlT8qwTXB_Kj6um4hl3b:22 a=cPQSjfK2_nFv0Q5t_7PE:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwOTI3MDAxMCBTYWx0ZWRfXwqT4if+my/9k
 wFo4sZTUMF0d07WVJEYYcxUNhAhJZRGAUgjlvSJhf8oONEwFZOiDAc7ZU1Z4wMuhBjDk8o4WcB3
 7rIdmJsJ+5B6zXq6U1/+ZcLFFmK7TSadTHFy4ODHfgEPTi4itKK2/KHiSoyUi1rmjGe5Dppndy7
 4aAjjdA7hr2uiQLz21W0bfke0HWmyQzp3/LHyQdOZFfz6vNDAvfBPxllOYXnTf7vk2k+c15KhjD
 piDxz0wnVfp0Xuk78nX+1rFC2n66BV6PZ2h/hzlm87HPfhGdvoRLe9mC0FAv9SC/J9bia1gngI+
 db7ivpTuRge+NCDqz76I6wwSBzSYlhgmF1DwDKIPxvLjUk0Mh3twKhuPOwKUxxDZBCvOHbRgh+T
 f5O6VbtVm8Jwk8QKj3k8/JywgdDBig==
X-Proofpoint-GUID: qnqZWjwFtrpLXao-UNp9GqrbDJMLu5bK
X-Proofpoint-ORIG-GUID: qnqZWjwFtrpLXao-UNp9GqrbDJMLu5bK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-02_05,2025-10-02_03,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0
 clxscore=1015 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2509150000 definitions=main-2509270010
Received-SPF: pass client-ip=148.163.158.5; envelope-from=stefanb@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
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

T24gMTAvMi8yNSA4OjMxIEFNLCBTdWRoYWthciBLdXBwdXNhbXkgd3JvdGU6Cj4gUmVhZCBzZWN1
cmUgYm9vdCBtb2RlIGZyb20gJ2libSxzZWN1cmUtYm9vdCcgcHJvcGVydHkgYW5kIGlmIHRoZSBz
ZWN1cmUgYm9vdAo+IG1vZGUgaXMgc2V0IHRvIDIgKGVuZm9yY2UpLCBlbnRlciBsb2NrZG93bi4g
RWxzZSBpdCBpcyBjb25zaWRlcmVkIGFzIGRpc2FibGVkLgo+IFRoZXJlIGFyZSB0aHJlZSBzZWN1
cmUgYm9vdCBtb2Rlcy4gVGhleSBhcmUKPiAKPiAwIC0gZGlzYWJsZWQKPiAgICAgICBObyBzaWdu
YXR1cmUgdmVyaWZpY2F0aW9uIGlzIHBlcmZvcm1lZC4gVGhpcyBpcyB0aGUgZGVmYXVsdC4KPiAx
IC0gYXVkaXQKPiAgICAgICBTaWduYXR1cmUgdmVyaWZpY2F0aW9uIGlzIHBlcmZvcm1lZCBhbmQg
aWYgc2lnbmF0dXJlIHZlcmlmaWNhdGlvbiBmYWlscywKPiAgICAgICBwb3N0IHRoZSBlcnJvcnMg
YW5kIGFsbG93IHRoZSBib290IHRvIGNvbnRpbnVlLgo+IDIgLSBlbmZvcmNlCj4gICAgICAgTG9j
a2Rvd24gdGhlIEdSVUIuIFNpZ25hdHVyZSB2ZXJpZmljYXRpb24gaXMgcGVyZm9ybWVkIGFuZCBJ
ZiBzaWduYXR1cmUKCnMvSWYvaWYKCj4gICAgICAgdmVyaWZpY2F0aW9uIGZhaWxzLCBwb3N0IHRo
ZSBlcnJvcnMgYW5kIHN0b3AgdGhlIGJvb3QuCj4gCj4gTm93LCBvbmx5IHN1cHBvcnQgZGlzYWJs
ZWQgYW5kIGVuZm9yY2UuCj4gCj4gU2lnbmVkLW9mZi1ieTogRGFuaWVsIEF4dGVucyA8ZGphQGF4
dGVucy5uZXQ+Cj4gU2lnbmVkLW9mZi1ieTogU3VkaGFrYXIgS3VwcHVzYW15IDxzdWRoYWthckBs
aW51eC5pYm0uY29tPgo+IFJldmlld2VkLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4
LmlibS5jb20+Cj4gUmV2aWV3ZWQtYnk6IEF2bmlzaCBDaG91aGFuIDxhdm5pc2hAbGludXguaWJt
LmNvbT4KPiBSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNv
bT4KPiAtLS0KPiAgIGRvY3MvZ3J1Yi50ZXhpICAgICAgICAgICAgICAgICB8ICAyICstCj4gICBn
cnViLWNvcmUvTWFrZWZpbGUuY29yZS5kZWYgICAgfCAgMSArCj4gICBncnViLWNvcmUva2Vybi9p
ZWVlMTI3NS9pbml0LmMgfCA1NCArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrCj4g
ICBpbmNsdWRlL2dydWIvbG9ja2Rvd24uaCAgICAgICAgfCAgMyArLQo+ICAgNCBmaWxlcyBjaGFu
Z2VkLCA1OCBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQo+IAo+IGRpZmYgLS1naXQgYS9k
b2NzL2dydWIudGV4aSBiL2RvY3MvZ3J1Yi50ZXhpCj4gaW5kZXggMzcyOTdmYzJjLi44YTIzYzI5
YTMgMTAwNjQ0Cj4gLS0tIGEvZG9jcy9ncnViLnRleGkKPiArKysgYi9kb2NzL2dydWIudGV4aQo+
IEBAIC05MTQ0LDcgKzkxNDQsNyBAQCBwbGF0Zm9ybXMuCj4gICBAc2VjdGlvbiBMb2NrZG93biB3
aGVuIGJvb3Rpbmcgb24gYSBzZWN1cmUgc2V0dXAKPiAgIAo+ICAgVGhlIEdSVUIgY2FuIGJlIGxv
Y2tlZCBkb3duIHdoZW4gYm9vdGVkIG9uIGEgc2VjdXJlIGJvb3QgZW52aXJvbm1lbnQsIGZvciBl
eGFtcGxlCj4gLWlmIHRoZSBVRUZJIHNlY3VyZSBib290IGlzIGVuYWJsZWQuIE9uIGEgbG9ja2Vk
IGRvd24gY29uZmlndXJhdGlvbiwgdGhlIEdSVUIgd2lsbAo+ICtpZiB0aGUgVUVGSSBvciBQb3dl
ciBzZWN1cmUgYm9vdCBpcyBlbmFibGVkLiBPbiBhIGxvY2tlZCBkb3duIGNvbmZpZ3VyYXRpb24s
IHRoZSBHUlVCIHdpbGwKCk5pdDogUmVtb3ZlIHRoZSAndGhlJyBiZWZvcmUgVUVGSQoKUmV2aWV3
ZWQtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGludXguaWJtLmNvbT4KCj4gICBiZSByZXN0
cmljdGVkIGFuZCBzb21lIG9wZXJhdGlvbnMvY29tbWFuZHMgY2Fubm90IGJlIGV4ZWN1dGVkLiBU
aGlzIGFsc28gaW5jbHVkZXMKPiAgIGxpbWl0aW5nIHdoaWNoIGZpbGVzeXN0ZW1zIGFyZSBzdXBw
b3J0ZWQgdG8gdGhvc2UgdGhvdWdodCB0byBiZSBtb3JlIHJvYnVzdCBhbmQKPiAgIHdpZGVseSB1
c2VkIHdpdGhpbiBHUlVCLgo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvTWFrZWZpbGUuY29yZS5k
ZWYgYi9ncnViLWNvcmUvTWFrZWZpbGUuY29yZS5kZWYKPiBpbmRleCAwZmNmNjdmOWQuLjhlMzky
OTcxMCAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUvTWFrZWZpbGUuY29yZS5kZWYKPiArKysgYi9n
cnViLWNvcmUvTWFrZWZpbGUuY29yZS5kZWYKPiBAQCAtMzMzLDYgKzMzMyw3IEBAIGtlcm5lbCA9
IHsKPiAgICAgcG93ZXJwY19pZWVlMTI3NSA9IGtlcm4vcG93ZXJwYy9jYWNoZS5TOwo+ICAgICBw
b3dlcnBjX2llZWUxMjc1ID0ga2Vybi9wb3dlcnBjL2RsLmM7Cj4gICAgIHBvd2VycGNfaWVlZTEy
NzUgPSBrZXJuL3Bvd2VycGMvY29tcGlsZXItcnQuUzsKPiArICBwb3dlcnBjX2llZWUxMjc1ID0g
a2Vybi9sb2NrZG93bi5jOwo+ICAgCj4gICAgIHNwYXJjNjRfaWVlZTEyNzUgPSBrZXJuL3NwYXJj
NjQvY2FjaGUuUzsKPiAgICAgc3BhcmM2NF9pZWVlMTI3NSA9IGtlcm4vc3BhcmM2NC9kbC5jOwo+
IGRpZmYgLS1naXQgYS9ncnViLWNvcmUva2Vybi9pZWVlMTI3NS9pbml0LmMgYi9ncnViLWNvcmUv
a2Vybi9pZWVlMTI3NS9pbml0LmMKPiBpbmRleCBhNTU4NmY4NWIuLmE4MWEzNmY1NyAxMDA2NDQK
PiAtLS0gYS9ncnViLWNvcmUva2Vybi9pZWVlMTI3NS9pbml0LmMKPiArKysgYi9ncnViLWNvcmUv
a2Vybi9pZWVlMTI3NS9pbml0LmMKPiBAQCAtNDksNiArNDksMTQgQEAKPiAgICNpZiBkZWZpbmVk
KF9fcG93ZXJwY19fKSB8fCBkZWZpbmVkKF9faTM4Nl9fKQo+ICAgI2luY2x1ZGUgPGdydWIvaWVl
ZTEyNzUvYWxsb2MuaD4KPiAgICNlbmRpZgo+ICsjaWYgZGVmaW5lZChfX3Bvd2VycGNfXykKPiAr
I2luY2x1ZGUgPGdydWIvbG9ja2Rvd24uaD4KPiArI2VuZGlmCj4gKwo+ICsjaWZkZWYgX19wb3dl
cnBjX18KPiArI2RlZmluZSBHUlVCX1NCX0RJU0FCTEVEICAgICAgICAoKGdydWJfdWludDMyX3Qp
IDApCj4gKyNkZWZpbmUgR1JVQl9TQl9FTkZPUkNFICAgICAgICAgKChncnViX3VpbnQzMl90KSAy
KQo+ICsjZW5kaWYKPiAgIAo+ICAgLyogVGhlIG1heGltdW0gaGVhcCBzaXplIHdlJ3JlIGdvaW5n
IHRvIGNsYWltIGF0IGJvb3QuIE5vdCB1c2VkIGJ5IHNwYXJjLiAqLwo+ICAgI2lmZGVmIF9faTM4
Nl9fCj4gQEAgLTk5NCw3ICsxMDAyLDQ5IEBAIGdydWJfcGFyc2VfY21kbGluZSAodm9pZCkKPiAg
IAl9Cj4gICAgICAgfQo+ICAgfQo+ICsjaWZkZWYgX19wb3dlcnBjX18KPiArc3RhdGljIHZvaWQK
PiArZ3J1Yl9pZWVlMTI3NV9nZXRfc2VjdXJlX2Jvb3QgKHZvaWQpCj4gK3sKPiArICBncnViX2ll
ZWUxMjc1X3BoYW5kbGVfdCByb290Owo+ICsgIGdydWJfdWludDMyX3Qgc2JfbW9kZSA9IEdSVUJf
U0JfRElTQUJMRUQ7Cj4gKyAgZ3J1Yl9pbnQzMl90IHJjOwo+ICsKPiArICByYyA9IGdydWJfaWVl
ZTEyNzVfZmluZGRldmljZSAoIi8iLCAmcm9vdCk7Cj4gKyAgaWYgKHJjICE9IDApCj4gKyAgICB7
Cj4gKyAgICAgIGdydWJfZXJyb3IgKEdSVUJfRVJSX1VOS05PV05fREVWSUNFLCAiY291bGRuJ3Qg
ZmluZCAvIG5vZGUiKTsKPiArICAgICAgcmV0dXJuOwo+ICsgICAgfQo+ICAgCj4gKyAgcmMgPSBn
cnViX2llZWUxMjc1X2dldF9pbnRlZ2VyX3Byb3BlcnR5IChyb290LCAiaWJtLHNlY3VyZS1ib290
IiwgJnNiX21vZGUsIHNpemVvZiAoc2JfbW9kZSksIDApOwo+ICsgIGlmIChyYyAhPSAwKQo+ICsg
ICAgewo+ICsgICAgICBncnViX2Vycm9yIChHUlVCX0VSUl9VTktOT1dOX0RFVklDRSwgImNvdWxk
bid0IGV4YW1pbmUgL2libSxzZWN1cmUtYm9vdCBwcm9wZXJ0eSIpOwo+ICsgICAgICByZXR1cm47
Cj4gKyAgICB9Cj4gKyAgLyoKPiArICAgKiBTZWN1cmUgQm9vdCBNb2RlOgo+ICsgICAqIDAgLSBk
aXNhYmxlZAo+ICsgICAqICAgICAgTm8gc2lnbmF0dXJlIHZlcmlmaWNhdGlvbiBpcyBwZXJmb3Jt
ZWQuIFRoaXMgaXMgdGhlIGRlZmF1bHQuCj4gKyAgICogMSAtIGF1ZGl0Cj4gKyAgICogICAgICBT
aWduYXR1cmUgdmVyaWZpY2F0aW9uIGlzIHBlcmZvcm1lZCBhbmQgaWYgc2lnbmF0dXJlIHZlcmlm
aWNhdGlvbgo+ICsgICAqICAgICAgZmFpbHMsIHBvc3QgdGhlIGVycm9ycyBhbmQgYWxsb3cgdGhl
IGJvb3QgdG8gY29udGludWUuCj4gKyAgICogMiAtIGVuZm9yY2UKPiArICAgKiAgICAgIExvY2tk
b3duIHRoZSBHUlVCLiBTaWduYXR1cmUgdmVyaWZpY2F0aW9uIGlzIHBlcmZvcm1lZCBhbmQgSWYK
PiArICAgKiAgICAgIHNpZ25hdHVyZSB2ZXJpZmljYXRpb24gZmFpbHMsIHBvc3QgdGhlIGVycm9y
cyBhbmQgc3RvcCB0aGUgYm9vdC4KPiArICAgKgo+ICsgICAqIE5vdywgb25seSBzdXBwb3J0IGRp
c2FibGVkIGFuZCBlbmZvcmNlLgo+ICsgICAqLwo+ICsgIGlmIChzYl9tb2RlID09IEdSVUJfU0Jf
RU5GT1JDRSkKPiArICAgIHsKPiArICAgICAgZ3J1Yl9kcHJpbnRmICgiaWVlZTEyNzUiLCAiU2Vj
dXJlIEJvb3QgRW5hYmxlZFxuIik7Cj4gKyAgICAgIGdydWJfbG9ja2Rvd24gKCk7Cj4gKyAgICB9
Cj4gKyAgZWxzZQo+ICsgICAgZ3J1Yl9kcHJpbnRmICgiaWVlZTEyNzUiLCAiU2VjdXJlIEJvb3Qg
RGlzYWJsZWRcbiIpOwo+ICt9Cj4gKyNlbmRpZiAvKiBfX3Bvd2VycGNfXyAqLwo+ICAgZ3J1Yl9h
ZGRyX3QgZ3J1Yl9tb2RiYXNlOwo+ICAgCj4gICB2b2lkCj4gQEAgLTEwMjAsNiArMTA3MCwxMCBA
QCBncnViX21hY2hpbmVfaW5pdCAodm9pZCkKPiAgICNlbHNlCj4gICAgIGdydWJfaW5zdGFsbF9n
ZXRfdGltZV9tcyAoZ3J1Yl9ydGNfZ2V0X3RpbWVfbXMpOwo+ICAgI2VuZGlmCj4gKwo+ICsjaWZk
ZWYgX19wb3dlcnBjX18KPiArICBncnViX2llZWUxMjc1X2dldF9zZWN1cmVfYm9vdCAoKTsKPiAr
I2VuZGlmCj4gICB9Cj4gICAKPiAgIHZvaWQKPiBkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL2xv
Y2tkb3duLmggYi9pbmNsdWRlL2dydWIvbG9ja2Rvd24uaAo+IGluZGV4IDQwNTMxZmE4Mi4uZWJm
ZWU0YmYwIDEwMDY0NAo+IC0tLSBhL2luY2x1ZGUvZ3J1Yi9sb2NrZG93bi5oCj4gKysrIGIvaW5j
bHVkZS9ncnViL2xvY2tkb3duLmgKPiBAQCAtMjQsNyArMjQsOCBAQAo+ICAgI2RlZmluZSBHUlVC
X0xPQ0tET1dOX0RJU0FCTEVEICAgICAgIDAKPiAgICNkZWZpbmUgR1JVQl9MT0NLRE9XTl9FTkFC
TEVEICAgICAgICAxCj4gICAKPiAtI2lmZGVmIEdSVUJfTUFDSElORV9FRkkKPiArI2lmIGRlZmlu
ZWQoR1JVQl9NQUNISU5FX0VGSSkgfHwgXAo+ICsgICAgKGRlZmluZWQoX19wb3dlcnBjX18pICYm
IGRlZmluZWQoR1JVQl9NQUNISU5FX0lFRUUxMjc1KSkKPiAgIGV4dGVybiB2b2lkCj4gICBFWFBP
UlRfRlVOQyAoZ3J1Yl9sb2NrZG93bikgKHZvaWQpOwo+ICAgZXh0ZXJuIGludAoKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGlu
ZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9s
aXN0aW5mby9ncnViLWRldmVsCg==
