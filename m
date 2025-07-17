Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 86B2CC83F1A
	for <grub-devel@archiver.kernel.org>; Thu, 17 Jul 2025 07:32:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ucJ5r-0006Cx-UK; Thu, 17 Jul 2025 03:31:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1ucJ5G-00066T-5i
 for grub-devel@gnu.org; Thu, 17 Jul 2025 03:31:20 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1ucJ58-0001S0-DM
 for grub-devel@gnu.org; Thu, 17 Jul 2025 03:31:10 -0400
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 56H5qE4t007702;
 Thu, 17 Jul 2025 07:31:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=Am+Lco
 KZL1AzYrZcaQ0xe0dgnnemNB/w3Qo45ucKko0=; b=a2m9ubc33MKl32a8ng031P
 f7RM4bae5VMzGHQIYYsQBsgc/bvRls3RtineuxW50MUMsXYeddRAPGYV3SQdIUlg
 ZKNjfurgk94t5zhMzJ4bCc3t2OKjP2GrKxblVxeiMmdP62M/5o7934535QeHJ13u
 sKHahI1yV+YEQk0dqIhsE3vn/cgeCahSJmDnMQMhH606B/QMZF+2caAGV8DiZSKN
 L2+WjjDDlBQU5QSDEE2MKYDlte4loIWrUDbKvHojsLMdBSHk76FucFxdA26Ud/oC
 Rev55POktnwDr2Ez4jwbvi4C4gCr32EdtmyRmz2byAbwnS6ld9li1ty+245i0HDw
 ==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 47vdfmvd1f-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 17 Jul 2025 07:31:01 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 56H3kVRu025979;
 Thu, 17 Jul 2025 07:31:00 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 47v31pu6tu-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 17 Jul 2025 07:31:00 +0000
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 56H7UwXj24248930
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 17 Jul 2025 07:30:58 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 26EB32004D;
 Thu, 17 Jul 2025 07:30:58 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id B428B20040;
 Thu, 17 Jul 2025 07:30:56 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.124.219.74])
 by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Thu, 17 Jul 2025 07:30:55 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3826.600.51.1.1\))
Subject: Re: [PATCH v2 5/7] tss2: Implement grub_tcg2_cap_pcr() for EMU
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <20250715053634.20799-6-glin@suse.com>
Date: Thu, 17 Jul 2025 13:00:43 +0530
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>
Message-Id: <12E85DDC-8DF1-4A24-9C36-92DFBA69AEFF@linux.ibm.com>
References: <20250715053634.20799-1-glin@suse.com>
 <20250715053634.20799-6-glin@suse.com>
To: Gary Lin <glin@suse.com>
X-Mailer: Apple Mail (2.3826.600.51.1.1)
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: umuNrGxrp3xZ0a06Lxe3AqREy6AlQNxK
X-Authority-Analysis: v=2.4 cv=JOI7s9Kb c=1 sm=1 tr=0 ts=6878a6b5 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=Wb1JkmetP80A:10 a=iox4zFpeAAAA:8 a=VnNF1IyMAAAA:8
 a=hv7iDWjCzILRIBUL1XYA:9 a=QEXdDO2ut3YA:10
 a=WzC6qhA0u3u7Ye7llzcV:22
