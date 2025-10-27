Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C34DACCF9EB
	for <grub-devel@archiver.kernel.org>; Mon, 27 Oct 2025 05:46:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vDG30-0004ys-BM; Mon, 27 Oct 2025 01:45:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vDG2s-0004yW-7l
 for grub-devel@gnu.org; Mon, 27 Oct 2025 01:45:35 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vDG2p-00015s-SE
 for grub-devel@gnu.org; Mon, 27 Oct 2025 01:45:29 -0400
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 59Q4vHrx006155;
 Mon, 27 Oct 2025 05:45:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=8/US4d
 492HQUI2mjQ/ayxwdO491LkJuyiS3TGgxybio=; b=BOWob4i7tXa377gQKMKCSY
 XRAbvjRx/sIOmT1TzuvQC0VOA/aga14t/VU+BazTAYRxw5D79tFfDZicSR3iNNWK
 SfV92x+m1+Ot1UlbtN6FgrlEOQn3OWjYOyH+aAFL8cJTfO3U7ybxE30B6W3bAOu2
 1S90SVbUwuHg+HbWbvqDMM70lO5TCy2dAwdMQ7KNUc1huHCkp/YXJiSdlCHPDUvS
 hWDJrziK61ntBJ+hOzY1sELexvQqKjzFXBRVJC/0i2l9F78xr5cbz+vT7y4xYsE0
 xkN5iJoRQ1VmnCFMy4+igvJWju/tiO9OFpqLXEm0RU6QQmVDl3p/qFSZdhWHBnaQ
 ==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4a0p28w89v-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 27 Oct 2025 05:45:24 +0000 (GMT)
Received: from m0360083.ppops.net (m0360083.ppops.net [127.0.0.1])
 by pps.reinject (8.18.1.12/8.18.0.8) with ESMTP id 59R5ZQvW001987;
 Mon, 27 Oct 2025 05:45:23 GMT
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4a0p28w89t-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 27 Oct 2025 05:45:23 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 59R3n3fe009400;
 Mon, 27 Oct 2025 05:45:22 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4a1b3hutg4-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 27 Oct 2025 05:45:22 +0000
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com
 [10.241.53.100])
 by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 59R5jLLk31064594
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 27 Oct 2025 05:45:22 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id AEF9E5805D;
 Mon, 27 Oct 2025 05:45:21 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 663A558057;
 Mon, 27 Oct 2025 05:45:21 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 27 Oct 2025 05:45:21 +0000 (GMT)
MIME-Version: 1.0
Date: Mon, 27 Oct 2025 11:15:21 +0530
From: Avnish Chouhan <avnish@linux.ibm.com>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org, alec.r.brown@oracle.com, phcoder@gmail.com,
 ross.philipson@oracle.com
Subject: Re: [PATCH 0/3] Some fixes and cleanups
In-Reply-To: <mailman.17520.1761339449.1109.grub-devel@gnu.org>
References: <mailman.17520.1761339449.1109.grub-devel@gnu.org>
Message-ID: <c1f7ead308e2907e07204721986b2d3e@linux.ibm.com>
X-Sender: avnish@linux.ibm.com
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMDI1MDAxOSBTYWx0ZWRfX+/2iSr9Kxyhd
 d60H7MD4jDu2GL3MXD7JBuLCN9Wd+hJDS8kG6KvlRE6m7NYlA/K8gwPGFJCuIKv/aEDxpA7MMed
 z9LIoXnSx/wVwOm9lfu97hqZnEQEYS0DJ5hRZHHXvm6BheRZvUDvurGBn9vdu7cNGQG4ZnoP4Fq
 4E9xH6yxliooy7po7c2PgUA6V0m1WnLT2hJiE0r1c5ndv7SzeQ3GWzu8WKhDhIIPnAUjqqnK8kI
 SyOsRav9uSv2WEKHAyUCzf7nrCtiXF+DE16U2Zz7woaMAv3/REg02bY9pQvpTlpDpUxO/s/aKlB
 NISR3MapV/GRS5xg3FWThIgk5IclNhkyH36nJWlcVOE50fr+NdRY9o3tcT5YYz6fTa8tCCndqAq
 BYe3EkvUMEKpsdw/670APf5wqJDMvA==
