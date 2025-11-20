Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 00703CF8860
	for <grub-devel@archiver.kernel.org>; Thu, 20 Nov 2025 15:23:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vM6Vh-0002vm-Sa; Thu, 20 Nov 2025 10:23:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vM6Ve-0002sn-Fy
 for grub-devel@gnu.org; Thu, 20 Nov 2025 10:23:46 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vM6Vb-00082z-UT
 for grub-devel@gnu.org; Thu, 20 Nov 2025 10:23:46 -0500
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5AKCm0Ux013647;
 Thu, 20 Nov 2025 15:23:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=kVgX/3
 PCCye3KsVjaX1TcPDXtiXMfM5TAgeYkMRTLmI=; b=aZAvK9yvIZzOc7dH7J9fK0
 O4y9D4YsrmULNcFdDm/TtD7CZe4qp+x321yve6n3IFULN5ip01jcfsfwHjMan4Rk
 epUoCsr34AV1VUJsX9TX4Gj+GrgXSK+PECSWiswyN4c+ZKBYcwzqxKVH6lnsRbdX
 +ztbYR8WQYbT6S/ZR+dEdB0q94EUYu1N0fjeksOTgI4oWhP4mo8fRH1PWbt4akDK
 ixXTQAfi+eIe9UPDNLhcCqqLC7y0fh2qUmFiGxAdy06/vwJzdkIihcCWyXBVR510
 wuElfcxAtvXsu/2xiYwlR8CRQopfNO33jfq/lqUkm6yB4uZhZfUYHH6kOn8hVwYg
 ==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4aejgx5rfc-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 20 Nov 2025 15:23:42 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5AKDJPHs010411;
 Thu, 20 Nov 2025 15:23:41 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4af3usf6de-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 20 Nov 2025 15:23:41 +0000
Received: from smtpav04.fra02v.mail.ibm.com (smtpav04.fra02v.mail.ibm.com
 [10.20.54.103])
 by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5AKFNbBt40632768
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 20 Nov 2025 15:23:37 GMT
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 72F2D20040;
 Thu, 20 Nov 2025 15:23:37 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 6905C2004B;
 Thu, 20 Nov 2025 15:23:36 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.39.25.250])
 by smtpav04.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Thu, 20 Nov 2025 15:23:36 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.200.81.1.6\))
Subject: Re: [PATCH] normal/cmdline: fix hist_lines state loss and grub calloc
 failure check
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <7f6b1faf67e2f74fef297c767cd499c5@linux.ibm.com>
Date: Thu, 20 Nov 2025 20:53:23 +0530
Cc: The development of GNU GRUB <grub-devel@gnu.org>, daniel.kiper@oracle.com
Message-Id: <DDC5DFBD-91F4-41DE-A449-35CB94E92CEC@linux.ibm.com>
References: <20251120081141.12904-1-avnish@linux.ibm.com>
 <2D856DA1-BF43-4643-929C-92F9FA320552@linux.ibm.com>
 <7f6b1faf67e2f74fef297c767cd499c5@linux.ibm.com>
