Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nWBYJ-0004cE-La
	for mharc-grub-devel@gnu.org; Mon, 21 Mar 2022 02:30:05 -0400
Received: from eggs.gnu.org ([209.51.188.92]:47080)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1nWBXu-0004Tj-B5
 for grub-devel@gnu.org; Mon, 21 Mar 2022 02:29:38 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:29386)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1nWBXq-00029v-Ks
 for grub-devel@gnu.org; Mon, 21 Mar 2022 02:29:37 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.1.2/8.16.1.2) with SMTP id 22L6K5e1017476
 for <grub-devel@gnu.org>; Mon, 21 Mar 2022 06:29:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : in-reply-to : references; s=corp-2021-07-09;
 bh=wUe7CKURXwfF+KYSxnUObsmNe3vzacBBsaJoeUMMtHU=;
 b=CFmqRf6zPHLUSjoAVXLvHHPAX6OQMQAFu67FRsWritnWEnOYjvJ5zM0VKHMyvyVAbWkU
 3SpQUf+qJHc7y/rWX8Gu8T6tzQNSIPoqU0Cek7W2XnsU4yQRSlyI6Qco+iqylbWw52GQ
 JxuprgmhYeVTxIQc4uG7MuGxViGFdEGy6Hd+atrvOnFFjGuhX1LNmZNML4p++LzGHEnm
 bY0QpMz/FDAHGjWjZBm4kfbX8h6ZtGR6wpEhXX5AxGCRT0Qwm+81ucJDvRVTrA1zqTfC
 lZIktvfNrLJQ9EaCY8hK9T5BdT5FGsBpXq7nYlf+KsgrXmrVqXR/0hPvFeTplHZqLsI9 rQ== 
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com with ESMTP id 3ew5kcj870-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Mon, 21 Mar 2022 06:29:32 +0000
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 22L6GsNv005726
 for <grub-devel@gnu.org>; Mon, 21 Mar 2022 06:29:30 GMT
Received: from pps.reinject (localhost [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com with ESMTP id
 3ew5m0s5sq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Mon, 21 Mar 2022 06:29:30 +0000
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by pps.reinject (8.16.0.36/8.16.0.36) with SMTP id 22L6TUot035890
 for <grub-devel@gnu.org>; Mon, 21 Mar 2022 06:29:30 GMT
Received: from localhost (dhcp-10-152-14-18.usdhcp.oraclecorp.com
 [10.152.14.18])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com with ESMTP id
 3ew5m0s5se-1; Mon, 21 Mar 2022 06:29:30 +0000
From: Alec Brown <alec.r.brown@oracle.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, darren.kenny@oracle.com, alec.r.brown@oracle.com
Subject: [PATCH v2 2/7] grub-core/loader/i386/pc/linux.c: Fix uninitialized
 scalar variable
Date: Mon, 21 Mar 2022 02:28:57 -0400
Message-Id: <1647844142-20619-3-git-send-email-alec.r.brown@oracle.com>
X-Mailer: git-send-email 1.8.3.1
In-Reply-To: <1647844142-20619-1-git-send-email-alec.r.brown@oracle.com>
References: <1647844142-20619-1-git-send-email-alec.r.brown@oracle.com>
X-Proofpoint-GUID: AOJ0uIxkHWu-3GF8hcRPh1rWykCHtaPC
X-Proofpoint-ORIG-GUID: AOJ0uIxkHWu-3GF8hcRPh1rWykCHtaPC
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=alec.r.brown@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Mon, 21 Mar 2022 06:29:38 -0000

In the function grub_linux16_boot(), struct grub_relocator16_state state is
called but isn't being initialized. This results in the members grub_uint32_t
ebx, grub_uint32_t edx, grub_uint32_t esi, and grub_uint32_t ebp being filled
with junk data from the stack since none of them are being set to any values. We
can prevent this by setting state to {0}.

Fixes: CID 375028

Signed-off-by: Alec Brown <alec.r.brown@oracle.com>
---
 grub-core/loader/i386/pc/linux.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/grub-core/loader/i386/pc/linux.c b/grub-core/loader/i386/pc/linux.c
index 2a2995201..bf4dc0488 100644
--- a/grub-core/loader/i386/pc/linux.c
+++ b/grub-core/loader/i386/pc/linux.c
@@ -55,7 +55,7 @@ static grub_err_t
 grub_linux16_boot (void)
 {
   grub_uint16_t segment;
-  struct grub_relocator16_state state;
+  struct grub_relocator16_state state = {0};
 
   segment = grub_linux_real_target >> 4;
   state.gs = state.fs = state.es = state.ds = state.ss = segment;
-- 
2.27.0


