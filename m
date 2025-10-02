Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8EA67CAC5B0
	for <grub-devel@archiver.kernel.org>; Thu,  2 Oct 2025 13:36:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v4JSD-0005cJ-Dd; Thu, 02 Oct 2025 09:34:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1v4JS9-0005XA-QV
 for grub-devel@gnu.org; Thu, 02 Oct 2025 09:34:37 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1v4JRz-0004KH-TI
 for grub-devel@gnu.org; Thu, 02 Oct 2025 09:34:37 -0400
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 592CA0Lb003960;
 Thu, 2 Oct 2025 13:34:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=Syv75J
 4khyqlX7YfYvFFZyfXDKI72tXbYbp2ImQDyq4=; b=MAJglAQmI51jvz2Vqox10A
 IDZlZa+X1ZWjphYCCeYmCsjqynwQPgu+ULvs073zKCN5/4PaYLCNCXVuYTBtGBBC
 Xxa7ZnfkZyKi+5ku+gw6gOVxOrTDAmRmPAb1rG/TmrHHAGE5TjKrp6O+U8V+GfLF
 W4YUbvUipTtDJnqlahpv+ESuKlRckWHV0KTyek5+m2NDHSIW5A/xC8L5VsmfhC07
 FJ6RBNz9EUAJi/TX0qhCjHFCC3jyhDy3zco/v88xdZkShDDS6TvlqWogEkxcPCSn
 X66R2pk4PhaGCiBmtazyzA3p2TyTDPmDMMi+WuLKaGn+nfwIeRHMa69CnuDxYcPw
 ==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 49e6bhvrny-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 02 Oct 2025 13:34:06 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 592CKK7i020064;
 Thu, 2 Oct 2025 13:34:06 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 49et8sea16-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 02 Oct 2025 13:34:06 +0000
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 592DY5UH10093396
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 2 Oct 2025 13:34:05 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 15AE158060;
 Thu,  2 Oct 2025 13:34:05 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 55A6358056;
 Thu,  2 Oct 2025 13:34:04 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Thu,  2 Oct 2025 13:34:04 +0000 (GMT)
Message-ID: <4c7186af-b683-4cc9-b2e7-e65652ee3040@linux.ibm.com>
Date: Thu, 2 Oct 2025 09:34:03 -0400
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v14 18/20] docs/grub: Document signing GRUB under UEFI
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>, grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 mlewando@redhat.com, avnish@linux.ibm.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com, sridharm@linux.ibm.com,
 Daniel Kiper <daniel.kiper@oracle.com>
References: <20251002123118.29276-1-sudhakar@linux.ibm.com>
 <20251002123118.29276-19-sudhakar@linux.ibm.com>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20251002123118.29276-19-sudhakar@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=Se/6t/Ru c=1 sm=1 tr=0 ts=68de7f4e cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=x6icFKpwvdMA:10 a=JuTF4qcAAAAA:8 a=VnNF1IyMAAAA:8
 a=yPCof4ZbAAAA:8 a=MyCk58jH_Jno6iXObMIA:9 a=QEXdDO2ut3YA:10
 a=WlT8qwTXB_Kj6um4hl3b:22 a=cPQSjfK2_nFv0Q5t_7PE:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwOTI3MDAxMCBTYWx0ZWRfX4AGD2sIvV6wy
 RnBVIIyHfFu++/iNaRfD4TIB6D0/mEpM682pDNXDJzfdaOc6jWVdhhAhqq+yk09BjL58r4CaRYY
 oAGQpglCkCHJOAE7bZF4fFOz+akXIsAXbLsWY0VP7okxraeB84GHTKeT+PY3yfiWoVj84e+8FNt
 3zGrH3JG+keWKN8+/DuCsqs7OYcaA82GbLx9rceOKGQBS3UGxF5z0eZVoSPJw5AklAJ0HjC8QJj
 DA67rMHs49csWXqv2WV0NCALTnBFTABLFRO0GUyIRLbDihKKkKyS2DfxNzJV30ATDuSjph317MV
 P3ls0mz/Gbzc7/ZtWcaM8saIvPedI32SD6vMs6F+dHodMI4Yr1zESHSgt4qY95zVoHTifFj/hvc
 p6+AS3wkWneLzl4pMVqWRdhrB7SKvg==
X-Proofpoint-GUID: k-m0gazqUYnx68UM_q7QSkXxTbnUP5tj
X-Proofpoint-ORIG-GUID: k-m0gazqUYnx68UM_q7QSkXxTbnUP5tj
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
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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

