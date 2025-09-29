Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D677ECAC5B5
	for <grub-devel@archiver.kernel.org>; Mon, 29 Sep 2025 12:19:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v3Cpu-0000Kr-FI; Mon, 29 Sep 2025 08:18:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ssrish@linux.ibm.com>)
 id 1v3Cpo-0000K5-8s
 for grub-devel@gnu.org; Mon, 29 Sep 2025 08:18:29 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ssrish@linux.ibm.com>)
 id 1v3Cpd-0006MD-46
 for grub-devel@gnu.org; Mon, 29 Sep 2025 08:18:27 -0400
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 58T2iCJB006384;
 Mon, 29 Sep 2025 12:18:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=HgTega
 EzFowCPt8y2qrqpJ8h6najUkKt0Xb4Xmy8d9U=; b=KkOU6dtjekImmc9nU81vKL
 Kiqib+Dvh1G6OpJIyfwTdTKY0Z9h5Zc6BAgjm2y42j499niKOwSbgsNUy4kC4MeE
 ZI5wBVUGwpUf0l9MVKkNBAo6mDUC3TCtuFQzq0ppnO+JE2vt0Js3CJ7vRsTf0I/h
 RHcrVw82OSGIqhMOl0spW1jnJ87q+05RORTQIxhTe5bvrCFsihobFXLYavdNLA0t
 2dVnmIiNCrwfGu5xWJ8gH3tgdRMe/US8yCrW8OC0bLNtPK9D0HTsOtYIjZ/l1sIs
 VYq3fygcdy5/xRp40ADkctYmGe8k18wsB25CrjnX1CJF57UfKWAP0cJHLzcZJ9Vg
 ==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 49e7e725er-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 29 Sep 2025 12:18:08 +0000 (GMT)
Received: from m0360083.ppops.net (m0360083.ppops.net [127.0.0.1])
 by pps.reinject (8.18.1.12/8.18.0.8) with ESMTP id 58TCI7I4017188;
 Mon, 29 Sep 2025 12:18:07 GMT
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 49e7e725ep-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 29 Sep 2025 12:18:07 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 58TCCioW020064;
 Mon, 29 Sep 2025 12:18:06 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 49et8rx571-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 29 Sep 2025 12:18:06 +0000
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com
 [10.39.53.228])
 by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 58TCI52r16122552
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 29 Sep 2025 12:18:05 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 3B7B358065;
 Mon, 29 Sep 2025 12:18:05 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 1060D5804B;
 Mon, 29 Sep 2025 12:18:02 +0000 (GMT)
Received: from [9.39.17.35] (unknown [9.39.17.35])
 by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 29 Sep 2025 12:18:01 +0000 (GMT)
Message-ID: <69ff9468-42bc-4a9c-8046-2c47ef46a572@linux.ibm.com>
Date: Mon, 29 Sep 2025 17:47:59 +0530
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] command/extcmd: perform explicit NULL check in both
 the unregister helpers
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <dkiper@net-space.pl>
Cc: daniel.kiper@oracle.com, phcoder@gmail.com, sudhakar@linux.ibm.com,
 stefanb@linux.ibm.com, nayna@linux.ibm.com, sridharm@linux.ibm.com
References: <20250922060246.119796-1-ssrish@linux.ibm.com>
 <20250929115501.vzyk5662auhuwedf@tomti.i.net-space.pl>
Content-Language: en-US
From: Srish Srinivasan <ssrish@linux.ibm.com>
In-Reply-To: <20250929115501.vzyk5662auhuwedf@tomti.i.net-space.pl>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: 49wk4qqPYJL9ceDZsJL72_ZwKUH8cXdZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwOTI3MDAyMCBTYWx0ZWRfX4fF3nNF6OUQz
 qpM4kgt4e0GDHdOdPwycTRc+rw2SEUBIaFJGE8kqR7IwVTOmnFH7WoEcewaj2+6+aD6WdhT2Vcq
 rb3LgSf8aXFATE0lkfdiPhnpPVFtFsQfuvaEnS1upJTWSZAeKHgeAOjAzrMeQt/EKi8F/MD4JzP
 GZYN/+H7ePwQ+zxCkUXmUz/vfZphw/zwGSgE6Rv9nti1JzJyn2FYO6RKPxtYDb6f+3n7FDLcZHr
 eaXBJj7Owrj/MKjvcj8woogsrCCBrbrjhf/nVEWMKyrz8V538xe6NW/3xbe1z/hCP2DGlF3EAR/
 tw3VCS6UhmB8oIuBHHpcf1I6Pm6vVM3eVRZPWd+PVJhhSE4+wfQO2A6A1JviZNB+pAFt/CGJIqS
 0ioii8wCMK4agv9yPHr+cNIKC15lEQ==
X-Proofpoint-GUID: WPGVG2hhAtssWmJ75ZsxNBM5uGm9zJIx
X-Authority-Analysis: v=2.4 cv=Jvj8bc4C c=1 sm=1 tr=0 ts=68da7900 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=yJojWOMRYYMA:10 a=mDV3o1hIAAAA:8 a=VnNF1IyMAAAA:8
 a=yPCof4ZbAAAA:8 a=o09UBsPsRsLL9kNof3oA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=UpxETvnseFsA:10 a=PR-w2hdnMpgA:10 a=mSMI6dOqfSoA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-09-29_04,2025-09-29_02,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 phishscore=0 bulkscore=0 clxscore=1011 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2509150000
 definitions=main-2509270020
