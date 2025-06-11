Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1A8C6C61DB2
	for <grub-devel@archiver.kernel.org>; Wed, 11 Jun 2025 03:29:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uPC9V-0000lY-8v; Tue, 10 Jun 2025 23:29:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uPC9R-0000lM-6v
 for grub-devel@gnu.org; Tue, 10 Jun 2025 23:29:21 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uPC9P-0003YL-3h
 for grub-devel@gnu.org; Tue, 10 Jun 2025 23:29:20 -0400
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 55AHO2bB020816;
 Wed, 11 Jun 2025 03:29:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=7awVb4
 Ldo5nPcNYhah63eA5k2VN0+0M6nyr3RC3p9JU=; b=kK3owFefZVvO7aNy/YmPn+
 fhv3U+qgLg0aATvYnEfteLCm+t4iFgsqbFVc5U88NVep73UmFwArjFoDIAbnt8ym
 1d0mZatRCcvm2YwHcWyBymMxR5sIxcFGaB+LevXiVd+GIEqhg1myYsKC55A/N99R
 MXaqn8P8yIm7NILpCdklIrkvLONb2zrkeYE7+q1ub8KuVMZA/w4zgyud0ADuaVrb
 rpYZ/MGjc7vdkcWR22UDmAWczayKTYDTwnwD4p2X4JjJ60T6O0U29kUUtg2qjGm5
 6tD0nqpzlGmdu6Lv/cvca1c5HJg5gh/xumT0nLoindCLheleDFNWJ/CCJxpF7ajA
 ==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 474bup22bv-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 11 Jun 2025 03:29:16 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 55B2EIvc019608;
 Wed, 11 Jun 2025 03:29:16 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4752f2de0j-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 11 Jun 2025 03:29:16 +0000
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com
 [10.241.53.105])
 by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 55B3TF5049480142
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 11 Jun 2025 03:29:15 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 49CC55805E;
 Wed, 11 Jun 2025 03:29:15 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id F007958059;
 Wed, 11 Jun 2025 03:29:14 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 11 Jun 2025 03:29:14 +0000 (GMT)
MIME-Version: 1.0
Date: Wed, 11 Jun 2025 08:59:14 +0530
From: sudhakar <sudhakar@linux.ibm.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 mchang@suse.com, patrick.colp@oracle.com, Stefan Berger
 <stefanb@linux.ibm.com>
Subject: Re: [PATCH 1/3] grub-protect: Fix the hash algorithm of PCR digest
In-Reply-To: <20250609074620.10129-2-glin@suse.com>
References: <20250609074620.10129-1-glin@suse.com>
 <20250609074620.10129-2-glin@suse.com>
Message-ID: <2e8928e3e4216433566ae7a09799e3bc@linux.ibm.com>
X-Sender: sudhakar@linux.ibm.com
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=H4Hbw/Yi c=1 sm=1 tr=0 ts=6848f80d cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=kj9zAlcOel0A:10 a=6IFa9wvqVegA:10 a=NEAV23lmAAAA:8 a=iox4zFpeAAAA:8
 a=VnNF1IyMAAAA:8 a=LBxvERZBI8H7Pwv-sU0A:9
 a=CjuIK1q_8ugA:10 a=WzC6qhA0u3u7Ye7llzcV:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNjExMDAyOCBTYWx0ZWRfX1cTPv1aEl6Ft
 AARJM32AtEx1cwVqkOwgrC/Nq2l4CYr7kGLN0065qAYVqPgL93V3moAAx7Gt/d5AZw8itZEaXAr
 aOCTupB8iE3tPsAKvQPZw2KGMLylNLYH+gemnVPObBzjAhuGucGP9ok5xqAsufFJQ+Rf7cVPtNs
 DmFVY+bHZHRncR8NbqQwKsFweRcXQRoEUr6d9ze3NPRaBL2MYwg9W0Y2NQDR3nO8b2ewZMhLs9X
 30jooU98atsuWrdi6OqQbeiHDaAhQFIzwIR9FjP3MHPrNCux/TxE5aL/lxKmQT5yXSSlA4Ay/tf
 ZzpIGXidwAjTpyN18aqSPULeND+fbImklVojaRf+dCQlMVhMt8h3qovP20xHWu+ISb5cYn6awoE
 JEiYzYuXChVrUrwgTAc3Q2dHmXuEcaWcntkXcKlAiZXlFolH1w3mT1xnodG0PWdyNd0nhZ2U
X-Proofpoint-GUID: izJagafMkaVtYLmKkZFFwh5NMkKaClyH
X-Proofpoint-ORIG-GUID: izJagafMkaVtYLmKkZFFwh5NMkKaClyH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-06-11_01,2025-06-10_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0
 mlxlogscore=828 phishscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0
 clxscore=1011 adultscore=0 priorityscore=1501 malwarescore=0 mlxscore=0
 impostorscore=0 classifier=spam authscore=0 authtc=n/a authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2505280000
 definitions=main-2506110028
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

