Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 99CCBC4345F
	for <grub-devel@archiver.kernel.org>; Fri, 19 Apr 2024 16:36:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rxrDC-0005Wq-65; Fri, 19 Apr 2024 12:35:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1rxrD9-0005Wc-Qb
 for grub-devel@gnu.org; Fri, 19 Apr 2024 12:35:39 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1rxrD7-0007Hm-Vp
 for grub-devel@gnu.org; Fri, 19 Apr 2024 12:35:39 -0400
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 43JGDMs5014023; Fri, 19 Apr 2024 16:35:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=message-id : date :
 mime-version : subject : to : cc : references : from : in-reply-to :
 content-type : content-transfer-encoding; s=pp1;
 bh=c/XOLFjS2mFNYxweu2qSixnWnoCFMnVyi0EqBNN/yxI=;
 b=GE0xhvWiiRrGQ6AWFUkZK6KrGs5S9v3y/A0OS3jvZrDrYYoNa77jB7O8bek4bjLI6CsB
 pREQ20j5BPlLfobJV9Bsi4GPN/6tXB+bLw3456aL9Q9X5kvxZ08mwv506pih1eo6+jey
 EpA6nHE8Th1FNjYJiksZWXi/BZ87loL8XdtnM0MBGCz0fBn3iaZuFG7EW67xVCpxwnwA
 gdgm5wlRC+K97SaNjUyWeV7VyK/B/XTHiyEWA/QarwQlotJQeR+Ms7517LQd3kQwe162
 ZJ2rddy93tB6YzibNIju95yY9s/VLBYmPPT/jdvMPA5xauyt3TRkz2g0mTqvnQThvyhW yw== 
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3xkuxhg2cf-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 19 Apr 2024 16:35:34 +0000
Received: from m0360072.ppops.net (m0360072.ppops.net [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 43JGWp7Z013245;
 Fri, 19 Apr 2024 16:35:33 GMT
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3xkuxhg2cd-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 19 Apr 2024 16:35:33 +0000
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 43JFTFBh022231; Fri, 19 Apr 2024 16:35:33 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3xkbk94rk0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 19 Apr 2024 16:35:33 +0000
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com
 [10.39.53.228])
 by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 43JGZUSm51446020
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 19 Apr 2024 16:35:32 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 8F5895806C;
 Fri, 19 Apr 2024 16:35:30 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 5BF3258068;
 Fri, 19 Apr 2024 16:35:29 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 19 Apr 2024 16:35:29 +0000 (GMT)
Message-ID: <ecd294be-36f9-4485-b728-6af35a162640@linux.ibm.com>
Date: Fri, 19 Apr 2024 12:35:28 -0400
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v12 10/20] tpm2: Add TPM Software Stack (TSS)
Content-Language: en-US
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com,
 jaredz@redhat.com, development@efficientek.com, jejb@linux.ibm.com,
 mchang@suse.com, patrick.colp@oracle.com
References: <20240419083104.22350-1-glin@suse.com>
 <20240419083104.22350-11-glin@suse.com>
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20240419083104.22350-11-glin@suse.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: 0Cg8hW7cKrBKmPs0w6fNmN4MATnTkN0J
X-Proofpoint-GUID: lsM0Ql5YaG6_snzAl2q94Tj5mEvi8zO2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1011,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2024-04-19_11,2024-04-19_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0
 mlxlogscore=999 spamscore=0 lowpriorityscore=0 malwarescore=0
 priorityscore=1501 adultscore=0 mlxscore=0 impostorscore=0 clxscore=1015
 phishscore=0 bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2404010000 definitions=main-2404190125
Received-SPF: pass client-ip=148.163.158.5; envelope-from=stefanb@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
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

