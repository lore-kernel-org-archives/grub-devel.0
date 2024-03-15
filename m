Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 97CC9C54E58
	for <grub-devel@archiver.kernel.org>; Fri, 15 Mar 2024 17:55:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rlBlI-0006Xp-AY; Fri, 15 Mar 2024 13:54:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1rlBlC-0006Tp-7B
 for grub-devel@gnu.org; Fri, 15 Mar 2024 13:54:26 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1rlBl6-0002ed-Gt
 for grub-devel@gnu.org; Fri, 15 Mar 2024 13:54:22 -0400
Received: from pps.filterd (m0353727.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 42FHqHIT022561; Fri, 15 Mar 2024 17:54:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=message-id : date :
 subject : to : cc : references : from : in-reply-to : content-type :
 content-transfer-encoding : mime-version; s=pp1;
 bh=B0kg6R99o2dCkltvJY5jpf38jLGlhGbUIWADZEbQHJg=;
 b=DaLqSV8CvNO61iZXgMAMmMRMZ6+R+SjWy8bUg/V7mimLTzoZpdjK6Z96UUdx5YiXaydy
 XLAHiKtr3KOnoVSaGHa1HWjNoc20kTMr2WZ/NBz3fJyuGzET3YO9GeLsGxGRyPkoKmot
 0o41gfr84EIOgEg/QuGrbnm9O9oZV8/f2WYZNVz/ocCYoSWCcKcr0FcyTNYVEOwtO+GH
 Nb8RqPMFU78y5katiEECugNeeyeLXFXzqAcZ2CRSfV77IYUQplRg5cNaAEA8VqXblDAm
 rp9jVZLPMeH74qPd2bNG5sRNFGMBycoCIuG1e/Q5Hxd/rrUmIGAuxPAqSYyeeLLy/NOT Ig== 
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3wvu3v01bx-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 15 Mar 2024 17:54:16 +0000
Received: from m0353727.ppops.net (m0353727.ppops.net [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 42FHrWLa025040;
 Fri, 15 Mar 2024 17:54:16 GMT
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3wvu3v01bc-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 15 Mar 2024 17:54:16 +0000
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 42FGY3Tm026690; Fri, 15 Mar 2024 17:54:15 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3wvsydgdd2-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 15 Mar 2024 17:54:15 +0000
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com
 [10.39.53.228])
 by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 42FHs9IO9831068
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 15 Mar 2024 17:54:12 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id B2F2358055;
 Fri, 15 Mar 2024 17:54:09 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id ADB3558059;
 Fri, 15 Mar 2024 17:54:08 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 15 Mar 2024 17:54:08 +0000 (GMT)
Message-ID: <7866edd4-012a-46c6-90be-15e275bfdc48@linux.ibm.com>
Date: Fri, 15 Mar 2024 13:54:07 -0400
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/6] ieee1275/powerpc: enables device mapper discovery
Content-Language: en-US
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Diego Domingos <diegodo@br.ibm.com>
Cc: Michael Chang <mchang@suse.com>, meghanaprakash@in.ibm.com,
 brking@linux.vnet.ibm.com, mchauras@linux.vnet.ibm.com,
 mamatha4@linux.vnet.ibm.com, rharwood@redhat.com, mlewando@redhat.com
References: <20230508135840.47765-1-avnish@linux.vnet.ibm.com>
 <20230508135840.47765-3-avnish@linux.vnet.ibm.com>
 <nwsd3cyw72e6xw4pjbwqixo5v3yr7u2fk5aoezowilblqtaupz@f5vqde2q5vld>
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <nwsd3cyw72e6xw4pjbwqixo5v3yr7u2fk5aoezowilblqtaupz@f5vqde2q5vld>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: wBzeHym2L-WX9LxRE-CqWYGf5b0AbgRq
X-Proofpoint-GUID: lscpJpzKRB9Iwid-md0sOG6fMyF_ymR9
X-Proofpoint-UnRewURL: 0 URL was un-rewritten
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.1011,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2024-03-15_04,2024-03-15_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 bulkscore=0
 adultscore=0 clxscore=1011 impostorscore=0 suspectscore=0 mlxlogscore=999
 malwarescore=0 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2403140000 definitions=main-2403150146
Received-SPF: pass client-ip=148.163.156.1; envelope-from=stefanb@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

CgpPbiAzLzE1LzI0IDAwOjA2LCBNaWNoYWVsIENoYW5nIHZpYSBHcnViLWRldmVsIHdyb3RlOgo+
IE9uIE1vbiwgTWF5IDA4LCAyMDIzIGF0IDAxOjU4OjM2UE0gKzAwMDAsIEF2bmlzaCBDaG91aGFu
IHdyb3RlOgo+PiBGcm9tOiBEaWVnbyBEb21pbmdvcyA8ZGllZ29kb0Bici5pYm0uY29tPgo+Pgo+
PiBUaGlzIHBhdGNoIGVuYWJsZXMgdGhlIGRldmljZSBtYXBwZXIgZGlzY292ZXJ5IG9uIG9mcGF0
aC5jLiBDdXJyZW50bHksCj4+IHdoZW4gd2UgYXJlIGRlYWxpbmcgd2l0aCBhIGRldmljZSBsaWtl
IC9kZXYvZG0tKiB0aGUgb2ZwYXRoIHJldHVybnMgbnVsbAo+PiBzaW5jZSB0aGVyZSBpcyBubyBm
dW5jdGlvbiBpbXBsZW1lbnRlZCB0byBoYW5kbGUgdGhpcyBjYXNlLgo+Pgo+PiBUaGlzIHBhdGNo
IGltcGxlbWVudHMgYSBmdW5jdGlvbiB0aGF0IHdpbGwgbG9vayBpbnRvIC9zeXMvYmxvY2svZG0t
Kgo+PiBkZXZpY2VzIGFuZCBzZWFyY2ggcmVjdXJzaXZlbHkgaW5zaWRlIHNsYXZlcyBkaXJlY3Rv
cnkgdG8gZmluZCB0aGUgcm9vdAo+PiBkaXNrLgo+Pgo+PiBTaWduZWQtb2ZmLWJ5OiBEaWVnbyBE
b21pbmdvcyA8ZGllZ29kb0Bici5pYm0uY29tPgo+PiAtLS0KPj4gZ3J1Yi1jb3JlL29zZGVwL2xp
bnV4L29mcGF0aC5jIHwgNjQgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
KystCj4+IDEgZmlsZSBjaGFuZ2VkLCA2MyBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCj4+
Cj4+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvb3NkZXAvbGludXgvb2ZwYXRoLmMgYi9ncnViLWNv
cmUvb3NkZXAvbGludXgvb2ZwYXRoLmMKPj4gaW5kZXggMGY1ZDU0ZTlmMmQuLmNjODQ5ZDljOTRj
IDEwMDY0NAo+PiAtLS0gYS9ncnViLWNvcmUvb3NkZXAvbGludXgvb2ZwYXRoLmMKPj4gKysrIGIv
Z3J1Yi1jb3JlL29zZGVwL2xpbnV4L29mcGF0aC5jCj4+IEBAIC0zNyw2ICszNyw3IEBACj4+ICNp
bmNsdWRlIDxmY250bC5oPgo+PiAjaW5jbHVkZSA8ZXJybm8uaD4KPj4gI2luY2x1ZGUgPGN0eXBl
Lmg+Cj4+ICsjaW5jbHVkZSA8ZGlyZW50Lmg+Cj4+Cj4+ICNpZmRlZiBfX3NwYXJjX18KPj4gdHlw
ZWRlZiBlbnVtCj4+IEBAIC03NTUsMTMgKzc1Niw3NCBAQCBzdHJpcF90cmFpbGluZ19kaWdpdHMg
KGNvbnN0IGNoYXIgKnApCj4+ICAgIHJldHVybiBuZXc7Cj4+IH0KPj4KPj4gK3N0YXRpYyBjaGFy
ICoKPj4gK2dldF9zbGF2ZV9mcm9tX2RtKGNvbnN0IGNoYXIgKiBkZXZpY2Upewo+PiArICBjaGFy
ICpjdXJyX2RldmljZSwgKnRtcDsKPj4gKyAgY2hhciAqZGlyZWN0b3J5Owo+PiArICBjaGFyICpy
ZXQgPSBOVUxMOwo+PiArCj4+ICsgIGRpcmVjdG9yeSA9IGdydWJfc3RyZHVwIChkZXZpY2UpOwoK
V2h5IGRvIHlvdSBkdXBsaWNhdGUgdGhlIHN0cmluZz8KCj4+ICsgIHRtcCA9IGdldF9iYXNlbmFt
ZShkaXJlY3RvcnkpOwo+PiArICBjdXJyX2RldmljZSA9IGdydWJfc3RyZHVwICh0bXApOwo+PiAr
ICAqdG1wID0gJ1wwJzsKCklzIHRoaXMgbmVjZXNzYXJ5PwoKPj4gKwo+PiArICAvKiBSZWN1cnNp
dmVseSBjaGVjayBmb3Igc2xhdmVzIGRldmljZXMgc28gd2UgY2FuIGZpbmQgdGhlIHJvb3QgZGV2
aWNlICovCj4+ICsgIHdoaWxlICgoY3Vycl9kZXZpY2VbMF0gPT0gJ2QnKSAmJiAoY3Vycl9kZXZp
Y2VbMV0gPT0gJ20nKSAmJiAoY3Vycl9kZXZpY2VbMl0gPT0gJy0nKSl7CgpncnViX3N0cm5jbXAo
Y3Vycl9kZXZpY2UsICJkbS0iLCAzKSA9PSAwICA/Cgo+PiArICAgIERJUiAqZHA7Cj4+ICsgICAg
c3RydWN0IGRpcmVudCAqZXA7Cj4+ICsgICAgY2hhciogZGV2aWNlX3BhdGg7Cj4+ICsKPj4gKyAg
ICBkZXZpY2VfcGF0aCA9IGdydWJfeGFzcHJpbnRmICgiL3N5cy9ibG9jay8lcy9zbGF2ZXMiLCBj
dXJyX2RldmljZSk7Cj4+ICsgICAgZHAgPSBvcGVuZGlyKGRldmljZV9wYXRoKTsKPj4gKyAgICBm
cmVlKGRldmljZV9wYXRoKTsKPj4gKwo+PiArICAgIGlmIChkcCAhPSBOVUxMKQo+PiArICAgICAg
ewo+PiArICAgICAgICBlcCA9IHJlYWRkaXIgKGRwKTsKPj4gKyAgICAgICAgd2hpbGUgKGVwICE9
IE5VTEwpCj4+ICsgICAgICAgICAgewo+PiArCSAgICAgLyogYXZvaWQgc29tZSBzeXN0ZW0gZGly
ZWN0b3JpZXMgKi8KPj4gKyAgICAgICAgICAgIGlmICghc3RyY21wKGVwLT5kX25hbWUsIi4iKSkK
Pj4gKyAgICAgICAgICAgICAgZ290byBuZXh0X2RpcjsKPj4gKyAgICAgICAgICAgIGlmICghc3Ry
Y21wKGVwLT5kX25hbWUsIi4uIikpCj4+ICsgICAgICAgICAgICAgIGdvdG8gbmV4dF9kaXI7Cgpp
ZiAoIXN0cmNtcChlcC0+ZF9uYW1lLCAiLiIpIHx8ICEoc3RyY21wKGVwLT5kX25hbWUsICIuLiIp
KQogICB7CiAgICAgZXAgPSByZWFkZGlyKGRwKTsKICAgICBjb250aW51ZTsKICAgfQoKPj4gKwo+
PiArCSAgICAgZnJlZSAoY3Vycl9kZXZpY2UpOwo+PiArCSAgICAgZnJlZSAocmV0KTsgPj4gKwkg
ICAgIGN1cnJfZGV2aWNlID0gZ3J1Yl9zdHJkdXAgKGVwLT5kX25hbWUpOz4+ICsJICAgICByZXQg
PSAKZ3J1Yl94YXNwcmludGYgKCIlcyVzIiwgZGlyZWN0b3J5LCBjdXJyX2RldmljZSk7CnlvdSB3
aWxsIHN0aWxsIGhhdmUgdG8gdGVzdCBmb3IgTlVMTCBwb2ludGVycyBhZnRlciBncnViX3N0cmR1
cCgpIGFuZCAKZ3J1Yl94YXNwcmludGYoKSBjYWxscy4KCj4+ICsJICAgICBicmVhazsKPj4gKwo+
PiArICAgICAgICAgICAgbmV4dF9kaXI6Cj4+ICsgICAgICAgICAgICBlcCA9IHJlYWRkaXIgKGRw
KTsKPj4gKyAgICAgICAgICAgIGNvbnRpbnVlOwo+PiArICAgICAgICAgIH0KPj4gKyAgICAgICAg
Y2xvc2VkaXIgKGRwKTsKPj4gKyAgICAgIH0KPj4gKyAgICBlbHNlCj4+ICsgICAgICBncnViX3V0
aWxfd2FybiAoXygiY2Fubm90IG9wZW4gZGlyZWN0b3J5IGAlcyciKSwgZGV2aWNlX3BhdGgpOwo+
IAo+IFRoaXMgd2lsbCBsZWFkIHRvIFVBRiAoVXNlIEFmdGVyIEZyZWUpIGZvciB0aGUgZGV2aWNl
X3BhdGggcG9pbnRlci4KPiAKPiBUaGFua3MsCj4gTWljYWhlbAo+IAo+PiArICB9Cj4+ICsKPj4g
KyAgZnJlZSAoZGlyZWN0b3J5KTsKPj4gKyAgZnJlZSAoY3Vycl9kZXZpY2UpOwo+PiArCj4+ICsg
IHJldHVybiByZXQ7Cj4+ICt9Cj4+ICsKPj4gY2hhciAqCj4+IGdydWJfdXRpbF9kZXZuYW1lX3Rv
X29mcGF0aCAoY29uc3QgY2hhciAqc3lzX2Rldm5hbWUpCj4+IHsKPj4gLSAgY2hhciAqbmFtZV9i
dWYsICpkZXZpY2UsICpkZXZub2RlLCAqZGV2aWNlbm9kZSwgKm9mcGF0aDsKPj4gKyAgY2hhciAq
bmFtZV9idWYsICpkZXZpY2UsICpkZXZub2RlLCAqZGV2aWNlbm9kZSwgKm9mcGF0aCwgKnJlYWxu
YW1lOwo+Pgo+PiAgICBuYW1lX2J1ZiA9IHhyZWFscGF0aCAoc3lzX2Rldm5hbWUpOwo+Pgo+PiAr
ICByZWFsbmFtZSA9IGdldF9zbGF2ZV9mcm9tX2RtIChuYW1lX2J1Zik7Cj4+ICsgIGlmIChyZWFs
bmFtZSkKPj4gKyAgICB7Cj4+ICsgICAgICBmcmVlIChuYW1lX2J1Zik7Cj4+ICsgICAgICBuYW1l
X2J1ZiA9IHJlYWxuYW1lOwo+PiArICAgIH0KPj4gKwo+PiAgICBkZXZpY2UgPSBnZXRfYmFzZW5h
bWUgKG5hbWVfYnVmKTsKPj4gICAgZGV2bm9kZSA9IHN0cmlwX3RyYWlsaW5nX2RpZ2l0cyAobmFt
ZV9idWYpOwo+PiAgICBkZXZpY2Vub2RlID0gc3RyaXBfdHJhaWxpbmdfZGlnaXRzIChkZXZpY2Up
Owo+Pgo+PiBfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwo+
PiBHcnViLWRldmVsIG1haWxpbmcgbGlzdAo+PiBHcnViLWRldmVsQGdudS5vcmcKPj4gaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo+IAo+IF9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCj4gR3J1Yi1kZXZlbCBtYWls
aW5nIGxpc3QKPiBHcnViLWRldmVsQGdudS5vcmcKPiBodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5v
cmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
