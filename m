Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6436EC4345F
	for <grub-devel@archiver.kernel.org>; Fri, 12 Apr 2024 15:30:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rvIqq-0000Xz-2t; Fri, 12 Apr 2024 11:30:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1rvIqk-0000XH-SX
 for grub-devel@gnu.org; Fri, 12 Apr 2024 11:29:59 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1rvIqh-0005Oi-I0
 for grub-devel@gnu.org; Fri, 12 Apr 2024 11:29:58 -0400
Received: from pps.filterd (m0353726.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 43CFTjV2027210; Fri, 12 Apr 2024 15:29:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=message-id : date :
 mime-version : subject : to : cc : references : from : in-reply-to :
 content-type : content-transfer-encoding; s=pp1;
 bh=As1BZfW+YKRhqOXdHbMT0iI5I+YiTBQL+RXTrrBeJNg=;
 b=mN2cs4zcAoBTXiKVqbwQS10DMNeCw/reZRpHQPO34ialgB8fhhLr/ZieIlgb8k2VTwCr
 OalE7E7TSQGLbvha//OyI1/rMgpBYcsJYZt4EGE1M5oLgoVd8Df1HzQ/rG1Fyj3yifbC
 NNhV9B+E7o8mJ6gBm0rP1/6aBTBn+DlKvrgIR6dfp4lHHhIsQRaJOTTCNF8u95zNW48E
 Eq577Log4bRCU7empMXBbIfaXisDc9G9NswJfTAYUm6SoR0eGvDJmeMk2HOUMPzn4pPa
 Z53r7iUMc0+2MdeuLwjRsqgeGjEs4sZnb+cLVbiZdSqZc11Qpo+EZEDU2Clf4HAP3r8u YQ== 
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3xf750g2bb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 12 Apr 2024 15:29:48 +0000
Received: from m0353726.ppops.net (m0353726.ppops.net [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 43CFTmol027375;
 Fri, 12 Apr 2024 15:29:48 GMT
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3xf750g29r-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 12 Apr 2024 15:29:48 +0000
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 43CDux1J019082; Fri, 12 Apr 2024 15:26:53 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3xbh40ts8c-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 12 Apr 2024 15:26:53 +0000
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com
 [10.39.53.228])
 by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 43CFQoua44433880
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 12 Apr 2024 15:26:52 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 8A7C558063;
 Fri, 12 Apr 2024 15:26:50 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 5459358055;
 Fri, 12 Apr 2024 15:26:49 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 12 Apr 2024 15:26:49 +0000 (GMT)
Message-ID: <9d48148b-101a-4e0b-9910-a1378eb10350@linux.ibm.com>
Date: Fri, 12 Apr 2024 11:26:48 -0400
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 10/20] tpm2: Add TPM Software Stack (TSS)
Content-Language: en-US
To: Gary Lin <glin@suse.com>, The development of GNU GRUB <grub-devel@gnu.org>
Cc: Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 Daniel Kiper <daniel.kiper@oracle.com>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com
References: <20240412084000.4864-1-glin@suse.com>
 <20240412084000.4864-11-glin@suse.com>
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20240412084000.4864-11-glin@suse.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: 2PRHEUUe4SiUplYMIFlbM1-n_DxIbF69
X-Proofpoint-GUID: 2EF6awRq-0WOJO3t7vWiOtqgzoAwk17Q
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.1011,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2024-04-12_12,2024-04-09_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 mlxscore=0
 priorityscore=1501 bulkscore=0 clxscore=1015 suspectscore=0
 impostorscore=0 mlxlogscore=999 spamscore=0 malwarescore=0 phishscore=0
 lowpriorityscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2404010000 definitions=main-2404120112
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

CgpPbiA0LzEyLzI0IDA0OjM5LCBHYXJ5IExpbiB3cm90ZToKPiBGcm9tOiBIZXJuYW4gR2F0dGEg
PGhlZ2F0dGFAbGludXgubWljcm9zb2Z0LmNvbT4KPiAKPiBBIFRydXN0ZWQgUGxhdGZvcm0gTW9k
dWxlIChUUE0pIFNvZnR3YXJlIFN0YWNrIChUU1MpIHByb3ZpZGVzIGxvZ2ljIHRvCj4gY29tcG9z
ZSwgc3VibWl0LCBhbmQgcGFyc2UgVFBNIGNvbW1hbmRzIGFuZCByZXNwb25zZXMuCgpjb21wb3Nl
IGFuZCBzdWJtaXQgVFBNIGNvbW1hbmRzIGFuZCBwYXJzZSByZXBvbnNlcy4KPiAKPiBBIGxpbWl0
ZWQgbnVtYmVyIG9mIFRQTSBjb21tYW5kcyBtYXkgYmUgYWNjZXNzZWQgdmlhIHRoZSBFRkkgVENH
Mgo+IHByb3RvY29sLiBUaGlzIHByb3RvY29sIGV4cG9zZXMgZnVuY3Rpb25hbGl0eSB0aGF0IGlz
IHByaW1hcmlseSBnZWFyZWQKPiB0b3dhcmQgVFBNIHVzYWdlIHdpdGhpbiB0aGUgY29udGV4dCBv
ZiBTZWN1cmUgQm9vdC4gRm9yIGFsbCBvdGhlciBUUE0KPiBjb21tYW5kcywgaG93ZXZlciwgc3Vj
aCBhcyBzZWFsaW5nIGFuZCB1bnNlYWxpbmcsIHRoaXMgcHJvdG9jb2wgZG9lcyBub3QKPiBwcm92
aWRlIGFueSBoZWxwLCB3aXRoIHRoZSBleGNlcHRpb24gb2YgcGFzc3Rocm91Z2ggY29tbWFuZCBz
dWJtaXNzaW9uLgoKT3RoZXIgcGxhdGZvcm1zIGRvbid0IGhhdmUgRUZJIGF0IGFsbC4uLgoKPiAK
PiBUaGUgU3VibWl0Q29tbWFuZCBtZXRob2QgYWxsb3dzIGEgY2FsbGVyIHRvIHNlbmQgcmF3IGNv
bW1hbmRzIHRvIHRoZQo+IHN5c3RlbSdzIFRQTSBhbmQgdG8gcmVjZWl2ZSB0aGUgY29ycmVzcG9u
ZGluZyByZXNwb25zZS4gVGhlc2UKPiBjb21tYW5kL3Jlc3BvbnNlIHBhaXJzIGFyZSBmb3JtYXR0
ZWQgdXNpbmcgdGhlIFRQTSB3aXJlIHByb3RvY29sLiBUbwo+IGNvbnN0cnVjdCBjb21tYW5kcyBp
biB0aGlzIHdheSwgYW5kIHRvIHBhcnNlIHRoZSBUUE0ncyByZXNwb25zZSwgaXQgaXMKPiBuZWNl
c3NhcnkgdG8sIGZpcnN0LCBwb3NzZXNzIGtub3dsZWRnZSBvZiB0aGUgdmFyaW91cyBUUE0gc3Ry
dWN0dXJlcywgYW5kLAo+IHNlY29uZCwgb2YgdGhlIFRQTSB3aXJlIHByb3RvY29sIGl0c2VsZi4K
PiAKPiBBcyBzdWNoLCB0aGlzIHBhdGNoIGluY2x1ZGVzIGEgc2V0IG9mIGhlYWRlciBmaWxlcyB0
aGF0IGRlZmluZSB0aGUKPiBuZWNlc3NhcnkgVFBNIHN0cnVjdHVyZXMgYW5kIFRTUyBmdW5jdGlv
bnMsIGltcGxlbWVudGF0aW9ucyBvZiB2YXJpb3VzCj4gVFBNMl8qIGZ1bmN0aW9ucyAoaW52ZW50
b3JpZWQgYmVsb3cpLCBhbmQgbG9naWMgdG8gd3JpdGUgYW5kIHJlYWQgY29tbWFuZAo+IGFuZCBy
ZXNwb25zZSBidWZmZXJzLCByZXNwZWN0aXZlbHksIHVzaW5nIHRoZSBUUE0gd2lyZSBwcm90b2Nv
bC4KPiAKPiBGdW5jdGlvbnM6IFRQTTJfQ3JlYXRlLCBUUE0yX0NyZWF0ZVByaW1hcnksIFRQTTJf
RXZpY3RDb250cm9sLAo+IFRQTTJfRmx1c2hDb250ZXh0LCBUUE0yX0xvYWQsIFRQTTJfUENSX1Jl
YWQsIFRQTTJfUG9saWN5R2V0RGlnZXN0LAo+IFRQTTJfUG9saWN5UENSLCBUUE0yX1JlYWRQdWJs
aWMsIFRQTTJfU3RhcnRBdXRoU2Vzc2lvbiwgVFBNMl9VbnNlYWwsCj4gVFBNMl9Mb2FkRXh0ZXJu
YWwsIFRQTTJfSGFzaFNlcXVlbmNlU3RhcnQsIFRQTTJfU2VxdWVuY2VVcGRhdGUsCj4gVFBNMl9T
ZXF1ZW5jZUNvbXBsZXRlLCBUUE0yX0hhc2gsIFRQTTJfVmVyaWZ5U2lnbmF0dXJlLAoKSGFzaFNl
cXVlbmNlU3RhcnQsIFNlcXVlbmNlVXBkYXRlIGFuZCBTZXF1ZW5jZUNvbXBsZXRlIGRvbid0IGhh
dmUgCmNhbGxlcnMgYW5kIGNvdWxkIGJlIHJlbW92ZWQuCgogICAgU3RlZmFuCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
