Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8B80DCAC5B8
	for <grub-devel@archiver.kernel.org>; Thu,  2 Oct 2025 14:17:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v4K6o-0003SS-Uh; Thu, 02 Oct 2025 10:16:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1v4K6K-0003N2-D4
 for grub-devel@gnu.org; Thu, 02 Oct 2025 10:16:09 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1v4K68-0002TD-Kd
 for grub-devel@gnu.org; Thu, 02 Oct 2025 10:16:07 -0400
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 592CKdnh021593;
 Thu, 2 Oct 2025 14:15:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=mfh01w
 SeMqnHzTtjBFx7F3gRoh8OPsCcrCWJSAynckE=; b=fVmD+9Rm05B6NWt90/U6Fe
 Grw0FdNnuqF8nI0qvHN4w/ZYi4G6YN34V+RTsIlPKCv/1GBDAo7UcuT8zbZk1DTn
 4+8OErxt3mSg6FiIgDk92CO/Qo4hHx4fX+Z68g9Ju1YXmtcu0M8uC+l5pFGHKbXD
 YmM/8WElzdwcrEzQlZ0MBkLwIzDtPcdl0TyovqR71Z4KQB8KVycKEsEUiWXLZu2X
 x4J/8BuEhxnF0FWjb534UcL08qiSmg1QO/dI/yHLZI43x6s3JxEMxGM6PyQ5/l1R
 8/EEn8jzRmtf9HktdYRKJVNWWZd0QPKeDLirWnaXPWph8P7OfYJyMeWieSSKps0g
 ==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 49e7e7nyhn-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 02 Oct 2025 14:15:47 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 592DGa5r007285;
 Thu, 2 Oct 2025 14:15:46 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 49eurk67vt-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 02 Oct 2025 14:15:46 +0000
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 592EFXrM3998344
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 2 Oct 2025 14:15:33 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 5DB5958056;
 Thu,  2 Oct 2025 14:15:44 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D2F125803F;
 Thu,  2 Oct 2025 14:15:39 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Thu,  2 Oct 2025 14:15:39 +0000 (GMT)
Message-ID: <944ba783-9fa0-44c1-bd0c-bb5e140cbd48@linux.ibm.com>
Date: Thu, 2 Oct 2025 10:15:39 -0400
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v14 19/20] docs/grub: Document signing GRUB with an
 appended signature
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>, grub-devel@gnu.org
References: <20251002123118.29276-1-sudhakar@linux.ibm.com>
 <20251002123118.29276-20-sudhakar@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <20251002123118.29276-20-sudhakar@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: rTSHaXeKHbc_dzLkWp4aREOpIEx8zS2Z
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwOTI3MDAyMCBTYWx0ZWRfX7LoGG/Ugpq/Z
 Rrv1o3CtAGAaWBIeveykR9o9HTvrclsPAQKxK+JWeUEp5JE/cscCRt8JdaYYL24cP7iN4ZvmuIz
 U9eE1f5bgLPgU7ljOOeosmpvwcK8X50nF/oRHpAvRDI4d9fLHKypEmO4M8wC14qqdIcQnWOxJv1
 PA3hGBeOk6E4oallLeyJKvupwoTUFTmg4xZ8JCv4SUfr+uU6yRZOrAa3Z2PnrUCQVrVju/ms4GD
 SGP99uW0ix0aNv3lSzy+ydfZTfHSwdu8tbZyApNjAPLkYHIb2uDJLsIEx5SOHaF/UlHJY44Li4v
 FJwXFnj3WZ965hcuQvKJTDhkUXo+TzjI86Jp3r+SImkipoRmksyd5d6uph+PLx2TkxxhkuoJQ3Q
 ojjhWZdBO5Ma23r6/LtjkkulxMzPlQ==
