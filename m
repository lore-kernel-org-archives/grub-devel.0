Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6A362CCD183
	for <grub-devel@archiver.kernel.org>; Thu,  9 Oct 2025 08:43:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v6mF4-0005v4-EE; Thu, 09 Oct 2025 04:43:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1v6mF1-0005uX-1b
 for grub-devel@gnu.org; Thu, 09 Oct 2025 04:43:15 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1v6mEv-0003WB-JC
 for grub-devel@gnu.org; Thu, 09 Oct 2025 04:43:14 -0400
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 59967lSo002351;
 Thu, 9 Oct 2025 08:43:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=ldP+Po
 vUo8oQZU8T7pJs8aQeP6Ewc9E6vaXWKZ/Ydro=; b=P1VK36W5khK6/nwyd3UU73
 +LYIyFsKoOBWMbLN2b2rJxdClfQHm7lFOvjMZGbkWV9qmcx9M7/OmIzCXqZlnG6J
 yDyW4KySwJtaBO41s1nrq7rEmmu2ei1lDNdqdpIfcT2daZZJzbJu+zvd/SrGLmvM
 fgLHbddWmmVuWYJ6FNZ5NdCg0bZYRixBZkYZ0Ag8o9NrsdNGnJKI3O4/qt/UdIyI
 wSW9ro+YLfGjIfvgcDo//2VdPAOV0uKHCrSMmEOCC+InnqlDNzfRfvAKBoqjS7ip
 a57Wpcm/0Cna40TlF/7KEKFlou+6Mwkcf7j/3ydbdi12khSTfLPzyZCY/K3whOrg
 ==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 49nv86un6c-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 09 Oct 2025 08:43:02 +0000 (GMT)
Received: from m0360072.ppops.net (m0360072.ppops.net [127.0.0.1])
 by pps.reinject (8.18.1.12/8.18.0.8) with ESMTP id 5998gpW5020177;
 Thu, 9 Oct 2025 08:43:02 GMT
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 49nv86un69-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 09 Oct 2025 08:43:02 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5998YiR3008337;
 Thu, 9 Oct 2025 08:43:01 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 49nvanujr0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 09 Oct 2025 08:43:01 +0000
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com
 [10.39.53.230])
 by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5998h1on1770104
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 9 Oct 2025 08:43:01 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 28E535805A;
 Thu,  9 Oct 2025 08:43:01 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A53E558054;
 Thu,  9 Oct 2025 08:43:00 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Thu,  9 Oct 2025 08:43:00 +0000 (GMT)
MIME-Version: 1.0
Date: Thu, 09 Oct 2025 14:13:00 +0530
From: Avnish Chouhan <avnish@linux.ibm.com>
To: mchang@suse.com
Cc: grub-devel@gnu.org, ngompa13@gmail.com, mlewando@redhat.com, Daniel
 Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH v4 07/12] util/grub-editenv: wire set_variables to
 optional fs_envblk
In-Reply-To: <mailman.8809.1759994405.1112.grub-devel@gnu.org>
References: <mailman.8809.1759994405.1112.grub-devel@gnu.org>
Message-ID: <639bbddae08445cb8960abe5a14b93e9@linux.ibm.com>
X-Sender: avnish@linux.ibm.com
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: 3F1hDAwWy2inVWz0r4NdnKhDquRsRm_t
X-Proofpoint-ORIG-GUID: TcodlBkiwCguGSVH5cW0tlcNEZeTsiYM
X-Authority-Analysis: v=2.4 cv=MKNtWcZl c=1 sm=1 tr=0 ts=68e77596 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=x6icFKpwvdMA:10 a=mDV3o1hIAAAA:8 a=VnNF1IyMAAAA:8
 a=iox4zFpeAAAA:8 a=pGLkceISAAAA:8 a=20KFwNOVAAAA:8 a=4f3alrnqfdsti3nV0sEA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=WzC6qhA0u3u7Ye7llzcV:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMDA4MDEyMSBTYWx0ZWRfX11FHHX2OXe/+
 IH0h4E/tf5vOh9ffVmhtSpi/LGJ0Qxa58qacBoux3GVxIUoWADaS7SNtII/fRdpV/IRmDzSSNJF
 8Dx+lmvz92DmvkPDelQ1sWNhpNdJ6eKyL5vOTYf301SyVhVJ/6rHw+yNaC8VWPpDEDY4ojX/nu5
 B0+nQ7mZh9HrfH96FLou9slo/AJbKueYcswpEtP17aOjkg2meP5xsfPVt1WA7srKTTum1ZERR0e
 g3mlmEncGLFdJIViuLr7HdiJZVb0UFsMDl4K8URU9q83J1SAB32JxpcW+QglhEYYYNH8vSuh3oX
 Cy694yf8VS3m1xmRxPEgzj4z8s4Qm/01qOJkEy3WqYuTmGcvI9Id1yzHw5xVtYAh7rn2usnsD3a
 JeUm/nUX++us9GDtVcOXgQLK8KkvTg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-09_02,2025-10-06_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 malwarescore=0 bulkscore=0 spamscore=0
 priorityscore=1501 suspectscore=0 lowpriorityscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2510020000
 definitions=main-2510080121
