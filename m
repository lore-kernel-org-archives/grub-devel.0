Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 77046C4345F
	for <grub-devel@archiver.kernel.org>; Fri, 19 Apr 2024 12:24:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rxnHg-00008p-Df; Fri, 19 Apr 2024 08:24:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jejb@linux.ibm.com>)
 id 1rxnHe-00008Y-7n
 for grub-devel@gnu.org; Fri, 19 Apr 2024 08:24:02 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jejb@linux.ibm.com>)
 id 1rxnHZ-00087P-EA
 for grub-devel@gnu.org; Fri, 19 Apr 2024 08:23:59 -0400
Received: from pps.filterd (m0353724.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 43JC3JZi022464; Fri, 19 Apr 2024 12:23:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=message-id : subject :
 from : reply-to : to : cc : date : in-reply-to : references : content-type
 : content-transfer-encoding : mime-version; s=pp1;
 bh=qmErh1nEJ2CT6QZ8wcnf/3H/wehBkKI6WjARbdIuOok=;
 b=QXBPybLHx8fb+v9GtsNo3420H5gcSa2lU18ArSuZRa/UUoFU99tZI3EHW2Cyb4Dl2jK0
 tMjoW+lkMImskBWhhg+9v6L3ytPNpwXEGHj42Ccuhd+D/Sk1EpMvgGMIe+3l3W6wCzuQ
 7+4Sbzob3qizeZAwFwToW8WZQFj95IRyMicDGv9m0dW/+SZotr0S77OdeVYwIpeejYJb
 M+QssxYf/CyqrF/90pTl63FBwBIbVD6bYGTYG354Daub+GxTIIW86MUcszl43IEKWMAh
 kL1Gdga/9H0CneXOvOQpIBUGyxLT291/yMl91KhbkGomRB6Yim+E54R3UidNDEovi2eo ww== 
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3xkr99r2f8-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 19 Apr 2024 12:23:52 +0000
Received: from m0353724.ppops.net (m0353724.ppops.net [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 43JCMmcq022497;
 Fri, 19 Apr 2024 12:23:51 GMT
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3xkr99r2f4-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 19 Apr 2024 12:23:51 +0000
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 43J8wejD007832; Fri, 19 Apr 2024 12:23:50 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 3xkbmcuh9m-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 19 Apr 2024 12:23:50 +0000
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com
 [10.241.53.101])
 by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 43JCNmDi46268832
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 19 Apr 2024 12:23:50 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 4D1FA5805C;
 Fri, 19 Apr 2024 12:23:48 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 904CD58051;
 Fri, 19 Apr 2024 12:23:45 +0000 (GMT)
Received: from lingrow.int.hansenpartnership.com (unknown [9.67.0.28])
 by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 19 Apr 2024 12:23:45 +0000 (GMT)
Message-ID: <b777eb3ba983ad2b4b9c31675f4fc5bd1d1a7edc.camel@linux.ibm.com>
Subject: Re: [PATCH v12 11/20] key_protector: Add TPM2 Key Protector
From: James Bottomley <jejb@linux.ibm.com>
To: Gary Lin <glin@suse.com>, The development of GNU GRUB <grub-devel@gnu.org>
Cc: Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 Daniel Kiper <daniel.kiper@oracle.com>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, mchang@suse.com, patrick.colp@oracle.com,
 Stefan Berger <stefanb@linux.ibm.com>
Date: Fri, 19 Apr 2024 08:23:44 -0400
In-Reply-To: <20240419083104.22350-12-glin@suse.com>
References: <20240419083104.22350-1-glin@suse.com>
 <20240419083104.22350-12-glin@suse.com>
User-Agent: Evolution 3.42.4 
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: XEOIvfq8pF4FNH8X5FJVHawaOFl62Ndy
X-Proofpoint-GUID: HhizAav8ahNQd9iTdofjVoY02B9o-ayk
X-Proofpoint-UnRewURL: 0 URL was un-rewritten
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1011,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2024-04-19_08,2024-04-19_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 mlxlogscore=999 adultscore=0
 bulkscore=0 phishscore=0 malwarescore=0 mlxscore=0 suspectscore=0
 priorityscore=1501 impostorscore=0 clxscore=1011 lowpriorityscore=0
 spamscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2404010000 definitions=main-2404190093
Received-SPF: pass client-ip=148.163.158.5; envelope-from=jejb@linux.ibm.com;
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCAyMDI0LTA0LTE5IGF0IDE2OjMwICswODAwLCBHYXJ5IExpbiB3cm90ZToKPiDCoMKg
IFRQTUtleSA6Oj0gU0VRVUVOQ0Ugewo+IMKgwqDCoMKgIHR5cGXCoMKgwqDCoMKgwqDCoCBPQkpF
Q1QgSURFTlRJRklFUgo+IMKgwqDCoMKgIGVtcHR5QXV0aMKgwqAgWzBdIEVYUExJQ0lUIEJPT0xF
QU4gT1BUSU9OQUwKPiDCoMKgwqDCoCBwb2xpY3nCoMKgwqDCoMKgIFsxXSBFWFBMSUNJVCBTRVFV
RU5DRSBPRiBUUE1Qb2xpY3kgT1BUSU9OQUwKPiDCoMKgwqDCoCBzZWNyZXTCoMKgwqDCoMKgIFsy
XSBFWFBMSUNJVCBPQ1RFVCBTVFJJTkcgT1BUSU9OQUwKPiDCoMKgwqDCoCBhdXRoUG9saWN5wqAg
WzNdIEVYUExJQ0lUIFNFUVVFTkNFIE9GIFRQTUF1dGhQb2xpY3kgT1BUSU9OQUwKCk5vdyB0aGF0
IHlvdSd2ZSBnb3QgcnNhUGFyZW50IFs1XSBFWFBMSUNJVCBCT09MRUFOIE9QVElPTkFMLCBjb3Vs
ZCB5b3UKdXNlIGl0PwoKU2luY2Ugbm9uZSBvZiB0aGlzIGV2ZXIgd2VudCB1cHN0cmVhbSBkbyB0
aGUgYXJndW1lbnRzIHJlYWxseSBuZWVkIHRoZQpvbGQga2V5ZmlsZSBmb3JtYXQ/ICBOby1vbmUg
c2hvdWxkIGhhdmUgY3JlYXRlZCBvbmUsIHNvIHVzaW5nIHRoZQp0cG0ya2V5IGZvcm1hdCBnb2lu
ZyBmb3J3YXJkcyBhbmQgZWxpbWluYXRpbmcgdGhlIGFkZGl0aW9uYWwgcG9saWN5CmFyZ3VtZW50
cyBzaG91bGQgc2ltcGxpZnkgdGhlIHVzZXIgZmFjaW5nIHBpZWNlLiAgRXZlbiBpZiBTVVNFIGhh
cwpyZWxlYXNlZCBzb21ldGhpbmcgd2l0aCB0aGUgb2xkIGZvcm1hdCwgc2luY2UgdGhlIG5ldyBr
ZXkgZmlsZSBoYXMgYQptb3JlIGV4cHJlc3NpdmUgcG9saWN5IGl0IHNob3VsZCBiZSBlYXN5IHRv
IGNvbnZlcnQgdG8gaXQgdG8gdGhlCnRwbTJrZXkgZm9ybWF0LgoKVGhlIG90aGVyIHRoaW5nIGlz
IHRoaXM6Cgo+ICsgICAgICAubG9uZ2FyZyAgPSAiYXN5bW1ldHJpYyIsCj4gKyAgICAgIC5zaG9y
dGFyZyA9ICdhJywKPiArICAgICAgLmZsYWdzICAgID0gMCwKPiArICAgICAgLmFyZyAgICAgID0g
TlVMTCwKPiArICAgICAgLnR5cGUgICAgID0gQVJHX1RZUEVfU1RSSU5HLAo+ICsgICAgICAuZG9j
ICAgICAgPQo+ICsJTl8oIkluIFNSSyBtb2RlLCB0aGUgdHlwZSBvZiBTUks6IFJTQSAoUlNBMjA0
OCksIFJTQTMwNzIsICIKPiArCSAgICJSU0E0MDk2LCBFQ0MgKEVDQ19OSVNUX1AyNTYpLCBFQ0Nf
TklTVF9QMzg0LCAiCj4gKwkgICAiRUNDX05JU1RfUDUyMSwgYW5kIEVDQ19TTTJfUDI1Ni4gKGRl
ZmF1bHQ6IEVDQykiKSwKClRoZSBUQ0cgaGFzIG9ubHkgZGVmaW5lZCB0d28gdHlwZXMgb2YgU1JL
IHRlbXBsYXRlcyBmb3IKaW50ZXJvcGVyYWJpbGl0eTogUC0yNTYgYW5kIFJTQTIwNDggKGJvdGgg
d2l0aCAxMjggYml0IEFFUyBzeW1tZXRyaWMKa2V5cyk6CgpodHRwczovL3RydXN0ZWRjb21wdXRp
bmdncm91cC5vcmcvcmVzb3VyY2UvaHR0cC10cnVzdGVkY29tcHV0aW5nZ3JvdXAtb3JnLXdwLWNv
bnRlbnQtdXBsb2Fkcy10Y2ctZWstY3JlZGVudGlhbC1wcm9maWxlLXYtMi01LXIyX3B1Ymxpc2hl
ZC1wZGYvCgpUaGUgb3RoZXJzIGFyZSBhbGwgbm9uLXN0YW5kYXJkIGFuZCBzaG91bGRuJ3QgYmUg
aW5jbHVkZWQgKHRoZXknbGwganVzdApjYXVzZSBpbnRlcm9wZXJhYmlsaXR5IGlzc3VlcyBmb3Ig
cGVvcGxlIHdobyBpbnNpc3Qgb24gdHJ5aW5nIG91dCBldmVyeQpvcHRpb24gYW5kIHRoZW4gY29t
cGxhaW4gYWJvdXQgdGhlIHByb2JsZW1zIHRoaXMgY2F1c2VzKS4KCkphbWVzCgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
