Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6DF44CCA476
	for <grub-devel@archiver.kernel.org>; Mon, 13 Oct 2025 10:17:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v8FcD-00035W-AS; Mon, 13 Oct 2025 06:17:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1v8FcA-00035L-Oe
 for grub-devel@gnu.org; Mon, 13 Oct 2025 06:17:14 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1v8Fc5-000487-Kp
 for grub-devel@gnu.org; Mon, 13 Oct 2025 06:17:14 -0400
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 59D6bZQp010267;
 Mon, 13 Oct 2025 10:17:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=V25d56
 72I3suRhR5baYK8OMrLrMSQ1kllOQ6wHli/Z8=; b=WMx8dgIBirs4THBJ+/yzNX
 6PiNeAA/w6P44gkCPWieQfhUyzn0ve294FKpRjb0N4Xtr8iwXDP2lOpwfFKqpGRt
 phLpdobK9jl2cfo1UMasMdqq22/2Xk4xbYQBYLWCvEWGpoERmrplM0Fb+YJFDHgi
 leLi5fMpdiwuljv2l3pMoRfOmzEz4E0b0BGI8lJKtuOMTMivwT0mgz3uO8/fWdsL
 /PX5ee1LMXoEbjDsneuRywGEHXQxCP32a15R8dtH3zhu3ZfTyZ2FpSaePP5de2MP
 Zp/5KJEbSf8Z83mQ7WsbUWJIuVEcn5wThr26XTYfoMa+cukWnAvjPAvs74QectgQ
 ==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 49qcnr0de9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 13 Oct 2025 10:17:05 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 59D6Tr0G016756;
 Mon, 13 Oct 2025 10:17:04 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 49r32jn72x-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 13 Oct 2025 10:17:04 +0000
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com
 [10.241.53.103])
 by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 59DAH3Yj39387398
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 13 Oct 2025 10:17:03 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 57AB45805A;
 Mon, 13 Oct 2025 10:17:03 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id F370A58052;
 Mon, 13 Oct 2025 10:17:02 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 13 Oct 2025 10:17:02 +0000 (GMT)
MIME-Version: 1.0
Date: Mon, 13 Oct 2025 15:47:02 +0530
From: Avnish Chouhan <avnish@linux.ibm.com>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, daniel.kiper@oracle.com, 
 brking@linux.ibm.com, meghanaprakash@in.ibm.com, mchang@suse.com,
 msuchanek@suse.com
Subject: Re: [PATCH v3] Mandatory install device check for PowerPC
In-Reply-To: <18e2fc1d3990570c673e74ce6ec6d73abc2e8699.camel@physik.fu-berlin.de>
References: <20251013093959.25163-1-avnish@linux.ibm.com>
 <18e2fc1d3990570c673e74ce6ec6d73abc2e8699.camel@physik.fu-berlin.de>
Message-ID: <67d63fcd90517a08b3d07b022c97335a@linux.ibm.com>
X-Sender: avnish@linux.ibm.com
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=M5ZA6iws c=1 sm=1 tr=0 ts=68ecd1a1 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=kj9zAlcOel0A:10 a=x6icFKpwvdMA:10 a=lvAghwgI41j0fw8_uFwA:9
 a=CjuIK1q_8ugA:10 a=cPQSjfK2_nFv0Q5t_7PE:22
X-Proofpoint-GUID: MhEWjvbbcDz2VVQOAL9rdv3tvMA7TAJs
X-Proofpoint-ORIG-GUID: MhEWjvbbcDz2VVQOAL9rdv3tvMA7TAJs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMDEwMDE0MCBTYWx0ZWRfXzs3HJDqldduv
 Svp1B2lsDaeX3RFjbct8kpQPd5BMQwjMdYomw+luZWESYYsjRn2qrmLg+iLQXKc5J+oS+2a8vkC
 Cz5VpsaN119cUCypVpb2LTrGuUsqeCMoMiH9boOcfvbxOjBBgk/osqgC6iPAeTo174BooTnWhCO
 uZnuBzIcMxvP339CzoQ+C3TFhfQt5NrX9LcoxfYWou5+RPYDdi0atZAMJyeSqyvMwxi6CIJc+/A
 qIzMUL8HYnt/LlurnRR+LMO8G8m1bz8AaWryar0hzN7FMncpgTP1Z3Qs91b5lQc/KrDSQJr24oA
 3aCFLAn/AEiboLk1whCqFhCYFzN/2Mr+2Gwgrybo55hUNm7kkKc73e2iMsJWQU8vNrZYpweQ2ae
 oEGEAkgY8ufm62qkxSRLnid4oAbd9g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-13_03,2025-10-06_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 spamscore=0 clxscore=1011 impostorscore=0
 phishscore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2510020000
 definitions=main-2510100140
Received-SPF: pass client-ip=148.163.158.5; envelope-from=avnish@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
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

