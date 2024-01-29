Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DC494C47DA9
	for <grub-devel@archiver.kernel.org>; Mon, 29 Jan 2024 08:32:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rUN3w-0005D1-4R; Mon, 29 Jan 2024 03:32:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchauras@linux.ibm.com>)
 id 1rUN3s-0005CP-Gt
 for grub-devel@gnu.org; Mon, 29 Jan 2024 03:32:13 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchauras@linux.ibm.com>)
 id 1rUN3q-000324-IH
 for grub-devel@gnu.org; Mon, 29 Jan 2024 03:32:12 -0500
Received: from pps.filterd (m0353728.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 40T6ImLW005482; Mon, 29 Jan 2024 08:32:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=message-id : date :
 mime-version : subject : to : cc : references : from : in-reply-to :
 content-type : content-transfer-encoding; s=pp1;
 bh=SCLQS8+cZGPXZgUVeHLWXmXXFsKiFPlHCUfcKKUk0VU=;
 b=Nl8GLmI2HcnBGpo8iRfNRwf3Ve+8MEAKlplf+9jj73dqpGa6If9lR5Sx5oMGoVAd1co2
 qYwDf7Fn9t/FLCFOPByDsLw9cPzcZiodGsApcF8qUz2crFAr90U0bqyqxvv2xVyd425O
 wSzMuF+6T+arowwXY8xZ9446v5J4Le/haaBqNxopG66Dx1JoucdO/e9l0pR6uPziAx7f
 U7p3WWQM+n0jubRXxYKCWlzidZWCGFnGiBG4FweXa2V8ZTRA656DLo47BvBVb3YwukNg
 e+O3Xgji9gAOTUZ2zyq+b4qEhZ+mUpw0ly5tJxsyn9Ou8YflykEMAJFp7DM1E4rwA56T pQ== 
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3vw20ab86y-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 29 Jan 2024 08:32:06 +0000
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 40T7OIWP002195; Mon, 29 Jan 2024 08:32:05 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 3vwc5syc2h-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 29 Jan 2024 08:32:05 +0000
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 40T8W3Cs43319748
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 29 Jan 2024 08:32:03 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id C63FA20049;
 Mon, 29 Jan 2024 08:32:03 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 7717320040;
 Mon, 29 Jan 2024 08:32:02 +0000 (GMT)
Received: from [9.109.206.223] (unknown [9.109.206.223])
 by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 29 Jan 2024 08:32:02 +0000 (GMT)
Message-ID: <6bb78099-78b8-43b0-8a68-68589e9f4250@linux.ibm.com>
Date: Mon, 29 Jan 2024 14:02:01 +0530
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH V5] ieee1275/ofdisk: retry on open and read failure
To: Michael Chang <mchang@suse.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Cc: meghanaprakash@in.ibm.com, avnish@linux.vnet.ibm.com,
 brking@linux.vnet.ibm.com, mamatha4@linux.vnet.ibm.com,
 mchauras@linux.vnet.ibm.com, Diego Domingos <diegodo@linux.vnet.ibm.com>
References: <20240124061229.116151-2-mchauras@linux.ibm.com>
 <zjohwlmbjz6cnlohlvua7huoeoixmq7gqj7rue36nzepaq3ffm@a2o6ut7sgocs>
