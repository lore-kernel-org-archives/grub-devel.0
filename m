Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 09D23E7718F
	for <grub-devel@archiver.kernel.org>; Fri, 27 Dec 2024 15:01:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tRBpa-0004kf-Ho; Fri, 27 Dec 2024 10:00:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tRBpY-0004kO-Sd
 for grub-devel@gnu.org; Fri, 27 Dec 2024 10:00:48 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tRBpX-0007bo-Ai
 for grub-devel@gnu.org; Fri, 27 Dec 2024 10:00:48 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 4BR85ldj004264;
 Fri, 27 Dec 2024 15:00:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=a7CheY
 olRszHbTZYXCAsMgrcVisyy+aqWNk0XLVOnPw=; b=TkzEw8ocz1Go9Y3P3IaZ2H
 S2afGqwvHSgANS+0Vkctr2GmouFjUAYEi1H//fK3HXbff6I29fr0rWX7Z6XmM8Xb
 1OqiIk/HZxhtOEhAqYbhGssqVfx6yQEmHuEGffdl8kEQ6BlvNbAGMuF10CPQNCsJ
 Adeb/WTzLvPG6nTUxCLFRPqnCD++Zt9lazIPF2RVkw+pisuw9pSDo2LA5oGGgi0x
 mGZJpM2Fk3VIYxlHT7bzcViOwoGAsiAF8TLMoKgL5OFcCh9k5rs4P0kcmhsdH6L8
 actbM1MSgjPDx08o1rgOJSkq355kTJaB6Use6VLXZYLnPwoRcSbYDKatSbhNnM9A
 ==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 43sre2h854-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 27 Dec 2024 15:00:42 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 4BREuOxR002068;
 Fri, 27 Dec 2024 15:00:41 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 43pa7k5y8k-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 27 Dec 2024 15:00:41 +0000
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com
 [10.241.53.101])
 by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 4BRF0eT537159216
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 27 Dec 2024 15:00:40 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 18DC758066;
 Fri, 27 Dec 2024 15:00:40 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 89ADB5805A;
 Fri, 27 Dec 2024 15:00:39 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 27 Dec 2024 15:00:39 +0000 (GMT)
Message-ID: <fba40729-e85c-4169-8094-0a7cefed4860@linux.ibm.com>
Date: Fri, 27 Dec 2024 10:00:39 -0500
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 02/21] docs/grub: Document signing grub under UEFI
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>, grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, avnish@linux.ibm.com,
 nayna@linux.ibm.com, ssrish@linux.ibm.com
References: <20241218145647.1390837-1-sudhakar@linux.ibm.com>
 <20241218145647.1390837-3-sudhakar@linux.ibm.com>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20241218145647.1390837-3-sudhakar@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: vo38-vlx4q38rtgvxj7uW0hbIAeDwAqW
X-Proofpoint-GUID: vo38-vlx4q38rtgvxj7uW0hbIAeDwAqW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-15_01,2024-10-11_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0
 lowpriorityscore=0 malwarescore=0 mlxlogscore=999 adultscore=0 spamscore=0
 impostorscore=0 bulkscore=0 phishscore=0 clxscore=1011 priorityscore=1501
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2411120000 definitions=main-2412270127
Received-SPF: pass client-ip=148.163.158.5; envelope-from=stefanb@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=-0.001, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