CgpPbiA0LzE5LzI0IDA0OjMwLCBHYXJ5IExpbiB2aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiBGcm9t
OiBIZXJuYW4gR2F0dGEgPGhlZ2F0dGFAbGludXgubWljcm9zb2Z0LmNvbT4KPiAKPiBBIFRydXN0
ZWQgUGxhdGZvcm0gTW9kdWxlIChUUE0pIFNvZnR3YXJlIFN0YWNrIChUU1MpIHByb3ZpZGVzIGxv
Z2ljIHRvCj4gY29tcG9zZSBhbmQgc3VibWl0IFRQTSBjb21tYW5kcyBhbmQgcGFyc2UgcmVwb25z
ZXMuCj4gCj4gQSBsaW1pdGVkIG51bWJlciBvZiBUUE0gY29tbWFuZHMgbWF5IGJlIGFjY2Vzc2Vk
IHZpYSB0aGUgRUZJIFRDRzIKPiBwcm90b2NvbC4gVGhpcyBwcm90b2NvbCBleHBvc2VzIGZ1bmN0
aW9uYWxpdHkgdGhhdCBpcyBwcmltYXJpbHkgZ2VhcmVkCj4gdG93YXJkIFRQTSB1c2FnZSB3aXRo
aW4gdGhlIGNvbnRleHQgb2YgU2VjdXJlIEJvb3QuIEZvciBhbGwgb3RoZXIgVFBNCj4gY29tbWFu
ZHMsIGhvd2V2ZXIsIHN1Y2ggYXMgc2VhbGluZyBhbmQgdW5zZWFsaW5nLCB0aGlzIHByb3RvY29s
IGRvZXMgbm90Cj4gcHJvdmlkZSBhbnkgaGVscCwgd2l0aCB0aGUgZXhjZXB0aW9uIG9mIHBhc3N0
aHJvdWdoIGNvbW1hbmQgc3VibWlzc2lvbi4KPiAKPiBUaGUgU3VibWl0Q29tbWFuZCBtZXRob2Qg
YWxsb3dzIGEgY2FsbGVyIHRvIHNlbmQgcmF3IGNvbW1hbmRzIHRvIHRoZQo+IHN5c3RlbSdzIFRQ
TSBhbmQgdG8gcmVjZWl2ZSB0aGUgY29ycmVzcG9uZGluZyByZXNwb25zZS4gVGhlc2UKPiBjb21t
YW5kL3Jlc3BvbnNlIHBhaXJzIGFyZSBmb3JtYXR0ZWQgdXNpbmcgdGhlIFRQTSB3aXJlIHByb3Rv
Y29sLiBUbwo+IGNvbnN0cnVjdCBjb21tYW5kcyBpbiB0aGlzIHdheSwgYW5kIHRvIHBhcnNlIHRo
ZSBUUE0ncyByZXNwb25zZSwgaXQgaXMKPiBuZWNlc3NhcnkgdG8sIGZpcnN0LCBwb3NzZXNzIGtu
b3dsZWRnZSBvZiB0aGUgdmFyaW91cyBUUE0gc3RydWN0dXJlcywgYW5kLAo+IHNlY29uZCwgb2Yg
dGhlIFRQTSB3aXJlIHByb3RvY29sIGl0c2VsZi4KPiAKPiBBcyBzdWNoLCB0aGlzIHBhdGNoIGlu
Y2x1ZGVzIGEgc2V0IG9mIGhlYWRlciBmaWxlcyB0aGF0IGRlZmluZSB0aGUKPiBuZWNlc3Nhcnkg
VFBNIHN0cnVjdHVyZXMgYW5kIFRTUyBmdW5jdGlvbnMsIGltcGxlbWVudGF0aW9ucyBvZiB2YXJp
b3VzCj4gVFBNMl8qIGZ1bmN0aW9ucyAoaW52ZW50b3JpZWQgYmVsb3cpLCBhbmQgbG9naWMgdG8g
d3JpdGUgYW5kIHJlYWQgY29tbWFuZAo+IGFuZCByZXNwb25zZSBidWZmZXJzLCByZXNwZWN0aXZl
bHksIHVzaW5nIHRoZSBUUE0gd2lyZSBwcm90b2NvbC4KPiAKPiBGdW5jdGlvbnM6IFRQTTJfQ3Jl
YXRlLCBUUE0yX0NyZWF0ZVByaW1hcnksIFRQTTJfRXZpY3RDb250cm9sLAo+IFRQTTJfRmx1c2hD
b250ZXh0LCBUUE0yX0xvYWQsIFRQTTJfUENSX1JlYWQsIFRQTTJfUG9saWN5R2V0RGlnZXN0LAo+
IFRQTTJfUG9saWN5UENSLCBUUE0yX1JlYWRQdWJsaWMsIFRQTTJfU3RhcnRBdXRoU2Vzc2lvbiwg
VFBNMl9VbnNlYWwsCj4gVFBNMl9Mb2FkRXh0ZXJuYWwsIFRQTTJfSGFzaCwgVFBNMl9WZXJpZnlT
aWduYXR1cmUsCj4gVFBNMl9Qb2xpY3lBdXRob3JpemUsIFRQTTJfVGVzdFBhcm1zCj4gCj4gQ2M6
IFN0ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGludXguaWJtLmNvbT4KPiBTaWduZWQtb2ZmLWJ5OiBI
ZXJuYW4gR2F0dGEgPGhlZ2F0dGFAbGludXgubWljcm9zb2Z0LmNvbT4KPiBTaWduZWQtb2ZmLWJ5
OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KClJldmlld2VkLWJ5OiBTdGVmYW4gQmVyZ2VyIDxz
dGVmYW5iQGxpbnV4LmlibS5jb20+CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
