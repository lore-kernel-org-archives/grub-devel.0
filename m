Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 58644CAC596
	for <grub-devel@archiver.kernel.org>; Tue, 17 Sep 2024 19:23:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sqdn9-0006IE-0V; Tue, 17 Sep 2024 15:23:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1sqdn5-000679-Je
 for grub-devel@gnu.org; Tue, 17 Sep 2024 15:23:11 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1sqdn2-0004nk-Gf
 for grub-devel@gnu.org; Tue, 17 Sep 2024 15:23:10 -0400
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 48H9W7Ne030165;
 Tue, 17 Sep 2024 19:23:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=
 message-id:date:subject:from:to:cc:reply-to:references
 :in-reply-to:content-type:content-transfer-encoding
 :mime-version; s=pp1; bh=t3WU7Mao8MD7LrtToSqy6uxkZ5EGkAfIrvMKuj7
 u2Gk=; b=LlmmlM9HIg6NwnLiTur8CiGpdl+Sll1iLFunjRCY4pkGPWBykVe0Nu9
 UjE/9SZXbc8xB+/XphG7mPkxu6+YNxHfAazWXyzKHOIDblxctM4JIXt/Tam/UzMQ
 Nj76ahxHfTWCbCijI5qxO5Vh1+5a0I7Sg7VxpCP+CYvywLCaElnaIOX13sik8xBV
 Y0OKzyKwjYwlNscPCJVp6psoV+jsDvYXw9RfzurrSbs4lZuJskFnlz9yY1K0eouG
 1GC06aG8dXQxMJa/aMGCRaMAVrPlj6e4WL/GAf7on5iWETqgmFZlnhFpEcwFV0dy
 BH5pQJc/Zo5R3+JTFEq2aXNr7SW7kMw==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 41pht8h0cs-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 17 Sep 2024 19:23:04 +0000 (GMT)
Received: from m0353725.ppops.net (m0353725.ppops.net [127.0.0.1])
 by pps.reinject (8.18.0.8/8.18.0.8) with ESMTP id 48HJN3us019649;
 Tue, 17 Sep 2024 19:23:03 GMT
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 41pht8h0cp-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 17 Sep 2024 19:23:03 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 48HGSZJM030656;
 Tue, 17 Sep 2024 19:23:02 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 41npan6xhr-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 17 Sep 2024 19:23:02 +0000
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com
 [10.241.53.105])
 by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 48HJN2ad22479558
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 17 Sep 2024 19:23:02 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 31B8858059;
 Tue, 17 Sep 2024 19:23:02 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 284A758055;
 Tue, 17 Sep 2024 19:23:01 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 17 Sep 2024 19:23:01 +0000 (GMT)
Message-ID: <8b9859d4-1953-4c1b-a456-46a2feed1d78@linux.ibm.com>
Date: Tue, 17 Sep 2024 15:23:00 -0400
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
Content-Language: en-US
In-Reply-To: <33ba0c11-6477-4c9f-b44a-b80238371308@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: ZpJhLNx9E0nhtYqqMlrycuiZV2yaPO_J
X-Proofpoint-ORIG-GUID: chX9I-_ypy6X-15stPWbpGpeDLDNvJ2a
X-Proofpoint-UnRewURL: 0 URL was un-rewritten
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.60.29
 definitions=2024-09-17_09,2024-09-16_01,2024-09-02_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0
 phishscore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 mlxlogscore=999 mlxscore=0 clxscore=1015 malwarescore=0 spamscore=0
 impostorscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2408220000 definitions=main-2409170134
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

