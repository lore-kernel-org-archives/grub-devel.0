Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 65501C3ABA2
	for <grub-devel@archiver.kernel.org>; Mon, 16 Sep 2024 17:42:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sqFk9-0002Vc-OS; Mon, 16 Sep 2024 13:42:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1sqFk5-0002Ih-AW
 for grub-devel@gnu.org; Mon, 16 Sep 2024 13:42:29 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1sqFk2-00043H-AG
 for grub-devel@gnu.org; Mon, 16 Sep 2024 13:42:29 -0400
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 48GCbAR6012805;
 Mon, 16 Sep 2024 17:42:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=
 message-id:date:subject:to:cc:references:from:in-reply-to
 :content-type:content-transfer-encoding:mime-version; s=pp1; bh=
 OOl4khGjvWA3UBurJAb2BlqF0G9gqQcH/DhUFHHAbQM=; b=eORofWEejlBAOukl
 DQnM1Nqm90REtjIsONYbLBfiYwsFhx2xHAtk1XKllPgVDPV8JirufxUATumsiZxQ
 +SjqDABsdBNcldLuynCq34jYFB2ojIw/tgYpW+by6gc9XTv3sWYG970YwVUMRQpv
 moBa53PA94i3/qN3UN6dx1YlzdZXRYBEimwQXkBBYjMI1ywj8FToeNEI21/FQg5R
 y9XsP7oSiMjpkcQsdfUPAEZayM0+tgi0o43dpzteEcSjTtTR+OUAzoFAwPWQjdp0
 egaURYhd/7joJEJuCTPh6GhqdEoR2bwUyZF50co+Gu6r1W1mgU6FGI5Ht4Fo5a/p
 wDCAzA==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 41pht8apqn-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 16 Sep 2024 17:42:22 +0000 (GMT)
Received: from m0353725.ppops.net (m0353725.ppops.net [127.0.0.1])
 by pps.reinject (8.18.0.8/8.18.0.8) with ESMTP id 48GHgLUD010843;
 Mon, 16 Sep 2024 17:42:21 GMT
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 41pht8apqj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 16 Sep 2024 17:42:21 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 48GGfBgY001915;
 Mon, 16 Sep 2024 17:42:20 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 41nmtuh0yy-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 16 Sep 2024 17:42:20 +0000
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com
 [10.241.53.105])
 by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 48GHgJj336373172
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 16 Sep 2024 17:42:20 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id C9F455805E;
 Mon, 16 Sep 2024 17:42:19 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 1C74658043;
 Mon, 16 Sep 2024 17:42:19 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 16 Sep 2024 17:42:19 +0000 (GMT)
Message-ID: <33ba0c11-6477-4c9f-b44a-b80238371308@linux.ibm.com>
Date: Mon, 16 Sep 2024 13:42:18 -0400
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v19 00/33] Automatic Disk Unlock with TPM2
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
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20240916033543.gzfture5q4ljuw4b@GaryLaptop>
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: WxnajKOgj6lBM0YN6xmu1-5iZmxVn12z
X-Proofpoint-ORIG-GUID: wR45hROUakEPOnkefNfY5L5RHq22L7dW
X-Proofpoint-UnRewURL: 0 URL was un-rewritten
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.680,FMLib:17.12.60.29
 definitions=2024-09-16_13,2024-09-13_02,2024-09-02_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0
 phishscore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 mlxlogscore=999 mlxscore=0 clxscore=1015 malwarescore=0 spamscore=0
 impostorscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2408220000 definitions=main-2409160115
Received-SPF: pass client-ip=148.163.158.5; envelope-from=stefanb@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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

