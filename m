Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1CAFCC369A2
	for <grub-devel@archiver.kernel.org>; Mon,  7 Apr 2025 13:26:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u1mUZ-0005g9-Ju; Mon, 07 Apr 2025 09:26:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1u1mUP-0005fc-TG
 for grub-devel@gnu.org; Mon, 07 Apr 2025 09:26:14 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1u1mUN-0006zQ-1W
 for grub-devel@gnu.org; Mon, 07 Apr 2025 09:26:13 -0400
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5378eCYi023081;
 Mon, 7 Apr 2025 13:26:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=zxS/FN
 g2qCV3GpKV+Al7DQa0MQlzs6Egvp2o2LxJ+3w=; b=KwKJAZBWeHuAnaoFTf3sVK
 JMgfgvC2mlB1NVTJT6mUinxkA0rYZcRtXT5ZyGgvzX8nttpyfjkKNyqtLj9PWkwe
 yByeakGsifN8NoWa8L3CtZiAMUeTFF+ct/XxNKhdb0AQC2O5hhYufv+0DVJWcKxF
 ced/olWLfUhjw4GXKc++4WpGRvta721nNWxV4783XiQoWf0nlzOKsf96LdUWFnit
 /9veCIse26+Dj9jUIGbIb6Sm3EGbw2qWnLDT5evEbdL3pR6WLGZefwGHCXFh5HHS
 ESu4QLqtOOcC+MQ6VvspiXI01e4ypreNsTlsi6nfQi4HWQeUc05a9ytdFrUceuxw
 ==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 45v0spknhc-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 07 Apr 2025 13:26:03 +0000 (GMT)
Received: from m0356516.ppops.net (m0356516.ppops.net [127.0.0.1])
 by pps.reinject (8.18.0.8/8.18.0.8) with ESMTP id 537DH3L5007646;
 Mon, 7 Apr 2025 13:26:03 GMT
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 45v0spknh9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 07 Apr 2025 13:26:02 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 537DMVnZ024610;
 Mon, 7 Apr 2025 13:26:02 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 45ueut6521-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 07 Apr 2025 13:26:02 +0000
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com
 [10.241.53.105])
 by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 537DQ1S627001412
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 7 Apr 2025 13:26:01 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id ACEB958055;
 Mon,  7 Apr 2025 13:26:01 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 3881F58043;
 Mon,  7 Apr 2025 13:26:01 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Mon,  7 Apr 2025 13:26:01 +0000 (GMT)
Message-ID: <3f355b56-5662-4f0c-9abb-4ae8b06b39f5@linux.ibm.com>
Date: Mon, 7 Apr 2025 09:26:00 -0400
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 09/13] tests/tpm2_key_protector_test: Reset 'ret' on
 fail
To: Gary Lin <glin@suse.com>, The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, mchang@suse.com,
 patrick.colp@oracle.com, jejb@linux.ibm.com,
 Glenn Washburn <development@efficientek.com>,
 "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
References: <20250407082927.13697-1-glin@suse.com>
 <20250407082927.13697-10-glin@suse.com>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20250407082927.13697-10-glin@suse.com>
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: VpEdiwbhjFDm96dA_PQtjbdXDdpP1TIu
X-Proofpoint-ORIG-GUID: 3I0at-4LbV2bsSRmRF20bZ5vYBlxQ5hk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1095,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-04-07_04,2025-04-03_03,2024-11-22_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015
 bulkscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0 mlxscore=0
 adultscore=0 phishscore=0 priorityscore=1501 spamscore=0 mlxlogscore=999
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.19.0-2502280000
 definitions=main-2504070091
Received-SPF: pass client-ip=148.163.158.5; envelope-from=stefanb@linux.ibm.com;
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

