Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0CFDDC83F1A
	for <grub-devel@archiver.kernel.org>; Fri, 11 Jul 2025 05:47:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ua6bS-0004u7-MW; Fri, 11 Jul 2025 01:47:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1ua6bQ-0004qC-C3
 for grub-devel@gnu.org; Fri, 11 Jul 2025 01:47:20 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1ua6bN-0001P0-Mw
 for grub-devel@gnu.org; Fri, 11 Jul 2025 01:47:20 -0400
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 56ANmMhP010221;
 Fri, 11 Jul 2025 05:47:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=5O58Vc
 pQvYNigr5KrPnikFT8vi+q0qT9fSKJOVhDaPA=; b=E5RYEG6HVvE5hV66AgCWh3
 DAf3SLlp8SaZS6ky1dt5Cdfd01WgG6TC7M3gXg+zOCMN3XeYvHnAGnT6+IqD+K1Q
 toRrngsoCVaQOOCmiBFHOvtLEaoA7EgJjktHFYjaWw5H2T19nJbpxL+S9CdFep+R
 l9K4d5yH8e4eQNfwiU6iI4NzCpWOCiS89goN5dTVfx444gZj6kEnWGqWNE6QcOSW
 UovOyiBhvbliZMA8YckGfV96E7YK0AyitzR1lemaxVLFPZQC1i8dVnHPxxy3Ndp5
 I4Frj1mJlrpVGvJC1g7r+2AWwmxTexZHAUTJNFOaPjKl6iiK8inRjLctPeh9WtpA
 ==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 47svb295tv-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 11 Jul 2025 05:47:15 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 56B3VXpJ013602;
 Fri, 11 Jul 2025 05:47:15 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 47qgkm90xg-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 11 Jul 2025 05:47:15 +0000
Received: from smtpav04.fra02v.mail.ibm.com (smtpav04.fra02v.mail.ibm.com
 [10.20.54.103])
 by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 56B5lDBb42008902
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 11 Jul 2025 05:47:13 GMT
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 5CCDC20040;
 Fri, 11 Jul 2025 05:47:13 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 668D62004B;
 Fri, 11 Jul 2025 05:47:12 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.124.216.33])
 by smtpav04.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Fri, 11 Jul 2025 05:47:12 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3826.600.51.1.1\))
Subject: Re: [PATCH] tcp: Fix TCP port number reused on reboot
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <20250711040701.283606-1-mchang@suse.com>
Date: Fri, 11 Jul 2025 11:17:00 +0530
Cc: Michael Chang <mchang@suse.com>, Enno Gotthold <egotthold@suse.com>,
 msuchanek@suse.de, Avnish Chouhan <avnish@linux.ibm.com>
Message-Id: <1516F585-6CF8-4AE7-9239-E18032E6090A@linux.ibm.com>
References: <20250711040701.283606-1-mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3826.600.51.1.1)
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNzExMDAzOCBTYWx0ZWRfX/z1PgUZHJWRQ
 nSVZxl6zJrUVi5s+iSkjitDSgmRlaPZ05VFcQpLupqwESfRds+iXm3W190WeeP7raJOQnWzGwxQ
 bFqIwMR9FsDXGvFz0HGQii1k/JDdLI52FYyEIFIsJlinC7Pgsf256ot/pjSMpSWIY2FfgvSHq3b
 p+GcnVBu/rcBP5TptNbruowfCQ+9WGg0J2H+syYwKJNWF7LFhhanV/J7wdykDfbeZlbUxpFNLWr
 RND4fvN2ZzCx4EqKCZjMygEbqwFPKqeEytohotxLLawH+mpsrvVFenPd9erWT1oCmJ8A1TbZGTu
 KS3MO9jruoy+c4Op1iEq/ei5o23sMDdEpz+vdICSOSN+PdbwebLZCUhHFio7t8Z/axZ2GM1gqp4
 otaaBux9rv3L5e7+nnLvDqsywGsPIOmGxS1zYT4qbcQlDcmqmpl1ry33MFJTKiQ8vEMeDEeG
