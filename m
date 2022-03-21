Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nWBXu-0004Tr-LB
	for mharc-grub-devel@gnu.org; Mon, 21 Mar 2022 02:29:38 -0400
Received: from eggs.gnu.org ([209.51.188.92]:47006)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1nWBXt-0004T7-Kp
 for grub-devel@gnu.org; Mon, 21 Mar 2022 02:29:37 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:27812)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1nWBXq-00020g-Mt
 for grub-devel@gnu.org; Mon, 21 Mar 2022 02:29:36 -0400
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.1.2/8.16.1.2) with SMTP id 22KL40N2012459
 for <grub-devel@gnu.org>; Mon, 21 Mar 2022 06:29:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id; s=corp-2021-07-09;
 bh=zd+huWEbB9s09mY8PoAyM9MdMagWZlvtHbbEwiZURUo=;
 b=KRfcIF5b3vZGsM3y0X+Q7bvN9uE04v2BI8POW3ApxkY/Kiq5edNp/mR7rYNEVLOZh9jL
 dWgD1NAZ8DOIGQCJgNzEXnqNTo6L55ltXaQHTRB/gtvQcC4kZD5FXDTzM/h4mXeUKRcI
 WfsnRhw8PbyfFOm1Ixczxz5snuEPxe+lYWI2HOEvWtYEH7AL8dRpvyynEvnXxcVFPYXr
 cwsP8PHyxy5/aXbKsPwIvy9/TH337EpKF4nYFI25XrnqVBQZLCbBRmLPoaFebXN7W4Nw
 7xfR/MxnywcEqHROYmWfEjWCKrPLvk28W7Wk8xDCaEItzWzuP6MBChQYYn1F9i1baOpx +A== 
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com with ESMTP id 3ew6ss26w2-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Mon, 21 Mar 2022 06:29:30 +0000
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 22L6GlaO005625
 for <grub-devel@gnu.org>; Mon, 21 Mar 2022 06:29:29 GMT
Received: from pps.reinject (localhost [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com with ESMTP id
 3ew5m0s5s9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Mon, 21 Mar 2022 06:29:29 +0000
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by pps.reinject (8.16.0.36/8.16.0.36) with SMTP id 22L6PXx8027504
 for <grub-devel@gnu.org>; Mon, 21 Mar 2022 06:29:29 GMT
Received: from localhost (dhcp-10-152-14-18.usdhcp.oraclecorp.com
 [10.152.14.18])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com with ESMTP id
 3ew5m0s5qv-1; Mon, 21 Mar 2022 06:29:29 +0000
From: Alec Brown <alec.r.brown@oracle.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, darren.kenny@oracle.com, alec.r.brown@oracle.com
Subject: [PATCH v2 0/7] Fix coverity uninitialized scalar variable bugs in
 grub-core
Date: Mon, 21 Mar 2022 02:28:55 -0400
Message-Id: <1647844142-20619-1-git-send-email-alec.r.brown@oracle.com>
X-Mailer: git-send-email 1.8.3.1
X-Proofpoint-ORIG-GUID: GIY6rxbYdxoUThvzmaBTctr4gGnuXjqT
X-Proofpoint-GUID: GIY6rxbYdxoUThvzmaBTctr4gGnuXjqT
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

v2: Set structs with multiple uninitialized members to {0} and set single
uninitialized members to 0.

Coverity identified multiple uninitialized scalar variable bugs in multiple
components of the grub-core. These patches address these issues.

The Coverity bugs being addressed are:
CID 375026
CID 375028
CID 375030
CID 375031
CID 375033
CID 375035
CID 375036

Alec Brown (7):
      grub-core/loader/i386/bsd.c: Fix uninitialized scalar variable
      grub-core/loader/i386/pc/linux.c: Fix uninitialized scalar variable
      grub-core/net/arp.c: Fix uninitialized scalar variable
      grub-core/loader/i386/xnu.c: Fix uninitialized scalar variable
      grub-core/net/net.c: Fix uninitialized scalar variable
      grub-core/loader/i386/xnu.c: Fix uninitialized scalar variable
      grub-core/net/bootp.c: Fix uninitialized scalar variable

 grub-core/loader/i386/bsd.c      | 2 +-
 grub-core/loader/i386/pc/linux.c | 2 +-
 grub-core/loader/i386/xnu.c      | 4 ++--
 grub-core/net/arp.c              | 2 ++
 grub-core/net/bootp.c            | 1 +
 grub-core/net/net.c              | 1 +
 6 files changed, 8 insertions(+), 4 deletions(-)