CgpPbiA5LzE2LzI0IDE6NDIgUE0sIFN0ZWZhbiBCZXJnZXIgd3JvdGU6Cj4gCj4gCj4gT24gOS8x
NS8yNCAxMTozNSBQTSwgR2FyeSBMaW4gd3JvdGU6Cj4+IE9uIE1vbiwgU2VwIDE2LCAyMDI0IGF0
IDEwOjI0OjAzQU0gKzA4MDAsIEdhcnkgTGluIHdyb3RlOgo+Pj4gT24gRnJpLCBTZXAgMTMsIDIw
MjQgYXQgMTA6MzI6MzlBTSAtMDQwMCwgU3RlZmFuIEJlcmdlciB3cm90ZToKPj4+Pgo+Pj4+Cj4+
Pj4gT24gOS82LzI0IDU6MTAgQU0sIEdhcnkgTGluIHdyb3RlOgo+Pj4+PiBHSVQgcmVwbyBmb3Ig
djE5OiBodHRwczovL2dpdGh1Yi5jb20vbGNwL2dydWIyL3RyZWUvdHBtMi11bmxvY2stdjE5Cj4+
Pj4+Cj4+Pj4+IFRoaXMgcGF0Y2ggc2VyaWVzIGlzIGJhc2VkIG9uICJBdXRvbWF0aWMgVFBNIERp
c2sgVW5sb2NrIigqMSkgCj4+Pj4+IHBvc3RlZCBieQo+Pj4+PiBIZXJuYW4gR2F0dGEgdG8gaW50
cm9kdWNlIHRoZSBrZXkgcHJvdGVjdG9yIGZyYW1ld29yayBhbmQgVFBNMiBzdGFjawo+Pj4+PiB0
byBHUlVCMiwgYW5kIHRoaXMgY291bGQgYmUgYSB1c2VmdWwgZmVhdHVyZSBmb3IgdGhlIHN5c3Rl
bXMgdG8KPj4+Pj4gaW1wbGVtZW50IGZ1bGwgZGlzayBlbmNyeXB0aW9uLgo+Pj4+Pgo+Pj4+PiBU
byBzdXBwb3J0IFRQTSAyLjAgS2V5IEZpbGUgZm9ybWF0KCoyKSwgcGF0Y2ggMX43LDktMTYgYXJl
IGdyYWJiZWQgCj4+Pj4+IGZyb20KPj4+Pj4gRGFuaWVsIEF4dGVucydzICJhcHBlbmRlZCBzaWdu
YXR1cmUgc2VjdXJlIGJvb3Qgc3VwcG9ydCIgKCozKSB0byAKPj4+Pj4gaW1wb3J0Cj4+Pj4+IGxp
YnRhc24xIGludG8gZ3J1YjIuIEJlc2lkZXMsIHRoZSBsaWJ0YXNuMSB2ZXJzaW9uIGlzIHVwZ3Jh
ZGVkIHRvCj4+Pj4+IDQuMTkuMCBpbnN0ZWFkIG9mIDQuMTYuMCBpbiB0aGUgb3JpZ2luYWwgcGF0
Y2guCj4+Pj4KPj4+Pgo+Pj4+IEkgd2FzIGdvaW5nIHRvIHRyeSBpdCBvdXQgbm93IChvbiBhIHBw
YzY0IG1hY2hpbmUpIGJ1dCBmYWlsIHRvIAo+Pj4+IGNvbmZpZ3VyZSBpdC4KPj4+PiBUaGUgY29u
ZmlndXJlIGFuZCBidWlsZCB3b3JrIG9uIHRpcCBvZiBtYXN0ZXIuCj4+Pj4KPj4+Pj4gZ2l0IGNs
ZWFuIC14ZGYgOyAuL2Jvb3RzdHJhcCAmJiAuL2NvbmZpZ3VyZSAtLXByZWZpeD0vdXNyCj4+Pj4g
Wy4uLl0KPj4+PiBVc2luZyBweXRob24zLi4uCj4+Pj4gSW1wb3J0aW5nIHVuaWNvZGUuLi4KPj4+
PiBJbXBvcnRpbmcgbGliZ2NyeXB0Li4uCj4+Pj4gSW1wb3J0aW5nIGxpYnRhc24xLi4uCj4+Pj4g
Y3A6IGNhbm5vdCBzdGF0ICdncnViLWNvcmUvbGliL2xpYnRhc24xL2xpYi8qLltjaF0nOiBObyBz
dWNoIGZpbGUgb3IKPj4+PiBkaXJlY3RvcnkKPj4+IFRoYXQncyB3ZWlyZC4gVGhlIHNlY29uZCBw
YXRjaCwgImxpYnRhc24xOiBpbXBvcnQgbGlidGFzbjEtNC4xOS4wIiwKPj4+IGltcG9ydHMgdGhl
IGxpYnRhc24xIGZpbGVzIGludG8gZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS8sIGFuZCB0aG9zZQo+
Pj4gc291cmNlIGZpbGVzIGFyZSBzdXBwb3NlZCB0byBleGlzdCB3aGVuIGFwcGx5aW5nIHRoZSBw
YXRjaCBtZW50aW9uZWQKPj4+IGJlbG93Lgo+Pj4KPj4+IEknbGwgZG8gYSB0aG9yb3VnaCBjaGVj
ayBmb3IgdGhhdC4uLgo+Pj4KPj4gSSBzdWNjZXNzZnVsbHkgYnVpbHQgdGhlIHBhdGNoZXMgb24g
YSBmcmVzaGx5LWNsb25lZCBncnViIGdpdCByZXBvLgo+PiBTaW5jZSB5b3UgbWVudGlvbmVkIHBw
YzY0LCBJIHdvbmRlciBpZiBpdCdzIGNhdXNlZCBieSB0aGUgY29uZmxpY3RzIHdpdGgKPj4gdGhl
IFBvd2VyUEMgU2VjdXJlIEJvb3QgcGF0Y2hlcz8KPiAKPiBJIHRvb2sgeW91ciBzZXJpZXMgZnJv
bSB0aGUgbWFpbGluZyBsaXN0IHdpdGggdGhlIGI0IHRvb2wuIEZvciBzb21lIAo+IHJlYXNvbiAw
Mi8zMyBpcyBtaXNzaW5nIHRoZXJlLCBtYXliZSBiZWNhdXNlIGl0IGlzIHRvbyBiaWcuCj4gCj4g
aHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvZ3J1Yi1kZXZlbC8yMDI0MDkxNjAzMzU0My5nemZ0dXJl
NXE0bGp1dzRiQEdhcnlMYXB0b3AvVC8jdAo+IAo+IEkgY2hlY2tlZCBvdXQgeW91ciByZXBvIGJy
YW5jaCBhbmQgdGhlcmUgSSBjYW4gY29uZmlndXJlIGJ1dCB0aGVuIHJ1biAKPiBpbnRvIHRoaXMg
aXNzdWUgaGVyZToKPiAKPiB0ZXN0cy9hc24xL3Rlc3RzL1Rlc3Rfb3ZlcmZsb3cuYzogSW4gZnVu
Y3Rpb24g4oCYdGVzdF9vdmVyZmxvd+KAmToKPiB0ZXN0cy9hc24xL3Rlc3RzL1Rlc3Rfb3ZlcmZs
b3cuYzo0ODo1MDogZXJyb3I6IGxlZnQgc2hpZnQgb2YgbmVnYXRpdmUgCj4gdmFsdWUgWy1XZXJy
b3I9c2hpZnQtbmVnYXRpdmUtdmFsdWVdCj4gIMKgwqAgNDggfMKgwqDCoMKgwqDCoCB1bnNpZ25l
ZCBsb25nIG51bSA9ICgobG9uZykgR1JVQl9VSU5UX01BWCkgPDwgMjsKPiAgwqDCoMKgwqDCoCB8
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgXn4KPiBjYzE6IGFsbCB3
YXJuaW5ncyBiZWluZyB0cmVhdGVkIGFzIGVycm9ycwo+IAo+IEl0J3MgdGhlIGNhc3QgdG8gJ2xv
bmcnIHRoYXQgdGhpcyBnY2MgY29tcGxhaW5zIGFib3V0LiBJZiBJIHJlbW92ZSB0aGUgCj4gY2Fz
dCB0aGVuIGl0IHdvcmtzLgo+IAo+ICQgZ2NjIC0tdmVyc2lvbgo+IGdjYyAoVWJ1bnR1IDkuNC4w
LTF1YnVudHUxfjIwLjA0LjIpIDkuNC4wCj4gQ29weXJpZ2h0IChDKSAyMDE5IEZyZWUgU29mdHdh
cmUgRm91bmRhdGlvbiwgSW5jLgo+IFRoaXMgaXMgZnJlZSBzb2Z0d2FyZTsgc2VlIHRoZSBzb3Vy
Y2UgZm9yIGNvcHlpbmcgY29uZGl0aW9ucy7CoCBUaGVyZSBpcyBOTwo+IHdhcnJhbnR5OyBub3Qg
ZXZlbiBmb3IgTUVSQ0hBTlRBQklMSVRZIG9yIEZJVE5FU1MgRk9SIEEgUEFSVElDVUxBUiBQVVJQ
T1NFLgoKSSBnb3QgdGhpcyBlcnJvciB3aGVuIGxpYnRhc24xIHdhcyBub3QgaW5zdGFsbGVkIG9u
IHRoZSBob3N0LiBEbyB5b3UgCnN0aWxsIG5lZWQgbGlidGFzbjEgaW5zdGFsbGVkIG5vdyB0aGF0
IGl0cyBwYXJ0IG9mIHRoZSByZXBvIHdpdGggeW91ciAKc2VyaWVzPwoKY2hlY2tpbmcgZm9yIGxp
Ym52cGFpci5oLi4uIG5vCmNoZWNraW5nIGZvciBsaWJ6ZnNfaW5pdCBpbiAtbHpmcy4uLiBubwpj
aGVja2luZyBmb3IgYXNuMV93cml0ZV92YWx1ZSBpbiAtbHRhc24xLi4uIG5vCmNvbmZpZ3VyZTog
ZXJyb3I6IGdydWItcHJvdGVjdCB3YXMgZXhwbGljaXRseSByZXF1ZXN0ZWQgYnV0IGNhbid0IGJl
IApjb21waWxlZCAobmVlZCBsaWJ0YXNuMSBsaWJyYXJ5KQoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1k
ZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwK
