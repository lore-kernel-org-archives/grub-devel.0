Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DD064C71135
	for <grub-devel@archiver.kernel.org>; Thu, 12 Jun 2025 00:04:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uPVQW-0002wS-3V; Wed, 11 Jun 2025 20:04:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1uPVQP-0002vY-3j
 for grub-devel@gnu.org; Wed, 11 Jun 2025 20:04:09 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1uPVQL-0000fW-Kj
 for grub-devel@gnu.org; Wed, 11 Jun 2025 20:04:08 -0400
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 55BMPR79002540
 for <grub-devel@gnu.org>; Thu, 12 Jun 2025 00:04:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=corp-2025-04-25; bh=D7HTMai+qSs+pKeWugM4lY+96sXw2
 YG5vQ1qAWfCruA=; b=UAUrXfeveF2acP7KYwRasPFn9yqLJAkgT+yzCBQVdb2uN
 zgZB70+ua049uwaYHEIyS9Oe8ryfzVYpJsr2PSj3DW8VcpPac4yxHRGj7SWj60Wx
 NmGDV645YWcQ4vSWleX1pwyySvr9pEvv0MMjgvWqUFBnvSdVRNBAkkjyRSL+EELK
 gxCLu+WTZe73Kn0luGr7DYLscoY7MfutkfPj/GSglsFhdeJjZGyNPpLN9HLYAh1j
 60ylvXAeVLvXN5e4ofGds2u/u3x7XyVthSZNTTsZrP2VKJ2g8bqwxx5Stz/SnqGI
 XBjtepLO/HJpZDJVGXGKbzho5MxgOi+7rfJD9qwXg==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 474cbegqf6-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Thu, 12 Jun 2025 00:04:00 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 55BNWnl8004011
 for <grub-devel@gnu.org>; Thu, 12 Jun 2025 00:03:59 GMT
