Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BC006C4345F
	for <grub-devel@archiver.kernel.org>; Mon, 29 Apr 2024 16:39:08 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s1U1Y-0007Bl-0p; Mon, 29 Apr 2024 12:38:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1s1U1V-0007BR-W3
 for grub-devel@gnu.org; Mon, 29 Apr 2024 12:38:38 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1s1U1R-0007rH-TW
 for grub-devel@gnu.org; Mon, 29 Apr 2024 12:38:37 -0400
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 43TFmnho023143
 for <grub-devel@gnu.org>; Mon, 29 Apr 2024 16:38:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : mime-version : content-transfer-encoding;
 s=corp-2023-11-20; bh=hKdwRR+IwoBV7lX8He6cLuHlyN6oeXsuDPFpComSb/c=;
 b=YPWuPyFQyFVLwam5AAUdBU+opqkDSjHkaVW/OGdVqkVRtH9F/SjsU5DqQiI9hXWOEm41
 8/0QkrSUa5R9OVbtD0QkCOCSai6IBwkMxPJ3jIraHvk1jjTut0mSO7rYBv38NlKJ2H5l
 WQ/8eWHWjEl8CjrvaiqmlQxmAYSoydQLiLbZHYe/1dCkgKZHOBqZx4vrZn/Cg+HHZrZW
 svIzLi4iy8C+c2rKXMTIdFMw7CmKp3/7LIlQ6xWSS+NVG22KaeCAoBZUCLR+pyppgvwb
 nbqxuzHxr+OAR0s9QsPq/crt0KtAD77Jmo6YHVU9WV3ZNzfscJ6zqLB7OCVr5OwTgTyw aQ== 
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3xrryv30sy-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Mon, 29 Apr 2024 16:38:28 +0000
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 43TFFoHI004391
 for <grub-devel@gnu.org>; Mon, 29 Apr 2024 16:38:27 GMT
