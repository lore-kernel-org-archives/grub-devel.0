Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BEF89CAC5B3
	for <grub-devel@archiver.kernel.org>; Wed, 18 Sep 2024 15:17:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sqwQp-0007ea-7B; Wed, 18 Sep 2024 11:17:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1sqwQm-0007WU-LE
 for grub-devel@gnu.org; Wed, 18 Sep 2024 11:17:24 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1sqwQk-00040y-8n
 for grub-devel@gnu.org; Wed, 18 Sep 2024 11:17:24 -0400
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 48IEZAKL032380;
 Wed, 18 Sep 2024 15:17:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=
 message-id:date:mime-version:subject:from:to:cc:reply-to
 :references:in-reply-to:content-type:content-transfer-encoding;
 s=pp1; bh=V2YL1uE5B4v1fVR7Me2Olryd9pC7ZnXiClmGmI2lVkA=; b=EUVwH
 BtmKV5XS0i3Wo8BP2tdtT580hOMck2NIuYQToq3czCpkLO+CZW3EEfpLv94JDiia
 Uom/RaSKy0ubQutgTvEzmf8sT/z6ugZ/IvZR7t8TtgmY//kgwX0e3Kv/YC1fUihE
 RWEfBwIKYeCP8nabfPmqoWxiWDKuxJYkgi6419XUpLkX6flpliCEANhCFKw0DzRc
 AWAqclWaI9Y4dyreMKfHtrTxYU36GJDP5THk2XwkRPirPKbE0mpP7Zn6XXGl0fp1
 cCoSZRDSNY1BpJsf8WOHVOuqBb7fK10s60J1ZOOGuTTcYWxeGmliWQjeAiGgvfE1
 udw8Rm8hqM1l5RNJA==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 41n3vnxksp-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 18 Sep 2024 15:17:19 +0000 (GMT)
Received: from m0356516.ppops.net (m0356516.ppops.net [127.0.0.1])
 by pps.reinject (8.18.0.8/8.18.0.8) with ESMTP id 48IFHIo6030894;
 Wed, 18 Sep 2024 15:17:18 GMT
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 41n3vnxksj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 18 Sep 2024 15:17:18 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 48IE31IZ025033;
 Wed, 18 Sep 2024 15:17:17 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 41nq1n3mr5-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 18 Sep 2024 15:17:17 +0000
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com
 [10.241.53.105])
 by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 48IFHHdp36635012
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 18 Sep 2024 15:17:17 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 5956F58055;
 Wed, 18 Sep 2024 15:17:17 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 72DCA58043;
 Wed, 18 Sep 2024 15:17:16 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 18 Sep 2024 15:17:16 +0000 (GMT)
Message-ID: <08e99157-8a32-40d7-a9d5-7b54e26ab410@linux.ibm.com>
Date: Wed, 18 Sep 2024 11:17:16 -0400
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v19 00/33] Automatic Disk Unlock with TPM2
From: Stefan Berger <stefanb@linux.ibm.com>
To: Gary Lin <glin@suse.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>,
 Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Vladimir Serbinenko <phcoder@gmail.com>
References: <20240906091125.11570-1-glin@suse.com>
 <8ba5075b-2089-43ff-bb19-9c2d8a7af873@linux.ibm.com>
 <20240916022403.xkvmltkbtdxgkujn@GaryLaptop>
 <20240916033543.gzfture5q4ljuw4b@GaryLaptop>
 <33ba0c11-6477-4c9f-b44a-b80238371308@linux.ibm.com>
 <20240918030529.6nu6ftomlgkdw7c4@GaryLaptop>
 <441b8b34-bfe2-4a75-8d7d-e3d63ecaef77@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <441b8b34-bfe2-4a75-8d7d-e3d63ecaef77@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: vSoWEhf-O1hGd9Rdxfv2nt0dyAXrOgZ7
X-Proofpoint-GUID: KHGZLgHuiJiIMXV_lENBh1TBs8eNY6On
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.60.29
 definitions=2024-09-18_10,2024-09-18_01,2024-09-02_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 mlxlogscore=999
 priorityscore=1501 phishscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 impostorscore=0 spamscore=0 suspectscore=0 mlxscore=0 lowpriorityscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.19.0-2408220000
 definitions=main-2409180098
Received-SPF: pass client-ip=148.163.158.5; envelope-from=stefanb@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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

