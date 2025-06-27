Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 56A80C77B7F
	for <grub-devel@archiver.kernel.org>; Fri, 27 Jun 2025 14:40:30 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uVAFB-0005MU-Es; Fri, 27 Jun 2025 10:39:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uVAF9-0005MJ-TI
 for grub-devel@gnu.org; Fri, 27 Jun 2025 10:39:55 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uVAF7-0002eL-G5
 for grub-devel@gnu.org; Fri, 27 Jun 2025 10:39:55 -0400
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 55R8URH8031557
 for <grub-devel@gnu.org>; Fri, 27 Jun 2025 14:39:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=HCiHBe
 EtWd7hagb0Teikt+gg6qBCdPfRReNBBE7NkDs=; b=meetlHubyuigoRzO1O1kMc
 z02BO10WPrZ9A7NMeseTRdrLVskMb/CEm/7yRJTkPBsUzpVtt3l4qHmMpOypI3X+
 8Fm4LDRsNqMXhbrAu72vjAoyqG/lIi34xraOBJb4xVuzBVEldlqiX8OsO8nA9eE5
 2o7xA/Z/I7iOodKqVnYJMYbZd4+6Tk8II42+9vKg/WwO4U16msFo1JGyGZU4EBjm
 DoRqGBsOWDW+YLWvuekheYxrh8MJ8j/x1ETgm4DoYr3H0ODN/Pn9rFQxTG9CrpmD
 ekYg0E5mMTLMM3FGM59LuKUg1Jx6wkiOHVqGgw1KF0rZSxT1/sgHGmtspnqOqgQw
 ==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 47dj5udwd9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Fri, 27 Jun 2025 14:39:50 +0000 (GMT)
Received: from m0356516.ppops.net (m0356516.ppops.net [127.0.0.1])
 by pps.reinject (8.18.0.8/8.18.0.8) with ESMTP id 55REdLWf032442
 for <grub-devel@gnu.org>; Fri, 27 Jun 2025 14:39:50 GMT
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 47dj5udwd5-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 27 Jun 2025 14:39:50 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 55REBsRl014775;
 Fri, 27 Jun 2025 14:39:49 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 47e9s2v9h9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 27 Jun 2025 14:39:49 +0000
Received: from smtpav04.fra02v.mail.ibm.com (smtpav04.fra02v.mail.ibm.com
 [10.20.54.103])
 by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 55REdlrX51249528
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 27 Jun 2025 14:39:47 GMT
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A54E72004B;
 Fri, 27 Jun 2025 14:39:47 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 07B7420043;
 Fri, 27 Jun 2025 14:39:47 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.39.23.22])
 by smtpav04.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Fri, 27 Jun 2025 14:39:46 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3826.600.51.1.1\))
Subject: Re: [PATCH v2 2/2] efi/tpcm: Add complete support of TPCM module
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <20250627074229.31458-3-chench246@gmail.com>
Date: Fri, 27 Jun 2025 20:09:35 +0530
Cc: khaliidcaliy@gmail.com, chench246 <chench246@gmail.com>
Message-Id: <A91BE289-D1F8-4489-8251-8A8C50AA328B@linux.ibm.com>
References: <20250515192659.3896-1-khaliidcaliy@gmail.com>
 <20250627074229.31458-1-chench246@gmail.com>
 <20250627074229.31458-3-chench246@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3826.600.51.1.1)
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: wafmigi3WQSqFfFpUjWBpf5md6xanYku
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNjI3MDExOCBTYWx0ZWRfX53+dSbsTTOXq
 9+u8QZRmCv7i8w1vbkIr+vXFBhL17CoTP7ugc6rf1MboF6i6gI6DShfjUpdNrUA3xKG+jRPEcet
 2l5NK3G2k736tJnwYBfLQkKx3x8X0zMLvmQz0zts3NW+u7GTAAur2s1H9IedzBx5sK5/BD604Kk
 QgmnCINvWmtOaK/6Vxb1KUVc69neWtO26gcHiVhIvjKaxQR75EyrOaDnoWaJjy/96Uy3v+en89F
 UuOa6juTcmGq3elU4sJI1Z5rVZ8JwYYJdUtvx6EaTn9yhTC6djxFQb01a7EVOjtRXrIHA91QEIF
 hrrZqyU3RFwEgbNwoth9saufw/IfoD02OfA9AXmtu3ypuhZ99mKvZJbKKPKWsogNbde+Q177b4b
 VLp2eyVC7SotNmWl9Tw/iXkvXw1QrHupioWSpwsZNg4ljCNfj80iCQpJcICnuyrJdlah3174
