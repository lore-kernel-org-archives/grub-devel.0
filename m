Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2E19DC4828D
	for <grub-devel@archiver.kernel.org>; Mon,  5 Feb 2024 08:49:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rWuf8-00076T-QF; Mon, 05 Feb 2024 03:49:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jejb@linux.ibm.com>)
 id 1rWuf6-0006vD-0y
 for grub-devel@gnu.org; Mon, 05 Feb 2024 03:49:08 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jejb@linux.ibm.com>)
 id 1rWuf3-0001jM-Vw
 for grub-devel@gnu.org; Mon, 05 Feb 2024 03:49:07 -0500
Received: from pps.filterd (m0353723.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 4158bsdo015265; Mon, 5 Feb 2024 08:49:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=message-id : subject :
 from : reply-to : to : cc : date : in-reply-to : references : content-type
 : content-transfer-encoding : mime-version; s=pp1;
 bh=quHseitkuCHhpPd5q0H9XhoqPZYZdZSypx+DPilhGOQ=;
 b=eS5J2BzeWZLs1TR8+rNczotIK767UzoSlQN/Xz1tvDwH+wazeKWVraQWQQ7Go3/TJMlZ
 1qY4wK1AI/GsHsKjKktB3NzteJnwHV/h0LsJauPIgFzMvaCTBMw6L3AD5TofpBvx+LyN
 xj00YqIQR0yfn0UVsvd3elBZ17c5ba11rxtcRd7hXU0bqWx4zizs35pwsOpjVigoHfbP
 8k7xvuysjmNvDS/imDNy+Sxk4ZUrOQF1Z/Fr/UxvHSUvJagFT2i5MORWi8DsMiRjhmRd
 a+rQzrG7JcLgJmDCeDj/juQ0Z2pw6/lRL/+LZ+MpsD71uFrV56u4SQVj+MO6B7ejPFqp Xw== 
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3w2vay070d-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 05 Feb 2024 08:49:01 +0000
Received: from m0353723.ppops.net (m0353723.ppops.net [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 4158cT1p016768;
 Mon, 5 Feb 2024 08:49:00 GMT
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3w2vay0705-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 05 Feb 2024 08:49:00 +0000
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 41567woK016137; Mon, 5 Feb 2024 08:49:00 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 3w22h1pv2x-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 05 Feb 2024 08:49:00 +0000
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com
 [10.241.53.100])
 by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 4158mxLQ30671476
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 5 Feb 2024 08:48:59 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 19EDC58059;
 Mon,  5 Feb 2024 08:48:59 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 50BCF58057;
 Mon,  5 Feb 2024 08:48:55 +0000 (GMT)
Received: from [172.20.9.170] (unknown [9.67.185.238])
 by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Mon,  5 Feb 2024 08:48:55 +0000 (GMT)
Message-ID: <88c375f40e90947ee8f345726419fed65eab0842.camel@linux.ibm.com>
Subject: Re: [PATCH v8 16/22] tpm2: Support authorized policy
From: James Bottomley <jejb@linux.ibm.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com,
 jaredz@redhat.com, development@efficientek.com, mchang@suse.com
Date: Mon, 05 Feb 2024 08:48:53 +0000
In-Reply-To: <20240205072703.fxbqwylzxmp7ejlg@GaryLaptop>
References: <20240116092100.1221-1-glin@suse.com>
 <20240116092100.1221-17-glin@suse.com>
 <65d37bd6431cd8b7071cc92b2ff83d551b221745.camel@linux.ibm.com>
 <20240117081317.rw5cfvgg5yf6joz4@GaryLaptop>
 <20240205072703.fxbqwylzxmp7ejlg@GaryLaptop>
User-Agent: Evolution 3.42.4 
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: 8pjH-JPuhatz0PKqFAJCx47bQZxHIzR-
X-Proofpoint-GUID: v4Ey8eKtZhK0ef1OeiENdKLOg3XE1x97
X-Proofpoint-UnRewURL: 0 URL was un-rewritten
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.1011,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2024-02-05_04,2024-01-31_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501
 suspectscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0 mlxscore=0
 malwarescore=0 adultscore=0 mlxlogscore=999 impostorscore=0 spamscore=0
 clxscore=1011 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2311290000 definitions=main-2402050066
Received-SPF: pass client-ip=148.163.158.5; envelope-from=jejb@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_MSPIKE_H4=-0.01,
 RCVD_IN_MSPIKE_WL=-0.01, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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

T24gTW9uLCAyMDI0LTAyLTA1IGF0IDE1OjI3ICswODAwLCBHYXJ5IExpbiB2aWEgR3J1Yi1kZXZl
bCB3cm90ZToKPiBPbiBXZWQsIEphbiAxNywgMjAyNCBhdCAwNDoxMzoxN1BNICswODAwLCBHYXJ5
IExpbiB3cm90ZToKPiA+IE9uIFR1ZSwgSmFuIDE2LCAyMDI0IGF0IDEwOjM5OjQ1QU0gLTA1MDAs
IEphbWVzIEJvdHRvbWxleSB3cm90ZToKPiA+ID4gT24gVHVlLCAyMDI0LTAxLTE2IGF0IDE3OjIw
ICswODAwLCBHYXJ5IExpbiB2aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiA+ID4gWy4uLl0KPiA+ID4g
PiAoKjEpCj4gPiA+ID4gaHR0cHM6Ly93d3cuaGFuc2VucGFydG5lcnNoaXAuY29tL2RyYWZ0LWJv
dHRvbWxleS10cG0yLWtleXMuaHRtbAo+ID4gPiA+ICgqMikgaHR0cHM6Ly9naXRodWIuY29tL29r
aXJjaC9wY3Itb3JhY2xlCj4gPiA+IAo+ID4gPiBKdXN0IGEgY3VyaW9zaXR5IHF1ZXN0aW9uLCBi
dXQgaGF2ZSB5b3UgdGVzdGVkIHRoZQo+ID4gPiBpbnRlcm9wZXJhYmlsaXR5IG9mCj4gPiA+IHBj
ci1vcmFjbGUga2V5cz/CoCBJdCBsb29rcyBsaWtlIHlvdSBnb3QgdGhlIEFTTiBoZWFkZXIgc3Ry
YWlnaHQKPiA+ID4gZnJvbQo+ID4gPiBvcGVuc3NsX3RwbTJfZW5naW5lLCBzbyBpdCBzaG91bGQg
YWxsIGp1c3Qgd29yaywgYnV0IHZlcmlmeWluZwo+ID4gPiB0aGF0IHRoZQo+ID4gPiBzZWFsL3Vu
c2VhbCBhbmQgc2lnbl90cG0yX3BvbGljeSBjb21tYW5kcyBmcm9tCj4gPiA+IG9wZW5zc2xfdHBt
Ml9lbmdpbmU6Cj4gPiA+IAo+ID4gPiBodHRwczovL2J1aWxkLm9wZW5zdXNlLm9yZy9wYWNrYWdl
L3Nob3cvc2VjdXJpdHk6dGxzL29wZW5zc2xfdHBtMl9lbmdpbmUKPiA+ID4gCj4gPiA+IGNhbiBi
ZSB1c2VkIHRvIGNyZWF0ZSBzZWFsZWQga2V5cyBmb3IgdGhpcyBjb2RlIHdvdWxkIG5pY2VseQo+
ID4gPiB2ZXJpZnkKPiA+ID4gdGhhdC4KPiA+ID4gCj4gPiBJIGhhdmUgdG8gYWRtaXQgdGhhdCB0
aGUgaW50ZXJvcGVyYWJpbGl0eSBpcyBub3QgY29uc2lkZXJlZCBzaW5jZQo+ID4gdGhlCj4gPiBz
ZWFsZWQga2V5IGlzIGRlc2lnbmVkIHRvIGJlIG9ubHkgdmFsaWQgaW4gYSBzaG9ydCB3aW5kb3cg
YW5kCj4gPiBjYXBwZWQKPiA+IGFmdGVyIGxvYWQgbGludXgga2VybmVsLiBIb3dldmVyLCBpdCdk
IGJlIG5pY2UgdG8gdmVyaWZ5IHRoZSBmb3JtYXQKPiA+IHdpdGgKPiA+IG90aGVyIHByb2dyYW1z
IGxpa2Ugb3BlbnNzbF90cG0yX2VuZ2luZS4KPiA+IAo+ID4gTXkgcGxheWdyb3VuZCBvZiBncnVi
MiBpcyBhbiBvcGVuU1VTRSBUdW1ibGV3ZWVkIFZNIGFuZAo+ID4gb3BlbnNzbF90cG0yX2VuZ2lu
ZSBpcyBhdmFpbGFibGUuIFdpbGwgY2hlY2sgaWYgdGhlIGtleSBmaWxlIGZyb20KPiA+IHBjci1v
cmFjbGUgd29ya3MgZm9yIG9wZW5zc2xfdHBtMl9lbmdpbmUuCj4gPiAKPiBJIGRpZCBxdWljayBj
aGVjaywgYW5kIHRoZSBtYWpvciBkaWZmZXJlbmNlIGJldHdlZW4gcGNyLW9yYWNsZSBhbmQKPiBv
cGVuc3NsX3RwbTJfZW5naW5lIGlzIHRoZSBhc3N1bXB0aW9uIG9mIFNSSy4gcGNyLW9yYWNsZSBj
aG9vc2UgUlNBCj4gMjA0OCBvciBhYm92ZSBmb3IgdGhlIFNSSyB0ZW1wbGF0ZSB3aGlsZSBvcGVu
c3NsX3RwbTJfZW5naW5lIGFzc3VtZXMKPiBFQ0MgdG8gYmUgdXNlZCBhcyBTUkssCgpSaWdodCB0
aGF0J3MgYmVjYXVzZSB0aGUgc3RhbmRhcmQgc2F5cyB5b3UgaGF2ZSB0byAoaW4gc2VjdGlvbiAz
LjEuNik6CgogICBJZiBhIHBlcm1hbmVudCBoYW5kbGUgKE1TTyAweDQwKSBpcyBzcGVjaWZpZWQg
dGhlbiB0aGUKICAgaW1wbGVtZW50YXRpb24gTVVTVCBydW4gVFBNMl9DcmVhdGVQcmltYXJ5IG9u
IHRoZSBoYW5kbGUgdXNpbmcgdGhlCiAgIFRDRyBzcGVjaWZpZWQgRWxsaXB0aWMgQ3VydmUgdGVt
cGxhdGUgW1RDRy1Qcm92aXNpb25dIChzZWN0aW9uIDcuNS4xCiAgIGZvciB0aGUgU3RvcmFnZSBh
bmQgb3RoZXIgc2VlZHMgb3IgNy40LjEgZm9yIHRoZSBlbmRvcnNlbWVudCBzZWVkKQogICBmb3Ig
dGhlIE5JU1QgUC0yNTYgY3VydmUgYW5kIHVzZSB0aGUgcHJpbWFyeSBrZXkgc28gZ2VuZXJhdGVk
IGFzIHRoZQogICBwYXJlbnQuCgpJdCB3YXMgZm9yIHR3byByZWFzb25zOiAxKSBzbyB3ZSBhbGwg
ZGVyaXZlIHRoZSBzYW1lIHBhcmVudCBmb3IKaW50ZXJvcGVyYWJpbGl0eSBhbmQgMikgYmVjYXVz
ZSBzb21lIFRQTXMgdGFrZSBmb3JldmVyIHRvIGRlcml2ZSBhbiBSU0EKcHJpbWFyeSAobXkgY3Vy
cmVudCBvbmUgdGFrZXMgN3MgYW5kIG15IHByZXZpb3VzIG9uZSB0b29rIDUwcykKCj4gIGFuZCBv
cGVuc3NsX3RwbTJfZW5naW5lIGZhaWxlZCB0byB1bnNlYWwgdGhlIGtleSBmaWxlCj4gY3JlYXRl
ZCBieSBwY3Itb3JhY2xlLiBBbnl3YXksIGF0IGxlYXN0ICdzaWduZWRfdHBtMl9wb2xpY3knIGNh
biBsaXN0Cj4gdGhlIHNpZ25lZCBwb2xpY2VzIGluIHRoZSBrZXkuCgpCdXMgaXMgdGhlcmUgYSBy
ZWFzb24gd2Ugc2hvdWxkbid0IGJlIGZ1bGx5IGludGVyb3BlcmFibGU/CgpKYW1lcwoKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
