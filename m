Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EDC8EC87FCB
	for <grub-devel@archiver.kernel.org>; Tue, 12 Aug 2025 05:01:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ulh8a-00065U-J4; Tue, 12 Aug 2025 01:01:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1ulh8V-000651-E7
 for grub-devel@gnu.org; Tue, 12 Aug 2025 01:01:23 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1ulh8R-0006iz-94
 for grub-devel@gnu.org; Tue, 12 Aug 2025 01:01:22 -0400
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 57BKWaQ8015213;
 Tue, 12 Aug 2025 05:01:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=H9WUjN
 s4JQf/r/sElEUBgap7CZENvbgTj06mAiZC0rc=; b=V1FZRG9beP3UXcpJCHnof4
 UabpI1nbhvGCJ3RYSd5zxJylHqveIS9n79O4IDDjRS7LCJ4A8gOZr7Hf+6AVP5yF
 JhIoLOnHRP4w119TWr60ntQL7YKG8gofciaLWJ7d+nCm1R5iEuODDGzDxNdAKu3Q
 mrueoIyIuPkwQEpPcrvlNMtK+ermnVGBntJmfbHgVxu/4Z6F5bctULNbypLC+O/O
 ZLmm2vxQ5O76WJimR0swnS4mQXDO8p572x9lhE/gyDbsXIrnYba/uLnLqaFD8JTb
 D+QBQwtjPlf3sGUe9BY3kSCgp9dT6SYf8VBE3EF1yo0jpY5xN+VSsk5szTXh4Aww
 ==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 48duru4km6-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 12 Aug 2025 05:01:14 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 57C0AgEB028571;
 Tue, 12 Aug 2025 05:01:13 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 48ej5n0sru-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 12 Aug 2025 05:01:13 +0000
Received: from smtpav04.fra02v.mail.ibm.com (smtpav04.fra02v.mail.ibm.com
 [10.20.54.103])
 by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 57C519BD32572152
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 12 Aug 2025 05:01:09 GMT
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id B22DA20040;
 Tue, 12 Aug 2025 05:01:09 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 9385320043;
 Tue, 12 Aug 2025 05:01:07 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.79.204.218])
 by smtpav04.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Tue, 12 Aug 2025 05:01:07 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3826.700.81\))
Subject: Re: [PATCH v6 10/20] appended signatures: Support verifying appended
 signatures
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <20250811155436.m7tbkoyrmq4xis7b@tomti.i.net-space.pl>
Date: Tue, 12 Aug 2025 10:30:55 +0530
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, msuchanek@suse.com, mlewando@redhat.com,
 stefanb@linux.ibm.com, avnish@linux.ibm.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com
Message-Id: <70DBFD97-AE75-465E-BEB3-66A03875DCE1@linux.ibm.com>
References: <20250729145156.3522-1-sudhakar@linux.ibm.com>
 <20250729145156.3522-11-sudhakar@linux.ibm.com>
 <20250811155436.m7tbkoyrmq4xis7b@tomti.i.net-space.pl>
To: Daniel Kiper <dkiper@net-space.pl>
X-Mailer: Apple Mail (2.3826.700.81)
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: G28eVb00A5gCLXZwqY5uxERCkWTMBDie
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwODEyMDA0MyBTYWx0ZWRfX9obt1swwrPSW
 1s192Xral/eBmcHDOGDsOZ0wSqBGixSPB3/R7zLT6H4rGLURNZPuwFWTePWHgjIB0I0FoopB7EZ
 yCIBpkdqG6SszAXK/hKnyEB1k193771fmeb2Jmk1E0qiS77+380iAi4l5p3r8QXYAqMR5tAaPsN
 qtBo63QVmMJcSpPljlas4AGHrjl1xQ0v6PbUs8ZHp9QSzmKyVqX7uq9LdT+bGAFo0NwB27oUnDy
 ArL+6Sl7otNxLkcJz+XoSJAiBTkwGlEURQY0Z5Ww0SzA2y0Mkvqw38nFtFXF4nXDiXKUWHNGdod
 BC1aQlBILbgPAMv13JSPhmqXAAudwpXgIWpmNz5anWfTZ844wzfLtWGu+6lEIQzgX1jZhjju7g7
 HorfZOT15swTCqINPEicelQXwycL2njZC1vHJEX6TTEZ+4UCdFHeomzRjLFE0vRwMGMI/1eu
