Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B6874C5AE59
	for <grub-devel@archiver.kernel.org>; Tue,  3 Jun 2025 06:04:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uMKkE-00084o-89; Tue, 03 Jun 2025 02:03:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1uMKkC-00084Y-EU
 for grub-devel@gnu.org; Tue, 03 Jun 2025 02:03:28 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1uMKkA-0008P7-IM
 for grub-devel@gnu.org; Tue, 03 Jun 2025 02:03:28 -0400
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 552HX3ZC032467;
 Tue, 3 Jun 2025 06:03:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=2CNM1R
 O7oFPPmz9zKgKTLdAULMyu794r6lpFqH4cP8A=; b=QoRilZ727AtXTaCxhiZ8Yh
 LlAzRDmTfaMUMnfkw331WTlwsoF4e2uMaxObEQg5xD8H4zQZKrxmaheSZJnbcsDs
 et2qwDGCfQai3JpjguPaJfN3POg4djDT15agV8olGJMo0KAdUer9OPLyjXA1dEXW
 OsiwBcGKB17Syf+ZWTf28ZP1J/2APs9/csvDARsqHBFFbQP0XqYpD15EohufTT+v
 YAhZdGdANTVoGxH9YNQptjEcMKrfeOa0tKjJ6oOyRL2lIa6B6ywisn8tTrwrkKnO
 aj/69nXXVnRgEnIgobRF0dExl3R/y3OijKgYPclEF7V0sKh3T3oOAEkiPP0qWNbw
 ==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 471gf02evj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 03 Jun 2025 06:03:24 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 55359SDL012508;
 Tue, 3 Jun 2025 06:03:23 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 470et293vc-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 03 Jun 2025 06:03:23 +0000
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com
 [10.39.53.233])
 by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 55363Lg351904964
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 3 Jun 2025 06:03:21 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 4ADE458054;
 Tue,  3 Jun 2025 06:03:21 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id CE51A5803F;
 Tue,  3 Jun 2025 06:03:20 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Tue,  3 Jun 2025 06:03:20 +0000 (GMT)
MIME-Version: 1.0
Date: Tue, 03 Jun 2025 11:33:20 +0530
From: Avnish Chouhan <avnish@linux.ibm.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, brking@linux.ibm.com, meghanaprakash@in.ibm.com
Subject: Re: [PATCH v2] ieee1275: support added for multiple nvme bootpaths
In-Reply-To: <20250529162240.i66eevvrvtyv2qd7@tomti.i.net-space.pl>
References: <20250519110434.28686-1-avnish@linux.ibm.com>
 <20250526193053.7vk2abhrzvwhd5bv@tomti.i.net-space.pl>
 <edf8e532f0fde0b07e915f3b1cdc04cd@linux.ibm.com>
 <20250528175620.mqiom7twky6gha2f@tomti.i.net-space.pl>
 <d406cf0e8c37e91e367882659722df22@linux.ibm.com>
 <20250529162240.i66eevvrvtyv2qd7@tomti.i.net-space.pl>
Message-ID: <ab9b5e6bd9bcc3a18e8e7cf033fa945b@linux.ibm.com>
X-Sender: avnish@linux.ibm.com
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: vAqmB8Z8ER218P-0B0cCADscvy4-3Pj1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNjAzMDA1MCBTYWx0ZWRfXwEk5W577XrZ1
 Vln1NH1lb7MI8E0sZBgGQKeH7VfKIB32esrU+NLerbIeDFE/sPQi/qhExZmifliLi7VkqjoRhq4
 AfjHDMd1ZPIA8cL9eK7tgxxl7qb6sCvbYYQ8z2A12r7xrR+K5lLr3ZZ6TItkwmTAOXQriiDEtqm
 y0dfYzcoRcB/5CV+6ptwZfYxSXnOdF41FtUTOClF4Vb1nXe/3y5emhTpo5Av87RhimxOFWuLRKl
 e7YwV7dPLetGazYmGbv8o+d0WmI6vktRUnCnydbYOaBWNet1+5u0rcQNyoME6OFBishZl8k2zrj
 wabat/s/KrpsokEVih8BBRjid2NowNWIt4C36TyFNMy5TVLTnsgkZv0rJSh+Izjjl8yanHkitUL
 xf0PKlFLllhaoZ0fCVyT5ataEfb3gZRkuJ4Q9YYvh/j9JjknueEn+IraQAqjw4slcnTp/vLo