X-Authority-Analysis: v=2.4 cv=MshS63ae c=1 sm=1 tr=0 ts=685ead36 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=6IFa9wvqVegA:10 a=mDV3o1hIAAAA:8 a=pGLkceISAAAA:8
 a=IkFB0bcv4mGXy3GjMsEA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: NmCd7GL71_hug1hBSDudAkx-nTJ1G9Yc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.7,FMLib:17.12.80.40
 definitions=2025-06-27_04,2025-06-26_05,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 mlxscore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 mlxlogscore=999 impostorscore=0
 clxscore=1015 phishscore=0 malwarescore=0 suspectscore=0 adultscore=0
 priorityscore=1501 classifier=spam authscore=0 authtc=n/a authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2505280000
 definitions=main-2506270118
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

Cgo+IE9uIDI3IEp1biAyMDI1LCBhdCAxOjEy4oCvUE0sIGNoZW5jaDI0NiA8Y2hlbmNoMjQ2QGdt
YWlsLmNvbT4gd3JvdGU6Cj4gCj4gVFBDTShUcnVzdGVkIFBsYXRmb3JtIENvbnRyb2wgTW9kdWxl
KSBpcyBhIENoaW5lc2Ugc3RhbmRhcmQgYW5kIGhhcyBzaW1pbGFyIGZ1bmN0aW9uCj4gdG8gdHBt
LCBidXQgdHBjbSBhZGRzIHRoZSBmdW5jdGlvbiBvZiBhY3RpdmUgbW9uaXRvcmluZyBhbmQgY29u
dHJvbCB0byB0aGUgc3lzdGVtLgo+IEl0IGNhbiByZWFsaXplIGFjdGl2ZSBzdGFydHVwIG1lYXN1
cmVtZW50IHdoZW4gdGhlIHN5c3RlbSBzdGFydHMsYXMgd2VsbCBhcyBkeW5hbWljCj4gbWVhc3Vy
ZW1lbnQgYW5kIG1vbml0b3Jpbmcgd2hlbiB0aGUgcHJvZ3JhbSBpcyBydW5uaW5nLCBmdXJ0aGVy
IGVuaGFuY2UgdGhlIHNlY3VyaXR5Cj4gb2YgdGhlIHN5c3RlbS4KPiAKPiBTaWduZWQtb2ZmLWJ5
OiBoYW8gY2hlbiA8Y2hlbmNoMjQ2QGdtYWlsLmNvbT4KPiAtLS0KPiBncnViLWNvcmUvTWFrZWZp
bGUuY29yZS5kZWYgfCAgNyArKysKPiBncnViLWNvcmUvY29tbWFuZHMvdHBjbS5jICAgfCA5OSAr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrCj4gMiBmaWxlcyBjaGFuZ2VkLCAx
MDYgaW5zZXJ0aW9ucygrKQo+IGNyZWF0ZSBtb2RlIDEwMDc1NSBncnViLWNvcmUvY29tbWFuZHMv
dHBjbS5jCj4gCj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZiBiL2dy
dWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZgo+IGluZGV4IDI0ZThjODQzNy4uZmMzMWRiY2E0IDEw
MDY0NAo+IC0tLSBhL2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZgo+ICsrKyBiL2dydWItY29y
ZS9NYWtlZmlsZS5jb3JlLmRlZgo+IEBAIC0yNjAwLDYgKzI2MDAsMTMgQEAgbW9kdWxlID0gewo+
ICAgY3BwZmxhZ3MgPSAnLUkkKHNyY2RpcikvbGliL3RzczIgLUkkKHNyY2RpcikvbGliL2xpYnRh
c24xLWdydWInOwo+IH07Cj4gCj4gK21vZHVsZSA9IHsKPiArICBuYW1lID0gdHBjbTsKPiArICBj
b21tb24gPSBjb21tYW5kcy90cGNtLmM7Cj4gKyAgZWZpID0gY29tbWFuZHMvZWZpL3RwY20uYzsK
PiArICBlbmFibGUgPSB4ODZfNjRfZWZpOwo+ICt9Owo+ICsKPiBtb2R1bGUgPSB7Cj4gICBuYW1l
ID0gdHI7Cj4gICBjb21tb24gPSBjb21tYW5kcy90ci5jOwo+IGRpZmYgLS1naXQgYS9ncnViLWNv
cmUvY29tbWFuZHMvdHBjbS5jIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL3RwY20uYwo+IG5ldyBmaWxl
IG1vZGUgMTAwNzU1Cj4gaW5kZXggMDAwMDAwMDAwLi4xYzhiZDc3Y2UKPiAtLS0gL2Rldi9udWxs
Cj4gKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL3RwY20uYwo+IEBAIC0wLDAgKzEsOTkgQEAKPiAr
LyoKPiArICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKPiArICogIENvcHly
aWdodCAoQykgMjAxOCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCj4gKyAqCj4gKyAq
ICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBt
b2RpZnkKPiArICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGlj
IExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5Cj4gKyAqICB0aGUgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0
aW9uLCBlaXRoZXIgdmVyc2lvbiAzIG9mIHRoZSBMaWNlbnNlLCBvcgo+ICsgKiAgKGF0IHlvdXIg
b3B0aW9uKSBhbnkgbGF0ZXIgdmVyc2lvbi4KPiArICoKPiArICogIEdSVUIgaXMgZGlzdHJpYnV0
ZWQgaW4gdGhlIGhvcGUgdGhhdCBpdCB3aWxsIGJlIHVzZWZ1bCwKPiArICogIGJ1dCBXSVRIT1VU
IEFOWSBXQVJSQU5UWTsgd2l0aG91dCBldmVuIHRoZSBpbXBsaWVkIHdhcnJhbnR5IG9mCj4gKyAq
ICBNRVJDSEFOVEFCSUxJVFkgb3IgRklUTkVTUyBGT1IgQSBQQVJUSUNVTEFSIFBVUlBPU0UuICBT
ZWUgdGhlCj4gKyAqICBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBmb3IgbW9yZSBkZXRhaWxz
Lgo+ICsgKgo+ICsgKiAgWW91IHNob3VsZCBoYXZlIHJlY2VpdmVkIGEgY29weSBvZiB0aGUgR05V
IEdlbmVyYWwgUHVibGljIExpY2Vuc2UKPiArICogIGFsb25nIHdpdGggR1JVQi4gIElmIG5vdCwg
c2VlIDxodHRwOi8vd3d3LmdudS5vcmcvbGljZW5zZXMvPi4KPiArICoKPiArICogIENvcmUgVFBD
TSBzdXBwb3J0IGNvZGUuCj4gKyAqLwo+ICsKPiArI2luY2x1ZGUgPGdydWIvZXJyLmg+Cj4gKyNp
bmNsdWRlIDxncnViL3ZlcmlmeS5oPgo+ICsjaW5jbHVkZSA8Z3J1Yi9kbC5oPgo+ICsjaW5jbHVk
ZSA8Z3J1Yi9lZmkvdHBjbS5oPgo+ICsKPiArR1JVQl9NT0RfTElDRU5TRSAoIkdQTHYzKyIpOwo+
ICsKPiArc3RhdGljIGNoYXIgY29udGV4dF9idWZbVFBDTV9NQVhfQlVGX1NJWkVdOwo+ICsKPiAr
c3RhdGljIGdydWJfZXJyX3QgZ3J1Yl90cGNtX3ZlcmlmeV9pbml0KGdydWJfZmlsZV90IGlvLAo+
ICsgICAgICAgICAgICAgICAgICAgICAgZW51bSBncnViX2ZpbGVfdHlwZSB0eXBlLAo+ICsgICAg
ICAgICAgICAgICAgICAgICAgdm9pZCAqKmNvbnRleHQsIAo+ICsgICAgICAgICAgICAgICAgICAg
ICAgZW51bSBncnViX3ZlcmlmeV9mbGFncyAqZmxhZ3MpCgpIaSAgaGFvIGNoZW4sCgpQbGVhc2Ug
dXNlIHRoZSBzaW5nbGUgc3BhY2UgYWZ0ZXIgZnVuY3Rpb24gbmFtZSBhbmQgbmV3bGluZSBhZnRl
ciByZXR1cm4gdHlwZSB3aGVuIGRlY2xhcmUgYW5kIGRlZmluaW5nIGZ1bmN0aW9uLiBDb3JyZWN0
IGl0IGV2ZXJ5IHdoZXJlLgoKc3RhdGljIGdydWJfZXJyX3QKZ3J1Yl90cGNtX3ZlcmlmeV9pbml0
IChncnViX2ZpbGVfdCBpbywgZW51bSBncnViX2ZpbGVfdHlwZSB0eXBlLCB2b2lkICoqY29udGV4
dCwKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGVudW0gZ3J1Yl92ZXJpZnlf
ZmxhZ3MgKmZsYWdzKQoKPiArewo+ICsgICAgZ3J1Yl9tZW1zZXQoY29udGV4dF9idWYsIDAsIFRQ
Q01fTUFYX0JVRl9TSVpFKTsKClVzZSBzaW5nbGUgc3BhY2UgYWZ0ZXIgZnVuY3Rpb24gbmFtZSB3
aGVuIGNhbGxpbmcgdGhlIGZ1bmN0aW9uIAoKZ3J1Yl9tZW1zZXQgKGNvbnRleHRfYnVmLCAwLCBU
UENNX01BWF9CVUZfU0laRSk7CgoKPiArICAgIGdydWJfc25wcmludGYoY29udGV4dF9idWYsIFRQ
Q01fTUFYX0JVRl9TSVpFLCAiJWR8JXMiLCAodHlwZSAmIEdSVUJfRklMRV9UWVBFX01BU0spLCBp
by0+bmFtZSk7ClVzZSBzcGFjZSBiZWZvcmUgKCkKPiArICAgICpjb250ZXh0ID0gY29udGV4dF9i
dWY7Cj4gKyAgICAqZmxhZ3MgfD0gR1JVQl9WRVJJRllfRkxBR1NfU0lOR0xFX0NIVU5LOwo+ICsK
PiArICAgIHJldHVybiBHUlVCX0VSUl9OT05FOwo+ICt9Cj4gKwo+ICtzdGF0aWMgZ3J1Yl9lcnJf
dCBncnViX3RwY21fdmVyaWZ5X3dyaXRlKHZvaWQgKmNvbnRleHQsIHZvaWQgKmJ1ZiAsIGdydWJf
c2l6ZV90IHNpemUgKQpVc2UgaXQgbGlrZSAKc3RhdGljIGdydWJfZXJyX3QgCmdydWJfdHBjbV92
ZXJpZnlfd3JpdGUgKHZvaWQgKmNvbnRleHQsIHZvaWQgKmJ1ZiAsIGdydWJfc2l6ZV90IHNpemUg
KQoKPiArewo+ICsgICAgcmV0dXJuIGdydWJfdHBjbV9tZWFzdXJlX21lbW9yeShjb250ZXh0LCAo
Z3J1Yl9hZGRyX3QpYnVmLCBzaXplKTsKPiArfQo+ICsKPiArc3RhdGljIGdydWJfZXJyX3QgZ3J1
Yl90cGNtX3ZlcmlmeV9zdHJpbmcgKGNoYXIgKnN0ciwgZW51bSBncnViX3ZlcmlmeV9zdHJpbmdf
dHlwZSB0eXBlKQpVc2UgaXQgbGlrZSAKc3RhdGljIGdydWJfZXJyX3QgCmdydWJfdHBjbV92ZXJp
Znlfc3RyaW5nIChjaGFyICpzdHIsIGVudW0gZ3J1Yl92ZXJpZnlfc3RyaW5nX3R5cGUgdHlwZSkK
PiArewo+ICsgICAgY29uc3QgY2hhciAqcHJlZml4ID0gTlVMTDsKPiArICAgIGNoYXIgKmRlc2Ny
aXB0aW9uLCAqY29udGV4dDsKPiArICAgIGdydWJfZXJyX3Qgc3RhdHVzOwo+ICsKPiArICAgIHN3
aXRjaCAodHlwZSkKPiArICAgIHsKPiArICAgIGNhc2UgR1JVQl9WRVJJRllfS0VSTkVMX0NNRExJ
TkU6Cj4gKyAgICAgIHByZWZpeCA9ICJrZXJuZWxfY21kbGluZTogIjsKPiArICAgICAgYnJlYWs7
Cj4gKyAgICBjYXNlIEdSVUJfVkVSSUZZX01PRFVMRV9DTURMSU5FOgo+ICsgICAgICBwcmVmaXgg
PSAibW9kdWxlX2NtZGxpbmU6ICI7Cj4gKyAgICAgIGJyZWFrOwo+ICsgICAgY2FzZSBHUlVCX1ZF
UklGWV9DT01NQU5EOgo+ICsgICAgICBwcmVmaXggPSAiZ3J1Yl9jbWQ6ICI7Cj4gKyAgICAgIGJy
ZWFrOwo+ICsgICAgfQo+ICsKPiArICAgIGNvbnRleHQgPSBncnViX3phbGxvYyhncnViX3N0cmxl
biAoc3RyKSArIGdydWJfc3RybGVuIChwcmVmaXgpICsgMSArIDQpOyAgLyogNCBmb3IgdHlwZSAq
LwpVc2Ugc3BhY2UgYmVmb3JlICgpICBsaWtlCiBjb250ZXh0ID0gZ3J1Yl96YWxsb2MgKGdydWJf
c3RybGVuIChzdHIpICsgZ3J1Yl9zdHJsZW4gKHByZWZpeCkgKyAxICsgNCk7ICAvKiA0IGZvciB0
eXBlICovCj4gKyAgICBpZiAoIWNvbnRleHQpCgpVc2UgY29udGV4dCAhPSBOVUxMCgo+ICsgICAg
ICAgIHJldHVybiBncnViX2Vycm5vOwo+ICsKPiArICAgIGdydWJfc25wcmludGYoY29udGV4dCwg
NCwgIiVkfCIsICh0eXBlICYgR1JVQl9GSUxFX1RZUEVfTUFTSykpOwo+ICsgICAgZGVzY3JpcHRp
b24gPSBjb250ZXh0ICsgZ3J1Yl9zdHJsZW4oY29udGV4dCk7Cj4gKyAgICBncnViX21lbWNweShk
ZXNjcmlwdGlvbiwgcHJlZml4LCBncnViX3N0cmxlbiAocHJlZml4KSk7Cj4gKyAgICBncnViX21l
bWNweShkZXNjcmlwdGlvbiArIGdydWJfc3RybGVuIChwcmVmaXgpLCBzdHIsIGdydWJfc3RybGVu
IChzdHIpICsgMSk7ClVzZSBzcGFjZSBiZWZvcmUgKCkgIGZvciBhbGwgdGhlIGFib3ZlIGZ1bmN0
aW9ucwoKPiArCj4gKyAgICBzdGF0dXMgPSBncnViX3RwY21fbWVhc3VyZV9tZW1vcnkoY29udGV4
dCwgKGdydWJfYWRkcl90KXN0ciwgZ3J1Yl9zdHJsZW4oc3RyKSk7ClVzZSBzcGFjZSBiZWZvcmUg
KCkgIGxpa2UgIApzdGF0dXMgPSBncnViX3RwY21fbWVhc3VyZV9tZW1vcnkgKGNvbnRleHQsIChn
cnViX2FkZHJfdCkgc3RyLCBncnViX3N0cmxlbiAoc3RyKSk7Cgo+ICsKPiArICAgIGdydWJfZnJl
ZShjb250ZXh0KTsKPiArCj4gKyAgICByZXR1cm4gc3RhdHVzOwo+ICt9Cj4gKwo+ICtzdHJ1Y3Qg
Z3J1Yl9maWxlX3ZlcmlmaWVyIGdydWJfdHBjbV92ZXJpZmllciA9IHsKPiArICAgIC5uYW1lID0g
InRwY20iLAo+ICsgICAgLmluaXQgID0gZ3J1Yl90cGNtX3ZlcmlmeV9pbml0LAo+ICsgICAgLndy
aXRlID0gZ3J1Yl90cGNtX3ZlcmlmeV93cml0ZSwKPiArICAgIC52ZXJpZnlfc3RyaW5nID0gZ3J1
Yl90cGNtX3ZlcmlmeV9zdHJpbmcsCj4gK307Cj4gKwo+ICtHUlVCX01PRF9JTklUICh0cGNtKQo+
ICt7Cj4gKyAgICBncnViX3ZlcmlmaWVyX3JlZ2lzdGVyKCZncnViX3RwY21fdmVyaWZpZXIpOwpV
c2Ugc3BhY2UgYmVmb3JlICgpICBsaWtlIApncnViX3ZlcmlmaWVyX3JlZ2lzdGVyICgmZ3J1Yl90
cGNtX3ZlcmlmaWVyKTsKPiArfQo+ICsKPiArR1JVQl9NT0RfRklOSSAodHBjbSkKPiArewo+ICsg
ICAgZ3J1Yl92ZXJpZmllcl91bnJlZ2lzdGVyKCZncnViX3RwY21fdmVyaWZpZXIpOwpVc2Ugc3Bh
Y2UgYmVmb3JlICgpICBsaWtlCmdydWJfdmVyaWZpZXJfdW5yZWdpc3RlciAoJmdydWJfdHBjbV92
ZXJpZmllcik7Cj4gK30KPiArCj4gLS0gCj4gMi4xNy4xCj4gClRoYW5rcywKU3VkaGFrYXIKPiBf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwo+IEdydWItZGV2
ZWwgbWFpbGluZyBsaXN0Cj4gR3J1Yi1kZXZlbEBnbnUub3JnCj4gaHR0cHM6Ly9saXN0cy5nbnUu
b3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAoKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2
ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCg==
