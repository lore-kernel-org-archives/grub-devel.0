Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id ED88EC5B552
	for <grub-devel@archiver.kernel.org>; Tue, 10 Jun 2025 19:02:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uP4EZ-0001pC-0L; Tue, 10 Jun 2025 15:02:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1uP4EV-0001oa-OC
 for grub-devel@gnu.org; Tue, 10 Jun 2025 15:02:03 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1uP4ES-0000eu-Pe
 for grub-devel@gnu.org; Tue, 10 Jun 2025 15:02:03 -0400
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 55AB093q032758;
 Tue, 10 Jun 2025 19:01:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=urJ31f
 QR3UmmhupUv1MmZ9LZItDKzs8GmA92mDFzNzw=; b=e4ai5n8afK+gBG45pdby51
 DszMttjhxCvlqyHjVsCq+ljhQg/GaTIJrn8TrbXcQwZOLLoxLbhQwNd5TKTM/Z/P
 NRetk+SKL5L9vY2yiroNJFQc81xatYyiD4UJW5cmE8UBX7WTRaXlh9vWiWhdbKPQ
 atusB4eOnfgN3zUWY6NMCEHsmXPqtMWN1oxCB7ubt4R1V6GAc14jsMRKTNF8kUAS
 381JdRt9VV0ItJ11TdoYJvI2aTdXPClacbg/78vLqmLP2yjo08Zp2DLe/YwLxER6
 XJv0ULFjYCtVmEXcGfcMZ0Adbobl6eNohqcwhRITmw5SzxUjwwLJpCpWwqETtwMg
 ==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4769wymx3b-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 10 Jun 2025 19:01:55 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 55AH6U6N027927;
 Tue, 10 Jun 2025 19:01:54 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 47518mbutk-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 10 Jun 2025 19:01:54 +0000
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com
 [10.241.53.100])
 by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 55AJ1s0928705286
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 10 Jun 2025 19:01:54 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id B937B58065;
 Tue, 10 Jun 2025 19:01:53 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id B46725805D;
 Tue, 10 Jun 2025 19:01:48 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 10 Jun 2025 19:01:48 +0000 (GMT)
Message-ID: <e7e54c2a-2df4-44d0-8a10-df20067114f5@linux.ibm.com>
Date: Tue, 10 Jun 2025 15:01:48 -0400
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] grub-protect: Fix the hash algorithm of PCR digest
To: Gary Lin <glin@suse.com>, The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, mchang@suse.com,
 patrick.colp@oracle.com
References: <20250609074620.10129-1-glin@suse.com>
 <20250609074620.10129-2-glin@suse.com>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20250609074620.10129-2-glin@suse.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: 09BELwtfRSpXIhBXZvc0gDBARUjreeG4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNjEwMDE1MyBTYWx0ZWRfX0rkPBjccXn3w
 v7vnDRTLUCtr2DwbQqTnctOYDRipdUNX58Dx6S/QlBq0Fzg/CcbaLy/HgtRFMpuyMrzdjPQNMJ3
 uKHEeuDnrMQ+6pv9KGOiFNHciSG2PCrfZMkLqvneeKXE1Yp4Ptdn0bJCR/BbWQmpeZ+hj5Lo493
 1UnjRMaraBPm0zgC1Hy/FCpL6Nf6apReFuguTB5xDLVBdJKwzbtMJDvo0IOmouTHskZXjKTRUV6
 PYotv8lCdECkef1+CwH/lQ0/VYQLJhzgKLb5rr6zaDvfyJDYedCF8W+Wv7BHf2RouDbPF06gK9r
 5uUHpGk3T+EyWBwb/HEMQdJFsvFcymDFcQ1uEN1TVPV+wSmyGgGZeqs1idpvdL/xbgsTEEpGmM/
 LDg7AJxcioL7pabo+yx1tIDyWp3xuQyBa6lswxYf1uWvvi+/BTbUAZzazApdalzD75ZqbWqs
X-Authority-Analysis: v=2.4 cv=YKGfyQGx c=1 sm=1 tr=0 ts=68488124 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=6IFa9wvqVegA:10 a=NEAV23lmAAAA:8 a=iox4zFpeAAAA:8
 a=VnNF1IyMAAAA:8 a=M4kwr2NZrzgub_nfZZ8A:9
 a=QEXdDO2ut3YA:10 a=WzC6qhA0u3u7Ye7llzcV:22
X-Proofpoint-GUID: 09BELwtfRSpXIhBXZvc0gDBARUjreeG4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-06-10_09,2025-06-10_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1011
 malwarescore=0 bulkscore=0 priorityscore=1501 phishscore=0 mlxscore=0
 lowpriorityscore=0 impostorscore=0 adultscore=0 mlxlogscore=911
 suspectscore=0 classifier=spam authscore=0 authtc=n/a authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2505280000
 definitions=main-2506100153
