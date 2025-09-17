Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6E0DCCAC599
	for <grub-devel@archiver.kernel.org>; Wed, 17 Sep 2025 15:17:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uytth-0006eI-2I; Wed, 17 Sep 2025 11:16:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uyttX-0006dz-FH
 for grub-devel@gnu.org; Wed, 17 Sep 2025 11:16:31 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uyttU-0001Hq-QI
 for grub-devel@gnu.org; Wed, 17 Sep 2025 11:16:31 -0400
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 58HB2hev031364;
 Wed, 17 Sep 2025 15:16:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=tVSbiE
 XwZiFrEZhQg/K0R6fB76tjjHBtFXusnpL1n3A=; b=IfyXXOY7VbbKiV5Juumbxw
 IixsqnD/P07hdMu7yVi6MzmHaE63YYfTrWkezbMFUupfHnBDPxOk2NW+sDcpI6yM
 ATLDkmPCLLI8hhd0Fkgbd6scXpv0zjUTQjTiW3dCf8tc27csX84HSZQhF+82Luk9
 cWXSwpo+nwzau63o04CwZ2AyNdNt23r2XyK0muVR8aWoMWLAaUcG9utpsSiO9Vb3
 kny3pZnr4LRjqgT0YrbHEZW75ve23MtUkNOP1DXKvLqfywOe8xBh91x0Dij/hF6w
 GNk+EZgneBLZnBsFqFjvUZvx/KFq6JYr47T4H7EgwJ19+d3kQh7XflHIzHjDDcRw
 ==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 497g4hmjnd-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 17 Sep 2025 15:16:23 +0000 (GMT)
Received: from m0353729.ppops.net (m0353729.ppops.net [127.0.0.1])
 by pps.reinject (8.18.1.12/8.18.0.8) with ESMTP id 58HF7Dm9023785;
 Wed, 17 Sep 2025 15:16:23 GMT
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 497g4hmjn4-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 17 Sep 2025 15:16:23 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 58HBrPAW018625;
 Wed, 17 Sep 2025 15:16:22 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 495n5mhpvh-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 17 Sep 2025 15:16:21 +0000
Received: from smtpav05.fra02v.mail.ibm.com (smtpav05.fra02v.mail.ibm.com
 [10.20.54.104])
 by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 58HFGKxX30736878
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 17 Sep 2025 15:16:20 GMT
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 4D1D520043;
 Wed, 17 Sep 2025 15:16:20 +0000 (GMT)
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id C3FCD2004D;
 Wed, 17 Sep 2025 15:16:18 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.124.211.171])
 by smtpav05.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Wed, 17 Sep 2025 15:16:18 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3826.700.81\))
Subject: Re: [PATCH v2 6/9] util/grub-editenv: wire list_variables to optional
 fs_envblk
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <20250915090848.131937-7-mchang@suse.com>
Date: Wed, 17 Sep 2025 20:46:05 +0530
Cc: Michael Chang <mchang@suse.com>, Neal Gompa <ngompa13@gmail.com>,
 Marta Lewandowska <mlewando@redhat.com>
Message-Id: <716F761D-388B-4A5F-A504-35CA780185F1@linux.ibm.com>
References: <20250915090848.131937-1-mchang@suse.com>
 <20250915090848.131937-7-mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3826.700.81)
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: _O83DxVnXsxMO03Heo9zC2ZO6r0H6m9_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwOTE2MDIwNCBTYWx0ZWRfXz5aUdboPy/LE
 w6MAakNvoH3+W/fz5ezxWLp6VWmShlxssUxYhER11E9qX/C/DKWmqSvXtwhHgpLX9hBYcDWPOs6
 ws0Dr0jIawLICo3FqOY3Zop6RdK5SXr2EhxUpxJRaLxmKid4662iWjRAJKc9solrS83RQjKB7ay
 S4T3O3Ee1Ttq0hszIP3Mgk48utnzSooz3Cmj7TLsPGrXlm5OCxCHlWjEv54ncYTQw8OZhH2a3FE
 Nqzp5RtpK/MGQss+oGET/impsWJSs/HZ1LqV6ua6YQYhq4Tgotx3l7tW5vg8oSS4gF2RJ4DVtoj
 pFuKUbh5kJmGFJfMuYHdOZ0M9fCd2MYioGntO2At8WoauDwv00/02JIjwnk00hwWOlKDW0my+eZ
 rPtqt15Q
X-Proofpoint-GUID: AwiiAhG9l5z6nkPnodPKerPHjEQpD-6P
X-Authority-Analysis: v=2.4 cv=co2bk04i c=1 sm=1 tr=0 ts=68cad0c7 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=yJojWOMRYYMA:10 a=mDV3o1hIAAAA:8 a=iox4zFpeAAAA:8
 a=VnNF1IyMAAAA:8 a=WA5GZEkl8i0YFsaZ5y4A:9 a=QEXdDO2ut3YA:10
 a=WzC6qhA0u3u7Ye7llzcV:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-09-17_01,2025-09-17_02,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 priorityscore=1501 suspectscore=0 adultscore=0
 phishscore=0 malwarescore=0 spamscore=0 bulkscore=0 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.19.0-2507300000 definitions=main-2509160204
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