CgpPbiA5LzE1LzI0IDExOjM1IFBNLCBHYXJ5IExpbiB3cm90ZToKPiBPbiBNb24sIFNlcCAxNiwg
MjAyNCBhdCAxMDoyNDowM0FNICswODAwLCBHYXJ5IExpbiB3cm90ZToKPj4gT24gRnJpLCBTZXAg
MTMsIDIwMjQgYXQgMTA6MzI6MzlBTSAtMDQwMCwgU3RlZmFuIEJlcmdlciB3cm90ZToKPj4+Cj4+
Pgo+Pj4gT24gOS82LzI0IDU6MTAgQU0sIEdhcnkgTGluIHdyb3RlOgo+Pj4+IEdJVCByZXBvIGZv
ciB2MTk6IGh0dHBzOi8vZ2l0aHViLmNvbS9sY3AvZ3J1YjIvdHJlZS90cG0yLXVubG9jay12MTkK
Pj4+Pgo+Pj4+IFRoaXMgcGF0Y2ggc2VyaWVzIGlzIGJhc2VkIG9uICJBdXRvbWF0aWMgVFBNIERp
c2sgVW5sb2NrIigqMSkgcG9zdGVkIGJ5Cj4+Pj4gSGVybmFuIEdhdHRhIHRvIGludHJvZHVjZSB0
aGUga2V5IHByb3RlY3RvciBmcmFtZXdvcmsgYW5kIFRQTTIgc3RhY2sKPj4+PiB0byBHUlVCMiwg
YW5kIHRoaXMgY291bGQgYmUgYSB1c2VmdWwgZmVhdHVyZSBmb3IgdGhlIHN5c3RlbXMgdG8KPj4+
PiBpbXBsZW1lbnQgZnVsbCBkaXNrIGVuY3J5cHRpb24uCj4+Pj4KPj4+PiBUbyBzdXBwb3J0IFRQ
TSAyLjAgS2V5IEZpbGUgZm9ybWF0KCoyKSwgcGF0Y2ggMX43LDktMTYgYXJlIGdyYWJiZWQgZnJv
bQo+Pj4+IERhbmllbCBBeHRlbnMncyAiYXBwZW5kZWQgc2lnbmF0dXJlIHNlY3VyZSBib290IHN1
cHBvcnQiICgqMykgdG8gaW1wb3J0Cj4+Pj4gbGlidGFzbjEgaW50byBncnViMi4gQmVzaWRlcywg
dGhlIGxpYnRhc24xIHZlcnNpb24gaXMgdXBncmFkZWQgdG8KPj4+PiA0LjE5LjAgaW5zdGVhZCBv
ZiA0LjE2LjAgaW4gdGhlIG9yaWdpbmFsIHBhdGNoLgo+Pj4KPj4+Cj4+PiBJIHdhcyBnb2luZyB0
byB0cnkgaXQgb3V0IG5vdyAob24gYSBwcGM2NCBtYWNoaW5lKSBidXQgZmFpbCB0byBjb25maWd1
cmUgaXQuCj4+PiBUaGUgY29uZmlndXJlIGFuZCBidWlsZCB3b3JrIG9uIHRpcCBvZiBtYXN0ZXIu
Cj4+Pgo+Pj4+IGdpdCBjbGVhbiAteGRmIDsgLi9ib290c3RyYXAgJiYgLi9jb25maWd1cmUgLS1w
cmVmaXg9L3Vzcgo+Pj4gWy4uLl0KPj4+IFVzaW5nIHB5dGhvbjMuLi4KPj4+IEltcG9ydGluZyB1
bmljb2RlLi4uCj4+PiBJbXBvcnRpbmcgbGliZ2NyeXB0Li4uCj4+PiBJbXBvcnRpbmcgbGlidGFz
bjEuLi4KPj4+IGNwOiBjYW5ub3Qgc3RhdCAnZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS9saWIvKi5b
Y2hdJzogTm8gc3VjaCBmaWxlIG9yCj4+PiBkaXJlY3RvcnkKPj4gVGhhdCdzIHdlaXJkLiBUaGUg
c2Vjb25kIHBhdGNoLCAibGlidGFzbjE6IGltcG9ydCBsaWJ0YXNuMS00LjE5LjAiLAo+PiBpbXBv
cnRzIHRoZSBsaWJ0YXNuMSBmaWxlcyBpbnRvIGdydWItY29yZS9saWIvbGlidGFzbjEvLCBhbmQg
dGhvc2UKPj4gc291cmNlIGZpbGVzIGFyZSBzdXBwb3NlZCB0byBleGlzdCB3aGVuIGFwcGx5aW5n
IHRoZSBwYXRjaCBtZW50aW9uZWQKPj4gYmVsb3cuCj4+Cj4+IEknbGwgZG8gYSB0aG9yb3VnaCBj
aGVjayBmb3IgdGhhdC4uLgo+Pgo+IEkgc3VjY2Vzc2Z1bGx5IGJ1aWx0IHRoZSBwYXRjaGVzIG9u
IGEgZnJlc2hseS1jbG9uZWQgZ3J1YiBnaXQgcmVwby4KPiBTaW5jZSB5b3UgbWVudGlvbmVkIHBw
YzY0LCBJIHdvbmRlciBpZiBpdCdzIGNhdXNlZCBieSB0aGUgY29uZmxpY3RzIHdpdGgKPiB0aGUg
UG93ZXJQQyBTZWN1cmUgQm9vdCBwYXRjaGVzPwoKSSB0b29rIHlvdXIgc2VyaWVzIGZyb20gdGhl
IG1haWxpbmcgbGlzdCB3aXRoIHRoZSBiNCB0b29sLiBGb3Igc29tZSAKcmVhc29uIDAyLzMzIGlz
IG1pc3NpbmcgdGhlcmUsIG1heWJlIGJlY2F1c2UgaXQgaXMgdG9vIGJpZy4KCmh0dHBzOi8vbG9y
ZS5rZXJuZWwub3JnL2dydWItZGV2ZWwvMjAyNDA5MTYwMzM1NDMuZ3pmdHVyZTVxNGxqdXc0YkBH
YXJ5TGFwdG9wL1QvI3QKCkkgY2hlY2tlZCBvdXQgeW91ciByZXBvIGJyYW5jaCBhbmQgdGhlcmUg
SSBjYW4gY29uZmlndXJlIGJ1dCB0aGVuIHJ1biAKaW50byB0aGlzIGlzc3VlIGhlcmU6Cgp0ZXN0
cy9hc24xL3Rlc3RzL1Rlc3Rfb3ZlcmZsb3cuYzogSW4gZnVuY3Rpb24g4oCYdGVzdF9vdmVyZmxv
d+KAmToKdGVzdHMvYXNuMS90ZXN0cy9UZXN0X292ZXJmbG93LmM6NDg6NTA6IGVycm9yOiBsZWZ0
IHNoaWZ0IG9mIG5lZ2F0aXZlIAp2YWx1ZSBbLVdlcnJvcj1zaGlmdC1uZWdhdGl2ZS12YWx1ZV0K
ICAgIDQ4IHwgICAgICAgdW5zaWduZWQgbG9uZyBudW0gPSAoKGxvbmcpIEdSVUJfVUlOVF9NQVgp
IDw8IDI7CiAgICAgICB8ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICBefgpjYzE6IGFsbCB3YXJuaW5ncyBiZWluZyB0cmVhdGVkIGFzIGVycm9ycwoKSXQn
cyB0aGUgY2FzdCB0byAnbG9uZycgdGhhdCB0aGlzIGdjYyBjb21wbGFpbnMgYWJvdXQuIElmIEkg
cmVtb3ZlIHRoZSAKY2FzdCB0aGVuIGl0IHdvcmtzLgoKJCBnY2MgLS12ZXJzaW9uCmdjYyAoVWJ1
bnR1IDkuNC4wLTF1YnVudHUxfjIwLjA0LjIpIDkuNC4wCkNvcHlyaWdodCAoQykgMjAxOSBGcmVl
IFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KVGhpcyBpcyBmcmVlIHNvZnR3YXJlOyBzZWUgdGhl
IHNvdXJjZSBmb3IgY29weWluZyBjb25kaXRpb25zLiAgVGhlcmUgaXMgTk8Kd2FycmFudHk7IG5v
dCBldmVuIGZvciBNRVJDSEFOVEFCSUxJVFkgb3IgRklUTkVTUyBGT1IgQSBQQVJUSUNVTEFSIFBV
UlBPU0UuCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
