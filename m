Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 76A66C5B543
	for <grub-devel@archiver.kernel.org>; Thu,  5 Jun 2025 06:03:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uN3gD-0006lh-IH; Thu, 05 Jun 2025 02:02:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1uN3gB-0006lI-It
 for grub-devel@gnu.org; Thu, 05 Jun 2025 02:02:19 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1uN3g9-0002EM-Mf
 for grub-devel@gnu.org; Thu, 05 Jun 2025 02:02:19 -0400
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 55539H36008186;
 Thu, 5 Jun 2025 06:02:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=CnIBWq
 3Az85ri2GXiXcJUn98FC0WJZ8ns7EcfNyATFE=; b=XEqYGzj1e1K3hOUZscWYhj
 RcXH9eLYu6WPgHfL6YEWRUHWGIKE9KHmz2Br48Nq4bxcAvw9LKRwMPCxYrcOmb4h
 clDmsIcRK9iqbfp+lLU2U+oioxqrHIvnH9/uRLh3X1MuhIq7lypKNB3Jfbix9t0y
 rnEhf1MRtWFniAPxQk3RYbcyxyC1WJxALynJXt9mCyf0SMuXLM/aYgmLMX3xcmgS
 dsuBqqsUflwEtChSLH84VLnL8dYx4ImZ4G6fFXHxxPxxbF+rVIvVa/jPxWweIXfU
 MLiAiMyQ/UJaLAezCai8ENpjM6Q/YcqN8CFL6YpNrgLpcC6FxO1qeWQt/JjHcdTQ
 ==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 47332ygk1p-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 05 Jun 2025 06:02:12 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5554drR0012517;
 Thu, 5 Jun 2025 06:02:12 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 470et2k1u6-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 05 Jun 2025 06:02:12 +0000
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com
 [10.39.53.233])
 by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 555627a112321364
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 5 Jun 2025 06:02:07 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 6112C58062;
 Thu,  5 Jun 2025 06:02:11 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 0317858060;
 Thu,  5 Jun 2025 06:02:11 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Thu,  5 Jun 2025 06:02:10 +0000 (GMT)
MIME-Version: 1.0
Date: Thu, 05 Jun 2025 11:32:10 +0530
From: Avnish Chouhan <avnish@linux.ibm.com>
To: Alec Brown <alec.r.brown@oracle.com>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>
In-Reply-To: <CH3PR10MB6834564CB474D40E85F36552BC6DA@CH3PR10MB6834.namprd10.prod.outlook.com>
References: <mailman.2919.1747831917.8051.grub-devel@gnu.org>
 <7f60d0d1dc924a12c3bfadb029356c3c@linux.ibm.com>
 <CH3PR10MB6834564CB474D40E85F36552BC6DA@CH3PR10MB6834.namprd10.prod.outlook.com>
Message-ID: <68169d1c553d9f8f587318712fb60665@linux.ibm.com>
X-Sender: avnish@linux.ibm.com
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: npglHAtRH54E6ZOfFXbPYC98WZ--rWlM
X-Proofpoint-ORIG-GUID: npglHAtRH54E6ZOfFXbPYC98WZ--rWlM
X-Authority-Analysis: v=2.4 cv=SO9CVPvH c=1 sm=1 tr=0 ts=684132e4 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=kj9zAlcOel0A:10 a=6IFa9wvqVegA:10 a=VnNF1IyMAAAA:8 a=mDV3o1hIAAAA:8
 a=MifrXwwk-NTaxiWtszUA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNjA1MDA1MiBTYWx0ZWRfX7HCCYPgxL3TX
 PjdvP2tZIfiKixfEp+m89Gf0Rm+Uc2QPaZMwt/X9GMrmTUFOn6Adt+BdNB3UpG0XZ4PVyunDwu5
 6HBqYUY/UJMoUmAl9wgypO6xrin2VZnU+776P/HJn4J21Xg6ZGKngJgOPdGID3lTl+tF2FHSfPi
 o8YdQxrllitQK2mCglsXSvfZmP5infT2CIIICvvt6nFJMbj80v6lX8JqnMY2+PZM1UK7t+NRvFM
 uFaSe6GE7OIszEDMU5vkRuqOqZxBxJoQYa8l05LBTgwsoVWZ5flpXjaejPUmTAYy+IimtG0neh+
 lKosk4Fvvn7ZpOY4wT3zOVlRgLiIXywXh7L3sUqiTMX+ztPekQo1dMH1DtvGg2SsnhsJhTtbX9e
 B7nAv7DyTZaFxAqD/h7i1adrwxrSpdSuU5t9Yvqz027aiRFzuvlgolFAx7MWbArpJySLem2z
