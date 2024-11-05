Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5E762D1266B
	for <grub-devel@archiver.kernel.org>; Tue,  5 Nov 2024 08:59:30 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t8FOw-0007yX-GM; Tue, 05 Nov 2024 03:59:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@imap.linux.ibm.com>)
 id 1t8FOv-0007yN-2o
 for grub-devel@gnu.org; Tue, 05 Nov 2024 03:59:01 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@imap.linux.ibm.com>)
 id 1t8FOt-0001VW-4C
 for grub-devel@gnu.org; Tue, 05 Nov 2024 03:59:00 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 4A58e0a9020441
 for <grub-devel@gnu.org>; Tue, 5 Nov 2024 08:42:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=XPtZg3
 HVhfE7PxzfS8Sat4+HqVse6sEqSA4TQLL6hrk=; b=jbvQwZzDQpxyyF3xtYHLZr
 jOTRZVSaUpHvMVj2G0DcByX4dQeYyP5GygZOnLAHbT7mzc5rMWSX56liH39VGD1C
 RkvoWFCu74mrKxxP4a8qU4/R+t7VAW9K5kXCKkP4gaSl5MVnE2p95gl+Zy2h9TSD
 7R6Cc3QCLRsZ+vf5CsrbL+Praltz16zyRtVt+HDgJDEPDBYt7QPFG+OLL1n+yIym
 B+6pI7HVPUXz7pKSECEcabanKqZxVaLFabmvO/G79bA4lSQyKntZbrlfL8zgz8w3
 ITTfqH1f2XqqS+HHgw3K3U5Hg8A2MGHO25whV2sBuTJOIjsSuKYTfVS3fZp3hvig
 ==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 42qg24r0bh-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Tue, 05 Nov 2024 08:42:15 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 4A586qNv012273
 for <grub-devel@gnu.org>; Tue, 5 Nov 2024 08:42:14 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 42p140uqe6-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Tue, 05 Nov 2024 08:42:14 +0000
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com
 [10.39.53.233])
 by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 4A58gD4M23266006
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 5 Nov 2024 08:42:13 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 4212D58054;
 Tue,  5 Nov 2024 08:42:13 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 97C785804E;
 Tue,  5 Nov 2024 08:42:12 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Tue,  5 Nov 2024 08:42:12 +0000 (GMT)
MIME-Version: 1.0
Date: Tue, 05 Nov 2024 14:12:12 +0530
From: avnish <avnish@imap.linux.ibm.com>
To: Mukesh Kumar Chaurasiya <mchauras@linux.ibm.com>
Cc: grub-devel@gnu.org, meghanaprakash@in.ibm.com, avnish@linux.vnet.ibm.com, 
 brking@linux.vnet.ibm.com, mamatha4@linux.vnet.ibm.com,
 mchauras@linux.vnet.ibm.com, Diego Domingos <diegodo@linux.vnet.ibm.com>
Subject: Re: [PATCH V6] ieee1275/ofdisk: retry on open and read failure
In-Reply-To: <20240626104911.1119878-2-mchauras@linux.ibm.com>
References: <20240626104911.1119878-2-mchauras@linux.ibm.com>
Message-ID: <3885e8a8fe79e8492908a8a292663fc7@imap.linux.ibm.com>
X-Sender: avnish@imap.linux.ibm.com
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: ASR7_I19kpyL6H6Smd7gKeKYAI2I4Zzl
X-Proofpoint-GUID: ASR7_I19kpyL6H6Smd7gKeKYAI2I4Zzl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-15_01,2024-10-11_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0
 lowpriorityscore=0 clxscore=1034 impostorscore=0 malwarescore=0
 bulkscore=0 phishscore=0 mlxlogscore=999 suspectscore=0 mlxscore=0
 spamscore=0 priorityscore=1501 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.19.0-2409260000 definitions=main-2411050063
Received-SPF: none client-ip=148.163.158.5;
 envelope-from=avnish@imap.linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_ADSP_NXDOMAIN=0.9,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, NO_DNS_FOR_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_NONE=0.001 autolearn=no autolearn_force=no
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

