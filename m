Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 89403E77188
	for <grub-devel@archiver.kernel.org>; Mon, 30 Dec 2024 22:15:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tSO23-0002WO-RK; Mon, 30 Dec 2024 17:14:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tSO1z-0002UQ-IF
 for grub-devel@gnu.org; Mon, 30 Dec 2024 17:14:36 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tSO1x-0003fp-Al
 for grub-devel@gnu.org; Mon, 30 Dec 2024 17:14:35 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 4BUDxRU2032123;
 Mon, 30 Dec 2024 22:14:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=s0iILJ
 emgLtvSVtkGF0XUKBrnaEqYfUGZz/ghJnmLh0=; b=P6/oNBazJ1yRKNZdFfQyRC
 Vnl1eIk6vu+VCa/j7Q8NgMRrUwI0L2kdtikRDSRDbyUao2mTTNdVd6YQA0FLri3f
 LDocb0CwS/thpUeAENGBSxyTlZkW29vksVNnoF+w4SzTc8YGqneefYdZLcA3W2bU
 a2zWLTjOCE6H2/w/cj2U85y+V5psg88LYsMbpRU53+G2HvZ6D+OQYVmERdtiSpHm
 AycxXnKyIHO38vS1QNEg/833vCcW5rCp9c0dNFxBRRJmrxpXDt99R2CnvMpXzWcF
 EiKk+2K5l7c3usTED/pplWEZM6cfzLSRUcIKpQC4yEDIEg4dQDlajpSsQ5uTvjCw
 ==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 43ugjh4e4c-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 30 Dec 2024 22:14:28 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 4BUIuUHV016708;
 Mon, 30 Dec 2024 22:14:27 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 43tw5k7nbs-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 30 Dec 2024 22:14:27 +0000
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com
 [10.39.53.230])
 by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 4BUMEP7W26215084
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 30 Dec 2024 22:14:26 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id C211C5805A;
 Mon, 30 Dec 2024 22:14:25 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id DE71D58054;
 Mon, 30 Dec 2024 22:14:24 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 30 Dec 2024 22:14:24 +0000 (GMT)
Message-ID: <deb93827-6484-4acf-a9ed-23776066f55a@linux.ibm.com>
Date: Mon, 30 Dec 2024 17:14:24 -0500
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 14/21] ieee1275: Platform Keystore (PKS) Support
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, avnish@linux.ibm.com,
 nayna@linux.ibm.com, ssrish@linux.ibm.com
References: <20241218145647.1390837-1-sudhakar@linux.ibm.com>
 <20241218145647.1390837-15-sudhakar@linux.ibm.com>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20241218145647.1390837-15-sudhakar@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: s31sUKEXUlBDkUFNW_tVl47NNQUPBe83
X-Proofpoint-GUID: s31sUKEXUlBDkUFNW_tVl47NNQUPBe83
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-15_01,2024-10-11_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 mlxlogscore=999 adultscore=0
 mlxscore=0 priorityscore=1501 clxscore=1015 phishscore=0 bulkscore=0
 impostorscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2411120000 definitions=main-2412300189
Received-SPF: pass client-ip=148.163.156.1; envelope-from=stefanb@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=-0.001, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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

