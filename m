Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A71ACCF395C
	for <grub-devel@archiver.kernel.org>; Thu, 19 Sep 2024 15:10:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1srInd-0007Ki-RU; Thu, 19 Sep 2024 11:10:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1srInb-0007KQ-Io
 for grub-devel@gnu.org; Thu, 19 Sep 2024 11:10:27 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1srInZ-0008Fy-Hd
 for grub-devel@gnu.org; Thu, 19 Sep 2024 11:10:27 -0400
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 48JDoddQ019465;
 Thu, 19 Sep 2024 15:10:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=
 message-id:date:mime-version:subject:to:cc:references:from
 :in-reply-to:content-type:content-transfer-encoding; s=pp1; bh=0
 B2mtfP8ewZ2hC6pnkCjVP7THw2PJG8l+hH++w4lcgk=; b=CdmpL4uE9qcXCk/KB
 CoyDdebxeaSW6RGliVcAPE9l3ZJ2bc2rosXxOUnBy3LjI/JNZtlOy4GIdvOtUWPJ
 amBLwgxMkQ3JP9HRpImmPvIDI9uVbB7F+OTNq7lihcjhXDIIiqo6EdLeG5l3YfPO
 AgVQ5J1F32aDHxvdfcKC/m0/neXAx+plbtj94IpU7WkimgvqboNx7JirmL/b42/9
 Y0cuAMortGY2XHLw8yVaYNKUYDOxlKvgPrdXgue9MX2WfVTSr/cNKFQbut17Kmpm
 2MOkVhFFXuHF/FNUxWZqQeBtqX70B6y6YtJEmA5K2rkCkhrgr16ivR8HTMWLDP41
 CaorA==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 41n41awgyr-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 19 Sep 2024 15:10:20 +0000 (GMT)
Received: from m0360072.ppops.net (m0360072.ppops.net [127.0.0.1])
 by pps.reinject (8.18.0.8/8.18.0.8) with ESMTP id 48JF7cJJ006476;
 Thu, 19 Sep 2024 15:10:20 GMT
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 41n41awgyk-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 19 Sep 2024 15:10:20 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 48JCYMVY001918;
 Thu, 19 Sep 2024 15:05:15 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 41nmtv2be1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 19 Sep 2024 15:05:15 +0000
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com
 [10.241.53.105])
 by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 48JF5EZQ50397708
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 19 Sep 2024 15:05:15 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id C823658043;
 Thu, 19 Sep 2024 15:05:14 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 1840158055;
 Thu, 19 Sep 2024 15:05:14 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Thu, 19 Sep 2024 15:05:14 +0000 (GMT)
Message-ID: <e4589419-4987-4188-a337-ec568ce6137d@linux.ibm.com>
Date: Thu, 19 Sep 2024 11:05:13 -0400
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v19 22/33] key_protector: Add TPM2 Key Protector
To: Gary Lin <glin@suse.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>,
 Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Vladimir Serbinenko <phcoder@gmail.com>
References: <20240906091125.11570-1-glin@suse.com>
 <20240906091125.11570-23-glin@suse.com>
 <45528d55-0471-433f-804e-d0f4ee216f64@linux.ibm.com>
 <20240919074509.e6c34lmhlnod6yrq@GaryLaptop>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20240919074509.e6c34lmhlnod6yrq@GaryLaptop>
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: VnZa3Na6W8ocjj5KALEcZ245K-H8esei
X-Proofpoint-ORIG-GUID: B9kEqbh1qZ_EKktr9R1NXYZZ_l2U0zR7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.60.29
 definitions=2024-09-19_12,2024-09-19_01,2024-09-02_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0
 lowpriorityscore=0 suspectscore=0 mlxscore=0 mlxlogscore=540 bulkscore=0
 impostorscore=0 phishscore=0 priorityscore=1501 spamscore=0 clxscore=1015
 malwarescore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2408220000 definitions=main-2409190099
Received-SPF: pass client-ip=148.163.158.5; envelope-from=stefanb@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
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

CgpPbiA5LzE5LzI0IDM6NDUgQU0sIEdhcnkgTGluIHdyb3RlOgo+IE9uIFdlZCwgU2VwIDE4LCAy
MDI0IGF0IDExOjIyOjE2QU0gLTA0MDAsIFN0ZWZhbiBCZXJnZXIgd3JvdGU6Cj4+Cj4+Cgo+PiAg
ICAgKmhhbmRsZSA9IChUUE1fSEFORExFX3QpIG51bTsKPj4KPiBIb3cgYWJvdXQgdGhpcyBjaGFu
Z2U/Cj4gCj4gLSByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfT1VUX09GX1JBTkdFLCAiVmFs
dWUgJWx1IGlzIHRvbyBsYXJnZSB0byBiZSBhIFRQTSBoYW5kbGUsIFRQTSBoYW5kbGVzIGFyZSB1
bnNpZ25lZCAzMi1iaXQgaW50ZWdlcnMiLCBudW0pOwo+ICsgcmV0dXJuIGdydWJfZXJyb3IgKEdS
VUJfRVJSX09VVF9PRl9SQU5HRSwgIlZhbHVlICIgUFJJdUdSVUJfVUlOVDY0X1QgIiBpcyB0b28g
bGFyZ2UgdG8gYmUgYSBUUE0gaGFuZGxlLCBUUE0gaGFuZGxlcyBhcmUgdW5zaWduZWQgMzItYml0
IGludGVnZXJzIiwgbnVtKTsKPiAKVGhlcmUncyBhIG1pc3NpbmcgIiUiIGJ1dCBpdCB3b3JrcyBm
b3IgbWU6CisgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX09VVF9PRl9SQU5HRSwgIlZh
bHVlICUiIApQUkl1R1JVQl9VSU5UNjRfVCAiIGlzIHRvbyBsYXJnZSB0byBiZSBhIFRQTSBoYW5k
bGUsIFRQTSBoYW5kbGVzIGFyZSAKdW5zaWduZWQgMzItYml0IGludGVnZXJzIiwgbnVtKTsKCj4g
SGVyZSB3ZSB1c2UgdGhlIHR5cGUgbWFjcm8gdG8gY2hvb3NlIHRoZSBjb3JyZWN0IHR5cGUgc3Ry
aW5nIGZvcgo+ICdncnViX3VpbnQ2NF90JyB0byBhdm9pZCB0aGUgcG90ZW50aWFsIGNvbXBpbGVy
IGVycm9yLgo+IAo+IEdhcnkgTGluCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
