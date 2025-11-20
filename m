Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A5CC7CF857B
	for <grub-devel@archiver.kernel.org>; Thu, 20 Nov 2025 10:09:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vM1b4-0002fg-RT; Thu, 20 Nov 2025 05:09:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vM1b2-0002fS-I6
 for grub-devel@gnu.org; Thu, 20 Nov 2025 05:09:00 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vM1b0-0005Hp-JA
 for grub-devel@gnu.org; Thu, 20 Nov 2025 05:09:00 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5AJLl5o5007155;
 Thu, 20 Nov 2025 10:08:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=DS6qfx
 Mlm6zine0Ph5TTlIP5z7yjCdIMre8FDEe5C9I=; b=Dx4SBxdQ4WpaG5jIudqs6d
 Q6qpZnpLXis6k1Myerxx5kwZsrd2H+9pD2+BX4O02z0h5toLMvKDZxmTgtjiRHe/
 YSEqjn2/sDUea0fgfzznpRA+wZUsbolCn8pwMqXGliewU1zaFnCTus4TdMiSMo8D
 v+9v3YaLheTpTAeZYmHzE+FGaj28hIjzKO5sgpYj5IOziI4/Td+10BDR8794QISv
 Sz9aQ1veiXDpy2/51bab7vROcZ0H5qFuW99/bPXsfoKv5q8RqZHgEoR3r1pQ7aF7
 2/tOtioqqiP+zEiE2ZOWGm2BqD3+tYYwtoRowwN1EHCSUa7ZudWcODWsfzC3XcmQ
 ==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4aejmsve96-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 20 Nov 2025 10:08:54 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5AK6QIOJ006959;
 Thu, 20 Nov 2025 10:08:54 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4af62jnjxs-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 20 Nov 2025 10:08:54 +0000
Received: from smtpav04.fra02v.mail.ibm.com (smtpav04.fra02v.mail.ibm.com
 [10.20.54.103])
 by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5AKA8oSF13304182
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 20 Nov 2025 10:08:50 GMT
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id EBE4520063;
 Thu, 20 Nov 2025 10:08:49 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 3E92E2005A;
 Thu, 20 Nov 2025 10:08:49 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.39.25.250])
 by smtpav04.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Thu, 20 Nov 2025 10:08:49 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.200.81.1.6\))
Subject: Re: [PATCH] normal/cmdline: fix hist_lines state loss and grub calloc
 failure check
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <20251120081141.12904-1-avnish@linux.ibm.com>
Date: Thu, 20 Nov 2025 15:38:37 +0530
Cc: daniel.kiper@oracle.com, Avnish Chouhan <avnish@linux.ibm.com>
Message-Id: <2D856DA1-BF43-4643-929C-92F9FA320552@linux.ibm.com>
References: <20251120081141.12904-1-avnish@linux.ibm.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3864.200.81.1.6)
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: UAjeV87K2WCIf3TwKXtS87_-B9kNnogN
X-Authority-Analysis: v=2.4 cv=Rv3I7SmK c=1 sm=1 tr=0 ts=691ee8b7 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=6UeiqGixMTsA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=mDV3o1hIAAAA:8 a=VnNF1IyMAAAA:8 a=nCo-mRnGiGDerBbYdD4A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: UAjeV87K2WCIf3TwKXtS87_-B9kNnogN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTE1MDAzMiBTYWx0ZWRfX2XGIR4KNc3Yb
 eg7PZ0+nKJ9gGFTDXzBo9bN3k3FWrfsKMSWjnzhy/WQV5F6L2qr0DirFZswqGvtUgx9H/ZzVvjU
 25BUqju7SAXhu5an38erwdWAeoIocJWP6Rur83Wn204xHTSge8hLgaC4rq2DeCTeGyPHMtiWkxE
 84zj3vH5ez5QvA+x8ziMwCOzUvITV+EGRhcsafBfwcmSi7VX/74gTN6qjnwIVQnd1Zql5qS/dxa
 0fgZAAelORiCE3OvJUPf1REQ6b9I+iaROU+7+vHVMUr5HXkk4wmyZ/jYgXej2wrrkIe1Ns/gUTt
 klAS6RVLGy4CXyRo7u36g164SjyBYEoO8qROtfL8Bs+5ywsB3/u5lJzxehTiJeLZ4H7EmlJOA1f
 aZ2+fwwltkSCXRFpVpvs1F+cwQ8GIg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-20_03,2025-11-18_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 clxscore=1015 phishscore=0 priorityscore=1501
 spamscore=0 lowpriorityscore=0 impostorscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2510240000 definitions=main-2511150032
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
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

