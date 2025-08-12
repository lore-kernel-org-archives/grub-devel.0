Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7243EC87FCB
	for <grub-devel@archiver.kernel.org>; Tue, 12 Aug 2025 11:48:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ulnT3-0008Tm-3n; Tue, 12 Aug 2025 07:47:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1ulnSx-0008T4-VL
 for grub-devel@gnu.org; Tue, 12 Aug 2025 07:46:56 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1ulnSp-0007DR-Ql
 for grub-devel@gnu.org; Tue, 12 Aug 2025 07:46:55 -0400
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 57CAadLl011945;
 Tue, 12 Aug 2025 11:46:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=pA5BDv
 KvdPJU2timjp7houSnYLnOUw8vFhN77iiaU30=; b=j8flXv0TQzK4Wx0lmds+4t
 A5HZPty96G7I0y6YgGktLDymiMK2hdPIz8XL9NEJe/msLNEFkkcIk9xoo+GiMT/v
 zqZDMON/Cag+GOI8gyCJmPANc1pYIpMqux2j6n6GEYUAQynfWtY423ecYWHXZBQ5
 JlYIQFUuIAGzgUkzPdXPTnmbVPnHW0lC8+qa33q1NfxGhpwpE0nJfj4wjgujcUgA
 t1KF2kcdmspPxgbeQNhrAfSf5hp4RSZRzlRL+9w+vrGgdreCDpekmkN/f6pr80eo
 jbDCkrDKO0/V4B4fF1ttc1qNKl2IKRh9VgoylRh4sg9wMNCjCfPrclj8ThX/Q2tg
 ==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 48ehaa2d1k-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 12 Aug 2025 11:46:41 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 57C8kwoJ010835;
 Tue, 12 Aug 2025 11:46:40 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 48egnujcuv-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 12 Aug 2025 11:46:40 +0000
Received: from smtpav04.fra02v.mail.ibm.com (smtpav04.fra02v.mail.ibm.com
 [10.20.54.103])
 by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 57CBkaEE54723048
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 12 Aug 2025 11:46:36 GMT
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A8E4020043;
 Tue, 12 Aug 2025 11:46:36 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 7190920040;
 Tue, 12 Aug 2025 11:46:34 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.79.204.218])
 by smtpav04.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Tue, 12 Aug 2025 11:46:34 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3826.700.81\))
Subject: Re: [PATCH v6 10/20] appended signatures: Support verifying appended
 signatures
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <20250812113021.2n5mhftglikwqf5j@tomti.i.net-space.pl>
Date: Tue, 12 Aug 2025 17:16:22 +0530
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, msuchanek@suse.com, mlewando@redhat.com,
 stefanb@linux.ibm.com, avnish@linux.ibm.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com
Message-Id: <515E354F-4363-439D-ACEA-31DC398AF516@linux.ibm.com>
References: <20250729145156.3522-1-sudhakar@linux.ibm.com>
 <20250729145156.3522-11-sudhakar@linux.ibm.com>
 <20250811155436.m7tbkoyrmq4xis7b@tomti.i.net-space.pl>
 <70DBFD97-AE75-465E-BEB3-66A03875DCE1@linux.ibm.com>
 <20250812113021.2n5mhftglikwqf5j@tomti.i.net-space.pl>
To: Daniel Kiper <dkiper@net-space.pl>
X-Mailer: Apple Mail (2.3826.700.81)
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=KPRaDEFo c=1 sm=1 tr=0 ts=689b29a1 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=2OwXVqhp2XgA:10 a=i0mLYCnuDvGIUOxWQCcA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: JynK6EkU5OstJKWJzS4b9Ky8PTUTbz13
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwODEyMDEwOCBTYWx0ZWRfX6XSIPCd4bRcP
 eXHrIIbvWJYqrgQVBQqVafAEeuiOnqq6Pbd5yaeANMdUni1m7EVdw8ztxONNCbt41PuXKwrC6w2
 uS1mFELpqJsiiS5CfQm69eQlbdZB5YElajZ8VPVn6fNr+5WGyD1kzDA/sYbP66AczXizFE/UhzV
 LrvmV8JQm1OfWoDd2Tbt74ql8DfwpG+sYTtuEnC2ytDjuHpWO4jA+Rl+mpgDhCImv/ecfX4kmWG
 JXKEfxRB5Rh0qotYr60VWjAXnAhmZHY65rKGU49eSHYlqg5cl1LQKLXBYm+H48CLdVen4OxAK/c
 0hZ6MMqMC3cY97bNjg8Ik4EboTpSDmIxUVTerBIHxJ0TxyCGy0t9lE6fi/Z2b5W5P3fJetokPiy
 AKQO1dUuFTWL6mrYhdocOlrTfjk+KyB3fN57Bl+aIQrWJloiqnuDCC7gPXr7YPK8tPYyOAGP
