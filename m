Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C0391D358EE
	for <grub-devel@archiver.kernel.org>; Thu, 29 Jan 2026 09:49:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vlOef-0001GW-4C; Thu, 29 Jan 2026 04:49:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vlOdh-0000yj-8J
 for grub-devel@gnu.org; Thu, 29 Jan 2026 04:48:42 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vlOdf-0005Ht-0D
 for grub-devel@gnu.org; Thu, 29 Jan 2026 04:48:36 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 60SLbEDg011247;
 Thu, 29 Jan 2026 09:48:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=VwUIKL
 L78m0lu6ZxRyastpdDL1+6wTIhQdyJzWkHRKM=; b=WYuSQ7QgS4ZynkkGAR6J51
 c2hNNwQTe/VY5FIIDbKx/dm7SRRZubNDqvRj3V/Iz9GRnK2EGc6XieYX78NLV1Lj
 TJ8NNWH/lp7gHpxD/euuFUPoKR4JpMfX2SD9k5azqfccE263XvTat8sC1QrVVC8g
 tal7jeSDz3obYtha9F98onUpT0kenQ90BCiPmrR+AzeO2NtPzc57670vMCZOidad
 Km/t5gJNn/nsM9qqBxSPJmf5A5tyI1I75sMs9U6VQJV3hGP53q7oAAN7Sdub7CWC
 TXZGPvckMYBADY7mRZXxj2TDE8OuzfSYPJNOplBE7MVBFhSIGVMXDy8qtQ2Lx9ZQ
 ==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4bvmgg5eb0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 29 Jan 2026 09:48:28 +0000 (GMT)
Received: from m0353725.ppops.net (m0353725.ppops.net [127.0.0.1])
 by pps.reinject (8.18.1.12/8.18.0.8) with ESMTP id 60T9mSRI006543;
 Thu, 29 Jan 2026 09:48:28 GMT
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4bvmgg5eaw-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 29 Jan 2026 09:48:28 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 60T8Sfs6018394;
 Thu, 29 Jan 2026 09:48:27 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4bwb420xfg-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 29 Jan 2026 09:48:27 +0000
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com
 [10.241.53.104])
 by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 60T9mR3b14221984
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 29 Jan 2026 09:48:27 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id ED67058052;
 Thu, 29 Jan 2026 09:48:26 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 8C2085805D;
 Thu, 29 Jan 2026 09:48:26 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Thu, 29 Jan 2026 09:48:26 +0000 (GMT)
MIME-Version: 1.0
Date: Thu, 29 Jan 2026 15:18:26 +0530
From: Avnish Chouhan <avnish@linux.ibm.com>
To: =?UTF-8?Q?Michal_Such=C3=A1nek?= <msuchanek@suse.de>
Cc: grub-devel@gnu.org, daniel.kiper@oracle.com, phcoder@gmail.com,
 mchang@suse.com, glaubitz@physik.fu-berlin.de
Subject: Re: [PATCH v4] Mandatory install device check for PowerPC
In-Reply-To: <aXjkGc_78r1sCm3v@kitsune.suse.cz>
References: <20260127134814.2312-1-avnish@linux.ibm.com>
 <aXjkGc_78r1sCm3v@kitsune.suse.cz>
Message-ID: <8fc5febd6aec2a999869dc68d6f9d308@linux.ibm.com>
X-Sender: avnish@linux.ibm.com
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=Z4vh3XRA c=1 sm=1 tr=0 ts=697b2cec cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=vUbySO9Y5rIA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=VnNF1IyMAAAA:8 a=M3bZ6RCxmrJ-HmED_K8A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: iNRjJzff_8uNzevBTEevyCuqg5Mdx335
X-Proofpoint-ORIG-GUID: Lj37fHveOnOyfGZvOzk5y3R4RiqdPpUB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYwMTI5MDA2MyBTYWx0ZWRfX58lTkKe47M4H
 P40urc7ihIR9R/+J7eKA1mTHaNsNJVLVrIrz4ruPrIDRgyRkjF6vda+mtUv4Tl6SMBDqYAY5Zao
 T9hdmyzTIqHZNMnVLHF1BK7rdq+OdD2OycI2rTE0Omo0/aVoJ2gwJWUpRLPKeLyd9mCbwIUz2dp
 Xlchy824s3gbShD8PzN94bdoE7Lk4rOoaK/VFgTYumXBAbmehbeDMeVT1qWLZhU68OmTHLKPFi0
 4JB1YtaDhFg4j0WpiJLNw9fr/Gs6xSio45tMGgLTsQFElJgpkTMwPYDcZN1y5lGrPIGk3TUZizq
 WZ6VogzgQTcSWNQuSmyEhJpvhN61a32vB3GSMLzZpJbchhon4vfj6A+QXx3C18twBMqzH7E1VaZ
 FqPHZPeHcDya21BfQyQQ72dZSpwkDMVOZBj4G5OYTrj143HnJW41wlIrYPL9nFEXMNO9B0PQPEo
 nNKvak6XEZinEobgsaw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.51,FMLib:17.12.100.49
 definitions=2026-01-29_01,2026-01-28_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0
 adultscore=0 clxscore=1011 lowpriorityscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2601150000 definitions=main-2601290063
