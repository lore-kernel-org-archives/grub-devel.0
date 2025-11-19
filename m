Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2A36ECF31B4
	for <grub-devel@archiver.kernel.org>; Wed, 19 Nov 2025 12:33:43 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vLhMs-0008WP-9z; Wed, 19 Nov 2025 07:33:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vLhMp-0008V1-Om
 for grub-devel@gnu.org; Wed, 19 Nov 2025 07:32:59 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vLhMm-00059Y-Jy
 for grub-devel@gnu.org; Wed, 19 Nov 2025 07:32:59 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5AJ7J1nl032542;
 Wed, 19 Nov 2025 12:32:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=1eAYgX
 M6x5t3lmpD2HUvEilIap+KX44tzRL3jYPy4rw=; b=Xvx5PwrOF2ZpMqwHu9XLor
 LFWDZzYzuAbhCN7lLHcyxJKf60q5G6err5iaz18SO2cvzal1RrSbjICKkwJI7jU9
 IpeuSLDpUTjvdK7GNKrqYM0OVtkbMboEpriD7tvbsm1WPsTbdMlQM2Jdfs0yae9g
 aLZ9MsjSRXP6jRvroP/GjCDIqq1T5IoO+NSCcht9L4gJlIQfEea/fcAt0fbPFSi5
 YwH8r/CvQcpJp7y/WDMeN7idWETxm1llt7WW8IVuSfeM7KRPKRE1DLmI4U4JxLv3
 WzZo3/43hy/nZmXdy7xysKs8RqbhvV/+ARcoDJtXfaccHNTy0T8EkBhks1M7HpvA
 ==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4aejmsqma1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 19 Nov 2025 12:32:55 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5AJBBS93010411;
 Wed, 19 Nov 2025 12:32:54 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4af3us8rjb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 19 Nov 2025 12:32:54 +0000
Received: from smtpav04.fra02v.mail.ibm.com (smtpav04.fra02v.mail.ibm.com
 [10.20.54.103])
 by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5AJCWoBd53150132
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 19 Nov 2025 12:32:50 GMT
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id C540F20043;
 Wed, 19 Nov 2025 12:32:50 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 1F26D20040;
 Wed, 19 Nov 2025 12:32:50 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.39.26.40])
 by smtpav04.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Wed, 19 Nov 2025 12:32:49 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.200.81.1.6\))
Subject: Re: [PATCH] linux/ofpath: Add missing strdup failure checks
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <aR2z+z/Y6q4B6QiQ@tomti.i.net-space.pl>
Date: Wed, 19 Nov 2025 18:02:38 +0530
Cc: Avnish Chouhan <avnish@linux.ibm.com>, grub-devel@gnu.org
Message-Id: <BD06EFE1-2E2C-4C2A-9304-1B51929A202B@linux.ibm.com>
References: <mailman.57.1763485283.27328.grub-devel@gnu.org>
 <af4acc714c7c5a9b72f7894d06489ece@linux.ibm.com>
 <32521E84-8444-40E9-9A0F-8AA374051B4A@linux.ibm.com>
 <aR2z+z/Y6q4B6QiQ@tomti.i.net-space.pl>
To: Daniel Kiper <daniel.kiper@oracle.com>
X-Mailer: Apple Mail (2.3864.200.81.1.6)
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: glGtij74H9Ir8Kyf0H2NLy28UjvN6fsw
X-Authority-Analysis: v=2.4 cv=Rv3I7SmK c=1 sm=1 tr=0 ts=691db8f7 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=6UeiqGixMTsA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=mDV3o1hIAAAA:8 a=yPCof4ZbAAAA:8 a=VnNF1IyMAAAA:8 a=LTksuULPcxesWSsQ1LsA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: glGtij74H9Ir8Kyf0H2NLy28UjvN6fsw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTE1MDAzMiBTYWx0ZWRfX7xEcE8A5+Fp2
 vI06ChOCd/gPZq77McV3Ssp5QCAILV+1itbm0E8h+TD9QKyMpwwnFh5KmxiIhIZd9r48K8r64LE
 5qb9tjNCUFWXQO61AIVhEhwJOa26H0zSLfO7T2sdcLI2LvMJ45pOBRGWk+u+LCgEsPlPBpL+pmV
 IgJGfkzZ2O6GS2n2ovYBkiDKYAPt4IYYC4RglTeVyBoul7poRPWZW0LgDsxte7hrdvm7q0gzCDg
 WZevURCeQ4+moeBoX9MciNbcqJ10HJBW9cBA82gfIflvpcqO5Y7Ew4YLTVCrd4UoFXmWjfNmnzj
 OpRcUkqjTbT7hLyuIPFlPvnXIjFjF/SA1S7kD31iSftcYZ+5iGfxK5FRVHQY2XRQ4G/ZxzBUGY/
 alNlMezhh/iyAl4O81GSsyskytvq+Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-19_03,2025-11-18_02,2025-10-01_01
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

