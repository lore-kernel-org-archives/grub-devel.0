Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5D555C67861
	for <grub-devel@archiver.kernel.org>; Tue,  9 Apr 2024 15:33:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ruDTI-0002kK-7z; Tue, 09 Apr 2024 11:33:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1ruDTB-0002i2-IM
 for grub-devel@gnu.org; Tue, 09 Apr 2024 11:33:09 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1ruDT1-0004FD-2r
 for grub-devel@gnu.org; Tue, 09 Apr 2024 11:33:09 -0400
Received: from pps.filterd (m0353727.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 439FUBDb009098; Tue, 9 Apr 2024 15:32:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=message-id : date :
 mime-version : subject : to : cc : references : from : in-reply-to :
 content-type : content-transfer-encoding; s=pp1;
 bh=6u+OG478Oe6MvdTkGiStgm0e/DSAL3T4oNArpcLVTwE=;
 b=AE033yWGNkw1nY3XC8CAzE1guQtfAC3Z/alYJS+axPwqvB2BN2/TBebSnEPydVKyAwKp
 VwPaLqBAlw4P/IcKFaFPsDyod69aZ9Wv9Zu9lXX/kJAG2uMQxJ94UoKnIea0w+q0Bj/Z
 96Uv73D4rjL12pVu+SUx/dgAeZwwzsBycDSik1+LhpHce6JjcJ031Jh8gMp8cyHuUi3S
 0bpRPQPyy0JJndGGjjXLGKFxdQZJCGUa/Ff7zlCh/KAh8R8opr9MPF9y6Yx+o8LR8m6t
 QopGGf4xW6E6/O60mPNUROH2uA0Irne/Fc3hYzvAv/0f/rqXgdU2DGZnb/Era/C8MM85 /Q== 
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3xd8c8008v-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 09 Apr 2024 15:32:52 +0000
Received: from m0353727.ppops.net (m0353727.ppops.net [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 439FWpJX015221;
 Tue, 9 Apr 2024 15:32:51 GMT
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3xd8c8008r-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 09 Apr 2024 15:32:51 +0000
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 439FBKbc029940; Tue, 9 Apr 2024 15:32:50 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3xbj7m6xe7-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 09 Apr 2024 15:32:50 +0000
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com
 [10.39.53.228])
 by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 439FWmV663176986
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 9 Apr 2024 15:32:50 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 0C46D58063;
 Tue,  9 Apr 2024 15:32:48 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 4DC2D58059;
 Tue,  9 Apr 2024 15:32:46 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Tue,  9 Apr 2024 15:32:46 +0000 (GMT)
Message-ID: <d424756b-86a1-47d9-8064-dbcf904891ee@linux.ibm.com>
Date: Tue, 9 Apr 2024 11:32:44 -0400
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 10/20] tpm2: Add TPM Software Stack (TSS)
Content-Language: en-US
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com,
 jaredz@redhat.com, development@efficientek.com, jejb@linux.ibm.com,
 mchang@suse.com, patrick.colp@oracle.com
References: <20240409083052.27390-1-glin@suse.com>
 <20240409083052.27390-11-glin@suse.com>
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20240409083052.27390-11-glin@suse.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: 8svJz_S8Zga1RqJTy_7vs2bJwmjavGG4
X-Proofpoint-GUID: Lo0xpWnZwM9auHfojhcPMnGok5HxXEzo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.1011,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2024-04-09_10,2024-04-09_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0
 impostorscore=0 bulkscore=0 malwarescore=0 phishscore=0 suspectscore=0
 adultscore=0 spamscore=0 mlxlogscore=999 clxscore=1011 priorityscore=1501
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2404010000 definitions=main-2404090101
Received-SPF: pass client-ip=148.163.156.1; envelope-from=stefanb@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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

CgpPbiA0LzkvMjQgMDQ6MzAsIEdhcnkgTGluIHZpYSBHcnViLWRldmVsIHdyb3RlOgo+IEZyb206
IEhlcm5hbiBHYXR0YSA8aGVnYXR0YUBsaW51eC5taWNyb3NvZnQuY29tPgo+IAo+IEEgVHJ1c3Rl
ZCBQbGF0Zm9ybSBNb2R1bGUgKFRQTSkgU29mdHdhcmUgU3RhY2sgKFRTUykgcHJvdmlkZXMgbG9n
aWMgdG8KPiBjb21wb3NlLCBzdWJtaXQsIGFuZCBwYXJzZSBUUE0gY29tbWFuZHMgYW5kIHJlc3Bv
bnNlcy4KPiAKPiBBIGxpbWl0ZWQgbnVtYmVyIG9mIFRQTSBjb21tYW5kcyBtYXkgYmUgYWNjZXNz
ZWQgdmlhIHRoZSBFRkkgVENHMgo+IHByb3RvY29sLiBUaGlzIHByb3RvY29sIGV4cG9zZXMgZnVu
Y3Rpb25hbGl0eSB0aGF0IGlzIHByaW1hcmlseSBnZWFyZWQKPiB0b3dhcmQgVFBNIHVzYWdlIHdp
dGhpbiB0aGUgY29udGV4dCBvZiBTZWN1cmUgQm9vdC4gRm9yIGFsbCBvdGhlciBUUE0KPiBjb21t
YW5kcywgaG93ZXZlciwgc3VjaCBhcyBzZWFsaW5nIGFuZCB1bnNlYWxpbmcsIHRoaXMgcHJvdG9j
b2wgZG9lcyBub3QKPiBwcm92aWRlIGFueSBoZWxwLCB3aXRoIHRoZSBleGNlcHRpb24gb2YgcGFz
c3Rocm91Z2ggY29tbWFuZCBzdWJtaXNzaW9uLgo+IAo+IFRoZSBTdWJtaXRDb21tYW5kIG1ldGhv
ZCBhbGxvd3MgYSBjYWxsZXIgdG8gc2VuZCByYXcgY29tbWFuZHMgdG8gdGhlCj4gc3lzdGVtJ3Mg
VFBNIGFuZCB0byByZWNlaXZlIHRoZSBjb3JyZXNwb25kaW5nIHJlc3BvbnNlLiBUaGVzZQo+IGNv
bW1hbmQvcmVzcG9uc2UgcGFpcnMgYXJlIGZvcm1hdHRlZCB1c2luZyB0aGUgVFBNIHdpcmUgcHJv
dG9jb2wuIFRvCj4gY29uc3RydWN0IGNvbW1hbmRzIGluIHRoaXMgd2F5LCBhbmQgdG8gcGFyc2Ug
dGhlIFRQTSdzIHJlc3BvbnNlLCBpdCBpcwo+IG5lY2Vzc2FyeSB0bywgZmlyc3QsIHBvc3Nlc3Mg
a25vd2xlZGdlIG9mIHRoZSB2YXJpb3VzIFRQTSBzdHJ1Y3R1cmVzLCBhbmQsCj4gc2Vjb25kLCBv
ZiB0aGUgVFBNIHdpcmUgcHJvdG9jb2wgaXRzZWxmLgo+IAo+IEFzIHN1Y2gsIHRoaXMgcGF0Y2gg
aW5jbHVkZXMgYSBzZXQgb2YgaGVhZGVyIGZpbGVzIHRoYXQgZGVmaW5lIHRoZQo+IG5lY2Vzc2Fy
eSBUUE0gc3RydWN0dXJlcyBhbmQgVFNTIGZ1bmN0aW9ucywgaW1wbGVtZW50YXRpb25zIG9mIHZh
cmlvdXMKPiBUUE0yXyogZnVuY3Rpb25zIChpbnZlbnRvcmllZCBiZWxvdyksIGFuZCBsb2dpYyB0
byB3cml0ZSBhbmQgcmVhZCBjb21tYW5kCj4gYW5kIHJlc3BvbnNlIGJ1ZmZlcnMsIHJlc3BlY3Rp
dmVseSwgdXNpbmcgdGhlIFRQTSB3aXJlIHByb3RvY29sLgo+IAo+IEZ1bmN0aW9uczogVFBNMl9D
cmVhdGUsIFRQTTJfQ3JlYXRlUHJpbWFyeSwgVFBNMl9FdmljdENvbnRyb2wsCj4gVFBNMl9GbHVz
aENvbnRleHQsIFRQTTJfTG9hZCwgVFBNMl9QQ1JfUmVhZCwgVFBNMl9Qb2xpY3lHZXREaWdlc3Qs
Cj4gVFBNMl9Qb2xpY3lQQ1IsIFRQTTJfUmVhZFB1YmxpYywgVFBNMl9TdGFydEF1dGhTZXNzaW9u
LCBUUE0yX1Vuc2VhbCwKPiBUUE0yX0xvYWRFeHRlcm5hbCwgVFBNMl9IYXNoU2VxdWVuY2VTdGFy
dCwgVFBNMl9TZXF1ZW5jZVVwZGF0ZSwKPiBUUE0yX1NlcXVlbmNlQ29tcGxldGUsIFRQTTJfSGFz
aCwgVFBNMl9WZXJpZnlTaWduYXR1cmUsCj4gVFBNMl9Qb2xpY3lBdXRob3JpemUsIFRQTTJfVGVz
dFBhcm1zCj4gCj4gU2lnbmVkLW9mZi1ieTogSGVybmFuIEdhdHRhIDxoZWdhdHRhQGxpbnV4Lm1p
Y3Jvc29mdC5jb20+Cj4gU2lnbmVkLW9mZi1ieTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+Cj4g
LS0tCj4gICBncnViLWNvcmUvdHBtMi9idWZmZXIuYyAgICAgICAgICAgICAgICB8ICAxNDUgKysr
Cj4gICBncnViLWNvcmUvdHBtMi9tdS5jICAgICAgICAgICAgICAgICAgICB8IDExNTAgKysrKysr
KysrKysrKysrKysrKysrKwo+ICAgZ3J1Yi1jb3JlL3RwbTIvdGNnMi5jICAgICAgICAgICAgICAg
ICAgfCAgMTQzICsrKwo+ICAgZ3J1Yi1jb3JlL3RwbTIvdHBtMi5jICAgICAgICAgICAgICAgICAg
fCAxMjIxICsrKysrKysrKysrKysrKysrKysrKysrKwoKQXBhcnQgZnJvbSB0aGF0IHRoaXMgaXMg
J2EgbG90JyAoYW5kIG1heWJlIG1vcmUgY29tcGxldGUgdGhhbiBpdCBuZWVkcyAKdG8gYmUpIHRo
ZSBvbmx5IHRoaW5nIHRoYXQgY291Z2h0IG15IGF0dGVudGlvbiB3YXMgdGhhdCBtb3N0IHRpbWVz
IHlvdSAKaGF2ZSBhIGRlZmF1bHQ6IGhhbmRsZXIgaW4gYSBjYXNlIHN0YXRlbWVudHMsIG9jY2Fz
aW9uYWxseSBpdCdzIG1pc3NpbmcuIApNYXliZSB5b3Ugc2hvdWxkIGFkZCBzb21lIG1pc3Npbmcg
ZGVmYXVsdDogaGFuZGxlcnMuCgpBbHNvLCBTeW5vcHNpcyBzaG91bGQgZXh0ZW5kIENvdmVyaXR5
IHRvIHByb3ZpZGUgUmV2aWV3ZWQtYnkncyA6LSkuCgogICAgIFN0ZWZhbgoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
