Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0BA66C4345F
	for <grub-devel@archiver.kernel.org>; Fri, 19 Apr 2024 13:12:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rxo2V-00070R-3h; Fri, 19 Apr 2024 09:12:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1rxo2K-0006wZ-GF
 for grub-devel@gnu.org; Fri, 19 Apr 2024 09:12:16 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1rxo2I-0000SG-6H
 for grub-devel@gnu.org; Fri, 19 Apr 2024 09:12:16 -0400
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 43JDAlh2003445; Fri, 19 Apr 2024 13:12:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=message-id : date :
 subject : to : cc : references : from : in-reply-to : content-type :
 content-transfer-encoding : mime-version; s=pp1;
 bh=u8ViHXAM2+X/LHx0Ta77Jmh1DAzsh1EZbmC9og7hpmU=;
 b=boOIEL7mAgBYsN7FxNp3XIt+o/vQ86Dj0mmeWa3zE77vkU/sFq3M4slSekUJ+UWHpZM7
 zW+hqBdRfeDKouhdyirQgF9sW9dQzPUkAxpnTuN5poeCE/Xw728wuDNGgzZ2HGPsY8tX
 nnlq2vzrsb9B6Y15KQ4P/Cg2r7tKm7VMB2uCXSq2cL5NF3q3+PWIuFAv0s3mfgTeksTF
 aWOPDWDLOzUauBOeD1sqU8DUm4ZUnJEAdN9YbMhZxkcvhTlW/JQoLOWyiDN7k6VI9Ray
 i7WJfhq/JgW+qw4GL5K+sRXwdkPHyZ7KLqpcVw9ZsFubhw6KrYF8eyOrKDglqqYwoWh4 EQ== 
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3xks2rg1p9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 19 Apr 2024 13:12:09 +0000
Received: from m0356517.ppops.net (m0356517.ppops.net [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 43JDC81A006083;
 Fri, 19 Apr 2024 13:12:08 GMT
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3xks2rg1p6-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 19 Apr 2024 13:12:08 +0000
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 43JCLuL1030356; Fri, 19 Apr 2024 13:12:07 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 3xkbmckr2e-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 19 Apr 2024 13:12:07 +0000
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com
 [10.39.53.228])
 by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 43JDC4Y028836418
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 19 Apr 2024 13:12:07 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D783F58055;
 Fri, 19 Apr 2024 13:12:04 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 624BA58067;
 Fri, 19 Apr 2024 13:12:01 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 19 Apr 2024 13:12:01 +0000 (GMT)
Message-ID: <3f74cbcd-3b28-426a-a768-ad3ab3906372@linux.ibm.com>
Date: Fri, 19 Apr 2024 09:12:00 -0400
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v12 20/20] tests: Add tpm2_test
Content-Language: en-US
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com,
 jaredz@redhat.com, development@efficientek.com, jejb@linux.ibm.com,
 mchang@suse.com, patrick.colp@oracle.com
References: <20240419083104.22350-1-glin@suse.com>
 <20240419083104.22350-21-glin@suse.com>
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20240419083104.22350-21-glin@suse.com>
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: IcjJVujlgMgip89utGVyVpSmveCNJd25
X-Proofpoint-ORIG-GUID: V-HPIDAXIecB0f80CxghiPxEUEE1D6t2
X-Proofpoint-UnRewURL: 0 URL was un-rewritten
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1011,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2024-04-19_09,2024-04-19_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0
 malwarescore=0 phishscore=0 suspectscore=0 spamscore=0 mlxscore=0
 clxscore=1015 lowpriorityscore=0 mlxlogscore=999 bulkscore=0
 priorityscore=1501 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2404010000 definitions=main-2404190099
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