X-Proofpoint-ORIG-GUID: vAqmB8Z8ER218P-0B0cCADscvy4-3Pj1
X-Authority-Analysis: v=2.4 cv=c+WrQQ9l c=1 sm=1 tr=0 ts=683e902c cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=6IFa9wvqVegA:10 a=BYSaLWZdOUdhRH7Xs9gA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-06-03_01,2025-06-02_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 mlxscore=0 spamscore=0
 priorityscore=1501 mlxlogscore=636 phishscore=0 adultscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 suspectscore=0 bulkscore=0
 impostorscore=0 classifier=spam authscore=0 authtc=n/a authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2505280000
 definitions=main-2506030050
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

SGkgRGFuaWVsLAoKWWVzLCB5b3UgYXJlIGNvcnJlY3QuIEknbGwgZG8gdGhlIGNoYW5nZSBhcyBz
dWdnZXN0ZWQuClRoYW5rIHlvdSEKClJlZ2FyZHMsCkF2bmlzaCBDaG91aGFuCgpPbiAyMDI1LTA1
LTI5IDIxOjUyLCBEYW5pZWwgS2lwZXIgd3JvdGU6Cj4gSGkgQXZuaXNoLAo+IAo+IE9uIFRodSwg
TWF5IDI5LCAyMDI1IGF0IDExOjU5OjI3QU0gKzA1MzAsIEF2bmlzaCBDaG91aGFuIHdyb3RlOgo+
PiBIaSBEYW5pZWwsCj4+IAo+PiBJIGJlbGlldmUgd2UgbmVlZCB0aGlzIGNoYW5nZS4gV2UgYXJl
IHVzaW5nIHRoaXMgZnVuY3Rpb24KPj4gIm9mX3BhdGhfZ2V0X252bWVfbnNpZCIgaW4gdGhlIHBh
dGNoIHdoaWNoIGlzIGRlZmluZWQgaW4gb3RoZXIgZmlsZSwgCj4+IGFuZAo+PiB0aGlzICJvZl9w
YXRoX2dldF9udm1lX25zaWQiIGNhbGxzIHRoZSBmdW5jdGlvbgo+PiAiYmxvY2tfZGV2aWNlX2dl
dF9zeXNmc19wYXRoX2FuZF9saW5rIi4gSWYgd2UgZG9uJ3QgZGVmaW5lIHRoaXMgaW4gdGhlCj4+
IGhlYWRlciBmaWxlLCB3ZSBnZXQgdGhpcyBlcnJvciBiZWxvdy4KPj4gVGhhbmsgeW91IQo+PiAK
Pj4gKioqKioKPj4gCj4+IEluIGZpbGUgaW5jbHVkZWQgZnJvbSBncnViLWNvcmUvb3NkZXAvb2Zw
YXRoLmM6MjoKPj4gZ3J1Yi1jb3JlL29zZGVwL2xpbnV4L29mcGF0aC5jOjIyODoxOiBlcnJvcjog
bm8gcHJldmlvdXMgcHJvdG90eXBlIGZvcgo+PiDigJhibG9ja19kZXZpY2VfZ2V0X3N5c2ZzX3Bh
dGhfYW5kX2xpbmvigJkgWy1XZXJyb3I9bWlzc2luZy1wcm90b3R5cGVzXQo+PiAgIDIyOCB8IGJs
b2NrX2RldmljZV9nZXRfc3lzZnNfcGF0aF9hbmRfbGluayhjb25zdCBjaGFyICpkZXZpY2Vub2Rl
KQo+PiAgICAgICB8IF5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fgo+IAo+IElm
IHlvdSBkcm9wIGJvdGggY2hhbmdlcyB0aGVuIGV2ZXJ5dGhpbmcgc2hvdWxkIGJlIE9LLgo+IAo+
IERhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
