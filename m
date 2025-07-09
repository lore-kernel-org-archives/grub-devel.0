Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8A8AEC83F03
	for <grub-devel@archiver.kernel.org>; Wed,  9 Jul 2025 12:01:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uZTUC-0007YK-Ey; Wed, 09 Jul 2025 08:01:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uZTU3-0007Vh-A2
 for grub-devel@gnu.org; Wed, 09 Jul 2025 08:01:09 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uZTU0-0008Tz-T4
 for grub-devel@gnu.org; Wed, 09 Jul 2025 08:01:06 -0400
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5696Fq1x029137;
 Wed, 9 Jul 2025 12:00:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=nTKBR/
 GEfWPNsOPBk4P6OalFWzpPpug74FyNgg8qQik=; b=OTj91SS7VYcOl1Qudzp0gd
 jTyGx79i2f1izPAKf4NGA7SNrJeuxMwb/1/7hwaZmmKcg3jpKoErXfmhAEilD/5Z
 UOcBQSsqAW2FfZaM7/u8XA96In8VmvBMZl4A3rBIRiKDs8HlFBpLVSs0rSg7ipo3
 ihpPTINn3mBeLiAcmhBVHTcyfpEyhzO5EytWEB4naLv2mUjEyFQG2YPAgCsHVoiM
 lP9LllTbv2BdHkZXlwzZGEPvqxowrgSvdYu724XogfvbHg5vUA6EUXLuameCP/HV
 pav8bhA/T1lTp86/C0yFi48bH1JJPBCXK4VCpXI78m2RBz9lJfJF8lt1K8Ln5WiQ
 ==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 47puk4641n-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 09 Jul 2025 12:00:59 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5698NlAM013583;
 Wed, 9 Jul 2025 12:00:58 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 47qgkkysw0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 09 Jul 2025 12:00:57 +0000
Received: from smtpav07.fra02v.mail.ibm.com (smtpav07.fra02v.mail.ibm.com
 [10.20.54.106])
 by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 569C0qYI58786294
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 9 Jul 2025 12:00:52 GMT
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A458C20043;
 Wed,  9 Jul 2025 12:00:52 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 656C620040;
 Wed,  9 Jul 2025 12:00:50 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.39.27.9])
 by smtpav07.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Wed,  9 Jul 2025 12:00:50 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3826.600.51.1.1\))
Subject: Re: [PATCH v3 00/25] Appended Signature Secure Boot Support for
 PowerPC
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <20250707165425.wfzozlvmzaytw7xg@tomti.i.net-space.pl>
Date: Wed, 9 Jul 2025 17:30:38 +0530
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, nayna@linux.ibm.com, ssrish@linux.ibm.com,
 msuchanek@suse.com, mlewando@redhat.com, glin@suse.com,
 stefanb@linux.ibm.com, avnish@linux.ibm.com
Message-Id: <813A7876-5758-4F7C-94A0-A8B4827A2CC4@linux.ibm.com>
References: <20250610155100.440044-1-sudhakar@linux.ibm.com>
 <20250707165425.wfzozlvmzaytw7xg@tomti.i.net-space.pl>
To: Daniel Kiper <dkiper@net-space.pl>
X-Mailer: Apple Mail (2.3826.600.51.1.1)
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNzA5MDEwNiBTYWx0ZWRfX4/Cvt9VRdfsO
 D3DwBOdrrAyDgaUNjlT96I82RF3/qRkOuARHQ0nqI+VhU5zEZGgZvQbQF6JlN0w4pMFR5OMjCO8
 1lSEvCx5A49KWGe3n4458VV/nAhGvnz2ApxZfFquKcItbs8ySDovKRHi2RYed2pHbEzvcwlYIwO
 2IPlqv0DRQPOVgaM+wby99rFwGbCgYzzNkEb2qR6Hea3GT+r7v/YhbVIiL2uY2utbYyN/f3p7O7
 2hl1H7AGWCP2IC+RE4qSucJLbMgkT5s4w5uE8Eas24w0JtTU4mmK57o0zCpe/rx2q/GpjhQidsP
 nP7bwg+FX6lA+ExwdT3sug6DkaZYxVeWQcxVY1DttZkrh04m6hzMnoII9bvQ0PVEy9tm028bzhE
 nUXN3TYHMHXfCo1nTsEXJz7VaRezuitBq1p+hRYs08C6+k+ZC+YdIifUy37zmMWoaqjcwaOy
