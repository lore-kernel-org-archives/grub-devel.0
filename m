Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E3084C4345F
	for <grub-devel@archiver.kernel.org>; Fri, 19 Apr 2024 14:01:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rxonp-0004yo-1v; Fri, 19 Apr 2024 10:01:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1rxonj-0004yO-06
 for grub-devel@gnu.org; Fri, 19 Apr 2024 10:01:15 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1rxong-0003QQ-HG
 for grub-devel@gnu.org; Fri, 19 Apr 2024 10:01:14 -0400
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 43JDXRh5027005; Fri, 19 Apr 2024 14:01:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=message-id : date :
 mime-version : subject : to : cc : references : from : in-reply-to :
 content-type : content-transfer-encoding; s=pp1;
 bh=aMaPaqy9a9Hws3WNtz66jQXR3Zf2bkAdDpB/yCa/z/Y=;
 b=i7Ho9bXX7fboo6HJEbNB5pSKzeCjmiAHaS03XOC+cLJMBqysJPDb2pH5HUwnhTLPsnt2
 tA+idpdkYaFbWMqJ2V5M+jGB9ynQ6GkkJWmm+q9XaS2WRpKudhHZccKDnUS8wilm04We
 L1qmltnP8illXxR5HDaQdIQkMSBmRNcMKm0bfsiL2zzIeaGqtkMhGRs2/sqAK72Gl7rX
 OuM8pKZ34w4p510l3TEcmHW7oPkeYDnsGBYKdBF5nZtPafjy0wgqSimfbdgMpRmxFjMH
 tB1ePABXPCB6GGFA9o6i0qHSl21Ck7Ju/8nLIxkaNl1M/Acly57MKt311T/xt7vQSRTA PA== 
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3xkskj035q-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 19 Apr 2024 14:01:06 +0000
Received: from m0360072.ppops.net (m0360072.ppops.net [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 43JDxrLS005013;
 Fri, 19 Apr 2024 14:01:05 GMT
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3xkskj035b-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 19 Apr 2024 14:01:05 +0000
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 43JCN7iA010518; Fri, 19 Apr 2024 13:56:58 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3xkbmm3xpn-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 19 Apr 2024 13:56:58 +0000
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com
 [10.39.53.228])
 by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 43JDutNr13107884
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 19 Apr 2024 13:56:57 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id B20065805B;
 Fri, 19 Apr 2024 13:56:55 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 2083D58055;
 Fri, 19 Apr 2024 13:56:54 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 19 Apr 2024 13:56:53 +0000 (GMT)
Message-ID: <13ca0d46-8e7c-418b-a858-5fdf84a29a7d@linux.ibm.com>
Date: Fri, 19 Apr 2024 09:56:53 -0400
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v12 13/20] util/grub-protect: Add new tool
Content-Language: en-US
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com,
 jaredz@redhat.com, development@efficientek.com, jejb@linux.ibm.com,
 mchang@suse.com, patrick.colp@oracle.com