CgpPbiA5LzE4LzI0IDEwOjA5IEFNLCBTdGVmYW4gQmVyZ2VyIHdyb3RlOgo+IAo+IAo+IE9uIDkv
MTcvMjQgMTE6MDUgUE0sIEdhcnkgTGluIHdyb3RlOgo+PiBPbiBNb24sIFNlcCAxNiwgMjAyNCBh
dCAwMTo0MjoxOFBNIC0wNDAwLCBTdGVmYW4gQmVyZ2VyIHdyb3RlOgo+IAo+Pj4gdGVzdHMvYXNu
MS90ZXN0cy9UZXN0X292ZXJmbG93LmM6IEluIGZ1bmN0aW9uIOKAmHRlc3Rfb3ZlcmZsb3figJk6
Cj4+PiB0ZXN0cy9hc24xL3Rlc3RzL1Rlc3Rfb3ZlcmZsb3cuYzo0ODo1MDogZXJyb3I6IGxlZnQg
c2hpZnQgb2YgbmVnYXRpdmUgCj4+PiB2YWx1ZQo+Pj4gWy1XZXJyb3I9c2hpZnQtbmVnYXRpdmUt
dmFsdWVdCj4+PiDCoMKgwqAgNDggfMKgwqDCoMKgwqDCoCB1bnNpZ25lZCBsb25nIG51bSA9ICgo
bG9uZykgR1JVQl9VSU5UX01BWCkgPDwgMjsKPj4+IMKgwqDCoMKgwqDCoCB8wqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgXn4KPj4+IGNjMTogYWxsIHdhcm5pbmdzIGJl
aW5nIHRyZWF0ZWQgYXMgZXJyb3JzCj4+Pgo+Pj4gSXQncyB0aGUgY2FzdCB0byAnbG9uZycgdGhh
dCB0aGlzIGdjYyBjb21wbGFpbnMgYWJvdXQuIElmIEkgcmVtb3ZlIAo+Pj4gdGhlIGNhc3QKPj4+
IHRoZW4gaXQgd29ya3MuCj4+Pgo+PiBVcmdoLCB0aGUgY2FzdCBsb29rcyB3cm9uZy4gSSdsbCBy
ZW1vdmUgdGhlIGNhc3QuCj4gCj4gV2hpbGUgSSBhbSB0cnlpbmcgdGhpbmdzIG91dC4uLgo+IAo+
IGdydWItcHJvdGVjdCBzaG91bGQgZGlzcGxheSBhbiBlcnJvciBtZXNzYWdlIHdoZW4gaXQgY2Fu
bm90IGZpbmQgCj4gLS10cG0yLWtleWZpbGUuIEl0IGV4aXRzIHdpdGggc3RhdHVzIGNvZGUgNSBi
dXQgYW4gZXJyb3IgbWVzc2FnZSBpcyAKPiBtaXNzaW5nLgo+IAo+IEkgYWxzbyBzZWVtIHRvIGhh
dmUgYW4gaXNzdWUgd2l0aCAtLXRwbTJrZXkgcGFyYW1ldGVyIHBhc3NlZCB0byAKPiBncnViLXBy
b3RlY3QgcGVyIHRoZSBkb2N1bWVudGF0aW9uIGJ1dCB0aGVuIGdydWIgdXNpbmcgCj4gJ3RwbTJf
a2V5X3Byb3RlY3Rvcl9pbml0IC0ta2V5ZmlsZT0oaGQwLGdwdDEpL2Jvb3QvZ3J1YjIvc2VhbGVk
LnRwJyAKPiBjb21wbGFpbnMgYWJvdXQgdGhlIFRQTSB3aXJlIGZvcm1hdCBub3QgYmVpbmcgY29y
cmVjdC4gSSBoYWQgdG8gb21pdCAKPiB0aGlzIHBhcmFtZXRlciBmcm9tIGdydWItcHJvdGVjdCBm
b3IgdGhlIGtleSB0byBiZSB1bm1hcnNoYWxsJ2FibGUuIEkgCj4gYWxzbyBoYXZlbid0IGxvb2tl
ZCB3aGV0aGVyIHRoZXJlJ3MgYSBwYXJhbWV0ZXIgdG8gCj4gdHBtMl9rZXlfcHJvdGVjdG9yZV9p
bml0IHRvIGhpbnQgYXQgdGhlIGRpZmZlcmVudCBrZXkgZm9ybWF0LiBJZGVhbGx5IGl0IAo+IHdv
dWxkIGZpZ3VyZSB0aGlzIG91dCBieSBpdHNlbGYgb3IgdGhlcmUgd2FzIG9ubHkgb25lIGZvcm1h
dC4uLgo+IAo+IHBwYzY0IHJ1bnMgZ3J1YiBpbiBiaWcgZW5kaWFuIG1vZGUsIHNvIHRoZXJlIG1h
eSBiZSBzb21lIGlzc3VlcyBkdWUgdG8gCj4gdGhhdCAtLSB3aXRoIGJpdGZpZWxkcyBmb3Igc3Vy
ZTogQ3VycmVudGx5IHRyeWluZyB0byBmaWd1cmUgb3V0IGhvdyBpdCAKPiBpcyB1bm1hcnNoYWxs
aW5nIHRoZSBQQ1Igc2VsZWN0aW9uIChub3QgYSBiaXRmaWVsZCkuIFdoZW4gc2VhbGluZyB0byBw
Y3IgCj4gMCBpdCBtYXJzaGFsbGVkIDB4MDEgMHgwMCAweDAwLCB3aGljaCBpcyBjb3JyZWN0IGJ1
dCB3aGVuIHVubWFyc2hhbGxpbmcgCj4gaXQgaXMgdW5tYXJzaGFsbHMgMHg4MCAweDAwIDB4MDAg
LSBvZGQuCgpUaGlzIDB4ODAgc3RlbXMgZnJvbSB0aGUgZGVmYXVsdCB2YWx1ZSBmb3Igc2VsZWN0
ZWQgUENScyAoUENSIDcpIHdoZW4gCm5vbmUgaXMgc2VsZWN0ZWQuIEkgaGFkIHRha2VuIHRoZSBs
aW5lIGZyb20gdGhlIGRvY3VtZW50YXRpb24gYW5kIG5vdCAKYWRkZWQgLS1wY3JzIDAgcmVmbGVj
dGluZyB0aGUgc2FtZSBwY3Igc2VsZWN0aW9uIEkgaGFkIGNob3NlbiB3aGVuIHVzaW5nIApncnVi
LXByb3RlY3QgYW5kIHRoYXQncyB3aHkgaXQgZGlkbid0IHdvcmsuIFNvIGFsbCBpcyBnb29kLgoK
VGVzdGVkLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4LmlibS5jb20+CgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