X-Authority-Analysis: v=2.4 cv=XYeJzJ55 c=1 sm=1 tr=0 ts=686e59fb cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=Wb1JkmetP80A:10 a=hEo-yqma5KZZ25HJjQIA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: LiarM7dw628b18V3IDW2GsO18eEAUtqv
X-Proofpoint-GUID: LiarM7dw628b18V3IDW2GsO18eEAUtqv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.7,FMLib:17.12.80.40
 definitions=2025-07-09_02,2025-07-08_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 suspectscore=0
 mlxscore=0 impostorscore=0 phishscore=0 bulkscore=0 clxscore=1015
 spamscore=0 mlxlogscore=999 classifier=spam authscore=0 authtc=n/a authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2505280000
 definitions=main-2507090106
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

SGkgRGFuaWVsLAoKVGhhbmsgeW91LiBJIGZpeGVkIGl0IG9uIHY0IGFuZCBhbHNvIGFkZHJlc3Nl
ZCBhbGwgeW91ciByZXZpZXcgY29tbWVudHMgaW4gdjQuCgpUaGFua3MsClN1ZGhha2FyCgo+IE9u
IDcgSnVsIDIwMjUsIGF0IDEwOjI04oCvUE0sIERhbmllbCBLaXBlciA8ZGtpcGVyQG5ldC1zcGFj
ZS5wbD4gd3JvdGU6Cj4gCj4gT24gVHVlLCBKdW4gMTAsIDIwMjUgYXQgMDk6MjA6MzRQTSArMDUz
MCwgU3VkaGFrYXIgd3JvdGU6Cj4+IFRoaXMgcGF0Y2ggc2V0IGNvbnRhaW5zIHYzIG9mIHRoZSBj
b25zb2xpZGF0ZWQgdmVyc2lvbiBvZiB0aGUgcGF0Y2gKPj4gc2V0cyBmb3Igc2VjdXJlIGJvb3Qg
dXNpbmcgYXBwZW5kZWQgc2lnbmF0dXJlcyBvbiBwb3dlcnBjLAo+PiByZWJhc2VkIG9uIHRvcCBv
ZiBnaXQgSEVBRC4KPiAKPiBZb3VyIHBhdGNoIHNldCBicmVha3MgYXQgbGVhc3QgdGhpcyB0YXJn
ZXQvcGxhdGZvcm0gcGFpciBidWlsZDoKPiAKPiAgLi9jb25maWd1cmUgLS10YXJnZXQ9aTM4NiAt
LXdpdGgtcGxhdGZvcm09aWVlZTEyNzUgLi4uCj4gIG1ha2UKPiAKPiAga2Vybi9pZWVlMTI3NS9p
bml0LmM6IEluIGZ1bmN0aW9uIOKAmGdydWJfZ2V0X2llZWUxMjc1X3NlY3VyZV9ib2904oCZOgo+
ICBrZXJuL2llZWUxMjc1L2luaXQuYzoxMDM0OjEzOiBlcnJvcjogaW1wbGljaXQgZGVjbGFyYXRp
b24gb2YgZnVuY3Rpb24g4oCYZ3J1Yl9wa3Nfa2V5c3RvcmVfaW5pdOKAmSBbLVdlcnJvcj1pbXBs
aWNpdC1mdW5jdGlvbi1kZWNsYXJhdGlvbl0KPiAgICAgICAgIGVyciA9IGdydWJfcGtzX2tleXN0
b3JlX2luaXQgKCk7Cj4gICAgICAgICAgICAgICBefn5+fn5+fn5+fn5+fn5+fn5+fn5+Cj4gIGtl
cm4vaWVlZTEyNzUvaW5pdC5jOjEwMzQ6NzogZXJyb3I6IG5lc3RlZCBleHRlcm4gZGVjbGFyYXRp
b24gb2Yg4oCYZ3J1Yl9wa3Nfa2V5c3RvcmVfaW5pdOKAmSBbLVdlcnJvcj1uZXN0ZWQtZXh0ZXJu
c10KPiAgICAgICAgIGVyciA9IGdydWJfcGtzX2tleXN0b3JlX2luaXQgKCk7Cj4gICAgICAgICBe
fn4KPiAgY2MxOiBhbGwgd2FybmluZ3MgYmVpbmcgdHJlYXRlZCBhcyBlcnJvcnMKPiAKPiBQbGVh
c2UgZml4IHRoaXMgaXNzdWUuCj4gCj4gRGFuaWVsCgoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