X-Authority-Analysis: v=2.4 cv=Y774sgeN c=1 sm=1 tr=0 ts=6870a563 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=Wb1JkmetP80A:10 a=mDV3o1hIAAAA:8 a=iox4zFpeAAAA:8
 a=VnNF1IyMAAAA:8 a=zATFMDq8jrcmspTM-l8A:9
 a=QEXdDO2ut3YA:10 a=WzC6qhA0u3u7Ye7llzcV:22
X-Proofpoint-ORIG-GUID: fLLLfBTCEWpObmJhfUJtPMa5Y-lvcj9d
X-Proofpoint-GUID: fLLLfBTCEWpObmJhfUJtPMa5Y-lvcj9d
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.7,FMLib:17.12.80.40
 definitions=2025-07-11_01,2025-07-09_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 suspectscore=0 mlxlogscore=999 mlxscore=0
 clxscore=1011 classifier=spam authscore=0 authtc=n/a authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2505280000
 definitions=main-2507110038
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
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

Cgo+IE9uIDExIEp1bCAyMDI1LCBhdCA5OjM34oCvQU0sIE1pY2hhZWwgQ2hhbmcgdmlhIEdydWIt
ZGV2ZWwgPGdydWItZGV2ZWxAZ251Lm9yZz4gd3JvdGU6Cj4gCj4gR1JVQidzIFRDUCBzdGFjayBh
c3NpZ25zIHNvdXJjZSBwb3J0cyBmb3Igb3V0Z29pbmcgY29ubmVjdGlvbnMgc3RhcnRpbmcKPiBh
dCAyMTU1MCBhbmQgaW5jcmVtZW50cyBzZXF1ZW50aWFsbHkgYnkgMSAoZS5nLiwgMjE1NTAsIDIx
NTUxLCAuLi4pLgo+IFdoaWxlIHRoaXMgZ2VuZXJhbGx5IHdvcmtzLCBpdCBjYW4gbGVhZCB0byBm
YWlsdXJlcyBpZiB0aGUgc3lzdGVtCj4gcmVib290cyByYXBpZGx5IGFuZCByZXVzZXMgdGhlIHNh
bWUgc291cmNlIHBvcnQgdG9vIHNvb24uCj4gCj4gVGhpcyBpc3N1ZSB3YXMgb2JzZXJ2ZWQgb24g
cG93ZXJwYy1pZWVlMTI3NSBwbGF0Zm9ybXMgdXNpbmcgQ0FTIChDbGllbnQKPiBBcmNoaXRlY3R1
cmUgU3VwcG9ydCkgcmVib290LiBJbiBzdWNoIGNhc2VzLCBsb2FkaW5nIHRoZSBpbml0cmQgb3Zl
cgo+IEhUVFAgbWF5IGZhaWwgd2l0aCBjb25uZWN0aW9uIHRpbWVvdXRzLiBQYWNrZXQgY2FwdHVy
ZXMgc2hvdyB0aGUgZmFpbGVkCj4gY29ubmVjdGlvbnMgYXJlIGZsYWdnZWQgYXMgIlRDUCBQb3J0
IE51bWJlciBSZXVzZWQiIGJ5IFdpcmVzaGFyay4KPiAKPiBUaGUgcm9vdCBjYXVzZSBpcyB0aGF0
IEdSVUIgcmV1c2VzIHRoZSBzYW1lIHBvcnQgc2hvcnRseSBhZnRlciByZWJvb3QsCj4gd2hpbGUg
dGhlIHNlcnZlciBtYXkgc3RpbGwgYmUgdHJhY2tpbmcgdGhlIHByZXZpb3VzIGNvbm5lY3Rpb24g
aW4KPiBUSU1FX1dBSVQuIFRoaXMgY2FuIHJlc3VsdCBpbiB0aGUgc2VydmVyIHJlamVjdGluZyB0
aGUgY29ubmVjdGlvbgo+IGF0dGVtcHQgb3IgcmVzcG9uZGluZyB3aXRoIGEgc3RhbGUgQUNLIG9y
IFJTVCwgbGVhZGluZyB0byBoYW5kc2hha2UKPiBmYWlsdXJlLgo+IAo+IFRoaXMgcGF0Y2ggZml4
ZXMgdGhlIGlzc3VlIGJ5IGludHJvZHVjaW5nIGEgdGltZSBiYXNlZCBzb3VyY2UgcG9ydAo+IHNl
bGVjdGlvbiBzdHJhdGVneS4gSW5zdGVhZCBvZiBhbHdheXMgc3RhcnRpbmcgZnJvbSBwb3J0IDIx
NTUwLCBHUlVCIG5vdwo+IGNvbXB1dGVzIGFuIGluaXRpYWwgYmFzZSBwb3J0IGJhc2VkIG9uIHRo
ZSBjdXJyZW50IFJUQyB0aW1lLCBkaXZpZGVkCj4gaW50byA1IG1pbnV0ZSB3aW5kb3dzLiBUaGUg
cHVycG9zZSBvZiB0aGlzIHRpbWUgYmFzZWQgc3RyYXRlZ3kgaXMgdG8KPiBlbnN1cmUgdGhhdCBH
UlVCIGF2b2lkcyByZXVzaW5nIHRoZSBzYW1lIHNvdXJjZSBwb3J0IHdpdGhpbiBhIDUgbWludXRl
Cj4gd2luZG93LCB0aGVyZWJ5IHByZXZlbnRpbmcgY29sbGlzaW9ucyB3aXRoIHN0YWxlIHNlcnZl
ciBzaWRlIGNvbm5lY3Rpb24KPiB0cmFja2luZyB0aGF0IGNvdWxkIGludGVyZmVyZSB3aXRoIGEg
bmV3IFRDUCBoYW5kc2hha2UuCj4gCj4gQSBzdGVwIHNpemUgb2YgOCBlbnN1cmVzIHRoYXQgdGhl
IHNhbWUgcG9ydCB3aWxsIG5vdCBiZSByZXVzZWQgYWNyb3NzCj4gcmVib290cyB1bmxlc3MgR1JV
QiBvcGVucyBtb3JlIHRoYW4gOCBUQ1AgY29ubmVjdGlvbnMgcGVyIHNlY29uZCBvbgo+IGF2ZXJh
Z2UsIHNvbWV0aGluZyB0aGF0IGlzIGhpZ2hseSB1bmxpa2VseS4gSW4gdHlwaWNhbCB1c2FnZSwg
YSBHUlVCCj4gYm9vdCBjeWNsZSBsYXN0cyBhYm91dCAxNSBzZWNvbmRzIGFuZCBtYXkgb3BlbiBm
ZXdlciB0aGFuIDEwMAo+IGNvbm5lY3Rpb25zIHRvdGFsLCB3ZWxsIGJlbG93IHRoZSByZXVzZSB0
aHJlc2hvbGQuIFRoaXMgbWFrZXMgdGhlCj4gYXBwcm9hY2ggcm9idXN0IGFnYWluc3Qgc2hvcnQg
cmVib290IGludGVydmFscyB3aGlsZSBrZWVwaW5nIHRoZSBsb2dpYwo+IHNpbXBsZSBhbmQgZGV0
ZXJtaW5pc3RpYy4KPiAKPiBTaWduZWQtb2ZmLWJ5OiBNaWNoYWVsIENoYW5nIDxtY2hhbmdAc3Vz
ZS5jb20+Cj4gLS0tCj4gZ3J1Yi1jb3JlL25ldC90Y3AuYyB8IDM5ICsrKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrLQo+IDEgZmlsZSBjaGFuZ2VkLCAzOCBpbnNlcnRpb25zKCsp
LCAxIGRlbGV0aW9uKC0pCj4gCj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9uZXQvdGNwLmMgYi9n
cnViLWNvcmUvbmV0L3RjcC5jCj4gaW5kZXggOTNkZWUwY2FhLi5kMDU4OWM0NTggMTAwNjQ0Cj4g
LS0tIGEvZ3J1Yi1jb3JlL25ldC90Y3AuYwo+ICsrKyBiL2dydWItY29yZS9uZXQvdGNwLmMKPiBA
QCAtMjIsNiArMjIsNyBAQAo+ICNpbmNsdWRlIDxncnViL25ldC9uZXRidWZmLmg+Cj4gI2luY2x1
ZGUgPGdydWIvdGltZS5oPgo+ICNpbmNsdWRlIDxncnViL3ByaW9yaXR5X3F1ZXVlLmg+Cj4gKyNp
bmNsdWRlIDxncnViL2RhdGV0aW1lLmg+Cj4gCj4gI2RlZmluZSBUQ1BfU1lOX1JFVFJBTlNNSVNT
SU9OX1RJTUVPVVQgR1JVQl9ORVRfSU5URVJWQUwKPiAjZGVmaW5lIFRDUF9TWU5fUkVUUkFOU01J
U1NJT05fQ09VTlQgR1JVQl9ORVRfVFJJRVMKPiBAQCAtNTUyLDYgKzU1MywzNiBAQCBncnViX25l
dF90Y3BfYWNjZXB0IChncnViX25ldF90Y3Bfc29ja2V0X3Qgc29jaywKPiAgIHJldHVybiBHUlVC
X0VSUl9OT05FOwo+IH0KPiAKPiArLyoKPiArICogRGVyaXZlIGEgdGltZS1iYXNlZCBzb3VyY2Ug
cG9ydCB0byBhdm9pZCByZXVzaW5nIHRoZSBzYW1lIHBvcnQgYWNyb3NzCj4gKyAqIHJlYm9vdHMu
IFRoaXMgaGVscHMgcHJldmVudCBmYWlsdXJlcyBjYXVzZWQgYnkgc2VydmVyIHNpZGUgVENQIHN0
YXRlIChlLmcuCj4gKyAqIFRJTUVfV0FJVCkgZnJvbSBpbnRlcmZlcmluZyB3aXRoIG5ldyBjb25u
ZWN0aW9ucyB1c2luZyB0aGUgc2FtZSBzb2NrZXQuCj4gKyAqCj4gKyAqIFRoZSBiYXNlIHBvcnQg
c3RhcnRzIGF0IDIxNTUwIGFuZCBpbmNyZW1lbnRzIGV2ZXJ5IHNlY29uZCBieSA4IGFjcm9zcyBh
IDUKPiArICogbWludXRlIHdpbmRvdyAoMzAwIHNlY29uZHMpLCBnaXZpbmcgMjQwMCBwb3NzaWJs
ZSBkaXN0aW5jdCBiYXNlIHBvcnRzIHBlcgo+ICsgKiB3aW5kb3cuIEluIHR5cGljYWwgR1JVQiB1
c2FnZSwgdGhlIG51bWJlciBvZiBjb25uZWN0aW9ucyBwZXIgYm9vdCBpcyBzbWFsbCwKPiArICog
c28gcmV1c2UgaXMgZWZmZWN0aXZlbHkgYXZvaWRlZC4KPiArICovCj4gK3N0YXRpYyBncnViX3Vp
bnQxNl90Cj4gK2dldF9pbml0aWFsX2Jhc2VfcG9ydCAodm9pZCkKPiArewo+ICsgIGdydWJfZXJy
X3QgZXJyOwo+ICsgIHN0cnVjdCBncnViX2RhdGV0aW1lIGRhdGU7Cj4gKyAgZ3J1Yl9pbnQ2NF90
IHQgPSAwOwo+ICsgIGdydWJfdWludDY0X3QgciA9IDA7Cj4gKwo+ICsgIGVyciA9IGdydWJfZ2V0
X2RhdGV0aW1lICgmZGF0ZSk7Cj4gKyAgaWYgKGVyciB8fCAhZ3J1Yl9kYXRldGltZTJ1bml4dGlt
ZSAoJmRhdGUsICZ0KSkKCkkgd291bGQgc3VnZ2VzdCB0byB1c2UgZW51bSB0byBjaGVjayBlcnIK
CmVyciAhPSBHUlVCX0VSUl9OT05FCgo+ICsgICAgewo+ICsgICAgICBncnViX2Vycm5vID0gR1JV
Ql9FUlJfTk9ORTsKPiArICAgICAgcmV0dXJuIDIxNTUwOwo+ICsgICAgfQo+ICsKPiArICBncnVi
X2Rpdm1vZDY0ICh0LCAzMDAsICZyKTsKPiArCj4gKyAgcmV0dXJuIDIxNTUwICsgKHIgPDwgMyk7
Cj4gK30KPiArCj4gZ3J1Yl9uZXRfdGNwX3NvY2tldF90Cj4gZ3J1Yl9uZXRfdGNwX29wZW4gKGNo
YXIgKnNlcnZlciwKPiAJCSAgIGdydWJfdWludDE2X3Qgb3V0X3BvcnQsCj4gQEAgLTU2OSwxMyAr
NjAwLDE5IEBAIGdydWJfbmV0X3RjcF9vcGVuIChjaGFyICpzZXJ2ZXIsCj4gICBzdHJ1Y3QgZ3J1
Yl9uZXRfbmV0d29ya19sZXZlbF9pbnRlcmZhY2UgKmluZjsKPiAgIGdydWJfbmV0X25ldHdvcmtf
bGV2ZWxfYWRkcmVzc190IGdhdGV3YXk7Cj4gICBncnViX25ldF90Y3Bfc29ja2V0X3Qgc29ja2V0
Owo+IC0gIHN0YXRpYyBncnViX3VpbnQxNl90IGluX3BvcnQgPSAyMTU1MDsKPiArICBzdGF0aWMg
Z3J1Yl91aW50MTZfdCBpbl9wb3J0Owo+ICAgc3RydWN0IGdydWJfbmV0X2J1ZmYgKm5iOwo+ICAg
c3RydWN0IHRjcGhkciAqdGNwaDsKPiAgIGludCBpOwo+ICAgZ3J1Yl91aW50OF90ICpuYmQ7Cj4g
ICBncnViX25ldF9saW5rX2xldmVsX2FkZHJlc3NfdCBsbF90YXJnZXRfYWRkcjsKPiAKPiArICBp
ZiAoIWluX3BvcnQpCj4gKyAgICB7Cj4gKyAgICAgIGluX3BvcnQgPSBnZXRfaW5pdGlhbF9iYXNl
X3BvcnQgKCk7Cj4gKyAgICAgIGdydWJfZHByaW50ZiAoIm5ldCIsICJiYXNlIHBvcnQ6ICVkXG4i
LCBpbl9wb3J0KTsKPiArICAgIH0KPiArCj4gICBlcnIgPSBncnViX25ldF9yZXNvbHZlX2FkZHJl
c3MgKHNlcnZlciwgJmFkZHIpOwo+ICAgaWYgKGVycikKPiAgICAgcmV0dXJuIE5VTEw7Cj4gLS0g
Cj4gMi41MC4wCj4gCj4gCgpSZXZpZXdlZC1ieTogU3VkaGFrYXIgS3VwcHVzYW15IDxzdWRoYWth
ckBsaW51eC5pYm0uY29tPgoKPiBfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwo+IEdydWItZGV2ZWwgbWFpbGluZyBsaXN0Cj4gR3J1Yi1kZXZlbEBnbnUub3Jn
Cj4gaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAoKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
