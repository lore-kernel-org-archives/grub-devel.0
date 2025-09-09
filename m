Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 24D93CA0FED
	for <grub-devel@archiver.kernel.org>; Tue,  9 Sep 2025 05:03:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uvqUz-0007oB-Ez; Tue, 09 Sep 2025 01:02:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uvqUv-0007na-Ty
 for grub-devel@gnu.org; Tue, 09 Sep 2025 01:02:29 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uvqUr-0001De-EX
 for grub-devel@gnu.org; Tue, 09 Sep 2025 01:02:28 -0400
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5893Wl8a018756;
 Tue, 9 Sep 2025 05:02:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=BGU5ww
 70GCz/ewmXUx7jvavZZRuDWX/c9VzzcrkcgwM=; b=KfGu9RM5hrlBRFqzAEAJm/
 N71aDh3qdPcyRby+bCXCuWpjI7Li3UkZ9ML4jpBe0/FOVZNiQEbhZak3Uu1YRX+N
 ouieLSwnkx4Peyh74g0A/mzd9n2aLUeXUc8BzpYDyEgcG8oag7hAeO/s2uQ4n6wC
 6Fsv5F/wYGkIPmWS0xAkPpqJ7PJ8F9v36cAfCAaDG9j7IhWRaOXFz2OoX1hgXRKo
 FlFFNkGqq8MvzEJUPPg0XRWsHEl1udZyJ1hvp8uWvOQ+6sr4iVghh26pu5T7f9Qi
 kjMcfdXc/a3J1wipg3DZx2K18KeXXct7kArNgdvkOVO6t5t9A3CG8Cf/CSwtfOKg
 ==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 490cmwngch-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 09 Sep 2025 05:02:16 +0000 (GMT)
Received: from m0353729.ppops.net (m0353729.ppops.net [127.0.0.1])
 by pps.reinject (8.18.1.12/8.18.0.8) with ESMTP id 5894xDIn024216;
 Tue, 9 Sep 2025 05:02:16 GMT
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 490cmwngcc-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 09 Sep 2025 05:02:16 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5892MidS010613;
 Tue, 9 Sep 2025 05:02:15 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4910smsa9n-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 09 Sep 2025 05:02:15 +0000
Received: from smtpav05.fra02v.mail.ibm.com (smtpav05.fra02v.mail.ibm.com
 [10.20.54.104])
 by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 58952BVB19792154
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 9 Sep 2025 05:02:11 GMT
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 1521320043;
 Tue,  9 Sep 2025 05:02:11 +0000 (GMT)
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id DCF772004D;
 Tue,  9 Sep 2025 05:02:08 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.124.223.219])
 by smtpav05.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Tue,  9 Sep 2025 05:02:08 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3826.700.81\))
Subject: Re: [PATCH] kern: perform NULL check in unregister paths
 (command/extcmd)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <20250908181049.141996-1-ssrish@linux.ibm.com>
Date: Tue, 9 Sep 2025 10:31:55 +0530
Cc: grub-devel@gnu.org, daniel.kiper@oracle.com, phcoder@gmail.com,
 stefanb@linux.ibm.com, nayna@linux.ibm.com, sridharm@linux.ibm.com
Message-Id: <8071235C-21B3-45E6-B486-BFB85A7D853A@linux.ibm.com>
References: <20250908181049.141996-1-ssrish@linux.ibm.com>
To: Srish Srinivasan <ssrish@linux.ibm.com>
X-Mailer: Apple Mail (2.3826.700.81)
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: fQjS46VYIa0vx8I8fWBHxxyIkALsu92D
X-Proofpoint-ORIG-GUID: 6Yrv5jQ1NQH9EpGFULLCHu42B098WTll
X-Authority-Analysis: v=2.4 cv=J52q7BnS c=1 sm=1 tr=0 ts=68bfb4d8 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=yJojWOMRYYMA:10 a=VnNF1IyMAAAA:8 a=hJEgNta4pcJcWx1DPDUA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwOTA2MDAyNSBTYWx0ZWRfX6SrGai9Xw+rw
 bciymqI33XkD3gUPwYP3mkf3jNa9twMZYpz8zQIwzkujIYH5LBr5E90LQiF66zb+YHaqkwmCvGg
 HUMmvMr4/dOnRHoT/JTjgG9fkSk+4A3QokKWW9vCqZ9FSAUHiheObLOBTQz145wu6yXa7gAOo+C
 G51WCRfGVM2Fc83jvlHGrPd0S0zlWf0wCgJanz2WL4PeFk1WH3kd06AQphIrD5lWBI+NjRslxJb
 aGV00pFmQkhKT6MylV8fLUE94ZlFqBAFEQZ/DAEFyf97v1jMVFAH4uZsZvYaEYY65s3k4+kuQGT
 u4NNPLuWwnyeba6jsn4hED5m0p0rgoRupcNArjVp0EAx6iO0IUlVTNkIQ4PVI6HLm9JGXC/b/JK
 gjy3pzX5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-09-08_06,2025-09-08_02,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 clxscore=1015 suspectscore=0 spamscore=0 phishscore=0
 bulkscore=0 adultscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2507300000 definitions=main-2509060025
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

