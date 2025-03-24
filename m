Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 02DE1C36002
	for <grub-devel@archiver.kernel.org>; Mon, 24 Mar 2025 14:21:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1twifv-0000ti-GU; Mon, 24 Mar 2025 10:21:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1twift-0000tG-O6
 for grub-devel@gnu.org; Mon, 24 Mar 2025 10:21:10 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1twifr-0007GE-Ht
 for grub-devel@gnu.org; Mon, 24 Mar 2025 10:21:09 -0400
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 52OCSNI8028426;
 Mon, 24 Mar 2025 14:21:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=+aHx59
 a3xMbis2nPRuGNrrJl+CtfV9tFDXoKuB9Us/I=; b=OzWkiLvS8iqB2NAcZeahYV
 IuiwTps57JMhWF0uhy2Qz3kommai/GwZWU8Fv7lCjx03UsPauiFtZyHzHrqRUFSL
 zU1uhvXErgBAeGSyh+DMTfZmL3Ghog27JX+38ySAXZN7aPGG2frVb5HYyxYG7gkb
 wsnSLud07WHhunlrPqC+tvBKkppjaw2ZjUgwVm7sUMl/Kp3XLwwXvKmeJ9r1akyg
 isMdroqrQ41jDpDdzDGlBQ/pfehdK4iMwe/OfaraPFL9tmYf3U0SUcNlP33/MIhv
 mhwyEk8cpjaa57qcl5FhAx1XomooEWbXBQ5CkIF2+mcMCbsfFWoSqAdRldcfyJwQ
 ==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 45k7e38m6s-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 24 Mar 2025 14:21:03 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 52OBGWAZ030330;
 Mon, 24 Mar 2025 14:21:02 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 45j7ht6s53-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 24 Mar 2025 14:21:02 +0000
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com
 [10.39.53.231])
 by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 52OEL2Gh19792628
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 24 Mar 2025 14:21:02 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id E3DA258045;
 Mon, 24 Mar 2025 14:21:01 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 47B6858052;
 Mon, 24 Mar 2025 14:21:01 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 24 Mar 2025 14:21:01 +0000 (GMT)
Message-ID: <b9e6b0c9-ebbf-4701-be41-3b9cb5050650@linux.ibm.com>
Date: Mon, 24 Mar 2025 10:21:00 -0400
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 08/12] tests/tpm2_key_protector_test: Simplify the NV
 index mode test
To: Gary Lin <glin@suse.com>, The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, mchang@suse.com,
 patrick.colp@oracle.com, jejb@linux.ibm.com,
 Glenn Washburn <development@efficientek.com>
References: <20250321075908.10523-1-glin@suse.com>
 <20250321075908.10523-9-glin@suse.com>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20250321075908.10523-9-glin@suse.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: 1jk3IQXBsOWcTdscoPKXA4mv3EmlHi6R
X-Proofpoint-GUID: 1jk3IQXBsOWcTdscoPKXA4mv3EmlHi6R
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1093,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-03-24_04,2025-03-21_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015
 mlxscore=0 suspectscore=0 phishscore=0 adultscore=0 impostorscore=0
 mlxlogscore=999 lowpriorityscore=0 priorityscore=1501 spamscore=0
 malwarescore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2502280000 definitions=main-2503240101
Received-SPF: pass client-ip=148.163.156.1; envelope-from=stefanb@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=0.001, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