Received-SPF: pass client-ip=148.163.158.5; envelope-from=avnish@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gMjAyNS0xMC0wOSAxMjo1MCwgZ3J1Yi1kZXZlbC1yZXF1ZXN0QGdudS5vcmcgd3JvdGU6CgpS
ZXZpZXdlZC1ieTrCoEF2bmlzaMKgQ2hvdWhhbsKgPGF2bmlzaEBsaW51eC5pYm0uY29tPgoKPiBN
ZXNzYWdlOiAzCj4gRGF0ZTogVGh1LCAgOSBPY3QgMjAyNSAxNToxODo0MCArMDgwMAo+IEZyb206
IE1pY2hhZWwgQ2hhbmcgPG1jaGFuZ0BzdXNlLmNvbT4KPiBUbzogVGhlIGRldmVsb3BtZW50IG9m
IEdOVSBHUlVCIDxncnViLWRldmVsQGdudS5vcmc+Cj4gQ2M6IE5lYWwgR29tcGEgPG5nb21wYTEz
QGdtYWlsLmNvbT4sCU1hcnRhIExld2FuZG93c2thCj4gCTxtbGV3YW5kb0ByZWRoYXQuY29tPgo+
IFN1YmplY3Q6IFtQQVRDSCB2NCAwNy8xMl0gdXRpbC9ncnViLWVkaXRlbnY6IHdpcmUgc2V0X3Zh
cmlhYmxlcyB0bwo+IAlvcHRpb25hbCBmc19lbnZibGsKPiBNZXNzYWdlLUlEOiA8MjAyNTEwMDkw
NzE4NDUuMzE4ODI4LTgtbWNoYW5nQHN1c2UuY29tPgo+IAo+IFRoaXMgcGF0Y2ggY2hhbmdlcyBz
ZXRfdmFyaWFibGVzKCkgc28gdGhhdCBpdCBjYW4gdXNlIGFuIGV4dGVybmFsCj4gZW52aXJvbm1l
bnQgYmxvY2sgd2hlbiBvbmUgaXMgcHJlc2VudC4gVGhlIHZhcmlhYmxlIG5leHRfZW50cnkgaXMK
PiB3cml0dGVuIGludG8gdGhlIGV4dGVybmFsIGJsb2NrLCBlbnZfYmxvY2sgaXMgdHJlYXRlZCBh
cyByZWFkIG9ubHksIGFuZAo+IGFsbCBvdGhlciB2YXJpYWJsZXMgYXJlIHdyaXR0ZW4gaW50byB0
aGUgbm9ybWFsIGZpbGUgYmFzZWQgZW52YmxrLgo+IAo+IEEgY2xlYW51cCBzdGVwIGlzIGFkZGVk
IHRvIGhhbmRsZSBjYXNlcyB3aGVyZSBHUlVCIGF0IHJ1bnRpbWUgd3JpdGVzCj4gdmFyaWFibGVz
IGludG8gdGhlIGV4dGVybmFsIGJsb2NrIGJlY2F1c2UgZmlsZSBiYXNlZCB1cGRhdGVzIGFyZSBu
b3QKPiBzYWZlIG9uIGEgY29weSBvbiB3cml0ZSBmaWxlc3lzdGVtIHN1Y2ggYXMgQnRyZnMuIEZv
ciBleGFtcGxlLCB0aGUKPiBzYXZlZGVmYXVsdCBjb21tYW5kIGNhbiB1cGRhdGUgc2F2ZWRfZW50
cnksIGFuZCBvbiBCdHJmcyBHUlVCIHdpbGwgCj4gcGxhY2UKPiB0aGF0IHVwZGF0ZSBpbiB0aGUg
ZXh0ZXJuYWwgYmxvY2sgaW5zdGVhZCBvZiB0aGUgZmlsZSBlbnZibGsuIElmIGFuCj4gb2xkZXIg
Y29weSByZW1haW5zIGluIHRoZSBleHRlcm5hbCBibG9jaywgaXQgd291bGQgb3ZlcnJpZGUgdGhl
IG5ld2VyCj4gdmFsdWUgZnJvbSB0aGUgZmlsZSBlbnZibGsgd2hlbiBHUlVCIGZpcnN0IGxvYWRz
IHRoZSBmaWxlIGFuZCB0aGVuCj4gYXBwbGllcyB0aGUgZXh0ZXJuYWwgYmxvY2sgb24gdG9wIG9m
IGl0LiBUbyBhdm9pZCB0aGlzLCB3aGVuZXZlciBhCj4gdmFyaWFibGUgaXMgdXBkYXRlZCBpbiB0
aGUgZmlsZSBlbnZibGssIGFueSBzYW1lIG5hbWVkIGtleSBpbiB0aGUKPiBleHRlcm5hbCBibG9j
ayBpcyBkZWxldGVkLgo+IAo+IFNpZ25lZC1vZmYtYnk6IE1pY2hhZWwgQ2hhbmcgPG1jaGFuZ0Bz
dXNlLmNvbT4KPiBSZXZpZXdlZC1ieTogTmVhbCBHb21wYSA8bmdvbXBhMTNAZ21haWwuY29tPgo+
IC0tLQo+ICB1dGlsL2dydWItZWRpdGVudi5jIHwgNTggKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKy0tCj4gIDEgZmlsZSBjaGFuZ2VkLCA1NiBpbnNlcnRpb25zKCsp
LCAyIGRlbGV0aW9ucygtKQo+IAo+IGRpZmYgLS1naXQgYS91dGlsL2dydWItZWRpdGVudi5jIGIv
dXRpbC9ncnViLWVkaXRlbnYuYwo+IGluZGV4IDQyYTBjNjNmOC4uYmViMmRkNGZjIDEwMDY0NAo+
IC0tLSBhL3V0aWwvZ3J1Yi1lZGl0ZW52LmMKPiArKysgYi91dGlsL2dydWItZWRpdGVudi5jCj4g
QEAgLTQwMiwxMiArNDAyLDM1IEBAIGZzX2VudmJsa193cml0ZSAoZ3J1Yl9lbnZibGtfdCBlbnZi
bGspCj4gICAgZmNsb3NlIChmcCk7Cj4gIH0KPiAKPiArc3RydWN0IHZhcl9sb29rdXBfY3R4IHsK
PiArICBjb25zdCBjaGFyICp2YXJuYW1lOwo+ICsgIGJvb2wgZm91bmQ7Cj4gK307Cj4gK3R5cGVk
ZWYgc3RydWN0IHZhcl9sb29rdXBfY3R4IHZhcl9sb29rdXBfY3R4X3Q7Cj4gKwo+ICtzdGF0aWMg
aW50Cj4gK3Zhcl9sb29rdXBfaXRlciAoY29uc3QgY2hhciAqdmFybmFtZSwgY29uc3QgY2hhciAq
dmFsdWUgX19hdHRyaWJ1dGVfXwo+ICgodW51c2VkKSksIHZvaWQgKmhvb2tfZGF0YSkKPiArewo+
ICsgIHZhcl9sb29rdXBfY3R4X3QgKmN0eCA9ICh2YXJfbG9va3VwX2N0eF90ICopIGhvb2tfZGF0
YTsKPiArCj4gKyAgaWYgKGdydWJfc3RyY21wIChjdHgtPnZhcm5hbWUsIHZhcm5hbWUpID09IDAp
Cj4gKyAgICB7Cj4gKyAgICAgIGN0eC0+Zm91bmQgPSB0cnVlOwo+ICsgICAgICByZXR1cm4gMTsK
PiArICAgIH0KPiArICByZXR1cm4gMDsKPiArfQo+ICsKPiAgc3RhdGljIHZvaWQKPiAgc2V0X3Zh
cmlhYmxlcyAoY29uc3QgY2hhciAqbmFtZSwgaW50IGFyZ2MsIGNoYXIgKmFyZ3ZbXSkKPiAgewo+
ICAgIGdydWJfZW52YmxrX3QgZW52YmxrOwo+ICsgIGdydWJfZW52YmxrX3QgZW52YmxrX29uX2Js
b2NrID0gTlVMTDsKPiAKPiAgICBlbnZibGsgPSBvcGVuX2VudmJsa19maWxlIChuYW1lKTsKPiAr
ICBpZiAoZnNfZW52YmxrICE9IE5VTEwpCj4gKyAgICBlbnZibGtfb25fYmxvY2sgPSBmc19lbnZi
bGstPm9wcy0+b3BlbiAoZW52YmxrKTsKPiArCj4gICAgd2hpbGUgKGFyZ2MpCj4gICAgICB7Cj4g
ICAgICAgIGNoYXIgKnA7Cj4gQEAgLTQxOCwxNSArNDQxLDQ2IEBAIHNldF92YXJpYWJsZXMgKGNv
bnN0IGNoYXIgKm5hbWUsIGludCBhcmdjLCBjaGFyIAo+ICphcmd2W10pCj4gCj4gICAgICAgICoo
cCsrKSA9IDA7Cj4gCj4gLSAgICAgIGlmICghIGdydWJfZW52YmxrX3NldCAoZW52YmxrLCBhcmd2
WzBdLCBwKSkKPiAtICAgICAgICBncnViX3V0aWxfZXJyb3IgKCIlcyIsIF8oImVudmlyb25tZW50
IGJsb2NrIHRvbyBzbWFsbCIpKTsKPiArICAgICAgaWYgKChzdHJjbXAgKGFyZ3ZbMF0sICJuZXh0
X2VudHJ5IikgPT0gMCkgJiYgZW52YmxrX29uX2Jsb2NrICE9IAo+IE5VTEwpCj4gKwl7Cj4gKwkg
IGlmIChncnViX2VudmJsa19zZXQgKGVudmJsa19vbl9ibG9jaywgYXJndlswXSwgcCkgPT0gMCkK
PiArCSAgICBncnViX3V0aWxfZXJyb3IgKCIlcyIsIF8oImVudmlyb25tZW50IGJsb2NrIHRvbyBz
bWFsbCIpKTsKPiArCSAgZ290byBuZXh0Owo+ICsJfQo+ICsKPiArICAgICAgaWYgKHN0cmNtcCAo
YXJndlswXSwgImVudl9ibG9jayIpID09IDApCj4gKwl7Cj4gKwkgIGdydWJfdXRpbF93YXJuIChf
KCJjYW4ndCBzZXQgZW52X2Jsb2NrIGFzIGl0J3MgcmVhZC1vbmx5IikpOwo+ICsJICBnb3RvIG5l
eHQ7Cj4gKwl9Cj4gKwo+ICsgICAgICBpZiAoZ3J1Yl9lbnZibGtfc2V0IChlbnZibGssIGFyZ3Zb
MF0sIHApID09IDApCj4gKwlncnViX3V0aWxfZXJyb3IgKCIlcyIsIF8oImVudmlyb25tZW50IGJs
b2NrIHRvbyBzbWFsbCIpKTsKPiAKPiArICAgICAgaWYgKGVudmJsa19vbl9ibG9jayAhPSBOVUxM
KQo+ICsJewo+ICsJICB2YXJfbG9va3VwX2N0eF90IGN0eCA9IHsKPiArCSAgICAudmFybmFtZSA9
IGFyZ3ZbMF0sCj4gKwkgICAgLmZvdW5kID0gZmFsc2UKPiArCSAgfTsKPiArCj4gKwkgIGdydWJf
ZW52YmxrX2l0ZXJhdGUgKGVudmJsa19vbl9ibG9jaywgJmN0eCwgdmFyX2xvb2t1cF9pdGVyKTsK
PiArCSAgaWYgKGN0eC5mb3VuZCA9PSB0cnVlKQo+ICsJICAgIGdydWJfZW52YmxrX2RlbGV0ZSAo
ZW52YmxrX29uX2Jsb2NrLCBhcmd2WzBdKTsKPiArCX0KPiArIG5leHQ6Cj4gICAgICAgIGFyZ2Mt
LTsKPiAgICAgICAgYXJndisrOwo+ICAgICAgfQo+IAo+ICAgIHdyaXRlX2VudmJsayAobmFtZSwg
ZW52YmxrKTsKPiAgICBncnViX2VudmJsa19jbG9zZSAoZW52YmxrKTsKPiArCj4gKyAgaWYgKGVu
dmJsa19vbl9ibG9jayAhPSBOVUxMKQo+ICsgICAgewo+ICsgICAgICBmc19lbnZibGstPm9wcy0+
d3JpdGUgKGVudmJsa19vbl9ibG9jayk7Cj4gKyAgICAgIGdydWJfZW52YmxrX2Nsb3NlIChlbnZi
bGtfb25fYmxvY2spOwo+ICsgICAgfQo+ICB9Cj4gCj4gIHN0YXRpYyB2b2lkCj4gLS0KPiAyLjUx
LjAKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