X-Proofpoint-ORIG-GUID: umuNrGxrp3xZ0a06Lxe3AqREy6AlQNxK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNzE3MDA2MiBTYWx0ZWRfXxOo0HdS8By8O
 ZQDYpARUx10SFRLdAJSW8Xes7G+3aRcSyQvLiB+Fk3TmwLONnKd9WgUUar7RxESFfk5bHcBtEd8
 VlEWvu8AmR8rM6UgV65bHHlps+NhEzmYypPEukwDaQIcqhbN7YBW08HztNGGnOWdrVLLQsB3DSi
 v3SOMYl9uuKehavkhRE4VxaYpSB+Q7uaQ+mpKVqOGfKhbkmtmCVGKAN0nHZMhAldOzCl7U6kZ6P
 dzIdFPpqCCDV9MyQ5Hg7OygXt4rtFQmBFxPyi6sD+bzMqwKmaSycc3ubmKSKyeVplTSCfPhXKn3
 5BsUDvCBNYadURP4jBf81gPztF560TzwzgxBCUK54jizKpwV/m+0fdmPM89MeX7FeRp622/zZ31
 88gRPCqw4aFpfNeAwk2D9u5xX+HPnyJo2yySgt3juSXZj0PsYjNJCXLTVn194C/S/OszzG0b
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-07-17_01,2025-07-16_02,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0
 phishscore=0 mlxlogscore=999 malwarescore=0 clxscore=1015 bulkscore=0
 priorityscore=1501 mlxscore=0 spamscore=0 adultscore=0 impostorscore=0
 suspectscore=0 classifier=spam authscore=0 authtc=n/a authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2505280000
 definitions=main-2507170062
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Cgo+IE9uIDE1IEp1bCAyMDI1LCBhdCAxMTowNuKAr0FNLCBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNv
bT4gd3JvdGU6Cj4gCj4gU2luY2UgdGhlcmUgaXMgbm8gc3lzdGVtIGZpcm13YXJlIGZvciBncnVi
LWVtdSwgdGhlIFRQTTJfUENSX0V2ZW50Cj4gY29tbWFuZCBiZWNvbWVzIHRoZSBvbmx5IGNob2lj
ZSB0byBpbXBsZW1lbnQgZ3J1Yl90Y2cyX2NhcF9wY3IoKS4KPiAKPiBTaWduZWQtb2ZmLWJ5OiBH
YXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KPiBSZXZpZXdlZC1ieTogU3RlZmFuIEJlcmdlciA8c3Rl
ZmFuYkBsaW51eC5pYm0uY29tPgoKUmV2aWV3ZWQtYnk6IFN1ZGhha2FyIEt1cHB1c2FteSA8c3Vk
aGFrYXJAbGludXguaWJtLmNvbT4KCj4gLS0tCj4gZ3J1Yi1jb3JlL2xpYi90c3MyL3RjZzJfZW11
LmMgfCAyMCArKysrKysrKysrKysrKysrKysrKwo+IDEgZmlsZSBjaGFuZ2VkLCAyMCBpbnNlcnRp
b25zKCspCj4gCj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9saWIvdHNzMi90Y2cyX2VtdS5jIGIv
Z3J1Yi1jb3JlL2xpYi90c3MyL3RjZzJfZW11LmMKPiBpbmRleCBjYWI5MzBkMmIuLjM3MTMxOTBh
YyAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUvbGliL3RzczIvdGNnMl9lbXUuYwo+ICsrKyBiL2dy
dWItY29yZS9saWIvdHNzMi90Y2cyX2VtdS5jCj4gQEAgLTIyLDYgKzIyLDcgQEAKPiAKPiAjaW5j
bHVkZSA8dHNzMl9idWZmZXIuaD4KPiAjaW5jbHVkZSA8dHNzMl9zdHJ1Y3RzLmg+Cj4gKyNpbmNs
dWRlIDx0cG0yX2NtZC5oPgo+ICNpbmNsdWRlIDx0Y2cyLmg+Cj4gCj4gZ3J1Yl9lcnJfdAo+IEBA
IC00NywzICs0OCwyMiBAQCBncnViX3RjZzJfc3VibWl0X2NvbW1hbmQgKGdydWJfc2l6ZV90IGlu
cHV0X3NpemUsIGdydWJfdWludDhfdCAqaW5wdXQsCj4gCj4gICByZXR1cm4gR1JVQl9FUlJfTk9O
RTsKPiB9Cj4gKwo+ICtncnViX2Vycl90Cj4gK2dydWJfdGNnMl9jYXBfcGNyIChncnViX3VpbnQ4
X3QgcGNyKQo+ICt7Cj4gKyAgVFBNU19BVVRIX0NPTU1BTkRfdCBhdXRoQ21kID0gewo+ICsgICAg
LnNlc3Npb25IYW5kbGUgPSBUUE1fUlNfUFcsCj4gKyAgfTsKPiArICBUUE0yQl9FVkVOVF90IGRh
dGEgPSB7Cj4gKyAgICAuc2l6ZSA9IDQsCj4gKyAgfTsKPiArICBUUE1fUkNfdCByYzsKPiArCj4g
KyAgLyogU3VibWl0IGFuIEVWX1NFUEFSQVRPUiBldmVudCwgaS5lLiBhbiBldmVudCB3aXRoIDQg
emVyby1ieXRlcyAqLwo+ICsgIHJjID0gZ3J1Yl90cG0yX3Bjcl9ldmVudCAocGNyLCAmYXV0aENt
ZCwgJmRhdGEsIE5VTEwsIE5VTEwpOwo+ICsgIGlmIChyYyAhPSBUUE1fUkNfU1VDQ0VTUykKPiAr
ICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfREVWSUNFLCBOXygiY2Fubm90IGNh
cCBQQ1IgJXUiKSwgcGNyKTsKPiArCj4gKyAgcmV0dXJuIEdSVUJfRVJSX05PTkU7Cj4gK30KPiAt
LSAKPiAyLjQzLjAKPiAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
