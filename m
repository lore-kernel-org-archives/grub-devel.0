Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F2F97C4332F
	for <grub-devel@archiver.kernel.org>; Tue, 31 Oct 2023 15:50:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qxr0s-0004Hg-8U; Tue, 31 Oct 2023 11:50:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1qxr0o-0004GQ-FA
 for grub-devel@gnu.org; Tue, 31 Oct 2023 11:50:38 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1qxr0m-0005jA-Ek
 for grub-devel@gnu.org; Tue, 31 Oct 2023 11:50:38 -0400
Received: from pps.filterd (m0353723.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 39VFj8Ci013126; Tue, 31 Oct 2023 15:50:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=message-id : date :
 subject : to : references : from : in-reply-to : content-type :
 content-transfer-encoding : mime-version; s=pp1;
 bh=myOpGzHnFUoiqc1z/rYy3FsJb2B2eT3ji9Ksnzt/Rwg=;
 b=Rhik5JXVza3ZxCxqwhEQ6XT3gSStgrhG5hHc07fVQh+l9CROGmf5dhr5+T7+gTeuTPF8
 nLtHmxbh75aCC9imFsZBOTq/RvCqRCmL50lOrnv/xdglDqI7YZR+cjv7oZlntTjo/II0
 1XiujZmHVZS5jyThCgqd7OMeUUeAezt1HE6UFwsaHv2jHkGWQWHFdyYvrN8WS7F5i0o/
 9168sInUf8iNaH4VP44SZkHmfcc5znJWfhvResvneRg/rLFa4vj7hxkH+W+uV5eiFXdf
 KbwFeT32NyTutQd8eXkayRFpIZI+cgkQiqvBB1Hn9RLf69HeD2czlzrLHMHPdcs7S/+6 sw== 
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3u34gd8750-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 31 Oct 2023 15:50:34 +0000
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 39VEcihR031381; Tue, 31 Oct 2023 15:50:34 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 3u1fb213e3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 31 Oct 2023 15:50:34 +0000
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com
 [10.39.53.229])
 by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 39VFoX9c11862738
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 31 Oct 2023 15:50:33 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 6D8A85805B;
 Tue, 31 Oct 2023 15:50:33 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 2B9BD5805D;
 Tue, 31 Oct 2023 15:50:33 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
 Tue, 31 Oct 2023 15:50:33 +0000 (GMT)
Message-ID: <f1109d1d-7caa-4d3c-a97e-7c89ea19b5d0@linux.ibm.com>
Date: Tue, 31 Oct 2023 11:50:32 -0400
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/8] ppc64: Restrict memory allocations for kernel and
 initrd
Content-Language: en-US
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <dkiper@net-space.pl>
References: <20231027141411.822827-1-stefanb@linux.ibm.com>
 <20231031152038.u253fgauvd4h2h2o@tomti.i.net-space.pl>
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20231031152038.u253fgauvd4h2h2o@tomti.i.net-space.pl>
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: 5TSMWifPwVoggBxntKgPns8hQ4aY5RiM
X-Proofpoint-ORIG-GUID: 5TSMWifPwVoggBxntKgPns8hQ4aY5RiM
X-Proofpoint-UnRewURL: 0 URL was un-rewritten
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-10-31_02,2023-10-31_03,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0
 malwarescore=0 lowpriorityscore=0 mlxlogscore=999 suspectscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 impostorscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2310240000 definitions=main-2310310125
Received-SPF: pass client-ip=148.163.158.5; envelope-from=stefanb@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