Received: from pps.reinject (localhost [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 474bvawafh-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Thu, 12 Jun 2025 00:03:59 +0000
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 55C03wHo000930
 for <grub-devel@gnu.org>; Thu, 12 Jun 2025 00:03:58 GMT
Received: from localhost
 (lidochen-ol8-1.allregionaliads.osdevelopmeniad.oraclevcn.com
 [100.100.250.72])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTP id
 474bvawaf3-1; Thu, 12 Jun 2025 00:03:58 +0000
To: grub-devel@gnu.org, daniel.kiper@oracle.com
Subject: [PATCH v2] lib/LzmaEnc: Validate 'len' before subtracting
Date: Thu, 12 Jun 2025 00:03:58 +0000
Message-Id: <20250612000358.3720029-1-lidong.chen@oracle.com>
X-Mailer: git-send-email 2.39.3
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-06-11_10,2025-06-10_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 malwarescore=0 mlxscore=0
 mlxlogscore=999 phishscore=0 spamscore=0 suspectscore=0 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2505160000
 definitions=main-2506110202
X-Proofpoint-GUID: eHuTyuYDV-JzA0WDxz_mTfPDitA9p_iI
X-Authority-Analysis: v=2.4 cv=BffY0qt2 c=1 sm=1 tr=0 ts=684a1970 b=1 cx=c_pps
 a=e1sVV491RgrpLwSTMOnk8w==:117 a=e1sVV491RgrpLwSTMOnk8w==:17
 a=6IFa9wvqVegA:10 a=yPCof4ZbAAAA:8 a=GOJfOnXwYa2fDNeNq6kA:9 cc=ntf
 awl=host:14714
X-Proofpoint-ORIG-GUID: eHuTyuYDV-JzA0WDxz_mTfPDitA9p_iI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNjExMDIwMiBTYWx0ZWRfXx+LPeMoYWtdM
 RxVyLN4Tms9Smp2+jfrZyQORRp331MzswnXD6AOCmdMeqSFki2Q024Zzv7fPCBRbeqhILSjIO2X
 QOp94+z+6UcH0A7VsdCWhSGtFDZ6/gCAWu/G+2w2Oe5z/zcRyENXAwoWCZO3Ipgp8qzM2VkU9hJ
 juB8Ekg++Bpo8TWPCAdy8TKgODVkQ0BguFFKRnFLXtgdYkA8KxoxmNBx0jm4Qkz3nTqmraCRDum
 BVUReLWfwn8VbDHQv2NgcYzqNOQFZF03ZmfcnpbMOauYvvX1xuBV7vCbhJoSVnCiI7xkTrs48Vs
 hje6P1ghYB5Bb/QSgktLP88h+BDC+Vqv7JCGJDAvy1BQT7ILkpny3F0F9PFzB7dTy/FmmfIa69O
 94QwQWJ7oBNDFkIOch5urtk4e38dsP95fxxoKoGUe9o3nkEWkeEqw3u7d+mBU6yF5xXlkrBE
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=lidong.chen@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
From: Lidong Chen via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Lidong Chen <lidong.chen@oracle.com>, ross.philipson@oracle.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SW4gTHptYUVuY19Db2RlT25lQmxvY2soKSwgYm90aCBHZXRPcHRpbXVtRmFzdCgpIGFuZCBHZXRP
cHRpbXVtKCkKcmV0dXJucyBhIHZhbHVlIG9mIGdyZWF0ZXIgb3IgZXF1YWwgdG8gMSwgd2hpY2gg
aXMgYXNzaWduZWQgdG8KJ2xlbicuIEJ1dCBzaW5jZSBMWk1BX01BVENIX0xFTl9NSU4gPT0gMiwg
J2xlbicgc2hvdWxkIGJlIHZhbGlkYXRlZApiZWZvcmUgcGVyZm9ybWluZyAibGVuIC0gTFpNQV9N
QVRDSF9MRU5fTUlOIiB0byBhdm9pZCB1bmRlcmZsb3cKd2hlbiAnbGVuJyBlcXVhbHMgdG8gMS4K
CkZpeGVkOiBDSUQgNTE1MDgKClNpZ25lZC1vZmYtYnk6IExpZG9uZyBDaGVuIDxsaWRvbmcuY2hl
bkBvcmFjbGUuY29tPgotLS0KIGdydWItY29yZS9saWIvTHptYUVuYy5jIHwgNSArKysrKwogMSBm
aWxlIGNoYW5nZWQsIDUgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9saWIv
THptYUVuYy5jIGIvZ3J1Yi1jb3JlL2xpYi9Mem1hRW5jLmMKaW5kZXggNTJiMzMxNTU4Li5lOTdj
ZDE1YTAgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9saWIvTHptYUVuYy5jCisrKyBiL2dydWItY29y
ZS9saWIvTHptYUVuYy5jCkBAIC0xODgwLDYgKzE4ODAsMTEgQEAgc3RhdGljIFNSZXMgTHptYUVu
Y19Db2RlT25lQmxvY2soQ0x6bWFFbmMgKnAsIEJvb2wgdXNlTGltaXRzLCBVSW50MzIgbWF4UGFj
a1NpemUKICAgICAgICAgVUludDMyIHBvc1Nsb3QsIGxlblRvUG9zU3RhdGU7CiAgICAgICAgIFJh
bmdlRW5jX0VuY29kZUJpdCgmcC0+cmMsICZwLT5pc1JlcFtwLT5zdGF0ZV0sIDApOwogICAgICAg
ICBwLT5zdGF0ZSA9IGtNYXRjaE5leHRTdGF0ZXNbcC0+c3RhdGVdOworICAgICAgICBpZiAobGVu
IDwgTFpNQV9NQVRDSF9MRU5fTUlOKQorICAgICAgICB7CisgICAgICAgICAgcC0+cmVzdWx0ID0g
U1pfRVJST1JfREFUQTsKKyAgICAgICAgICByZXR1cm4gQ2hlY2tFcnJvcnMocCk7CisgICAgICAg
IH0KICAgICAgICAgTGVuRW5jX0VuY29kZTIoJnAtPmxlbkVuYywgJnAtPnJjLCBsZW4gLSBMWk1B
X01BVENIX0xFTl9NSU4sIHBvc1N0YXRlLCAhcC0+ZmFzdE1vZGUsIHAtPlByb2JQcmljZXMpOwog
ICAgICAgICBwb3MgLT0gTFpNQV9OVU1fUkVQUzsKICAgICAgICAgR2V0UG9zU2xvdChwb3MsIHBv
c1Nsb3QpOwotLSAKMi4zNC4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0
dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