Received-SPF: pass client-ip=148.163.156.1; envelope-from=stefanb@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

CgpPbiA2LzkvMjUgMzo0NiBBTSwgR2FyeSBMaW4gd3JvdGU6Cj4gRm9yICJ0cG0yX2tleV9wcm90
ZWN0b3IiIGFuZCAiZ3J1Yi1wcm90ZWN0IiwgJ1NIQTI1NicgaXMgY2hvc2VuIGFzIHRoZQo+IGhh
c2ggYWxnb3JpdGhtIGZvciB0aGUgVFBNIHNlc3Npb24uIEhvd2V2ZXIsIGdydWItcHJvdGVjdCBt
aXN0YWtlbmx5Cj4gdXNlZCB0aGUgaGFzaCBhbGdvcml0aG0gb2YgdGhlIFBDUiBiYW5rIHRvIGNh
bGN1bGF0ZSBQQ1IgZGlnZXN0LiBJZiB0aGUKPiB1c2VyIGNob3NlIGEgUENSIGJhbmsgb3RoZXIg
dGhhbiAnU0hBMjU2IiwgImdydWItcHJvdGVjdCIgY3JlYXRlZCBhCj4gbm9uLVNIQTI1NiBQQ1Ig
ZGlnZXN0IHRvIHNlYWwgdGhlIGtleS4gQnV0LCAidHBtMl9rZXlfcHJvdGVjdG9yIiBleHBlY3Rz
Cj4gYSBTSEEyNTYgUENSIGRpZ2VzdCB0byB0aGUgVFBNIHVuc2VhbGluZyBzZXNzaW9uLCBzbyBp
dCB3b3VsZCBmYWlsIGR1ZQo+IHRvIGRpZ2VzdCBtaXNtYXRjaC4KPiAKPiBUaGlzIGNvbW1pdCBm
aXhlcyB0aGUgaGFzaCBhbGdvcml0aG0gb2YgUENSIGRpZ2VzdCBpbiBncnViLXByb3RlY3QgdG8K
PiBhdm9pZCB0aGUgcG90ZW50aWFsIHVuc2VhbGluZyBmYWlsdXJlLgo+IAo+IFJlZjogaHR0cHM6
Ly9naXRodWIuY29tL2xjcC9ncnViMi9pc3N1ZXMvNAo+IAo+IFNpZ25lZC1vZmYtYnk6IEdhcnkg
TGluIDxnbGluQHN1c2UuY29tPgpSZXZpZXdlZC1ieTogU3RlZmFuIEJlcmdlciA8c3RlZmFuYkBs
aW51eC5pYm0uY29tPgoKCj4gLS0tCj4gICB1dGlsL2dydWItcHJvdGVjdC5jIHwgMiArLQo+ICAg
MSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCj4gCj4gZGlmZiAt
LWdpdCBhL3V0aWwvZ3J1Yi1wcm90ZWN0LmMgYi91dGlsL2dydWItcHJvdGVjdC5jCj4gaW5kZXgg
NDBkNGEzZmM1Li5kNTNjMjU3MmQgMTAwNjQ0Cj4gLS0tIGEvdXRpbC9ncnViLXByb3RlY3QuYwo+
ICsrKyBiL3V0aWwvZ3J1Yi1wcm90ZWN0LmMKPiBAQCAtNDgzLDcgKzQ4Myw3IEBAIHByb3RlY3Rf
dHBtMl9nZXRfcG9saWN5X2RpZ2VzdCAocHJvdGVjdF9hcmdzX3QgKmFyZ3MsIFRQTTJCX0RJR0VT
VF90ICpkaWdlc3QpCj4gICAgICAgfQo+ICAgICBwY3JfY29uY2F0LnNpemUgPSBwY3JfY29uY2F0
X2xlbjsKPiAgIAo+IC0gIHJjID0gZ3J1Yl90cG0yX2hhc2ggKE5VTEwsICZwY3JfY29uY2F0LCBh
cmdzLT50cG0yX2JhbmssIFRQTV9SSF9OVUxMLCAmcGNyX2RpZ2VzdCwgTlVMTCwgTlVMTCk7Cj4g
KyAgcmMgPSBncnViX3RwbTJfaGFzaCAoTlVMTCwgJnBjcl9jb25jYXQsIFRQTV9BTEdfU0hBMjU2
LCBUUE1fUkhfTlVMTCwgJnBjcl9kaWdlc3QsIE5VTEwsIE5VTEwpOwo+ICAgICBpZiAocmMgIT0g
VFBNX1JDX1NVQ0NFU1MpCj4gICAgICAgewo+ICAgICAgICAgZnByaW50ZiAoc3RkZXJyLCAiRmFp
bGVkIHRvIGdlbmVyYXRlIFBDUiBkaWdlc3QgKFRQTTJfSGFzaDogMHgleClcbiIsIHJjKTsKCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVs
IG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21h
aWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
