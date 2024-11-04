Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5CDF1D1BDD9
	for <grub-devel@archiver.kernel.org>; Mon,  4 Nov 2024 18:18:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t81eo-0004eo-JL; Mon, 04 Nov 2024 13:18:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1t81eX-0004CF-I2
 for grub-devel@gnu.org; Mon, 04 Nov 2024 13:18:17 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1t81eV-0005Ip-PW
 for grub-devel@gnu.org; Mon, 04 Nov 2024 13:18:13 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 4A4HeE3U014182;
 Mon, 4 Nov 2024 18:18:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=vZy3y4
 Tz1S/oJjS86E2RpTQCvPgHI1xcXVoD0KF6gaQ=; b=EttqDqwlslLmqVoQl1v1zQ
 RL5EeEweRLAAtLzCiy/domXSK8+4cQB+LPpsfIBH0IPi+34XiQzBZEcb006LaPiJ
 +KbTZlX2KHbx74cfc0Nm8XFVWL3/O1zUNdZYm1KwO+Do8uKOGn8BkN8ZYnIwgEOL
 +gbpLhIPaUDq4QNxaeBz1cIG1PZ5fQFh191JfJhS2sp67qiTrteYoaRSQSYX0khL
 v59eotribZ1fPZXSAeCtVslcUc5jwHb8Fd81B1wJ5AFB8WwXaPm1v+9j7DT3N8xz
 e4GiksPmU3TcmcBJ0Hag+ApnfvzgcV3hes5Vb0nmMdsCh3vvv65qvHBbt7N5UcGA
 ==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 42q2v88530-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 04 Nov 2024 18:18:07 +0000 (GMT)
Received: from m0360083.ppops.net (m0360083.ppops.net [127.0.0.1])
 by pps.reinject (8.18.0.8/8.18.0.8) with ESMTP id 4A4II7dx026134;
 Mon, 4 Nov 2024 18:18:07 GMT
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 42q2v8852u-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 04 Nov 2024 18:18:06 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 4A47cRHs024230;
 Mon, 4 Nov 2024 18:18:06 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 42nxds2nvb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 04 Nov 2024 18:18:06 +0000
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com
 [10.241.53.103])
 by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 4A4II56O55771486
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 4 Nov 2024 18:18:05 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 9203A58052;
 Mon,  4 Nov 2024 18:18:05 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A79085805A;
 Mon,  4 Nov 2024 18:18:02 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Mon,  4 Nov 2024 18:18:02 +0000 (GMT)
Message-ID: <72d1ef26-4442-4ef9-8924-f846f38eeece@linux.ibm.com>
Date: Mon, 4 Nov 2024 13:18:02 -0500
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v21 22/33] tss2: Add TPM2 Software Stack (TSS2) support
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Vladimir Serbinenko <phcoder@gmail.com>
References: <20241104073208.8692-1-glin@suse.com>
 <20241104073208.8692-23-glin@suse.com>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20241104073208.8692-23-glin@suse.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: M4zzCN6SZN1x2QPcowus4ND-cQr5SnpR
X-Proofpoint-GUID: aAW1ew-fjPJ67z0uh7uIO6_mKyvPPpi5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-15_01,2024-10-11_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0
 phishscore=0 mlxlogscore=999 spamscore=0 impostorscore=0 malwarescore=0
 priorityscore=1501 mlxscore=0 clxscore=1015 adultscore=0 bulkscore=0
 suspectscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2409260000 definitions=main-2411040149
Received-SPF: pass client-ip=148.163.156.1; envelope-from=stefanb@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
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