T24gMjAyNC0wNi0yNiAxNjoxOSwgTXVrZXNoIEt1bWFyIENoYXVyYXNpeWEgd3JvdGU6Cj4gU29t
ZXRpbWVzLCB3aGVuIGJvb3RpbmcgZnJvbSBhIHZlcnkgYnVzeSBTQU4sIHRoZSBhY2Nlc3MgdG8g
dGhlCj4gZGlzayBjYW4gZmFpbCBhbmQgdGhlbiBHUlVCIHdpbGwgZXZlbnR1YWxseSBkcm9wIHRv
IEdSVUIgcHJvbXB0Lgo+IFRoaXMgc2NlbmFyaW8gaXMgbW9yZSBmcmVxdWVudCB3aGVuIGRlcGxv
eWluZyBtYW55IG1hY2hpbmVzIGF0Cj4gdGhlIHNhbWUgdGltZSB1c2luZyB0aGUgc2FtZSBTQU4u
Cj4gVGhpcyBwYXRjaCBhaW1zIHRvIGZvcmNlIHRoZSBvZmRpc2sgbW9kdWxlIHRvIHJldHJ5IHRo
ZSBvcGVuIG9yCj4gcmVhZCBmdW5jdGlvbiBmb3IgbmV0d29yayBkaXNrcyBhZnRlciBpdCBmYWls
cy4gV2UgdXNlCj4gREVGQVVMVF9SRVRSWV9USU1FT1VULCB3aGljaCBpcyAxNSBzZWNvbmRzIHRv
IHNwZWNpZnkgdGhlIHRpbWUgaXQnbGwKPiByZXRyeSB0byBhY2Nlc3MgdGhlIGRpc2sgYmVmb3Jl
IGl0IGRlZmluaXRlbHkgZmFpbHMuIFRoZSB0aW1lb3V0IGNhbiBiZQo+IGNoYW5nZWQgYnkgc2V0
dGluZyB0aGUgZW52aXJvbm1lbnQgdmFyaWFibGUgb2ZkaXNrX3JldHJ5X3RpbWVvdXQuCj4gSWYg
dGhlIGVudmlyb25tZW50IHZhcmlhYmxlIGZhaWxzIHRvIHJlYWQsIEdSVUIgd2lsbCBjb25zaWRl
ciB0aGUKPiBkZWZhdWx0IHZhbHVlIG9mIDE1IHNlY29uZHMuCj4gCj4gU2lnbmVkLW9mZi1ieTog
RGllZ28gRG9taW5nb3MgPGRpZWdvZG9AbGludXgudm5ldC5pYm0uY29tPgo+IFNpZ25lZC1vZmYt
Ynk6IE11a2VzaCBLdW1hciBDaGF1cmFzaXlhIDxtY2hhdXJhc0BsaW51eC5pYm0uY29tPgo+IC0t
LQo+ICBkb2NzL2dydWIudGV4aSAgICAgICAgICAgICAgICAgICB8ICA4ICsrKysKPiAgZ3J1Yi1j
b3JlL2Rpc2svaWVlZTEyNzUvb2ZkaXNrLmMgfCA4MiArKysrKysrKysrKysrKysrKysrKysrKysr
KysrKystLQo+ICAyIGZpbGVzIGNoYW5nZWQsIDg3IGluc2VydGlvbnMoKyksIDMgZGVsZXRpb25z
KC0pCj4gCj4gZGlmZiAtLWdpdCBhL2RvY3MvZ3J1Yi50ZXhpIGIvZG9jcy9ncnViLnRleGkKPiBp
bmRleCBmM2JkYzI1NjQuLjk1MTQyNzFmYyAxMDA2NDQKPiAtLS0gYS9kb2NzL2dydWIudGV4aQo+
ICsrKyBiL2RvY3MvZ3J1Yi50ZXhpCj4gQEAgLTMzMDgsNiArMzMwOCw3IEBAIFRoZXNlIHZhcmlh
YmxlcyBoYXZlIHNwZWNpYWwgbWVhbmluZyB0byBHUlVCLgo+ICAqIG5ldF9kZWZhdWx0X2lwOjoK
PiAgKiBuZXRfZGVmYXVsdF9tYWM6Ogo+ICAqIG5ldF9kZWZhdWx0X3NlcnZlcjo6Cj4gKyogb2Zk
aXNrX3JldHJ5X3RpbWVvdXQ6Ogo+ICAqIHBhZ2VyOjoKPiAgKiBwcmVmaXg6Ogo+ICAqIHB4ZV9i
bGtzaXplOjoKPiBAQCAtMzczOCw2ICszNzM5LDEzIEBAIFRoZSBkZWZhdWx0IGlzIHRoZSB2YWx1
ZSBvZiBAc2FtcHtjb2xvcl9ub3JtYWx9Cj4gKEBweHJlZntjb2xvcl9ub3JtYWx9KS4KPiAgQHhy
ZWZ7TmV0d29ya30uCj4gCj4gCj4gK0Bub2RlIG9mZGlza19yZXRyeV90aW1lb3V0Cj4gK0BzdWJz
ZWN0aW9uIG9mZGlza19yZXRyeV90aW1lb3V0Cj4gKwo+ICtUaGUgdGltZSBpbiBzZWNvbmRzIHRp
bGwgd2hpY2ggdGhlIEdSVUIgd2lsbCByZXRyeSB0byBvcGVuIG9yIHJlYWQgYSAKPiBkaXNrIGlu
Cj4gK2Nhc2Ugb2YgZmFpbHVyZSB0byBkbyBzby4gVGhpcyB2YWx1ZSBkZWZhdWx0cyB0byAxNSBz
ZWNvbmRzLgo+ICsKPiArCj4gIEBub2RlIHBhZ2VyCj4gIEBzdWJzZWN0aW9uIHBhZ2VyCj4gCj4g
ZGlmZiAtLWdpdCBhL2dydWItY29yZS9kaXNrL2llZWUxMjc1L29mZGlzay5jIAo+IGIvZ3J1Yi1j
b3JlL2Rpc2svaWVlZTEyNzUvb2ZkaXNrLmMKPiBpbmRleCBjNmNiYTBjOGEuLjY3NWUwMzljNSAx
MDA2NDQKPiAtLS0gYS9ncnViLWNvcmUvZGlzay9pZWVlMTI3NS9vZmRpc2suYwo+ICsrKyBiL2dy
dWItY29yZS9kaXNrL2llZWUxMjc1L29mZGlzay5jCj4gQEAgLTI0LDYgKzI0LDkgQEAKPiAgI2lu
Y2x1ZGUgPGdydWIvaWVlZTEyNzUvb2ZkaXNrLmg+Cj4gICNpbmNsdWRlIDxncnViL2kxOG4uaD4K
PiAgI2luY2x1ZGUgPGdydWIvdGltZS5oPgo+ICsjaW5jbHVkZSA8Z3J1Yi9lbnYuaD4KPiArCj4g
KyNkZWZpbmUgUkVUUllfREVGQVVMVF9USU1FT1VUIDE1Cj4gCj4gIHN0YXRpYyBjaGFyICpsYXN0
X2RldnBhdGg7Cj4gIHN0YXRpYyBncnViX2llZWUxMjc1X2loYW5kbGVfdCBsYXN0X2loYW5kbGU7
Cj4gQEAgLTQ1Miw3ICs0NTUsNyBAQCBjb21wdXRlX2Rldl9wYXRoIChjb25zdCBjaGFyICpuYW1l
KQo+ICB9Cj4gCj4gIHN0YXRpYyBncnViX2Vycl90Cj4gLWdydWJfb2ZkaXNrX29wZW4gKGNvbnN0
IGNoYXIgKm5hbWUsIGdydWJfZGlza190IGRpc2spCj4gK2dydWJfb2ZkaXNrX29wZW5fcmVhbCAo
Y29uc3QgY2hhciAqbmFtZSwgZ3J1Yl9kaXNrX3QgZGlzaykKPiAgewo+ICAgIGdydWJfaWVlZTEy
NzVfcGhhbmRsZV90IGRldjsKPiAgICBjaGFyICpkZXZwYXRoOwo+IEBAIC01MjUsNiArNTI4LDU0
IEBAIGdydWJfb2ZkaXNrX29wZW4gKGNvbnN0IGNoYXIgKm5hbWUsIGdydWJfZGlza190IAo+IGRp
c2spCj4gICAgcmV0dXJuIDA7Cj4gIH0KPiAKPiArc3RhdGljIGdydWJfdWludDY0X3QKPiArZ3J1
Yl9vZmRpc2tfZGlza190aW1lb3V0IChncnViX2Rpc2tfdCBkaXNrKQo+ICt7Cj4gKyAgZ3J1Yl91
aW50NjRfdCByZXRyeSA9IFJFVFJZX0RFRkFVTFRfVElNRU9VVDsKPiArICBjb25zdCBjaGFyICp0
aW1lb3V0ID0gZ3J1Yl9lbnZfZ2V0ICgib2ZkaXNrX3JldHJ5X3RpbWVvdXQiKTsKPiArICBjb25z
dCBjaGFyICp0aW1lb3V0X2VuZDsKPiArCj4gKyAgaWYgKGdydWJfc3Ryc3RyIChkaXNrLT5uYW1l
LCAiZmlicmUtY2hhbm5lbCIpICE9IE5VTEwgfHwKPiArICAgICAgZ3J1Yl9zdHJzdHIgKGRpc2st
Pm5hbWUsICJ2ZmMtY2xpZW50IikgIT0gTlVMTCkKPiArICAgIHsKPiArICAgICAgaWYgKHRpbWVv
dXQgPT0gTlVMTCkKPiArICAgICAgICAgIHJldHVybiByZXRyeTsKPiArICAgICAgcmV0cnkgPSBn
cnViX3N0cnRvdWwgKHRpbWVvdXQsICZ0aW1lb3V0X2VuZCwgMTApOwo+ICsgICAgICAvKiBJZ25v
cmUgYWxsIGVycm9ycyBhbmQgcmV0dXJuIGRlZmF1bHQgdGltZW91dCAqLwo+ICsgICAgICBpZiAo
KnRpbWVvdXQgPT0gJ1wwJyB8fAo+ICsgICAgICAgICAgKnRpbWVvdXRfZW5kICE9ICdcMCcpCj4g
KyAgICAgICAgICByZXR1cm4gUkVUUllfREVGQVVMVF9USU1FT1VUOwo+ICsgICAgfQo+ICsgIGVs
c2UKPiArICAgIHJldHVybiAwOwo+ICsKPiArICByZXR1cm4gcmV0cnk7Cj4gK30KPiArCj4gK3N0
YXRpYyBncnViX2Vycl90Cj4gK2dydWJfb2ZkaXNrX29wZW4gKGNvbnN0IGNoYXIgKm5hbWUsIGdy
dWJfZGlza190IGRpc2spCj4gK3sKPiArICBncnViX2Vycl90IGVycjsKPiArICBncnViX3VpbnQ2
NF90IHRpbWVvdXQgPSBncnViX2dldF90aW1lX21zICgpICsKPiAoZ3J1Yl9vZmRpc2tfZGlza190
aW1lb3V0IChkaXNrKSAqIDEwMDApOwo+ICsgIGdydWJfdWludDE2X3QgaW5jID0gMDsKPiArCj4g
KyAgZG8KPiArICAgIHsKPiArICAgICAgZXJyID0gZ3J1Yl9vZmRpc2tfb3Blbl9yZWFsIChuYW1l
LCBkaXNrKTsKPiArICAgICAgaWYgKGVyciA9PSBHUlVCX0VSUl9VTktOT1dOX0RFVklDRSkKPiAr
ICAgICAgICAgIGdydWJfZHByaW50ZiAoIm9mZGlzayIsICJGYWlsZWQgdG8gb3BlbiBkaXNrICVz
LlxuIiwgbmFtZSk7Cj4gKyAgICAgIGlmIChncnViX2dldF90aW1lX21zICgpID49IHRpbWVvdXQp
Cj4gKyAgICAgICAgYnJlYWs7Cj4gKyAgICAgIGdydWJfZHByaW50ZiAoIm9mZGlzayIsICJSZXRy
eSB0byBvcGVuIGRpc2sgJXMuXG4iLCBuYW1lKTsKPiArICAgICAgLyoKPiArICAgICAgICogSW5j
cmVhc2Ugd2FpdCB0aW1lIGZvciBzdWJzZXF1ZW50IHJlcXVlc3RzCj4gKyAgICAgICAqIEN1ciB0
aW1lIGlzIHVzZWQgYXMgYSBzb3VyY2Ugb2YgcmFuZG9tbmVzcwo+ICsgICAgICAgKi8KPiArICAg
ICAgZ3J1Yl9taWxsaXNsZWVwICgoMzIgPDwgKytpbmMpICogKGdydWJfZ2V0X3RpbWVfbXMgKCkg
JSAzMikpOwo+ICsgICAgfSB3aGlsZSAoMSk7Cj4gKyAgcmV0dXJuIGVycjsKPiArfQo+ICsKPiAg
c3RhdGljIHZvaWQKPiAgZ3J1Yl9vZmRpc2tfY2xvc2UgKGdydWJfZGlza190IGRpc2spCj4gIHsK
PiBAQCAtNTY4LDggKzYxOSw4IEBAIGdydWJfb2ZkaXNrX3ByZXBhcmUgKGdydWJfZGlza190IGRp
c2ssCj4gZ3J1Yl9kaXNrX2FkZHJfdCBzZWN0b3IpCj4gIH0KPiAKPiAgc3RhdGljIGdydWJfZXJy
X3QKPiAtZ3J1Yl9vZmRpc2tfcmVhZCAoZ3J1Yl9kaXNrX3QgZGlzaywgZ3J1Yl9kaXNrX2FkZHJf
dCBzZWN0b3IsCj4gLQkJICBncnViX3NpemVfdCBzaXplLCBjaGFyICpidWYpCj4gK2dydWJfb2Zk
aXNrX3JlYWRfcmVhbCAoZ3J1Yl9kaXNrX3QgZGlzaywgZ3J1Yl9kaXNrX2FkZHJfdCBzZWN0b3Is
Cj4gKyAgICAgICAgICAgICAgICAgICAgICAgZ3J1Yl9zaXplX3Qgc2l6ZSwgY2hhciAqYnVmKQo+
ICB7Cj4gICAgZ3J1Yl9lcnJfdCBlcnI7Cj4gICAgZ3J1Yl9zc2l6ZV90IGFjdHVhbDsKPiBAQCAt
NTg3LDYgKzYzOCwzMSBAQCBncnViX29mZGlza19yZWFkIChncnViX2Rpc2tfdCBkaXNrLAo+IGdy
dWJfZGlza19hZGRyX3Qgc2VjdG9yLAo+ICAgIHJldHVybiAwOwo+ICB9Cj4gCj4gK3N0YXRpYyBn
cnViX2Vycl90Cj4gK2dydWJfb2ZkaXNrX3JlYWQgKGdydWJfZGlza190IGRpc2ssIGdydWJfZGlz
a19hZGRyX3Qgc2VjdG9yLAo+ICsgICAgICAgICAgICAgICAgICBncnViX3NpemVfdCBzaXplLCBj
aGFyICpidWYpCj4gK3sKPiArICBncnViX2Vycl90IGVycjsKPiArICBncnViX3VpbnQ2NF90IHRp
bWVvdXQgPSBncnViX2dldF90aW1lX21zICgpICsKPiAoZ3J1Yl9vZmRpc2tfZGlza190aW1lb3V0
IChkaXNrKSAqIDEwMDApOwo+ICsgIGdydWJfdWludDE2X3QgaW5jID0gMDsKPiArCj4gKyAgZG8K
PiArICAgIHsKPiArICAgICAgZXJyID0gZ3J1Yl9vZmRpc2tfcmVhZF9yZWFsIChkaXNrLCBzZWN0
b3IsIHNpemUsIGJ1Zik7Cj4gKyAgICAgIGlmIChlcnIgPT0gR1JVQl9FUlJfVU5LTk9XTl9ERVZJ
Q0UpCj4gKyAgICAgICAgICBncnViX2RwcmludGYgKCJvZmRpc2siLCAiRmFpbGVkIHRvIHJlYWQg
ZGlzayAlcy5cbiIsCj4gKGNoYXIqKWRpc2stPmRhdGEpOwo+ICsgICAgICBpZiAoZ3J1Yl9nZXRf
dGltZV9tcyAoKSA+PSB0aW1lb3V0KQo+ICsgICAgICAgIGJyZWFrOwo+ICsgICAgICBncnViX2Rw
cmludGYgKCJvZmRpc2siLCAiUmV0cnkgdG8gcmVhZCBkaXNrICVzLlxuIiwgCj4gKGNoYXIqKWRp
c2stPmRhdGEpOwo+ICsgICAgICAvKgo+ICsgICAgICAgKiBJbmNyZWFzZSB3YWl0IHRpbWUgZm9y
IHN1YnNlcXVlbnQgcmVxdWVzdHMKPiArICAgICAgICogQ3VyIHRpbWUgaXMgdXNlZCBhcyBhIHNv
dXJjZSBvZiByYW5kb21uZXNzCj4gKyAgICAgICAqLwo+ICsgICAgICBncnViX21pbGxpc2xlZXAg
KCgzMiA8PCArK2luYykgKiAoZ3J1Yl9nZXRfdGltZV9tcyAoKSAlIDMyKSk7Cj4gKyAgICB9IHdo
aWxlICgxKTsKPiArICByZXR1cm4gZXJyOwo+ICt9Cj4gKwo+ICBzdGF0aWMgZ3J1Yl9lcnJfdAo+
ICBncnViX29mZGlza193cml0ZSAoZ3J1Yl9kaXNrX3QgZGlzaywgZ3J1Yl9kaXNrX2FkZHJfdCBz
ZWN0b3IsCj4gIAkJICAgZ3J1Yl9zaXplX3Qgc2l6ZSwgY29uc3QgY2hhciAqYnVmKQoKClJldmll
d2VkLWJ5OiBBdm5pc2ggQ2hvdWhhbiA8YXZuaXNoQGxpbnV4LmlibS5jb20+CgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
