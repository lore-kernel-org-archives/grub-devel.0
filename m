Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 22967C78845
	for <grub-devel@archiver.kernel.org>; Fri, 20 Sep 2024 13:42:30 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1srdtl-0000M8-5z; Fri, 20 Sep 2024 09:42:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1srdti-0000Bt-NZ
 for grub-devel@gnu.org; Fri, 20 Sep 2024 09:42:10 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1srdtg-0000H8-6W
 for grub-devel@gnu.org; Fri, 20 Sep 2024 09:42:10 -0400
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 48K7kTQf018228;
 Fri, 20 Sep 2024 13:42:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=
 message-id:date:subject:to:cc:references:from:in-reply-to
 :content-type:content-transfer-encoding:mime-version; s=pp1; bh=
 pLKbdFtBzzhFYcNu4Kl7LpIaOGswT7myU6uPsOMnQeg=; b=rfO45fK0Az77o6vC
 dHtzBz57TXA2fnpZtPTqHEB6SisNx5EA8wQ5atbeUEGwZ9bG9EP/gsOjWyKja4kL
 kbLSmWs49aVdZn6t4ztl/sTm7yPSBie37hRfxFXAfIU2VcP8/bq5goy/FcwzhHqZ
 47y0F4/KlyiiD9zSRNcil5+ML/4dVE8aaY5DgWUz+TnTw9SdB6yM8goXQX2jLJEa
 2gZ960OoxRHDk7Gm1F0cFkM9CdEOPabboTSYrOMNrC98AQwev6vecskpZZkdglkh
 A3WUMz8ydmlOT/ROMqcwmqmNWoba1L2g2JmJCCWiEbFF7dWsRmYNI0YWEafXOp91
 7AKU9Q==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 41n3vpbjdc-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 20 Sep 2024 13:42:04 +0000 (GMT)
Received: from m0356516.ppops.net (m0356516.ppops.net [127.0.0.1])
 by pps.reinject (8.18.0.8/8.18.0.8) with ESMTP id 48KDg4S5016542;
 Fri, 20 Sep 2024 13:42:04 GMT
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 41n3vpbjd7-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 20 Sep 2024 13:42:04 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 48KDd6jm000628;
 Fri, 20 Sep 2024 13:42:03 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 41nn71qqsx-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 20 Sep 2024 13:42:03 +0000
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com
 [10.241.53.105])
 by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 48KDg2Ep45678918
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 20 Sep 2024 13:42:02 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id C286E58055;
 Fri, 20 Sep 2024 13:42:02 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 9933958043;
 Fri, 20 Sep 2024 13:42:01 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 20 Sep 2024 13:42:01 +0000 (GMT)
Message-ID: <0161daac-09d0-4d42-bee5-b0c974996996@linux.ibm.com>
Date: Fri, 20 Sep 2024 09:42:01 -0400
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v19 33/33] docs: Document TPM2 key protector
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
 <20240906091125.11570-34-glin@suse.com>
 <87bb3e17-4470-4a15-b5bf-de6d3e4d49b3@linux.ibm.com>
 <20240920081644.7lupx54lytth4zf3@GaryLaptop>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20240920081644.7lupx54lytth4zf3@GaryLaptop>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: Osg6g3MmUYSZuCmMt5FqbzhPprFhkc_1
X-Proofpoint-GUID: l9SSKk5ZWxkVbpZh_y8Szf-AisDQ6pBb
X-Proofpoint-UnRewURL: 0 URL was un-rewritten
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.60.29
 definitions=2024-09-20_06,2024-09-19_01,2024-09-02_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 mlxlogscore=999
 priorityscore=1501 phishscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 impostorscore=0 spamscore=0 suspectscore=0 mlxscore=0 lowpriorityscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.19.0-2408220000
 definitions=main-2409200097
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