CgpPbiAxMS80LzI0IDI6MzEgQU0sIEdhcnkgTGluIHZpYSBHcnViLWRldmVsIHdyb3RlOgo+IEEg
VHJ1c3RlZCBQbGF0Zm9ybSBNb2R1bGUgKFRQTSkgU29mdHdhcmUgU3RhY2sgKFRTUykgcHJvdmlk
ZXMgbG9naWMgdG8KPiBjb21wb3NlIGFuZCBzdWJtaXQgVFBNIGNvbW1hbmRzIGFuZCBwYXJzZSBy
ZXBvbnNlcy4KPiAKPiBBIGxpbWl0ZWQgbnVtYmVyIG9mIFRQTSBjb21tYW5kcyBtYXkgYmUgYWNj
ZXNzZWQgdmlhIHRoZSBFRkkgVENHMgo+IHByb3RvY29sLiBUaGlzIHByb3RvY29sIGV4cG9zZXMg
ZnVuY3Rpb25hbGl0eSB0aGF0IGlzIHByaW1hcmlseSBnZWFyZWQKPiB0b3dhcmQgVFBNIHVzYWdl
IHdpdGhpbiB0aGUgY29udGV4dCBvZiBTZWN1cmUgQm9vdC4gRm9yIGFsbCBvdGhlciBUUE0KPiBj
b21tYW5kcywgaG93ZXZlciwgc3VjaCBhcyBzZWFsaW5nIGFuZCB1bnNlYWxpbmcsIHRoaXMgcHJv
dG9jb2wgZG9lcyBub3QKPiBwcm92aWRlIGFueSBoZWxwLCB3aXRoIHRoZSBleGNlcHRpb24gb2Yg
cGFzc3Rocm91Z2ggY29tbWFuZCBzdWJtaXNzaW9uLgo+IAo+IFRoZSBTdWJtaXRDb21tYW5kIG1l
dGhvZCBhbGxvd3MgYSBjYWxsZXIgdG8gc2VuZCByYXcgY29tbWFuZHMgdG8gdGhlCj4gc3lzdGVt
J3MgVFBNIGFuZCB0byByZWNlaXZlIHRoZSBjb3JyZXNwb25kaW5nIHJlc3BvbnNlLiBUaGVzZQo+
IGNvbW1hbmQvcmVzcG9uc2UgcGFpcnMgYXJlIGZvcm1hdHRlZCB1c2luZyB0aGUgVFBNIHdpcmUg
cHJvdG9jb2wuIFRvCj4gY29uc3RydWN0IGNvbW1hbmRzIGluIHRoaXMgd2F5LCBhbmQgdG8gcGFy
c2UgdGhlIFRQTSdzIHJlc3BvbnNlLCBpdCBpcwo+IG5lY2Vzc2FyeSB0bywgZmlyc3QsIHBvc3Nl
c3Mga25vd2xlZGdlIG9mIHRoZSB2YXJpb3VzIFRQTSBzdHJ1Y3R1cmVzLCBhbmQsCj4gc2Vjb25k
LCBvZiB0aGUgVFBNIHdpcmUgcHJvdG9jb2wgaXRzZWxmLgo+IAo+IEFzIHN1Y2gsIHRoaXMgcGF0
Y2ggaW5jbHVkZXMgaW1wbGVtZW50YXRpb25zIG9mIHZhcmlvdXMgZ3J1Yl90cG0yXyogZnVuY3Rp
b25zCj4gKGludmVudG9yaWVkIGJlbG93KSwgYW5kIGxvZ2ljIHRvIHdyaXRlIGFuZCByZWFkIGNv
bW1hbmQgYW5kIHJlc3BvbnNlCj4gYnVmZmVycywgcmVzcGVjdGl2ZWx5LCB1c2luZyB0aGUgVFBN
IHdpcmUgcHJvdG9jb2wuCj4gCj4gRnVuY3Rpb25zOgo+ICAgKiBncnViX3RwbTJfY3JlYXRlKCkK
PiAgICogZ3J1Yl90cG0yX2NyZWF0ZXByaW1hcnkoKQo+ICAgKiBncnViX3RwbTJfZXZpY3Rjb250
cm9sKCkKPiAgICogZ3J1Yl90cG0yX2ZsdXNoY29udGV4dCgpCj4gICAqIGdydWJfdHBtMl9sb2Fk
KCkKPiAgICogZ3J1Yl90cG0yX3Bjcl9yZWFkKCkKPiAgICogZ3J1Yl90cG0yX3BvbGljeWdldGRp
Z2VzdCgpCj4gICAqIGdydWJfdHBtMl9wb2xpY3lwY3IoKQo+ICAgKiBncnViX3RwbTJfcmVhZHB1
YmxpYygpCj4gICAqIGdydWJfdHBtMl9zdGFydGF1dGhzZXNzaW9uKCkKPiAgICogZ3J1Yl90cG0y
X3Vuc2VhbCgpCj4gICAqIGdydWJfdHBtMl9sb2FkZXh0ZXJuYWwoKQo+ICAgKiBncnViX3RwbTJf
aGFzaCgpCj4gICAqIGdydWJfdHBtMl92ZXJpZnlzaWduYXR1cmUoKQo+ICAgKiBncnViX3RwbTJf
cG9saWN5YXV0aG9yaXplKCkKPiAgICogZ3J1Yl90cG0yX3Rlc3RwYXJtcygpCj4gCj4gQ2M6IFN0
ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGludXguaWJtLmNvbT4KPiBTaWduZWQtb2ZmLWJ5OiBIZXJu
YW4gR2F0dGEgPGhlZ2F0dGFAbGludXgubWljcm9zb2Z0LmNvbT4KPiBTaWduZWQtb2ZmLWJ5OiBH
YXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KPiBSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5p
ZWwua2lwZXJAb3JhY2xlLmNvbT4KClJldmlld2VkLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5i
QGxpbnV4LmlibS5jb20+CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
