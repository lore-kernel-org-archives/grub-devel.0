Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 507F0C4828D
	for <grub-devel@archiver.kernel.org>; Wed,  7 Feb 2024 09:47:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rXeWA-0002P1-RM; Wed, 07 Feb 2024 04:46:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jejb@linux.ibm.com>)
 id 1rXeW7-0002Oi-Ln
 for grub-devel@gnu.org; Wed, 07 Feb 2024 04:46:55 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jejb@linux.ibm.com>)
 id 1rXeW6-0007O5-1T
 for grub-devel@gnu.org; Wed, 07 Feb 2024 04:46:55 -0500
Received: from pps.filterd (m0353722.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 4179TS2g026042; Wed, 7 Feb 2024 09:45:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=message-id : subject :
 from : reply-to : to : cc : date : in-reply-to : references : content-type
 : content-transfer-encoding : mime-version; s=pp1;
 bh=qxAtgkwR8rywWwG6b2YykoGHrUkCUddAa2X7VXrOK6c=;
 b=bXWYMx2jhKx/ksthZZllpRBBXw9UmDJ1kI5clYMcBkFHBsELWSa6p+yWI33N64P0ybJK
 awrMOWkcYH0z/7GPpZK5rrx38exO+7UOuPQU9r4javHQbBMNgrQBVI6UHXBxxFkgM8/3
 cS4g7F7X1XMQJ+A+3w9/GHDSIz4syqYLSEsE/IUUVQBkAdt2GCJACJxITr8y25NKMRnV
 A6QC2v2ZK0m3BDGtujylP68l5RGHw3+IBlCiBSMRULggsN5ucgx98Xmsl9jn05mNYrPF
 /VBO+AOcrdb5eDLPAh7utD1HnpK/gb1fEIew1vw+YHPuDTzsH1+wZ1z478f4YYIpDcJW Tw== 
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3w47970esn-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 07 Feb 2024 09:45:49 +0000
Received: from m0353722.ppops.net (m0353722.ppops.net [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 4179VmmY005207;
 Wed, 7 Feb 2024 09:45:49 GMT
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3w47970esf-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 07 Feb 2024 09:45:49 +0000
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 41786BBP005455; Wed, 7 Feb 2024 09:45:48 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3w21akmrxm-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 07 Feb 2024 09:45:48 +0000
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com
 [10.241.53.100])
 by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 4179jmMS1245916
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 7 Feb 2024 09:45:48 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id E658058058;
 Wed,  7 Feb 2024 09:45:47 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 23BAF58057;
 Wed,  7 Feb 2024 09:45:44 +0000 (GMT)
Received: from [192.168.58.144] (unknown [9.67.183.218])
 by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed,  7 Feb 2024 09:45:43 +0000 (GMT)
Message-ID: <83b60c5a18db39f79fa6a48df0d8c89911ff0cfa.camel@linux.ibm.com>
Subject: Re: [PATCH v8 16/22] tpm2: Support authorized policy
From: James Bottomley <jejb@linux.ibm.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com,
 jaredz@redhat.com, development@efficientek.com, mchang@suse.com
Date: Wed, 07 Feb 2024 09:45:41 +0000
In-Reply-To: <20240206061211.nmri5s6vcjdceh7i@GaryLaptop>
References: <20240116092100.1221-1-glin@suse.com>
 <20240116092100.1221-17-glin@suse.com>
 <65d37bd6431cd8b7071cc92b2ff83d551b221745.camel@linux.ibm.com>
 <20240117081317.rw5cfvgg5yf6joz4@GaryLaptop>
 <20240205072703.fxbqwylzxmp7ejlg@GaryLaptop>
 <88c375f40e90947ee8f345726419fed65eab0842.camel@linux.ibm.com>
 <20240206061211.nmri5s6vcjdceh7i@GaryLaptop>
User-Agent: Evolution 3.42.4 
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: Y8sI3xQOH7lsGfVfCKDP1az-42t_m9uE
X-Proofpoint-ORIG-GUID: uuEphzgnAQsxlIN5q2m6HkuunTsaqRPn
X-Proofpoint-UnRewURL: 0 URL was un-rewritten
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.1011,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2024-02-07_03,2024-01-31_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0
 impostorscore=0 spamscore=0 bulkscore=0 mlxlogscore=999 clxscore=1015
 adultscore=0 suspectscore=0 phishscore=0 malwarescore=0 priorityscore=1501
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2311290000 definitions=main-2402070072
Received-SPF: pass client-ip=148.163.158.5; envelope-from=jejb@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

T24gVHVlLCAyMDI0LTAyLTA2IGF0IDE0OjEyICswODAwLCBHYXJ5IExpbiB2aWEgR3J1Yi1kZXZl
bCB3cm90ZToKPiBPbiBNb24sIEZlYiAwNSwgMjAyNCBhdCAwODo0ODo1M0FNICswMDAwLCBKYW1l
cyBCb3R0b21sZXkgd3JvdGU6ClsuLi5dCj4gPiBJdCB3YXMgZm9yIHR3byByZWFzb25zOiAxKSBz
byB3ZSBhbGwgZGVyaXZlIHRoZSBzYW1lIHBhcmVudCBmb3IKPiA+IGludGVyb3BlcmFiaWxpdHkg
YW5kIDIpIGJlY2F1c2Ugc29tZSBUUE1zIHRha2UgZm9yZXZlciB0byBkZXJpdmUgYW4KPiA+IFJT
QSBwcmltYXJ5IChteSBjdXJyZW50IG9uZSB0YWtlcyA3cyBhbmQgbXkgcHJldmlvdXMgb25lIHRv
b2sgNTBzKQo+ID4gCj4gVGhlIGRlZmF1bHQgdGVtcGxhdGUgb2YgU1JLIGlzIGluaGVyaXRlZCBm
cm9tIHRoZSBvcmlnaW5hbCBUUE0KPiBwYXRjaGVzLiBCZXNpZGVzLCB3ZSBnb3Qgc29tZSBvcGlu
aW9ucyBhZ2FpbnN0IEVDQyBkdXJpbmcgaW50ZXJuYWwKPiByZXZpZXcsIHNvIFJTQSByZW1haW5z
IGRlZmF1bHQuIEFzIGZvciBncnViMiwgdGhlcmUgaXMgYW4gb3B0aW9uIGZvcgo+IHRoZSBTUksg
YWxnb3JpdGhtOgo+IAo+IGh0dHBzOi8vZ2l0aHViLmNvbS9sY3AvZ3J1YjIvYmxvYi90cG0yLXVu
bG9jay12OS9ncnViLWNvcmUvdHBtMi9tb2R1bGUuYyNMMTM0LUwxNDUKPiBodHRwczovL2dpdGh1
Yi5jb20vbGNwL2dydWIyL2Jsb2IvdHBtMi11bmxvY2stdjkvZ3J1Yi1jb3JlL3RwbTIvYXJncy5j
I0w3OS1MMTM4Cj4gCj4gU28gdGhhdCB0aGUgdXNlciBjYW4gY2hvb3NlIHRoZSBwcmVmZXJyZWQg
U1JLIGFsZ29yaXRobSBsaWtlIHRoaXM6Cj4gCj4gdHBtMl9rZXlfcHJvdGVjdG9yX2luaXQgLWEg
RUNDX05JU1RfUDI1NiAtVCBzZWFsZWQudHBtCj4gCj4gQWx0aG91Z2ggdGhlIHVzZXIgc3RpbGwg
Y2FuIHNwZWNpZnkgdGhlIFNSSyB0ZW1wbGF0ZSB3aXRoIHRoZQo+IHBlcnNpc3RlbnQgaGFuZGxl
cywgSSdkIHRyeSBub3QgdG8gb2NjdXB5IHRob3NlIGhhbmRsZXMgc2luY2UgdGhvc2UKPiBhcmUg
bGltaXRlZCByZXNvdXJjZXMuIElzIGl0IHBvc3NpYmxlIHRvIHJlbGF4IHRoZSBzdGFuZGFyZCBh
IGJpdCB0bwo+IGFsbG93IHRoZSBTUksgYWxnb3JpdGhtIHRvIGJlIGNob3Nlbj8KCgpJdCdzIHN0
aWxsIGFuIGV2b2x2aW5nIHN0YW5kYXJkLCBzbyBhbnl0aGluZyByZWFzb25hYmxlIGNhbiBiZSBh
ZGRlZC4gCkhvd2V2ZXIsIHdoYXQgSSAoYW5kIHRoZSBvdGhlciBwZW9wbGUgdXNpbmcgaXQpIHdh
bnQgaXMgdGhhdCBldmVyeXRoaW5nCmJlIHNlYW1sZXNzICh0aGUga2V5IGZpbGUgc2F5cyBldmVy
eXRoaW5nIGFuZCB0aGUgdXNlciBkb2Vzbid0IG5lZWQgdG8Kc2VsZWN0IGFueXRoaW5nKSwgc28g
aWYgd2UgYWRkIGFuIFJTQSBFQyBwcmltYXJ5IGRlcml2YXRpb24sIGV2ZXJ5dGhpbmcKanVzdCB3
b3JrcyB3aXRob3V0IHRoZSB1c2VyIGhhdmluZyB0byBrbm93IChzbyBpdCBuZWVkcyB0byBiZSBh
CnByb3BlcnR5IGluIHRoZSBrZXkgZmlsZSkuICBJZiB5b3UgY2FuIGNvbWUgdXAgd2l0aCBhIHdh
eSBvZiBkb2luZwp0aGlzLCBhYnNvbHV0ZWx5IGl0IGNhbiBiZSBhZGRlZC4KCkphbWVzCgoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