Cgo+IE9uIDE1IFNlcCAyMDI1LCBhdCAyOjM44oCvUE0sIE1pY2hhZWwgQ2hhbmcgdmlhIEdydWIt
ZGV2ZWwgPGdydWItZGV2ZWxAZ251Lm9yZz4gd3JvdGU6Cj4gCj4gVGhpcyBwYXRjaCB1cGRhdGVz
IGxpc3RfdmFyaWFibGVzIHNvIHRoYXQgaXQgYWxzbyBwcmludHMgZW50cmllcyBmcm9tCj4gdGhl
IGV4dGVybmFsIGVudmlyb25tZW50IGJsb2NrIHdoZW4gb25lIGlzIHByZXNlbnQuIFRoZSBmdW5j
dGlvbiBmaXJzdAo+IGxpc3RzIGFsbCB2YXJpYWJsZXMgZnJvbSB0aGUgZmlsZSBiYXNlZCBlbnZi
bGssIHRoZW4gaXRlcmF0ZXMgb3ZlciB0aGUKPiBleHRlcm5hbCBlbnZibGsgYW5kIHByaW50cyB0
aG9zZSBhcyB3ZWxsLgo+IAo+IFRoZSBvdXRwdXQgZm9ybWF0IHJlbWFpbnMgdGhlIHNhbWUgYXMg
YmVmb3JlLiBUaGUgY2hhbmdlIG1ha2VzIGl0Cj4gcG9zc2libGUgdG8gaW5zcGVjdCB2YXJpYWJs
ZXMgcmVnYXJkbGVzcyBvZiB3aGV0aGVyIHRoZXkgYXJlIHN0b3JlZCBpbgo+IHRoZSBmaWxlIGVu
dmJsayBvciBpbiB0aGUgcmVzZXJ2ZWQgYmxvY2suCj4gCj4gU2lnbmVkLW9mZi1ieTogTWljaGFl
bCBDaGFuZyA8bWNoYW5nQHN1c2UuY29tPgoKUmV2aWV3ZWQtYnk6IFN1ZGhha2FyIEt1cHB1c2Ft
eSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4KCj4gLS0tCj4gdXRpbC9ncnViLWVkaXRlbnYuYyB8
IDcgKysrKysrKwo+IDEgZmlsZSBjaGFuZ2VkLCA3IGluc2VydGlvbnMoKykKPiAKPiBkaWZmIC0t
Z2l0IGEvdXRpbC9ncnViLWVkaXRlbnYuYyBiL3V0aWwvZ3J1Yi1lZGl0ZW52LmMKPiBpbmRleCA1
ZmUyNDBjNDIuLjQzYzg3YWE3MyAxMDA2NDQKPiAtLS0gYS91dGlsL2dydWItZWRpdGVudi5jCj4g
KysrIGIvdXRpbC9ncnViLWVkaXRlbnYuYwo+IEBAIC0zMzUsMTAgKzMzNSwxNyBAQCBzdGF0aWMg
dm9pZAo+IGxpc3RfdmFyaWFibGVzIChjb25zdCBjaGFyICpuYW1lKQo+IHsKPiAgIGdydWJfZW52
YmxrX3QgZW52YmxrOwo+ICsgIGdydWJfZW52YmxrX3QgZW52YmxrX2ZzID0gTlVMTDsKPiAKPiAg
IGVudmJsayA9IG9wZW5fZW52YmxrX2ZpbGUgKG5hbWUpOwo+ICsgIGdydWJfZW52YmxrX2l0ZXJh
dGUgKGVudmJsaywgJmVudmJsa19mcywgcmVhZF9lbnZibGtfZnMpOwo+ICAgZ3J1Yl9lbnZibGtf
aXRlcmF0ZSAoZW52YmxrLCBOVUxMLCBwcmludF92YXIpOwo+ICAgZ3J1Yl9lbnZibGtfY2xvc2Ug
KGVudmJsayk7Cj4gKyAgaWYgKGVudmJsa19mcyAhPSBOVUxMKQo+ICsgICAgewo+ICsgICAgICBn
cnViX2VudmJsa19pdGVyYXRlIChlbnZibGtfZnMsIE5VTEwsIHByaW50X3Zhcik7Cj4gKyAgICAg
IGdydWJfZW52YmxrX2Nsb3NlIChlbnZibGtfZnMpOwo+ICsgICAgfQo+IH0KPiAKPiBzdGF0aWMg
dm9pZAo+IC0tIAo+IDIuNTEuMAo+IAo+IAo+IF9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCj4gR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKPiBHcnViLWRldmVs
QGdudS5vcmcKPiBodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1
Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
