Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B39E6C83F03
	for <grub-devel@archiver.kernel.org>; Wed,  9 Jul 2025 12:32:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uZTxg-0002oz-3d; Wed, 09 Jul 2025 08:31:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1uZTxV-0002iO-Q1
 for grub-devel@gnu.org; Wed, 09 Jul 2025 08:31:34 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1uZTxR-0003gO-Ss
 for grub-devel@gnu.org; Wed, 09 Jul 2025 08:31:33 -0400
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5698beqJ022935;
 Wed, 9 Jul 2025 12:31:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=8EfilO
 xv/9oAAHj3I65JBGLJsYk0vUQDIKR1So8E18U=; b=PXp0w2prwZhl5ZpBl0EHMg
 FZUdWIq8DJH3qZQruS0IzXzoNAbGm/blHJOko2yLHzrULPTnd9YVAT01eB8roi5s
 rWF5FId5e5ExlMrCGtFAVIucnZGF4vYLpPzD6ugLSgjuHxzVbvVjy3GQ20zh3gDC
 QwAOmtfGhySeu1Cp+YkfoSllF3gE84tsImGqyoFH95d7kPJNinbMjFm4OqO+tH6u
 wSunkdIkGIK+jhWwFcKSqFAskamB2+6zv65SWd6lySistuDuemJheaqCFa0ba9Iw
 s6sL4erU7yvNWky8ZCzd1abN3fZ4GM3WasnTZcfsY/hZhhqtOrFekUcfwKscG6ew
 ==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 47puqnda8b-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 09 Jul 2025 12:31:27 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 569A045m021515;
 Wed, 9 Jul 2025 12:31:26 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 47qectrawp-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 09 Jul 2025 12:31:26 +0000
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 569CVPCs25428586
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 9 Jul 2025 12:31:25 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id F1FFA58064;
 Wed,  9 Jul 2025 12:31:25 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A69D158061;
 Wed,  9 Jul 2025 12:31:25 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed,  9 Jul 2025 12:31:25 +0000 (GMT)
Message-ID: <2801067d-753d-4b63-9bc3-63fd979aaadc@linux.ibm.com>
Date: Wed, 9 Jul 2025 08:31:25 -0400
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 7/7] tests/tpm2_key_protector_test: Add a test for PCR
 Capping
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 mchang@suse.com, patrick.colp@oracle.com
References: <20250708083135.14809-1-glin@suse.com>
 <20250708083135.14809-8-glin@suse.com>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20250708083135.14809-8-glin@suse.com>
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=FZ43xI+6 c=1 sm=1 tr=0 ts=686e611f cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=Wb1JkmetP80A:10 a=iox4zFpeAAAA:8 a=VnNF1IyMAAAA:8
 a=VsQLYMlp6GC7cF7JM6sA:9 a=QEXdDO2ut3YA:10
 a=WzC6qhA0u3u7Ye7llzcV:22
X-Proofpoint-GUID: G1WE_kaVkQog_LIX9pfWS1H-Z5-FaPAE
X-Proofpoint-ORIG-GUID: G1WE_kaVkQog_LIX9pfWS1H-Z5-FaPAE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNzA5MDExMCBTYWx0ZWRfX4/1ActiGDW7s
 BuJAI2KF8LdinGt4aPBSTmEzR1kbby8Hi+2xsDLebmf2db5JulcOAMYqjHzZamPyVm3DrJVFvfv
 meXaLfRnDTRUnZa/VO33h3wEibAsJWNiISGZlhiIERgHbyV+oDuFkB6xU1gWUrcA5YLAnKM8dfn
 QLUeLiupUNfxSt73tKaRGVPoH9W6nhtGfBGZoQWQA9ImwH/AFirgicMqfzNAKy9RoGeNf6JWfPR
 XuFyjQ8lHRXqypqtnCLldwOlieWyQkyuUB9lF0/x8aMEu1lJIevIheSPqZ956NgMINJtMEubNUB
 iLBWAWvnc1RgVWocyr0dyMrfmTmph3nIILTLXik+7ghkIoP9dKZvAC1a9GwSh4UwqEPXNpLi4RM
 Ai7QR5I3PtAtaH9GSzoBNY2RQOFJdCnjBUBdM+yrECXBszk7EtSw+yMeUDvYapaTMpXLsyQl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.7,FMLib:17.12.80.40
 definitions=2025-07-09_02,2025-07-08_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 mlxscore=0
 priorityscore=1501 malwarescore=0 mlxlogscore=999 clxscore=1015
 spamscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0 impostorscore=0
 adultscore=0 classifier=spam authscore=0 authtc=n/a authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.19.0-2505280000
 definitions=main-2507090110