Received: from pps.reinject (localhost [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3xrqtc4fyj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Mon, 29 Apr 2024 16:38:27 +0000
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 43TGcQjT020181
 for <grub-devel@gnu.org>; Mon, 29 Apr 2024 16:38:26 GMT
Received: from localhost
 (lidochen-ol8-1.allregionaliads.osdevelopmeniad.oraclevcn.com
 [100.100.250.72])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTP id
 3xrqtc4fr8-1; Mon, 29 Apr 2024 16:38:26 +0000
To: grub-devel@gnu.org, daniel.kiper@oracle.com
Subject: [PATCH] disk/mdraid1x_linux: Prevent infinite recursion
Date: Mon, 29 Apr 2024 16:38:03 +0000
Message-Id: <20240429163803.68572-1-lidong.chen@oracle.com>
X-Mailer: git-send-email 2.39.3
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1011,Hydra:6.0.650,FMLib:17.11.176.26
 definitions=2024-04-29_14,2024-04-29_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 adultscore=0
 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0 mlxscore=0
 suspectscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2404010000 definitions=main-2404290107
X-Proofpoint-GUID: Ux8YK6AXBUGy2p5eWMxfLBlD-4ON3OOK
X-Proofpoint-ORIG-GUID: Ux8YK6AXBUGy2p5eWMxfLBlD-4ON3OOK
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=lidong.chen@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
From: Lidong Chen via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Lidong Chen <lidong.chen@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhlIHRlc3QgY29ycHVzIGZvciB2ZXJzaW9uLTEgUkFJRCBnZW5lcmF0ZWQgYW4gaW5maW5pdGUg
cmVjdXJzaW9uCmluIGdydWJfcGFydGl0aW9uX2l0ZXJhdGUoKSB3aGlsZSBhdHRlbXB0aW5nIHRv
IHJlYWQgdGhlIHN1cGVyYmxvY2suClRoZSByZWFzb24gZm9yIHRoZSBpc3N1ZSB3YXMgdGhhdCB0
aGUgZGF0YSByZWdpb24gb3ZlcmxhcHBlZCB3aXRoCnRoZSBzdXBlcmJsb2NrLgoKVGhlIGluZmlu
aXRlIGNhbGwgbG9vcCBsb29rcyBsaWtlIHRoaXM6CmdydWJfcGFydGl0aW9uX2l0ZXJhdGUoKSAt
PiBwYXJ0bWFwLT5pdGVyYXRlKCkgLT4KICAtPiBncnViX2Rpc2tfcmVhZCgpIC0+IGdydWJfZGlz
a19yZWFkX3NtYWxsKCkgLT4KICAtPiBncnViX2Rpc2tfcmVhZF9zbWFsbF9yZWFsKCkgLT4gZ3J1
Yl9kaXNrZmlsdGVyX3JlYWQoKSAtPgogIC0+IHJlYWRfbHYoKSAtPiByZWFkX3NlZ21lbnQoKSAt
PiBncnViX2Rpc2tmaWx0ZXJfcmVhZF9ub2RlKCkgLT4KICAtPiBncnViX2Rpc2tfcmVhZCgpIC0+
IGdydWJfZGlza19yZWFkX3NtYWxsKCkgLT4uLi4KClRoZSBmaXggYWRkcyBjaGVja3MgZm9yIGJv
dGggdGhlIHN1cGVyYmxvY2sgcmVnaW9uIGFuZCB0aGUgZGF0YQpyZWdpb24gd2hlbiBwYXJzaW5n
IHRoZSBzdXBlcmJsb2NrIG1ldGFkYXRhIGluIGdydWJfbWRyYWlkX2RldGVjdCgpLgoKU2lnbmVk
LW9mZi1ieTogTGlkb25nIENoZW4gPGxpZG9uZy5jaGVuQG9yYWNsZS5jb20+Ci0tLQogZ3J1Yi1j
b3JlL2Rpc2svbWRyYWlkMXhfbGludXguYyB8IDc4ICsrKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysrKwogMSBmaWxlIGNoYW5nZWQsIDc4IGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9n
cnViLWNvcmUvZGlzay9tZHJhaWQxeF9saW51eC5jIGIvZ3J1Yi1jb3JlL2Rpc2svbWRyYWlkMXhf
bGludXguYwppbmRleCA3MmU1Y2I2ZjQuLmRkNWQ0NDBhMyAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3Jl
L2Rpc2svbWRyYWlkMXhfbGludXguYworKysgYi9ncnViLWNvcmUvZGlzay9tZHJhaWQxeF9saW51
eC5jCkBAIC0yMyw2ICsyMyw3IEBACiAjaW5jbHVkZSA8Z3J1Yi9lcnIuaD4KICNpbmNsdWRlIDxn
cnViL21pc2MuaD4KICNpbmNsdWRlIDxncnViL2Rpc2tmaWx0ZXIuaD4KKyNpbmNsdWRlIDxncnVi
L3NhZmVtYXRoLmg+CiAKIEdSVUJfTU9EX0xJQ0VOU0UgKCJHUEx2MysiKTsKIApAQCAtMTAzLDYg
KzEwNCw5IEBAIHN0cnVjdCBncnViX3JhaWRfc3VwZXJfMXgKIAogI2RlZmluZSBXcml0ZU1vc3Rs
eTEgICAgMQkvKiBNYXNrIGZvciB3cml0ZW1vc3RseSBmbGFnIGluIGFib3ZlIGRldmZsYWdzLiAg
Ki8KIAorI2RlZmluZSBHUlVCX01EX1NFQ1RPUl9TSElGVAk5CS8qIEZvbGxvdyBMaW51eCBrZXJu
ZWwgdjYuOC4gKi8KKyNkZWZpbmUgR1JVQl9NRF9TRUNUT1JfU0laRQkoMSA8PCBHUlVCX01EX1NF
Q1RPUl9TSElGVCkKKwogc3RhdGljIHN0cnVjdCBncnViX2Rpc2tmaWx0ZXJfdmcgKgogZ3J1Yl9t
ZHJhaWRfZGV0ZWN0IChncnViX2Rpc2tfdCBkaXNrLAogCQkgICAgc3RydWN0IGdydWJfZGlza2Zp
bHRlcl9wdl9pZCAqaWQsCkBAIC0xMjksNiArMTMzLDcgQEAgZ3J1Yl9tZHJhaWRfZGV0ZWN0IChn
cnViX2Rpc2tfdCBkaXNrLAogICAgICAgZ3J1Yl91aW50MzJfdCBsZXZlbDsKICAgICAgIHN0cnVj
dCBncnViX2Rpc2tmaWx0ZXJfdmcgKmFycmF5OwogICAgICAgY2hhciAqdXVpZDsKKyAgICAgIGdy
dWJfdWludDY0X3Qgc2Jfc3osIGRhdGFfZW5kLCBzYl9lbmQ7CiAKICAgICAgIGlmIChzaXplID09
IEdSVUJfRElTS19TSVpFX1VOS05PV04gJiYgbWlub3JfdmVyc2lvbiA9PSAwKQogCWNvbnRpbnVl
OwpAQCAtMTU0LDYgKzE1OSw3OSBAQCBncnViX21kcmFpZF9kZXRlY3QgKGdydWJfZGlza190IGRp
c2ssCiAJICB8fCBncnViX2xlX3RvX2NwdTY0IChzYi5zdXBlcl9vZmZzZXQpICE9IHNlY3RvcikK
IAljb250aW51ZTsKIAorICAgICAgLyoKKyAgICAgICAqIFRoZSBmaXJzdCBjaGVjayBmb2xsb3dz
IHRoZSBMaW51eCBrZXJuZWwncyBkYXRhX3NpemUKKyAgICAgICAqIHZhbGlkYXRpb24gZnJvbSB2
Ni44LXJjNS4KKyAgICAgICAqLworICAgICAgaWYgKGdydWJfbGVfdG9fY3B1NjQgKHNiLmRhdGFf
c2l6ZSkgPCAxMCB8fAorCSAgZ3J1Yl9sZV90b19jcHU2NCAoc2IucmFpZF9kaXNrcykgPiBHUlVC
X01EUkFJRF9NQVhfRElTS1MpCisJeworCSAgZ3J1Yl9kcHJpbnRmICgibWRyYWlkMXgiLCAiQ29y
cnVwdGVkIHN1cGVyYmxvY2tcbiIpOworCSAgcmV0dXJuIE5VTEw7CisJfQorCisgICAgICAvKgor
ICAgICAgICogVG90YWwgc2l6ZSBvZiBzdXBlcmJsb2NrOiAyNTYgYnl0ZXMgcGx1cyAyIGJ5dGVz
IHBlciBkZXZpY2UKKyAgICAgICAqIGluIHRoZSBhcnJheS4KKyAgICAgICAqLworICAgICAgc2Jf
c3ogPSBzaXplb2YgKHN0cnVjdCBncnViX3JhaWRfc3VwZXJfMXgpICsgZ3J1Yl9sZV90b19jcHU2
NCAoc2IucmFpZF9kaXNrcykgKiAyOworCisgICAgICBpZiAoZ3J1Yl9hZGQgKGdydWJfbGVfdG9f
Y3B1NjQgKHNiLnN1cGVyX29mZnNldCksCisJCSAgICAoQUxJR05fVVAoc2Jfc3osIEdSVUJfTURf
U0VDVE9SX1NJWkUpID4+IEdSVUJfTURfU0VDVE9SX1NISUZUKSwgJnNiX2VuZCkpCisJeworCSAg
Z3J1Yl9kcHJpbnRmICgibWRyYWlkMXgiLCAiSW52YWxpZCBzdXBlcmJsb2NrIGVuZC5cbiIpOwor
CSAgcmV0dXJuIE5VTEw7CisJfQorCisgICAgICBpZiAoZ3J1Yl9hZGQgKGdydWJfbGVfdG9fY3B1
NjQgKHNiLmRhdGFfb2Zmc2V0KSwKKwkJICAgIGdydWJfbGVfdG9fY3B1NjQgKHNiLmRhdGFfc2l6
ZSksICZkYXRhX2VuZCkpCisJeworCSAgZ3J1Yl9kcHJpbnRmICgibWRyYWlkMXgiLCAiSW52YWxp
ZCBkYXRhIGVuZC5cbiIpOworCSAgcmV0dXJuIE5VTEw7CisJfQorCisgICAgICAvKiBJbiBtaW5v
ciB2ZXJzaW9ucyAxIGFuZCAyLCBzdXBlcmJsb2NrIGlzIHBvc2l0aW9uZWQgYmVmb3JlIGRhdGEu
ICovCisgICAgICBpZiAobWlub3JfdmVyc2lvbikKKwl7CisJICBpZiAoZ3J1Yl9sZV90b19jcHU2
NCAoc2IuZGF0YV9vZmZzZXQpIDwgc2JfZW5kKQorCSAgICB7CisJICAgICAgZ3J1Yl9kcHJpbnRm
ICgibWRyYWlkMXgiLAorCQkJICAgICJUaGUgc3VwZXJibG9jayBlaXRoZXIgb3ZlcmxhcHMgd2l0
aCB0aGUgZGF0YSAiCisJCQkgICAgIm9yIGlzIGJlaGluZCBpdC5cbiIpOworCSAgICAgIHJldHVy
biBOVUxMOworCSAgICB9CisKKwkgIGlmIChkYXRhX2VuZCA+IHNpemUpCisJICAgIHsKKwkgICAg
ICBncnViX2RwcmludGYgKCJtZHJhaWQxeCIsCisJCQkgICAgIlRoZSBkYXRhIHJlZ2lvbiBlbmRz
IGF0ICUiIFBSSXVHUlVCX1VJTlQ2NF9UICIsICIKKwkJCSAgICAicGFzdCB0aGUgZW5kIG9mIHRo
ZSBkaXNrICglIiBQUkl1R1JVQl9VSU5UNjRfVCAiKVxuIiwKKwkJCSAgICBkYXRhX2VuZCwgc2l6
ZSk7CisJICAgICAgcmV0dXJuIE5VTEw7CisJICAgIH0KKwl9CisgICAgICBlbHNlCisJeworCSAg
LyogSW4gbWlub3IgdmVyc2lvbiAwLCBzdXBlcmJsb2NrIGlzIGF0IHRoZSBlbmQgb2YgdGhlIGRl
dmljZS4gKi8KKwkgIGlmIChncnViX2xlX3RvX2NwdTY0IChzYi5zdXBlcl9vZmZzZXQpIDwgZGF0
YV9lbmQpCisJICAgIHsKKwkgICAgICBncnViX2RwcmludGYgKCJtZHJhaWQxeCIsCisJCQkgICAg
IlRoZSBkYXRhIGVpdGhlciBvdmVybGFwcyB3aXRoIHRoZSBzdXBlcmJsb2NrICIKKwkJCSAgICAi
b3IgaXMgYmVoaW5kIGl0LlxuIik7CisJICAgICAgcmV0dXJuIE5VTEw7CisJICAgIH0KKworCSAg
aWYgKHNiX2VuZCA+IHNpemUpCisJICAgIHsKKwkgICAgICBncnViX2RwcmludGYgKCJtZHJhaWQx
eCIsCisJCQkgICAgIlRoZSBzdXBlcmJsb2NrIHJlZ2lvbiBlbmRzIGF0ICIKKwkJCSAgICAiJSIg
UFJJdUdSVUJfVUlOVDY0X1QgIiwgcGFzdCB0aGUgZW5kIG9mICIKKwkJCSAgICAidGhlIGRpc2sg
KCUiIFBSSXVHUlVCX1VJTlQ2NF9UICIpXG4iLAorCQkJICAgIHNiX2VuZCwgc2l6ZSk7CisJICAg
ICAgcmV0dXJuIE5VTEw7CisJICAgIH0KKwl9CisKICAgICAgIGlmIChzYi5tYWpvcl92ZXJzaW9u
ICE9IGdydWJfY3B1X3RvX2xlMzJfY29tcGlsZV90aW1lICgxKSkKIAkvKiBVbnN1cHBvcnRlZCB2
ZXJzaW9uLiAgKi8KIAlyZXR1cm4gTlVMTDsKLS0gCjIuMzQuMQoKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0Ckdy
dWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCg==