CgpPbiAxMC8yLzI1IDg6MzEgQU0sIFN1ZGhha2FyIEt1cHB1c2FteSB3cm90ZToKPiBGcm9tOiBE
YW5pZWwgQXh0ZW5zIDxkamFAYXh0ZW5zLm5ldD4KPiAKPiBCZWZvcmUgYWRkaW5nIGluZm9ybWF0
aW9uIGFib3V0IGhvdyBHUlVCIGlzIHNpZ25lZCB3aXRoIGFuIGFwcGVuZGVkCj4gc2lnbmF0dXJl
IHNjaGVtZSwgaXQncyB3b3J0aCBhZGRpbmcgc29tZSBpbmZvcm1hdGlvbiBhYm91dCBob3cgaXQK
PiBjYW4gY3VycmVudGx5IGJlIHNpZ25lZCBmb3IgVUVGSS4KPiAKPiBTaWduZWQtb2ZmLWJ5OiBE
YW5pZWwgQXh0ZW5zIDxkamFAYXh0ZW5zLm5ldD4KPiBTaWduZWQtb2ZmLWJ5OiBTdWRoYWthciBL
dXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+Cj4gUmV2aWV3ZWQtYnk6IFN0ZWZhbiBC
ZXJnZXIgPHN0ZWZhbmJAbGludXguaWJtLmNvbT4KPiBSZXZpZXdlZC1ieTogQXZuaXNoIENob3Vo
YW4gPGF2bmlzaEBsaW51eC5pYm0uY29tPgo+IFJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRh
bmllbC5raXBlckBvcmFjbGUuY29tPgo+IC0tLQo+ICAgZG9jcy9ncnViLnRleGkgfCAxOCArKysr
KysrKysrKysrKysrKy0KPiAgIDEgZmlsZSBjaGFuZ2VkLCAxNyBpbnNlcnRpb25zKCspLCAxIGRl
bGV0aW9uKC0pCj4gCj4gZGlmZiAtLWdpdCBhL2RvY3MvZ3J1Yi50ZXhpIGIvZG9jcy9ncnViLnRl
eGkKPiBpbmRleCA4YTIzYzI5YTMuLjM1ODk3NWZjOCAxMDA2NDQKPiAtLS0gYS9kb2NzL2dydWIu
dGV4aQo+ICsrKyBiL2RvY3MvZ3J1Yi50ZXhpCj4gQEAgLTg5MDcsNiArODkwNyw3IEBAIGVudmly
b25tZW50IHZhcmlhYmxlcyBhbmQgY29tbWFuZHMgYXJlIGxpc3RlZCBpbiB0aGUgc2FtZSBvcmRl
ci4KPiAgICogTWVhc3VyZWQgQm9vdDo6ICAgICAgICAgICAgICAgICAgICAgIE1lYXN1cmluZyBi
b290IGNvbXBvbmVudHMKPiAgICogTG9ja2Rvd246OiAgICAgICAgICAgICAgICAgICAgICAgICAg
IExvY2tkb3duIHdoZW4gYm9vdGluZyBvbiBhIHNlY3VyZSBzZXR1cAo+ICAgKiBUUE0yIGtleSBw
cm90ZWN0b3I6OiAgICAgICAgICAgICAgICAgTWFuYWdpbmcgZGlzayBrZXkgd2l0aCBUUE0yIGtl
eSBwcm90ZWN0b3IKPiArKiBTaWduaW5nIEdSVUIgaXRzZWxmOjogICAgICAgICAgICAgICAgRW5z
dXJpbmcgdGhlIGludGVncml0eSBvZiB0aGUgR1JVQiBjb3JlIGltYWdlCj4gICBAZW5kIG1lbnUK
PiAgIAo+ICAgQG5vZGUgQXV0aGVudGljYXRpb24gYW5kIGF1dGhvcmlzYXRpb24KPiBAQCAtODk4
Nyw3ICs4OTg4LDcgQEAgY29tbWFuZHMuCj4gICAKPiAgIEdSVUIncyBAZmlsZXtjb3JlLmltZ30g
Y2FuIG9wdGlvbmFsbHkgcHJvdmlkZSBlbmZvcmNlbWVudCB0aGF0IGFsbCBmaWxlcwo+ICAgc3Vi
c2VxdWVudGx5IHJlYWQgZnJvbSBkaXNrIGFyZSBjb3ZlcmVkIGJ5IGEgdmFsaWQgZGlnaXRhbCBz
aWduYXR1cmUuCj4gLVRoaXMgZG9jdW1lbnQgZG9lcyBAc3Ryb25ne25vdH0gY292ZXIgaG93IHRv
IGVuc3VyZSB0aGF0IHlvdXIKPiArVGhpcyBzZWN0aW9uIGRvZXMgQHN0cm9uZ3tub3R9IGNvdmVy
IGhvdyB0byBlbnN1cmUgdGhhdCB5b3VyCj4gICBwbGF0Zm9ybSdzIGZpcm13YXJlIChlLmcuLCBD
b3JlYm9vdCkgdmFsaWRhdGVzIEBmaWxle2NvcmUuaW1nfS4KPiAgIAo+ICAgSWYgZW52aXJvbm1l
bnQgdmFyaWFibGUgQGNvZGV7Y2hlY2tfc2lnbmF0dXJlc30KPiBAQCAtOTU5NSw2ICs5NTk2LDIx
IEBAIHdoaWNoIGluY3JlYXNlcyB0aGUgcmlzayBvZiBwYXNzd29yZCBsZWFrYWdlIGR1cmluZyB0
aGUgcHJvY2Vzcy4gTW9yZW92ZXIsIHRoZQo+ICAgc3VwZXJ1c2VyIGxpc3QgbXVzdCBiZSB3ZWxs
IG1haW50YWluZWQsIGFuZCB0aGUgcGFzc3dvcmQgdXNlZCBjYW5ub3QgYmUKPiAgIHN5bmNocm9u
aXplZCB3aXRoIExVS1Mga2V5IHJvdGF0aW9uLgo+ICAgCj4gK0Bub2RlIFNpZ25pbmcgR1JVQiBp
dHNlbGYKPiArQHNlY3Rpb24gU2lnbmluZyBHUlVCIGl0c2VsZgo+ICtUbyBlbnN1cmUgYSBjb21w
bGV0ZSBzZWN1cmUtYm9vdCBjaGFpbiwgdGhlcmUgbXVzdCBiZSBhIHdheSBmb3IgdGhlIGNvZGUg
dGhhdAo+ICtsb2FkcyBHUlVCIHRvIHZlcmlmeSB0aGUgaW50ZWdyaXR5IG9mIHRoZSBjb3JlIGlt
YWdlLgo+ICtUaGlzIGlzIHVsdGltYXRlbHkgcGxhdGZvcm0tc3BlY2lmaWMgYW5kIGluZGl2aWR1
YWwgcGxhdGZvcm1zIGNhbiBkZWZpbmUgdGhlaXIKPiArb3duIG1lY2hhbmlzbXMuIEhvd2V2ZXIs
IHRoZXJlIGFyZSBnZW5lcmFsLXB1cnBvc2UgbWVjaGFuaXNtcyB0aGF0IGNhbiBiZSB1c2VkCj4g
K3dpdGggR1JVQi4KPiArQHNlY3Rpb24gU2lnbmluZyBHUlVCIGZvciBVRUZJIHNlY3VyZSBib290
Cj4gK09uIFVFRkkgcGxhdGZvcm1zLCBAZmlsZXtjb3JlLmltZ30gaXMgYSBQRSBiaW5hcnkuIFRo
ZXJlZm9yZSwgaXQgY2FuIGJlIHNpZ25lZAo+ICt3aXRoIGEgdG9vbCBzdWNoIGFzIEBjb21tYW5k
e3Blc2lnbn0gb3IgQGNvbW1hbmR7c2JzaWdufS4gUmVmZXIgdG8gdGhlCj4gK3N1Z2dlc3Rpb25z
IGluIEBweHJlZntVRUZJIHNlY3VyZSBib290IGFuZCBzaGltfSB0byBlbnN1cmUgdGhhdCB0aGUg
ZmluYWwKPiAraW1hZ2Ugd29ya3MgdW5kZXIgVUVGSSBzZWN1cmUgYm9vdCBhbmQgY2FuIG1haW50
YWluIHRoZSBzZWN1cmUtYm9vdCBjaGFpbi4gSXQKPiArd2lsbCBhbHNvIGJlIG5lY2Vzc2FyeSB0
byBlbnJvbGwgdGhlIHB1YmxpYyBrZXkgdXNlZCBpbnRvIGEgcmVsZXZhbnQgZmlybXdhcmUKPiAr
a2V5IGRhdGFiYXNlLgo+ICsKPiAgIEBub2RlIFBsYXRmb3JtIGxpbWl0YXRpb25zCj4gICBAY2hh
cHRlciBQbGF0Zm9ybSBsaW1pdGF0aW9ucwo+ICAgCkFnYWluLApSZXZpZXdlZC1ieTogU3RlZmFu
IEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgoKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2
ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCg==