CgpPbiAzLzIxLzI1IDM6NTkgQU0sIEdhcnkgTGluIHdyb3RlOgo+IFNpbmNlICdncnViLXByb3Rl
Y3QnIGFscmVhZHkgc3VwcG9ydHMgTlYgaW5kZXggbW9kZSwgdHBtMl9zZWFsX252KCkgaXMKPiBy
ZXBsYWNlZCB3aXRoIG9uZSAnZ3J1Yi1wcm90ZWN0JyBjb21tYW5kIHRvIHNpbXBsaWZ5IHRoZSB0
ZXN0IHNjcmlwdC4KPiAKPiAndHBtMl9ldmljdGNvbnRyb2wnIGlzIGFsc28gcmVwbGFjZWQgd2l0
aCAnZ3J1Yi1wcm90ZWN0IC0tdHBtMi1ldmljdCcuCj4gCj4gU2lnbmVkLW9mZi1ieTogR2FyeSBM
aW4gPGdsaW5Ac3VzZS5jb20+Cj4gLS0tCj4gICB0ZXN0cy90cG0yX2tleV9wcm90ZWN0b3JfdGVz
dC5pbiB8IDEwOCArKysrKy0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tCj4gICAxIGZpbGUgY2hh
bmdlZCwgMTUgaW5zZXJ0aW9ucygrKSwgOTMgZGVsZXRpb25zKC0pCj4gCj4gZGlmZiAtLWdpdCBh
L3Rlc3RzL3RwbTJfa2V5X3Byb3RlY3Rvcl90ZXN0LmluIGIvdGVzdHMvdHBtMl9rZXlfcHJvdGVj
dG9yX3Rlc3QuaW4KPiBpbmRleCBhOTJlNWY0OTguLjA3NDc3YmEyYSAxMDA2NDQKPiAtLS0gYS90
ZXN0cy90cG0yX2tleV9wcm90ZWN0b3JfdGVzdC5pbgo+ICsrKyBiL3Rlc3RzL3RwbTJfa2V5X3By
b3RlY3Rvcl90ZXN0LmluCj4gQEAgLTIyNSwxMDUgKzIyNSwyMiBAQCBFT0YKPiAgICAgICBmaQo+
ICAgfQo+ICAgCj4gLXRwbTJfc2VhbF9udiAoKSB7Cj4gLSAgICBrZXlmaWxlPSIkMSIKPiAtICAg
IG52X2luZGV4PSIkMiIKPiAtICAgIHBjcl9saXN0PSIkMyIKPiAtCj4gLSAgICBwcmltYXJ5X2Zp
bGU9JHt0cG0ydGVzdGRpcn0vcHJpbWFyeS5jdHgKPiAtICAgIHNlc3Npb25fZmlsZT0ke3RwbTJ0
ZXN0ZGlyfS9zZXNzaW9uLmRhdAo+IC0gICAgcG9saWN5X2ZpbGU9JHt0cG0ydGVzdGRpcn0vcG9s
aWN5LmRhdAo+IC0gICAga2V5cHViX2ZpbGU9JHt0cG0ydGVzdGRpcn0va2V5LnB1Ygo+IC0gICAg
a2V5cHJpdl9maWxlPSR7dHBtMnRlc3RkaXJ9L2tleS5wcml2Cj4gLSAgICBuYW1lX2ZpbGU9JHt0
cG0ydGVzdGRpcn0vc2VhbGluZy5uYW1lCj4gLSAgICBzZWFsaW5nX2N0eF9maWxlPSR7dHBtMnRl
c3RkaXJ9L3NlYWxpbmcuY3R4Cj4gLQo+IC0gICAgIyBTaW5jZSB3ZSBkb24ndCBydW4gYSByZXNv
dXJjZSBtYW5hZ2VyIG9uIG91ciBzd3RwbSBpbnN0YW5jZSwgaXQgaGFzCj4gLSAgICAjIHRvIGZs
dXNoIHRoZSB0cmFuc2llbnQgaGFuZGxlcyBhZnRlciB0cG0yX2NyZWF0ZXByaW1hcnksIHRwbTJf
Y3JlYXRlCj4gLSAgICAjIGFuZCB0cG0yX2xvYWQgdG8gYXZvaWQgdGhlIHBvdGVudGlhbCBvdXQt
b2YtbWVtb3J5ICgweDkwMikgZXJyb3JzLgo+IC0gICAgIyBSZWY6IGh0dHBzOi8vZ2l0aHViLmNv
bS90cG0yLXNvZnR3YXJlL3RwbTItdG9vbHMvaXNzdWVzLzEzMzgjaXNzdWVjb21tZW50LTQ2OTY4
OTM5OAo+IC0KPiAtICAgICMgQ3JlYXRlIHRoZSBwcmltYXJ5IG9iamVjdAo+IC0gICAgdHBtMl9j
cmVhdGVwcmltYXJ5IC1RIC1DIG8gLWcgc2hhMjU2IC1HIGVjYyAtYyAiJHtwcmltYXJ5X2ZpbGV9
IiB8fCByZXQ9JD8KPiAtICAgIGlmIFsgIiR7cmV0fSIgLW5lIDAgXTsgdGhlbgo+IC0JZWNobyAi
RmFpbGVkIHRvIGNyZWF0ZSB0aGUgcHJpbWFyeSBvYmplY3Q6ICR7cmV0fSIgPiYyCj4gLQlyZXR1
cm4gMQo+IC0gICAgZmkKPiAtICAgIHRwbTJfZmx1c2hjb250ZXh0IC10IHx8IHJldD0kPwo+IC0g
ICAgaWYgWyAiJHtyZXR9IiAtbmUgMCBdOyB0aGVuCj4gLQllY2hvICJGYWlsZWQgdG8gZmx1c2gg
dGhlIHRyYW5zaWVudCBoYW5kbGVzOiAke3JldH0iID4mMgo+IC0JcmV0dXJuIDEKPiAtICAgIGZp
Cj4gLQo+IC0gICAgIyBDcmVhdGUgdGhlIHBvbGljeSBvYmplY3QKPiAtICAgIHRwbTJfc3RhcnRh
dXRoc2Vzc2lvbiAtUyAiJHtzZXNzaW9uX2ZpbGV9IiB8fCByZXQ9JD8KPiAtICAgIGlmIFsgIiR7
cmV0fSIgLW5lIDAgXTsgdGhlbgo+IC0JZWNobyAiRmFpbGVkIHRvIHN0YXJ0IGF1dGggc2Vzc2lv
bjogJHtyZXR9IiA+JjIKPiAtCXJldHVybiAxCj4gLSAgICBmaQo+IC0gICAgdHBtMl9wb2xpY3lw
Y3IgLVEgLVMgIiR7c2Vzc2lvbl9maWxlfSIgLWwgIiR7cGNyX2xpc3R9IiAtTCAiJHtwb2xpY3lf
ZmlsZX0iIHx8IHJldD0kPwo+IC0gICAgaWYgWyAiJHtyZXR9IiAtbmUgMCBdOyB0aGVuCj4gLQll
Y2hvICJGYWlsZWQgdG8gY3JlYXRlIHRoZSBwb2xpY3kgb2JqZWN0OiAke3JldH0iID4mMgo+IC0J
cmV0dXJuIDEKPiAtICAgIGZpCj4gLSAgICB0cG0yX2ZsdXNoY29udGV4dCAiJHtzZXNzaW9uX2Zp
bGV9IiB8fCByZXQ9JD8KPiAtICAgIGlmIFsgIiR7cmV0fSIgLW5lIDAgXTsgdGhlbgo+IC0JZWNo
byAiRmFpbGVkIHRvIGZsdXNoIHRoZSB0cmFuc2llbnQgaGFuZGxlczogJHtyZXR9IiA+JjIKPiAt
CXJldHVybiAxCj4gLSAgICBmaQo+IC0KPiAtICAgICMgU2VhbCB0aGUga2V5IGludG8gVFBNCj4g
LSAgICB0cG0yX2NyZWF0ZSAtUSBcCj4gLQktQyAiJHtwcmltYXJ5X2ZpbGV9IiBcCj4gLQktdSAi
JHtrZXlwdWJfZmlsZX0iIFwKPiAtCS1yICIke2tleXByaXZfZmlsZX0iIFwKPiAtCS1MICIke3Bv
bGljeV9maWxlfSIgXAo+IC0JLWkgIiR7a2V5ZmlsZX0iIHx8IHJldD0kPwo+IC0gICAgaWYgWyAi
JHtyZXR9IiAtbmUgMCBdOyB0aGVuCj4gLQllY2hvICJGYWlsZWQgdG8gc2VhbCBcIiR7a2V5Zmls
ZX1cIjogJHtyZXR9IiA+JjIKPiAtCXJldHVybiAxCj4gLSAgICBmaQo+IC0gICAgdHBtMl9mbHVz
aGNvbnRleHQgLXQgfHwgcmV0PSQ/Cj4gLSAgICBpZiBbICIke3JldH0iIC1uZSAwIF07IHRoZW4K
PiAtCWVjaG8gIkZhaWxlZCB0byBmbHVzaCB0aGUgdHJhbnNpZW50IGhhbmRsZXM6ICR7cmV0fSIg
PiYyCj4gLQlyZXR1cm4gMQo+IC0gICAgZmkKPiAtCj4gLSAgICB0cG0yX2xvYWQgLVEgXAo+IC0J
LUMgIiR7cHJpbWFyeV9maWxlfSIgXAo+IC0JLXUgIiR7a2V5cHViX2ZpbGV9IiBcCj4gLQktciAi
JHtrZXlwcml2X2ZpbGV9IiBcCj4gLQktbiAiJHtuYW1lX2ZpbGV9IiBcCj4gLQktYyAiJHtzZWFs
aW5nX2N0eF9maWxlfSIgfHwgcmV0PSQ/Cj4gLSAgICBpZiBbICIke3JldH0iIC1uZSAwIF07IHRo
ZW4KPiAtCWVjaG8gIkZhaWxlZCB0byBsb2FkIHRoZSBzZWFsZWQga2V5IGludG8gVFBNOiAke3Jl
dH0iID4mMgo+IC0JcmV0dXJuIDEKPiAtICAgIGZpCj4gLSAgICB0cG0yX2ZsdXNoY29udGV4dCAt
dCB8fCByZXQ9JD8KPiAtICAgIGlmIFsgIiR7cmV0fSIgLW5lIDAgXTsgdGhlbgo+IC0JZWNobyAi
RmFpbGVkIHRvIGZsdXNoIHRoZSB0cmFuc2llbnQgaGFuZGxlczogJHtyZXR9IiA+JjIKPiAtCXJl
dHVybiAxCj4gLSAgICBmaQo+IC0KPiAtICAgIHRwbTJfZXZpY3Rjb250cm9sIC1RIC1DIG8gLWMg
IiR7c2VhbGluZ19jdHhfZmlsZX0iICR7bnZfaW5kZXh9IHx8IHJldD0kPwo+IC0gICAgaWYgWyAi
JHtyZXR9IiAtbmUgMCBdOyB0aGVuCj4gLQllY2hvICJGYWlsZWQgdG8gc3RvcmUgdGhlIHNlYWxl
ZCBrZXkgaW50byAke252X2luZGV4fTogJHtyZXR9IiA+JjIKPiAtCXJldHVybiAxCj4gLSAgICBm
aQo+IC0KPiAtICAgIHJldHVybiAwCj4gLX0KPiAtCj4gICB0cG0yX3NlYWxfdW5zZWFsX252KCkg
ewo+ICAgICAgIG52X2luZGV4PSIweDgxMDAwMDAwIgo+IC0gICAgcGNyX2xpc3Q9InNoYTI1Njow
LDEiCj4gICAKPiAgICAgICBncnViX2NmZz0ke3RwbTJ0ZXN0ZGlyfS90ZXN0Y2FzZS5jZmcKPiAg
IAo+ICAgICAgICMgU2VhbCB0aGUga2V5IGludG8gYSBOViBpbmRleCBndWFyZGVkIGJ5IFBDUiAw
IGFuZCAxCj4gLSAgICB0cG0yX3NlYWxfbnYgIiR7bHVrc2tleWZpbGV9IiAke252X2luZGV4fSAk
e3Bjcl9saXN0fSB8fCByZXQ9JD8KPiArICAgIGdydWItcHJvdGVjdCAke2V4dHJhX29wdH0gXAo+
ICsJLS10cG0yLWRldmljZT0iJHt0cG0yZGV2fSIgXAo+ICsJLS1hY3Rpb249YWRkIFwKPiArCS0t
cHJvdGVjdG9yPXRwbTIgXAo+ICsJLS10cG0yLWJhbms9c2hhMjU2IFwKPiArCS0tdHBtMi1wY3Jz
PTAsMSBcCj4gKwktLXRwbTIta2V5ZmlsZT0iJHtsdWtza2V5ZmlsZX0iIFwKPiArCS0tdHBtMi1u
dmluZGV4PSIke252X2luZGV4fSIgfHwgcmV0PSQ/Cj4gICAgICAgaWYgWyAiJHtyZXR9IiAtbmUg
MCBdOyB0aGVuCj4gLQllY2hvICJGYWlsZWQgdG8gc2VhbCB0aGUgc2VjcmV0IGtleSBpbnRvICR7
bnZfaW5kZXh9IiA+JjIKPiArCWVjaG8gIkZhaWxlZCB0byBzZWFsIHRoZSBzZWNyZXQga2V5IGlu
dG8gJHtudl9pbmRleH06ICR7cmV0fSIgPiYyCj4gICAJcmV0dXJuIDk5Cj4gICAgICAgZmkKPiAg
IAo+IEBAIC0zNDAsNyArMjU3LDEyIEBAIEVPRgo+ICAgICAgICR7Z3J1YnNoZWxsfSAtLXRpbWVv
dXQ9JHt0aW1lb3V0fSAtLWVtdS1vcHRzPSItdCAke3RwbTJkZXZ9IiA8ICIke2dydWJfY2ZnfSIg
PiAiJHt0ZXN0b3V0cHV0fSIgfHwgcmV0PSQ/Cj4gICAKPiAgICAgICAjIFJlbW92ZSB0aGUgb2Jq
ZWN0IGZyb20gdGhlIE5WIGluZGV4Cj4gLSAgICB0cG0yX2V2aWN0Y29udHJvbCAtUSAtQyBvIC1j
ICIke252X2luZGV4fSIgfHwgOgo+ICsgICAgZ3J1Yi1wcm90ZWN0IFwKPiArCS0tdHBtMi1kZXZp
Y2U9IiR7dHBtMmRldn0iIFwKPiArCS0tcHJvdGVjdG9yPXRwbTIgXAo+ICsJLS1hY3Rpb249cmVt
b3ZlIFwKPiArCS0tdHBtMi1udmluZGV4PSR7bnZfaW5kZXh9IFwKPiArCS0tdHBtMi1ldmljdCB8
fCA6Cj4gICAKPiAgICAgICBpZiBbICIke3JldH0iIC1lcSAwIF07IHRoZW4KPiAgIAlpZiAhIGdy
ZXAgLXEgIl4ke3Z0ZXh0fSQiICIke3Rlc3RvdXRwdXR9IjsgdGhlbgoKUmV2aWV3ZWQtYnk6IFN0
ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGludXguaWJtLmNvbT4KCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnVi
LWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1
Yi1kZXZlbAo=