Received-SPF: pass client-ip=148.163.158.5; envelope-from=stefanb@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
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

CgpPbiA3LzgvMjUgNDozMSBBTSwgR2FyeSBMaW4gdmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4gQSB0
ZXN0IGlzIGludHJvZHVjZWQgdG8gY2FwIFBDUiAxIGFuZCB0cmFjayB0aGUgUENSIDEgdmFsdWUg
YmVmb3JlIGFuZAo+IGFmdGVyIGtleSB1bnNlYWxpbmcuCj4gCj4gU2lnbmVkLW9mZi1ieTogR2Fy
eSBMaW4gPGdsaW5Ac3VzZS5jb20+Cj4gLS0tCj4gICB0ZXN0cy90cG0yX2tleV9wcm90ZWN0b3Jf
dGVzdC5pbiB8IDY1ICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrCj4gICAxIGZpbGUg
Y2hhbmdlZCwgNjUgaW5zZXJ0aW9ucygrKQo+IAo+IGRpZmYgLS1naXQgYS90ZXN0cy90cG0yX2tl
eV9wcm90ZWN0b3JfdGVzdC5pbiBiL3Rlc3RzL3RwbTJfa2V5X3Byb3RlY3Rvcl90ZXN0LmluCj4g
aW5kZXggMWQ4MGQ1ZDI2Li41ZGQ4NmQ2ZWUgMTAwNjQ0Cj4gLS0tIGEvdGVzdHMvdHBtMl9rZXlf
cHJvdGVjdG9yX3Rlc3QuaW4KPiArKysgYi90ZXN0cy90cG0yX2tleV9wcm90ZWN0b3JfdGVzdC5p
bgo+IEBAIC0zMDQsNiArMzA0LDU4IEBAIEVPRgo+ICAgICAgIGZpCj4gICB9Cj4gICAKPiArdHBt
Ml9zZWFsX3Vuc2VhbF9jYXAoKSB7Cj4gKyAgICBwY3JfYmFuaz0ic2hhMjU2Igo+ICsKPiArICAg
IG9yaWdpbmFsX3BjcjE9IiQodHBtMl9wY3JyZWFkICR7cGNyX2Jhbmt9OjEpIHwgdGFpbCAtMSB8
IGN1dCAtZCcgJyAtZjciCj4gKwo+ICsgICAgZ3J1Yl9jZmc9JHt0cG0ydGVzdGRpcn0vdGVzdGNh
c2UuY2ZnCj4gKwo+ICsgICAgIyBTZWFsIHRoZSBwYXNzd29yZCB3aXRoIGdydWItcHJvdGVjdAo+
ICsgICAgZ3J1Yi1wcm90ZWN0IFwKPiArCS0tdHBtMi1kZXZpY2U9IiR7dHBtMmRldn0iIFwKPiAr
CS0tYWN0aW9uPWFkZCBcCj4gKwktLXByb3RlY3Rvcj10cG0yIFwKPiArCS0tdHBtMmtleSBcCj4g
KwktLXRwbTItYmFuaz0iJHtwY3JfYmFua30iIFwKPiArCS0tdHBtMi1wY3JzPTAsMSBcCj4gKwkt
LXRwbTIta2V5ZmlsZT0iJHtsdWtza2V5ZmlsZX0iIFwKPiArCS0tdHBtMi1vdXRmaWxlPSIke3Nl
YWxlZGtleX0iIHx8IHJldD0kPwo+ICsgICAgaWYgWyAiJHtyZXR9IiAtbmUgMCBdOyB0aGVuCj4g
KwllY2hvICJGYWlsZWQgdG8gc2VhbCB0aGUgc2VjcmV0IGtleTogJHtyZXR9IiA+JjIKPiArCXJl
dHVybiA5OQo+ICsgICAgZmkKPiArCj4gKyAgICAjIFdyaXRlIHRoZSBUUE0gdW5zZWFsaW5nIHNj
cmlwdCBhbmQgY2FwIFBDUiAxCj4gKyAgICBjYXQgPiAiJHtncnViX2NmZ30iIDw8RU9GCj4gK2xv
b3BiYWNrIGx1a3MgKGhvc3QpJHtsdWtzZmlsZX0KPiArdHBtMl9rZXlfcHJvdGVjdG9yX2luaXQg
LVQgKGhvc3QpJHtzZWFsZWRrZXl9IC1jIDEKPiAraWYgY3J5cHRvbW91bnQgLWEgLS1wcm90ZWN0
b3IgdHBtMjsgdGhlbgo+ICsgICAgY2F0IChjcnlwdG8wKSsxCj4gK2ZpCj4gK0VPRgo+ICsKPiAr
ICAgICMgVGVzdCBUUE0gdW5zZWFsaW5nIHdpdGggdGhlIHNhbWUgUENSCj4gKyAgICAke2dydWJz
aGVsbH0gLS10aW1lb3V0PSR7dGltZW91dH0gLS1lbXUtb3B0cz0iLXQgJHt0cG0yZGV2fSIgPCAi
JHtncnViX2NmZ30iID4gIiR7dGVzdG91dHB1dH0iIHx8IHJldD0kPwo+ICsKPiArICAgIGlmIFsg
IiR7cmV0fSIgLWVxIDAgXTsgdGhlbgo+ICsJaWYgISBncmVwIC1xICJeJHt2dGV4dH0kIiAiJHt0
ZXN0b3V0cHV0fSI7IHRoZW4KPiArCSAgICBlY2hvICJlcnJvcjogdGVzdCBub3QgdmVyaWZpZWQg
W2BjYXQgJHt0ZXN0b3V0cHV0fWBdIiA+JjIKPiArCSAgICByZXR1cm4gMQo+ICsJZmkKPiArICAg
IGVsc2UKPiArCWVjaG8gImdydWItZW11IGV4aXRlZCB3aXRoIGVycm9yOiAke3JldH0iID4mMgo+
ICsJcmV0dXJuIDk5Cj4gKyAgICBmaQo+ICsKPiArICAgIGNhcHBlZF9wY3IxPSIkKHRwbTJfcGNy
cmVhZCAke3Bjcl9iYW5rfToxKSB8IHRhaWwgLTEgfCBjdXQgLWQnICcgLWY3Igo+ICsKPiArICAg
IGlmIFsgIiR7b3JpZ2luYWxfcGNyMX0iID0gIiR7Y2FwcGVkX3BjcjF9IiBdOyB0aGVuCj4gKwll
Y2hvICJlcnJvcjogUENSIDEgbm90IGNhcHBlZCIgPiYyCj4gKwlyZXR1cm4gMQo+ICsgICAgZmkK
PiArfQo+ICsKPiAgICMgVGVzdGNhc2VzIGZvciBTUksgbW9kZQo+ICAgZGVjbGFyZSAtYSBzcmt0
ZXN0cz0oKQo+ICAgc3JrdGVzdHMrPSgiZGVmYXVsdCB0cmFuc2llbnQgbm9fZmFsbGJhY2tfc3Jr
IHNoYTI1NiIpCj4gQEAgLTM1Nyw0ICs0MDksMTcgQEAgZm9yIGkgaW4gIiR7IW52dGVzdHNbQF19
IjsgZG8KPiAgICAgICBmaQo+ICAgZG9uZQo+ICAgCj4gKyMgVGVzdGNhc2UgZm9yIFBDUiBDYXBw
aW5nCj4gK3RwbTJfc2VhbF91bnNlYWxfY2FwIHx8IHJldD0kPwo+ICtpZiBbICIke3JldH0iIC1l
cSAwIF07IHRoZW4KPiArICAgIGVjaG8gIlRQTTIgW1BDUiBDYXBwaW5nXTogUEFTUyIKPiArZWxp
ZiBbICIke3JldH0iIC1lcSAxIF07IHRoZW4KPiArICAgIGVjaG8gIlRQTTIgW1BDUiBDYXBwaW5n
XTogRkFJTCIKPiArICAgIHJldD0wCj4gKyAgICBleGl0X3N0YXR1cz0xCj4gK2Vsc2UKPiArICAg
IGVjaG8gIlVuZXhwZWN0ZWQgZmFpbHVyZSBbUENSIENhcHBpbmddIiA+JjIKPiArICAgIGV4aXQg
JHtyZXR9Cj4gK2ZpCj4gKwo+ICAgZXhpdCAke2V4aXRfc3RhdHVzfQoKUmV2aWV3ZWQtYnk6IFN0
ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGludXguaWJtLmNvbT4KCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnVi
LWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1
Yi1kZXZlbAo=
