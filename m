Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 05D12CCF9F8
	for <grub-devel@archiver.kernel.org>; Wed, 12 Nov 2025 10:34:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vJ8Al-0005Xm-Vj; Wed, 12 Nov 2025 05:33:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vJ8AT-0005HZ-5F
 for grub-devel@gnu.org; Wed, 12 Nov 2025 05:33:38 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vJ8AP-0003vq-PN
 for grub-devel@gnu.org; Wed, 12 Nov 2025 05:33:36 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5AC6xihO031322;
 Wed, 12 Nov 2025 10:33:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=p/PZ0C
 at5s1/M6E5+bgayAG+9U+dQWl4W6D73gl05zU=; b=EzUwXRCo+ecsLM/qXnGqHd
 E9wOhH4K/aP2GJkuPb/5HwencbRK7ueJZVdnxuXvwLPx+W7g+903OZo9sERQFYeM
 Vs1cTn9WPYvo1TOvk3UShUb0D963lV9p+qBVs3DqIsHEhXoNAzm7lKo5GGsKb+Wc
 jWwKVnQUEtMLHD0AYq6wF/j6kmUy/s7m9GjeE0+FEtG2JJfSiMeAxcjm90hxdJiq
 0hdpJwdYfRWQ6nQzWNLr8EBFUn5G9RJEgGa2Dnl0BmS24juTyAgebMyhd5Oj0GHs
 w3erjK73u3nxNLdsoRtD1H4R2LiTf9WouwRKACgpYiBo5fkg4pV/2ZQslwtoUkyg
 ==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4a9wk89x0m-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 12 Nov 2025 10:33:28 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5AC9nASi004735;
 Wed, 12 Nov 2025 10:33:27 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4aagjxyr21-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 12 Nov 2025 10:33:27 +0000
Received: from smtpav07.fra02v.mail.ibm.com (smtpav07.fra02v.mail.ibm.com
 [10.20.54.106])
 by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5ACAXNBs42729952
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 12 Nov 2025 10:33:23 GMT
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 2C9EA20040;
 Wed, 12 Nov 2025 10:33:23 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 52CF320043;
 Wed, 12 Nov 2025 10:33:22 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.124.218.51])
 by smtpav07.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Wed, 12 Nov 2025 10:33:22 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.200.81.1.6\))
Subject: Re: [PATCH 3/4] kern/mips/arc: add missing grub_strdup failure check
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <20251110145722.55123-4-avnish@linux.ibm.com>
Date: Wed, 12 Nov 2025 16:03:10 +0530
Cc: daniel.kiper@oracle.com, Avnish Chouhan <avnish@linux.ibm.com>
Message-Id: <D5C66A47-DA0F-4560-832D-0D7C2BD50B64@linux.ibm.com>
References: <20251110145722.55123-1-avnish@linux.ibm.com>
 <20251110145722.55123-4-avnish@linux.ibm.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3864.200.81.1.6)
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTA4MDAyMiBTYWx0ZWRfXw6SG4lRE3ock
 gOTUbO7XhQ5LATcVOKNCJIV95mEHu6+pvnfF75ThJDVKGRg8ckN2D4LcCuun53gx6O4KravCSM4
 yt5zYXyFodKNQrk8EE9+KYIKY1+kRIV6/vL6jyOowRGv1+L5mv1KjDXuM22wMnKviSWJBc5vaS5
 X7wBy9NQolMaFU/uhxAa0wwYi7Ngbf64gA87r8jrD6Q6TRUbXGjjXOGwigCHYp3hjgVvGt3KRne
 IG9DSq2Bjsc9XXOXRHPn1KLFPn55KG7XHCUywQ7bbsSY3/5f5eDE49dzfptDc/U3XqUN4FbxC7x
 mEiIdTFl9ooRkXkzkZOgTNYCAsjTr7IYpYvzSrw3u0RPXpA5+24slfmUxrhuhuCq2+Q9AUTBbxP
 tHJO7FLLiGvCuD9WP4J/nL1AvU7NgQ==
X-Authority-Analysis: v=2.4 cv=ZK3aWH7b c=1 sm=1 tr=0 ts=69146278 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=6UeiqGixMTsA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=mDV3o1hIAAAA:8 a=VnNF1IyMAAAA:8 a=9yYhPW_kftiLtjSqpYwA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: drENUExTfP8L-E_4s0HrjpSKJDv90_lZ
X-Proofpoint-GUID: drENUExTfP8L-E_4s0HrjpSKJDv90_lZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-12_03,2025-11-11_03,2025-10-01_01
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

Cgo+IE9uIDEwIE5vdiAyMDI1LCBhdCA4OjI34oCvUE0sIEF2bmlzaCBDaG91aGFuIDxhdm5pc2hA
bGludXguaWJtLmNvbT4gd3JvdGU6Cj4gCj4gQWRkaW5nIGEgZmFpbHVyZSBjaGVjayBpbiBncnVi
X3N0cmR1cC4gSWYgZ3J1Yl9zdHJkdXAoKSBmYWlscywKPiBpdCByZXR1cm5zIE5VTEwgYW5kIGNh
biBsZWFkIHRvIHNlZ21lbnRhdGlvbiBmYXVsdHMgb3IgdW5kZWZpbmVkIGJlaGF2aW9yLgo+IAo+
IFNpZ25lZC1vZmYtYnk6IEF2bmlzaCBDaG91aGFuIDxhdm5pc2hAbGludXguaWJtLmNvbT4KClJl
dmlld2VkLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+CgpU
aGFua3MsClN1ZGhha2FyICAKPiAtLS0KPiBncnViLWNvcmUva2Vybi9taXBzL2FyYy9pbml0LmMg
fCAzICsrKwo+IDEgZmlsZSBjaGFuZ2VkLCAzIGluc2VydGlvbnMoKykKPiAKPiBkaWZmIC0tZ2l0
IGEvZ3J1Yi1jb3JlL2tlcm4vbWlwcy9hcmMvaW5pdC5jIGIvZ3J1Yi1jb3JlL2tlcm4vbWlwcy9h
cmMvaW5pdC5jCj4gaW5kZXggMmVkM2ZmMy4uMmI3Njk4OCAxMDA2NDQKPiAtLS0gYS9ncnViLWNv
cmUva2Vybi9taXBzL2FyYy9pbml0LmMKPiArKysgYi9ncnViLWNvcmUva2Vybi9taXBzL2FyYy9p
bml0LmMKPiBAQCAtNDAzLDYgKzQwMyw5IEBAIGdydWJfbWFjaGluZV9nZXRfYm9vdGxvY2F0aW9u
IChjaGFyICoqZGV2aWNlLCBjaGFyICoqcGF0aCkKPiAgICAgICBpZiAoIXN5c3BhcnQpCj4gcmV0
dXJuOwo+ICAgICAgIGxvYWRkZXYgPSBncnViX3N0cmR1cCAoc3lzcGFydCk7Cj4gKyAgICAgIGlm
IChsb2FkZGV2ID09IE5VTEwpCj4gKyAgICAgICAgcmV0dXJuOwo+ICsKPiAgICAgfQo+IAo+ICAg
cGFydHB0ciA9IGdldF9wYXJ0IChsb2FkZGV2KTsKPiAtLSAKPiAyLjQ3LjEKPiAKPiAKPiBfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwo+IEdydWItZGV2ZWwg
bWFpbGluZyBsaXN0Cj4gR3J1Yi1kZXZlbEBnbnUub3JnCj4gaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
