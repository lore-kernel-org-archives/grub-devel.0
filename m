Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0F099C36011
	for <grub-devel@archiver.kernel.org>; Thu, 27 Mar 2025 17:57:43 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1txrTT-0008AR-Pt; Thu, 27 Mar 2025 13:57:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1txrTC-00088L-Hk
 for grub-devel@gnu.org; Thu, 27 Mar 2025 13:56:46 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1txrTA-0008DG-LN
 for grub-devel@gnu.org; Thu, 27 Mar 2025 13:56:46 -0400
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 52RFfpKB028139
 for <grub-devel@gnu.org>; Thu, 27 Mar 2025 17:56:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=corp-2023-11-20; bh=IRfRc
 7R0KQbKVXN4LoPrMCccSRaxD1FjaI73qhikPmU=; b=Cp8HdU2xVDIBIT8mp2Opz
 lean7UYXTZv+TKXVxzkKSVKWiH4nXBPRQxaGh5/84fkWzmK8GL8Avf04Gd69HLAd
 AmbQeCLdBKgt3GfOcbaJBqMlXLytjMHioIZherRDXl44CDGmraipmFzKxJHu+epb
 HZq31Cs5+D1UKArrXHs8RiCIolB2bL0t0JzSYYp/pEOc+FT0HOo14tMyWF92WUtw
 n6/H0yHoLbggbCeGjyW513SH6MLrDwoer/qow+gZwWw+FeyPDsDqEJNx0KbkVIhy
 KxQcXDWaVLczv84pZ88SZA/vknUDY4zydx+WOlkrjpDzfGNrJWpxwHC23AbZaUo9
 Q==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 45hn7dwatm-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Thu, 27 Mar 2025 17:56:41 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 52RGtIkd036488
 for <grub-devel@gnu.org>; Thu, 27 Mar 2025 17:56:40 GMT
Received: from pps.reinject (localhost [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 45jj5fmn5k-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Thu, 27 Mar 2025 17:56:40 +0000
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 52RHueeT016242
 for <grub-devel@gnu.org>; Thu, 27 Mar 2025 17:56:40 GMT
Received: from localhost
 (lidochen-ol8-1.allregionaliads.osdevelopmeniad.oraclevcn.com
 [100.100.250.72])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTP id
 45jj5fmn53-1; Thu, 27 Mar 2025 17:56:40 +0000
To: grub-devel@gnu.org, daniel.kiper@oracle.com, ross.philipson@oracle.com
Subject: [PATCH 5/5] loader/xnu: Fix memory leak
Date: Thu, 27 Mar 2025 17:56:35 +0000
Message-Id: <20250327175635.925615-6-lidong.chen@oracle.com>
X-Mailer: git-send-email 2.39.3
In-Reply-To: <20250327175635.925615-1-lidong.chen@oracle.com>
References: <20250327175635.925615-1-lidong.chen@oracle.com>
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1095,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-03-27_03,2025-03-26_02,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 spamscore=0 bulkscore=0
 malwarescore=0 mlxlogscore=999 suspectscore=0 adultscore=0 phishscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2502280000
 definitions=main-2503270122
X-Proofpoint-GUID: 6wNlHqZ2VQZrljd-MBvccJw4bfBaaB_3
X-Proofpoint-ORIG-GUID: 6wNlHqZ2VQZrljd-MBvccJw4bfBaaB_3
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
Cc: Lidong Chen <lidong.chen@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SW4gZ3J1Yl94bnVfbG9hZF9rZXh0X2Zyb21fZGlyKCksIHdoZW4gdGhlIGNhbGwgdG8gZ3J1Yl9k
ZXZpY2Vfb3BlbigpCmZhaWxlZCwgaXQgc2ltcGx5IGNsZWFuZWQgdXAgcHJldmlvdXNseSBhbGxv
Y2F0ZWQgbWVtb3J5IGFuZCByZXR1cm5lZApHUlVCX0VSUl9OT05FLiBIb3dldmVyLCBpdCBuZWds
ZWN0ZWQgdG8gZnJlZSBjdHgtPm5ld2Rpcm5hbWUgd2hpY2ggaXMKYWxsb2NhdGVkIGJlZm9yZSB0
aGUgY2FsbCB0byBncnViX2RldmljZV9vcGVuKCkuCgpGaXhlczogQ0lEIDQ3Mzg1OQoKU2lnbmVk
LW9mZi1ieTogTGlkb25nIENoZW4gPGxpZG9uZy5jaGVuQG9yYWNsZS5jb20+Ci0tLQogZ3J1Yi1j
b3JlL2xvYWRlci94bnUuYyB8IDEgKwogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspCgpk
aWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xvYWRlci94bnUuYyBiL2dydWItY29yZS9sb2FkZXIveG51
LmMKaW5kZXggNGNjYTU1ZGY5Li44MDgzMTM4NmUgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9sb2Fk
ZXIveG51LmMKKysrIGIvZ3J1Yi1jb3JlL2xvYWRlci94bnUuYwpAQCAtMTI1OCw2ICsxMjU4LDcg
QEAgZ3J1Yl94bnVfbG9hZF9rZXh0X2Zyb21fZGlyIChjaGFyICpkaXJuYW1lLCBjb25zdCBjaGFy
ICpvc2J1bmRsZXJlcXVpcmVkLAogICAgICAgZ3J1Yl9kZXZpY2VfY2xvc2UgKGRldik7CiAgICAg
fQogICBncnViX2ZyZWUgKGRldmljZV9uYW1lKTsKKyAgZ3J1Yl9mcmVlIChjdHgubmV3ZGlybmFt
ZSk7CiAKICAgcmV0dXJuIEdSVUJfRVJSX05PTkU7CiB9Ci0tIAoyLjM0LjEKCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
