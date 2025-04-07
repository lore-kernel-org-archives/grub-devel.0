Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 76983C3601E
	for <grub-devel@archiver.kernel.org>; Mon,  7 Apr 2025 15:27:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u1oN0-0008Gz-01; Mon, 07 Apr 2025 11:26:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1u1oMj-00080R-UZ
 for grub-devel@gnu.org; Mon, 07 Apr 2025 11:26:27 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1u1oMh-0008Lm-Fe
 for grub-devel@gnu.org; Mon, 07 Apr 2025 11:26:25 -0400
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 537E3KZZ025701;
 Mon, 7 Apr 2025 15:26:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=qGCjhg
 JT6yJDUaLcyIhtLk732oVxROgkV3tm7GbIvOE=; b=tMdq8InJId91CP617u+rv8
 7hb41KyoCU9ySQOMkZqBrjYKokhgv8xje7WVndAUK0uIdcAAy6p4j7y1Guaw91Vp
 I0QJW9hf9p4HHLSS54E7PUSvesioA+WP2+GRb4nXHbIyEfhuwWqUrrYnacf+/Gn2
 ++zQWbpAg/zZTtv1jsdx8UXnuO6qljd28QFNHl7eODRt0TDug0D95+YE+aAA/isG
 PSnbsXhh0qDiEgUbxo1XOc5sYJIcZEqC9K0IbMrsr5+IRIvadrJT8MkQqpFMMVUM
 etCXwNy9QeCZF3LKax9PWuP0LntLV0U3IRZd6ctympisv51rnDi2/kShsNaPqiCw
 ==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 45vg4q8eqt-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 07 Apr 2025 15:26:19 +0000 (GMT)
Received: from m0356517.ppops.net (m0356517.ppops.net [127.0.0.1])
 by pps.reinject (8.18.0.8/8.18.0.8) with ESMTP id 537FOmPF011992;
 Mon, 7 Apr 2025 15:26:19 GMT
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 45vg4q8eqq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 07 Apr 2025 15:26:19 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 537FBxih017447;
 Mon, 7 Apr 2025 15:26:18 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 45uh2ke7eu-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 07 Apr 2025 15:26:18 +0000
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com
 [10.241.53.105])
 by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 537FQFKt30475000
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 7 Apr 2025 15:26:15 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 4FC9F5805D;
 Mon,  7 Apr 2025 15:26:17 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D8F7D58059;
 Mon,  7 Apr 2025 15:26:16 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Mon,  7 Apr 2025 15:26:16 +0000 (GMT)
Message-ID: <ab868029-c4f7-4509-8d76-929f060b4c68@linux.ibm.com>
Date: Mon, 7 Apr 2025 11:26:16 -0400
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 12/13] INSTALL: Document the packages needed for TPM2
 key protector tests
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 mchang@suse.com, patrick.colp@oracle.com, jejb@linux.ibm.com,
 Glenn Washburn <development@efficientek.com>,
 "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
References: <20250407082927.13697-1-glin@suse.com>
 <20250407082927.13697-13-glin@suse.com>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20250407082927.13697-13-glin@suse.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: aym8yu1s_Is8fCPKQzGDH0CqhnSdf2dU
X-Proofpoint-GUID: 0UhGahnwUfR7RVrRjXktqkgwiWgE55UF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1095,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-04-07_04,2025-04-03_03,2024-11-22_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0
 mlxscore=0 priorityscore=1501 phishscore=0 mlxlogscore=999 malwarescore=0
 clxscore=1015 suspectscore=0 spamscore=0 bulkscore=0 lowpriorityscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.19.0-2502280000
 definitions=main-2504070104
Received-SPF: pass client-ip=148.163.156.1; envelope-from=stefanb@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=0.001, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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

CgpPbiA0LzcvMjUgNDoyOSBBTSwgR2FyeSBMaW4gdmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4gVGhl
IFRQTTIga2V5IHByb3RlY3RvciB0ZXN0cyByZXF1aXJlIHR3byBleHRlcm5hbCBwYWNrYWdlczog
c3d0cG0tdG9vbHMKPiBhbmQgdHBtMi10b29scy4gQWRkIHRob3NlIHR3byBwYWNrYWdlcyB0byB0
aGUgSU5TVEFMTCBmaWxlIHRvIGluZm9ybQo+IHRoZSB1c2VyIHRvIGluc3RhbGwgdGhvc2UgcGFj
a2FnZXMgYmVmb3JlIHN0YXJ0aW5nIHRoZSBUUE0yIGtleSBwcm90ZWN0b3IKPiB0ZXN0cy4KPiAK
PiBTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KPiBSZXZpZXdlZC1ieTog
RGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KClJldmlld2VkLWJ5OiBTdGVm
YW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4LmlibS5jb20+Cgo+IC0tLQo+ICAgSU5TVEFMTCB8IDEg
Kwo+ICAgMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspCj4gCj4gZGlmZiAtLWdpdCBhL0lO
U1RBTEwgYi9JTlNUQUxMCj4gaW5kZXggNmIwNGUzMDE2Li43MjQ1ODRjNTcgMTAwNjQ0Cj4gLS0t
IGEvSU5TVEFMTAo+ICsrKyBiL0lOU1RBTEwKPiBAQCAtNzQsNiArNzQsNyBAQCBQcmVyZXF1aXNp
dGVzIGZvciBtYWtlLWNoZWNrOgo+ICAgKiB3YW1lcmljYW4sIGZvciBncnViLWZzLXRlc3Rlcgo+
ICAgKiBtdG9vbHMsIEZBVCB0b29scyBmb3IgRUZJIHBsYXRmb3Jtcwo+ICAgKiB4Zm9udHMtdW5p
Zm9udCwgZm9yIHRoZSBmdW5jdGlvbmFsIHRlc3RzCj4gKyogc3d0cG0tdG9vbHMgYW5kIHRwbTIt
dG9vbHMsIGZvciBUUE0yIGtleSBwcm90ZWN0b3IgdGVzdHMKPiAgIAo+ICAgKiBJZiBydW5uaW5n
IGEgTGludXgga2VybmVsIHRoZSBmb2xsb3dpbmcgbW9kdWxlcyBtdXN0IGJlIGxvYWRlZDoKPiAg
ICAgLSBmdXNlLCBsb29wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
