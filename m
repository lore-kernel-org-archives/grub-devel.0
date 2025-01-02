Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8B9A1E7718B
	for <grub-devel@archiver.kernel.org>; Thu,  2 Jan 2025 18:11:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tTPef-0007HP-Qz; Thu, 02 Jan 2025 13:10:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tTPe6-0006kd-OP
 for grub-devel@gnu.org; Thu, 02 Jan 2025 13:10:15 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tTPdz-0005wD-4G
 for grub-devel@gnu.org; Thu, 02 Jan 2025 13:10:06 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 502Hc5aR001405;
 Thu, 2 Jan 2025 18:10:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=C6B/cH
 5T31n9suwQIoACi68v75HGJ6gqt2KHL8LQMHY=; b=rmMWW0+xlV/V0jRaZifn7t
 B3BzySsgIKlNybpl2FPjQC94gN2/Iot6PKOu7F9cUV7Vi0Kj4ZjsyYavg0DuWFOU
 /WftNWMGnZoJvYWANG1PeXOpM8Nz65TaHbewV4jEQ6fY04p8drbTyPIwXE44BdpV
 IFAJRsAQQFtVqohFwTAAUQo837Jch3/ArtNGWwU8dB/iSlLdhASPNjNNxlkPzR0T
 c3Y2I3/6MTpReMWwydCyEyEQuXQK3o5k0nEgX5GU0ESq61k5ncJreUaNlpNkqs5i
 06LGh0csfvs5FhtNIDIgbQFMGB/ar2T/O9vRhWWhsd5UGD0RYlkGiKZldxgAkFVQ
 ==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 43wk9gjydt-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 02 Jan 2025 18:10:00 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 502GBB01003955;
 Thu, 2 Jan 2025 18:09:59 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 43twvk2w2c-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 02 Jan 2025 18:09:59 +0000
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com
 [10.39.53.230])
 by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 502I9xMX26346122
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 2 Jan 2025 18:09:59 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 452E35805A;
 Thu,  2 Jan 2025 18:09:59 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 9916158054;
 Thu,  2 Jan 2025 18:09:58 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Thu,  2 Jan 2025 18:09:58 +0000 (GMT)
Message-ID: <9e0074e9-e2cb-4656-be5d-8799d10652d1@linux.ibm.com>
Date: Thu, 2 Jan 2025 13:09:58 -0500
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 02/10] tpm2_key_protector: Add 'tpm2_dump_pcr' command
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 mchang@suse.com, patrick.colp@oracle.com, jejb@linux.ibm.com
References: <20241219081220.22076-1-glin@suse.com>
 <20241219081220.22076-3-glin@suse.com>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20241219081220.22076-3-glin@suse.com>
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: Au2FAlGEAGTrV_4fCpjqwlIVGxn8mumm
X-Proofpoint-ORIG-GUID: Au2FAlGEAGTrV_4fCpjqwlIVGxn8mumm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-15_01,2024-10-11_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0
 suspectscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 malwarescore=0
 phishscore=0 lowpriorityscore=0 mlxscore=0 mlxlogscore=999 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.19.0-2411120000
 definitions=main-2501020158
Received-SPF: pass client-ip=148.163.156.1; envelope-from=stefanb@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=-0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

