Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 19730CAC5B2
	for <grub-devel@archiver.kernel.org>; Wed, 18 Sep 2024 03:14:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sql9R-0003tq-Gx; Tue, 17 Sep 2024 23:14:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1sql9P-0003tQ-DY
 for grub-devel@gnu.org; Tue, 17 Sep 2024 23:14:43 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1sql9N-0000D3-8c
 for grub-devel@gnu.org; Tue, 17 Sep 2024 23:14:43 -0400
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 48HKCJoY032101;
 Wed, 18 Sep 2024 03:14:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=
 message-id:date:mime-version:subject:to:cc:references:from
 :in-reply-to:content-type:content-transfer-encoding; s=pp1; bh=g
 V0ZzmLM+qxInjljorfqkI0Z3c+aFlLdazM+Mn/fCYc=; b=Vr3sxJfnzVY/Dc/iC
 jnh3YlcvJdLTl7T8yc1DdiFUh1rIWs9ecxLdEG2+WfyURs4IzqX7Lhj1u18Qp/ab
 JDS6OAFHJzNBX8FW9UOe2twcCdA3rEs+NqRUcB+BMKMjaxFikPgiHVSAh9OmmB+U
 6Odnwukg3sFWBpBdBOtbg1LE/Nwm+U461eMRWjMnfQD8sVa6hVBoyxqFpmA9AKDb
 +lxNIx6wN8au9q3Re9ZToejLdl+ya7pCY9SZlAPR61nmMurWtJ9ionZH6/xyIJ28
 B5VtEBn3kjdwjl/+kUgj4r4K9spWPkaBC94b3gB2WghNS0xhfET2niVLWwLvXJI1
 KCwOg==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 41n3ujbh6x-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 18 Sep 2024 03:14:37 +0000 (GMT)
Received: from m0353729.ppops.net (m0353729.ppops.net [127.0.0.1])
 by pps.reinject (8.18.0.8/8.18.0.8) with ESMTP id 48I3EaqY029772;
 Wed, 18 Sep 2024 03:14:36 GMT
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 41n3ujbh6m-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 18 Sep 2024 03:14:36 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 48I302bC000642;
 Wed, 18 Sep 2024 03:14:35 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 41nn718uxv-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 18 Sep 2024 03:14:35 +0000
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com
 [10.241.53.105])
 by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 48I3EYuq44171638
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 18 Sep 2024 03:14:35 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A688A58077;
 Wed, 18 Sep 2024 03:14:34 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id B6F1858075;
 Wed, 18 Sep 2024 03:14:33 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 18 Sep 2024 03:14:33 +0000 (GMT)
Message-ID: <b01a9dbc-c1ea-4a48-b263-528926e91922@linux.ibm.com>
Date: Tue, 17 Sep 2024 23:14:33 -0400
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v19 21/33] tss2: Add TPM2 Software Stack (TSS2) support
To: Gary Lin <glin@suse.com>, The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Vladimir Serbinenko <phcoder@gmail.com>
References: <20240906091125.11570-1-glin@suse.com>
 <20240906091125.11570-22-glin@suse.com>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20240906091125.11570-22-glin@suse.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: kPkFHiEXiS6M6-xEyeerhb4cmGvD02OS
X-Proofpoint-GUID: tjv8uR4yswkPkPpwCOLjJb1UNHvusekd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.60.29
 definitions=2024-09-18_02,2024-09-16_01,2024-09-02_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501
 mlxlogscore=999 adultscore=0 phishscore=0 spamscore=0 lowpriorityscore=0
 clxscore=1015 bulkscore=0 suspectscore=0 mlxscore=0 impostorscore=0
 malwarescore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2408220000 definitions=main-2409180015
Received-SPF: pass client-ip=148.163.156.1; envelope-from=stefanb@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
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