X-Authority-Analysis: v=2.4 cv=QtNe3Uyd c=1 sm=1 tr=0 ts=689aca9a cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=2OwXVqhp2XgA:10 a=JuTF4qcAAAAA:8 a=VnNF1IyMAAAA:8
 a=rpE0gxXrFQ1WbdnGMGIA:9 a=QEXdDO2ut3YA:10 a=WlT8qwTXB_Kj6um4hl3b:22
X-Proofpoint-ORIG-GUID: G28eVb00A5gCLXZwqY5uxERCkWTMBDie
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-08-12_01,2025-08-11_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 lowpriorityscore=0 clxscore=1015
 mlxlogscore=999 impostorscore=0 suspectscore=0 bulkscore=0 mlxscore=0
 phishscore=0 malwarescore=0 spamscore=0 classifier=spam authscore=0
 authtc=n/a authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.19.0-2507300000 definitions=main-2508120043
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

VGhhbmsgeW91IERhbmllbC4KCj4gT24gMTEgQXVnIDIwMjUsIGF0IDk6MjTigK9QTSwgRGFuaWVs
IEtpcGVyIDxka2lwZXJAbmV0LXNwYWNlLnBsPiB3cm90ZToKPiAKPiBPbiBUdWUsIEp1bCAyOSwg
MjAyNSBhdCAwODoyMTo0NlBNICswNTMwLCBTdWRoYWthciBLdXBwdXNhbXkgd3JvdGU6Cj4+IEJ1
aWxkaW5nIG9uIHRoZSBwYXJzZXJzIGFuZCB0aGUgYWJpbGl0eSB0byBlbWJlZCBYLjUwOSBjZXJ0
aWZpY2F0ZXMsIGFzCj4+IHdlbGwgYXMgdGhlIGV4aXN0aW5nIGdjcnlwdCBmdW5jdGlvbmFsaXR5
LCBhZGQgYSBtb2R1bGUgZm9yIHZlcmlmeWluZwo+PiBhcHBlbmRlZCBzaWduYXR1cmVzLgo+PiAK
Pj4gVGhpcyBpbmNsdWRlcyBhIHZlcmlmaWVyIHRoYXQgcmVxdWlyZXMgdGhhdCBMaW51eCBrZXJu
ZWxzIGFuZAo+PiBHUlVCIG1vZHVsZXMgaGF2ZSBhcHBlbmRlZCBzaWduYXR1cmVzLCBhbmQgY29t
bWFuZHMgdG8gbWFuYWdlIHRoZQo+PiBsaXN0IG9mIHRydXN0ZWQgY2VydGlmaWNhdGVzIGZvciB2
ZXJpZmljYXRpb24uCj4+IAo+PiBWZXJpZmljYXRpb24gbXVzdCBiZSBlbmFibGVkIGJ5IHNldHRp
bmcgY2hlY2tfYXBwZW5kZWRfc2lnbmF0dXJlcy4gSWYKPj4gc2VjdXJlIGJvb3QgaXMgZW5hYmxl
ZCB3aXRoIGVuZm9yY2VkIG1vZGUgd2hlbiB0aGUgbW9kdWxlIGlzIGxvYWRlZCwKPj4gdmVyaWZp
Y2F0aW9uIHdpbGwgYmUgZW5hYmxlZCBhbmQgbG9ja2VkIGF1dG9tYXRpY2FsbHkuIElmIHZlcmlm
aWNhdGlvbgo+PiBpcyBlbmFibGVkLCBleHRyYWN0IHRydXN0ZWQga2V5cyBmcm9tIHRoZSBHUlVC
IEVMRiBOb3RlIGFuZCBzdG9yZSB0aGVtIGluIHRoZSBkYi4KPj4gCj4+IEFzIHdpdGggdGhlIFBH
UCB2ZXJpZmllciwgaXQgaXMgbm90IGEgY29tcGxldGUgc2VjdXJlLWJvb3Qgc29sdXRpb246Cj4+
IG90aGVyIG1lY2hhbmlzbXMsIHN1Y2ggYXMgYSBwYXNzd29yZCBvciBsb2NrZG93biwgbXVzdCBi
ZSB1c2VkIHRvIGVuc3VyZQo+PiB0aGF0IGEgdXNlciBjYW5ub3QgZHJvcCB0byB0aGUgR1JVQiBz
aGVsbCBhbmQgZGlzYWJsZSB2ZXJpZmljYXRpb24uCj4+IAo+PiBJbnRyb2R1Y2luZyB0aGUgZm9s
bG93aW5nIEdSVUIgY29tbWFuZHMuCj4+IAo+PiAxLiBhcHBlbmRfbGlzdF9kYjoKPj4gICAgICBT
aG93IHRoZSBsaXN0IG9mIHRydXN0ZWQgY2VydGlmaWNhdGVzIGZyb20gdGhlIGRiIGxpc3QKPj4g
Mi4gYXBwZW5kX2FkZF9kYl9jZXJ0Ogo+PiAgICAgIEFkZCB0aGUgdHJ1c3RlZCBjZXJ0aWZpY2F0
ZSB0byB0aGUgZGIgbGlzdAo+PiAzLiBhcHBlbmRfcm1fZGJ4X2NlcnQ6Cj4+ICAgICAgUmVtb3Zl
IHRoZSBkaXN0cnVzdGVkIGNlcnRpZmljYXRlIGZyb20gdGhlIGRiIGxpc3QKPj4gNC4gYXBwZW5k
X3ZlcmlmeToKPj4gICAgICBWZXJpZnkgdGhlIHNpZ25lZCBmaWxlIHVzaW5nIGRiIGxpc3QKPj4g
Cj4+IFNpZ25lZC1vZmYtYnk6IERhbmllbCBBeHRlbnMgPGRqYUBheHRlbnMubmV0Pgo+PiBTaWdu
ZWQtb2ZmLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+Cj4+
IFJldmlld2VkLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4LmlibS5jb20+Cj4+IFJl
dmlld2VkLWJ5OiBBdm5pc2ggQ2hvdWhhbiA8YXZuaXNoQGxpbnV4LmlibS5jb20+Cj4gCj4gWy4u
Ll0KPiAKPj4gK3N0YXRpYyBib29sCj4+ICtpc19jZXJ0X3JlbW92ZWRfZnJvbV9kYiAoY29uc3Qg
c3RydWN0IHg1MDlfY2VydGlmaWNhdGUgKmNlcnQpCj4gCj4gcy9pc19jZXJ0X3JlbW92ZWRfZnJv
bV9kYi9yZW1vdmVfY2VydF9mcm9tX2RiLwo+IAo+IEFuZCB0aGVuIEkgd291bGQgcmV0dXJuIGdy
dWJfZXJyX3QsIEdSVUJfRVJSX05PTkUvR1JVQl9FUlJfRklMRV9OT1RfRk9VTkQsCj4gb3IgZXZl
biB2b2lkLi4uIE1vcmUgZGV0YWlscyBiZWxvdy4uLgoKU3VyZS4gV2lsbCBkbyBpdC4KPiAKPj4g
K3sKPj4gKyAgaW50IGkgPSAxOwo+PiArICBzdHJ1Y3QgeDUwOV9jZXJ0aWZpY2F0ZSAqY3Vycl9j
ZXJ0LCAqcHJldl9jZXJ0Owo+PiArCj4+ICsgIGZvciAoY3Vycl9jZXJ0ID0gcHJldl9jZXJ0ID0g
ZGI7IGN1cnJfY2VydCAhPSBOVUxMOyBjdXJyX2NlcnQgPSBjdXJyX2NlcnQtPm5leHQpCj4+ICsg
ICAgewo+PiArICAgICAgaWYgKGlzX2NlcnRfbWF0Y2ggKGN1cnJfY2VydCwgY2VydCkgPT0gdHJ1
ZSkKPj4gKyAgICAgICAgewo+PiArICAgICAgICAgIGlmIChpID09IDEpIC8qIE1hdGNoIHdpdGgg
Zmlyc3QgY2VydGlmaWNhdGUgaW4gdGhlIGRiIGxpc3QuICovCj4+ICsgICAgICAgICAgICBkYiA9
IGN1cnJfY2VydC0+bmV4dDsKPj4gKyAgICAgICAgICBlbHNlCj4+ICsgICAgICAgICAgICBwcmV2
X2NlcnQtPm5leHQgPSBjdXJyX2NlcnQtPm5leHQ7Cj4+ICsKPj4gKyAgICAgICAgICBncnViX2Rw
cmludGYgKCJhcHBlbmRlZHNpZyIsCj4+ICsgICAgICAgICAgICAgICAgICAgICAgICAicmVtb3Zl
ZCBjZXJ0aWZpY2F0ZSB3aXRoIENOOiAlcyBmcm9tIHRoZSBkYiBsaXN0XG4iLCBjdXJyX2NlcnQt
PnN1YmplY3QpOwo+PiArICAgICAgICAgIGN1cnJfY2VydC0+bmV4dCA9IE5VTEw7Cj4+ICsgICAg
ICAgICAgY2VydGlmaWNhdGVfcmVsZWFzZSAoY3Vycl9jZXJ0KTsKPj4gKyAgICAgICAgICBncnVi
X2ZyZWUgKGN1cnJfY2VydCk7Cj4+ICsgICAgICAgICAgcmV0dXJuIHRydWU7Cj4+ICsgfQo+PiAr
ICAgICAgZWxzZQo+PiArICAgICAgICBwcmV2X2NlcnQgPSBjdXJyX2NlcnQ7Cj4+ICsKPj4gKyAg
ICAgIGkrKzsKPj4gKyAgICB9Cj4+ICsKPj4gKyAgcmV0dXJuIGZhbHNlOwo+PiArfQo+IAo+IFsu
Li5dCj4gCj4+ICtzdGF0aWMgZ3J1Yl9lcnJfdAo+PiArZ3J1Yl9jbWRfZGJ4X2NlcnQgKGdydWJf
Y29tbWFuZF90IGNtZCBfX2F0dHJpYnV0ZV9fICgodW51c2VkKSksIGludCBhcmdjLCBjaGFyICoq
YXJncykKPj4gK3sKPj4gKyAgZ3J1Yl9lcnJfdCBlcnI7Cj4+ICsgIGdydWJfZmlsZV90IGNlcnRf
ZmlsZTsKPj4gKyAgc3RydWN0IHg1MDlfY2VydGlmaWNhdGUgKmNlcnQgPSBOVUxMOwo+PiArCj4+
ICsgIGlmIChhcmdjICE9IDEpCj4+ICsgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JB
RF9BUkdVTUVOVCwKPj4gKyAgICAgICAgICAgICAgICAgICAgICAgImEgZGlzdHJ1c3RlZCBYLjUw
OSBjZXJ0aWZpY2F0ZSBmaWxlIGlzIGV4cGVjdGVkIGluIERFUiBmb3JtYXRcbiIKPj4gKyAgICAg
ICAgICAgICAgICAgICAgICAgIkV4YW1wbGU6XG5cdGFwcGVuZF9ybV9kYnhfY2VydCA8WDUwOV9D
RVJUSUZJQ0FURT5cbiIpOwo+PiArCj4+ICsgIGlmICgqYXJncyA9PSBOVUxMKQo+PiArICAgIHJl
dHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfRklMRU5BTUUsICJtaXNzaW5nIGRpc3RydXN0
ZWQgWC41MDkgY2VydGlmaWNhdGUgZmlsZSIpOwo+PiArCj4+ICsgIGNlcnRfZmlsZSA9IGdydWJf
ZmlsZV9vcGVuIChhcmdzWzBdLAo+PiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgR1JV
Ql9GSUxFX1RZUEVfQ0VSVElGSUNBVEVfVFJVU1QgfCBHUlVCX0ZJTEVfVFlQRV9OT19ERUNPTVBS
RVNTKTsKPj4gKyAgaWYgKGNlcnRfZmlsZSA9PSBOVUxMKQo+PiArICAgIHJldHVybiBncnViX2Vy
cm9yIChHUlVCX0VSUl9CQURfRklMRV9UWVBFLCAiY291bGQgbm90IG9wZW4gJXMgZmlsZSIsIGFy
Z3NbMF0pOwo+PiArCj4+ICsgIGVyciA9IHJlYWRfY2VydF9mcm9tX2ZpbGUgKGNlcnRfZmlsZSwg
JmNlcnQpOwo+PiArICBncnViX2ZpbGVfY2xvc2UgKGNlcnRfZmlsZSk7Cj4+ICsgIGlmIChlcnIg
IT0gR1JVQl9FUlJfTk9ORSkKPj4gKyAgICBncnViX2ZyZWUgKGNlcnQpOwo+PiArCj4+ICsgIGlm
IChpc19jZXJ0X3JlbW92ZWRfZnJvbV9kYiAoY2VydCkgPT0gZmFsc2UpCj4+ICsgICAgZXJyID0g
Z3J1Yl9lcnJvciAoR1JVQl9FUlJfRU9GLAo+PiArICAgICAgICAgICAgICAgICAgICAgICJub3Qg
Zm91bmQgY2VydGlmaWNhdGUgd2l0aCBDTjolcyBpbiB0aGUgZGIgbGlzdCIsIGNlcnQtPnN1Ympl
Y3QpOwo+IAo+IEZpcnN0IG9mIGFsbCwgSSBhbSBub3QgY29udmluY2VkIHRoZSBjZXJ0IHNob3Vs
ZCBiZSByZW1vdmVkIGF1dG9tYXRpY2FsbHkKPiBmcm9tIHRoZSBkYi4gSSB0aGluayBpdCB3b3Vs
ZCBiZSBiZXR0ZXIgaWYgaXQgaXMgZG9jdW1lbnRlZCBpdCBzaG91bGQgYmUKPiBkb25lIG1hbnVh
bGx5LiBIb3dldmVyLCBpZiB5b3UgY29udmluY2UgbWUgaXQgc2hvdWxkIGJlIGRvbmUgYXV0b21h
dGljYWxseQo+IGhlcmUgdGhlbiBsYWNrIG9mIGNlcnQgaW4gdGhlIGRiIHNob3VsZCBub3QgdHJp
Z2dlciBhbiBlcnJvci4uLgoKSXQgaXMgbm90IGF1dG9tYXRpY2FsbHkgcmVtb3ZpbmcgdGhlIGNl
cnQgZnJvbSB0aGUgZGIgYnV0IGRvZXMgaXQgbWFudWFsbHkgd2hlbiB1c2VyIHRyeSB0byByZW1v
dmUgZGlzdHJ1c3RlZCBjZXJ0IHZpYSBhcHBlbmRfcm1fZGJ4X2NlcnQgY29tbWFuZC4KCgpUaGFu
a3MsClN1ZGhha2FyCj4gCj4gRGFuaWVsCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
