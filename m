Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 47774C2BD09
	for <grub-devel@archiver.kernel.org>; Mon,  1 Jul 2024 10:41:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sOESd-0004OX-7N; Mon, 01 Jul 2024 06:40:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@imap.linux.ibm.com>)
 id 1sOESa-0004OF-TF
 for grub-devel@gnu.org; Mon, 01 Jul 2024 06:40:37 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@imap.linux.ibm.com>)
 id 1sOESY-0007Ju-7w
 for grub-devel@gnu.org; Mon, 01 Jul 2024 06:40:36 -0400
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 461AUEYc017363;
 Mon, 1 Jul 2024 10:40:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=date
 :from:to:cc:subject:in-reply-to:references:message-id
 :content-type:content-transfer-encoding:mime-version; s=pp1; bh=
 eGWlqrIejKgOWZ942AO8Rnm779AjLnmCSVO7cldxThU=; b=mxops9GDl4mZQafd
 yTGecCfGqzC6yc44npkcsObR0TNFP0IWGFzz2i2UJPCAkI1GaYOM6+651pAqkwqh
 sMu6C2MUFtiq8yd/rR40oE/9cQUP8dkpf9hs5dfsQSCnw3d8qoR//DLp4oiFVk7P
 OuQDxrFI7VXbhk2mXfuBIbqFujSqTBy1MrQjGFi2ysFN91fOvvMFcgwgtiwDAM6J
 TMrmviCJ/sfw2CKCOGVHZfjpSRkttoJfnSFzLFeuqZx0YghJhDZQtTdv2i5Jxlt2
 3cYldvLJmE4Q6R0IHMGIbO6PcE5eldSALMnC1eo4MH1dZzk64Y4ctXusR7GOJAfI
 tjy8/Q==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 403tqvg0rn-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 01 Jul 2024 10:40:32 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 46195jm3009515; Mon, 1 Jul 2024 10:40:31 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 402xtmeggu-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 01 Jul 2024 10:40:31 +0000
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com
 [10.39.53.233])
 by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 461AeP3P39125702
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 1 Jul 2024 10:40:27 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 6CF2358066;
 Mon,  1 Jul 2024 10:40:25 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id CD16A5803F;
 Mon,  1 Jul 2024 10:40:24 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Mon,  1 Jul 2024 10:40:24 +0000 (GMT)
Date: Mon, 01 Jul 2024 16:10:24 +0530
From: avnish <avnish@imap.linux.ibm.com>
To: Michael Chang <mchang@suse.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, daniel.kiper@oracle.com, 
 brking@linux.ibm.com, meghanaprakash@in.ibm.com,
 Avnish Chouhan <avnish@linux.ibm.com>, Diego Domingos <diegodo@br.ibm.com>
Subject: Re: [PATCH v3 3/6] ieee1275: implement FCP methods for WWPN and LUNs
In-Reply-To: <vr2zi274cqg7bkm6t4ble2tidae5urbi7fsdx5yk75jbng2fua@snd22ibxqazx>
References: <20240606123727.38614-1-avnish@linux.ibm.com>
 <20240606123727.38614-4-avnish@linux.ibm.com>
 <vr2zi274cqg7bkm6t4ble2tidae5urbi7fsdx5yk75jbng2fua@snd22ibxqazx>
Message-ID: <e617d948a6a251974df2c108db10959f@imap.linux.ibm.com>
X-Sender: avnish@imap.linux.ibm.com
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: lNq3MIxHg_Il86sGGJg3QMT26mH2kf1q
X-Proofpoint-ORIG-GUID: lNq3MIxHg_Il86sGGJg3QMT26mH2kf1q
X-Proofpoint-UnRewURL: 0 URL was un-rewritten
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.680,FMLib:17.12.28.16
 definitions=2024-07-01_08,2024-06-28_01,2024-05-17_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 mlxscore=0 spamscore=0
 lowpriorityscore=0 mlxlogscore=999 clxscore=1034 bulkscore=0 phishscore=0
 impostorscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2406140001 definitions=main-2407010080