CgpPbiA5LzIwLzI0IDQ6MTYgQU0sIEdhcnkgTGluIHdyb3RlOgo+IE9uIEZyaSwgU2VwIDEzLCAy
MDI0IGF0IDEwOjI1OjE0QU0gLTA0MDAsIFN0ZWZhbiBCZXJnZXIgd3JvdGU6Cj4+Cj4+Cgo+Pj4g
K1NIQTEsIFNIQTI1NiwgU0hBMzg0LCBhbmQgU0hBNTEyLCBhbmQgdGhlIGRlZmF1bHQgaXMgU0hB
MjU2Lgo+Pj4gKwo+Pj4gK1RoZXJlIGFyZSBzb21lIG9wdGlvbnMgb25seSBhdmFpbGFibGUgZm9y
IHRoZSBzcGVjaWZpYyBtb2RlLiBUaGUgU1JLLXNwZWNpZmljCj4+PiArb3B0aW9ucyBhcmUgQG9w
dGlvbnstVH0sIEBvcHRpb257LWt9LCBAb3B0aW9uey1hfSwgYW5kIEBvcHRpb257LXN9LiBPbiB0
aGUKPj4+ICtvdGhlciBoYW5kLCB0aGUgTlYgaW5kZXgtc3BlY2lmaWMgb3B0aW9uIGlzIEBvcHRp
b257LW59Lgo+Pj4gKwo+Pj4gK1RoZSBrZXkgZmlsZSBmb3IgU1JLIG1vZGUgY2FuIGJlIHN1cHBs
aWVkIHdpdGggZWl0aGVyIEBvcHRpb257LVR9IG9yCj4+PiArQG9wdGlvbnsta30uIFRoZSBAb3B0
aW9uey1UfSBvcHRpb24gaXMgZm9yIHRoZSBwYXRoIHRvIHRoZSBrZXkgZmlsZSBpbgo+Pj4gK3Ro
ZSBUUE0gMi4wIEtleSBGaWxlIGZvcm1hdC4gU2luY2UgdGhlIHBhcmFtZXRlcnMgZm9yIHRoZSBU
UE0gY29tbWFuZHMgYXJlCj4+PiArd3JpdHRlbiBpbiB0aGUgcG9saWN5IHNlcXVlbmNlcywgdGhl
cmUgaXMgbm8gbmVlZCB0byBzZXQgdGhlIFBDUgo+Pgo+PiBXaGF0IGlzICd0aGUgcG9saWN5IHNl
cXVlbmNlcycgPwo+Pgo+IEl0J3MgdGhlIFRQTVBvbGljeSBzZXF1ZW5jZSB3aGljaCBjb250YWlu
cyB0aGUgY29tbWFuZCBjb2RlIGFuZCB0aGUKPiBwYXJhbWV0ZXJzLgoKU28gc2VxdWVuY2UgaXMg
YW4gQVNOLjEgc2VxdWVuY2U/IDB4MzAgaWlyYy4gSSB0aGluayBwZW9wbGUgd2lsbCBoYXZlIGEg
CmhhcmQgdGltZSB1bmRlcnN0YW5kaW5nIHRoaXMuIFlvdSBoYXZlIHRvIGRlc2NyaWJlIHRoaXMg
aW4gc29tZSBvdGhlciAKd2F5IHdpdGhvdXQgdGhlIHdvcmQgJ3BvbGljeSBzZXF1ZW5jZScuCgo+
IAo+IGh0dHBzOi8vd3d3LmhhbnNlbnBhcnRuZXJzaGlwLmNvbS9kcmFmdC1ib3R0b21sZXktdHBt
Mi1rZXlzLmh0bWwjbmFtZS10cG1wb2xpY3ktc3ludGF4CgoKPj4gV2hlbiBJIGxvb2tlZCB0aHJv
dWdoIHRoZSBwYXRjaGVzIEkgZGlkIG5vdCBzZWUgYW55dGhpbmcgcGFydGljdWxhcmx5Cj4+IHJl
bGF0ZWQgdG8gRUZJLiBJcyBpdCBvbmx5IGF2YWlsYWJsZSBvbiBFRkkgYW5kIEVNVSBwbGF0Zm9y
bXMgYmVjYXVzZSB5b3UKPj4gZGlkIG5vdCB0ZXN0IGl0IHdpdGggYSAoU2VhKUJJT1MgZm9yIGV4
YW1wbGUgPyBJIHdhcyBhY3R1YWxseSBnb2luZyB0byB0cnkKPj4gaXQgb24gUFBDNjQgb24gS1ZN
IHRoYXQgaGFzIFNMT0YgZmlybXdhcmUuCj4+Cj4gSXQncyByZWxhdGVkIHRvIHRoZSB0Y2cyIGZ1
bmN0aW9ucyBkZWZpbmVkIGluIGdydWItY29yZS9saWIvdHNzMi90Y2cyLmguCj4gQ3VycmVudGx5
LCB0aGVyZSBpcyBvbmx5IHR3byBpbXBsZW1lbnRhdGlvbnM6Cj4gCj4gRUZJOiBncnViLWNvcmUv
bGliL2VmaS90Y2cyLmMKPiBFTVU6IGdydWItY29yZS9saWIvdHNzMi90Y2cyX2VtdS5jCgpSaWdo
dC4gSSBoYXZlIGEgdmVyc2lvbiBvZiBpZWVlMTI3NSBwb3dlcnBjIG5vdy4KCj4gCj4+PiArcmVh
ZHMgdGhlIFRQTSBldmVudGxvZyBhbmQgcHJlZGljdHMgdGhlIFBDUiB2YWx1ZXMuIEJlc2lkZXMs
Cj4+PiArQGNvbW1hbmR7cGNyLW9yYWNsZX0gYWxzbyBzdXBwb3J0cyBgYGF1dGhvcml6ZWQgcG9s
aWN5Jycgd2hpY2ggYWxsb3dzIHRoZQo+Pj4gK1BDUiBwb2xpY3kgdG8gYmUgdXBkYXRlZCB3aXRo
IGEgdmFsaWQgc2lnbmF0dXJlLCBzbyB0aGF0IHRoZSB1c2VyIG9ubHkKPj4+ICtuZWVkcyB0byBz
ZWFsIHRoZSByYW5kb20gZGlzayBrZXkgb25jZSBhbmQgdGhlbiB1cGRhdGVzIHRoZSBzaWduYXR1
cmUKPj4+ICtvZiBQQ1IgcG9saWN5IGZvciB0aGUgbGF0ZXIgY2hhbmdlcy4KPj4KPj4gLi4uIGFu
ZCB0aGVuIHRoZSB1c2VyIG5lZWRzIHRvIHVwZGF0ZSB0aGUgc2lnbmF0dXJlIG9mIHRoZSBQQ1Ig
cG9saWN5IGZvcgo+PiB0aGUgbGF0ZXIgY2hhbmdlcy4gKD8pCj4+Cj4+IEkgYW0gbm90IHN1cmUg
d2hhdCB0aGlzIG1lYW5zIHRob3VnaCBpbiBwcmFjdGljZS4KPj4KPiBUaGUgcmFuZG9tIGRpc2sg
a2V5IGlzIGZpcnN0IHNlYWxlZCB3aXRoIHRoZSB1c2VyJ3MgcHVibGljIGtleSwgYW5kIHRoZW4K
PiB0aGUgdXNlciBzaWducyB0aGUgJ3BvbGljeScsIGkuZS4gdGhlIGhhc2ggb2YgdGhlIFBDUiBo
YXNoZXMsIGFuZAo+IGFwcGVuZHMgdGhlIHNpZ25hdHVyZSBpbnRvIHRoZSBrZXkgZmlsZSBhcyB0
aGUgcGFyYW1ldGVyIGZvcgo+IFRQTTJfUG9saWN5QXV0aG9yaXplLiBGb3IgdGhlIGxhdGVyIFBD
UiBjaGFuZ2VzLCB0aGUgdXNlciBvbmx5Cj4gbmVlZHMgdG8gc2lnbiB0aGUgbmV3IHBvbGljeSBh
bmQgdXBkYXRlIHRoZSBzaWduYXR1cmUuCj4gCj4gaHR0cHM6Ly93d3cuaGFuc2VucGFydG5lcnNo
aXAuY29tL2RyYWZ0LWJvdHRvbWxleS10cG0yLWtleXMuaHRtbCNuYW1lLXRwbTJfcG9saWN5YXV0
aG9yaXplCj4gCj4gSG93IGFib3V0IHJld3JpdGluZyB0aGUgcGFyYWdyYWdoIGxpa2UgdGhpczoK
PiAKPiBAY29tbWFuZHtwY3Itb3JhY2xlfSBhbHNvIHN1cHBvcnRzIGBgYXV0aG9yaXplZCBwb2xp
Y3knJyB3aGljaCBhbGxvd3MgdGhlCj4gUENSIHBvbGljeSB0byBiZSB1cGRhdGVkIHdpdGggYSB2
YWxpZCBzaWduYXR1cmUsIHNvIHRoYXQgdGhlIHVzZXIgb25seSBzZWFscwo+IHRoZSByYW5kb20g
ZGlzayBrZXkgb25jZS4gRm9yIHRoZSBsYXRlciBjaGFuZ2VzLCB0aGUgdXNlciBqdXN0IG5lZWRz
IHRvCj4gdXBkYXRlIHRoZSBzaWduYXR1cmUgb2YgUENSIHBvbGljeS4KCllvdSBoYXZlIHRvIGRl
c2NyaWJlIHdoYXQgeW91IG1lYW4gd2l0aCAndGhlIGxhdGVyIGNoYW5nZXMnLiBTb21ldGhpbmcg
Cmxpa2UgdGhpcyBtYXliZToKCklmIGF0IHNvbWUgbGF0ZXIgdGltZSB0aGUgUENSIHZhbHVlcyBj
aGFuZ2UgZHVlIHRvIGFuIHVwZGF0ZWQgb2YgdGhlIApzeXN0ZW0ncyBmaXJtd2FyZSwgdGhlIHVz
ZXIganVzdCBuZWVkIHRvIC4uLiAgID8/CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5v
cmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