X-Proofpoint-GUID: 9czf3EpZdWuqiA2wj4RibIncXLuS0zdI
X-Authority-Analysis: v=2.4 cv=V8ZwEOni c=1 sm=1 tr=0 ts=68ff06f4 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=x6icFKpwvdMA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=mDV3o1hIAAAA:8 a=yPCof4ZbAAAA:8 a=pGLkceISAAAA:8 a=VnNF1IyMAAAA:8
 a=1N6g-BNQN2fTbSeizRwA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=HhbK4dLum7pmb74im6QT:22
X-Proofpoint-ORIG-GUID: O10kf8lZ5HZ8vklSh9H5LD91f_MTzPnD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-27_02,2025-10-22_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 lowpriorityscore=0 malwarescore=0
 adultscore=0 bulkscore=0 spamscore=0 clxscore=1011 suspectscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2510020000
 definitions=main-2510250019
Received-SPF: pass client-ip=148.163.156.1; envelope-from=avnish@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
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

T24gMjAyNS0xMC0yNSAwMjoyNywgZ3J1Yi1kZXZlbC1yZXF1ZXN0QGdudS5vcmcgd3JvdGU6Cj4g
TWVzc2FnZTogMQo+IERhdGU6IEZyaSwgMjQgT2N0IDIwMjUgMjI6NTY6MjkgKzAyMDAKPiBGcm9t
OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgo+IFRvOiBncnViLWRldmVs
QGdudS5vcmcKPiBDYzogYWxlYy5yLmJyb3duQG9yYWNsZS5jb20sIHBoY29kZXJAZ21haWwuY29t
LAo+IAlyb3NzLnBoaWxpcHNvbkBvcmFjbGUuY29tCj4gU3ViamVjdDogW1BBVENIIDAvM10gU29t
ZSBmaXhlcyBhbmQgY2xlYW51cHMKPiBNZXNzYWdlLUlEOiA8MjAyNTEwMjQyMDU2MzIuMTUxMDgt
MS1kYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KPiBDb250ZW50LVR5cGU6IHRleHQvcGxhaW4KPiAK
PiBIZXksCj4gCj4gQXMgaW4gc3ViamVjdC4uLgo+IAo+IERhbmllbAo+IAo+IERhbmllbCBLaXBl
ciAoMyk6Cj4gICAgICAgYm9vdHN0cmFwOiBGaXggcGF0Y2hpbmcgd2FybmluZ3MKPiAgICAgICBs
aWIveHplbWJlZC94el9kZWNfc3RyZWFtOiBSZXBsYWNlIGdydWJfbWVtY3B5KCkgY2FsbCB3aXRo
IAo+IG1lbWNweSgpCj4gICAgICAgYnVpbGQ6IEFkZCBhcHBlbmRlZCBzaWduYXR1cmVzIGhlYWRl
ciBmaWxlIHRvIEVYVFJBX0RJU1QKPiAKPiAgY29uZi9NYWtlZmlsZS5leHRyYS1kaXN0ICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHwgMiArKwo+ICBncnViLWNvcmUvbGliL2du
dWxpYi1wYXRjaGVzL2ZpeC1yZWdjb21wLXJlc291cmNlLWxlYWsucGF0Y2ggfCA0ICsrLS0KPiAg
Z3J1Yi1jb3JlL2xpYi9nbnVsaWItcGF0Y2hlcy9maXgtdW51c2VkLXZhbHVlLnBhdGNoICAgICAg
ICAgIHwgMiArLQo+ICBncnViLWNvcmUvbGliL3h6ZW1iZWQveHpfZGVjX3N0cmVhbS5jICAgICAg
ICAgICAgICAgICAgICAgICAgfCAzICstLQo+ICA0IGZpbGVzIGNoYW5nZWQsIDYgaW5zZXJ0aW9u
cygrKSwgNSBkZWxldGlvbnMoLSkKPiAKCkhpIERhbmllbCwKClBhdGNoZXMgYXJlIGxvb2tpbmcg
cGVyZmVjdCwgdGhhbmsgeW91IQoKUmV2aWV3ZWQtYnk6wqBBdm5pc2jCoENob3VoYW7CoDxhdm5p
c2hAbGludXguaWJtLmNvbT4KCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0
cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