Received-SPF: none client-ip=148.163.156.1;
 envelope-from=avnish@imap.linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_ADSP_NXDOMAIN=0.9,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, NO_DNS_FOR_FROM=0.001,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_NONE=0.001 autolearn=no autolearn_force=no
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

T24gMjAyNC0wNy0wMSAxMzowNCwgTWljaGFlbCBDaGFuZyB3cm90ZToKPiBPbiBUaHUsIEp1biAw
NiwgMjAyNCBhdCAwNjowNzoyNFBNIEdNVCwgQXZuaXNoIENob3VoYW4gd3JvdGU6Cj4+IFRoaXMg
cGF0Y2ggZW5hYmxlcyB0aGUgZmNwLXRhcmdldHMgYW5kIGZjcC1sdW5zIG1ldGhvZHMgd2hpY2gg
YXJlCj4+IHJlc3BvbnNpYmxlIHRvIGdldCBXV1BOcyBhbmQgTFVOcyBmb3IgZmlicmUgY2hhbm5l
bCBkZXZpY2VzLgo+PiAKPj4gVGhvc2UgbWV0aG9kcyBhcmUgc3BlY2lhbGx5IG5lY2Vzc2FyeSBp
ZiB0aGUgYm9vdCBkaXJlY3RvcnkgYW5kIGdydWIKPj4gaW5zdGFsbGF0aW9uIGFyZSBpbiBkaWZm
ZXJlbnQgRkNQIGRpc2tzLCBhbGxvd2luZyB0aGUgZGV2X2l0ZXJhdGUoKQo+PiB0byBmaW5kIHRo
ZSBXV1BOcyBhbmQgTFVOcyB3aGVuIGNhbGxlZCBieSBzZWFyY2hmcy51dWlkIHRvb2wuCj4+IAo+
PiBTaWduZWQtb2ZmLWJ5OiBEaWVnbyBEb21pbmdvcyA8ZGllZ29kb0Bici5pYm0uY29tPgo+PiBT
aWduZWQtb2ZmLWJ5OiBBdm5pc2ggQ2hvdWhhbiA8YXZuaXNoQGxpbnV4LmlibS5jb20+Cj4+IC0t
LQo+PiAgZ3J1Yi1jb3JlL2Rpc2svaWVlZTEyNzUvb2ZkaXNrLmMgfCAxMTEgCj4+ICsrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKy0KPj4gIDEgZmls
ZSBjaGFuZ2VkLCAxMTAgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQo+PiAKPj4gZGlmZiAt
LWdpdCBhL2dydWItY29yZS9kaXNrL2llZWUxMjc1L29mZGlzay5jIAo+PiBiL2dydWItY29yZS9k
aXNrL2llZWUxMjc1L29mZGlzay5jCj4+IGluZGV4IDU1MzQ2ODQuLjU5NThlNWUgMTAwNjQ0Cj4+
IC0tLSBhL2dydWItY29yZS9kaXNrL2llZWUxMjc1L29mZGlzay5jCj4+ICsrKyBiL2dydWItY29y
ZS9kaXNrL2llZWUxMjc1L29mZGlzay5jCj4+IEBAIC0yMDksNyArMjA5LDExNiBAQCBkZXZfaXRl
cmF0ZV9yZWFsIChjb25zdCBjaGFyICpuYW1lLCBjb25zdCBjaGFyIAo+PiAqcGF0aCkKPj4gIHN0
YXRpYyB2b2lkCj4+ICBkZXZfaXRlcmF0ZSAoY29uc3Qgc3RydWN0IGdydWJfaWVlZTEyNzVfZGV2
YWxpYXMgKmFsaWFzKQo+PiAgewo+PiAtICBpZiAoZ3J1Yl9zdHJjbXAgKGFsaWFzLT50eXBlLCAi
dnNjc2kiKSA9PSAwKQo+PiArICBpZiAoZ3J1Yl9zdHJjbXAgKGFsaWFzLT50eXBlLCAiZmNwIikg
PT0gMCkKPj4gKyAgICB7Cj4+ICsgICAgICAvKgo+PiArICAgICAgICogSWYgd2UgYXJlIGRlYWxp
bmcgd2l0aCBmY3AgZGV2aWNlcywgd2UgbmVlZAo+PiArICAgICAgICogdG8gZmluZCB0aGUgV1dQ
TnMgYW5kIExVTnMgdG8gaXRlcmF0ZSB0aGVtCj4+ICsgICAgICAgKi8KPj4gKyAgICAgIGdydWJf
aWVlZTEyNzVfaWhhbmRsZV90IGloYW5kbGU7Cj4+ICsgICAgICBncnViX3VpbnQ2NF90ICpwdHJf
dGFyZ2V0cywgKnB0cl9sdW5zLCBrLCBsOwo+PiArICAgICAgdW5zaWduZWQgaW50IGksIGosIHBv
czsKPj4gKyAgICAgIGNoYXIgKmJ1ZiwgKmJ1ZnB0cjsKPj4gKyAgICAgIHN0cnVjdCBzZXRfZmNw
X3RhcmdldHNfYXJncwo+PiArICAgICAgewo+PiArICAgICAgICBzdHJ1Y3QgZ3J1Yl9pZWVlMTI3
NV9jb21tb25faGRyIGNvbW1vbjsKPj4gKyAgICAgICAgZ3J1Yl9pZWVlMTI3NV9jZWxsX3QgbWV0
aG9kOwo+PiArICAgICAgICBncnViX2llZWUxMjc1X2NlbGxfdCBpaGFuZGxlOwo+PiArICAgICAg
ICBncnViX2llZWUxMjc1X2NlbGxfdCBjYXRjaF9yZXN1bHQ7Cj4+ICsgICAgICAgIGdydWJfaWVl
ZTEyNzVfY2VsbF90IG5lbnRyaWVzOwo+PiArICAgICAgICBncnViX2llZWUxMjc1X2NlbGxfdCB0
YWJsZTsKPj4gKyAgICAgIH0gYXJnc190YXJnZXRzOwo+PiArCj4+ICsgICAgICBzdHJ1Y3Qgc2V0
X2ZjcF9sdW5zX2FyZ3MKPj4gKyAgICAgIHsKPj4gKyAgICAgICAgc3RydWN0IGdydWJfaWVlZTEy
NzVfY29tbW9uX2hkciBjb21tb247Cj4+ICsgICAgICAgIGdydWJfaWVlZTEyNzVfY2VsbF90IG1l
dGhvZDsKPj4gKyAgICAgICAgZ3J1Yl9pZWVlMTI3NV9jZWxsX3QgaWhhbmRsZTsKPj4gKyAgICAg
ICAgZ3J1Yl9pZWVlMTI3NV9jZWxsX3Qgd3dwbl9oOwo+PiArICAgICAgICBncnViX2llZWUxMjc1
X2NlbGxfdCB3d3BuX2w7Cj4+ICsgICAgICAgIGdydWJfaWVlZTEyNzVfY2VsbF90IGNhdGNoX3Jl
c3VsdDsKPj4gKyAgICAgICAgZ3J1Yl9pZWVlMTI3NV9jZWxsX3QgbmVudHJpZXM7Cj4+ICsgICAg
ICAgIGdydWJfaWVlZTEyNzVfY2VsbF90IHRhYmxlOwo+PiArICAgICAgfSBhcmdzX2x1bnM7Cj4+
ICsKPj4gKyAgICAgIHN0cnVjdCBhcmdzX3JldAo+PiArICAgICAgewo+PiArICAgICAgICBncnVi
X3VpbnQ2NF90IGFkZHI7Cj4+ICsgICAgICAgIGdydWJfdWludDY0X3QgbGVuOwo+PiArICAgICAg
fTsKPj4gKwo+PiArICAgICAgaWYgKGdydWJfaWVlZTEyNzVfb3BlbiAoYWxpYXMtPnBhdGgsICZp
aGFuZGxlKSkKPj4gKyAgICAgICAgewo+PiArICAgICAgICAgIGdydWJfZHByaW50ZiAoImRpc2si
LCAiZmFpbGVkIHRvIG9wZW4gdGhlIGRpc2sgd2hpbGUgCj4+IGl0ZXJhdGluZyBGQ1AgZGlzayBw
YXRoPSVzXG4iLCBhbGlhcy0+cGF0aCk7Cj4+ICsgICAgICAgICAgcmV0dXJuOwo+PiArICAgICAg
ICB9Cj4+ICsKPj4gKyAgICAgIC8qIFNldHVwIHRoZSBmY3AtdGFyZ2V0cyBtZXRob2QgdG8gY2Fs
bCB2aWEgcGZ3Ki8KPj4gKyAgICAgIElOSVRfSUVFRTEyNzVfQ09NTU9OICgmYXJnc190YXJnZXRz
LmNvbW1vbiwgImNhbGwtbWV0aG9kIiwgMiwgCj4+IDMpOwo+PiArICAgICAgYXJnc190YXJnZXRz
Lm1ldGhvZCA9IChncnViX2llZWUxMjc1X2NlbGxfdCkgImZjcC10YXJnZXRzIjsKPj4gKyAgICAg
IGFyZ3NfdGFyZ2V0cy5paGFuZGxlID0gaWhhbmRsZTsKPj4gKwo+PiArICAgICAgLyogU2V0dXAg
dGhlIGZjcC1sdW5zIG1ldGhvZCB0byBjYWxsIHZpYSBwZncgKi8KPj4gKyAgICAgIElOSVRfSUVF
RTEyNzVfQ09NTU9OICgmYXJnc19sdW5zLmNvbW1vbiwgImNhbGwtbWV0aG9kIiwgNCwgMyk7Cj4+
ICsgICAgICBhcmdzX2x1bnMubWV0aG9kID0gKGdydWJfaWVlZTEyNzVfY2VsbF90KSAiZmNwLWx1
bnMiOwo+PiArICAgICAgYXJnc19sdW5zLmloYW5kbGUgPSBpaGFuZGxlOwo+PiArICAgICAgaWYg
KElFRUUxMjc1X0NBTExfRU5UUllfRk4gKCZhcmdzX3RhcmdldHMpID09IC0xKQo+PiArICAgICAg
ICB7Cj4+ICsgICAgICAgICAgZ3J1Yl9kcHJpbnRmICgiZGlzayIsICJmYWlsZWQgdG8gZ2V0IHRo
ZSB0YXJnZXRzIHdoaWxlIAo+PiBpdGVyYXRpbmcgRkNQIGRpc2sgcGF0aD0lc1xuIiwgYWxpYXMt
PnBhdGgpOwo+PiArICAgICAgICAgIGdydWJfaWVlZTEyNzVfY2xvc2UgKGloYW5kbGUpOwo+PiAr
ICAgICAgICAgIHJldHVybjsKPj4gKyAgICAgICAgfQo+PiArICAgICAgYnVmID0gZ3J1Yl9tYWxs
b2MgKGdydWJfc3RybGVuIChhbGlhcy0+cGF0aCkgKyAzMiArIDMyKTsKPj4gKyAgICAgIGlmICgh
YnVmKQo+PiArICAgICAgICB7Cj4+ICsgICAgICAgICAgZ3J1Yl9pZWVlMTI3NV9jbG9zZSAoaWhh
bmRsZSk7Cj4+ICsgICAgICAgICAgcmV0dXJuOwo+PiArICAgICAgICB9Cj4+ICsgICAgICBidWZw
dHIgPSBncnViX3N0cGNweSAoYnVmLCBhbGlhcy0+cGF0aCk7Cj4+ICsKPj4gKyAgICAgIC8qCj4+
ICsgICAgICAgKiBJdGVyYXRlIG92ZXIgZW50cmllcyByZXR1cm5lZCBieSBwZncuIEVhY2ggZW50
cnkgY29udGFpbnMgYQo+PiArICAgICAgICogcG9pbnRlciB0byB3d3BuIHRhYmxlIGFuZCBoaXMg
bGVuZ3RoLgo+PiArICAgICAgICovCj4+ICsgICAgICBzdHJ1Y3QgYXJnc19yZXQgKnRhcmdldHNf
dGFibGUgPSAoc3RydWN0IGFyZ3NfcmV0ICopIAo+PiAoYXJnc190YXJnZXRzLnRhYmxlKTsKPj4g
KyAgICAgIGZvciAoaSA9IDA7IGkgPCBhcmdzX3RhcmdldHMubmVudHJpZXM7IGkrKykKPj4gKyAg
ICAgICAgewo+PiArICAgICAgICAgIHB0cl90YXJnZXRzID0gKGdydWJfdWludDY0X3QqKSAoZ3J1
Yl91aW50MzJfdCkgCj4+IHRhcmdldHNfdGFibGVbaV0uYWRkcjsKPiAKPiBJIGJlbGlldmUgYSBj
b21tZW50IGlzIG5lZWRlZCBoZXJlIHRvIGV4cGxhaW4gd2h5IGl0IGlzIG5lY2Vzc2FyeSB0bwo+
IHRydW5jYXRlIHRoZSA2NC1iaXQgYWRkcmVzcyBpbnRvIDMyLWJpdC4gSXQgYXBwZWFycyB0aGF0
IGxvc2luZyB0aGUKPiBoaWdoZXIgMzIgYml0cyBpcyBpbnRlbnRpb25hbC4KPiAKCkhpIE1pY2hh
ZWwsClRoYW5rIHlvdSBzbyBtdWNoIGZvciB5b3VyIHJldmlld3MhCgpTdXJlLCB3ZSdsbCBhZGQg
YSBjb21tZW50IGhlcmUuCgo+PiArICAgICAgICAgIC8qIEl0ZXJhdGUgb3ZlciBhbGwgd3dwbnMg
aW4gZ2l2ZW4gdGFibGUgKi8KPj4gKyAgICAgICAgICBmb3IoayA9IDA7IGsgPCB0YXJnZXRzX3Rh
YmxlW2ldLmxlbjsgaysrKQo+PiArICAgICAgICAgICAgewo+PiArICAgICAgICAgICAgICBhcmdz
X2x1bnMud3dwbl9sID0gKGdydWJfaWVlZTEyNzVfY2VsbF90KSAKPj4gKCpwdHJfdGFyZ2V0cyk7
Cj4+ICsgICAgICAgICAgICAgIGFyZ3NfbHVucy53d3BuX2ggPSAoZ3J1Yl9pZWVlMTI3NV9jZWxs
X3QpICgqcHRyX3RhcmdldHMgCj4+ID4+IDMyKTsKPj4gKyAgICAgICAgICAgICAgcG9zID0gZ3J1
Yl9zbnByaW50ZiAoYnVmcHRyLCAzMiwgIi9kaXNrQCUiIAo+PiBQUkl4R1JVQl9VSU5UNjRfVCwK
Pj4gKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAqcHRyX3RhcmdldHMrKyk7Cj4g
Cj4gQXMgbG9uZyBhcyBwdHJfdGFyZ2V0cyBob2xkcyBhIHBvaW50ZXIgZXh0ZXJuYWwgdG8gZ3J1
YiwgdGhlIGFsaWdubWVudAo+IGlzIG5laXRoZXIgdmFsaWRhdGVkIG5vciBndWFyYW50ZWVkLiBJ
TUhPIGl0IGlzIHNhZmVyIHRvIHVzZQo+IGdydWJfZ2V0X3VuYWxpZ25lZDY0KHB0cl90YXJnZXRz
KyspLgo+IAoKU3VyZSwgd2UgY2FuIGNoYW5nZSB0aGlzIGFzIHN1Z2dlc3RlZC4KClJlZ2FyZHMs
CkF2bmlzaCBDaG91aGFuCgo+PiArICAgICAgICAgICAgICAvKiBHZXQgdGhlIGx1bnMgZm9yIGdp
dmVuIHd3cG4gdGFyZ2V0ICovCj4+ICsgICAgICAgICAgICAgIGlmIChJRUVFMTI3NV9DQUxMX0VO
VFJZX0ZOICgmYXJnc19sdW5zKSA9PSAtMSkKPj4gKyAgICAgICAgICAgICAgICB7Cj4+ICsgICAg
ICAgICAgICAgICAgICBncnViX2RwcmludGYgKCJkaXNrIiwgImZhaWxlZCB0byBnZXQgdGhlIExV
TlMgd2hpbGUgCj4+IGl0ZXJhdGluZyBGQ1AgZGlzayBwYXRoPSVzXG4iLCBidWYpOwo+PiArICAg
ICAgICAgICAgICAgICAgZ3J1Yl9pZWVlMTI3NV9jbG9zZSAoaWhhbmRsZSk7Cj4+ICsgICAgICAg
ICAgICAgICAgICBncnViX2ZyZWUgKGJ1Zik7Cj4+ICsgICAgICAgICAgICAgICAgICByZXR1cm47
Cj4+ICsgICAgICAgICAgICAgICAgfQo+PiArICAgICAgICAgICAgICBzdHJ1Y3QgYXJnc19yZXQg
Kmx1bnNfdGFibGUgPSAoc3RydWN0IGFyZ3NfcmV0ICopIAo+PiAoYXJnc19sdW5zLnRhYmxlKTsK
Pj4gKwo+PiArICAgICAgICAgICAgICAvKiBJdGVyYXRlIG92ZXIgYWxsIExVTnMgKi8KPj4gKyAg
ICAgICAgICAgICAgZm9yKGogPSAwOyBqIDwgYXJnc19sdW5zLm5lbnRyaWVzOyBqKyspCj4+ICsg
ICAgICAgICAgICAgICAgewo+PiArICAgICAgICAgICAgICAgICAgcHRyX2x1bnMgPSAoZ3J1Yl91
aW50NjRfdCopIChncnViX3VpbnQzMl90KSAKPj4gbHVuc190YWJsZVtqXS5hZGRyOwo+IAo+IERp
dHRvCj4gCj4+ICsgICAgICAgICAgICAgICAgICBmb3IobCA9IDA7IGwgPCBsdW5zX3RhYmxlW2pd
LmxlbjsgbCsrKQo+PiArICAgICAgICAgICAgICAgICAgICB7Cj4+ICsgICAgICAgICAgICAgICAg
ICAgICAgZ3J1Yl9zbnByaW50ZiAoJmJ1ZnB0cltwb3NdLCAzMCwgIiwlIiAKPj4gUFJJeEdSVUJf
VUlOVDY0X1QsCj4+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgKnB0cl9s
dW5zKyspOwo+IAo+IERpdHRvCj4gCj4gVGhhbmtzLAo+IE1pY2hhZWwKPiAKPj4gKyAgICAgICAg
ICAgICAgICAgICAgICBkZXZfaXRlcmF0ZV9yZWFsIChidWYsIGJ1Zik7Cj4+ICsgICAgICAgICAg
ICAgICAgICAgIH0KPj4gKyAgICAgICAgICAgICAgICB9Cj4+ICsgICAgICAgICAgICB9Cj4+ICsg
ICAgICAgIH0KPj4gKyAgICAgIGdydWJfaWVlZTEyNzVfY2xvc2UgKGloYW5kbGUpOwo+PiArICAg
ICAgZ3J1Yl9mcmVlIChidWYpOwo+PiArICAgICAgcmV0dXJuOwo+PiArICAgIH0KPj4gKyAgZWxz
ZSBpZiAoZ3J1Yl9zdHJjbXAgKGFsaWFzLT50eXBlLCAidnNjc2kiKSA9PSAwKQo+PiAgICAgIHsK
Pj4gICAgICAgIHN0YXRpYyBncnViX2llZWUxMjc1X2loYW5kbGVfdCBpaGFuZGxlOwo+PiAgICAg
ICAgc3RydWN0IHNldF9jb2xvcl9hcmdzCj4+IC0tCj4+IDIuMzEuMQo+PiAKPj4gCj4+IF9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCj4+IEdydWItZGV2ZWwg
bWFpbGluZyBsaXN0Cj4+IEdydWItZGV2ZWxAZ251Lm9yZwo+PiBodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVs
QGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAo=