T24gMjAyNS0wNi0wOSAxMzoxNiwgR2FyeSBMaW4gdmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4gRm9y
ICJ0cG0yX2tleV9wcm90ZWN0b3IiIGFuZCAiZ3J1Yi1wcm90ZWN0IiwgJ1NIQTI1NicgaXMgY2hv
c2VuIGFzIHRoZQo+IGhhc2ggYWxnb3JpdGhtIGZvciB0aGUgVFBNIHNlc3Npb24uIEhvd2V2ZXIs
IGdydWItcHJvdGVjdCBtaXN0YWtlbmx5Cj4gdXNlZCB0aGUgaGFzaCBhbGdvcml0aG0gb2YgdGhl
IFBDUiBiYW5rIHRvIGNhbGN1bGF0ZSBQQ1IgZGlnZXN0LiBJZiB0aGUKPiB1c2VyIGNob3NlIGEg
UENSIGJhbmsgb3RoZXIgdGhhbiAnU0hBMjU2IiwgImdydWItcHJvdGVjdCIgY3JlYXRlZCBhCj4g
bm9uLVNIQTI1NiBQQ1IgZGlnZXN0IHRvIHNlYWwgdGhlIGtleS4gQnV0LCAidHBtMl9rZXlfcHJv
dGVjdG9yIiAKPiBleHBlY3RzCj4gYSBTSEEyNTYgUENSIGRpZ2VzdCB0byB0aGUgVFBNIHVuc2Vh
bGluZyBzZXNzaW9uLCBzbyBpdCB3b3VsZCBmYWlsIGR1ZQo+IHRvIGRpZ2VzdCBtaXNtYXRjaC4K
PiAKPiBUaGlzIGNvbW1pdCBmaXhlcyB0aGUgaGFzaCBhbGdvcml0aG0gb2YgUENSIGRpZ2VzdCBp
biBncnViLXByb3RlY3QgdG8KPiBhdm9pZCB0aGUgcG90ZW50aWFsIHVuc2VhbGluZyBmYWlsdXJl
Lgo+IAo+IFJlZjogaHR0cHM6Ly9naXRodWIuY29tL2xjcC9ncnViMi9pc3N1ZXMvNAo+IAo+IFNp
Z25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgoKUmV2aWV3ZWQtYnk6IFN1ZGhh
a2FyIEt1cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4KCj4gLS0tCj4gIHV0aWwvZ3J1
Yi1wcm90ZWN0LmMgfCAyICstCj4gIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBk
ZWxldGlvbigtKQo+IAo+IGRpZmYgLS1naXQgYS91dGlsL2dydWItcHJvdGVjdC5jIGIvdXRpbC9n
cnViLXByb3RlY3QuYwo+IGluZGV4IDQwZDRhM2ZjNS4uZDUzYzI1NzJkIDEwMDY0NAo+IC0tLSBh
L3V0aWwvZ3J1Yi1wcm90ZWN0LmMKPiArKysgYi91dGlsL2dydWItcHJvdGVjdC5jCj4gQEAgLTQ4
Myw3ICs0ODMsNyBAQCBwcm90ZWN0X3RwbTJfZ2V0X3BvbGljeV9kaWdlc3QgKHByb3RlY3RfYXJn
c190Cj4gKmFyZ3MsIFRQTTJCX0RJR0VTVF90ICpkaWdlc3QpCj4gICAgICB9Cj4gICAgcGNyX2Nv
bmNhdC5zaXplID0gcGNyX2NvbmNhdF9sZW47Cj4gCj4gLSAgcmMgPSBncnViX3RwbTJfaGFzaCAo
TlVMTCwgJnBjcl9jb25jYXQsIGFyZ3MtPnRwbTJfYmFuaywKPiBUUE1fUkhfTlVMTCwgJnBjcl9k
aWdlc3QsIE5VTEwsIE5VTEwpOwo+ICsgIHJjID0gZ3J1Yl90cG0yX2hhc2ggKE5VTEwsICZwY3Jf
Y29uY2F0LCBUUE1fQUxHX1NIQTI1NiwKPiBUUE1fUkhfTlVMTCwgJnBjcl9kaWdlc3QsIE5VTEws
IE5VTEwpOwo+ICAgIGlmIChyYyAhPSBUUE1fUkNfU1VDQ0VTUykKPiAgICAgIHsKPiAgICAgICAg
ZnByaW50ZiAoc3RkZXJyLCAiRmFpbGVkIHRvIGdlbmVyYXRlIFBDUiBkaWdlc3QgKFRQTTJfSGFz
aDoKPiAweCV4KVxuIiwgcmMpOwoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0
dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