Received-SPF: pass client-ip=148.163.158.5; envelope-from=avnish@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

T24gMjAyNi0wMS0yNyAyMTo0MywgTWljaGFsIFN1Y2jDoW5layB3cm90ZToKPiBIZWxsbywKPiAK
PiBob3cgaXMgdGhpcyBkaWZmZXJlbnQgZnJvbSB0aGUgcHJldmlvdXMgcmV2aXNpb24/CgpIaSBN
aWNoYWwsClRoYW5rIHlvdSBzbyBtdWNoIGZvciB5b3Ugdmlld3Mgb24gdGhlIHBhdGNoIDopCgpU
aGVyZSdzIGEgc21hbGwgY2hhbmdlIGluIHRoZSBjb21tZW50IGFzIGFkZHJlc3NlZCBieSBKb2hu
LgoKPiAKPiBPbiBUdWUsIEphbiAyNywgMjAyNiBhdCAwNzoxODoxNFBNICswNTMwLCBBdm5pc2gg
Q2hvdWhhbiB3cm90ZToKPj4gVGhpcyBwYXRjaCBhZGRzIGEgY2hlY2sgb24gaW5zdGFsbF9kZXZp
Y2Ugd2hpbGUgaW5zdGFsbGluZyBncnViIGZvciAKPj4gUG93ZXJQQy4KPj4gSWYgaW5zdGFsbF9k
ZXZpY2UgaXMgbm90IG1lbnRpb25lZCBpbiBncnViMi1pbnN0YWxsIGFuZCBtYWNoaW5lIGlzIAo+
PiBkZXRlY3RlZAo+PiBhcyBQb3dlclBDLCB0aGUgZXJyb3Igd2lsbCBiZSB0aHJvd24gYW5kIGl0
IHdpbGwgdGVybWluYXRlcyB0aGUgCj4+IGdydWIyLWluc3RhbGwKPj4gb3BlcmF0aW9uLiBSdW5u
aW5nIGdydWIyLWluc3RhbGwgb24gUG93ZXJQQyB3aXRob3V0IHRoZSBpbnN0YWxsX2RldmljZSAK
Pj4gbWF5Cj4+IHJlc3VsdCBpbiBib290bGlzdCBjb3JydXB0aW9uLiBXaGVuIG5vIGluc3RhbGwg
ZGV2aWNlIGlzIHNwZWNpZmllZCwgaXQgCj4+IGF0dGVtcHRzCj4+IHRvIGxvYWQgaW1hZ2VzIGZy
b20gdGhlIGZpbGVzeXN0ZW0sIHdoaWNoIGxlYWRzIHRvIG52cmFtIGJvb3RsaXN0IAo+PiBjb3Jy
dXB0aW9uLgo+PiBUaGUgaWRlYSBpcyB0byBmYWlsIHRoZSBvcGVyYXRpb24gYW5kIGF2b2lkIGNy
ZWF0aW5nIHRoZSBpbnZhbGlkIGJvb3QgCj4+IGVudHJ5Lgo+PiAKPj4gU2lnbmVkLW9mZi1ieTog
QXZuaXNoIENob3VoYW4gPGF2bmlzaEBsaW51eC5pYm0uY29tPgo+PiAtLS0KPj4gIHV0aWwvZ3J1
Yi1pbnN0YWxsLmMgfCAxMyArKysrKysrKysrKysrCj4+ICAxIGZpbGUgY2hhbmdlZCwgMTMgaW5z
ZXJ0aW9ucygrKQo+PiAKPj4gZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi1pbnN0YWxsLmMgYi91dGls
L2dydWItaW5zdGFsbC5jCj4+IGluZGV4IDA2MDI0NjUuLmY3Mzg5YjMgMTAwNjQ0Cj4+IC0tLSBh
L3V0aWwvZ3J1Yi1pbnN0YWxsLmMKPj4gKysrIGIvdXRpbC9ncnViLWluc3RhbGwuYwo+PiBAQCAt
MTI4OSw2ICsxMjg5LDE5IEBAIG1haW4gKGludCBhcmdjLCBjaGFyICphcmd2W10pCj4+ICAJICAg
ICAgaXNfcHJlcCA9IDA7Cj4+ICAJICAgIH0KPj4gIAl9Cj4+ICsjaWYgZGVmaW5lZChfX3Bvd2Vy
cGNfXykKPiAKPiBJcyB0aGlzIGlmZGVmIG5lZWRlZD8KPiAKPiBUaGlzIHdob2xlIGJsb2NrIGlz
IGFscmVhZHkgaW4KPiBpZiAocGxhdGZvcm0gPT0gR1JVQl9JTlNUQUxMX1BMQVRGT1JNX1BPV0VS
UENfSUVFRTEyNzUpCj4gYW5kIHRoZSBzYW1lIGlmZGVmIHNlbGVjdHMgaXQgYXMgdGhlIGRlZmF1
bHQgcGxhdGZvcm0uCj4gCj4gUHJlc3VtYWJseSBncnViLWluc3RhbGwgc2hvdWxkIGJlIGFibGUg
dG8gaW5zdGFsbCBmb3Igb3RoZXIgcGxhdGZvcm1zLAo+IGFuZCBhcyBhcmVzdWx0IHN1Y2ggaWZk
ZWZzIGFyZSBub3Qgd2VsY29tZS4KClN1cmUuIEknbGwgZHJvcCB0aGlzIGluIG5leHQgdmVyc2lv
biEKCj4gCj4+ICsgICAgIGVsc2UKPj4gKyAgICAgICB7Cj4+ICsgICAgICAgICAvKgo+PiArCSAg
ICogQXMgdGhlIG1hY2hpbmUgaGFzIGJlZW4gZGV0ZWN0ZWQgYXMgUG93ZXJQQyBhbmQgbm90IGEg
UG93ZXJNYWMuIAo+PiBXZSBuZWVkIHRvIGNoZWNrCj4+ICsJICAgKiB3aGV0aGVyIHRoZSBpbnN0
YWxsX2RldmljZSBoYXMgYmVlbiBtZW50aW9uZWQgd2hpbGUgaW5zdGFsbGluZy4gCj4+IElmIG5v
IGRldmljZSBoYXMgYmVlbgo+PiArCSAgICogbWVudGlvbmVkLCB3ZSBuZWVkIHRvIGV4aXQgYW5k
IG1hcmsgaXQgYXMgYW4gZXJyb3IgYXMgdGhlIAo+PiBpbnN0YWxsX2RldmljZSBpcyByZXF1aXJl
ZCBmb3IKPj4gKwkgICAqIFBvd2VyUEMgaW5zdGFsbGF0aW9uLiBBbiBpbnN0YWxsYXRpb24gd2l0
aCBubyBkZXZpY2UgbWVudGlvbmVkIAo+PiBtYXkgbGVhZCB0byBjb3JydXB0aW9ucy4KPiBDb3Jy
dXB0aW9ucyBvZiB3aGF0PwoKIm52cmFtIGJvb3RsaXN0IGNvcnJ1cHRpb24iLiBJJ2xsIGFkZCB0
aGlzIHRvbyEKCgpSZWdhcmRzLApBdm5pc2ggQ2hvdWhhbgoKPj4gKwkgICAqLwo+PiArICAgICAg
ICAgIGlmICghaW5zdGFsbF9kZXZpY2UpCj4+ICsgICAgICAgICAgICBncnViX3V0aWxfZXJyb3Ig
KCIlcyIsIF8oImluc3RhbGwgZGV2aWNlIGlzbid0IHNwZWNpZmllZCwgCj4+IHJlcXVpcmVkIGZv
ciBQb3dlclBDIikpOwo+PiArICAgICAgIH0KPj4gKyNlbmRpZiAvKiBfX3Bvd2VycGNfXyAqLwo+
PiAgICAgIH0KPj4gCj4+ICAgIHNpemVfdCBuZGV2ID0gMDsKPj4gLS0KPj4gMi41MC4xIChBcHBs
ZSBHaXQtMTU1KQo+IAo+IFRoYW5rcwo+IAo+IE1pY2hhbAoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1k
ZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwK
