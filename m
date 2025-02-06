Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6D6DFC02196
	for <grub-devel@archiver.kernel.org>; Thu,  6 Feb 2025 08:40:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tfxQt-0005Yz-SJ; Thu, 06 Feb 2025 03:40:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1tfxQf-0005S4-7L
 for grub-devel@gnu.org; Thu, 06 Feb 2025 03:40:14 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1tfxQa-0006ui-Pm
 for grub-devel@gnu.org; Thu, 06 Feb 2025 03:40:08 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5161OgS9001407;
 Thu, 6 Feb 2025 08:40:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=EMYCqO
 Dl+8gyWLOI2eNVaLN5x1ZFXolNt6dAlzQsUsw=; b=Py2rQIGCUUEmjU1ykbfAUH
 Wk2bw9nCUMX2dL41SLZPhVEQRPWPh0psMIAw0krfTKICXat+bgGvlKU3HKexLzDD
 NDFzm6OSmGSkAvCRxb5MtCucMOC+nuSZkDd0Lf9r30EXFOokbjcbnb3mYihjQ+EA
 7vwncHu2gqV0ActsNOD3pI0rY5YUpHRyUTCxicqx3hEJAuxrxuzcOSJBT3a28LVU
 Kav6wYvg1x8MSt2LZA5bmj5PR6URjqm/shGnlGN8A7lG2B5KgQp3sBz1b0Ts161W
 Fz+/KLtMfq5ahv6IT8UMIKy2VSiV3KWJdGfoBFISDLAK/KNwETRmhgxTVJgKgd+A
 ==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 44ma8yvn5j-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 06 Feb 2025 08:40:02 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 51652FDS005251;
 Thu, 6 Feb 2025 08:40:01 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 44j05k52k6-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 06 Feb 2025 08:40:01 +0000
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com
 [10.39.53.230])
 by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5168dvLT63045994
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 6 Feb 2025 08:39:57 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id B2EE95805C;
 Thu,  6 Feb 2025 08:39:57 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 2639B58054;
 Thu,  6 Feb 2025 08:39:57 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Thu,  6 Feb 2025 08:39:57 +0000 (GMT)
MIME-Version: 1.0
Date: Thu, 06 Feb 2025 14:09:56 +0530
From: Avnish Chouhan <avnish@linux.ibm.com>
To: The development of GNU GRUB <grub-devel@gnu.org>, mchang@suse.com
Cc: daniel.kiper@oracle.com, brking@linux.ibm.com, meghanaprakash@in.ibm.com, 
 mchauras@linux.ibm.com, mamatha4@linux.ibm.com
Subject: Re: [PATCH] powerpc: increase MIN RMA size for CAS negotiation
In-Reply-To: <36cocymvinoizwm4n46boy7xxz57nhieccoqtofofktudrzfcq@afnlblo26fkf>
References: <20250115121605.56049-1-avnish@linux.ibm.com>
 <36cocymvinoizwm4n46boy7xxz57nhieccoqtofofktudrzfcq@afnlblo26fkf>
Message-ID: <1644ebdbd3503b3c2c74f3fbfd06cfb4@linux.ibm.com>
X-Sender: avnish@linux.ibm.com
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: GgtLoSfi2_CCB8r6CtztZwpIQ9c8XedO
X-Proofpoint-GUID: GgtLoSfi2_CCB8r6CtztZwpIQ9c8XedO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-06_01,2025-02-05_03,2024-11-22_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0
 malwarescore=0 phishscore=0 mlxlogscore=999 spamscore=0 mlxscore=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2501170000 definitions=main-2502060069
Received-SPF: pass client-ip=148.163.156.1; envelope-from=avnish@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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

T24gMjAyNS0wMi0wNiAxMzowMCwgTWljaGFlbCBDaGFuZyB3cm90ZToKPiBPbiBXZWQsIEphbiAx
NSwgMjAyNSBhdCAwNTo0NjowNVBNICswNTMwLCBBdm5pc2ggQ2hvdWhhbiB3cm90ZToKPj4gQ2hh
bmdlIFJNQSBzaXplIGZyb20gNTEyIE1CIHRvIDc2OCBNQiB3aGljaCB3aWxsIHJlc3VsdAo+PiBp
biBtb3JlIG1lbW9yeSBhdCBib290IHRpbWUgZm9yIFBvd2VyUEMuIFdoZW4gUG93ZXJQQyBMUEFS
IHVzZS91c2VzIAo+PiB2VFBNLAo+PiBTZWN1cmUgQm9vdCBvciBGQUR1bXAsIHRoZSA1MTIgTUIg
Uk1BIG1lbW9yeSBpcyBub3Qgc3VmZmljaWVudCBmb3IKPj4gYm9vdGluZy4gV2l0aCB0aGlzIDUx
MiBNQiBSTUEsIEdSVUIyIHJ1biBvdXQgb2YgbWVtb3J5IGFuZCB1bmFibGUgdG8KPj4gbG9hZCB0
aGUgbmVjZXNzYXJ5LiBTb21ldGltZXMgZXZlbiB1c2FnZSBvZiBDRFJPTSB3aGljaCByZXF1aXJl
cyBtb3JlCj4+IG1lbW9yeSBmb3IgaW5zdGFsbGF0aW9uIGFsb25nIHdpdGggdGhlIG9wdGlvbnMg
bWVudGlvbmVkIGFib3ZlIAo+PiB0cm91Ymxlcwo+PiB0aGUgYm9vdCBtZW1vcnkgYW5kIHJlc3Vs
dCBpbiBib290IGZhaWx1cmVzLiBJbmNyZWFzaW5nIHRoZSBSTUEgc2l6ZQo+PiB3aWxsIHJlc29s
dmVzIG11bHRpcGxlIG91dCBvZiBtZW1vcnkgaXNzdWVzIG9ic2VydmVkIGluIFBvd2VyUEMuCj4g
Cj4gSG93IG9mdGVuIGRvZXMgdGhlIENBUyByZWJvb3QgdG8gY2xhaW0gYWRkaXRpb25hbCBSTUEg
bWVtb3J5PyBEb2VzIHRoaXMKPiBvY2N1ciBvbmx5IG9uY2UsIG9yIGR1cmluZyBldmVyeSBjb2xk
IGJvb3QvcmVib290Pwo+IAo+IEkgaG9wZSBpdCBoYXBwZW5zIG9ubHkgb25jZSwgYmVjYXVzZSBk
b2luZyBpdCByZXBlYXRlZGx5IGNvdWxkCj4gY29tcGxpY2F0ZSB0aGUgY29uZmlndXJhdGlvbiBv
ZiB0aGUgVFBNIFBDUiBwb2xpY3kuCj4gCj4gVGhhbmtzLAo+IE1pY2hhZWwKPiAKCkhpIE1pY2hh
ZWwsCgpUaGUgQ0FTIGNhbGwgdG8gY2xhaW0gYWRkaXRpb25hbCBSTUEgbWVtb3J5IHdpbGwgaGFw
cGVuIG9ubHkgb25jZS4KVGhhbmsgeW91IQoKUmVnYXJkcywKQXZuaXNoIENob3VoYW4KCj4+IAo+
PiBGYWlsdXJlIGRldGFpbHMgKEdSVUIyIGRlYnVncyk6Cj4+IAo+PiBrZXJuL2llZWUxMjc1L2lu
aXQuYzo1NTA6IG1tIHJlcXVlc3RlZCByZWdpb24gb2Ygc2l6ZSA4NTEzMDAwLCBmbGFncyAxCj4+
IGtlcm4vaWVlZTEyNzUvaW5pdC5jOjU2MzogQ2Fubm90IHNhdGlzZnkgYWxsb2NhdGlvbiBhbmQg
cmV0YWluIG1pbmltdW0gCj4+IHJ1bnRpbWUKPj4gc3BhY2UKPj4ga2Vybi9pZWVlMTI3NS9pbml0
LmM6NTUwOiBtbSByZXF1ZXN0ZWQgcmVnaW9uIG9mIHNpemUgODUxMzAwMCwgZmxhZ3MgMAo+PiBr
ZXJuL2llZWUxMjc1L2luaXQuYzo1NjM6IENhbm5vdCBzYXRpc2Z5IGFsbG9jYXRpb24gYW5kIHJl
dGFpbiBtaW5pbXVtIAo+PiBydW50aW1lCj4+IHNwYWNlCj4+IGtlcm4vZmlsZS5jOjIxNTogQ2xv
c2luZyBgL3BwYy9wcGM2NC9pbml0cmQuaW1nJyAuLi4KPj4ga2Vybi9kaXNrLmM6Mjk3OiBDbG9z
aW5nCj4+IGBpZWVlMTI3NS8vdmRldmljZS92LXNjc2kKPj4gQDMwMDAwMDY3L2Rpc2tAODMwMDAw
MDAwMDAwMDAwMCcuLi4KPj4ga2Vybi9kaXNrLmM6MzExOiBDbG9zaW5nCj4+IGBpZWVlMTI3NS8v
dmRldmljZS92LXNjc2kKPj4gQDMwMDAwMDY3L2Rpc2tAODMwMDAwMDAwMDAwMDAwMCcgc3VjY2Vl
ZGVkLgo+PiBrZXJuL2ZpbGUuYzoyMjU6IENsb3NpbmcgYC9wcGMvcHBjNjQvaW5pdHJkLmltZycg
ZmFpbGVkIHdpdGggMy4KPj4ga2Vybi9maWxlLmM6MTQ4OiBPcGVuaW5nIGAvcHBjL3BwYzY0L2lu
aXRyZC5pbWcnIHN1Y2NlZWRlZC4KPj4gZXJyb3I6IC4uLy4uL2dydWItY29yZS9rZXJuL21tLmM6
NTUyOm91dCBvZiBtZW1vcnkuCj4+IAo+PiBTaWduZWQtb2ZmLWJ5OiBBdm5pc2ggQ2hvdWhhbiA8
YXZuaXNoQGxpbnV4LmlibS5jb20+Cj4+IC0tLQo+PiAgZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUv
aW5pdC5jIHwgMzMgKysrKysrKysrKysrKysrKysrKysrKysrKysrKystLS0tCj4+ICAxIGZpbGUg
Y2hhbmdlZCwgMjkgaW5zZXJ0aW9ucygrKSwgNCBkZWxldGlvbnMoLSkKPj4gCj4+IGRpZmYgLS1n
aXQgYS9ncnViLWNvcmUva2Vybi9pZWVlMTI3NS9pbml0LmMgCj4+IGIvZ3J1Yi1jb3JlL2tlcm4v
aWVlZTEyNzUvaW5pdC5jCj4+IGluZGV4IGRmYmQwYjguLjUwMmViZjEgMTAwNjQ0Cj4+IC0tLSBh
L2dydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQuYwo+PiArKysgYi9ncnViLWNvcmUva2Vybi9p
ZWVlMTI3NS9pbml0LmMKPj4gQEAgLTg1Miw3ICs4NTIsNyBAQCBncnViX2llZWUxMjc1X2libV9j
YXMgKHZvaWQpCj4+ICAgICAgLnZlYzEgPSAweDgwLCAvKiBpZ25vcmUgKi8KPj4gICAgICAudmVj
Ml9zaXplID0gMSArIHNpemVvZiAoc3RydWN0IG9wdGlvbl92ZWN0b3IyKSAtIDIsCj4+ICAgICAg
LnZlYzIgPSB7Cj4+IC0gICAgICAwLCAwLCAtMSwgLTEsIC0xLCAtMSwgLTEsIDUxMiwgLTEsIDAs
IDQ4Cj4+ICsgICAgICAwLCAwLCAtMSwgLTEsIC0xLCAtMSwgLTEsIDc2OCwgLTEsIDAsIDQ4Cj4+
ICAgICAgfSwKPj4gICAgICAudmVjM19zaXplID0gMiAtIDEsCj4+ICAgICAgLnZlYzMgPSAweDAw
ZTAsIC8qIGFzayBmb3IgRlAgKyBWTVggKyBERlAgYnV0IGRvbid0IGhhbHQgaWYgCj4+IHVuc2F0
aXNmaWVkICovCj4+IEBAIC04ODksNiArODg5LDEwIEBAIGdydWJfY2xhaW1faGVhcCAodm9pZCkK
Pj4gIHsKPj4gICAgZ3J1Yl9lcnJfdCBlcnI7Cj4+ICAgIGdydWJfdWludDMyX3QgdG90YWwgPSBI
RUFQX01BWF9TSVpFOwo+PiArI2lmIGRlZmluZWQoX19wb3dlcnBjX18pCj4+ICsgIGdydWJfdWlu
dDMyX3QgaWJtX2NhX3N1cHBvcnRfcmVib290Owo+PiArICBncnViX3NzaXplX3QgYWN0dWFsOwo+
PiArI2VuZGlmCj4+IAo+PiAgICBlcnIgPSBncnViX2llZWUxMjc1X3RvdGFsX21lbSAoJnJtb190
b3ApOwo+PiAKPj4gQEAgLTkwMSwxMSArOTA1LDMyIEBAIGdydWJfY2xhaW1faGVhcCAodm9pZCkK
Pj4gICAgICBncnViX21tX2FkZF9yZWdpb25fZm4gPSBncnViX2llZWUxMjc1X21tX2FkZF9yZWdp
b247Cj4+IAo+PiAgI2lmIGRlZmluZWQoX19wb3dlcnBjX18pCj4+ICsgIC8qIENoZWNrIGlmIGl0
J3MgYSBDQVMgcmVib290IHdpdGggYmVsb3cgcHJvcGVydHkuIElmIHNvLCB3ZSB3aWxsIAo+PiBz
a2lwIENBUyBjYWxsICovCj4+ICsgIGlibV9jYV9zdXBwb3J0X3JlYm9vdCA9IDA7Cj4+ICsgIGlm
IChncnViX2llZWUxMjc1X2dldF9pbnRlZ2VyX3Byb3BlcnR5IChncnViX2llZWUxMjc1X2Nob3Nl
biwKPj4gKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIAo+PiAiaWJt
LGNsaWVudC1hcmNoaXRlY3R1cmUtc3VwcG9ydC1yZWJvb3QiLAo+PiArICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgJmlibV9jYV9zdXBwb3J0X3JlYm9vdCwKPj4gKyAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHNpemVvZiAKPj4gKGlibV9j
YV9zdXBwb3J0X3JlYm9vdCksCj4+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAmYWN0dWFsKSA+PSAwKQo+PiArICAgIGdydWJfZHByaW50ZiAoImllZWUxMjc1Iiwg
Cj4+ICJpYm0sY2xpZW50LWFyY2hpdGVjdHVyZS1zdXBwb3J0LXJlYm9vdDogJXVcbiIsCj4+ICsg
ICAgICAgICAgICAgICAgICBpYm1fY2Ffc3VwcG9ydF9yZWJvb3QpOwo+PiArCj4+ICAgIGlmIChn
cnViX2llZWUxMjc1X3Rlc3RfZmxhZyAKPj4gKEdSVUJfSUVFRTEyNzVfRkxBR19DQU5fVFJZX0NB
U19GT1JfTU9SRV9NRU1PUlkpKQo+PiAgICAgIHsKPj4gLSAgICAgIC8qIGlmIHdlIGhhdmUgYW4g
ZXJyb3IsIGRvbid0IGNhbGwgQ0FTLCBqdXN0IGhvcGUgZm9yIHRoZSBiZXN0IAo+PiAqLwo+PiAt
ICAgICAgaWYgKGVyciA9PSBHUlVCX0VSUl9OT05FICYmIHJtb190b3AgPCAoNTEyICogMTAyNCAq
IDEwMjQpKQo+PiAtCWdydWJfaWVlZTEyNzVfaWJtX2NhcyAoKTsKPj4gKyAgICAgIC8qCj4+ICsg
ICAgICAgKiBJZiB3ZSBoYXZlIGFuIGVycm9yIG9yIHRoZSByZWJvb3QgaXMgZGV0ZWN0ZWQgYXMg
Q0FTIHJlYm9vdCwKPj4gKyAgICAgICAqIGRvbid0IGNhbGwgQ0FTLCBqdXN0IGhvcGUgZm9yIHRo
ZSBiZXN0Lgo+PiArICAgICAgICogQWxvbmcgd2l0aCB0aGUgYWJvdmUsIGlmIHRoZSBybW9fdG9w
IGlzIDUxMiBNQiBvciBhYm92ZS4gV2UKPj4gKyAgICAgICAqIHdpbGwgc2tpcCB0aGUgQ0FTIGNh
bGwuIFRob3VnaCBpZiB3ZSBjYWxsIENBUywgdGhlIHJtb190b3AgCj4+IHdpbGwKPj4gKyAgICAg
ICAqIGJlIHNldCB0byA3NjggTUIgdmlhIENBUyBWZWN0b3IyLiBUaGlzIGNvbmRpdGlvbiBpcyBy
ZXF1aXJlZCAKPj4gdG8gYXZvaWQgdGhlCj4+ICsgICAgICAgKiBpc3N1ZSB3aGVyZSB0aGUgb2xk
ZXIgTGludXgga2VybmVscyBhcmUgc3RpbGwgdXNpbmcgcm1vX3RvcCAKPj4gYXMgNTEyIE1CLgo+
PiArICAgICAgICogQ2FsbGluZyBDQVMgd2hlbiBybW9fdG9wIGlzIGxlc3MgdGhlbiA3NjggTUIg
d2lsbCByZXN1bHQgaW4gCj4+IGEgaXNzdWUKPj4gKyAgICAgICAqIHdoZXJlIHdlIHdvbid0IGJl
IGFibGUgdG8gYm9vdCB0byBhIG5ld2VyIGtlcm5lbCBhbmQgCj4+IGNvbnRpbnVlIHRvCj4+ICsg
ICAgICAgKiBib290IHdpdGggb2xkZXIga2VybmVsIGhhdmluZyBybW9fdG9wIGFzIDUxMiBNQi4K
Pj4gKyAgICAgICAqLwo+PiArICAgICAgaWYgKCFpYm1fY2Ffc3VwcG9ydF9yZWJvb3QgJiYgZXJy
ID09IEdSVUJfRVJSX05PTkUKPj4gKyAgICAgICAgICAmJiBybW9fdG9wIDwgKDUxMiAqIDEwMjQg
KiAxMDI0KSkKPj4gKyAgICAgICAgZ3J1Yl9pZWVlMTI3NV9pYm1fY2FzICgpOwo+PiAgICAgIH0K
Pj4gICNlbmRpZgo+PiAKPj4gLS0KPj4gMi4zOS4zCj4+IAo+PiAKPj4gX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KPj4gR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKPj4gR3J1Yi1kZXZlbEBnbnUub3JnCj4+IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2dydWItZGV2ZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
