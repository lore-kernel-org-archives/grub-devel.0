Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E5453C5AD49
	for <grub-devel@archiver.kernel.org>; Fri,  6 Jun 2025 08:46:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uNSi2-0002yL-4k; Fri, 06 Jun 2025 04:45:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1uNShz-0002uw-0G
 for grub-devel@gnu.org; Fri, 06 Jun 2025 04:45:51 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1uNShv-00038z-NQ
 for grub-devel@gnu.org; Fri, 06 Jun 2025 04:45:50 -0400
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5563h5bE031619;
 Fri, 6 Jun 2025 08:45:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=jCJX1s
 JXlV2NUNfwWfeGidROGaFG1Mp3gt04JOIduQU=; b=NK3xu5ms9dD3XATM/3NPR5
 ALUwkECR/5+WZdUigc5Cz86w/2yIR6h8LES3ekzPRVfU0z6ncH4VjnPyVQJ3EyVy
 9P2IHlrVt79Hse/s/MWbsHO+HoHdeOnHbJnn6Cs4psoqAbod8vFliMCO9eOBmlHZ
 22kF5z/GosEHrHJlw6cXIeE+sPuIv/IcN7l6Jj/qhfE56IfQi5w1M5QuvWYTsemz
 x2l+xrugAesNr//InaupKAnRqlqBmG0T4fk1/ewYJXXn3Hg0IhwuMxXGA+ZineVR
 +9T56HJXKE9hvMmc14OKbGbnFiwf5y0eS3yWc76CrNgFKmzqQVD6iJywm9KACqug
 ==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 47332yq1d1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 06 Jun 2025 08:45:43 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5566fXKP019898;
 Fri, 6 Jun 2025 08:45:42 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 470d3p8nmv-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 06 Jun 2025 08:45:42 +0000
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com
 [10.241.53.101])
 by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5568jghg11207332
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 6 Jun 2025 08:45:42 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 0F70158060;
 Fri,  6 Jun 2025 08:45:42 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id CE1D25805F;
 Fri,  6 Jun 2025 08:45:41 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Fri,  6 Jun 2025 08:45:41 +0000 (GMT)
MIME-Version: 1.0
Date: Fri, 06 Jun 2025 14:15:41 +0530
From: Avnish Chouhan <avnish@linux.ibm.com>
To: Alec Brown <alec.r.brown@oracle.com>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: : Re: [PATCH v4 2/4] blsuki: Add blscfg command to parse Boot
 Loader Specification snippets
In-Reply-To: <CH3PR10MB68346F75101CEE1D878604E2BC6FA@CH3PR10MB6834.namprd10.prod.outlook.com>
References: <mailman.2919.1747831917.8051.grub-devel@gnu.org>
 <7f60d0d1dc924a12c3bfadb029356c3c@linux.ibm.com>
 <CH3PR10MB6834564CB474D40E85F36552BC6DA@CH3PR10MB6834.namprd10.prod.outlook.com>
 <68169d1c553d9f8f587318712fb60665@linux.ibm.com>
 <CH3PR10MB68346F75101CEE1D878604E2BC6FA@CH3PR10MB6834.namprd10.prod.outlook.com>
Message-ID: <2f703ff31368080e9e093637f960946f@linux.ibm.com>
X-Sender: avnish@linux.ibm.com
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: aJOaZm7eRsavGlIPp2mz2hNmfG6Tsnxt
X-Proofpoint-ORIG-GUID: aJOaZm7eRsavGlIPp2mz2hNmfG6Tsnxt
X-Authority-Analysis: v=2.4 cv=SO9CVPvH c=1 sm=1 tr=0 ts=6842aab7 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=6IFa9wvqVegA:10 a=VnNF1IyMAAAA:8 a=Yg5IUiL-fEzVy0_0RtkA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNjA2MDA3OCBTYWx0ZWRfXznKAwz49hXgS
 55sdGO4zk3qzdJraWbtdQ76PsxSu+WErOPD9YuTBYM5SJqY49yma5BqIMeql6ZPVHP8LT2tsoEi
 VKC35M4V2k2PBpkpmoGa2cie9c8OdFPxxIKEQ5yg994e5+ze4bjnwG6/qbmEgdXs1WbeXphghd8
 9LnsyLUuaNcWgM2UUI2dBojdMSBWHLSRxgKFXxIC9s4GPSlg+uSdJmWU2Ya4PNY6AHrfNBvONYg
 s0MxmfULuzmEunvY1nlefjtc+mRu8XU1MrU1S5C+Y9dUpmrzMU+O01j5xoGxZU6aYdFRGBQGrFq
 hebe9A6GU/nTnxrL9dyDMKJmdD+9B0FjS7Xplb3FOwr2HqcHMh5Wp5JmrE4JWAgbsbJJs13ba3f
 nMC4Pdgm+K7t+cpKgtsbmoPy3KVnA11mpo4GgEQDa0u0Qd7AzpQbBrYV/rY42xsdwY4eGwqp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-06-06_02,2025-06-05_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0
 impostorscore=0 phishscore=0 priorityscore=1501 adultscore=0
 mlxlogscore=780 clxscore=1015 spamscore=0 lowpriorityscore=0 bulkscore=0
 mlxscore=0 suspectscore=0 classifier=spam authscore=0 authtc=n/a authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2505280000
 definitions=main-2506060078
