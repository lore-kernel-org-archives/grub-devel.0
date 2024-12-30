Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D3669E7718F
	for <grub-devel@archiver.kernel.org>; Mon, 30 Dec 2024 23:04:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tSOoY-0008Qd-JY; Mon, 30 Dec 2024 18:04:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tSOoT-0008QF-9f
 for grub-devel@gnu.org; Mon, 30 Dec 2024 18:04:42 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tSOoR-0001aQ-UT
 for grub-devel@gnu.org; Mon, 30 Dec 2024 18:04:41 -0500
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 4BUFTGPs018649;
 Mon, 30 Dec 2024 23:04:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=416m9T
 5daTGJRLmE8cnp04TumiVPJr/0mzZVln6o3Z0=; b=sCf4GVSVYkidcviItMlpE6
 OzBdpKCdH+wujD8lUJ4AerE8zARtlmB9cNAvnPhxIK26Hcsk5xoQjRA1LVDHeV0J
 Yj322cFvove1w5pQSPoplCTcc+fBfywthQjAFUkrNm0Gel4OqTRzu+SXCey8bCLb
 jT/poljKYWT5S3VjqrLNiukTCmAUU1U6n+RmDPJPxVfn74hgs1YX6M8wFWUU+FLk
 bak/+vEizp4/AnBAXIzJ7TkUWdLyHumuARfutGxhrdaQzMJOIJ8vPgd7Z5go+E7S
 Djxm9890EcF/GAjyDQCgw1fsbYhwOknt94N8V6CmtYg6AZCENDdNLol8fWa1UIxw
 ==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 43ug8a4cr9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 30 Dec 2024 23:04:37 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 4BUIYBw0010180;
 Mon, 30 Dec 2024 23:04:36 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 43tvnn7vbq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 30 Dec 2024 23:04:36 +0000
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com
 [10.39.53.230])
 by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 4BUN4ZHX65143254
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 30 Dec 2024 23:04:35 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 32CB55808A;
 Mon, 30 Dec 2024 23:04:35 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 5856E58088;
 Mon, 30 Dec 2024 23:04:34 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 30 Dec 2024 23:04:34 +0000 (GMT)
Message-ID: <b286b796-692d-4193-a44e-96be92682678@linux.ibm.com>
Date: Mon, 30 Dec 2024 18:04:33 -0500
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 15/21] ieee1275: Read the DB and DBX secure boot
 variables
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>, grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, avnish@linux.ibm.com,
 nayna@linux.ibm.com, ssrish@linux.ibm.com
References: <20241218145647.1390837-1-sudhakar@linux.ibm.com>
 <20241218145647.1390837-16-sudhakar@linux.ibm.com>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20241218145647.1390837-16-sudhakar@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: eenqkNcvSk_8Vweuz9Z3GJ2gQN2eVb3N
X-Proofpoint-ORIG-GUID: eenqkNcvSk_8Vweuz9Z3GJ2gQN2eVb3N
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-15_01,2024-10-11_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0
 mlxlogscore=893 bulkscore=0 mlxscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 impostorscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2411120000 definitions=main-2412300197
Received-SPF: pass client-ip=148.163.158.5; envelope-from=stefanb@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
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

CgpPbiAxMi8xOC8yNCA5OjU2IEFNLCBTdWRoYWthciBLdXBwdXNhbXkgd3JvdGU6Cj4gSWYgc2Vj
dXJlIGJvb3QgaXMgZW5hYmxlZCB3aXRoIFBLUywgaXQgd2lsbCByZWFkIHNlY3VyZSBib290IHZh
cmlhYmxlcwo+IHN1Y2ggYXMgZGIgYW5kIGRieCBmcm9tIFBLUyBhbmQgZXh0cmFjdCBjZXJ0aWZp
Y2F0ZXMgZnJvbSBFU0wuCj4gSXQgd291bGQgYmUgc2F2ZWQgaW4gdGhlIHBsYXRmb3JtIGtleXN0
b3JlIGJ1ZmZlciwgYW5kCgpXaGF0IGlzICdpdCcuIFRoZSBjZXJ0aWZpY2F0ZXMgd291bGQgYmUg
c2F2ZWQgLi4uID8KCj4gdGhlIGFwcGVuZGVkc2lnIChtb2R1bGUpIHdvdWxkIHJlYWQgaXQgbGF0
ZXIgdG8gZXh0cmFjdAo+IHRoZSBjZXJ0aWZpY2F0ZSdzIGRldGFpbHMuCgpjZXJ0aWZjYXRlcycg
PwoKPiAKPiBJbiB0aGUgZm9sbG93aW5nIHNjZW5hcmlvcywgc3RhdGljIGtleSBtb2RlIHdpbGwg
YmUgYWN0aXZhdGVkOgo+ICAgMS4gV2hlbiBzZWN1cmUgYm9vdCBpcyBlbmFibGVkIHdpdGggc3Rh
dGljCgpzdGF0aWMga2V5cyA/Cgo+ICAgMi4gV2hlbiBTQiBWZXJzaW9uIGlzIHVuYXZhaWxhYmxl
IGJ1dCBTZWN1cmUgQm9vdCBpcyBlbmFibGVkCj4gICAzLiBXaGVuIFBLUyBzdXBwb3J0IGlzIHVu
YXZhaWxhYmxlIGJ1dCBzZWN1cmUgYm9vdCBpcyBlbmFibGVkCgpTZWN1cmUgQm9vdAoKPiAKPiBO
b3RlOi0KPiAKPiBTQiBWZXJzaW9uIC0gc2VjdXJlIGJvb3QgbW9kZQoKU2VjdXJlIEJvb3QKCj4g
MSAtIFBLUwo+IDAgLSBzdGF0aWMga2V5IChlbWJlZGVkIGtleSkKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0Ckdy
dWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCg==