References: <20240419083104.22350-1-glin@suse.com>
 <20240419083104.22350-14-glin@suse.com>
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20240419083104.22350-14-glin@suse.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: 1YRxH8_-fSVtYhdKZEqKVBbpa4_2iIBd
X-Proofpoint-GUID: Bt7EZbKLbCt_sjn1cGuC8b-6CFg5VNVC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1011,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2024-04-19_09,2024-04-19_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501
 impostorscore=0 suspectscore=0 mlxlogscore=999 mlxscore=0
 lowpriorityscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 spamscore=0 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2404010000 definitions=main-2404190105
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
OiBIZXJuYW4gR2F0dGEgPGhlZ2F0dGFAbGludXgubWljcm9zb2Z0LmNvbT4KPiAKPiBUbyB1dGls
aXplIHRoZSBrZXkgcHJvdGVjdG9ycyBmcmFtZXdvcmssIHRoZXJlIG11c3QgYmUgYSB3YXkgdG8g
cHJvdGVjdAo+IGZ1bGwtZGlzayBlbmNyeXB0aW9uIGtleXMgaW4gdGhlIGZpcnN0IHBsYWNlLiBU
aGUgZ3J1Yi1wcm90ZWN0IHRvb2wKPiBpbmNsdWRlcyBzdXBwb3J0IGZvciB0aGUgVFBNMiBrZXkg
cHJvdGVjdG9yIGJ1dCBvdGhlciBwcm90ZWN0b3JzIHRoYXQKPiByZXF1aXJlIHNldHVwIGFoZWFk
IG9mIHRpbWUgY2FuIGJlIHN1cHBvcnRlZCBpbiB0aGUgZnV0dXJlLgo+IAo+IEZvciB0aGUgVFBN
MiBrZXkgcHJvdGVjdG9yLCB0aGUgaW50ZW5kZWQgZmxvdyBpcyBmb3IgYSB1c2VyIHRvIGhhdmUg
YQo+IExVS1MgMSBvciBMVUtTIDItcHJvdGVjdGVkIGZ1bGx5LWVuY3J5cHRlZCBkaXNrLiBUaGUg
dXNlciB0aGVuIGNyZWF0ZXMgYQo+IG5ldyBMVUtTIGtleSBmaWxlLCBzYXkgYnkgcmVhZGluZyAv
ZGV2L3VyYW5kb20gaW50byBhIGZpbGUsIGFuZCBjcmVhdGVzCj4gYSBuZXcgTFVLUyBrZXkgc2xv
dCBmb3IgdGhpcyBrZXkuIFRoZW4sIHRoZSB1c2VyIGludm9rZXMgdGhlIGdydWItcHJvdGVjdAo+
IHRvb2wgdG8gc2VhbCB0aGlzIGtleSBmaWxlIHRvIGEgc2V0IG9mIFBDUnMgdXNpbmcgdGhlIHN5
c3RlbSdzIFRQTSAyLjAuCj4gVGhlIHJlc3VsdGluZyBzZWFsZWQga2V5IGZpbGUgaXMgc3RvcmVk
IGluIGFuIHVuZW5jcnlwdGVkIHBhcnRpdGlvbiBzdWNoCj4gYXMgdGhlIEVGSSBTeXN0ZW0gUGFy
dGl0aW9uIChFU1ApIHNvIHRoYXQgR1JVQiBtYXkgcmVhZCBpdC4gVGhlIHVzZXIgYWxzbwo+IGhh
cyB0byBlbnN1cmUgdGhlIGNyeXB0b21vdW50IGNvbW1hbmQgaXMgaW5jbHVkZWQgaW4gR1JVQidz
IGJvb3Qgc2NyaXB0Cj4gYW5kIHRoYXQgaXQgY2FycmllcyB0aGUgcmVxdWlzaXRlIGtleSBwcm90
ZWN0b3IgKC1QKSBwYXJhbWV0ZXIuCj4gCj4gU2FtcGxlIHVzYWdlOgo+IAo+ICQgZGQgaWY9L2Rl
di91cmFuZG9tIG9mPWx1a3Mta2V5IGJzPTEgY291bnQ9MzIKPiAkIHN1ZG8gY3J5cHRzZXR1cCBs
dWtzQWRkS2V5IC9kZXYvc2RiMSBsdWtzLWtleSAtLXBia2RmPXBia2RmMiAtLWhhc2g9c2hhNTEy
Cj4gCj4gVG8gc2VhbCB0aGUga2V5IHdpdGggVFBNIDIuMCBLZXkgRmlsZSAocmVjb21tZW5kZWQp
Ogo+IAo+ICQgc3VkbyBncnViLXByb3RlY3QgLS1hY3Rpb249YWRkIFwKPiAgICAgICAgICAgICAg
ICAgICAgICAtLXByb3RlY3Rvcj10cG0yIFwKPiAJCSAgICAtLXRwbTItcGNycz0wLDIsNCw3LDkg
XAo+ICAgICAgICAgICAgICAgICAgICAgIC0tdHBtMmtleSBcCj4gICAgICAgICAgICAgICAgICAg
ICAgLS10cG0yLWtleWZpbGU9bHVrcy1rZXkgXAo+ICAgICAgICAgICAgICAgICAgICAgIC0tdHBt
Mi1vdXRmaWxlPS9ib290L2VmaS9ib290L2dydWIyL3NlYWxlZC50cG0KPiAKPiBPciwgdG8gc2Vh
bCB0aGUga2V5IHdpdGggdGhlIHJhdyBzZWFsZWQga2V5Ogo+IAo+ICQgc3VkbyBncnViLXByb3Rl
Y3QgLS1hY3Rpb249YWRkIFwKPiAgICAgICAgICAgICAgICAgICAgICAtLXByb3RlY3Rvcj10cG0y
IFwKPiAJCSAgICAtLXRwbTItcGNycz0wLDIsNCw3LDkgXAo+ICAgICAgICAgICAgICAgICAgICAg
IC0tdHBtMi1rZXlmaWxlPWx1a3Mta2V5IFwKPiAgICAgICAgICAgICAgICAgICAgICAtLXRwbTIt
b3V0ZmlsZT0vYm9vdC9lZmkvYm9vdC9ncnViMi9zZWFsZWQua2V5Cj4gCj4gVGhlbiwgaW4gdGhl
IGJvb3Qgc2NyaXB0LCBmb3IgVFBNIDIuMCBLZXkgRmlsZToKPiAKPiB0cG0yX2tleV9wcm90ZWN0
b3JfaW5pdCAtLXRwbTJrZXk9KGhkMCxncHQxKS9ib290L2dydWIyL3NlYWxlZC50cG0KPiBjcnlw
dG9tb3VudCAtdSA8U0RCMV9VVUlEPiAtUCB0cG0yCj4gCj4gT3IsIGZvciB0aGUgcmF3IHNlYWxl
ZCBrZXk6Cj4gCj4gdHBtMl9rZXlfcHJvdGVjdG9yX2luaXQgLS1rZXlmaWxlPShoZDAsZ3B0MSkv
Ym9vdC9ncnViMi9zZWFsZWQua2V5IC0tcGNycz0wLDIsNCw3LDkKPiBjcnlwdG9tb3VudCAtdSA8
U0RCMV9VVUlEPiAtUCB0cG0yCj4gCj4gVGhlIGJlbmVmaXQgb2YgdXNpbmcgVFBNIDIuMCBLZXkg
RmlsZSBpcyB0aGF0IHRoZSBQQ1Igc2V0IGlzIGFscmVhZHkKPiB3cml0dGVuIGluIHRoZSBrZXkg
ZmlsZSwgc28gdGhlcmUgaXMgbm8gbmVlZCB0byBzcGVjaWZ5IFBDUnMgd2hlbgo+IGludm9raW5n
IHRwbTJfa2V5X3Byb3RlY3Rvcl9pbml0Lgo+IAo+IENjOiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5i
QGxpbnV4LmlibS5jb20+Cj4gU2lnbmVkLW9mZi1ieTogSGVybmFuIEdhdHRhIDxoZWdhdHRhQGxp
bnV4Lm1pY3Jvc29mdC5jb20+Cj4gU2lnbmVkLW9mZi1ieTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5j
b20+CgpSZXZpZXdlZC1ieTogU3RlZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