To: Avnish Chouhan <avnish@linux.ibm.com>
X-Mailer: Apple Mail (2.3864.200.81.1.6)
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: YwdNrE8F9B9QoKJU4A33bOt_Qp8SAk_8
X-Authority-Analysis: v=2.4 cv=YqwChoYX c=1 sm=1 tr=0 ts=691f327e cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=6UeiqGixMTsA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=mDV3o1hIAAAA:8 a=VnNF1IyMAAAA:8 a=bK0K0fPurNogHvOEhksA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: YwdNrE8F9B9QoKJU4A33bOt_Qp8SAk_8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTE1MDAzMiBTYWx0ZWRfX8Yqb2vFF8/45
 5NW8V2oWrRVkN7e6S6+DlS4OrcXys1d3XPTZTIj7/RdP8eRMIJ5lW2+WntZwssXx7rAxLGTLD2i
 xXb2DbQX4zHhLSJ3umMHiUhvBEIbJX/EPkb5qSNAGFAXmw1SCbpuAfpfts2Ylw6kCs+4TwpMHGK
 bnKntVp+s9+wJIdkQ1ZUjqbYFFQ7XcAZResic35GPtTWPz/4bU6+Ru5s0y6bjJc+gOr9fFDKAXB
 i4fqn/V+XqkwxbYBKGkERc5fkiaF/s8FWDcyykSw/hEgdcK5xQ9XUQfCCJ/UnvqB+YT5Si6DQbq
 qHzV5Md1PdqmjFmJztisMqW41Kdjrv5m2AX6qdfjCRK94XTSdkgKbxthj3pkOTvpfdYaiKyZJYr
 zSN7XFsYOavCPBtm46UutYyCipuMeA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-20_05,2025-11-20_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 malwarescore=0
 clxscore=1015 adultscore=0 bulkscore=0 phishscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2510240000
 definitions=main-2511150032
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