CgpPbiA5LzYvMjQgNToxMSBBTSwgR2FyeSBMaW4gd3JvdGU6Cj4gQSBUcnVzdGVkIFBsYXRmb3Jt
IE1vZHVsZSAoVFBNKSBTb2Z0d2FyZSBTdGFjayAoVFNTKSBwcm92aWRlcyBsb2dpYyB0bwo+IGNv
bXBvc2UgYW5kIHN1Ym1pdCBUUE0gY29tbWFuZHMgYW5kIHBhcnNlIHJlcG9uc2VzLgo+IAoKPiAr
c3RhdGljIFRQTV9SQ190Cj4gK3RwbTJfc3VibWl0X2NvbW1hbmRfcmVhbCAoY29uc3QgVFBNSV9T
VF9DT01NQU5EX1RBR190IHRhZywKPiArCQkJICBjb25zdCBUUE1fQ0NfdCBjb21tYW5kQ29kZSwK
PiArCQkJICBUUE1fUkNfdCAqcmVzcG9uc2VDb2RlLAo+ICsJCQkgIGNvbnN0IHN0cnVjdCBncnVi
X3RwbTJfYnVmZmVyICppbiwKPiArCQkJICBzdHJ1Y3QgZ3J1Yl90cG0yX2J1ZmZlciAqb3V0KQo+
ICt7Cj4gKyAgZ3J1Yl9lcnJfdCBlcnI7Cj4gKyAgc3RydWN0IGdydWJfdHBtMl9idWZmZXIgYnVm
Owo+ICsgIFRQTUlfU1RfQ09NTUFORF9UQUdfdCB0YWdfb3V0Owo+ICsgIGdydWJfdWludDMyX3Qg
Y29tbWFuZF9zaXplOwo+ICsgIGdydWJfc2l6ZV90IG1heF9vdXRwdXRfc2l6ZTsKPiArCj4gKyAg
LyogTWFyc2hhbCAqLwo+ICsgIGdydWJfdHBtMl9idWZmZXJfaW5pdCAoJmJ1Zik7Cj4gKyAgZ3J1
Yl90cG0yX2J1ZmZlcl9wYWNrX3UxNiAoJmJ1ZiwgdGFnKTsKPiArICBncnViX3RwbTJfYnVmZmVy
X3BhY2tfdTMyICgmYnVmLCAwKTsKPiArICBncnViX3RwbTJfYnVmZmVyX3BhY2tfdTMyICgmYnVm
LCBjb21tYW5kQ29kZSk7Cj4gKyAgZ3J1Yl90cG0yX2J1ZmZlcl9wYWNrICgmYnVmLCBpbi0+ZGF0
YSwgaW4tPnNpemUpOwo+ICsKPiArICBpZiAoYnVmLmVycm9yICE9IDApCj4gKyAgICByZXR1cm4g
VFBNX1JDX0ZBSUxVUkU7Cj4gKwo+ICsgIGNvbW1hbmRfc2l6ZSA9IGdydWJfc3dhcF9ieXRlczMy
IChidWYuc2l6ZSk7Cj4gKyAgZ3J1Yl9tZW1jcHkgKCZidWYuZGF0YVtzaXplb2YgKGdydWJfdWlu
dDE2X3QpXSwgJmNvbW1hbmRfc2l6ZSwKPiArCSAgICAgICBzaXplb2YgKGNvbW1hbmRfc2l6ZSkp
OwoKVGhpcyBpcyBvZGQuIFNvIFVFRkkgcmVxdWlyZXMgdGhhdCB0aGUgY29tbWFuZCBzaXplIGlz
IGluIGxpdHRsZSBlbmRpYW4gCndoaWxlIHRoZSBUUE0gY29tbWFuZHMgYXJlIHR5cGljYWxseSBh
bGwgaW4gYmlnIGVuZGlhbiBmb3JtYXQ/IElmIHNvLCAKY291bGQgeW91IHB1c2ggdGhpcyBpbnRv
IHRoZSBncnViX3RjZzJfc3VibWl0X2NvbW1hbmQ/IE90aGVyIGZpcm13YXJlIApkb2Vzbid0IG5l
ZWQgdGhpcyBvZGQgZW5kaWFuZXNzIHN3aXRjaCBhbmQgY291bGQganVzdCBsZWF2ZSB0aGUgc2l6
ZSAKYXMtaXMgYW5kIGp1c3QgcGFzcyB0aGUgVFBNIGNvbW1hbmQgdG8gdGhlIGRldmljZSB3aXRo
b3V0IHN3aXRjaGluZyAKZW5kaWFuZXNzIGFnYWluLgoKSSBhbSB3b3JraW5nIG9uIGNoYW5nZXMg
Zm9yIHBwYzY0IHRvIGFsc28gc3VwcG9ydCB0aGlzLiBTbywgaW5kZWVkLCAKdGhlcmUgYXJlIHNv
bWUgcGFydHMgdGhhdCBhcmUgRUZJLXNwZWNpZmljIGF0IHRoZSBtb21lbnQuCgogICBTdGVmYW4K
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