X-Proofpoint-GUID: JynK6EkU5OstJKWJzS4b9Ky8PTUTbz13
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-08-12_06,2025-08-11_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 mlxlogscore=848 spamscore=0
 clxscore=1015 adultscore=0 priorityscore=1501 malwarescore=0
 lowpriorityscore=0 mlxscore=0 suspectscore=0 classifier=spam authscore=0
 authtc=n/a authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.19.0-2507300000 definitions=main-2508120108
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Cgo+IE9uIDEyIEF1ZyAyMDI1LCBhdCA1OjAw4oCvUE0sIERhbmllbCBLaXBlciA8ZGtpcGVyQG5l
dC1zcGFjZS5wbD4gd3JvdGU6Cj4gCj4gT24gVHVlLCBBdWcgMTIsIDIwMjUgYXQgMTA6MzA6NTVB
TSArMDUzMCwgU3VkaGFrYXIgS3VwcHVzYW15IHdyb3RlOgo+PiBUaGFuayB5b3UgRGFuaWVsLgo+
PiAKPj4+IE9uIDExIEF1ZyAyMDI1LCBhdCA5OjI04oCvUE0sIERhbmllbCBLaXBlciA8ZGtpcGVy
QG5ldC1zcGFjZS5wbD4gd3JvdGU6Cj4+PiBPbiBUdWUsIEp1bCAyOSwgMjAyNSBhdCAwODoyMTo0
NlBNICswNTMwLCBTdWRoYWthciBLdXBwdXNhbXkgd3JvdGU6Cj4gCj4gWy4uLl0KPiAKPj4+PiAr
ICBpZiAoaXNfY2VydF9yZW1vdmVkX2Zyb21fZGIgKGNlcnQpID09IGZhbHNlKQo+Pj4+ICsgICAg
ZXJyID0gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfRU9GLAo+Pj4+ICsgICAgICAgICAgICAgICAgICAg
ICAgIm5vdCBmb3VuZCBjZXJ0aWZpY2F0ZSB3aXRoIENOOiVzIGluIHRoZSBkYiBsaXN0IiwgY2Vy
dC0+c3ViamVjdCk7Cj4+PiAKPj4+IEZpcnN0IG9mIGFsbCwgSSBhbSBub3QgY29udmluY2VkIHRo
ZSBjZXJ0IHNob3VsZCBiZSByZW1vdmVkIGF1dG9tYXRpY2FsbHkKPj4+IGZyb20gdGhlIGRiLiBJ
IHRoaW5rIGl0IHdvdWxkIGJlIGJldHRlciBpZiBpdCBpcyBkb2N1bWVudGVkIGl0IHNob3VsZCBi
ZQo+Pj4gZG9uZSBtYW51YWxseS4gSG93ZXZlciwgaWYgeW91IGNvbnZpbmNlIG1lIGl0IHNob3Vs
ZCBiZSBkb25lIGF1dG9tYXRpY2FsbHkKPj4+IGhlcmUgdGhlbiBsYWNrIG9mIGNlcnQgaW4gdGhl
IGRiIHNob3VsZCBub3QgdHJpZ2dlciBhbiBlcnJvci4uLgo+PiAKPj4gSXQgaXMgbm90IGF1dG9t
YXRpY2FsbHkgcmVtb3ZpbmcgdGhlIGNlcnQgZnJvbSB0aGUgZGIgYnV0IGRvZXMgaXQgbWFudWFs
bHkKPj4gd2hlbiB1c2VyIHRyeSB0byByZW1vdmUgZGlzdHJ1c3RlZCBjZXJ0IHZpYSBhcHBlbmRf
cm1fZGJ4X2NlcnQgY29tbWFuZC4KPiAKPiBTbywgSSBtZWFuIGl0IHNob3VsZCBub3QgaGFwcGVu
IHRoZW4uLi4KCgpUaGUgcmVtb3ZhbCBvZiBjZXJ0aWZpY2F0ZSBoZXJlIGlzIG5vdCBwZXJzaXN0
IGFjY3Jvc3MgdGhlIGJvb3RzLCBpdCBpcyBvbmx5IGZvciB0aGUgY3VycmVudCBib290LgpBbHNv
LCB0aGlzIGNvbW1hbmQgYWNjZXB0cyBvbmx5IHNpZ25lZCBjZXJ0aWZpY2F0ZXMgd2hlbiBzZWN1
cmUgYm9vdCBpcyBzZXQgdG8gZW5hYmxlZC4KCkkgZG8gbm90IHVuZGVyc3RhbmQg4oCcYXV0b21h
dGljIiBhbmQg4oCcbWFudWFs4oCdIGZyb20geW91ciBwcmV2aW91cyBjb21tZW50cy4KQ291bGQg
eW91IHBsZWFzZSBlbGFiYXJhdGUgaXQuCgpUaGFua3MsClN1ZGhha2FyIAoKPiAKPiBEYW5pZWwK
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