Content-Language: en-US
From: Mukesh Kumar Chaurasiya <mchauras@linux.ibm.com>
In-Reply-To: <zjohwlmbjz6cnlohlvua7huoeoixmq7gqj7rue36nzepaq3ffm@a2o6ut7sgocs>
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: DrHZnrE4nbQTSpUwj3Ag8PAzTaPOKuXH
X-Proofpoint-ORIG-GUID: DrHZnrE4nbQTSpUwj3Ag8PAzTaPOKuXH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.1011,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2024-01-29_04,2024-01-25_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0
 bulkscore=0 adultscore=0 clxscore=1011 spamscore=0 mlxlogscore=962
 phishscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 mlxscore=0
 malwarescore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2311290000 definitions=main-2401290060
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=mchauras@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gMS8yNS8yNCAxMDozNSwgTWljaGFlbCBDaGFuZyB3cm90ZToKCj4gT24gV2VkLCBKYW4gMjQs
IDIwMjQgYXQgMTE6NDI6MzBBTSArMDUzMCwgTXVrZXNoIEt1bWFyIENoYXVyYXNpeWEgd3JvdGU6
Cj4+ICsKPj4gKyAgaWYgKGdydWJfc3Ryc3RyIChkaXNrLT5uYW1lLCAiZmlicmUtY2hhbm5lbCIp
ICE9IE5VTEwgfHwKPj4gKyAgICAgIGdydWJfc3Ryc3RyIChkaXNrLT5uYW1lLCAidmZjLWNsaWVu
dCIpICE9IE5VTEwpCj4gSXMgdGhlcmUgYSByZWFzb24gd2h5IG52bWUtb2Ygbm93IGV4ZW1wdGVk
IGZyb20gdGhlIHJldHJ5aW5nID8gSXQgd2FzCj4gdGVzdGVkIGluIHY0IGxpa2UgdGhpczoKPgo+
ICsgIGlmICghKGdydWJfc3Ryc3RyIChkaXNrLT5uYW1lLCAiZmlicmUtY2hhbm5lbEAiKSB8fAo+
ICsgICAgICBncnViX3N0cnN0ciAoZGlzay0+bmFtZSwgInZmYy1jbGllbnQiKSkgfHwKPiArICAg
ICAgZ3J1Yl9zdHJzdHIoZGlzay0+bmFtZSwgIm52bWUtb2YiKSkKPiArICAgIHsKPiArICAgICAg
LyogRG8gbm90IHJldHJ5IGluIGNhc2Ugb2Ygbm9uIG5ldHdvcmsgZHJpdmVzICovCj4gKyAgICAg
IHJldHVybiAwOwo+ICsgICAgfQo+Cj4gVGhhbmtzLAo+IE1pY2hhZWwKCldlbGwgd2Ugd2FudGVk
IHRvIHJlbW92ZSBhbGwgdGhlIG5vbiBuZXR3b3JrIGRyaXZlcyBhbmQgbnZtZS1vZiBoZW5jZSAK
dGhlIGNoZWNrIHdhcwoKIMKgTk9UKGZpYnJlLWNoYW5uZWwgT1IgdmZjLWNsaWVudCkgT1IgbnZt
ZS1vZgoKSXQgd2FzIHJlYWxseSBjb25mdXNpbmcgd2l0aCBhbGwgdGhlIG5lZ2F0aW9uIGFuZCBo
ZW5jZSB3ZSBtYWRlIGl0IApzaW1wbGUgdG8gdHJ5IG9ubHkgZm9yIHRoZSB0eXBlcyBvZiBkaXNr
IHdlIHdhbnQgdG8uCgpSZWdhcmRzLAoKTXVrZXNoCgo+PiArICAgIHsKPj4gKyAgICAgIGlmICh0
aW1lb3V0ID09IE5VTEwpCj4+ICsgICAgICAgIHsKPj4gKyAgICAgICAgICByZXR1cm4gcmV0cnk7
Cj4+ICsgICAgICAgIH0KPj4gKyAgICAgIHJldHJ5ID0gZ3J1Yl9zdHJ0b3VsICh0aW1lb3V0LCAm
dGltZW91dF9lbmQsIDEwKTsKPj4gKyAgICAgIC8qIElnbm9yZSBhbGwgZXJyb3JzIGFuZCByZXR1
cm4gZGVmYXVsdCB0aW1lb3V0ICovCj4+ICsgICAgICBpZiAoZ3J1Yl9lcnJubyAhPSBHUlVCX0VS
Ul9OT05FIHx8Cj4+ICsgICAgICAgICAgKnRpbWVvdXQgPT0gJ1wwJyB8fAo+PiArICAgICAgICAg
ICp0aW1lb3V0X2VuZCAhPSAnXDAnKQo+PiArICAgICAgICB7Cj4+ICsgICAgICAgICAgcmV0dXJu
IFJFVFJZX0RFRkFVTFRfVElNRU9VVDsKPj4gKyAgICAgICAgfQo+PiArICAgIH0KPj4gKyAgZWxz
ZQo+PiArICAgIHJldHVybiAwOwo+PiArCj4+ICsgIHJldHVybiByZXRyeTsKPj4gK30KPj4gKwoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
