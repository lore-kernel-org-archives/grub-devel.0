Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 53677C2BD09
	for <grub-devel@archiver.kernel.org>; Tue,  9 Jul 2024 06:58:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sR4nG-0003kT-ED; Tue, 09 Jul 2024 02:57:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchauras@linux.ibm.com>)
 id 1sR4nD-0003jT-T6
 for grub-devel@gnu.org; Tue, 09 Jul 2024 02:57:39 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchauras@linux.ibm.com>)
 id 1sR4nC-0006RZ-Du
 for grub-devel@gnu.org; Tue, 09 Jul 2024 02:57:39 -0400
Received: from pps.filterd (m0353724.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 4696Qf0g024899
 for <grub-devel@gnu.org>; Tue, 9 Jul 2024 06:57:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=from
 :to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding; s=pp1; bh=qchu1omvxoFPM
 lV1VUM4y+Y4KsXN9oqLtKMJ2oZAcMA=; b=jhkR2+FzSKcSmsRA+Q2TOXD5i/OH4
 KkxDKEwKaegnPdizxRUKmdrnhoAmlev86BaDZ+bo35OkgZMK3UPu4NVtLfnqZTjA
 6lTEvLeIvpPHlzxya0FftkuKLkeTR2fR8YspTVTvHCfLFxsPCHUZtefXOGOw0viO
 m45uFTNFAntXbG7ibpK6SiQ0Nu8pNjabBlSn6NLbYdXr83MEWX6el88qiEXbUtLu
 TlgS92fKDVQ+fInH6/9qFGQ1CFuz8Hz8OqHTx3eAVYkSNpy+ljE+ddO5rIKMoEZd
 MRVulkCe60KLfTc0ck22cuXX3t0nk0WfrbgnTMAeYNcsDgUZnkszt7UDg==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 408v1yghvd-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Tue, 09 Jul 2024 06:57:36 +0000 (GMT)
Received: from m0353724.ppops.net (m0353724.ppops.net [127.0.0.1])
 by pps.reinject (8.18.0.8/8.18.0.8) with ESMTP id 4696vaXa005056
 for <grub-devel@gnu.org>; Tue, 9 Jul 2024 06:57:36 GMT
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 408v1yghvb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 09 Jul 2024 06:57:36 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 46953Ent024598; Tue, 9 Jul 2024 06:57:35 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 407hrmk0dd-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 09 Jul 2024 06:57:35 +0000
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com
 [10.20.54.101])
 by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 4696vUCX51314986
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 9 Jul 2024 06:57:32 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 0447820040;
 Tue,  9 Jul 2024 06:57:30 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id C30ED2004B;
 Tue,  9 Jul 2024 06:57:27 +0000 (GMT)
Received: from li-e1dea04c-3555-11b2-a85c-f57333552245.ibm.com.com (unknown
 [9.36.2.153]) by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Tue,  9 Jul 2024 06:57:27 +0000 (GMT)
From: Mukesh Kumar Chaurasiya <mchauras@linux.ibm.com>
To: grub-devel@gnu.org
Cc: Mukesh Kumar Chaurasiya <mchauras@linux.ibm.com>, mchauras@hotmail.com
Subject: Re: [PATCH V6] ieee1275/ofdisk: retry on open and read failure
Date: Tue,  9 Jul 2024 12:26:26 +0530
Message-ID: <20240709065650.171145-2-mchauras@linux.ibm.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <CAEaD8JMdH=9f=n2HrZbVjrrr9+n3=TAOHbT-E6h0Wx18ZpuRKg@mail.gmail.com>
References: <CAEaD8JMdH=9f=n2HrZbVjrrr9+n3=TAOHbT-E6h0Wx18ZpuRKg@mail.gmail.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: KzMgc3snV88px2yUaV-G4gX_QeUhhy-L
X-Proofpoint-ORIG-GUID: m0SQJzS3s0gQYFlZhNOXg6FdobhZuL1l
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.680,FMLib:17.12.28.16
 definitions=2024-07-08_15,2024-07-08_01,2024-05-17_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 mlxlogscore=421 clxscore=1015
 mlxscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 bulkscore=0 adultscore=0 suspectscore=0 priorityscore=1501 impostorscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.19.0-2406140001
 definitions=main-2407090045
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=mchauras@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_MSPIKE_H3=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGksCgpTb3JyeSBmb3IgbGF0ZSByZXBseS4KClRoaXMgaGFzIGEgc29tZXRoaW5nIGxpa2UgdGhp
cyB0byBwcmV2ZW50IGFsbCB0aGUgbWFjaGluZXMgdG8gdHJ5IGF0IHRoZSBzYW1lCnRpbWUuCgor
ICAgICAgICogSW5jcmVhc2Ugd2FpdCB0aW1lIGZvciBzdWJzZXF1ZW50IHJlcXVlc3RzCisgICAg
ICAgKiBDdXIgdGltZSBpcyB1c2VkIGFzIGEgc291cmNlIG9mIHJhbmRvbW5lc3MKKyAgICAgICAq
LworICAgICAgZ3J1Yl9taWxsaXNsZWVwICgoMzIgPDwgKytpbmMpICogKGdydWJfZ2V0X3RpbWVf
bXMgKCkgJSAzMikpOwoKQmVzdCByZWdhcmRzLApNdWtlc2ggS3VtYXIgQ2hhdXJhc2l5YQoKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