Cgo+IE9uIDIwIE5vdiAyMDI1LCBhdCAxOjQx4oCvUE0sIEF2bmlzaCBDaG91aGFuIDxhdm5pc2hA
bGludXguaWJtLmNvbT4gd3JvdGU6Cj4gCj4gQWRkaW5nIGEgZml4IGZvciBoaXN0X2xpbmVzIG1l
bW9yeSBsZWFrIGFuZCBzdGF0ZSBsb3NzLiBJbgo+IGN1cnJlbnQgY29kZSwgd2Ugb3ZlcndyaXRl
IGhpc3RfbGluZXMgYmVmb3JlIGNoZWNraW5nIHRoZQo+IGFsbG9jYXRpb24gcmVzdWx0LiBJZiBn
cnViX2NhbGxvYyBmYWlscywgaGlzdF9saW5lcyBiZWNvbWVzIE5VTEwKPiBhbmQgd2UgbG9vc2Ug
dGhlIHJlZmVyZW5jZSB0byB0aGUgcHJldmlvdXNseSBhbGxvY2F0ZWQgaGlzdF9saW5lcy4KPiBX
aXRoIHRoaXMgbmV3IGNoYW5nZS4gT24gZmFpbHVyZSwgaGlzdF9saW5lcyByZW1haW5zIHBvaW50
aW5nIHRvCj4gdGhlIG9sZCB2YWxpZCBtZW1vcnkuIE5vIGxlYWssIG5vIHN0YXRlIGNvcnJ1cHRp
b24uCj4gCj4gQWxvbmcgd2l0aCB0aGlzLCBhZGRpbmcgYSBmYWlsdXJlIGNoZWNrIGluIGdydWJf
Y2FsbG9jKCkuIElmCj4gZ3J1Yl9jYWxsb2MgZmFpbHMsIChlLmcuLCBkdWUgdG8gbWVtb3J5IGFs
bG9jYXRpb24gZmFpbHVyZSksCj4gaXQgcmV0dXJucyBOVUxMLiBUaGVuLCBwYXNzaW5nIGhpc3Rf
bGluZXMgKHdoaWNoIHdvdWxkIGJlIE5VTEwpCj4gdG8gZ3J1Yl9tZW1tb3ZlKCkgd2lsbCByZXN1
bHQgaW4gYSBudWxsIHBvaW50ZXIgZGVyZWZlcmVuY2UsCj4gYW5kIGNhbiBjYXVzZSBhbiB1bmRl
ZmluZWQgYmVoYXZpb3IuCgpTb3JyeSwgQXZuaXNoLiBJIGRvbuKAmXQgdW5kZXJzdGFuZCB0aGUg
YWJvdmUgY29tbWl0IG1lc3NhZ2UuIENvdWxkIHlvdSBwbGVhc2UgcmVwaHJhc2UgaXQuCgpUaGFu
a3MsClN1ZGhha2FyCj4gCj4gU2lnbmVkLW9mZi1ieTogQXZuaXNoIENob3VoYW4gPGF2bmlzaEBs
aW51eC5pYm0uY29tPgo+IC0tLQo+IGdydWItY29yZS9ub3JtYWwvY21kbGluZS5jIHwgNyArKysr
KysrCj4gMSBmaWxlIGNoYW5nZWQsIDcgaW5zZXJ0aW9ucygrKQo+IAo+IGRpZmYgLS1naXQgYS9n
cnViLWNvcmUvbm9ybWFsL2NtZGxpbmUuYyBiL2dydWItY29yZS9ub3JtYWwvY21kbGluZS5jCj4g
aW5kZXggOWM2ZDlhZC4uMTRhNDBhNCAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUvbm9ybWFsL2Nt
ZGxpbmUuYwo+ICsrKyBiL2dydWItY29yZS9ub3JtYWwvY21kbGluZS5jCj4gQEAgLTQyLDcgKzQy
LDE0IEBAIGdydWJfZXJyX3QKPiBncnViX3NldF9oaXN0b3J5IChpbnQgbmV3c2l6ZSkKPiB7Cj4g
ICBncnViX3VpbnQzMl90ICoqb2xkX2hpc3RfbGluZXMgPSBoaXN0X2xpbmVzOwo+ICsKPiAgIGhp
c3RfbGluZXMgPSBncnViX2NhbGxvYyAobmV3c2l6ZSwgc2l6ZW9mIChncnViX3VpbnQzMl90ICop
KTsKPiArICBpZiAoaGlzdF9saW5lcyA9PSBOVUxMKQo+ICsgICAgewo+ICsgICAgICAvKiBXZSBu
ZWVkIHRvIHJlc3RvcmUgaGlzdF9saW5lcyB0byBhdm9pZCBtZW1vcnkgbGVhayBhbmQgc3RhdGUg
bG9zcyAqLwo+ICsgICAgICBoaXN0X2xpbmVzID0gb2xkX2hpc3RfbGluZXM7Cj4gKyAgICAgIHJl
dHVybiBncnViX2Vycm5vOwo+ICsgICAgfQo+IAo+ICAgLyogQ29weSB0aGUgb2xkIGxpbmVzIGlu
dG8gdGhlIG5ldyBidWZmZXIuICAqLwo+ICAgaWYgKG9sZF9oaXN0X2xpbmVzKQo+IC0tIAo+IDIu
NDcuMQo+IAo+IAo+IF9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCj4gR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKPiBHcnViLWRldmVsQGdudS5vcmcKPiBodHRw
czovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