Received-SPF: pass client-ip=148.163.158.5; envelope-from=avnish@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

SGkgQWxlYywKCkkgYmVsaWV2ZSB5b3UncmUgYXJlIHJpZ2h0LiBNYWtpbmcgImRvIHdoaWxlIiBh
ICJ3aGlsZSIgd2lsbCBub3QgbWFrZSAKYW55IGRpZmZlcmVuY2UgZm9yIHRoZSBpbmZpbml0ZSBz
Y2VuYXJpby4KQWRkaW5nIGEgY2hlY2sgd2hpY2ggeW91IG1lbnRpb25lZCAiY2hlY2tpbmcgYSB2
YWx1ZSBhZnRlciByZW1vdmluZyB0aGUgCmV4Y2VzcyIgd2lsbCByZXNvbHZlIHRoZSBjb25jZXJu
cyBJIHJhaXNlZC4KVGhhbmsgeW91IQoKUmVnYXJkcywKQXZuaXNoIENob3VoYW4KClJldmlld2Vk
LWJ5OsKgQXZuaXNowqBDaG91aGFuwqA8YXZuaXNoQGxpbnV4LmlibS5jb20+CgoKPiBIaSBBdm5p
c2gsCj4gCj4gRm9yIHRoZSBsb29wLCB3ZSBhcmUgaW5jcmVtZW50aW5nIHRoZSAnc2VwYXJhdG9y
JyBwb2ludGVyIGJ1dCBzaW5jZSB3ZSAKPiBhcmUKPiB1c2luZyBhIGRvLXdoaWxlIGxvb3AsIGl0
J3MgaGFwcGVuaW5nIGJlZm9yZSB3ZSBjaGVjayB0aGUgZXNjYXBlIAo+IGNvbmRpdGlvbiBvZgo+
IHRoZSBsb29wLgo+IAo+PiBJZiBJIHVuZGVyc3Rvb2QgdGhlIHB1cnBvc2Ugb2YgdGhpcyBsb29w
IGNvcnJlY3RseSwgSSB3b3VsZCBkbyAKPj4gc29tZXRoaW5nCj4+IGxpa2UgdGhpcyBiZWxvdzoK
Pj4gCj4+IHdoaWxlICgqc2VwYXJhdG9yID09ICcgJyB8fCAqc2VwYXJhdG9yID09ICdcdCcpCj4+
ICAgIHsKPj4gICAgICAuLi4KPj4gICAgICBzZXBhcmF0b3IrKzsKPj4gICAgfQo+PiAKPiAKPiBX
ZSBjb3VsZCB3cml0ZSBpdCB0aGlzIHdheSBidXQgd2Ugd291bGQgc3RpbGwgbmVlZCB0byBpbmNy
ZW1lbnQgdGhlIAo+ICdzZXBhcmF0b3InCj4gcG9pbnRlciBiZWZvcmUgZW50ZXJpbmcgdGhlIGxv
b3Agc2luY2Ugd2UganVzdCB3cm90ZSBhbiBlbmQgb2Ygc3RyaW5nIAo+IGNoYXJhY3Rlcgo+IHdo
ZXJlIHRoZSBwcmV2aW91cyBzcGFjZSBvciB0YWIgd2FzLgo+IAo+IEFsZWMgQnJvd24KPiAKPj4g
Cj4+IFRoYW5rIHlvdSEKPj4gCj4+IFJlZ2FyZHMsCj4+IEF2bmlzaCBDaG91aGFuCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
