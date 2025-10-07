Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 177BFCCA470
	for <grub-devel@archiver.kernel.org>; Tue,  7 Oct 2025 05:23:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v609p-0003Hm-DR; Tue, 07 Oct 2025 01:22:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1v609g-0003H9-AL
 for grub-devel@gnu.org; Tue, 07 Oct 2025 01:22:32 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1v609e-0000or-Kq
 for grub-devel@gnu.org; Tue, 07 Oct 2025 01:22:32 -0400
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 596JYVYn025003;
 Tue, 7 Oct 2025 05:22:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=2MFMKs
 aQrlTLuWkcO5aSFDvR5BhGiokVRp1xGI8aIiA=; b=g+rHLmq6bU5ydEQaR60XfK
 NiKILqTQopa8mzkbimZJgzf3IBEgfa1ELb+fxSQHCXMvBSkWrVxNBtkiMNtXqEtd
 HP1ajT+EwSjvh1LdrK6SgZIUXQxvVHsK8sBveOrk9KeFISD59WzZsKyM0ob4a8Kf
 mspZ2Dn0TPiDV6Vw3xSuKGNpkFfv5mtkFayhOmAdFxl9RzirwlXVsbVGaqo0aaFg
 i7LhQ6Vf5XP1H75v8tzYSBFQub9bG1F+nsP/rcAxHpEcNODwzbz0Oi3lP7+z3YVw
 3qC6I3Srriadan8KSkMW/sdCFNMS/RoVCjz+eRLc7iKgnnyJKC62P4F5Py6ZFUyw
 ==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 49jt0pcsyb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 07 Oct 2025 05:22:26 +0000 (GMT)
Received: from m0353725.ppops.net (m0353725.ppops.net [127.0.0.1])
 by pps.reinject (8.18.1.12/8.18.0.8) with ESMTP id 5975MQMD016122;
 Tue, 7 Oct 2025 05:22:26 GMT
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 49jt0pcsya-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 07 Oct 2025 05:22:26 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5974tcAK000882;
 Tue, 7 Oct 2025 05:22:25 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 49ke9y1t11-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 07 Oct 2025 05:22:25 +0000
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com
 [10.39.53.230])
 by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5975MODL60162448
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 7 Oct 2025 05:22:25 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id CA6445805D;
 Tue,  7 Oct 2025 05:22:24 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 53FF55805C;
 Tue,  7 Oct 2025 05:22:24 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Tue,  7 Oct 2025 05:22:24 +0000 (GMT)
MIME-Version: 1.0
Date: Tue, 07 Oct 2025 10:52:23 +0530
From: Avnish Chouhan <avnish@linux.ibm.com>
To: mchang@suse.com
Cc: grub-devel@gnu.org, ngompa13@gmail.com, mlewando@redhat.com, Daniel
 Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH v2 3/9] util/grub-editenv: add fs_envblk write helper
In-Reply-To: <gkhikcymhujom7r3ap5hhhxhxdxinhbi3utjzr2xbolu33vx7k@55h3eh5bunq3>
References: <mailman.4306.1757927367.1200.grub-devel@gnu.org>
 <69bf54feabed8c47dc40f6981eb9ed5b@linux.ibm.com>
 <gkhikcymhujom7r3ap5hhhxhxdxinhbi3utjzr2xbolu33vx7k@55h3eh5bunq3>
Message-ID: <56a778a5207091b089081f6eb9c2ccb2@linux.ibm.com>
X-Sender: avnish@linux.ibm.com
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=XvT3+FF9 c=1 sm=1 tr=0 ts=68e4a392 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=x6icFKpwvdMA:10 a=mDV3o1hIAAAA:8 a=iox4zFpeAAAA:8
 a=pGLkceISAAAA:8 a=20KFwNOVAAAA:8 a=VnNF1IyMAAAA:8 a=MzoCGt4LOpHy8_FlR6wA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=WzC6qhA0u3u7Ye7llzcV:22
X-Proofpoint-ORIG-GUID: tPqt0xW7mnwExB5KR4iIKyIpDrFLa-WF
X-Proofpoint-GUID: jaGCmYeCaYiSbGkkMZzhKjzax3Ra9T2H
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMDA0MDAwOSBTYWx0ZWRfX6+SOYGvpNI7f
 DBWbQAselWI+ISqPVQwwG5lcjBknlyFyW8scaMz1vH5THcmuP01Y+NfpBImmr9+DGEmdY9Hxw4C
 fp9ODAgUSYaUtfi8ebXp/64qFFz+y3ZmcvvgT6GaSWdOUID22acodc/6N+L4fMPiveJf2B2aVz2
 FOTrgXswy6ufNtlOdKsYkiPzu4U1mFq2Xsw/Quv9+wiOET3xXq7W6QbyQz2WjTuo4YgBhTR1Z48
 rN7jo3yAPXJVvw6eRxI54vUM5AnAmOP5I76HrsmCfvx9GbS1RGIDQ2oUMiu7isLBVCno/K4CUA6
 3VZTqqd+EeRrOwIp0tWGQ18yuLH7YAfFFjFgIPgXUM1ojgz3fOOGSiBeOfyM05msnvs9+TmXVIa
 fxG4JfSww5F+z8z11UQCKGtRT9Zr5g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-06_07,2025-10-06_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 spamscore=0 lowpriorityscore=0 suspectscore=0
 phishscore=0 priorityscore=1501 clxscore=1015 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2509150000 definitions=main-2510040009