CgpPbiA0LzE5LzI0IDA0OjMxLCBHYXJ5IExpbiB2aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiBGb3Ig
dGhlIHRwbTIgbW9kdWxlLCB0aGUgVENHMiBjb21tYW5kIHN1Ym1pc3Npb24gZnVuY3Rpb24gaXMg
dGhlIG9ubHkKPiBkaWZmZXJlbmNlIGJldHdlZW4gdGhlIGEgUUVNVSBpbnN0YW5jZSBhbmQgZ3J1
Yi1lbXUuIFRvIHRlc3QgVFBNIGtleQo+IHVuc2VhbGluZyB3aXRoIGEgUUVNVSBpbnN0YW5jZSwg
aXQgcmVxdWlyZXMgYW4gZXh0cmEgT1MgaW1hZ2UgdG8gaW52b2tlCj4gZ3J1Yi1wcm90ZWN0IHRv
IHNlYWwgdGhlIExVS1Mga2V5LCByYXRoZXIgdGhhbiBhIHNpbXBsZSBncnViLXNoZWxsIHJlc2N1
ZQo+IENEIGltYWdlLiBPbiB0aGUgb3RoZXIgaGFuZCwgZ3J1Yi1lbXUgY2FuIHNoYXJlIHRoZSBl
bXVsYXRlZCBUUE0gZGV2aWNlCj4gd2l0aCB0aGUgaG9zdCwgc28gdGhhdCB3ZSBjYW4gc2VhbCB0
aGUgTFVLUyBrZXkgb24gaG9zdCBhbmQgdGVzdCBrZXkKPiB1bnNlYWxpbmcgd2l0aCBncnViLWVt
dS4KPiAKPiBUaGlzIHRlc3Qgc2NyaXB0IGZpcnN0bHkgY3JlYXRlcyBhIHNpbXBsZSBMVUtTIGlt
YWdlIHRvIGJlIGxvYWRlZCBhcyBhCj4gbG9vcGJhY2sgZGV2aWNlIGluIGdydWItZW11LiBUaGVu
IGFuIGVtdWxhdGVkIFRQTSBkZXZpY2UgaXMgY3JlYXRlZCBieQo+IHN3dHBtX2N1c2UgYW5kIFBD
UiAwIGFuZCAxIGFyZSBleHRlbmRlZC4KPiAKPiBUaGVyZSBhcmUgc2V2ZXJhbCB0ZXN0IGNhc2Vz
IGluIHRoZSBzY3JpcHQgdG8gdGVzdCB2YXJpb3VzIHNldHRpbmdzLiBFYWNoCj4gdGVzdCBjYXNl
IHVzZXMgZ3J1Yi1wcm90ZWN0IG9yIHRwbTItdG9vbHMgdG8gc2VhbCB0aGUgTFVLUyBwYXNzd29y
ZAo+IGFnYWluc3QgUENSIDAgYW5kIFBDUiAxLiBUaGVuIGdydWItZW11IGlzIGxhdW5jaGVkIHRv
IGxvYWQgdGhlIExVS1MgaW1hZ2UsCj4gdHJ5IHRvIG1vdW50IHRoZSBpbWFnZSB3aXRoIHRwbTJf
a2V5X3Byb3RlY3Rvcl9pbml0IGFuZCBjcnlwdG9tb3VudCwgYW5kCj4gdmVyaWZ5IHRoZSByZXN1
bHQuCj4gCj4gQmFzZWQgb24gdGhlIGlkZWEgZnJvbSBNaWNoYWVsIENoYW5nLgo+IAo+IENjOiBN
aWNoYWVsIENoYW5nIDxtY2hhbmdAc3VzZS5jb20+Cj4gQ2M6IFN0ZWZhbiBCZXJnZXIgPHN0ZWZh
bmJAbGludXguaWJtLmNvbT4KPiBTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNv
bT4KPiAtLS0KPiAgIE1ha2VmaWxlLnV0aWwuZGVmICAgICAgICB8ICAgNiArCj4gICB0ZXN0cy90
cG0yX3Rlc3QuaW4gICAgICAgfCAzMTEgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysrCj4gICB0ZXN0cy91dGlsL2dydWItc2hlbGwuaW4gfCAgIDYgKy0KPiAgIDMgZmlsZXMg
Y2hhbmdlZCwgMzIyIGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKPiAgIGNyZWF0ZSBtb2Rl
IDEwMDY0NCB0ZXN0cy90cG0yX3Rlc3QuaW4KPiAKPiBkaWZmIC0tZ2l0IGEvTWFrZWZpbGUudXRp
bC5kZWYgYi9NYWtlZmlsZS51dGlsLmRlZgo+IGluZGV4IDQwYmZlNzEzZC4uOGQ0YzUzYTAzIDEw
MDY0NAo+IC0tLSBhL01ha2VmaWxlLnV0aWwuZGVmCj4gKysrIGIvTWFrZWZpbGUudXRpbC5kZWYK
PiBAQCAtMTI4MSw2ICsxMjgxLDEyIEBAIHNjcmlwdCA9IHsKPiAgICAgY29tbW9uID0gdGVzdHMv
YXNuMV90ZXN0LmluOwo+ICAgfTsKPiAgIAo+ICtzY3JpcHQgPSB7Cj4gKyAgdGVzdGNhc2UgPSBu
YXRpdmU7Cj4gKyAgbmFtZSA9IHRwbTJfdGVzdDsKPiArICBjb21tb24gPSB0ZXN0cy90cG0yX3Rl
c3QuaW47Cj4gK307Cj4gKwo+ICAgcHJvZ3JhbSA9IHsKPiAgICAgdGVzdGNhc2UgPSBuYXRpdmU7
Cj4gICAgIG5hbWUgPSBleGFtcGxlX3VuaXRfdGVzdDsKPiBkaWZmIC0tZ2l0IGEvdGVzdHMvdHBt
Ml90ZXN0LmluIGIvdGVzdHMvdHBtMl90ZXN0LmluCj4gbmV3IGZpbGUgbW9kZSAxMDA2NDQKPiBp
bmRleCAwMDAwMDAwMDAuLjY5NzMxOWM3NQo+IC0tLSAvZGV2L251bGwKPiArKysgYi90ZXN0cy90
cG0yX3Rlc3QuaW4KPiBAQCAtMCwwICsxLDMxMSBAQAo+ICsjISBAQlVJTERfU0hFQkFOR0AgLWUK
PiArCj4gKyMgVGVzdCBHUlVCcyBhYmlsaXR5IHRvIHVuc2VhbCBhIExVS1Mga2V5IHdpdGggVFBN
IDIuMAo+ICsjIENvcHlyaWdodCAoQykgMjAyNCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJ
bmMuCj4gKyMKPiArIyBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRl
IGl0IGFuZC9vciBtb2RpZnkKPiArIyBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5l
cmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQo+ICsjIHRoZSBGcmVlIFNvZnR3YXJl
IEZvdW5kYXRpb24sIGVpdGhlciB2ZXJzaW9uIDMgb2YgdGhlIExpY2Vuc2UsIG9yCj4gKyMgKGF0
IHlvdXIgb3B0aW9uKSBhbnkgbGF0ZXIgdmVyc2lvbi4KPiArIwo+ICsjIEdSVUIgaXMgZGlzdHJp
YnV0ZWQgaW4gdGhlIGhvcGUgdGhhdCBpdCB3aWxsIGJlIHVzZWZ1bCwKPiArIyBidXQgV0lUSE9V
VCBBTlkgV0FSUkFOVFk7IHdpdGhvdXQgZXZlbiB0aGUgaW1wbGllZCB3YXJyYW50eSBvZgo+ICsj
IE1FUkNIQU5UQUJJTElUWSBvciBGSVRORVNTIEZPUiBBIFBBUlRJQ1VMQVIgUFVSUE9TRS4gIFNl
ZSB0aGUKPiArIyBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBmb3IgbW9yZSBkZXRhaWxzLgo+
ICsjCj4gKyMgWW91IHNob3VsZCBoYXZlIHJlY2VpdmVkIGEgY29weSBvZiB0aGUgR05VIEdlbmVy
YWwgUHVibGljIExpY2Vuc2UKPiArIyBhbG9uZyB3aXRoIEdSVUIuICBJZiBub3QsIHNlZSA8aHR0
cDovL3d3dy5nbnUub3JnL2xpY2Vuc2VzLz4uCj4gKwo+ICtncnVic2hlbGw9QGJ1aWxkZGlyQC9n
cnViLXNoZWxsCj4gKwo+ICsuICJAYnVpbGRkaXJAL2dydWItY29yZS9tb2RpbmZvLnNoIgo+ICsK
PiAraWYgWyB4JGdydWJfbW9kaW5mb19wbGF0Zm9ybSAhPSB4ZW11IF07IHRoZW4KPiArICBleGl0
IDc3Cj4gK2ZpCj4gKwo+ICtidWlsZGRpcj0iQGJ1aWxkZGlyQCIKPiArCj4gKyMgRm9yY2UgYnVp
bGQgZGlyZWN0b3J5IGNvbXBvbmVudHMKPiArUEFUSD0iJHtidWlsZGRpcn06JFBBVEgiCj4gK2V4
cG9ydCBQQVRICj4gKwo+ICtpZiBbICJ4JEVVSUQiID0gIngiIF0gOyB0aGVuCj4gKyAgRVVJRD1g
aWQgLXVgCj4gK2ZpCj4gKwo+ICtpZiBbICIkRVVJRCIgIT0gMCBdIDsgdGhlbgo+ICsgICBlY2hv
ICJub3Qgcm9vdDsgY2Fubm90IHRlc3QgdHBtMi4iCj4gKyAgIGV4aXQgOTkKPiArZmkKPiArCj4g
K2lmICEgd2hpY2ggY3J5cHRzZXR1cCA+L2Rldi9udWxsIDI+JjE7IHRoZW4KPiArICAgZWNobyAi
Y3J5cHRzZXR1cCBub3QgaW5zdGFsbGVkOyBjYW5ub3QgdGVzdCB0cG0yLiIKPiArICAgZXhpdCA5
OQo+ICtmaQo+ICsKPiAraWYgISBncmVwIC1xIHRwbV92dHBtX3Byb3h5IC9wcm9jL21vZHVsZXMg
JiYgISBtb2Rwcm9iZSB0cG1fdnRwbV9wcm94eTsgdGhlbgo+ICsgICBlY2hvICJubyB0cG1fdnRw
bV9wcm94eSBzdXBwb3J0OyBjYW5ub3QgdGVzdCB0cG0yLiIKPiArICAgZXhpdCA5OQo+ICtmaQo+
ICsKPiAraWYgISB3aGljaCBzd3RwbSA+L2Rldi9udWxsIDI+JjE7IHRoZW4KPiArICAgZWNobyAi
c3d0cG0gbm90IGluc3RhbGxlZDsgY2Fubm90IHRlc3QgdHBtMi4iCj4gKyAgIGV4aXQgOTkKPiAr
ZmkKPiArCj4gK2lmICEgd2hpY2ggdHBtMl9zdGFydHVwID4vZGV2L251bGwgMj4mMTsgdGhlbgo+
ICsgICBlY2hvICJ0cG0yLXRvb2xzIG5vdCBpbnN0YWxsZWQ7IGNhbm5vdCB0ZXN0IHRwbTIuIgo+
ICsgICBleGl0IDk5Cj4gK2ZpCj4gKwo+ICt0cG0ydGVzdGRpcj0iYG1rdGVtcCAtZCAiJHtUTVBE
SVI6LS90bXB9LyQoYmFzZW5hbWUgIiQwIikuWFhYWFhYWFhYWCJgIiB8fCBleGl0IDIwCj4gKwo+
ICtkaXNrc2l6ZT0yME0KPiArCj4gK2x1a3NmaWxlPSR0cG0ydGVzdGRpci9sdWtzLmRpc2sKPiAr
bHVrc2tleWZpbGU9JHt0cG0ydGVzdGRpcn0vcGFzc3dvcmQudHh0Cj4gKwo+ICsjIENob29zZSBh
IGxvdyBpdGVyYXRpb24gbnVtYmVyIHRvIHJlZHVjZSB0aGUgdGltZSB0byBkZWNyeXB0IHRoZSBk
aXNrCj4gK2Nzb3B0PSItLXR5cGUgbHVrczIgLS1wYmtkZiBwYmtkZjIgLS1pdGVyLXRpbWUgMTAw
MCIKPiArCj4gK3RwbTJzdGF0ZWRpcj0ke3RwbTJ0ZXN0ZGlyfS90cG0KPiArdHBtMmN0cmw9JHt0
cG0yc3RhdGVkaXJ9L2N0cmwKPiArdHBtMmxvZz0ke3RwbTJzdGF0ZWRpcn0vbG9nZmlsZQo+ICsK
PiArc2VhbGVka2V5PSR7dHBtMnRlc3RkaXJ9L3NlYWxlZC50cG0KPiArCj4gK3RpbWVvdXQ9MjAK
PiArCj4gK3Rlc3RvdXRwdXQ9JHRwbTJ0ZXN0ZGlyL3Rlc3RvdXRwdXQKPiArCj4gK3Z0ZXh0PSJU
RVNUIFZFUklGSUVEIgo+ICsKPiArIyBDcmVhdGUgdGhlIHBhc3N3b3JkIGZpbGUKPiArZWNobyAt
biAidG9wIHNlY3JldCIgPiAke2x1a3NrZXlmaWxlfQo+ICsKPiArIyBTZXR1cCBMVUtTMiBpbWFn
ZQo+ICt0cnVuY2F0ZSAtcyAke2Rpc2tzaXplfSAke2x1a3NmaWxlfSB8fCBleGl0IDIxCj4gK2Ny
eXB0c2V0dXAgbHVrc0Zvcm1hdCAtcSAke2Nzb3B0fSAke2x1a3NmaWxlfSAke2x1a3NrZXlmaWxl
fSB8fCBleGl0IDIyCj4gKwo+ICsjIFNodXRkb3duIHRoZSBzd3RwbSBpbnN0YW5jZSBvbiBleGl0
Cj4gK2NsZWFudXAoKSB7Cj4gKyAgICBSRVQ9JD8KPiArICAgIGlmIFsgLWUgIiR0cG0yY3RybCIg
XTsgdGhlbgo+ICsgICAgICAgIHN3dHBtX2lvY3RsIC1zIC0tdW5peCAke3RwbTJjdHJsfQo+ICsg
ICAgZmkKPiArICAgIGlmIFsgIiR7UkVUfSIgLWVxIDAgXTsgdGhlbgo+ICsgICAgICAgIHJtIC1y
ZiAiJHRwbTJ0ZXN0ZGlyIiB8fCA6Cj4gKyAgICBmaQo+ICt9Cj4gK3RyYXAgY2xlYW51cCBFWElU
IElOVCBURVJNIEtJTEwgUVVJVAo+ICsKPiArbWtkaXIgLXAgJHt0cG0yc3RhdGVkaXJ9Cj4gKwo+
ICsjIENyZWF0ZSB0aGUgc3d0cG0gY2hhcmRldiBpbnN0YW5uY2UKCmluc3RhbmNlCgo+ICtzd3Rw
bSBjaGFyZGV2IC0tdnRwbS1wcm94eSAtLXRwbXN0YXRlIGRpcj0ke3RwbTJzdGF0ZWRpcn0gXAo+
ICsJLS10cG0yIC0tY3RybCB0eXBlPXVuaXhpbyxwYXRoPSR7dHBtMmN0cmx9IFwKPiArCS0tZmxh
Z3Mgc3RhcnR1cC1jbGVhciAtLWRhZW1vbiA+ICR7dHBtMmxvZ30KPiArcmV0PSQ/Cj4gK2lmIFsg
IiRyZXQiIC1uZSAwIF07IHRoZW4KPiArICAgIGV4aXQgJHJldAo+ICtmaQo+ICsKPiArdHBtMmRl
dj0kKGdyZXAgIk5ldyBUUE0gZGV2aWNlIiAke3RwbTJsb2d9IHwgY3V0IC1kJyAnIC1mIDQpCgpJ
IHdvdWxkIGFkZCB0aGlzIGludG8gdGhlIGxvb3AgYmVsb3cgYmVjYXVzZSB0aW1pbmctd2lzZSBz
d3RwbSB3b3VsZCAKaGF2ZSB0byBiZSBmYXN0IHRvIGhhdmUgc2hvd24gdGhpcyBvdXRwdXQuCgo+
ICtpZiBbIC16ICIke3RwbTJkZXZ9IiBdOyB0aGVuCj4gKyAgICBleGl0IFFVSVQKPiArZmkKPiAr
Cj4gKyMgV2FpdCBmb3IgdHBtMiBjaGFyZGV2Cj4gK3dhaXQ9Mwo+ICt3aGlsZSBbICIke3dhaXR9
IiAtZ3QgMCBdOyBkbwo+ICsgICAgaWYgWyAtYyAiJHt0cG0yZGV2fSIgXTsgdGhlbgo+ICsgICAg
ICAgIGJyZWFrOwo+ICsgICAgZmkKPiArICAgIHNsZWVwIDEKPiArICAgICgod2FpdC0tKSkKPiAr
ZG9uZQo+ICtpZiBbICIkd2FpdCIgLWxlIDAgXTsgdGhlbgoKZWNobyAiVFBNIGRldmljZSBkaWQg
bm90IGFwcGVhciIKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
