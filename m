Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7D6A3C4345F
	for <grub-devel@archiver.kernel.org>; Fri, 12 Apr 2024 16:18:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rvJbj-0001CL-0p; Fri, 12 Apr 2024 12:18:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1rvJbh-0001C8-1M
 for grub-devel@gnu.org; Fri, 12 Apr 2024 12:18:29 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1rvJbe-0006ep-Ur
 for grub-devel@gnu.org; Fri, 12 Apr 2024 12:18:28 -0400
Received: from pps.filterd (m0353724.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 43CFwsor008966; Fri, 12 Apr 2024 16:18:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=message-id : date :
 subject : to : cc : references : from : in-reply-to : content-type :
 content-transfer-encoding : mime-version; s=pp1;
 bh=esY4rURecB3AjhaDI38BQ5qHJhfEgZF6BpbYV9bQGXk=;
 b=s+YHK3Oajy4zYfWVkiZsyBRRuEmHNFi9nSWRVKTwYM35vEH8oU6d+oL5OEbnA2otDnJH
 2pRLN+i0Xm/U3C4IKn7FSXntWNmQksZwmUoY+jpvmR7JTmj+c+vBBpvQg0Y+wh06c6zM
 huuWnlxcGfumJvE0Q0Mm+4ByjWBSr9bMpoek8T9IlbC+P/8aJrZj/Ss6QdEys8P1s9zu
 LhK26YOouU0+So3rgMTj3VVZgnYbxxMoSB5EuCYMmwVc+WgTmm0xtl3n6vN5xCbN6hmI
 QkwJLpzrITNU5oGQJHBuPBcnjSOR3FWo5p3QyIvpFxdwURtCqs3a4NRs+3gkYKmAKNbO zg== 
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3xf5gugcxs-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 12 Apr 2024 16:18:23 +0000
Received: from m0353724.ppops.net (m0353724.ppops.net [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 43CGINjq007455;
 Fri, 12 Apr 2024 16:18:23 GMT
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3xf5gugcxq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 12 Apr 2024 16:18:23 +0000
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 43CF9Lgt021496; Fri, 12 Apr 2024 16:18:22 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 3xbjxmaj2q-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 12 Apr 2024 16:18:22 +0000
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com
 [10.39.53.228])
 by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 43CGIJ6241419474
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 12 Apr 2024 16:18:21 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 9CC7158059;
 Fri, 12 Apr 2024 16:18:19 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 5B33958055;
 Fri, 12 Apr 2024 16:18:15 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 12 Apr 2024 16:18:15 +0000 (GMT)
Message-ID: <56959dcd-f742-433f-9abe-98e1f88281c8@linux.ibm.com>
Date: Fri, 12 Apr 2024 12:18:14 -0400
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 14/20] tpm2: Support authorized policy
Content-Language: en-US
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com,
 jaredz@redhat.com, development@efficientek.com, jejb@linux.ibm.com,
 mchang@suse.com, patrick.colp@oracle.com
References: <20240412084000.4864-1-glin@suse.com>
 <20240412084000.4864-15-glin@suse.com>
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20240412084000.4864-15-glin@suse.com>
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: UYjY57s08UtDrcfTvN9iLgxa4rA8IyW0
X-Proofpoint-ORIG-GUID: I7GQAKlW6xhaOUEaS1YmBsMmYoq281bF
X-Proofpoint-UnRewURL: 0 URL was un-rewritten
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.1011,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2024-04-12_12,2024-04-09_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 mlxscore=0
 spamscore=0 mlxlogscore=999 bulkscore=0 phishscore=0 adultscore=0
 impostorscore=0 clxscore=1015 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2404010000 definitions=main-2404120119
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

CgpPbiA0LzEyLzI0IDA0OjM5LCBHYXJ5IExpbiB2aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiBUaGlz
IGNvbW1pdCBoYW5kbGVzIHRoZSBUUE0yX1BvbGljeUF1dGhvcml6ZSBjb21tYW5kIGZyb20gdGhl
IGtleSBmaWxlCj4gaW4gVFBNIDIuMCBLZXkgRmlsZSBmb3JtYXQuCj4gCj4gVFBNMl9Qb2xpY3lB
dXRob3JpemUgaXMgdGhlIGVzc2VudGlhbCBjb21tYW5kIHRvIHN1cHBvcnQgYXV0aG9yaXplZAo+
IHBvbGljeSB3aGljaCBhbGxvd3MgdGhlIHVzZXJzIHRvIHNpZ24gVFBNIHBvbGljaWVzIHdpdGgg
dGhlaXIgb3duIGtleXMuCj4gUGVyIFRQTSAyLjAgS2V5IEZpbGUoKjEpLCBDb21tYW5kUG9saWN5
IGZvciBUUE0yX1BvbGljeUF1dGhvcml6ZQo+IGNvbXByaXNlcyAnVFBNMkJfUFVCTElDIHB1Ymtl
eScsICdUUE0yQl9ESUdFU1QgcG9saWN5X3JlZicsIGFuZAo+ICdUUE1UX1NJR05BVFVSRSBzaWdu
YXR1cmUnLiBUbyB2ZXJpZnkgdGhlIHNpZ25hdHVyZSwgdGhlIGN1cnJlbnQgcG9saWN5Cj4gZGln
ZXN0IGlzIGhhc2hlZCB3aXRoIHRoZSBoYXNoIGFsZ29yaXRobSB3cml0dGVuIGluICdzaWduYXR1
cmUnLCBhbmQgdGhlbgo+ICdzaWduYXR1cmUnIGlzIHZlcmlmaWVkIHdpdGggdGhlIGhhc2hlZCBw
b2xpY3kgZGlnZXN0IGFuZCAncHVia2V5Jy4gT25jZQo+IFRQTSBhY2NlcHRzICdzaWduYXR1cmUn
LCBUUE0yX1BvbGljeUF1dGhvcml6ZSBpcyBpbnZva2VkIHRvIGF1dGhvcml6ZSB0aGUKPiBzaWdu
ZWQgcG9saWN5Lgo+IAo+IFRvIGNyZWF0ZSB0aGUga2V5IGZpbGUgd2l0aCBhdXRob3JpemVkIHBv
bGljeSwgaGVyZSBhcmUgdGhlIHBjci1vcmFjbGUoKjIpCj4gY29tbWFuZHM6Cj4gCj4gICAgIyBH
ZW5lcmF0ZSB0aGUgUlNBIGtleSBhbmQgY3JlYXRlIHRoZSBhdXRob3JpemVkIHBvbGljeSBmaWxl
Cj4gICAgJCBwY3Itb3JhY2xlIFwKPiAJLS1yc2EtZ2VuZXJhdGUta2V5IFwKPiAJLS1wcml2YXRl
LWtleSBwb2xpY3kta2V5LnBlbSBcCj4gCS0tYXV0aCBhdXRob3JpemVkLnBvbGljeSBcCj4gCWNy
ZWF0ZS1hdXRob3JpemVkLXBvbGljeSAwLDIsNCw3LDkKPiAKPiAgICAjIFNlYWwgdGhlIHNlY3Jl
dCB3aXRoIHRoZSBhdXRob3JpemVkIHBvbGljeQo+ICAgICQgcGNyLW9yYWNsZSBcCj4gCS0ta2V5
LWZvcm1hdCB0cG0yLjAgXAo+IAktLWF1dGggYXV0aG9yaXplZC5wb2xpY3kgXAo+IAktLWlucHV0
IGRpc2stc2VjcmV0LnR4dCBcCj4gCS0tb3V0cHV0IHNlYWxlZC5rZXkgXAo+IAlzZWFsLXNlY3Jl
dAo+IAo+ICAgICMgU2lnbiB0aGUgcHJlZGljdGVkIFBDUiBwb2xpY3kKPiAgICAkIHBjci1vcmFj
bGUgXAo+IAktLWtleS1mb3JtYXQgdHBtMi4wIFwKPiAJLS1wcml2YXRlLWtleSBwb2xpY3kta2V5
LnBlbSBcCj4gCS0tZnJvbSBldmVudGxvZyBcCj4gCS0tc3RvcC1ldmVudCAiZ3J1Yi1maWxlPWdy
dWIuY2ZnIiBcCj4gCS0tYWZ0ZXIgXAo+IAktLWlucHV0IHNlYWxlZC5rZXkgXAo+IAktLW91dHB1
dCBzZWFsZWQudHBtIFwKPiAJc2lnbiAwLDIsNCw3LjkKCnR5cG86IC4uLiw0LDcsOQoKPiAKPiBU
aGVuIHNwZWNpZnkgdGhlIGtleSBmaWxlIGFuZCB0aGUga2V5IHByb3RlY3RvciB0byBncnViLmNm
ZyBpbiB0aGUgRUZJCj4gc3lzdGVtIHBhcnRpdGlvbjoKPiAKPiB0cG0yX2tleV9wcm90ZWN0b3Jf
aW5pdCAtYSBSU0EgLS10cG0ya2V5PShoZDAsZ3B0MSkvYm9vdC9ncnViMi9zZWFsZWQudHBtCj4g
Y3J5cHRvbW91bnQgLXUgPFBBUlRfVVVJRD4gLVAgdHBtMgo+IAo+IEZvciBhbnkgY2hhbmdlIGlu
IHRoZSBib290IGNvbXBvbmVudHMsIGp1c3QgcnVuIHRoZSAnc2lnbicgY29tbWFuZCBhZ2Fpbgo+
IHRvIHVwZGF0ZSB0aGUgc2lnbmF0dXJlIGluIHNlYWxlZC50cG0sIGFuZCBUUE0gY2FuIHVuc2Vh
bCB0aGUga2V5IGZpbGUKPiB3aXRoIHRoZSB1cGRhdGVkIFBDUiBwb2xpY3kuCj4gCj4gKCoxKSBo
dHRwczovL3d3dy5oYW5zZW5wYXJ0bmVyc2hpcC5jb20vZHJhZnQtYm90dG9tbGV5LXRwbTIta2V5
cy5odG1sCj4gKCoyKSBodHRwczovL2dpdGh1Yi5jb20vb2tpcmNoL3Bjci1vcmFjbGUKPiAKPiBT
aWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KClJldmlld2VkLWJ5OiBTdGVm
YW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4LmlibS5jb20+CgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
