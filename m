Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2A76BC36008
	for <grub-devel@archiver.kernel.org>; Wed, 26 Mar 2025 19:34:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1txWVf-00019R-MT; Wed, 26 Mar 2025 15:33:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1txWVN-00015u-NS
 for grub-devel@gnu.org; Wed, 26 Mar 2025 15:33:45 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1txWVL-0004T4-1S
 for grub-devel@gnu.org; Wed, 26 Mar 2025 15:33:36 -0400
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 52QI53mx031948;
 Wed, 26 Mar 2025 19:33:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=VAYnmdsSvPOf/fSqj
 rWpIMd4XlmTn7p8nUiKW4A2e3g=; b=YU9awGJclaomrqZTs1vz6KNcRg7uU9ONQ
 dqbRCO+PoMyL2q+mm7dUx/uOiAforv2LMORO0EWmkMYFOHDzf6DBcE17NN8i+lfN
 uUnJ1cHi5iH+iSUScSkS51PaQPkO+CVGr0onHdFWxGjrFeVAAD3DK8v+e2Pk/g0u
 QsuZf7wMXAxzL6DErBS+jjPpOFwcsKmgPfdkAQEug5Ssp13dG52c2ISmKFQ7BXHS
 srUdJcBtiE7saQQ4e+hbZ4LLCjQJH1s72u25YV+IFAmPkaaOTUxbPLT6H5wlL6yG
 DMjG8vfkjuA0pDIdCC++Y/bi3P2ItFqjKJ5IVk5Q0eLgvMuXTZaYA==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 45m3q0ny5m-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 26 Mar 2025 19:33:31 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 52QIllKo009692;
 Wed, 26 Mar 2025 19:33:31 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 45j9rkssva-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 26 Mar 2025 19:33:31 +0000
Received: from smtpav07.fra02v.mail.ibm.com (smtpav07.fra02v.mail.ibm.com
 [10.20.54.106])
 by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 52QJXRUg33358514
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 26 Mar 2025 19:33:27 GMT
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A889020040;
 Wed, 26 Mar 2025 19:33:27 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 4C9632004B;
 Wed, 26 Mar 2025 19:33:25 +0000 (GMT)
Received: from sudhakarkuppusamy-laptop.ibmuc.com (unknown [9.43.40.42])
 by smtpav07.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 26 Mar 2025 19:33:25 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 mlewando@redhat.com, stefanb@linux.ibm.com, avnish@linux.ibm.com,
 nayna@linux.ibm.com, ltcgcw@linux.vnet.ibm.com, ssrish@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Subject: [PATCH v2 04/21] dl: provide a fake grub_dl_set_persistent for the
 emu target
Date: Thu, 27 Mar 2025 01:02:25 +0530
Message-ID: <20250326193242.703506-5-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20250326193242.703506-1-sudhakar@linux.ibm.com>
References: <20250326193242.703506-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: hUZlN3UQi9aBMg1bHb4pWMb3pcWNrWwE
X-Proofpoint-GUID: hUZlN3UQi9aBMg1bHb4pWMb3pcWNrWwE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1095,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-03-26_09,2025-03-26_02,2024-11-22_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 mlxscore=0 malwarescore=0
 suspectscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 phishscore=0
 mlxlogscore=801 priorityscore=1501 adultscore=0 bulkscore=0
 impostorscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2502280000 definitions=main-2503260116
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=0.001, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+CgpUcnlpbmcgdG8gc3RhcnQgZ3J1
Yi1lbXUgd2l0aCBhIG1vZHVsZSB0aGF0IGNhbGxzIGdydWJfZGxfc2V0X3BlcnNpc3RlbnQKd2ls
bCBjcmFzaCBiZWNhdXNlIGdydWItZW11IGZha2VzIG1vZHVsZXMgYW5kIHBhc3NlcyBOVUxMIHRv
IHRoZSBtb2R1bGUKaW5pdCBmdW5jdGlvbi4KClByb3ZpZGUgYW4gZW1wdHkgZnVuY3Rpb24gZm9y
IHRoZSBlbXUgY2FzZS4KCkZpeGVzOiBlZTc4MDhlMjE5N2MgKGRsOiBBZGQgc3VwcG9ydCBmb3Ig
cGVyc2lzdGVudCBtb2R1bGVzKQpTaWduZWQtb2ZmLWJ5OiBEYW5pZWwgQXh0ZW5zIDxkamFAYXh0
ZW5zLm5ldD4KU2lnbmVkLW9mZi1ieTogU3VkaGFrYXIgS3VwcHVzYW15IDxzdWRoYWthckBsaW51
eC5pYm0uY29tPgpSZXZpZXdlZC1ieTogU3RlZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0u
Y29tPgpSZXZpZXdlZC1ieTogQXZuaXNoIENob3VoYW4gPGF2bmlzaEBsaW51eC5pYm0uY29tPgot
LS0KIGluY2x1ZGUvZ3J1Yi9kbC5oIHwgMTEgKysrKysrKysrKysKIDEgZmlsZSBjaGFuZ2VkLCAx
MSBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL2RsLmggYi9pbmNsdWRl
L2dydWIvZGwuaAppbmRleCA4NDUwOWM1YzEuLjQzZTQxMWZlZiAxMDA2NDQKLS0tIGEvaW5jbHVk
ZS9ncnViL2RsLmgKKysrIGIvaW5jbHVkZS9ncnViL2RsLmgKQEAgLTI0MiwxMSArMjQyLDIyIEBA
IGdydWJfZGxfZ2V0IChjb25zdCBjaGFyICpuYW1lKQogICByZXR1cm4gMDsKIH0KIAorI2lmZGVm
IEdSVUJfTUFDSElORV9FTVUKKy8qCisgKiBVbmRlciBncnViLWVtdSwgbW9kdWxlcyBhcmUgZmFr
ZWQgYW5kIE5VTEwgaXMgcGFzc2VkIHRvIEdSVUJfTU9EX0lOSVQuCisgKiBTbyB3ZSBmYWtlIHRo
aXMgb3V0IHRvIGF2b2lkIGEgTlVMTCBkZXJlZi4KKyAqLworc3RhdGljIGlubGluZSB2b2lkCitn
cnViX2RsX3NldF9wZXJzaXN0ZW50IChncnViX2RsX3QgbW9kIF9fYXR0cmlidXRlX18oKHVudXNl
ZCkpKQoreworfQorI2Vsc2UKIHN0YXRpYyBpbmxpbmUgdm9pZAogZ3J1Yl9kbF9zZXRfcGVyc2lz
dGVudCAoZ3J1Yl9kbF90IG1vZCkKIHsKICAgbW9kLT5wZXJzaXN0ZW50ID0gMTsKIH0KKyNlbmRp
ZgogCiBzdGF0aWMgaW5saW5lIGludAogZ3J1Yl9kbF9pc19wZXJzaXN0ZW50IChncnViX2RsX3Qg
bW9kKQotLSAKMi40My41CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