CgpPbiA0LzcvMjUgNDoyOSBBTSwgR2FyeSBMaW4gd3JvdGU6Cj4gUmVzZXQgJ3JldCcgdG8gMCB3
aGVuIGEgdGVzdCBjYXNlIGZhaWxzIHNvIHRoYXQgdGhlIG90aGVyIHRlc3QgY2FzZXMKPiBjb3Vs
ZCBjb250aW51ZS4KPiAKPiBBbHNvIHNldCB0aGUgZXhpdCBzdGF0dXMgdG8gMSB3aGVuIGVuY291
bnRlcmluZyBhIGZhaWx1cmUgdG8gcmVmbGVjdCB0aGUKPiB0ZXN0IHJlc3VsdC4KPiAKPiBTaWdu
ZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KClJldmlld2VkLWJ5OiBTdGVmYW4g
QmVyZ2VyIDxzdGVmYW5iQGxpbnV4LmlibS5jb20+CgoKPiAtLS0KPiAgIHRlc3RzL3RwbTJfa2V5
X3Byb3RlY3Rvcl90ZXN0LmluIHwgOCArKysrKysrLQo+ICAgMSBmaWxlIGNoYW5nZWQsIDcgaW5z
ZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQo+IAo+IGRpZmYgLS1naXQgYS90ZXN0cy90cG0yX2tl
eV9wcm90ZWN0b3JfdGVzdC5pbiBiL3Rlc3RzL3RwbTJfa2V5X3Byb3RlY3Rvcl90ZXN0LmluCj4g
aW5kZXggMDc0NzdiYTJhLi40MDk2OTZhMjkgMTAwNjQ0Cj4gLS0tIGEvdGVzdHMvdHBtMl9rZXlf
cHJvdGVjdG9yX3Rlc3QuaW4KPiArKysgYi90ZXN0cy90cG0yX2tleV9wcm90ZWN0b3JfdGVzdC5p
bgo+IEBAIC0yODUsMTIgKzI4NSwxNiBAQCBzcmt0ZXN0cys9KCJFQ0MgcGVyc2lzdGVudCBub19m
YWxsYmFja19zcmsiKQo+ICAgc3JrdGVzdHMrPSgiUlNBIHRyYW5zaWVudCBmYWxsYmFja19zcmsi
KQo+ICAgc3JrdGVzdHMrPSgiRUNDIHRyYW5zaWVudCBmYWxsYmFja19zcmsiKQo+ICAgCj4gK2V4
aXRfc3RhdHVzPTAKPiArCj4gICBmb3IgaSBpbiAiJHshc3JrdGVzdHNbQF19IjsgZG8KPiAgICAg
ICB0cG0yX3NlYWxfdW5zZWFsICR7c3JrdGVzdHNbJGldfSB8fCByZXQ9JD8KPiAgICAgICBpZiBb
ICIke3JldH0iIC1lcSAwIF07IHRoZW4KPiAgICAgICAgICAgZWNobyAiVFBNMiBbJHtzcmt0ZXN0
c1skaV19XTogUEFTUyIKPiAgICAgICBlbGlmIFsgIiR7cmV0fSIgLWVxIDEgXTsgdGhlbgo+ICAg
ICAgICAgICBlY2hvICJUUE0yIFske3Nya3Rlc3RzWyRpXX1dOiBGQUlMIgo+ICsJcmV0PTAKPiAr
CWV4aXRfc3RhdHVzPTEKPiAgICAgICBlbHNlCj4gICAJZWNobyAiVW5leHBlY3RlZCBmYWlsdXJl
IFske3Nya3Rlc3RzWyRpXX1dIiA+JjIKPiAgIAlleGl0ICR7cmV0fQo+IEBAIC0zMDMsOSArMzA3
LDExIEBAIGlmIFsgIiR7cmV0fSIgLWVxIDAgXTsgdGhlbgo+ICAgICAgIGVjaG8gIlRQTTIgW05W
IEluZGV4XTogUEFTUyIKPiAgIGVsaWYgWyAiJHtyZXR9IiAtZXEgMSBdOyB0aGVuCj4gICAgICAg
ZWNobyAiVFBNMiBbTlYgSW5kZXhdOiBGQUlMIgo+ICsgICAgcmV0PTAKPiArICAgIGV4aXRfc3Rh
dHVzPTEKPiAgIGVsc2UKPiAgICAgICBlY2hvICJVbmV4cGVjdGVkIGZhaWx1cmUgW05WIGluZGV4
XSIgPiYyCj4gICAgICAgZXhpdCAke3JldH0KPiAgIGZpCj4gICAKPiAtZXhpdCAwCj4gK2V4aXQg
JHtleGl0X3N0YXR1c30KCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