Cgo+IE9uIDIwIE5vdiAyMDI1LCBhdCA4OjQy4oCvUE0sIEF2bmlzaCBDaG91aGFuIDxhdm5pc2hA
bGludXguaWJtLmNvbT4gd3JvdGU6Cj4gCj4gT24gMjAyNS0xMS0yMCAxNTozOCwgU3VkaGFrYXIg
S3VwcHVzYW15IHdyb3RlOgo+Pj4gT24gMjAgTm92IDIwMjUsIGF0IDE6NDHigK9QTSwgQXZuaXNo
IENob3VoYW4gPGF2bmlzaEBsaW51eC5pYm0uY29tPiB3cm90ZToKPj4+IEFkZGluZyBhIGZpeCBm
b3IgaGlzdF9saW5lcyBtZW1vcnkgbGVhayBhbmQgc3RhdGUgbG9zcy4gSW4KPj4+IGN1cnJlbnQg
Y29kZSwgd2Ugb3ZlcndyaXRlIGhpc3RfbGluZXMgYmVmb3JlIGNoZWNraW5nIHRoZQo+Pj4gYWxs
b2NhdGlvbiByZXN1bHQuIElmIGdydWJfY2FsbG9jIGZhaWxzLCBoaXN0X2xpbmVzIGJlY29tZXMg
TlVMTAo+Pj4gYW5kIHdlIGxvb3NlIHRoZSByZWZlcmVuY2UgdG8gdGhlIHByZXZpb3VzbHkgYWxs
b2NhdGVkIGhpc3RfbGluZXMuCj4+PiBXaXRoIHRoaXMgbmV3IGNoYW5nZS4gT24gZmFpbHVyZSwg
aGlzdF9saW5lcyByZW1haW5zIHBvaW50aW5nIHRvCj4+PiB0aGUgb2xkIHZhbGlkIG1lbW9yeS4g
Tm8gbGVhaywgbm8gc3RhdGUgY29ycnVwdGlvbi4KPj4+IEFsb25nIHdpdGggdGhpcywgYWRkaW5n
IGEgZmFpbHVyZSBjaGVjayBpbiBncnViX2NhbGxvYygpLiBJZgo+Pj4gZ3J1Yl9jYWxsb2MgZmFp
bHMsIChlLmcuLCBkdWUgdG8gbWVtb3J5IGFsbG9jYXRpb24gZmFpbHVyZSksCj4+PiBpdCByZXR1
cm5zIE5VTEwuIFRoZW4sIHBhc3NpbmcgaGlzdF9saW5lcyAod2hpY2ggd291bGQgYmUgTlVMTCkK
Pj4+IHRvIGdydWJfbWVtbW92ZSgpIHdpbGwgcmVzdWx0IGluIGEgbnVsbCBwb2ludGVyIGRlcmVm
ZXJlbmNlLAo+Pj4gYW5kIGNhbiBjYXVzZSBhbiB1bmRlZmluZWQgYmVoYXZpb3IuCj4+IFNvcnJ5
LCBBdm5pc2guIEkgZG9u4oCZdCB1bmRlcnN0YW5kIHRoZSBhYm92ZSBjb21taXQgbWVzc2FnZS4g
Q291bGQgeW91Cj4+IHBsZWFzZSByZXBocmFzZSBpdC4KPj4gVGhhbmtzLAo+PiBTdWRoYWthcgo+
IAo+IFRoaXMgY29tbWl0IG1lc3NhZ2UgY2xlYXJseSBkZWZpbmVzIHRoZSBwcm9ibGVtIGFuZCB0
aGUgaW50ZW5kZWQgcHVycG9zZSBvZiB0aGlzIHBhdGNoIQoKSW4gdGhlIGZpcnN0IG1lc3NhZ2Ug
eW91IGRlZmluZXMgdGhlIHByb2JsZW0gYW5kIGFsc28gbWVudGlvbmVkIHRoZSBzb2x1dGlvbi4K
VGhlIHNlY29uZCBtZXNzYWdlIGlzIGNvbmZ1c2luZyB0byBtZS4KCj4gCj4+PiBTaWduZWQtb2Zm
LWJ5OiBBdm5pc2ggQ2hvdWhhbiA8YXZuaXNoQGxpbnV4LmlibS5jb20+Cj4+PiAtLS0KPj4+IGdy
dWItY29yZS9ub3JtYWwvY21kbGluZS5jIHwgNyArKysrKysrCj4+PiAxIGZpbGUgY2hhbmdlZCwg
NyBpbnNlcnRpb25zKCspCj4+PiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL25vcm1hbC9jbWRsaW5l
LmMgYi9ncnViLWNvcmUvbm9ybWFsL2NtZGxpbmUuYwo+Pj4gaW5kZXggOWM2ZDlhZC4uMTRhNDBh
NCAxMDA2NDQKPj4+IC0tLSBhL2dydWItY29yZS9ub3JtYWwvY21kbGluZS5jCj4+PiArKysgYi9n
cnViLWNvcmUvbm9ybWFsL2NtZGxpbmUuYwo+Pj4gQEAgLTQyLDcgKzQyLDE0IEBAIGdydWJfZXJy
X3QKPj4+IGdydWJfc2V0X2hpc3RvcnkgKGludCBuZXdzaXplKQo+Pj4gewo+Pj4gIGdydWJfdWlu
dDMyX3QgKipvbGRfaGlzdF9saW5lcyA9IGhpc3RfbGluZXM7Cj4+PiArCj4+PiAgaGlzdF9saW5l
cyA9IGdydWJfY2FsbG9jIChuZXdzaXplLCBzaXplb2YgKGdydWJfdWludDMyX3QgKikpOwo+Pj4g
KyAgaWYgKGhpc3RfbGluZXMgPT0gTlVMTCkKPj4+ICsgICAgewo+Pj4gKyAgICAgIC8qIFdlIG5l
ZWQgdG8gcmVzdG9yZSBoaXN0X2xpbmVzIHRvIGF2b2lkIG1lbW9yeSBsZWFrIGFuZCBzdGF0ZSBs
b3NzICovCj4+PiArICAgICAgaGlzdF9saW5lcyA9IG9sZF9oaXN0X2xpbmVzOwo+Pj4gKyAgICAg
IHJldHVybiBncnViX2Vycm5vOwo+Pj4gKyAgICB9Cj4+PiAgLyogQ29weSB0aGUgb2xkIGxpbmVz
IGludG8gdGhlIG5ldyBidWZmZXIuICAqLwo+Pj4gIGlmIChvbGRfaGlzdF9saW5lcykKPj4+IC0t
Cj4+PiAyLjQ3LjEKPj4+IF9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCj4+PiBHcnViLWRldmVsIG1haWxpbmcgbGlzdAo+Pj4gR3J1Yi1kZXZlbEBnbnUub3Jn
Cj4+PiBodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCgoK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