Cgo+IE9uIDggU2VwIDIwMjUsIGF0IDExOjQw4oCvUE0sIFNyaXNoIFNyaW5pdmFzYW4gPHNzcmlz
aEBsaW51eC5pYm0uY29tPiB3cm90ZToKPiAKPiBNYW55IG1vZHVsZXMgY2FsbCBncnViX3VucmVn
aXN0ZXJfe2NvbW1hbmQoKSwgZXh0Y21kKCl9IGZyb20KPiBHUlVCX01PRF9GSU5JKCkgd2l0aG91
dCBjaGVja2luZyBmb3IgYSBmYWlsdXJlIGluIHJlZ2lzdHJhdGlvbi4KPiBUaGlzIGNvdWxkIGxl
YWQgdG8gYSBOVUxMIHBvaW50ZXIgZGVyZWZlcmVuY2UgaW4gdW5yZWdpc3RyYXRpb24uCj4gCj4g
UGVyZm9ybSBleHBsaWNpdCBOVUxMIGNoZWNrIGluIGJvdGggdGhlIHVucmVnaXN0ZXIgaGVscGVy
cy4KPiAKPiBTaWduZWQtb2ZmLWJ5OiBTcmlzaCBTcmluaXZhc2FuIDxzc3Jpc2hAbGludXguaWJt
LmNvbT4KPiAtLS0KPiBncnViLWNvcmUvY29tbWFuZHMvZXh0Y21kLmMgfCAyICsrCj4gZ3J1Yi1j
b3JlL2tlcm4vY29tbWFuZC5jICAgIHwgMiArKwo+IDIgZmlsZXMgY2hhbmdlZCwgNCBpbnNlcnRp
b25zKCspCj4gCj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy9leHRjbWQuYyBiL2dy
dWItY29yZS9jb21tYW5kcy9leHRjbWQuYwo+IGluZGV4IGMyMzZiZTEzYS4uZjE0MjMwNWVkIDEw
MDY0NAo+IC0tLSBhL2dydWItY29yZS9jb21tYW5kcy9leHRjbWQuYwo+ICsrKyBiL2dydWItY29y
ZS9jb21tYW5kcy9leHRjbWQuYwo+IEBAIC0xMzksNiArMTM5LDggQEAgZ3J1Yl9yZWdpc3Rlcl9l
eHRjbWRfbG9ja2Rvd24gKGNvbnN0IGNoYXIgKm5hbWUsIGdydWJfZXh0Y21kX2Z1bmNfdCBmdW5j
LAo+IHZvaWQKPiBncnViX3VucmVnaXN0ZXJfZXh0Y21kIChncnViX2V4dGNtZF90IGV4dCkKPiB7
Cj4gKyAgaWYgKCFleHQpCkZvciBwb2ludGVyLCB1c2UgZXh0ID09IE5VTEwKPiArICAgIHJldHVy
bjsKCkl0IHdvdWxkIGJlIG5pY2UgaWYgYWRkIGVtcHR5IGxpbmUgaGVyZQo+ICAgZ3J1Yl91bnJl
Z2lzdGVyX2NvbW1hbmQgKGV4dC0+Y21kKTsKPiAgIGdydWJfZnJlZSAoZXh0KTsKPiB9Cj4gZGlm
ZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL2NvbW1hbmQuYyBiL2dydWItY29yZS9rZXJuL2NvbW1h
bmQuYwo+IGluZGV4IDU4MTJlMTMxYy4uM2FiOTNjZTIwIDEwMDY0NAo+IC0tLSBhL2dydWItY29y
ZS9rZXJuL2NvbW1hbmQuYwo+ICsrKyBiL2dydWItY29yZS9rZXJuL2NvbW1hbmQuYwo+IEBAIC0x
MDQsNiArMTA0LDggQEAgZ3J1Yl9yZWdpc3Rlcl9jb21tYW5kX2xvY2tkb3duIChjb25zdCBjaGFy
ICpuYW1lLAo+IHZvaWQKPiBncnViX3VucmVnaXN0ZXJfY29tbWFuZCAoZ3J1Yl9jb21tYW5kX3Qg
Y21kKQo+IHsKPiArICBpZiAoIWNtZCkKRm9yIHBvaW50ZXIsIHVzZSBjbWQgPT0gTlVMTAo+ICsg
ICAgcmV0dXJuOwpJdCB3b3VsZCBiZSBuaWNlIGlmIGFkZCBlbXB0eSBsaW5lIGhlcmUKClRoYW5r
cywKU3VkaGFrYXIKPiAgIGlmICgoY21kLT5wcmlvICYgR1JVQl9DT01NQU5EX0ZMQUdfQUNUSVZF
KSAmJiAoY21kLT5uZXh0KSkKPiAgICAgY21kLT5uZXh0LT5wcmlvIHw9IEdSVUJfQ09NTUFORF9G
TEFHX0FDVElWRTsKPiAgIGdydWJfbGlzdF9yZW1vdmUgKEdSVUJfQVNfTElTVCAoY21kKSk7Cj4g
LS0gCj4gMi40OC4xCj4gCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