Ck9uIDEwLzMxLzIzIDExOjIwLCBEYW5pZWwgS2lwZXIgd3JvdGU6Cj4gT24gRnJpLCBPY3QgMjcs
IDIwMjMgYXQgMTA6MTQ6MDNBTSAtMDQwMCwgU3RlZmFuIEJlcmdlciB3cm90ZToKPj4gVGhpcyBz
ZXJpZXMgb2YgcGF0Y2hlcyBjb252ZXJ0cyB0aGUgbWVtb3J5IGFsbG9jYXRvciBmb3Iga2VybmVs
IGFuZCBpbml0cmQKPj4gdG8gdXNlIHRoZSBwcGM2NCByZWdpb25zX2NsYWltIG1lbW9yeSBhbGxv
Y2F0b3IgdGhhdCB0YWtlcyBpbnRvIGFjY291bnQKPj4gbWVtb3J5IHJlZ2lvbnMgdGhhdCBhcmUg
bm90IGFsbG93ZWQgdG8gYmUgdXNlZCwgc3VjaCBhcyB0aGUgZ2FwIGJldHdlZW4KPj4gNjQwTUIg
YW5kIDc2OE1CIGFzIHdlbGwgYXMgbWVtb3J5IHJlZ2lvbnMgYmV5b25kIGFuIHVwcGVyIGFkZHJl
c3MgaW4gY2FzZQo+PiBhbiBmYWR1bXAgaXMgcHJlc2VudC4gT3RoZXJ3aXNlIHRob3NlIHR3byBj
b3VsZCBiZSBsb2FkZWQgaW50byB0aG9zZQo+PiBmb3JiaWRkZW4gbWVtb3J5IHJlZ2lvbnMgYW5k
IGVpdGhlciBjYXVzZSBhIGNyYXNoIG9yIGNvcnJ1cHRpb24gb2YgdGhlCj4+IGZhZHVtcC4KPj4K
Pj4gSSBhZGp1c3RlZCB0aGUga2VybmVsIGFuZCBpbml0cmQgbG9hZCBpbiBsb2FkZXIvcG93ZXJw
Yy9pZWVlMTI3NSB0byB1c2UgdGhlCj4+IG5ldyBtZW1vcnkgYWxsb2NhdG9yLiBJIGFtIG5vdCBh
d2FyZSBvZiB3aGljaCBvdGhlciBwbGF0Zm9ybXMgYmVzaWRlcwo+PiBQb3dlclZNIGFuZCBQb3dl
cktWTSwgaWYgYW55LCBtYXkgYmUgdXNpbmcgdGhpcyBjb2RlIGFuZCBzbyBJIGRpZCBub3QKPj4g
dG91Y2ggdGhlIGZ1bmN0aW9ucyBsb2FkaW5nIDMyIGJpdCBrZXJuZWxzLCB3aGljaCB0aGUgdGFy
Z2V0ZWQgcGxhdGZvcm0gZG9lcwo+PiBub3QgdHlwaWNhbGx5IHVzZS4KPj4KPj4gVGhlIGxhc3Qg
cGF0Y2ggaXMgZm9yIHZpZXdpbmcgd2hlcmUgdGhlIG1lbW9yeSBhbGxvY2F0aW9ucyBhcmUgZ29p
bmcgYW5kCj4+IGlzIG5vdCB0byBiZSBhcHBsaWVkLCBvZiBjb3Vyc2UuCj4gSSBhbSBub3QgZW50
aXJlbHkgY29udmluY2VkIHdlIG5lZWQgdGhpcyBmb3IgdGhlIHVwY29taW5nIHJlbGVhc2UuIE15
Cj4gY29uY2VybiBpcyB0aGF0IHRoaXMgcGF0Y2ggc2V0IG1ha2VzIGEgbG90IG9mIGNoYW5nZXMu
IE9LLCB0aGV5IGFyZQo+IG1vc3RseSBsaW1pdGVkIHRvIHRoZSBJRUVFIDEyNzUgc3R1ZmYgYnV0
Li4uCgpJIHdpbGwgcG9zdCBhIHYyLgoKVGhlIGtlcm5lbCBhbmQgaW5pdHJkIGxvYWRlciBjb2Rl
IGlzIHNoYXJlZCB3aXRoIFBvd2VyTWFjcyB0aGF0IGFsc28gaGFkIAo2NGJpdCwgc28gdjIgd2ls
bCBpbnRyb2R1Y2Ugc29tZSBmbGFncyB0byBpZGVudGlmeSBQb3dlclZNIGFuZCBQb3dlcktWTSAK
YW5kIHVzZSB0aGUgcmVzdHJpY3RlZCBtZW1vcnkgYWxsb2NhdG9yIG9ubHkgZm9yIHRoZW0uCgoK
Pgo+IEFueXdheSwgcXVpY2sgZ2xhbmNlIHRocm91Z2ggdGhlIHBhdGNoZXMgcmV2ZWFsZWQgdGhh
dCBtb3N0IG9mIHRoZW0KPiBtaXNzaW5nIGV4cGxhbmF0aW9uIHdoeSB0aGV5IGFyZSByZWFsbHkg
bmVlZGVkLiBBdCBsZWFzdC4uLiBQbGVhc2UKPiBmaXggdGhlc2UgdGhpbmdzLi4uCgpPay4gVGhl
IGxpdHRsZSBzdGVwcyBtYWtlIHRoZSBtZW1vcnkgYWxsb2NhdGlvbiBmdW5jdGlvbiBtb3JlIGZs
ZXhpYmxlLgoKIMKgwqAgU3RlZmFuCgoKPgo+IERhbmllbAo+Cj4gX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KPiBHcnViLWRldmVsIG1haWxpbmcgbGlzdAo+
IEdydWItZGV2ZWxAZ251Lm9yZwo+IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