Cgo+IE9uIDE5IE5vdiAyMDI1LCBhdCA1OjQx4oCvUE0sIERhbmllbCBLaXBlciA8ZGFuaWVsLmtp
cGVyQG9yYWNsZS5jb20+IHdyb3RlOgo+IAo+IE9uIFdlZCwgTm92IDE5LCAyMDI1IGF0IDAzOjIz
OjUzUE0gKzA1MzAsIFN1ZGhha2FyIEt1cHB1c2FteSB3cm90ZToKPj4+IE9uIDE5IE5vdiAyMDI1
LCBhdCAyOjI24oCvUE0sIEF2bmlzaCBDaG91aGFuIDxhdm5pc2hAbGludXguaWJtLmNvbT4gd3Jv
dGU6Cj4+PiBPbiAyMDI1LTExLTE4IDIyOjMxLCBncnViLWRldmVsLXJlcXVlc3RAZ251Lm9yZyB3
cm90ZToKPj4+PiBNZXNzYWdlOiAyCj4+Pj4gRGF0ZTogVHVlLCAxOCBOb3YgMjAyNSAxOTo1NToz
OSArMDUzMAo+Pj4+IEZyb206IFN1ZGhha2FyIEt1cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJt
LmNvbT4KPj4+PiBUbzogZ3J1Yi1kZXZlbEBnbnUub3JnCj4+Pj4gQ2M6IFN1ZGhha2FyIEt1cHB1
c2FteSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4sIHNzcmlzaEBsaW51eC5pYm0uY29tLAo+Pj4+
IHNyaWRoYXJtQGxpbnV4LmlibS5jb20sIHN0ZWZhbmJAbGludXguaWJtLmNvbQo+Pj4+IFN1Ympl
Y3Q6IFtQQVRDSF0gbGludXgvb2ZwYXRoOiBBZGQgbWlzc2luZyBzdHJkdXAgZmFpbHVyZSBjaGVj
a3MKPj4+PiBNZXNzYWdlLUlEOiA8MjAyNTExMTgxNDI1MzkuMzg0NjctMS1zdWRoYWthckBsaW51
eC5pYm0uY29tPgo+Pj4+IFNlZ21lbnRhdGlvbiBmYXVsdHMgb3IgdW5kZWZpbmVkIGJlaGF2aW91
ciBtYXkgcmVzdWx0IGZyb20gYSBudWxsIHBvaW50ZXIKPj4+PiBkZXJlZmVyZW5jZSBpbiBzdHJp
cF90cmFpbGluZ19kaWdpdHMgYW5kIGdydWJfdXRpbF9kZXZuYW1lX3RvX29mcGF0aCBpZgo+Pj4+
IHN0cmR1cCgpIGZhaWxzLiBUaGVyZWZvcmUsIEkgYWRkZWQgYSBOVUxMIGNoZWNrIHRvIGZpeCB0
aGlzLgo+Pj4+IFNpZ25lZC1vZmYtYnk6IFN1ZGhha2FyIEt1cHB1c2FteSA8c3VkaGFrYXJAbGlu
dXguaWJtLmNvbT4KPj4+PiAtLS0KPj4+PiBncnViLWNvcmUvb3NkZXAvbGludXgvb2ZwYXRoLmMg
fCAxMSArKysrKysrKysrKwo+Pj4+IDEgZmlsZSBjaGFuZ2VkLCAxMSBpbnNlcnRpb25zKCspCj4+
Pj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9vc2RlcC9saW51eC9vZnBhdGguYyBiL2dydWItY29y
ZS9vc2RlcC9saW51eC9vZnBhdGguYwo+Pj4+IGluZGV4IGE2MTUzZDM1OS4uYWRlNTIyMGRiIDEw
MDY0NAo+Pj4+IC0tLSBhL2dydWItY29yZS9vc2RlcC9saW51eC9vZnBhdGguYwo+Pj4+ICsrKyBi
L2dydWItY29yZS9vc2RlcC9saW51eC9vZnBhdGguYwo+Pj4+IEBAIC02OTUsNiArNjk1LDkgQEAg
c3RyaXBfdHJhaWxpbmdfZGlnaXRzIChjb25zdCBjaGFyICpwKQo+Pj4+ICBjaGFyICpuZXcsICpl
bmQ7Cj4+Pj4gIG5ldyA9IHN0cmR1cCAocCk7Cj4+Pj4gKyAgaWYgKG5ldyA9PSBOVUxMKQo+Pj4+
ICsgICAgcmV0dXJuIE5VTEw7Cj4+Pj4gKwo+Pj4+ICBlbmQgPSBuZXcgKyBzdHJsZW4obmV3KSAt
IDE7Cj4+Pj4gIHdoaWxlIChlbmQgPj0gbmV3KQo+Pj4+ICAgIHsKPj4+PiBAQCAtNzE1LDcgKzcx
OCwxNSBAQCBncnViX3V0aWxfZGV2bmFtZV90b19vZnBhdGggKGNvbnN0IGNoYXIgKnN5c19kZXZu
YW1lKQo+Pj4+ICBkZXZpY2UgPSBnZXRfYmFzZW5hbWUgKG5hbWVfYnVmKTsKPj4+PiAgZGV2bm9k
ZSA9IHN0cmlwX3RyYWlsaW5nX2RpZ2l0cyAobmFtZV9idWYpOwo+Pj4+ICsgIGlmIChkZXZub2Rl
ID09IE5VTEwpCj4+PiAKPj4+IEhpIFN1ZGhha2FyLAo+Pj4gCj4+PiBUaGlzIGNoYW5nZSB3aWxs
IGxlYWQgdG8gYSBtZW1vcnkgbGVhay4gWW91IG5lZWQgdG8gYWRkICJmcmVlIChuYW1lX2J1Zik7
IiBoZXJlIGJlZm9yZSByZXR1bmluZyEKPj4+IAo+Pj4+ICsgICAgcmV0dXJuIE5VTEw7Cj4+Pj4g
Kwo+Pj4+ICBkZXZpY2Vub2RlID0gc3RyaXBfdHJhaWxpbmdfZGlnaXRzIChkZXZpY2UpOwo+Pj4+
ICsgIGlmIChkZXZpY2Vub2RlID09IE5VTEwpCj4+Pj4gKyAgICB7Cj4+Pj4gKyAgICAgIGZyZWUg
KGRldm5vZGUpOwo+Pj4gCj4+PiBBbmQgaGVyZSB0b28sICJmcmVlIChuYW1lX2J1Zik7Ii4uLi4u
Lgo+Pj4gCj4+IAo+PiBUaGFuayB5b3UgQXZuaXNoIGZvciB0aGUgcmV2aWV3LiBJIHdpbGwgZml4
IGl0IG9uIHYxLgo+IAo+IFRoaXMgcGF0Y2ggaXMgaW4uIFNvLCBwbGVhc2UgcHJvdmlkZSBhIGZp
eCBvbiB0b3Agb2YgaXQuCj4gCj4gRGFuaWVsCgpIaSBEYW5pZWwsCgpJIGNvdWxkIG5vdCBzZWUg
dGhpcyBwYXRjaCBpbiBodHRwczovL2NnaXQuZ2l0LnNhdmFubmFoLmdudS5vcmcvY2dpdC9ncnVi
LmdpdC8KClRoYW5rcywKU3VkaGFrYXIKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
