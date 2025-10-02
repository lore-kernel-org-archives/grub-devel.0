Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E5FA9CAC5B8
	for <grub-devel@archiver.kernel.org>; Thu,  2 Oct 2025 17:38:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v4NFX-0002Y6-7s; Thu, 02 Oct 2025 13:37:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1v4NFO-0002VD-GY
 for grub-devel@gnu.org; Thu, 02 Oct 2025 13:37:43 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1v4NF5-00038y-06
 for grub-devel@gnu.org; Thu, 02 Oct 2025 13:37:32 -0400
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5927HITx006384;
 Thu, 2 Oct 2025 17:37:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=PWWDvO
 xhBb8PJmH15kdQaiddQJRF+IyIZ+R282KiToU=; b=hSG0WH0zQJRn/N6zZGLBs/
 we0POx1X5HRpqgMFZVwXgRu4Rf7ugcdLk4Hxpx+AC0BGNv6bs3tvgHiU9y2aCrbQ
 3CHS/ubhlBi3j22qqT7931oJlFcXfSjrEXdF/uR2F/6uOirq9S4fTmSuXnUm6tFY
 +bgn6SCjkjc9iygiqVIE6I9E8HxxsYC9pN9S22R6e98GhrH1yr56h+o4v1JJodiU
 bFL2cZ437447RqQF2V8zZys9pyxklzgdLcX/P84vv35dC8Zz/BQBFra61zg5NoOO
 O6sMUpDnj7qa85b7AT/BYW2NABoNvbaTYUuMYx9n7SynDWxNO6ysVntGJRYGkh1w
 ==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 49e7e7q057-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 02 Oct 2025 17:37:13 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 592E9u1h001577;
 Thu, 2 Oct 2025 17:37:11 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 49evfjeu72-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 02 Oct 2025 17:37:11 +0000
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 592HbALN14090832
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 2 Oct 2025 17:37:11 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id DC9A558056;
 Thu,  2 Oct 2025 17:37:10 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A7B7E58061;
 Thu,  2 Oct 2025 17:37:06 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Thu,  2 Oct 2025 17:37:06 +0000 (GMT)
Message-ID: <f6e11741-fb14-451e-8b19-079140646fbb@linux.ibm.com>
Date: Thu, 2 Oct 2025 13:37:06 -0400
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v15 19/20] docs/grub: Document signing GRUB with an
 appended signature
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>, grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 mlewando@redhat.com, avnish@linux.ibm.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com, sridharm@linux.ibm.com,
 Daniel Kiper <daniel.kiper@oracle.com>
References: <20251002165112.66590-16-sudhakar@linux.ibm.com>
 <20251002165112.66590-20-sudhakar@linux.ibm.com>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20251002165112.66590-20-sudhakar@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: nWRBFPatANIrCLgLqAzODyvxhAaj-VJl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwOTI3MDAyMCBTYWx0ZWRfX2VlUDzp9Zw49
 2cmlZNDl/aCHPdwhgoelskq1CPbN9WSgsx8I/X5GwS3h5qofM8LT6DT1p8Vd+PQYsw068TKvBqa
 R6GEqDdHwxn1issSatSmghvzsebOro+P/uL2IDx8UW/iznnwnejVYrGxWJIer3UYlTz3jKKKgtY
 LYQ331I/PpwCmFS60pjMbNG9Q2bsGEQC0xHCIVJn8mz4uyFxHgdjszxgsFmBjXt7v6+m9O/zQX0
 Rt+zrsPHnLOuJEaF5PWxlLw3Uv917Du53ZVypeINeNNcSB4J1LhLrbsR57qdt9jJw3m7jmExTjw
 R8hWtizrl1yJkZtIau3zQdRzylYt5nCJqmYgA2Ixz1Uv51D2DQ+Q1Y7NIt/pkb5ClsvnCQv0AgR
 s2+6Hviv0CAnl8EhChBakZxBf+EU6Q==