T24gMjAyNS0xMC0xMyAxNToyNiwgSm9obiBQYXVsIEFkcmlhbiBHbGF1Yml0eiB3cm90ZToKPiBI
ZWxsbyBBdm5pc2gsCj4gCj4gT24gTW9uLCAyMDI1LTEwLTEzIGF0IDE1OjA5ICswNTMwLCBBdm5p
c2ggQ2hvdWhhbiB3cm90ZToKPj4gZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi1pbnN0YWxsLmMgYi91
dGlsL2dydWItaW5zdGFsbC5jCj4+IGluZGV4IDA2MDI0NjUuLmY3Mzg5YjMgMTAwNjQ0Cj4+IC0t
LSBhL3V0aWwvZ3J1Yi1pbnN0YWxsLmMKPj4gKysrIGIvdXRpbC9ncnViLWluc3RhbGwuYwo+PiBA
QCAtMTI4OSw2ICsxMjg5LDE5IEBAIG1haW4gKGludCBhcmdjLCBjaGFyICphcmd2W10pCj4+ICAJ
ICAgICAgaXNfcHJlcCA9IDA7Cj4+ICAJICAgIH0KPj4gIAl9Cj4+ICsjaWYgZGVmaW5lZChfX3Bv
d2VycGNfXykKPj4gKyAgICAgZWxzZQo+PiArICAgICAgIHsKPj4gKyAgICAgICAgIC8qCj4+ICsJ
ICAgKiBBcyB0aGUgbWFjaGluZSBoYXMgYmVlbiBkZXRlY3RlZCBhcyBQb3dlclBDIGFuZCBub3Qg
dGhlIAo+PiBQb3dlck1hYy4gV2UgbmVlZCB0byBjaGVjawo+IAo+IEkgaGF2ZSBub3QgbG9va2Vk
IGF0IHRoZSBwYXRjaCBjb250ZXh0IGhlcmUsIHNvIEknbSBqdXN0IGFza2luZzogV2hlcmUKPiBh
cmUgeW91IGNoZWNraW5nIHRoYXQgdGhlCj4gdGFyZ2V0IG1hY2hpbmUgaXMgbm90IGEgUG93ZXJN
YWMgd2hlcmUgaW5zdGFsbGF0aW9uIGlzbid0IHBlcmZvcm1lZCBvbgo+IGEgZGV2aWNlIGJ1dCBp
bnRvIGEgZGlyZWN0b3J5Pwo+IAo+IFNob3VsZCB0aGVyZSBiZSBhIGNoZWNrIHdoZXRoZXIgLS1t
YWNwcGMtZGlyZWN0b3J5IGlzIHNldD8KCkhpIEFkcmlhbiwKClRoZSBjb2RlIGJsb2NrIGp1c3Qg
YWJvdmUgdGhpcyAiaWYgKG1hY3BwY2RpcikuLi4uLi4iIGNoZWNrcyB3aGV0aGVyIHRoZSAKbWFj
aGluZSBpcyBhICJQb3dlck1hYyIgb3Igbm90IGEgIlBvd2VyTWFjIi4gV2UgaGF2ZSBqdXN0IGFk
ZGVkIHRoZSBlbHNlIApwYXJ0IG9mICJpZiAobWFjcHBjZGlyKSIgIQoKVGhhbmsgeW91IQoKUmVn
YXJkcywKQXZuaXNoIENob3VoYW4KCj4gCj4gQWxzbywgbWlub3Igbml0cGljazogSXQgc2hvdWxk
IGJlIGp1c3QgIkFzIHRoZSBtYWNoaW5lIGhhcyBiZWVuCj4gZGV0ZWN0ZWQgYXMgUG93ZXJQQyBh
bmQgbm90IGEgUG93ZXJNYWMiLgo+IAo+PiArCSAgICogd2hldGhlciB0aGUgaW5zdGFsbF9kZXZp
Y2UgaGFzIGJlZW4gbWVudGlvbmVkIHdoaWxlIGluc3RhbGxpbmcuIAo+PiBJZiBubyBkZXZpY2Ug
aGFzIGJlZW4KPj4gKwkgICAqIG1lbnRpb25lZCwgd2UgbmVlZCB0byBleGl0IGFuZCBtYXJrIGl0
IGFzIGFuIGVycm9yIGFzIHRoZSAKPj4gaW5zdGFsbF9kZXZpY2UgaXMgcmVxdWlyZWQgZm9yCj4+
ICsJICAgKiBQb3dlclBDIGluc3RhbGxhdGlvbi4gQW4gaW5zdGFsbGF0aW9uIHdpdGggbm8gZGV2
aWNlIG1lbnRpb25lZCAKPj4gbWF5IGxlYWQgdG8gY29ycnVwdGlvbnMuCj4+ICsJICAgKi8KPj4g
KyAgICAgICAgICBpZiAoIWluc3RhbGxfZGV2aWNlKQo+PiArICAgICAgICAgICAgZ3J1Yl91dGls
X2Vycm9yICgiJXMiLCBfKCJpbnN0YWxsIGRldmljZSBpc24ndCBzcGVjaWZpZWQgCj4+IHJlcXVp
cmVkIGZvciBQb3dlclBDIikpOwo+PiArICAgICAgIH0KPj4gKyNlbmRpZiAvKiBfX3Bvd2VycGNf
XyAqLwo+PiAgICAgIH0KPj4gCj4+ICAgIHNpemVfdCBuZGV2ID0gMDsKPiAKPiBBZHJpYW4KCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
