Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4775ACCD1AB
	for <grub-devel@archiver.kernel.org>; Wed, 22 Oct 2025 01:42:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vBNro-0000xq-5K; Tue, 21 Oct 2025 21:42:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1vBJm8-0006Nf-7o
 for grub-devel@gnu.org; Tue, 21 Oct 2025 17:20:12 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1vBJm5-0004r0-Uv
 for grub-devel@gnu.org; Tue, 21 Oct 2025 17:20:11 -0400
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 59LHX22v031143
 for <grub-devel@gnu.org>; Tue, 21 Oct 2025 21:20:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=corp-2025-04-25; bh=3P2FxiC0emh+I/uTZZvsGSlJuZL+5
 mV7iIMyBMEtJTg=; b=DBVlDYcdlZxVH571SJrlBSXZsAAPty6zr+Bc6h67xHJk4
 YdhSpMLIK+tFfwFpP/QMPMgThg6/6XBK02i8rf1M98TkEU3QoKII/cwlieX1M82C
 sP03QLwk1pKw/5cVEZ6s4KukbsEdFEI/zHCBsbJzt4rVlJFAeCRxUcrre/G88+dN
 hSFjo+PY2+9A1TKBe5fokUTSB3zokwM9I1y3a7685ls3DXExUYZZkTl8cJS3Bf2V
 ADg9+WKJd19QRbCnSnoaAxWQkYoVC3uDWPS9MnsAcGQ4E44LqiMgJe3y+evwI+lB
 xuIYGyIqAhdK3TkaaXeqGa7L9TYoAjShM7UViX+4w==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 49v2ypxn9e-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 21 Oct 2025 21:20:06 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 59LKMMRT013669
 for <grub-devel@gnu.org>; Tue, 21 Oct 2025 21:20:05 GMT
Received: from pps.reinject (localhost [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 49v1bcbdkd-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 21 Oct 2025 21:20:05 +0000
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 59LLGAkd036600
 for <grub-devel@gnu.org>; Tue, 21 Oct 2025 21:20:04 GMT
Received: from localhost
 (lidochen-ol8-1.allregionaliads.osdevelopmeniad.oraclevcn.com
 [100.100.250.72])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTP id
 49v1bcbdjx-1; Tue, 21 Oct 2025 21:20:04 +0000
To: grub-devel@gnu.org, daniel.kiper@oracle.com, ross.philipson@oracle.com,
 alec.r.brown@oracle.com
Subject: [PATCH 0/2] Fixed UAF and double free in network 
Date: Tue, 21 Oct 2025 21:20:02 +0000
Message-Id: <20251021212004.307168-1-lidong.chen@oracle.com>
X-Mailer: git-send-email 2.39.3
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-21_03,2025-10-13_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=455
 malwarescore=0
 suspectscore=0 spamscore=0 adultscore=0 bulkscore=0 phishscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2510020000 definitions=main-2510210173
X-Proofpoint-GUID: gnWkn5bGdiq8-4q7_OkW_7CokIKaRVyb
X-Proofpoint-ORIG-GUID: gnWkn5bGdiq8-4q7_OkW_7CokIKaRVyb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMDE4MDAyMyBTYWx0ZWRfXweJAAaTosnnz
 XYmMhVw+9oc2RqdW+jdHfdg7RRemvTNG3zsRdm1odtOVucb2fK/NA1o8YBfMDkzLpKb2oF25OKE
 suVUj7QsKWunrMFl3U4IHSyaYS9uiONNYz7cueNE9Yy/AbKhJMSE/NH8CidlyNPe1Dyvj1XInwH
 zi0p5JMZPOt4UOKor80+QF+aFBZm2SFjlrCEsVKwJCKmrSED5wy/5yNRyGwH7YdwvziHGFQF6gA
 Yrjuk2hrJ3jXPc4nwcvpMoxDkUxTrzeguleOq73yscu2pncl1M0PDNteZe3MKWJNnAL8+h14zMX
 /DNTgj4FCgIjeiWRnabOnNftFgWfCzgwGcmdVLW+cAaQSmg/GW9kkWcfjcljN4qq1oEoljvh5sI
 j/XhNM0WfRuw/vMA78TUPhHVv2WCEg==
X-Authority-Analysis: v=2.4 cv=Nu7cssdJ c=1 sm=1 tr=0 ts=68f7f906 b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117
 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=x6icFKpwvdMA:10 a=VkNPw1HP01LnGYTKEx00:22 a=sCrj3QT1gZDtpubVF7sA:9
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=lidong.chen@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 21 Oct 2025 21:42:18 -0400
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

Rml4ZWQgVUFGIGFuZCBkb3VibGUgZnJlZSBpc3N1ZXMgZm91bmQgYnkgZnV6emluZy4KCkxpZG9u
ZyBDaGVuICgyKToKICBuZXQvYm9vdHA6IFByZXZlbnQgYSBVQUYgaW4gbmV0d29yayBpbnRlcmZh
Y2UgdW5yZWdpc3Rlci4KICBuZXQvZG5zOiBQcmV2ZW50IFVBRiBhbmQgZG91YmxlIGZyZWUKCiBn
cnViLWNvcmUvbmV0L2Jvb3RwLmMgfCA3ICsrKysrLS0KIGdydWItY29yZS9uZXQvZG5zLmMgICB8
IDUgKysrKy0KIDIgZmlsZXMgY2hhbmdlZCwgOSBpbnNlcnRpb25zKCspLCAzIGRlbGV0aW9ucygt
KQoKLS0gCjIuNDMuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