X-Proofpoint-GUID: nWRBFPatANIrCLgLqAzODyvxhAaj-VJl
X-Authority-Analysis: v=2.4 cv=Jvj8bc4C c=1 sm=1 tr=0 ts=68deb849 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=x6icFKpwvdMA:10 a=JuTF4qcAAAAA:8 a=VnNF1IyMAAAA:8
 a=yPCof4ZbAAAA:8 a=qAYDzfxjb7XVD03nYoYA:9 a=QEXdDO2ut3YA:10
 a=WlT8qwTXB_Kj6um4hl3b:22 a=cPQSjfK2_nFv0Q5t_7PE:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-02_06,2025-10-02_03,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 phishscore=0 bulkscore=0 clxscore=1015 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2509150000
 definitions=main-2509270020
Received-SPF: pass client-ip=148.163.156.1; envelope-from=stefanb@linux.ibm.com;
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

CgpPbiAxMC8yLzI1IDEyOjUxIFBNLCBTdWRoYWthciBLdXBwdXNhbXkgd3JvdGU6Cj4gU2lnbmlu
ZyBHUlVCIGZvciBmaXJtd2FyZSB0aGF0IHZlcmlmaWVzIGFuIGFwcGVuZGVkIHNpZ25hdHVyZSBp
cyBhCj4gYml0IGZpZGRseS4gSSBkb24ndCB3YW50IHBlb3BsZSB0byBoYXZlIHRvIGZpZ3VyZSBp
dCBvdXQgZnJvbSBzY3JhdGNoCj4gc28gZG9jdW1lbnQgaXQgaGVyZS4KPiAKPiBTaWduZWQtb2Zm
LWJ5OiBEYW5pZWwgQXh0ZW5zIDxkamFAYXh0ZW5zLm5ldD4KPiBTaWduZWQtb2ZmLWJ5OiBTdWRo
YWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+Cj4gUmV2aWV3ZWQtYnk6IEF2
bmlzaCBDaG91aGFuIDxhdm5pc2hAbGludXguaWJtLmNvbT4KPiBSZXZpZXdlZC1ieTogRGFuaWVs
IEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KClJldmlld2VkLWJ5OiBTdGVmYW4gQmVy
Z2VyIDxzdGVmYW5iQGxpbnV4LmlibS5jb20+Cgo+IC0tLQo+ICAgZG9jcy9ncnViLnRleGkgfCA5
NSArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKwo+ICAg
MSBmaWxlIGNoYW5nZWQsIDk1IGluc2VydGlvbnMoKykKPiAKPiBkaWZmIC0tZ2l0IGEvZG9jcy9n
cnViLnRleGkgYi9kb2NzL2dydWIudGV4aQo+IGluZGV4IGI3OTZiNDc5Ni4uYzQ2MmM2OGU3IDEw
MDY0NAo+IC0tLSBhL2RvY3MvZ3J1Yi50ZXhpCj4gKysrIGIvZG9jcy9ncnViLnRleGkKPiBAQCAt
OTYxMSw2ICs5NjExLDEwMSBAQCBpbWFnZSB3b3JrcyB1bmRlciBVRUZJIHNlY3VyZSBib290IGFu
ZCBjYW4gbWFpbnRhaW4gdGhlIHNlY3VyZS1ib290IGNoYWluLiBJdAo+ICAgd2lsbCBhbHNvIGJl
IG5lY2Vzc2FyeSB0byBlbnJvbGwgdGhlIHB1YmxpYyBrZXkgdXNlZCBpbnRvIGEgcmVsZXZhbnQg
ZmlybXdhcmUKPiAgIGtleSBkYXRhYmFzZS4KPiAgIAo+ICtAc2VjdGlvbiBTaWduaW5nIEdSVUIg
d2l0aCBhbiBhcHBlbmRlZCBzaWduYXR1cmUKPiArVGhlIEBmaWxle2NvcmUuZWxmfSBpdHNlbGYg
Y2FuIGJlIHNpZ25lZCB3aXRoIGEgTGludXgga2VybmVsIG1vZHVsZS1zdHlsZQo+ICthcHBlbmRl
ZCBzaWduYXR1cmUgKEBweHJlZntVc2luZyBhcHBlbmRlZCBzaWduYXR1cmVzfSkuCj4gK1RvIHN1
cHBvcnQgSUVFRTEyNzUgcGxhdGZvcm1zIHdoZXJlIHRoZSBib290IGltYWdlIGlzIG9mdGVuIGxv
YWRlZCBkaXJlY3RseQo+ICtmcm9tIGEgZGlzayBwYXJ0aXRpb24gcmF0aGVyIHRoYW4gZnJvbSBh
IGZpbGUgc3lzdGVtLCB0aGUgQGZpbGV7Y29yZS5lbGZ9Cj4gK2NhbiBzcGVjaWZ5IHRoZSBzaXpl
IGFuZCBsb2NhdGlvbiBvZiB0aGUgYXBwZW5kZWQgc2lnbmF0dXJlIHdpdGggYW4gRUxGCj4gK05v
dGUgYWRkZWQgYnkgQGNvbW1hbmR7Z3J1Yi1pbnN0YWxsfSBvciBAY29tbWFuZHtncnViLW1raW1h
Z2V9Lgo+ICtBbiBpbWFnZSBjYW4gYmUgc2lnbmVkIHRoaXMgd2F5IHVzaW5nIHRoZSBAY29tbWFu
ZHtzaWduLWZpbGV9IGNvbW1hbmQgZnJvbQo+ICt0aGUgTGludXgga2VybmVsOgo+ICsKPiArQGl0
ZW1pemUKPiArQGl0ZW0gU2lnbmluZyBhIEdSVUIgaW1hZ2UgdXNpbmcgYSBzaW5nbGUgc2lnbmVy
IGtleS4gVGhlIGdydWIua2V5IGlzIHlvdXIKPiArcHJpdmF0ZSBrZXkgdXNlZCBmb3IgR1JVQiBz
aWduaW5nLCBncnViLmRlciBpcyBhIGNvcnJlc3BvbmRpbmcgcHVibGljIGtleQo+ICsoY2VydGlm
aWNhdGUpIHVzZWQgZm9yIEdSVUIgc2lnbmF0dXJlIHZlcmlmaWNhdGlvbiwgYW5kIHRoZSBrZXJu
ZWwuZGVyIGlzCj4gK3lvdXIgcHVibGljIGtleSAoY2VydGlmaWNhdGUpIHVzZWQgZm9yIGtlcm5l
bCBzaWduYXR1cmUgdmVyaWZpY2F0aW9uLgo+ICtAZXhhbXBsZQo+ICtAZ3JvdXAKPiArIyBEZXRl
cm1pbmUgdGhlIHNpemUgb2YgdGhlIGFwcGVuZGVkIHNpZ25hdHVyZS4gSXQgZGVwZW5kcyBvbiB0
aGUKPiArIyBzaWduaW5nIGtleSBhbmQgdGhlIGhhc2ggYWxnb3JpdGhtLgo+ICsjCj4gKyMgU2ln
bmluZyAvZGV2L251bGwgd2l0aCBhbiBhcHBlbmRlZCBzaWduYXR1cmUuCj4gKwo+ICtzaWduLWZp
bGUgU0hBMjU2IGdydWIua2V5IGdydWIuZGVyIC9kZXYvbnVsbCAuL2VtcHR5LnNpZwo+ICsKPiAr
IyBCdWlsZCBhIEdSVUIgaW1hZ2UgZm9yIHRoZSBzaWduYXR1cmUuCj4gKwo+ICtncnViLW1raW1h
Z2UgLU8gcG93ZXJwYy1pZWVlMTI3NSAtbyBjb3JlLmVsZi51bnNpZ25lZCAteCBrZXJuZWwuZGVy
IFwKPiArICAtcCAvZ3J1YiAtLWFwcGVuZGVkLXNpZ25hdHVyZS1zaXplICQoc3RhdCAtYyAnJXMn
IC4vZW1wdHkuc2lnKSBcCj4gKyAgLS1tb2R1bGVzPSJhcHBlbmRlZHNpZyAuLi4iIC4uLgo+ICsK
PiArIyBSZW1vdmUgdGhlIHNpZ25hdHVyZSBmaWxlLgo+ICsKPiArcm0gLi9lbXB0eS5zaWcKPiAr
Cj4gKyMgU2lnbmluZyBhIEdSVUIgaW1hZ2Ugd2l0aCBhbiBhcHBlbmRlZCBzaWduYXR1cmUuCj4g
Kwo+ICtzaWduLWZpbGUgU0hBMjU2IGdydWIua2V5IGdydWIuZGVyIGNvcmUuZWxmLnVuc2lnbmVk
IGNvcmUuZWxmLnNpZ25lZAo+ICsKPiArQGVuZCBncm91cAo+ICtAZW5kIGV4YW1wbGUKPiArQGl0
ZW0gU2lnbmluZyBhIEdSVUIgaW1hZ2UgdXNpbmcgbW9yZSB0aGFuIG9uZSBzaWduZXIga2V5LiBU
aGUgZ3J1YjEua2V5IGFuZAo+ICtncnViMi5rZXkgYXJlIHByaXZhdGUga2V5cyB1c2VkIGZvciBH
UlVCIHNpZ25pbmcsIGdydWIxLmRlciBhbmQgZ3J1YjIuZGVyCj4gK2FyZSBjb3JyZXNwb25kaW5n
IHB1YmxpYyBrZXlzIChjZXJ0aWZpY2F0ZXMpIHVzZWQgZm9yIEdSVUIgc2lnbmF0dXJlIHZlcmlm
aWNhdGlvbi4KPiArVGhlIGtlcm5lbDEuZGVyIGFuZCBrZXJuZWwyLmRlciBhcmUgeW91ciBwdWJs
aWMga2V5cyAoY2VydGlmaWNhdGVzKSB1c2VkIGZvcgo+ICtrZXJuZWwgc2lnbmF0dXJlIHZlcmlm
aWNhdGlvbi4KPiArQGV4YW1wbGUKPiArQGdyb3VwCj4gKyMgR2VuZXJhdGUgYSBzaWduYXR1cmUg
Ynkgc2lnbmluZyAvZGV2L251bGwuCj4gKwo+ICtvcGVuc3NsIGNtcyAtc2lnbiAtYmluYXJ5IC1u
b2NlcnRzIC1pbiAvZGV2L251bGwgLXNpZ25lciBcCj4gKyAgZ3J1YjEuZGVyIC1pbmtleSBncnVi
MS5rZXkgLXNpZ25lciBncnViMi5kZXIgLWlua2V5IGdydWIyLmtleSBcCj4gKyAgLW91dCAuL2Vt
cHR5LnA3cyAtb3V0Zm9ybSBERVIgLW5vYXR0ciAtbWQgc2hhMjU2Cj4gKwo+ICsjIFRvIGJlIGFi
bGUgdG8gZGV0ZXJtaW5lIHRoZSBzaXplIG9mIGFuIGFwcGVuZGVkIHNpZ25hdHVyZSwgc2lnbiBh
bgo+ICsjIGVtcHR5IGZpbGUgKC9kZXYvbnVsbCkgdG8gd2hpY2ggYSBzaWduYXR1cmUgd2lsbCBi
ZSBhcHBlbmRlZCB0by4KPiArCj4gK3NpZ24tZmlsZSAtcyAuL2VtcHR5LnA3cyBzaGEyNTYgL2Rl
di9udWxsIC9kZXYvbnVsbCAuL2VtcHR5LnNpZwo+ICsKPiArIyBCdWlsZCBhIEdSVUIgaW1hZ2Ug
Zm9yIHRoZSBzaWduYXR1cmUuCj4gKwo+ICtncnViLW1raW1hZ2UgLU8gcG93ZXJwYy1pZWVlMTI3
NSAtbyBjb3JlLmVsZi51bnNpZ25lZCAteCBrZXJuZWwxLmRlciBcCj4gKyAga2VybmVsMi5kZXIg
LXAgL2dydWIgLS1hcHBlbmRlZC1zaWduYXR1cmUtc2l6ZSAkKHN0YXQgLWMgJyVzJyAuL2VtcHR5
LnNpZykgXAo+ICsgIC0tbW9kdWxlcz0iYXBwZW5kZWRzaWcgLi4uIiAuLi4KPiArCj4gKyMgUmVt
b3ZlIHRoZSBzaWduYXR1cmUgZmlsZXMuCj4gKwo+ICtybSAuL2VtcHR5LnNpZyAuL2VtcHR5LnA3
cwo+ICsKPiArIyBHZW5lcmF0ZSBhIHJhdyBzaWduYXR1cmUgZm9yIEdSVUIgaW1hZ2Ugc2lnbmlu
ZyB1c2luZyBPcGVuU1NMLgo+ICsKPiArb3BlbnNzbCBjbXMgLXNpZ24gLWJpbmFyeSAtbm9jZXJ0
cyAtaW4gY29yZS5lbGYudW5zaWduZWQgLXNpZ25lciBcCj4gKyAgZ3J1YjEuZGVyIC1pbmtleSBn
cnViMS5rZXkgLXNpZ25lciBncnViMi5kZXIgLWlua2V5IGdydWIyLmtleSBcCj4gKyAgLW91dCBj
b3JlLnA3cyAtb3V0Zm9ybSBERVIgLW5vYXR0ciAtbWQgc2hhMjU2Cj4gKwo+ICsjIFNpZ24gYSBH
UlVCIGltYWdlIHRvIGdldCBhbiBpbWFnZSBmaWxlIHdpdGggYW4gYXBwZW5kZWQgc2lnbmF0dXJl
Lgo+ICsKPiArc2lnbi1maWxlIC1zIGNvcmUucDdzIHNoYTI1NiAvZGV2L251bGwgY29yZS5lbGYu
dW5zaWduZWQgY29yZS5lbGYuc2lnbmVkCj4gKwo+ICtAZW5kIGdyb3VwCj4gK0BlbmQgZXhhbXBs
ZQo+ICtAaXRlbSBEb24ndCBmb3JnZXQgdG8gaW5zdGFsbCB0aGUgc2lnbmVkIGltYWdlIGFzIHJl
cXVpcmVkCj4gKyhlLmcuIG9uIHBvd2VycGMtaWVlZTEyNzUsIHRvIHRoZSBQUmVQIHBhcnRpdGlv
bikuCj4gK0BleGFtcGxlCj4gK0Bncm91cAo+ICsjIEluc3RhbGwgc2lnbmVkIEdSVUIgaW1hZ2Ug
dG8gdGhlIFBSZVAgcGFydGl0aW9uIG9uIHBvd2VycGMtaWVlZTEyNzUKPiArCj4gK2RkIGlmPWNv
cmUuZWxmLnNpZ25lZCBvZj0vZGV2L3NkYTEKPiArCj4gK0BlbmQgZ3JvdXAKPiArQGVuZCBleGFt
cGxlCj4gK0BlbmQgaXRlbWl6ZQo+ICsKPiArQXMgd2l0aCBVRUZJIHNlY3VyZSBib290LCBpdCBp
cyBuZWNlc3NhcnkgdG8gYnVpbGQtaW4gdGhlIHJlcXVpcmVkIG1vZHVsZXMsCj4gK29yIHNpZ24g
dGhlbSBpZiB0aGV5IGFyZSBub3QgcGFydCBvZiB0aGUgR1JVQiBpbWFnZS4KPiArCj4gICBAbm9k
ZSBQbGF0Zm9ybSBsaW1pdGF0aW9ucwo+ICAgQGNoYXB0ZXIgUGxhdGZvcm0gbGltaXRhdGlvbnMK
PiAgIAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