CgpPbiAxMi8xOC8yNCA5OjU2IEFNLCBTdWRoYWthciBLdXBwdXNhbXkgd3JvdGU6Cj4gZW5oYW5j
aW5nIHRoZSBpbmZyYXN0cnVjdHVyZSB0byBlbmFibGUgdGhlIFBsYXRmb3JtIEtleXN0b3JlIChQ
S1MpIGZlYXR1cmUsCj4gd2hpY2ggcHJvdmlkZXMgYWNjZXNzIHRvIHRoZSBTQiBWRVJTSU9OLCBE
QiwgYW5kIERCWCBzZWN1cmUgYm9vdCB2YXJpYWJsZXMKPiBmcm9tIFBLUy4KPiAKPiBTaWduZWQt
b2ZmLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+Cj4gLS0t
Cj4gICBncnViLWNvcmUva2Vybi9pZWVlMTI3NS9pZWVlMTI3NS5jIHwgMTE3ICsrKysrKysrKysr
KysrKysrKysrKysrKysrKysrCgpTaW5jZSB0aGlzIGlzIHBTZXJpZXMtc3BlY2lmaWMgc3R1ZmYg
SSB3b25kZXIgd2hldGhlciB0aGlzIHNob3VsZCBub3QgCnJhdGhlciBnbyBpbnRvIGluY2x1ZGUv
Z3J1Yi9wb3dlcnBjL2llZWUxMjc1L2llZWUxMjc1LmggYW5kIApncnViLWNvcmUva2Vybi9wb3dl
cnBjL2llZWUxMjc1L2llZWUxMjc1LmMgPwoKPiAgIGluY2x1ZGUvZ3J1Yi9pZWVlMTI3NS9pZWVl
MTI3NS5oICAgfCAgMTQgKysrKwo+ICAgMiBmaWxlcyBjaGFuZ2VkLCAxMzEgaW5zZXJ0aW9ucygr
KQo+IAo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUva2Vybi9pZWVlMTI3NS9pZWVlMTI3NS5jIGIv
Z3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaWVlZTEyNzUuYwo+IGluZGV4IDM2Y2EyZGJmYy4uOGQw
MDQ4ODQ0IDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9rZXJuL2llZWUxMjc1L2llZWUxMjc1LmMK
PiArKysgYi9ncnViLWNvcmUva2Vybi9pZWVlMTI3NS9pZWVlMTI3NS5jCj4gQEAgLTgwNywzICs4
MDcsMTIwIEBAIGdydWJfaWVlZTEyNzVfZ2V0X2Jsb2NrX3NpemUgKGdydWJfaWVlZTEyNzVfaWhh
bmRsZV90IGloYW5kbGUpCj4gICAKPiAgICAgcmV0dXJuIGFyZ3Muc2l6ZTsKPiAgIH0KPiArCj4g
K2ludAo+ICtncnViX2llZWUxMjc1X3Rlc3QgKGNvbnN0IGNoYXIgKm5hbWUsIGdydWJfaWVlZTEy
NzVfY2VsbF90ICptaXNzaW5nKQo+ICt7Cj4gKyAgc3RydWN0IHRlc3RfYXJncwo+ICsgIHsKPiAr
ICAgIHN0cnVjdCBncnViX2llZWUxMjc1X2NvbW1vbl9oZHIgY29tbW9uOwo+ICsgICAgZ3J1Yl9p
ZWVlMTI3NV9jZWxsX3QgbmFtZTsKPiArICAgIGdydWJfaWVlZTEyNzVfY2VsbF90IG1pc3Npbmc7
Cj4gKyAgfSBhcmdzOwo+ICsKPiArICBJTklUX0lFRUUxMjc1X0NPTU1PTiAoJmFyZ3MuY29tbW9u
LCAidGVzdCIsIDEsIDEpOwo+ICsgIGFyZ3MubmFtZSA9IChncnViX2llZWUxMjc1X2NlbGxfdCkg
bmFtZTsKPiArCj4gKyAgaWYgKElFRUUxMjc1X0NBTExfRU5UUllfRk4gKCZhcmdzKSA9PSAtMSkK
PiArICAgIHJldHVybiAtMTsKPiArCj4gKyAgaWYgKGFyZ3MubWlzc2luZyA9PSBJRUVFMTI3NV9D
RUxMX0lOVkFMSUQpCj4gKyAgICByZXR1cm4gLTE7Cj4gKwo+ICsgICptaXNzaW5nID0gYXJncy5t
aXNzaW5nOwo+ICsKPiArICByZXR1cm4gMDsKPiArfQo+ICsKPiAraW50Cj4gK2dydWJfaWVlZTEy
NzVfcGtzX21heF9vYmplY3Rfc2l6ZSAoZ3J1Yl9zaXplX3QgKnJlc3VsdCkKPiArewo+ICsgIHN0
cnVjdCBtb3NfYXJncwo+ICsgIHsKPiArICAgIHN0cnVjdCBncnViX2llZWUxMjc1X2NvbW1vbl9o
ZHIgY29tbW9uOwo+ICsgICAgZ3J1Yl9pZWVlMTI3NV9jZWxsX3Qgc2l6ZTsKPiArICB9IGFyZ3M7
Cj4gKwo+ICsgIElOSVRfSUVFRTEyNzVfQ09NTU9OICgmYXJncy5jb21tb24sICJwa3MtbWF4LW9i
amVjdC1zaXplIiwgMCwgMSk7Cj4gKwo+ICsgIGlmIChJRUVFMTI3NV9DQUxMX0VOVFJZX0ZOICgm
YXJncykgPT0gLTEpCj4gKyAgICByZXR1cm4gLTE7Cj4gKwo+ICsgIGlmIChhcmdzLnNpemUgPT0g
SUVFRTEyNzVfQ0VMTF9JTlZBTElEKQo+ICsgICAgcmV0dXJuIC0xOwo+ICsKPiArICAqcmVzdWx0
ID0gYXJncy5zaXplOwo+ICsKPiArICByZXR1cm4gMDsKPiArfQo+ICsKPiAraW50Cj4gK2dydWJf
aWVlZTEyNzVfcGtzX3JlYWRfb2JqZWN0IChncnViX3VpbnQ4X3QgY29uc3VtZXIsIGdydWJfdWlu
dDhfdCAqbGFiZWwsCj4gKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBncnViX3NpemVf
dCBsYWJlbF9sZW4sIGdydWJfdWludDhfdCAqYnVmZmVyLAo+ICsgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgZ3J1Yl9zaXplX3QgYnVmZmVyX2xlbiwgZ3J1Yl9zaXplX3QgKmRhdGFfbGVu
LAo+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgZ3J1Yl91aW50MzJfdCAqcG9saWNp
ZXMpCj4gK3sKPiArICBzdHJ1Y3QgcGtzX3JlYWRfYXJncwo+ICsgIHsKPiArICAgIHN0cnVjdCBn
cnViX2llZWUxMjc1X2NvbW1vbl9oZHIgY29tbW9uOwo+ICsgICAgZ3J1Yl9pZWVlMTI3NV9jZWxs
X3QgY29uc3VtZXI7Cj4gKyAgICBncnViX2llZWUxMjc1X2NlbGxfdCBsYWJlbDsKPiArICAgIGdy
dWJfaWVlZTEyNzVfY2VsbF90IGxhYmVsX2xlbjsKPiArICAgIGdydWJfaWVlZTEyNzVfY2VsbF90
IGJ1ZmZlcjsKPiArICAgIGdydWJfaWVlZTEyNzVfY2VsbF90IGJ1ZmZlcl9sZW47Cj4gKyAgICBn
cnViX2llZWUxMjc1X2NlbGxfdCBkYXRhX2xlbjsKPiArICAgIGdydWJfaWVlZTEyNzVfY2VsbF90
IHBvbGljaWVzOwo+ICsgICAgZ3J1Yl9pZWVlMTI3NV9jZWxsX3QgcmM7Cj4gKyAgfSBhcmdzOwo+
ICsKPiArICBJTklUX0lFRUUxMjc1X0NPTU1PTiAoJmFyZ3MuY29tbW9uLCAicGtzLXJlYWQtb2Jq
ZWN0IiwgNSwgMyk7Cj4gKyAgYXJncy5jb25zdW1lciA9IChncnViX2llZWUxMjc1X2NlbGxfdCkg
Y29uc3VtZXI7Cj4gKyAgYXJncy5sYWJlbCA9IChncnViX2llZWUxMjc1X2NlbGxfdCkgbGFiZWw7
Cj4gKyAgYXJncy5sYWJlbF9sZW4gPSAoZ3J1Yl9pZWVlMTI3NV9jZWxsX3QpIGxhYmVsX2xlbjsK
PiArICBhcmdzLmJ1ZmZlciA9IChncnViX2llZWUxMjc1X2NlbGxfdCkgYnVmZmVyOwo+ICsgIGFy
Z3MuYnVmZmVyX2xlbiA9IChncnViX2llZWUxMjc1X2NlbGxfdCkgYnVmZmVyX2xlbjsKPiArCj4g
KyAgaWYgKElFRUUxMjc1X0NBTExfRU5UUllfRk4gKCZhcmdzKSA9PSAtMSkKPiArICAgIHJldHVy
biAtMTsKPiArCj4gKyAgaWYgKGFyZ3MuZGF0YV9sZW4gPT0gSUVFRTEyNzVfQ0VMTF9JTlZBTElE
KQo+ICsgICAgcmV0dXJuIC0xOwo+ICsKPiArICAqZGF0YV9sZW4gPSBhcmdzLmRhdGFfbGVuOwo+
ICsgICpwb2xpY2llcyA9IGFyZ3MucG9saWNpZXM7Cj4gKwo+ICsgIHJldHVybiAoaW50KSBhcmdz
LnJjOwo+ICt9Cj4gKwo+ICtpbnQKPiArZ3J1Yl9pZWVlMTI3NV9wa3NfcmVhZF9zYnZhciAoZ3J1
Yl91aW50OF90IHNidmFyZmxhZ3MsIGdydWJfdWludDhfdCBzYnZhcnR5cGUsCj4gKyAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgIGdydWJfdWludDhfdCAqYnVmZmVyLCBncnViX3NpemVfdCBi
dWZmZXJfbGVuLAo+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBncnViX3NpemVfdCAq
ZGF0YV9sZW4pCj4gK3sKPiArICBzdHJ1Y3QgcGtzX3JlYWRfc2J2YXJfYXJncwo+ICsgIHsKPiAr
ICAgIHN0cnVjdCBncnViX2llZWUxMjc1X2NvbW1vbl9oZHIgY29tbW9uOwo+ICsgICAgZ3J1Yl9p
ZWVlMTI3NV9jZWxsX3Qgc2J2YXJmbGFnczsKPiArICAgIGdydWJfaWVlZTEyNzVfY2VsbF90IHNi
dmFydHlwZTsKPiArICAgIGdydWJfaWVlZTEyNzVfY2VsbF90IGJ1ZmZlcjsKPiArICAgIGdydWJf
aWVlZTEyNzVfY2VsbF90IGJ1ZmZlcl9sZW47Cj4gKyAgICBncnViX2llZWUxMjc1X2NlbGxfdCBk
YXRhX2xlbjsKPiArICAgIGdydWJfaWVlZTEyNzVfY2VsbF90IHJjOwo+ICsgIH0gYXJnczsKPiAr
Cj4gKyAgSU5JVF9JRUVFMTI3NV9DT01NT04gKCZhcmdzLmNvbW1vbiwgInBrcy1yZWFkLXNidmFy
IiwgNCwgMik7Cj4gKyAgYXJncy5zYnZhcmZsYWdzID0gKGdydWJfaWVlZTEyNzVfY2VsbF90KSBz
YnZhcmZsYWdzOwo+ICsgIGFyZ3Muc2J2YXJ0eXBlID0gKGdydWJfaWVlZTEyNzVfY2VsbF90KSBz
YnZhcnR5cGU7Cj4gKyAgYXJncy5idWZmZXIgPSAoZ3J1Yl9pZWVlMTI3NV9jZWxsX3QpIGJ1ZmZl
cjsKPiArICBhcmdzLmJ1ZmZlcl9sZW4gPSAoZ3J1Yl9pZWVlMTI3NV9jZWxsX3QpIGJ1ZmZlcl9s
ZW47Cj4gKwo+ICsgIGlmIChJRUVFMTI3NV9DQUxMX0VOVFJZX0ZOICgmYXJncykgPT0gLTEpCj4g
KyAgICByZXR1cm4gLTE7Cj4gKwo+ICsgIGlmIChhcmdzLmRhdGFfbGVuID09IElFRUUxMjc1X0NF
TExfSU5WQUxJRCkKPiArICAgIHJldHVybiAtMTsKPiArCj4gKyAgKmRhdGFfbGVuID0gYXJncy5k
YXRhX2xlbjsKPiArCj4gKyAgcmV0dXJuIChpbnQpIGFyZ3MucmM7Cj4gK30KPiBkaWZmIC0tZ2l0
IGEvaW5jbHVkZS9ncnViL2llZWUxMjc1L2llZWUxMjc1LmggYi9pbmNsdWRlL2dydWIvaWVlZTEy
NzUvaWVlZTEyNzUuaAo+IGluZGV4IGM0NDVkMDQ5OS4uZWRkOGNkMGViIDEwMDY0NAo+IC0tLSBh
L2luY2x1ZGUvZ3J1Yi9pZWVlMTI3NS9pZWVlMTI3NS5oCj4gKysrIGIvaW5jbHVkZS9ncnViL2ll
ZWUxMjc1L2llZWUxMjc1LmgKPiBAQCAtMjMwLDYgKzIzMCwyMCBAQCBjaGFyICpFWFBPUlRfRlVO
QyhncnViX2llZWUxMjc1X2VuY29kZV91aW50NCkgKGdydWJfaWVlZTEyNzVfaWhhbmRsZV90IGlo
YW5kbGUsCj4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBn
cnViX3NpemVfdCAqc2l6ZSk7Cj4gICBpbnQgRVhQT1JUX0ZVTkMoZ3J1Yl9pZWVlMTI3NV9nZXRf
YmxvY2tfc2l6ZSkgKGdydWJfaWVlZTEyNzVfaWhhbmRsZV90IGloYW5kbGUpOwo+ICAgCj4gK2lu
dCBFWFBPUlRfRlVOQyAoZ3J1Yl9pZWVlMTI3NV90ZXN0KSAoY29uc3QgY2hhciAqbmFtZSwKPiAr
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBncnViX2llZWUxMjc1X2NlbGxf
dCAqbWlzc2luZyk7Cj4gKwo+ICtpbnQgZ3J1Yl9pZWVlMTI3NV9wa3NfbWF4X29iamVjdF9zaXpl
IChncnViX3NpemVfdCAqcmVzdWx0KTsKPiArCj4gK2ludCBncnViX2llZWUxMjc1X3Brc19yZWFk
X29iamVjdCAoZ3J1Yl91aW50OF90IGNvbnN1bWVyLCBncnViX3VpbnQ4X3QgKmxhYmVsLAo+ICsg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGdydWJfc2l6ZV90IGxhYmVsX2xlbiwg
Z3J1Yl91aW50OF90ICpidWZmZXIsCj4gKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgZ3J1Yl9zaXplX3QgYnVmZmVyX2xlbiwgZ3J1Yl9zaXplX3QgKmRhdGFfbGVuLAo+ICsgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGdydWJfdWludDMyX3QgKnBvbGljaWVzKTsK
PiArCj4gK2ludCBncnViX2llZWUxMjc1X3Brc19yZWFkX3NidmFyIChncnViX3VpbnQ4X3Qgc2J2
YXJmbGFncywgZ3J1Yl91aW50OF90IHNidmFydHlwZSwKPiArICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgIGdydWJfdWludDhfdCAqYnVmZmVyLCBncnViX3NpemVfdCBidWZmZXJfbGVu
LAo+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgZ3J1Yl9zaXplX3QgKmRhdGFf
bGVuKTsKPiArCj4gICBncnViX2Vycl90IEVYUE9SVF9GVU5DKGdydWJfY2xhaW1tYXApIChncnVi
X2FkZHJfdCBhZGRyLCBncnViX3NpemVfdCBzaXplKTsKPiAgIAo+ICAgaW50CgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