CgpPbiAxMi8xOC8yNCA5OjU2IEFNLCBTdWRoYWthciBLdXBwdXNhbXkgd3JvdGU6Cj4gRnJvbTog
RGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+Cj4gCj4gQmVmb3JlIGFkZGluZyBpbmZvcm1h
dGlvbiBhYm91dCBob3cgZ3J1YiBpcyBzaWduZWQgd2l0aCBhbiBhcHBlbmRlZAo+IHNpZ25hdHVy
ZSBzY2hlbWUsIGl0J3Mgd29ydGggYWRkaW5nIHNvbWUgaW5mb3JtYXRpb24gYWJvdXQgaG93IGl0
Cj4gY2FuIGN1cnJlbnRseSBiZSBzaWduZWQgZm9yIFVFRkkuCj4gCj4gU2lnbmVkLW9mZi1ieTog
RGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+Cj4gU2lnbmVkLW9mZi1ieTogU3VkaGFrYXIg
S3VwcHVzYW15IDxzdWRoYWthckBsaW51eC5pYm0uY29tPgo+IC0tLQo+ICAgZG9jcy9ncnViLnRl
eGkgfCAxOCArKysrKysrKysrKysrKysrKy0KPiAgIDEgZmlsZSBjaGFuZ2VkLCAxNyBpbnNlcnRp
b25zKCspLCAxIGRlbGV0aW9uKC0pCj4gCj4gZGlmZiAtLWdpdCBhL2RvY3MvZ3J1Yi50ZXhpIGIv
ZG9jcy9ncnViLnRleGkKPiBpbmRleCAyMDBlNzQ3YWYuLmMwN2Q1ZDBkYyAxMDA2NDQKPiAtLS0g
YS9kb2NzL2dydWIudGV4aQo+ICsrKyBiL2RvY3MvZ3J1Yi50ZXhpCj4gQEAgLTg1NzIsNiArODU3
Miw3IEBAIGVudmlyb25tZW50IHZhcmlhYmxlcyBhbmQgY29tbWFuZHMgYXJlIGxpc3RlZCBpbiB0
aGUgc2FtZSBvcmRlci4KPiAgICogTWVhc3VyZWQgQm9vdDo6ICAgICAgICAgICAgICAgICAgICBN
ZWFzdXJpbmcgYm9vdCBjb21wb25lbnRzCj4gICAqIExvY2tkb3duOjogICAgICAgICAgICAgICAg
ICAgICAgICAgTG9ja2Rvd24gd2hlbiBib290aW5nIG9uIGEgc2VjdXJlIHNldHVwCj4gICAqIFRQ
TTIga2V5IHByb3RlY3Rvcjo6ICAgICAgICAgICAgICAgTWFuYWdpbmcgZGlzayBrZXkgd2l0aCBU
UE0yIGtleSBwcm90ZWN0b3IKPiArKiBTaWduaW5nIEdSVUIgaXRzZWxmOjogICAgICAgICAgICAg
IEVuc3VyaW5nIHRoZSBpbnRlZ3JpdHkgb2YgdGhlIEdSVUIgY29yZSBpbWFnZQo+ICAgQGVuZCBt
ZW51Cj4gICAKPiAgIEBub2RlIEF1dGhlbnRpY2F0aW9uIGFuZCBhdXRob3Jpc2F0aW9uCj4gQEAg
LTg2NTIsNyArODY1Myw3IEBAIGNvbW1hbmRzLgo+ICAgCj4gICBHUlVCJ3MgQGZpbGV7Y29yZS5p
bWd9IGNhbiBvcHRpb25hbGx5IHByb3ZpZGUgZW5mb3JjZW1lbnQgdGhhdCBhbGwgZmlsZXMKPiAg
IHN1YnNlcXVlbnRseSByZWFkIGZyb20gZGlzayBhcmUgY292ZXJlZCBieSBhIHZhbGlkIGRpZ2l0
YWwgc2lnbmF0dXJlLgo+IC1UaGlzIGRvY3VtZW50IGRvZXMgQHN0cm9uZ3tub3R9IGNvdmVyIGhv
dyB0byBlbnN1cmUgdGhhdCB5b3VyCj4gK1RoaXMgc2VjdGlvbiBkb2VzIEBzdHJvbmd7bm90fSBj
b3ZlciBob3cgdG8gZW5zdXJlIHRoYXQgeW91cgo+ICAgcGxhdGZvcm0ncyBmaXJtd2FyZSAoZS5n
LiwgQ29yZWJvb3QpIHZhbGlkYXRlcyBAZmlsZXtjb3JlLmltZ30uCj4gICAKPiAgIElmIGVudmly
b25tZW50IHZhcmlhYmxlIEBjb2Rle2NoZWNrX3NpZ25hdHVyZXN9Cj4gQEAgLTkxMTksNiArOTEy
MCwyMSBAQCBjb21tYW5kIHRocm91Z2ggdGhlIHN3dHBtIGNvbnRyb2wgY2hhbm5lbC4KPiAgICMg
QGtiZHtzd3RwbV9pb2N0bCAtcyAtLXVuaXggc3d0cG0tc3RhdGUvY3RybH0KPiAgIEBlbmQgZXhh
bXBsZQo+ICAgCj4gK0Bub2RlIFNpZ25pbmcgR1JVQiBpdHNlbGYKPiArQHNlY3Rpb24gU2lnbmlu
ZyBHUlVCIGl0c2VsZgo+ICtUbyBlbnN1cmUgYSBjb21wbGV0ZSBzZWN1cmUtYm9vdCBjaGFpbiwg
dGhlcmUgbXVzdCBiZSBhIHdheSBmb3IgdGhlIGNvZGUgdGhhdAo+ICtsb2FkcyBHUlVCIHRvIHZl
cmlmeSB0aGUgaW50ZWdyaXR5IG9mIHRoZSBjb3JlIGltYWdlLgo+ICtUaGlzIGlzIHVsdGltYXRl
bHkgcGxhdGZvcm0tc3BlY2lmaWMgYW5kIGluZGl2aWR1YWwgcGxhdGZvcm1zIGNhbiBkZWZpbmUg
dGhlaXIKPiArb3duIG1lY2hhbmlzbXMuIEhvd2V2ZXIsIHRoZXJlIGFyZSBnZW5lcmFsLXB1cnBv
c2UgbWVjaGFuaXNtcyB0aGF0IGNhbiBiZSB1c2VkCj4gK3dpdGggR1JVQi4KPiArQHNlY3Rpb24g
U2lnbmluZyBHUlVCIGZvciBVRUZJIHNlY3VyZSBib290Cj4gK09uIFVFRkkgcGxhdGZvcm1zLCBA
ZmlsZXtjb3JlLmltZ30gaXMgYSBQRSBiaW5hcnkuIFRoZXJlZm9yZSwgaXQgY2FuIGJlIHNpZ25l
ZAo+ICt3aXRoIGEgdG9vbCBzdWNoIGFzIEBjb21tYW5ke3Blc2lnbn0gb3IgQGNvbW1hbmR7c2Jz
aWdufS4gUmVmZXIgdG8gdGhlCj4gK3N1Z2dlc3Rpb25zIGluIEBweHJlZntVRUZJIHNlY3VyZSBi
b290IGFuZCBzaGltfSB0byBlbnN1cmUgdGhhdCB0aGUgZmluYWwKPiAraW1hZ2Ugd29ya3MgdW5k
ZXIgVUVGSSBzZWN1cmUgYm9vdCBhbmQgY2FuIG1haW50YWluIHRoZSBzZWN1cmUtYm9vdCBjaGFp
bi4gSXQKPiArd2lsbCBhbHNvIGJlIG5lY2Vzc2FyeSB0byBlbnJvbCB0aGUgcHVibGljIGtleSB1
c2VkIGludG8gYSByZWxldmFudCBmaXJtd2FyZQoKcy9lbnJvbC9lbnJvbGwKCj4gK2tleSBkYXRh
YmFzZS4KPiArCj4gICBAbm9kZSBQbGF0Zm9ybSBsaW1pdGF0aW9ucwo+ICAgQGNoYXB0ZXIgUGxh
dGZvcm0gbGltaXRhdGlvbnMKPiAgIAoKV2l0aCBuaXQgZml4ZWQ6ClJldmlld2VkLWJ5OiBTdGVm
YW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4LmlibS5jb20+CgoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1k
ZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwK
