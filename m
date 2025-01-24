Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 25BD6C02181
	for <grub-devel@archiver.kernel.org>; Fri, 24 Jan 2025 10:42:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tbH8p-0002ai-SG; Fri, 24 Jan 2025 05:42:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1tbH8n-0002a1-OI
 for grub-devel@gnu.org; Fri, 24 Jan 2025 05:42:21 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1tbH8l-0003jT-KM
 for grub-devel@gnu.org; Fri, 24 Jan 2025 05:42:21 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 50O9Nmo7019250;
 Fri, 24 Jan 2025 10:42:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=teMgvX
 XqJzlmUQY0K2stJaHe8GelmOGD1VFeEvqcxjU=; b=P6tLcYiL+1VsGg9c1vAbMw
 fNdHf/bjy9bGcrZIRKXQsyniuN4Y+dmRRh2haj/lysJU0W7A7mL/3mJXZApyWG0u
 ceb+9w4vxONtD2vSxu3PEhOJD0fY/LTFvH3Fe1zoS2mzffMCL+r8eyF5mNebmC1y
 YW15FIJvi6uGkjJ+UVRFx8b3zFOS7b+o/Tppi8SQxy1+JCS23vK9mRoZlsxcjHth
 JvTC+6u4oto2weA72QXORtDJKL8YJqvIoxc15cjODmQbmJ3fCNN62Dwgm9eYRLsU
 5Wbqlgk7Q5mE94rQ8REEEaKsA54vq68A062CLzLJpxazawoKFN+hOQ3HTHfrs8BA
 ==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 44c0x93869-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 24 Jan 2025 10:42:15 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 50O7goZ5024307;
 Fri, 24 Jan 2025 10:42:14 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 448q0yk4je-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 24 Jan 2025 10:42:14 +0000
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com
 [10.39.53.230])
 by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 50OAgDWw28967198
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 24 Jan 2025 10:42:13 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 3F98D5805F;
 Fri, 24 Jan 2025 10:42:13 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 7FDB258054;
 Fri, 24 Jan 2025 10:42:12 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 24 Jan 2025 10:42:12 +0000 (GMT)
MIME-Version: 1.0
Date: Fri, 24 Jan 2025 16:12:12 +0530
From: Avnish Chouhan <avnish@linux.ibm.com>
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, stefanb@linux.ibm.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com, daniel.kiper@oracle.com
Subject: Re: [PATCH v1 06/21] crypto: move storage for grub_crypto_pk_* to
 crypto.c
In-Reply-To: <20241218145647.1390837-7-sudhakar@linux.ibm.com>
References: <20241218145647.1390837-1-sudhakar@linux.ibm.com>
 <20241218145647.1390837-7-sudhakar@linux.ibm.com>
Message-ID: <592c195659239302db8bb888d07b0eac@linux.ibm.com>
X-Sender: avnish@linux.ibm.com
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: 6Ya2t2Rrw6Ya9j30Fl1R3UL8afA9KCPP
X-Proofpoint-ORIG-GUID: 6Ya2t2Rrw6Ya9j30Fl1R3UL8afA9KCPP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-01-24_04,2025-01-23_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0
 mlxlogscore=999 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 mlxscore=0 suspectscore=0 spamscore=0
 clxscore=1015 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2411120000 definitions=main-2501240076
Received-SPF: pass client-ip=148.163.156.1; envelope-from=avnish@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=-0.043, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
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

ClJldmlld2VkLWJ5OsKgQXZuaXNowqBDaG91aGFuwqA8YXZuaXNoQGxpbnV4LmlibS5jb20+CgpP
biAyMDI0LTEyLTE4IDIwOjI2LCBTdWRoYWthciBLdXBwdXNhbXkgd3JvdGU6Cj4gRnJvbTogRGFu
aWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+Cj4gCj4gVGhlIHdheSBnY3J5X3JzYSBhbmQgZnJp
ZW5kcyAodGhlIGFzeW1tZXRyaWMgY2lwaGVycykgYXJlIGxvYWRlZCBmb3IgCj4gdGhlCj4gcGdw
IG1vZHVsZSBpcyBhIGJpdCBxdWlya3kuCj4gCj4gaW5jbHVkZS9ncnViL2NyeXB0by5oIGNvbnRh
aW5zOgo+ICAgZXh0ZXJuIHN0cnVjdCBnY3J5X3BrX3NwZWMgKmdydWJfY3J5cHRvX3BrX3JzYTsK
PiAKPiBjb21tYW5kcy9wZ3AuYyBjb250YWlucyB0aGUgYWN0dWFsIHN0b3JhZ2U6Cj4gICBzdHJ1
Y3QgZ2NyeV9wa19zcGVjICpncnViX2NyeXB0b19wa19yc2E7Cj4gCj4gQW5kIHRoZSBtb2R1bGUg
aXRzZWxmIHNhdmVzIHRvIHRoZSBzdG9yYWdlIGluIHBncC5jOgo+ICAgR1JVQl9NT0RfSU5JVChn
Y3J5X3JzYSkKPiAgIHsKPiAgICAgZ3J1Yl9jcnlwdG9fcGtfcnNhID0gJl9nY3J5X3B1YmtleV9z
cGVjX3JzYTsKPiAgIH0KPiAKPiBUaGlzIGlzIGFubm95aW5nOiBnY3J5X3JzYSBub3cgaGFzIGEg
ZGVwZW5kZW5jeSBvbiBwZ3AhCj4gCj4gV2Ugd2FudCB0byBiZSBhYmxlIHRvIGJyaW5nIGluIGdj
cnlfcnNhIHdpdGhvdXQgYnJpbmdpbmcgaW4gUEdQLAo+IHNvIG1vdmUgdGhlIHN0b3JhZ2UgdG8g
Y3J5cHRvLmMuCj4gCj4gUHJldmlvdXNseSwgZ2NyeV9yc2EgZGVwZW5kZWQgb24gcGdwIGFuZCBt
cGkuIE5vdyBpdCBkZXBlbmRzIG9uCj4gY3J5cHRvIGFuZCBtcGkuIEFzIHBncCBkZXBlbmRzIG9u
IGNyeXB0bywgdGhpcyBkb2Vzbid0IGFkZCBhbnkgbmV3Cj4gbW9kdWxlIGRlcGVuZGVuY2llcyB1
c2luZyB0aGUgUEdQIHZlcmZpZXIuCj4gCj4gW0ZXSVcsIHRoZSBzdG9yeSBpcyBkaWZmZXJlbnQg
Zm9yIHRoZSBzeW1tZXRyaWMgY2lwaGVycy4gY3J5cHRvZGlzawo+IGFuZCBmcmllbmRzICh6ZnMg
ZW5jcnlwdGlvbiBldGMpIHVzZSAKPiBncnViX2NyeXB0b19sb29rdXBfY2lwaGVyX2J5X25hbWUo
KQo+IHRvIGdldCBhIGNpcGhlciBoYW5kbGUuIFRoYXQgZGVwZW5kcyBvbiBncnViX2NpcGhlcnMg
YmVpbmcgcG9wdWxhdGVkCj4gYnkgcGVvcGxlIGNhbGxpbmcgZ3J1Yl9jaXBoZXJfcmVnaXN0ZXIu
IGltcG9ydF9nY3J5LnB5IGVuc3VyZXMgdGhhdCB0aGUKPiBzeW1tZXRyaWMgY2lwaGVycyBjYWxs
IGl0Ll0KPiAKPiBTaWduZWQtb2ZmLWJ5OiBEYW5pZWwgQXh0ZW5zIDxkamFAYXh0ZW5zLm5ldD4K
PiBTaWduZWQtb2ZmLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5j
b20+Cj4gLS0tCj4gIGdydWItY29yZS9jb21tYW5kcy9wZ3AuYyB8IDQgLS0tLQo+ICBncnViLWNv
cmUvbGliL2NyeXB0by5jICAgfCA0ICsrKysKPiAgMiBmaWxlcyBjaGFuZ2VkLCA0IGluc2VydGlv
bnMoKyksIDQgZGVsZXRpb25zKC0pCj4gCj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5k
cy9wZ3AuYyBiL2dydWItY29yZS9jb21tYW5kcy9wZ3AuYwo+IGluZGV4IGIwODRkYzlhMi4uYTQ1
YzIyMTNjIDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9jb21tYW5kcy9wZ3AuYwo+ICsrKyBiL2dy
dWItY29yZS9jb21tYW5kcy9wZ3AuYwo+IEBAIC0xNDcsMTAgKzE0Nyw2IEBAIGNvbnN0IGNoYXIg
Kmhhc2hlc1tdID0gewo+ICAgIFsweDBiXSA9ICJzaGEyMjQiCj4gIH07Cj4gCj4gLXN0cnVjdCBn
Y3J5X3BrX3NwZWMgKmdydWJfY3J5cHRvX3BrX2RzYTsKPiAtc3RydWN0IGdjcnlfcGtfc3BlYyAq
Z3J1Yl9jcnlwdG9fcGtfZWNkc2E7Cj4gLXN0cnVjdCBnY3J5X3BrX3NwZWMgKmdydWJfY3J5cHRv
X3BrX3JzYTsKPiAtCj4gIHN0YXRpYyBpbnQKPiAgZHNhX3BhZCAoZ2NyeV9tcGlfdCAqaG1waSwg
Z3J1Yl91aW50OF90ICpodmFsLAo+ICAJIGNvbnN0IGdjcnlfbWRfc3BlY190ICpoYXNoLCBzdHJ1
Y3QgZ3J1Yl9wdWJsaWNfc3Via2V5ICpzayk7Cj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9saWIv
Y3J5cHRvLmMgYi9ncnViLWNvcmUvbGliL2NyeXB0by5jCj4gaW5kZXggMzk2Zjc2NDEwLi5kNTNk
ZGJlMmMgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL2xpYi9jcnlwdG8uYwo+ICsrKyBiL2dydWIt
Y29yZS9saWIvY3J5cHRvLmMKPiBAQCAtMTIxLDYgKzEyMSwxMCBAQCBncnViX21kX3VucmVnaXN0
ZXIgKGdjcnlfbWRfc3BlY190ICpjaXBoZXIpCj4gICAgICAgIH0KPiAgfQo+IAo+ICtzdHJ1Y3Qg
Z2NyeV9wa19zcGVjICpncnViX2NyeXB0b19wa19kc2E7Cj4gK3N0cnVjdCBnY3J5X3BrX3NwZWMg
KmdydWJfY3J5cHRvX3BrX2VjZHNhOwo+ICtzdHJ1Y3QgZ2NyeV9wa19zcGVjICpncnViX2NyeXB0
b19wa19yc2E7Cj4gKwo+ICB2b2lkCj4gIGdydWJfY3J5cHRvX2hhc2ggKGNvbnN0IGdjcnlfbWRf
c3BlY190ICpoYXNoLCB2b2lkICpvdXQsIGNvbnN0IHZvaWQgCj4gKmluLAo+ICAJCSAgZ3J1Yl9z
aXplX3QgaW5sZW4pCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
