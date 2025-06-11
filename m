Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D954DC61DB2
	for <grub-devel@archiver.kernel.org>; Wed, 11 Jun 2025 03:31:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uPCBX-0001iF-PJ; Tue, 10 Jun 2025 23:31:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uPCBV-0001ho-Ve
 for grub-devel@gnu.org; Tue, 10 Jun 2025 23:31:29 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uPCBU-0003th-0N
 for grub-devel@gnu.org; Tue, 10 Jun 2025 23:31:29 -0400
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 55AKoX2W018344;
 Wed, 11 Jun 2025 03:31:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=BpvlCs
 gO7JYvkbqCywcfSbCFM1r9pvGvMTDwN4dd8t8=; b=QEsTcLZwngbDL7b866Qs+c
 6RcAp5uQJjt0qHSjm1/6KHlQ1hrcOyONMCjjrgvdHZpG+WpjDybwd711xlfqd0Q/
 +pAfod8jKDYc6RtCTWDFUY0JZ6JBSxCg1NPL8ua+5vMcZ4MiShnZiAqKT1wuy4zS
 qQaP8B3p0QxN5cc2toGo3GxpWHJ+EkzgPCq7FD8fOed6p5yD2V6uNuA8FjMy8+zb
 MPRSaXEQVomJ1kxE4vT8n6+YexVG0JwDgH/iq64dMxXj1+NQ7MUylwWhLOL5nQ6k
 PhggvlEvgCH2Z2zb5yzeKsV7aS6QLLl58QC8Z0pGAA1gjVhFi7L1Uo2rHHH/QBgA
 ==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 474dv7j0ge-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 11 Jun 2025 03:31:26 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 55B2DjRZ003343;
 Wed, 11 Jun 2025 03:31:25 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4751yknj2x-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 11 Jun 2025 03:31:25 +0000
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com
 [10.39.53.231])
 by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 55B3VOkk26411624
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 11 Jun 2025 03:31:25 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id B879F58045;
 Wed, 11 Jun 2025 03:31:24 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 2E64D58052;
 Wed, 11 Jun 2025 03:31:24 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 11 Jun 2025 03:31:24 +0000 (GMT)
MIME-Version: 1.0
Date: Wed, 11 Jun 2025 09:01:23 +0530
From: sudhakar <sudhakar@linux.ibm.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 mchang@suse.com, patrick.colp@oracle.com, Stefan Berger
 <stefanb@linux.ibm.com>
Subject: Re: [PATCH 3/3] tests/tpm2_key_protector_test: Add tests for SHA384
 PCR bank
In-Reply-To: <20250609074620.10129-4-glin@suse.com>
References: <20250609074620.10129-1-glin@suse.com>
 <20250609074620.10129-4-glin@suse.com>
Message-ID: <4b8cda99643f51f734807da662df6130@linux.ibm.com>
X-Sender: sudhakar@linux.ibm.com
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: maRVbTovZ02bUuddj7-oKPBmkKdHJd5k
X-Proofpoint-GUID: maRVbTovZ02bUuddj7-oKPBmkKdHJd5k
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNjExMDAyOCBTYWx0ZWRfX5ZKIB+uTt0ZX
 ISR7sly7En33twqI3TxMwuBDMDPDr+yCRP3fUln8ybhqRX9QsQnoCVdqNWOXltKj45aNrFYN4Ws
 kYRZUNgjSLXDUL0/H+C7LUt41ChYpNgJ0S/JGstuQI/Enfv2N5XXbNvqKdCUpQEdi/Dh4OKN3uU
 KepcC3N1C0plep/ZPWE8IPi9jmiYTN2SH4okgTjycjnZKqaNBJP29ZYRKt7PWLFMBDxikVZz1Ed
 xobMk/6iewUmXWei+jwzgOh3w+Q1xDxZLVkGOmIHFJOMFiLIxWQ6TbgBk7e3JdTmsidzSSfXxUo
 IFlW91pvzrKKqjMUrvi9DlgVmA/jmJFWVgPlx7eFc2zVJbg6M05yXcnPn9ZJAzaeR+EFBq4VKbJ
 NLQOqTf7b9c581xHI7MXr6mAp5On8dCoBHlwG41NR0qiCCSSaXRw2ZIL+Er5svq+yllMcUS+