X-Proofpoint-GUID: rTSHaXeKHbc_dzLkWp4aREOpIEx8zS2Z
X-Authority-Analysis: v=2.4 cv=Jvj8bc4C c=1 sm=1 tr=0 ts=68de8913 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=x6icFKpwvdMA:10 a=JuTF4qcAAAAA:8 a=VnNF1IyMAAAA:8
 a=yPCof4ZbAAAA:8 a=rvSE83EJhlfkSEH7NXgA:9 a=QEXdDO2ut3YA:10
 a=WlT8qwTXB_Kj6um4hl3b:22 a=cPQSjfK2_nFv0Q5t_7PE:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-02_05,2025-10-02_03,2025-03-28_01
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
From: Stefan Berger via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Stefan Berger <stefanb@linux.ibm.com>, dja@axtens.net,
 jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 mlewando@redhat.com, avnish@linux.ibm.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com, sridharm@linux.ibm.com,
 Daniel Kiper <daniel.kiper@oracle.com>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

CgpPbiAxMC8yLzI1IDg6MzEgQU0sIFN1ZGhha2FyIEt1cHB1c2FteSB3cm90ZToKPiBTaWduaW5n
IEdSVUIgZm9yIGZpcm13YXJlIHRoYXQgdmVyaWZpZXMgYW4gYXBwZW5kZWQgc2lnbmF0dXJlIGlz
IGEKPiBiaXQgZmlkZGx5LiBJIGRvbid0IHdhbnQgcGVvcGxlIHRvIGhhdmUgdG8gZmlndXJlIGl0
IG91dCBmcm9tIHNjcmF0Y2gKPiBzbyBkb2N1bWVudCBpdCBoZXJlLgo+IAo+IFNpZ25lZC1vZmYt
Ynk6IERhbmllbCBBeHRlbnMgPGRqYUBheHRlbnMubmV0Pgo+IFNpZ25lZC1vZmYtYnk6IFN1ZGhh
a2FyIEt1cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4KPiBSZXZpZXdlZC1ieTogQXZu
aXNoIENob3VoYW4gPGF2bmlzaEBsaW51eC5pYm0uY29tPgo+IFJldmlld2VkLWJ5OiBEYW5pZWwg
S2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgo+IC0tLQo+ICAgZG9jcy9ncnViLnRleGkg
fCA5NCArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKwo+
ICAgMSBmaWxlIGNoYW5nZWQsIDk0IGluc2VydGlvbnMoKykKPiAKPiBkaWZmIC0tZ2l0IGEvZG9j
cy9ncnViLnRleGkgYi9kb2NzL2dydWIudGV4aQo+IGluZGV4IDM1ODk3NWZjOC4uYjg3YTMyZWE5
IDEwMDY0NAo+IC0tLSBhL2RvY3MvZ3J1Yi50ZXhpCj4gKysrIGIvZG9jcy9ncnViLnRleGkKPiBA
QCAtOTYxMSw2ICs5NjExLDEwMCBAQCBpbWFnZSB3b3JrcyB1bmRlciBVRUZJIHNlY3VyZSBib290
IGFuZCBjYW4gbWFpbnRhaW4gdGhlIHNlY3VyZS1ib290IGNoYWluLiBJdAo+ICAgd2lsbCBhbHNv
IGJlIG5lY2Vzc2FyeSB0byBlbnJvbGwgdGhlIHB1YmxpYyBrZXkgdXNlZCBpbnRvIGEgcmVsZXZh
bnQgZmlybXdhcmUKPiAgIGtleSBkYXRhYmFzZS4KPiAgIAo+ICtAc2VjdGlvbiBTaWduaW5nIEdS
VUIgd2l0aCBhbiBhcHBlbmRlZCBzaWduYXR1cmUKPiArVGhlIEBmaWxle2NvcmUuZWxmfSBpdHNl
bGYgY2FuIGJlIHNpZ25lZCB3aXRoIGEgTGludXgga2VybmVsIG1vZHVsZS1zdHlsZQo+ICthcHBl
bmRlZCBzaWduYXR1cmUgKEBweHJlZntVc2luZyBhcHBlbmRlZCBzaWduYXR1cmVzfSkuCj4gK1Rv
IHN1cHBvcnQgSUVFRTEyNzUgcGxhdGZvcm1zIHdoZXJlIHRoZSBib290IGltYWdlIGlzIG9mdGVu
IGxvYWRlZCBkaXJlY3RseQo+ICtmcm9tIGEgZGlzayBwYXJ0aXRpb24gcmF0aGVyIHRoYW4gZnJv
bSBhIGZpbGUgc3lzdGVtLCB0aGUgQGZpbGV7Y29yZS5lbGZ9Cj4gK2NhbiBzcGVjaWZ5IHRoZSBz
aXplIGFuZCBsb2NhdGlvbiBvZiB0aGUgYXBwZW5kZWQgc2lnbmF0dXJlIHdpdGggYW4gRUxGCj4g
K05vdGUgYWRkZWQgYnkgQGNvbW1hbmR7Z3J1Yi1pbnN0YWxsfSBvciBAY29tbWFuZHtncnViLW1r
aW1hZ2V9Lgo+ICtBbiBpbWFnZSBjYW4gYmUgc2lnbmVkIHRoaXMgd2F5IHVzaW5nIHRoZSBAY29t
bWFuZHtzaWduLWZpbGV9IGNvbW1hbmQgZnJvbQo+ICt0aGUgTGludXgga2VybmVsOgo+ICsKPiAr
QGl0ZW1pemUKPiArQGl0ZW0gU2lnbmluZyBhIEdSVUIgaW1hZ2UgdXNpbmcgYSBzaW5nbGUgc2ln
bmVyIGtleS4gVGhlIGdydWIua2V5IGlzIHlvdXIKPiArcHJpdmF0ZSBrZXkgdXNlZCBmb3IgR1JV
QiBzaWduaW5nLCBncnViLmRlciBpcyBhIGNvcnJlc3BvbmRpbmcgcHVibGljIGtleQo+ICsoY2Vy
dGlmaWNhdGUpIHVzZWQgZm9yIEdSVUIgc2lnbmF0dXJlIHZlcmlmaWNhdGlvbiwgYW5kIHRoZSBr
ZXJuZWwuZGVyIGlzCj4gK3lvdXIgcHVibGljIGtleSAoY2VydGlmaWNhdGUpIHVzZWQgZm9yIGtl
cm5lbCBzaWduYXR1cmUgdmVyaWZpY2F0aW9uLgo+ICtAZXhhbXBsZQo+ICtAZ3JvdXAKPiArIyBE
ZXRlcm1pbmUgdGhlIHNpemUgb2YgdGhlIGFwcGVuZGVkIHNpZ25hdHVyZS4gSXQgZGVwZW5kcyBv
biB0aGUKPiArIyBzaWduaW5nIGtleSBhbmQgdGhlIGhhc2ggYWxnb3JpdGhtLgo+ICsjCj4gKyMg
U2lnbmluZyB0aGUgL2Rldi9udWxsIHdpdGggYW4gYXBwZW5kZWQgc2lnbmF0dXJlLgoKTml0OiBS
ZW1vdmUgdGhlICd0aGUnIGJlZm9yZSAvZGV2L251bGwuCgo+ICsKPiArc2lnbi1maWxlIFNIQTI1
NiBncnViLmtleSBncnViLmRlciAvZGV2L251bGwgLi9lbXB0eS5zaWcKPiArCj4gKyMgQnVpbGQg
YSBHUlVCIGltYWdlIGZvciB0aGUgc2lnbmF0dXJlLgo+ICsKPiArZ3J1Yi1ta2ltYWdlIC1PIHBv
d2VycGMtaWVlZTEyNzUgLW8gY29yZS5lbGYudW5zaWduZWQgLXgga2VybmVsLmRlciBcCj4gKyAg
LXAgL2dydWIgLS1hcHBlbmRlZC1zaWduYXR1cmUtc2l6ZSAkKHN0YXQgLWMgJyVzJyAuL2VtcHR5
LnNpZykgXAo+ICsgIC0tbW9kdWxlcz0iYXBwZW5kZWRzaWcgLi4uIiAuLi4KPiArCj4gKyMgUmVt
b3ZlIHRoZSBlbXB0eSBmaWxlLgoKSSB0aGluayB0aGUgZmlsZSBoYXMgbm90IDAgYnl0ZXMgKGVt
cHR5KSBidXQgaGFzIGEgcmVhbCBzaWduYXR1cmUsIHNvIApzYXkgJ1JlbW92ZSB0aGUgc2lnbmF0
dXJlIGZpbGUuJwoKPiArCj4gK3JtIC4vZW1wdHkuc2lnCj4gKwo+ICsjIFNpZ25pbmcgYSBHUlVC
IGltYWdlIHdpdGggYW4gYXBwZW5kZWQgc2lnbmF0dXJlLgo+ICsKPiArc2lnbi1maWxlIFNIQTI1
NiBncnViLmtleSBncnViLmRlciBjb3JlLmVsZi51bnNpZ25lZCBjb3JlLmVsZi5zaWduZWQKPiAr
Cj4gK0BlbmQgZ3JvdXAKPiArQGVuZCBleGFtcGxlCj4gK0BpdGVtIFNpZ25pbmcgYSBHUlVCIGlt
YWdlIHVzaW5nIG1vcmUgdGhhbiBvbmUgc2lnbmVyIGtleS4gVGhlIGdydWIxLmtleSBhbmQKPiAr
Z3J1YjIua2V5IGFyZSBwcml2YXRlIGtleXMgdXNlZCBmb3IgR1JVQiBzaWduaW5nLCBncnViMS5k
ZXIgYW5kIGdydWIyLmRlcgo+ICthcmUgY29ycmVzcG9uZGluZyBwdWJsaWMga2V5cyAoY2VydGlm
aWNhdGVzKSB1c2VkIGZvciBHUlVCIHNpZ25hdHVyZSB2ZXJpZmljYXRpb24uCj4gK1RoZSBrZXJu
ZWwxLmRlciBhbmQga2VybmVsMi5kZXIgYXJlIHlvdXIgcHVibGljIGtleXMgKGNlcnRpZmljYXRl
cykgdXNlZCBmb3IKPiAra2VybmVsIHNpZ25hdHVyZSB2ZXJpZmljYXRpb24uCj4gK0BleGFtcGxl
Cj4gK0Bncm91cAo+ICsjIEdlbmVyYXRlIGEgcmF3IHNpZ25hdHVyZSBmb3IgL2Rldi9udWxsIHNp
Z25pbmcgdXNpbmcgT3BlblNTTC4KCiMgR2VuZXJhdGUgYSBzaWduYXR1cmUgYnkgc2lnbmluZyAv
ZGV2L251bGwuCgo+ICsKPiArb3BlbnNzbCBjbXMgLXNpZ24gLWJpbmFyeSAtbm9jZXJ0cyAtaW4g
L2Rldi9udWxsIC1zaWduZXIgXAo+ICsgIGdydWIxLmRlciAtaW5rZXkgZ3J1YjEua2V5IC1zaWdu
ZXIgZ3J1YjIuZGVyIC1pbmtleSBncnViMi5rZXkgXAo+ICsgIC1vdXQgLi9lbXB0eS5wN3MgLW91
dGZvcm0gREVSIC1ub2F0dHIgLW1kIHNoYTI1Ngo+ICsKPiArIyBTaWduaW5nIHRoZSAvZGV2L251
bGwgd2l0aCBhbiBhcHBlbmRlZCBzaWduYXR1cmUuCgpOaXQ6IFJlbW92ZSB0aGUgJ3RoZScgYmVm
b3JlIC9kZXYvbnVsbC4KCllvdSBhcmUgbm90IHNpZ25pbmcgJ3dpdGgnIGFuIGFwcGVuZGVkIHNp
Z25hdHVyZSBidXQgeW91IHdhbnQgdG8gJ2dldCcgCmFuZCBhcHBlbmRlZCBzaWduYXR1cmUgSSBz
dXBwb3NlLgoKIyBUbyBiZSBhYmxlIHRvIGRldGVybWluZSB0aGUgc2l6ZSBvZiBhbiBhcHBlbmRl
ZCBzaWduYXR1cmUsIHNpZ24gYW4KIyBlbXB0eSBmaWxlICgvZGV2L251bGwpIHRvIHdoaWNoIGEg
c2lnbmF0dXJlIHdpbGwgYmUgYXBwZW5kZWQgdG8uCgoKPiArCj4gK3NpZ24tZmlsZSAtcyAuL2Vt
cHR5LnA3cyBzaGEyNTYgL2Rldi9udWxsIC9kZXYvbnVsbCAuL2VtcHR5LnNpZwo+ICsKPiArIyBC
dWlsZCBhIEdSVUIgaW1hZ2UgZm9yIHRoZSBzaWduYXR1cmUuCj4gKwo+ICtncnViLW1raW1hZ2Ug
LU8gcG93ZXJwYy1pZWVlMTI3NSAtbyBjb3JlLmVsZi51bnNpZ25lZCAteCBrZXJuZWwxLmRlciBc
Cj4gKyAga2VybmVsMi5kZXIgLXAgL2dydWIgLS1hcHBlbmRlZC1zaWduYXR1cmUtc2l6ZSAkKHN0
YXQgLWMgJyVzJyAuL2VtcHR5LnNpZykgXAo+ICsgIC0tbW9kdWxlcz0iYXBwZW5kZWRzaWcgLi4u
IiAuLi4KPiArCj4gKyMgUmVtb3ZlIHRoZSBlbXB0eSBmaWxlcy4KClJlbW92ZSB0aGUgc2lnbmF0
dXJlIGZpbGVzLgoKPiArCj4gK3JtIC4vZW1wdHkuc2lnIC4vZW1wdHkucDdzCj4gKwo+ICsjIEdl
bmVyYXRlIGEgcmF3IHNpZ25hdHVyZSBmb3IgR1JVQiBpbWFnZSBzaWduaW5nIHVzaW5nIE9wZW5T
U0wuCj4gKwo+ICtvcGVuc3NsIGNtcyAtc2lnbiAtYmluYXJ5IC1ub2NlcnRzIC1pbiBjb3JlLmVs
Zi51bnNpZ25lZCAtc2lnbmVyIFwKPiArICBncnViMS5kZXIgLWlua2V5IGdydWIxLmtleSAtc2ln
bmVyIGdydWIyLmRlciAtaW5rZXkgZ3J1YjIua2V5IFwKPiArICAtb3V0IGNvcmUucDdzIC1vdXRm
b3JtIERFUiAtbm9hdHRyIC1tZCBzaGEyNTYKPiArCj4gKyMgU2lnbmluZyBhIEdSVUIgaW1hZ2Ug
d2l0aCBhbiBhcHBlbmRlZCBzaWduYXR1cmUuCgojIFNpZ24gYSBHUlVCIGltYWdlIHRvIGdldCBh
biBpbWFnZSBmaWxlIHdpdGggYW4gYXBwZW5kZWQgc2lnbmF0dXJlLgoKPiArCj4gK3NpZ24tZmls
ZSAtcyBjb3JlLnA3cyBzaGEyNTYgL2Rldi9udWxsIGNvcmUuZWxmLnVuc2lnbmVkIGNvcmUuZWxm
LnNpZ25lZAo+ICsKPiArQGVuZCBncm91cAo+ICtAZW5kIGV4YW1wbGUKPiArQGl0ZW0gRG9uJ3Qg
Zm9yZ2V0IHRvIGluc3RhbGwgdGhlIHNpZ25lZCBpbWFnZSBhcyByZXF1aXJlZAo+ICsoZS5nLiBv
biBwb3dlcnBjLWllZWUxMjc1LCB0byB0aGUgUFJlUCBwYXJ0aXRpb24pLgo+ICtAZXhhbXBsZQo+
ICtAZ3JvdXAKPiArIyBJbnN0YWxsIHNpZ25lZCBHUlVCIGltYWdlIHRvIHRoZSBQUmVQIHBhcnRp
dGlvbiBvbiBwb3dlcnBjLWllZWUxMjc1Cj4gKwo+ICtkZCBpZj1jb3JlLmVsZi5zaWduZWQgb2Y9
L2Rldi9zZGExCj4gKwo+ICtAZW5kIGdyb3VwCj4gK0BlbmQgZXhhbXBsZQo+ICtAZW5kIGl0ZW1p
emUKPiArCj4gK0FzIHdpdGggVUVGSSBzZWN1cmUgYm9vdCwgaXQgaXMgbmVjZXNzYXJ5IHRvIGJ1
aWxkLWluIHRoZSByZXF1aXJlZCBtb2R1bGVzLAo+ICtvciBzaWduIHRoZW0gaWYgdGhleSBhcmUg
bm90IHBhcnQgb2YgdGhlIEdSVUIgaW1hZ2UuCiA+ICs+ICAgQG5vZGUgUGxhdGZvcm0gbGltaXRh
dGlvbnMKPiAgIEBjaGFwdGVyIFBsYXRmb3JtIGxpbWl0YXRpb25zCj4gICAKCgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