Subject: Re: : Re: [PATCH v4 2/4] blsuki: Add blscfg command to parse Boot
 Loader Specification snippets
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-06-05_01,2025-06-03_02,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0
 impostorscore=0 phishscore=0 priorityscore=1501 adultscore=0
 mlxlogscore=906 clxscore=1015 spamscore=0 lowpriorityscore=0 bulkscore=0
 mlxscore=0 suspectscore=0 classifier=spam authscore=0 authtc=n/a authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2505280000
 definitions=main-2506050052
Received-SPF: pass client-ip=148.163.158.5; envelope-from=avnish@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

T24gMjAyNS0wNi0wNCAwMToxNywgQWxlYyBCcm93biB3cm90ZToKPiBPbiBUaHUsIE1heSAyOSwg
MjAyNSBhdCA2OjU5IEFNLCBBdm5pc2ggQ2hvdWhhbiA8YXZuaXNoQGxpbnV4LmlibS5jb20+IAo+
IHdyb3RlOgo+PiBPbiAyMDI1LTA1LTIxIDE4OjIxLCBncnViLWRldmVsLXJlcXVlc3RAZ251Lm9y
ZyB3cm90ZToKWy4uLl0KPj4gPiArICAgICAgd2hpbGUgKCpzZXBhcmF0b3IgPT0gJyAnIHx8ICpz
ZXBhcmF0b3IgPT0gJ1x0Jyk7Cj4+IAo+PiBXaGF0J3MgdGhlIHVzZSBvZiB0aGlzIHdoaWxlIGNv
bmRpdGlvbj8gSXQgbWF5IHJlc3VsdCBpbiBhbiBpbmZpbml0ZQo+PiBsb29wLi4uCj4+IAo+IAo+
IFRoZSBwdXJwb3NlIG9mIHRoaXMgd2hpbGUgbG9vcCBpcyB0byByZW1vdmUgYW55IGFkZGl0aW9u
YWwgc3BhY2VzIG9yIAo+IHRhYnMKPiBzZXBhcmF0aW5nIHRoZSBrZXkgZnJvbSB0aGUgdmFsdWUu
IEkgZG9uJ3QgYmVsaWV2ZSB0aGlzIHdvdWxkIHJlc3VsdCBpbiAKPiBhbgo+IGluZmluaXRlIGxv
b3AgdW5sZXNzIHRoZSByZXN0IG9mIG1lbW9yeSB3YXMgYSBzcGFjZSBvciB0YWIuIEhvd2V2ZXIs
IGFuIAo+IGlzc3VlCj4gSSBkbyBzZWUgaXMgd2UgYXJlbid0IGNoZWNraW5nIGlmIHRoZXJlIGlz
IGEgdmFsdWUgYWZ0ZXIgcmVtb3ZpbmcgdGhlIAo+IGV4Y2Vzcwo+IHNwYWNlcyBhbmQgdGFicyBp
biB0aGUgbG9vcC4gSSdsbCBmaXggdGhpcy4KCkhpIEFsZWMsCgpJbiBteSBvcGluaW9uLCBpZiB3
ZSBoYXZlIGFueSBvZiB0aGUgZ2l2ZW4gY29uZGl0aW9uIGV2YWx1YXRlcyBhcyAKJ1RydWUnLCBp
dCB3aWxsIGJlIGFuIGluZmluaXRlIGxvb3AuIFdlIGFyZSd0IGluY3JpbWluYXRpbmcgdGhlIHBv
aW50ZXIgCmFuZCB3ZSB3aWxsIGJlIGluIGEgbG9vcCBmb3JldmVyIGlmICIqc2VwYXJhdG9yID09
ICcgJyBvciAqc2VwYXJhdG9yID09IAonXHQnIiBldmFsdWF0ZXMgJ1RydWUnLgoKSWYgSSB1bmRl
cnN0b29kIHRoZSBwdXJwb3NlIG9mIHRoaXMgbG9vcCBjb3JyZWN0bHksIEkgd291bGQgZG8gc29t
ZXRoaW5nIApsaWtlIHRoaXMgYmVsb3c6Cgp3aGlsZSAoKnNlcGFyYXRvciA9PSAnICcgfHwgKnNl
cGFyYXRvciA9PSAnXHQnKQogICB7CiAgICAgLi4uCiAgICAgc2VwYXJhdG9yKys7CiAgIH0KCgpU
aGFuayB5b3UhCgpSZWdhcmRzLApBdm5pc2ggQ2hvdWhhbgoKCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWIt
ZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnVi
LWRldmVsCg==