X-Authority-Analysis: v=2.4 cv=CfMI5Krl c=1 sm=1 tr=0 ts=6848f88e cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=kj9zAlcOel0A:10 a=6IFa9wvqVegA:10 a=iox4zFpeAAAA:8 a=VnNF1IyMAAAA:8
 a=XP7ffoit2o2pkvoGf0wA:9 a=CjuIK1q_8ugA:10
 a=WzC6qhA0u3u7Ye7llzcV:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-06-11_01,2025-06-10_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 mlxscore=0
 suspectscore=0 mlxlogscore=879 adultscore=0 malwarescore=0
 lowpriorityscore=0 classifier=spam authscore=0 authtc=n/a authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2505280000
 definitions=main-2506110028
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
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

T24gMjAyNS0wNi0wOSAxMzoxNiwgR2FyeSBMaW4gdmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4gQWRk
IGEgZmV3IG1vcmUgdGVzdHMgdG8gc2VhbCBhbmQgdW5zZWFsIHRoZSBrZXkgd2l0aCB0aGUgU0hB
Mzg0IFBDUgo+IGJhbmsgaW5zdGVhZCBvZiB0aGUgZGVmYXVsdCBTSEEyNTYgUENSIGJhbmsuCj4g
Cj4gU2lnbmVkLW9mZi1ieTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+CgoKUmV2aWV3ZWQtYnk6
IFN1ZGhha2FyIEt1cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4KCj4gLS0tCj4gIHRl
c3RzL3RwbTJfa2V5X3Byb3RlY3Rvcl90ZXN0LmluIHwgMzQgKysrKysrKysrKysrKysrKysrKysr
KysrKysrKystLS0KPiAgMSBmaWxlIGNoYW5nZWQsIDMxIGluc2VydGlvbnMoKyksIDMgZGVsZXRp
b25zKC0pCj4gCj4gZGlmZiAtLWdpdCBhL3Rlc3RzL3RwbTJfa2V5X3Byb3RlY3Rvcl90ZXN0Lmlu
IAo+IGIvdGVzdHMvdHBtMl9rZXlfcHJvdGVjdG9yX3Rlc3QuaW4KPiBpbmRleCBmYWUyN2Y5ZTQu
LjUyNzUzZDE5MSAxMDA2NDQKPiAtLS0gYS90ZXN0cy90cG0yX2tleV9wcm90ZWN0b3JfdGVzdC5p
bgo+ICsrKyBiL3Rlc3RzL3RwbTJfa2V5X3Byb3RlY3Rvcl90ZXN0LmluCj4gQEAgLTEzNiwxNiAr
MTM2LDI4IEBAIGRvbmUKPiAgIyBFeHBvcnQgdGhlIFRDVEkgdmFyaWFibGUgZm9yIHRwbTItdG9v
bHMKPiAgZXhwb3J0IFRQTTJUT09MU19UQ1RJPSJkZXZpY2U6JHt0cG0yZGV2fSIKPiAKPiArIyBD
aGVjayBpZiB0aGUgc2hhMzg0IGJhbmsgaXMgYXZhaWxhYmxlCj4gK2lmIFsgIiQodHBtMl9nZXRj
YXAgcGNycyB8IGdyZXAgc2hhMzg0KSIgIT0gIiIgXTsgdGhlbgo+ICsgICAgd2l0aF9zaGEzODQ9
dHJ1ZQo+ICtmaQo+ICsKPiAgIyBFeHRlbmQgUENSIDAKPiAgdHBtMl9wY3JleHRlbmQgMDpzaGEy
NTY9JChlY2hvICJ0ZXN0MCIgfCBzaGEyNTZzdW0gfCBjdXQgLWQgJyAnIC1mIDEpCj4gfHwgZXhp
dCA5OQo+ICtpZiBbICIke3dpdGhfc2hhMzg0fSIgPSAidHJ1ZSIgXTsgdGhlbgo+ICsgICAgdHBt
Ml9wY3JleHRlbmQgMDpzaGEzODQ9JChlY2hvICJ0ZXN0MCIgfCBzaGEzODRzdW0gfCBjdXQgLWQg
JyAnCj4gLWYgMSkgfHwgZXhpdCA5OQo+ICtmaQo+IAo+ICAjIEV4dGVuZCBQQ1IgMQo+ICB0cG0y
X3BjcmV4dGVuZCAxOnNoYTI1Nj0kKGVjaG8gInRlc3QxIiB8IHNoYTI1NnN1bSB8IGN1dCAtZCAn
ICcgLWYgMSkKPiB8fCBleGl0IDk5Cj4gK2lmIFsgIiR7d2l0aF9zaGEzODR9IiA9ICJ0cnVlIiBd
OyB0aGVuCj4gKyAgICB0cG0yX3BjcmV4dGVuZCAxOnNoYTM4ND0kKGVjaG8gInRlc3QxIiB8IHNo
YTM4NHN1bSB8IGN1dCAtZCAnICcKPiAtZiAxKSB8fCBleGl0IDk5Cj4gK2ZpCj4gCj4gIHRwbTJf
c2VhbF91bnNlYWwoKSB7Cj4gICAgICBzcmtfYWxnPSIkMSIKPiAgICAgIGhhbmRsZV90eXBlPSIk
MiIKPiAgICAgIHNya190ZXN0PSIkMyIKPiArICAgIHBjcl9iYW5rPSIkNCIKPiAKPiAgICAgIGdy
dWJfc3JrX2FsZz0ke3Nya19hbGd9Cj4gCj4gQEAgLTE2NCwxMyArMTc2LDE3IEBAIHRwbTJfc2Vh
bF91bnNlYWwoKSB7Cj4gIAlleHRyYV9vcHQ9IiR7ZXh0cmFfb3B0fSAtLXRwbTItYXN5bW1ldHJp
Yz0ke3Nya19hbGd9Igo+ICAgICAgZmkKPiAKPiArICAgIGlmIFsgIiR7cGNyX2Jhbmt9IiA9ICIi
IF07IHRoZW4KPiArICAgICAgICBwY3JfYmFuaz0ic2hhMjU2Igo+ICsgICAgZmkKPiArCj4gICAg
ICAjIFNlYWwgdGhlIHBhc3N3b3JkIHdpdGggZ3J1Yi1wcm90ZWN0Cj4gICAgICBncnViLXByb3Rl
Y3QgJHtleHRyYV9vcHR9IFwKPiAgCS0tdHBtMi1kZXZpY2U9IiR7dHBtMmRldn0iIFwKPiAgCS0t
YWN0aW9uPWFkZCBcCj4gIAktLXByb3RlY3Rvcj10cG0yIFwKPiAgCS0tdHBtMmtleSBcCj4gLQkt
LXRwbTItYmFuaz1zaGEyNTYgXAo+ICsJLS10cG0yLWJhbms9IiR7cGNyX2Jhbmt9IiBcCj4gIAkt
LXRwbTItcGNycz0wLDEgXAo+ICAJLS10cG0yLWtleWZpbGU9IiR7bHVrc2tleWZpbGV9IiBcCj4g
IAktLXRwbTItb3V0ZmlsZT0iJHtzZWFsZWRrZXl9IiB8fCByZXQ9JD8KPiBAQCAtMjI4LDYgKzI0
NCw3IEBAIEVPRgo+ICB0cG0yX3NlYWxfdW5zZWFsX252KCkgewo+ICAgICAgaGFuZGxlX3R5cGU9
IiQxIgo+ICAgICAga2V5X3R5cGU9IiQyIgo+ICsgICAgcGNyX2Jhbms9IiQzIgo+IAo+ICAgICAg
ZXh0cmFfb3B0PSIiCj4gICAgICBleHRyYV9ncnViX29wdD0iIgo+IEBAIC0yMzgsMTAgKzI1NSwx
NCBAQCB0cG0yX3NlYWxfdW5zZWFsX252KCkgewo+ICAJbnZfaW5kZXg9IjB4ODEwMDAwMDAiCj4g
ICAgICBmaQo+IAo+ICsgICAgaWYgWyAiJHtwY3JfYmFua30iID0gIiIgXTsgdGhlbgo+ICsgICAg
ICAgIHBjcl9iYW5rPSJzaGEyNTYiCj4gKyAgICBmaQo+ICsKPiAgICAgIGlmIFsgIiRrZXlfdHlw
ZSIgPSAidHBtMmtleSIgXTsgdGhlbgo+ICAJZXh0cmFfb3B0PSItLXRwbTJrZXkiCj4gICAgICBl
bHNlCj4gLQlleHRyYV9ncnViX29wdD0iLS1wY3JzPTAsMSIKPiArCWV4dHJhX2dydWJfb3B0PSIt
LXBjcnM9MCwxIC1iICR7cGNyX2Jhbmt9Igo+ICAgICAgZmkKPiAKPiAgICAgIGdydWJfY2ZnPSR7
dHBtMnRlc3RkaXJ9L3Rlc3RjYXNlLmNmZwo+IEBAIC0yNTEsNyArMjcyLDcgQEAgdHBtMl9zZWFs
X3Vuc2VhbF9udigpIHsKPiAgCS0tdHBtMi1kZXZpY2U9IiR7dHBtMmRldn0iIFwKPiAgCS0tYWN0
aW9uPWFkZCBcCj4gIAktLXByb3RlY3Rvcj10cG0yIFwKPiAtCS0tdHBtMi1iYW5rPXNoYTI1NiBc
Cj4gKwktLXRwbTItYmFuaz0iJHtwY3JfYmFua30iIFwKPiAgCS0tdHBtMi1wY3JzPTAsMSBcCj4g
IAktLXRwbTIta2V5ZmlsZT0iJHtsdWtza2V5ZmlsZX0iIFwKPiAgCS0tdHBtMi1udmluZGV4PSIk
e252X2luZGV4fSIgfHwgcmV0PSQ/Cj4gQEAgLTMwMCw2ICszMjEsOSBAQCBzcmt0ZXN0cys9KCJS
U0EgcGVyc2lzdGVudCBub19mYWxsYmFja19zcmsiKQo+ICBzcmt0ZXN0cys9KCJFQ0MgcGVyc2lz
dGVudCBub19mYWxsYmFja19zcmsiKQo+ICBzcmt0ZXN0cys9KCJSU0EgdHJhbnNpZW50IGZhbGxi
YWNrX3NyayIpCj4gIHNya3Rlc3RzKz0oIkVDQyB0cmFuc2llbnQgZmFsbGJhY2tfc3JrIikKPiAr
aWYgWyAiJHt3aXRoX3NoYTM4NH0iID0gInRydWUiIF07IHRoZW4KPiArICAgIHNya3Rlc3RzKz0o
ImRlZmF1bHQgdHJhbnNpZW50IG5vX2ZhbGxiYWNrX3NyayBzaGEzODQiKQo+ICtmaQo+IAo+ICBl
eGl0X3N0YXR1cz0wCj4gCj4gQEAgLTMyMiw2ICszNDYsMTAgQEAgZGVjbGFyZSAtYSBudnRlc3Rz
PSgpCj4gIG52dGVzdHMrPSgicGVyc2lzdGVudCByYXciKQo+ICBudnRlc3RzKz0oIm52aW5kZXgg
cmF3IikKPiAgbnZ0ZXN0cys9KCJudmluZGV4IHRwbTJrZXkiKQo+ICtpZiBbICIke3dpdGhfc2hh
Mzg0fSIgPSAidHJ1ZSIgXTsgdGhlbgo+ICsgICAgbnZ0ZXN0cys9KCJwZXJzaXN0ZW50IHJhdyBz
aGEzODQiKQo+ICsgICAgbnZ0ZXN0cys9KCJudmluZGV4IHRwbTJrZXkgc2hhMzg0IikKPiArZmkK
PiAKPiAgZm9yIGkgaW4gIiR7IW52dGVzdHNbQF19IjsgZG8KPiAgICAgIHRwbTJfc2VhbF91bnNl
YWxfbnYgJHtudnRlc3RzWyRpXX0gfHwgcmV0PSQ/CgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVs
QGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAo=
