Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AA8F9CCF9E3
	for <grub-devel@archiver.kernel.org>; Mon, 10 Nov 2025 13:48:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vISFu-0001a6-Kp; Mon, 10 Nov 2025 08:48:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vIS3g-0007y4-5O
 for grub-devel@gnu.org; Mon, 10 Nov 2025 08:35:54 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vIS3d-0003pR-3w
 for grub-devel@gnu.org; Mon, 10 Nov 2025 08:35:47 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5A9McPZ3011445;
 Mon, 10 Nov 2025 13:35:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=ujvtJR
 2vWFnd9Y27xCNMlIZUi68yZbLNusTxIYJpJas=; b=gxtXX1P4wDhc8v16vsC0xt
 PN6DbssCb8KnKRufNyLaqwQYLLDiFBCYhN86z06xRXD+VGe7Ic+KCaVHfCwF0RqE
 WS2pHCEi7GeYuPXJnrhCLNIOcjpH131Y6CwpguzdvyZXc7YTq3GGczeMsLgPe/Dn
 xN50Mekf5QFxGos1Eh4We3dqLwi3gm1dZg2xWKPHSs2jCkZDVBevcm/XEkWj91mf
 1k7DWCCQquqCMwnKTN4pnSypIa2npfRcaXrbm2Fa0/oIY+NdN5XQJ4+kGmQTDnUt
 OD2UxXgwAcexNKu9y/vkXQ49z14wqdnttgyeRir80QZBnWBG6x6UutIHx143+SKw
 ==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4a9wk80c5s-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 10 Nov 2025 13:35:25 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5AAClaa5007292;
 Mon, 10 Nov 2025 13:35:24 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4aajdj5k7h-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 10 Nov 2025 13:35:24 +0000
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com
 [10.20.54.102])
 by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5AADZMei14418406
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 10 Nov 2025 13:35:22 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id BC8572004B;
 Mon, 10 Nov 2025 13:35:22 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 4155F20040;
 Mon, 10 Nov 2025 13:35:22 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.39.19.246])
 by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Mon, 10 Nov 2025 13:35:22 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.100.1.1.5\))
Subject: Re: [PATCH] blsuki: Fix grub_errno leakage in
 blsuki_is_default_entry()
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <20251110073813.20146-1-mchang@suse.com>
Date: Mon, 10 Nov 2025 19:05:10 +0530
Cc: Michael Chang <mchang@suse.com>
Message-Id: <58C7C4F5-F7E9-4DAB-8DFB-F48B8BE82C98@linux.ibm.com>
References: <20251110073813.20146-1-mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3864.100.1.1.5)
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTA4MDAyMiBTYWx0ZWRfX6k9t7XQ0AjXE
 1y16fSqlh82HjR46eQ6zK8VgwCcdoqGTkLT99Mfjz3fb4P4uJEcmff9wANBAx93OFPm2/0PT0qf
 SffrcDFmt0zMPReySLG/L7WTeDYzVoHfO9j3fxhLjFO1kYKKUCq5mF8IfNXRbwQCYGXke0+c/Z0
 rpzrUFeubAfrgOF6/nmDrArkt5eWlgfHhRvdqKS0S2fQLLg6EY6GAaXaKQQhJzWWGMYDvZ0cCAp
 90FjGDjj2mFxAHaxFB83vpAW8uvyvOCdWDNtlo6Ate6sJTSVt1GtFFpSbX/uUPwSAawFhp366xJ
 oeZ95wUHLU6CYO3rQN0MBRke0oU7vPUVSDxGlC55Zp6suxw+lf5UM2Tm/zy/LpzLai4TMXrl1ac
 fXamzzoxdzBp+51btuKmgigqVqqMmg==
X-Authority-Analysis: v=2.4 cv=ZK3aWH7b c=1 sm=1 tr=0 ts=6911ea1d cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=6UeiqGixMTsA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=mDV3o1hIAAAA:8 a=iox4zFpeAAAA:8 a=VnNF1IyMAAAA:8 a=GlyNKqwXzN1xg2VdBSUA:9
 a=QEXdDO2ut3YA:10 a=WzC6qhA0u3u7Ye7llzcV:22
