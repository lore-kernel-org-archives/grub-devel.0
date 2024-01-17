Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5149FC47422
	for <grub-devel@archiver.kernel.org>; Wed, 17 Jan 2024 07:09:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rQ03D-0006Cl-4a; Wed, 17 Jan 2024 02:09:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchauras@linux.ibm.com>)
 id 1rQ035-00060G-0K
 for grub-devel@gnu.org; Wed, 17 Jan 2024 02:09:19 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchauras@linux.ibm.com>)
 id 1rQ032-0002rI-Jt
 for grub-devel@gnu.org; Wed, 17 Jan 2024 02:09:18 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 40H77Bim017112; Wed, 17 Jan 2024 07:09:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=message-id : date :
 mime-version : subject : to : cc : references : from : in-reply-to :
 content-type : content-transfer-encoding; s=pp1;
 bh=FbD+hKW1ITTKx5nitMqTeZg5ajZAz32BwUterZtHqzs=;
 b=eWwqyXmIKVgDLEtt6xteJBU0nPKsTJqrFMmQ8aIx652OsIxaInqIcA941OMyGgWRqp1i
 upIs0wssD9La8HdRdXrp2QrmC03PnTMm3hfHVwn8i7Y+RUgmyVUvL6E5hGopTfDYyoIS
 h5TNbyKmTUvBSNeJGsDG2+WQz2GywpX6a5BYpn6qlU8nied7AdS70f+g9KmLavxCNLTq
 agP7TmF1GkB1XB4QU5LDHcv8ZMEk7wSKeTtdjoaqX/+MNUMy5rU5xmzLCX62JCK4SoI8
 NleH3oKJMnstSpZoQi+xINwpzfI0v9TEuMIx4Rl+UwAVzPNx9MKLNcBuGniimg3b5xyO 7A== 
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3vpa7m8220-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 17 Jan 2024 07:09:11 +0000
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 40H5B4Jj003712; Wed, 17 Jan 2024 07:09:10 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 3vm4usuxda-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 17 Jan 2024 07:09:10 +0000
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com
 [10.20.54.102])
 by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 40H798OK14746170
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 17 Jan 2024 07:09:08 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id CEED120043;
 Wed, 17 Jan 2024 07:09:08 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 5D32820040;
 Wed, 17 Jan 2024 07:09:07 +0000 (GMT)
Received: from [9.43.79.187] (unknown [9.43.79.187])
 by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 17 Jan 2024 07:09:07 +0000 (GMT)
Message-ID: <698e73b3-e792-4e4d-86f7-e038a094df46@linux.ibm.com>
Date: Wed, 17 Jan 2024 12:39:06 +0530
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH V2] ieee1275/ofdisk: vscsi lun handling on lun len
Content-Language: en-US
To: Daniel Kiper <dkiper@net-space.pl>,
 The development of GNU GRUB <grub-devel@gnu.org>
Cc: meghanaprakash@in.ibm.com, avnish@linux.vnet.ibm.com,
 brking@linux.vnet.ibm.com, mamatha4@linux.vnet.ibm.com,
 mchauras@linux.vnet.ibm.com
References: <20231127123740.109635-3-mchauras@linux.ibm.com>
 <20231129191529.tomo3qz2gtvboser@tomti.i.net-space.pl>
From: Mukesh Kumar Chaurasiya <mchauras@linux.ibm.com>
In-Reply-To: <20231129191529.tomo3qz2gtvboser@tomti.i.net-space.pl>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: vJMx6d_U9lRqkEGykk2MDT_XKGwgW80g
X-Proofpoint-GUID: vJMx6d_U9lRqkEGykk2MDT_XKGwgW80g
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.997,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2024-01-17_02,2024-01-16_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0
 clxscore=1011 spamscore=0 priorityscore=1501 suspectscore=0 bulkscore=0
 phishscore=0 mlxscore=0 lowpriorityscore=0 impostorscore=0 mlxlogscore=961
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2311290000
 definitions=main-2401170048
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=mchauras@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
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

Ck9uIDExLzMwLzIzIDAwOjQ1LCBEYW5pZWwgS2lwZXIgd3JvdGU6Cj4gT24gTW9uLCBOb3YgMjcs
IDIwMjMgYXQgMDY6MDc6NDJQTSArMDUzMCwgTXVrZXNoIEt1bWFyIENoYXVyYXNpeWEgd3JvdGU6
Cj4+IFNpZ25lZC1vZmYtYnk6IE11a2VzaCBLdW1hciBDaGF1cmFzaXlhIDxtY2hhdXJhc0BsaW51
eC5pYm0uY29tPgo+PiAtLS0KPj4gICBncnViLWNvcmUvZGlzay9pZWVlMTI3NS9vZmRpc2suYyB8
IDExICsrKysrKysrLS0tCj4+ICAgMSBmaWxlIGNoYW5nZWQsIDggaW5zZXJ0aW9ucygrKSwgMyBk
ZWxldGlvbnMoLSkKPj4KPj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9kaXNrL2llZWUxMjc1L29m
ZGlzay5jIGIvZ3J1Yi1jb3JlL2Rpc2svaWVlZTEyNzUvb2ZkaXNrLmMKPj4gaW5kZXggYzZjYmEw
YzhhLi45Y2Q4ODk4ZjEgMTAwNjQ0Cj4+IC0tLSBhL2dydWItY29yZS9kaXNrL2llZWUxMjc1L29m
ZGlzay5jCj4+ICsrKyBiL2dydWItY29yZS9kaXNrL2llZWUxMjc1L29mZGlzay5jCj4+IEBAIC0y
MjIsOCArMjIyLDEyIEBAIGRldl9pdGVyYXRlIChjb25zdCBzdHJ1Y3QgZ3J1Yl9pZWVlMTI3NV9k
ZXZhbGlhcyAqYWxpYXMpCj4+ICAgCWdydWJfaWVlZTEyNzVfY2VsbF90IHRhYmxlOwo+PiAgICAg
ICAgIH0KPj4gICAgICAgICBhcmdzOwo+PiArICAgICAgc3RydWN0IGx1bl9idWYgewo+PiArCWdy
dWJfdWludDY0X3QgKmJ1Zl9hZGRyOwo+IFRoaXMgd2lsbCBub3Qgd29yayBvbiAzMi1iaXQgYXJj
aGl0ZWN0dXJlcy4KClVtbS4uLgoKIMKgd2VsbCBpIGNoZWNrZWQgdGhpcyBhbmQgdGhlIGRlZmlu
aXRpb24gZm9yIDMyYml0IGFuZCA2NGJpdCBhcmUgc2FtZS4gClNvIHRoZSBzdHJ1Y3R1cmUgcGFy
dCBzaG91bGQgYmUgZmluZS4KCisgcHRyID0oZ3J1Yl91aW50NjRfdCopKGdydWJfYWRkcl90KSB0
YmxbaV0uYnVmX2FkZHI7CmFuZCB0aGlzIHNob3VsZCBoYW5kbGUgdGhlIDMyYml0IGFyY2ggaW4g
dGVybXMgb2YgYWRkcmVzcy4KZm9yIHJlc3QgaSdsbCBzZW5kIG91dCBhIG5ldyB2ZXJzaW9uIG9m
IHBhdGNoClJlZ2FyZHMsCk11a2VzaAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