CgpPbiAxMi8xOS8yNCAzOjEyIEFNLCBHYXJ5IExpbiB2aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiBU
aGUgdXNlciBtYXkgbmVlZCB0byBpbnNwZWN0IHRoZSBUUE0gMi4wIFBDUiB2YWx1ZXMgd2l0aCB0
aGUgR1JVQiBzaGVsbCwKPiBzbyB0aGUgbmV3ICd0cG0yX2R1bXBfcGNyJyBjb21tYW5kIGlzIGFk
ZGVkIHRvIHByaW50IGFsbCBQQ1JzIG9mIHRoZQo+IHNwZWNpZmllZCBiYW5rLgo+IAo+IFNpZ25l
ZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgoKVGVzdGVkLWJ5OiBTdGVmYW4gQmVy
Z2VyIDxzdGVmYW5iQGxpbnV4LmlibS5jb20+Cgo+IC0tLQo+ICAgLi4uL2NvbW1hbmRzL3RwbTJf
a2V5X3Byb3RlY3Rvci9tb2R1bGUuYyAgICAgIHwgMzUgKysrKysrKysrKysrKysrKysrKwo+ICAg
MSBmaWxlIGNoYW5nZWQsIDM1IGluc2VydGlvbnMoKykKPiAKPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1j
b3JlL2NvbW1hbmRzL3RwbTJfa2V5X3Byb3RlY3Rvci9tb2R1bGUuYyBiL2dydWItY29yZS9jb21t
YW5kcy90cG0yX2tleV9wcm90ZWN0b3IvbW9kdWxlLmMKPiBpbmRleCBkNWU1MzBmNzcuLjBhNWQ4
MWU0YyAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUvY29tbWFuZHMvdHBtMl9rZXlfcHJvdGVjdG9y
L21vZHVsZS5jCj4gKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL3RwbTJfa2V5X3Byb3RlY3Rvci9t
b2R1bGUuYwo+IEBAIC0xNjAsNiArMTYwLDggQEAgc3RhdGljIGdydWJfZXh0Y21kX3QgdHBtMl9w
cm90ZWN0b3JfaW5pdF9jbWQ7Cj4gICBzdGF0aWMgZ3J1Yl9leHRjbWRfdCB0cG0yX3Byb3RlY3Rv
cl9jbGVhcl9jbWQ7Cj4gICBzdGF0aWMgdHBtMl9wcm90ZWN0b3JfY29udGV4dF90IHRwbTJfcHJv
dGVjdG9yX2N0eCA9IHswfTsKPiAgIAo+ICtzdGF0aWMgZ3J1Yl9jb21tYW5kX3QgdHBtMl9kdW1w
X3Bjcl9jbWQ7Cj4gKwo+ICAgc3RhdGljIGdydWJfZXJyX3QKPiAgIHRwbTJfcHJvdGVjdG9yX3Ny
a19yZWFkX2ZpbGUgKGNvbnN0IGNoYXIgKmZpbGVwYXRoLCB2b2lkICoqYnVmZmVyLCBncnViX3Np
emVfdCAqYnVmZmVyX3NpemUpCj4gICB7Cj4gQEAgLTEzMTUsNiArMTMxNywzMyBAQCBzdGF0aWMg
c3RydWN0IGdydWJfa2V5X3Byb3RlY3RvciB0cG0yX2tleV9wcm90ZWN0b3IgPQo+ICAgICAgIC5y
ZWNvdmVyX2tleSA9IHRwbTJfcHJvdGVjdG9yX3JlY292ZXJfa2V5Cj4gICAgIH07Cj4gICAKPiAr
c3RhdGljIGdydWJfZXJyX3QKPiArdHBtMl9kdW1wX3BjciAoZ3J1Yl9jb21tYW5kX3QgY21kIF9f
YXR0cmlidXRlX18oKF9fdW51c2VkX18pKSwKPiArCSAgICAgICBpbnQgYXJnYywgY2hhciAqYXJn
dltdKQo+ICt7Cj4gKyAgVFBNX0FMR19JRF90IHBjcl9iYW5rOwo+ICsKPiArICBpZiAoYXJnYyA9
PSAwKQo+ICsgICAgcGNyX2JhbmsgPSBUUE1fQUxHX1NIQTI1NjsKPiArICBlbHNlIGlmIChncnVi
X3N0cmNtcCAoYXJndlswXSwgInNoYTEiKSA9PSAwKQo+ICsgICAgcGNyX2JhbmsgPSBUUE1fQUxH
X1NIQTE7Cj4gKyAgZWxzZSBpZiAoZ3J1Yl9zdHJjbXAgKGFyZ3ZbMF0sICJzaGEyNTYiKSA9PSAw
KQo+ICsgICAgcGNyX2JhbmsgPSBUUE1fQUxHX1NIQTI1NjsKPiArICBlbHNlIGlmIChncnViX3N0
cmNtcCAoYXJndlswXSwgInNoYTM4NCIpID09IDApCj4gKyAgICBwY3JfYmFuayA9IFRQTV9BTEdf
U0hBMzg0Owo+ICsgIGVsc2UgaWYgKGdydWJfc3RyY21wIChhcmd2WzBdLCAic2hhNTEyIikgPT0g
MCkKPiArICAgIHBjcl9iYW5rID0gVFBNX0FMR19TSEE1MTI7Cj4gKyAgZWxzZQo+ICsgICAgewo+
ICsgICAgICBncnViX3ByaW50ZiAoIlVua25vd24gUENSIGJhbmtcbiIpOwo+ICsgICAgICByZXR1
cm4gR1JVQl9FUlJfQkFEX0FSR1VNRU5UOwo+ICsgICAgfQo+ICsKPiArICB0cG0yX3Byb3RlY3Rv
cl9kdW1wX3BjciAocGNyX2JhbmspOwo+ICsKPiArICByZXR1cm4gR1JVQl9FUlJfTk9ORTsKPiAr
fQo+ICsKPiAgIEdSVUJfTU9EX0lOSVQgKHRwbTJfa2V5X3Byb3RlY3RvcikKPiAgIHsKPiAgICAg
dHBtMl9wcm90ZWN0b3JfaW5pdF9jbWQgPQo+IEBAIC0xMzM2LDYgKzEzNjUsMTAgQEAgR1JVQl9N
T0RfSU5JVCAodHBtMl9rZXlfcHJvdGVjdG9yKQo+ICAgCQkJICBOXygiQ2xlYXIgdGhlIFRQTTIg
a2V5IHByb3RlY3RvciBpZiBwcmV2aW91c2x5IGluaXRpYWxpemVkLiIpLAo+ICAgCQkJICBOVUxM
KTsKPiAgICAgZ3J1Yl9rZXlfcHJvdGVjdG9yX3JlZ2lzdGVyICgmdHBtMl9rZXlfcHJvdGVjdG9y
KTsKPiArCj4gKyAgdHBtMl9kdW1wX3Bjcl9jbWQgPQo+ICsgICAgZ3J1Yl9yZWdpc3Rlcl9jb21t
YW5kICgidHBtMl9kdW1wX3BjciIsIHRwbTJfZHVtcF9wY3IsIE5fKCJEdW1wIFRQTTIgUENScyIp
LAo+ICsJCQkgICBOXygiUHJpbnQgYWxsIFBDUnMgb2YgdGhlIHNwZWNpZmllZCBUUE0gMi4wIGJh
bmsiKSk7Cj4gICB9Cj4gICAKPiAgIEdSVUJfTU9EX0ZJTkkgKHRwbTJfa2V5X3Byb3RlY3RvcikK
PiBAQCAtMTM0NSw0ICsxMzc4LDYgQEAgR1JVQl9NT0RfRklOSSAodHBtMl9rZXlfcHJvdGVjdG9y
KQo+ICAgICBncnViX2tleV9wcm90ZWN0b3JfdW5yZWdpc3RlciAoJnRwbTJfa2V5X3Byb3RlY3Rv
cik7Cj4gICAgIGdydWJfdW5yZWdpc3Rlcl9leHRjbWQgKHRwbTJfcHJvdGVjdG9yX2NsZWFyX2Nt
ZCk7Cj4gICAgIGdydWJfdW5yZWdpc3Rlcl9leHRjbWQgKHRwbTJfcHJvdGVjdG9yX2luaXRfY21k
KTsKPiArCj4gKyAgZ3J1Yl91bnJlZ2lzdGVyX2NvbW1hbmQgKHRwbTJfZHVtcF9wY3JfY21kKTsK
PiAgIH0KCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