Received-SPF: pass client-ip=148.163.158.5; envelope-from=avnish@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gMjAyNS0xMC0wMiAxMToyMywgTWljaGFlbCBDaGFuZyB3cm90ZToKPiBIaSBBdm5pc2gsCj4g
Cj4gVGhhbmtzIGEgbm90IGZvciB0aGUgcmV2aWV3LCBwbGVhc2UgY2hlY2sgbXkgY29tbWVudHMg
YmVsb3cuCj4gCj4gT24gV2VkLCBTZXAgMTcsIDIwMjUgYXQgMDQ6MzQ6NTJQTSArMDUzMCwgQXZu
aXNoIENob3VoYW4gd3JvdGU6Cj4+IE9uIDIwMjUtMDktMTUgMTQ6MzksIGdydWItZGV2ZWwtcmVx
dWVzdEBnbnUub3JnIHdyb3RlOgo+PiAgPiBNZXNzYWdlOiA0Cj4+ID4gRGF0ZTogTW9uLCAxNSBT
ZXAgMjAyNSAxNzowODo0MiArMDgwMAo+PiA+IEZyb206IE1pY2hhZWwgQ2hhbmcgPG1jaGFuZ0Bz
dXNlLmNvbT4KPj4gPiBUbzogVGhlIGRldmVsb3BtZW50IG9mIEdOVSBHUlVCIDxncnViLWRldmVs
QGdudS5vcmc+Cj4+ID4gQ2M6IE5lYWwgR29tcGEgPG5nb21wYTEzQGdtYWlsLmNvbT4sCU1hcnRh
IExld2FuZG93c2thCj4+ID4gCTxtbGV3YW5kb0ByZWRoYXQuY29tPgo+PiA+IFN1YmplY3Q6IFtQ
QVRDSCB2MiAzLzldIHV0aWwvZ3J1Yi1lZGl0ZW52OiBhZGQgZnNfZW52YmxrIHdyaXRlIGhlbHBl
cgo+PiA+IE1lc3NhZ2UtSUQ6IDwyMDI1MDkxNTA5MDg0OC4xMzE5MzctNC1tY2hhbmdAc3VzZS5j
b20+Cj4+ID4KPj4gPiBUaGlzIHBhdGNoIGFkZHMgdGhlIGZ1bmN0aW9uIGZzX2VudmJsa193cml0
ZSB0byB1cGRhdGUgdGhlIHJlc2VydmVkCj4+ID4gZW52aXJvbm1lbnQgYmxvY2sgb24gZGlzay4g
VGhlIGhlbHBlciB0YWtlcyBhbiBpbiBtZW1vcnkgZW52YmxrIGJ1ZmZlcgo+PiA+IGFuZCB3cml0
ZXMgaXQgYmFjayB0byB0aGUgZGV2aWNlIGF0IHRoZSBsb2NhdGlvbiBkZWZpbmVkIGJ5IHRoZQo+
PiA+IGZzX2VudmJsayBzcGVjaWZpY2F0aW9uLiBJdCBwZXJmb3JtcyBzaXplIGNoZWNrcyBhbmQg
dXNlcyBmaWxlIHN5bmMgdG8KPj4gPiBlbnN1cmUgdGhhdCB0aGUgdXBkYXRlZCBkYXRhIGlzIGZs
dXNoZWQuCj4+ID4KPj4gPiBUaGUgaGVscGVyIGlzIGFsc28gYWRkZWQgaW50byB0aGUgZnNfZW52
YmxrIG9wcyB0YWJsZSwgdG9nZXRoZXIgd2l0aCB0aGUKPj4gPiBvcGVuIGhlbHBlciBmcm9tIHRo
ZSBwcmV2aW91cyBwYXRjaC4gV2l0aCB0aGlzIGNoYW5nZSB0aGUgYmFzaWMgaW5wdXQKPj4gPiBh
bmQgb3V0cHV0IHBhdGggZm9yIGFuIGV4dGVybmFsIGVudmlyb25tZW50IGJsb2NrIGlzIGNvbXBs
ZXRlLiBUaGUKPj4gPiBjaG9pY2Ugb2Ygd2hpY2ggdmFyaWFibGVzIHNob3VsZCBiZSB3cml0dGVu
IGV4dGVybmFsbHkgd2lsbCBiZSBoYW5kbGVkCj4+ID4gYnkgbGF0ZXIgcGF0Y2hlcy4KPj4gPgo+
PiA+IFNpZ25lZC1vZmYtYnk6IE1pY2hhZWwgQ2hhbmcgPG1jaGFuZ0BzdXNlLmNvbT4KClJldmll
d2VkLWJ5OsKgQXZuaXNowqBDaG91aGFuwqA8YXZuaXNoQGxpbnV4LmlibS5jb20+CgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