Received-SPF: pass client-ip=148.163.156.1; envelope-from=ssrish@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -23
X-Spam_score: -2.4
X-Spam_bar: --
X-Spam_report: (-2.4 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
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

Ck9uIDkvMjkvMjUgNToyNSBQTSwgRGFuaWVsIEtpcGVyIHdyb3RlOgo+IE9uIE1vbiwgU2VwIDIy
LCAyMDI1IGF0IDExOjMyOjQ2QU0gKzA1MzAsIFNyaXNoIFNyaW5pdmFzYW4gd3JvdGU6Cj4+IER1
cmluZyBjb21tYW5kIHJlZ2lzdHJhdGlvbiwgZ3J1Yl9yZWdpc3Rlcl9jb21tYW5kX3ByaW8KPj4g
cmV0dXJucyBhIDAgd2hlbiB0aGVyZSBpcyBhIGZhaWx1cmUgaW4gbWVtb3J5IGFsbG9jYXRpb24u
Cj4+IEluIHN1Y2ggYSBzaXR1YXRpb24sIGNhbGxzIHRvIGdydWJfdW5yZWdpc3Rlcl97Y29tbWFu
ZCgpLAo+PiBleHRjbWQoKX0gZHVyaW5nIGNvbW1hbmQgdW5yZWdpc3RyYXRpb24gd2lsbCByZXN1
bHQgaW4KPj4gZGVyZWZlcmVuY2luZyBhIE5VTEwgcG9pbnRlci4KPj4KPj4gUGVyZm9ybSBleHBs
aWNpdCBOVUxMIGNoZWNrIGluIGJvdGggdGhlIHVucmVnaXN0ZXIgaGVscGVycyB0bwo+PiBwcmV2
ZW50IHVuZGVmaW5lZCBiZWhhdmlvdXIgZHVlIHRvIGEgTlVMTCBwb2ludGVyIGRlcmVmZXJlbmNl
Lgo+Pgo+PiBTaWduZWQtb2ZmLWJ5OiBTcmlzaCBTcmluaXZhc2FuIDxzc3Jpc2hAbGludXguaWJt
LmNvbT4KPj4gUmV2aWV3ZWQtYnk6IFN1ZGhha2FyIEt1cHB1c2FteSA8c3VkaGFrYXJAbGludXgu
aWJtLmNvbT4KPj4gUmV2aWV3ZWQtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGludXguaWJt
LmNvbT4KPiBQYXRjaCBMR1RNIHRvIG1lIGJ1dCBpdCBkb2VzIG5vdCBzZWVtIHRvIGJlIHBvc3Rl
ZCBlYXJsaWVyIHRvIHRoZQo+IGdydWItZGV2ZWwuIFNvLCBJIGNhbm5vdCBhY2NlcHQgU3VkaGFr
YXIncyBhbmQgU3RlZmFuJ3MgUkJzIHVudGlsIHRoZXkKPiBhcmUgY29uZmlybWVkIGhlcmUuCj4K
PiBUaG91Z2ggUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5j
b20+Li4uCj4KPiBEYW5pZWwKSGkgRGFuaWVsLAp0aGFuayB5b3UgZm9yIHRoZSByZXZpZXdlZC1i
eS4KCkFuZCwgaGVyZSBhcmUgdGhlIGxpbmtzIHRvIHYyIGZvciB0aGUgc2FtZSBwYXRjaCB3aGVy
ZSBJIGdvdCByZXZpZXdzIApmcm9tIFN1ZGhha2FyIGFuZCBTdGVmYW4uCgogwqBTdWRoYWthcidz
IHJldmlld2VkLWJ5OiAKaHR0cHM6Ly9saXN0cy5nbnUub3JnL2FyY2hpdmUvaHRtbC9ncnViLWRl
dmVsLzIwMjUtMDkvbXNnMDAwODcuaHRtbAogwqBTdGVmYW4ncyByZXZpZXdlZC1ieTogCmh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9hcmNoaXZlL2h0bWwvZ3J1Yi1kZXZlbC8yMDI1LTA5L21zZzAwMTEz
Lmh0bWwKCkFuZCwgaGVyZSBpcyB0aGUgbGluayB0byB2MSBmb3IgdGhlIHNhbWUgcGF0Y2gganVz
dCBmb3IgeW91ciByZWZlcmVuY2UuCgogwqBodHRwczovL2xpc3RzLmdudS5vcmcvYXJjaGl2ZS9o
dG1sL2dydWItZGV2ZWwvMjAyNS0wOS9tc2cwMDA3Mi5odG1sCgpIb3BlIHRoaXMgaGVscHMuClRo
YW5rIFlvdS4KPgo+IF9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCj4gR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKPiBHcnViLWRldmVsQGdudS5vcmcKPiBodHRw
czovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