X-Proofpoint-ORIG-GUID: dCSn3sossUTziBZyzWPLnknAeh4_5ZCh
X-Proofpoint-GUID: dCSn3sossUTziBZyzWPLnknAeh4_5ZCh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-10_05,2025-11-10_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2510240000
 definitions=main-2511080022
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Cgo+IE9uIDEwIE5vdiAyMDI1LCBhdCAxOjA44oCvUE0sIE1pY2hhZWwgQ2hhbmcgdmlhIEdydWIt
ZGV2ZWwgPGdydWItZGV2ZWxAZ251Lm9yZz4gd3JvdGU6Cj4gCj4gVGhlIGdydWJfc3RydG9sKCkg
Y2FsbCBpbiBibHN1a2lfaXNfZGVmYXVsdF9lbnRyeSgpIGNhbiBzZXQgZ3J1Yl9lcnJubwo+IHRv
IEdSVUJfRVJSX0JBRF9OVU1CRVIgaWYgdGhlIGlucHV0IHN0cmluZyBjYW5ub3QgYmUgY29udmVy
dGVkIGludG8gYW55Cj4gdmFsaWQgZGlnaXRzLgo+IAo+IFRoaXMgZXJybm8gdmFsdWUgaXMgY3Vy
cmVudGx5IGxlZnQgdW5jbGVhcmVkLCB3aGljaCBjYW4gbGVhZCB0bwo+IHVuZXhwZWN0ZWQgYmVo
YXZpb3IgaW4gc3Vic2VxdWVudCBsb2dpYyB0aGF0IHRlc3RzIHRoZSByZXN1bHQgb2YgYQo+IGZ1
bmN0aW9uIGJ5IGNoZWNraW5nIGdydWJfZXJybm8uCj4gCj4gQ2xlYXIgZ3J1Yl9lcnJubyBhbmQg
cmV0dXJuIGZhbHNlIHdoZW4gR1JVQl9FUlJfQkFEX05VTUJFUiBpcyBzZXQsIGFzCj4gdGhpcyBz
cGVjaWZpYyBlcnJvciBzaG91bGQgYmUgaWdub3JlZCBpbiB0aGlzIGNvbnRleHQuCj4gCj4gU2ln
bmVkLW9mZi1ieTogTWljaGFlbCBDaGFuZyA8bWNoYW5nQHN1c2UuY29tPgoKUmV2aWV3ZWQtYnk6
IFN1ZGhha2FyIEt1cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4KCgpUaGFua3MsClN1
ZGhha2FyICAKPiAtLS0KPiBncnViLWNvcmUvY29tbWFuZHMvYmxzdWtpLmMgfCA2ICsrKysrKwo+
IDEgZmlsZSBjaGFuZ2VkLCA2IGluc2VydGlvbnMoKykKPiAKPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1j
b3JlL2NvbW1hbmRzL2Jsc3VraS5jIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2Jsc3VraS5jCj4gaW5k
ZXggMjFkNzY3ZjA1Li5kZjI1YjZmYmMgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRz
L2Jsc3VraS5jCj4gKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2Jsc3VraS5jCj4gQEAgLTE1MTAs
NiArMTUxMCwxMiBAQCBibHN1a2lfaXNfZGVmYXVsdF9lbnRyeSAoY29uc3QgY2hhciAqZGVmX2Vu
dHJ5LCBncnViX2Jsc3VraV9lbnRyeV90ICplbnRyeSwgaW50Cj4gICAgIHJldHVybiB0cnVlOwo+
IAo+ICAgZGVmX2lkeCA9IGdydWJfc3RydG9sIChkZWZfZW50cnksICZkZWZfZW50cnlfZW5kLCAw
KTsKPiArICBpZiAoZ3J1Yl9lcnJubyA9PSBHUlVCX0VSUl9CQURfTlVNQkVSKQo+ICsgICAgewo+
ICsgICAgICBncnViX2Vycm5vID0gR1JVQl9FUlJfTk9ORTsKPiArICAgICAgcmV0dXJuIGZhbHNl
Owo+ICsgICAgfQo+ICsKPiAgIGlmICgqZGVmX2VudHJ5X2VuZCAhPSAnXDAnIHx8IGRlZl9pZHgg
PCAwIHx8IGRlZl9pZHggPiBHUlVCX0lOVF9NQVgpCj4gICAgIHJldHVybiBmYWxzZTsKPiAKPiAt
LSAKPiAyLjUxLjEKPiAKPiAKPiBfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwo+IEdydWItZGV2ZWwgbWFpbGluZyBsaXN0Cj4gR3J1Yi1kZXZlbEBnbnUub3Jn
Cj4gaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAoKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
