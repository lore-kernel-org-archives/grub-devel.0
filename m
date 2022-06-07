Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nycbD-0007nV-Gt
	for mharc-grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37436)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycb4-0007fp-Ay
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:26 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:4178)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycay-0005RF-84
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:26 -0400
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 257F99l0006877
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2021-07-09;
 bh=LSRW1h2L7yKZN5+p7aTGAvY5y62SP1Mxq0IExTMsk6M=;
 b=ZaYIvNl3ZmqxVvuLH6aDrj8+BaJ+/nDGXCYACtwfPwfDPExDSm7/Xov7oEt4ZpuZt08L
 tLRMi+rgaaIDW4LSKqLtwivoGWjgHrqJx8/0TNdvbHdy2u6jAOGztRBaL8bmANLHO4GW
 dTJZW+36o9Is9aBknxn712NFtH/hqrTCWtKJ99r1KmoV5dlAPsvEi39yde2rgvuVTooM
 IOPlXzfD6Ug48PrxUU5BzFK2rnt0cWUZHYxUO2bKKuryRzFX0NQxWCTvbFdUywyTts8p
 ogeMoNMI3sJqCuHlIHfDxCx7fihMUG6bpsSEN1qqF9mcW9kMF8ujYQ0wc/R3rNk1llvE ug== 
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3ghexebrtu-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:18 +0000
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 257H0Ri9012583
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:17 GMT
Received: from nam12-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam12lp2042.outbound.protection.outlook.com [104.47.66.42])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com with ESMTP id
 3gfwu2py57-2
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:17 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=VBcb4HaXDFnNt+nGlzNsVanuusn0SyQMJv7cH9D0X06x45qFZpgLb2SkXNkC+y6wN/GXmJfBMbFvbQ7POybuffUWXEpCl0uxwEuAFXScZf/ZgdQfwWv7wBvwiC0pUSbYufZeI77gqhslmFLWpY6G6M0+fK7A9b0LYXJ8boUNSPlsmuEnE/09DMT2w2+dPnQLp8CrOu0hMiKtWvci9AJDu5yXmaTyLba2Ah+TuZ4ZFsiAG7Q5apiZQ3bIbWaJqKx6zYXg0Lvj/nMlOKrqemIvayr1fKreqT5IdZhbvu2w54E/j4S9BHFL929oSosVznQ7UWHxjIXqCDZVRiAhazkWtg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LSRW1h2L7yKZN5+p7aTGAvY5y62SP1Mxq0IExTMsk6M=;
 b=JoVX+0uhVfyENwBzA3j6gfL4+HoHZl4h/+/MlzgdKb52BZGyaxTLiAQSKFhLg4TE5JHx5f3MGcOnW6dxgbRsCColXbb2ct7F4ZF2dYrmaRqJefTeCB2AyrtoKVsg9dVXDp3OnM6qlJgLHCMhd9VOlJ1nXsndZHilAaHNei0xWvg4H98GLbyqG96kndsLG/N4HHgwgmj7/EMgICsqCGwg5ok/nTU2tM4l6oTnrSjRExzHich2PHoWI+CczOidoYDLEr3LPAsH7dveYc/whHeNpimTgcz0QS9ScylCHrzntLsm+3KXAcQfm11h6dZaqF8MaNlrXatTIoF/A4B2+CUIkw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LSRW1h2L7yKZN5+p7aTGAvY5y62SP1Mxq0IExTMsk6M=;
 b=zA8n/hDrc2bOMOnRkXssgo9wl3bvnjdAFV+zDkn0AQYtmpdlbH2hNySyyQ8Hu+QXRpTOkRDMMHd6kqRBxEo5ei+vJB0XG9jt/WRfftSDOjU2cRTeGUbJqUn+pCvzuEs6I/5z3KqUBv9RZBcfJ+V0Uc06f5A1q5e/5ep/Qqv0rdA=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by SJ0PR10MB5787.namprd10.prod.outlook.com (2603:10b6:a03:3dd::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5314.12; Tue, 7 Jun
 2022 17:02:16 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a%8]) with mapi id 15.20.5314.019; Tue, 7 Jun 2022
 17:02:15 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 16/30] net/ip: Do IP fragment maths safely
Date: Tue,  7 Jun 2022 19:01:25 +0200
Message-Id: <20220607170139.19968-16-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
References: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
Content-Type: text/plain
X-ClientProxiedBy: AS8P250CA0004.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:20b:330::9) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: ff5a0944-8b8e-4ba9-67bb-08da48a77942
X-MS-TrafficTypeDiagnostic: SJ0PR10MB5787:EE_
X-Microsoft-Antispam-PRVS: <SJ0PR10MB578726B32DF574CE0E92DEEDE3A59@SJ0PR10MB5787.namprd10.prod.outlook.com>
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: u70zmVP/H8uzNQAbtRdc3cEbQWWRF8sEeGl2fWKZNCwhf3MWGne2vfFBMKZkCOXKwdBxlYkmmzUjIbR5hIzxwqQFIdb7k7Vr1PlH7BuzsN+2FWJrwZdrosrdvhcONyxutRrV6gP5HQHlETDEsHlil8a0+r9dYdIO7BjJtj2FkotV0VbEk9Auzd7UMKJPACTm02iKuIGNTahgUYtMNmA/DyQmGGKHBTFGQIskAOhsVIcjtRJPcT4lRP6boRJLslULMVCmeudyK9ScN0FA1SJ0KW2bsIRfOTlGosTWjXvGDqzysOkxo4sCa4Qrw63sIUWtqypJoABv5yMryjUC6EcmooHK+YJFT9gHY+sr5J++3ZOPCfRRaYFcoYTQWVZL9Cdh84vRNhZzjALH3eQMDaURaWRmIQXWDLSpo0lFS+yU/LQzPQLQj4EQJIxichPLjfJPOzw8hxIjDmX+kVryiNQ0jlCAltzeR09C6pm+DnfPZqBS7JgMnWZFdqWRSEMhuOUmMbhOa5yFQeYqfmXhGME2hsL17we9UAubS8AoK8ZlLcaGjeehkh3nigsDs6fqBYe9EiV1cnbGYlQhKFQ1LZ03VqUS6AAtlb8PPXIlXgQcPJ9pt+LRD/dLc+cZNiWkOI8w7DH00tfDCVovAtlnQhvZOy9It5uXCchJzV+6M+g4COaKV0rufLouhCiQlYhtN2qCwgo0HMAMHMnXkp6DL5NxkQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(186003)(8936002)(8676002)(2906002)(36756003)(5660300002)(44832011)(38100700002)(38350700002)(66946007)(66476007)(66556008)(83380400001)(316002)(6666004)(86362001)(508600001)(6486002)(52116002)(6916009)(6506007)(6512007)(26005)(1076003)(2616005);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?qG01uNAAsPZ8APPrMaLxc07uI9T09ZVALw+cJ8vr8gNiusVpB4WzCp3ImTRG?=
 =?us-ascii?Q?FjFLtDNFnZr6sPnvjca1ai83Fhx+7RpotSsRGRc4Y8niY+5905EjQ6+3apCw?=
 =?us-ascii?Q?zExmykgusl2akBNFZGXUaO8WyWCiTT9zHo71QRe6+7J0g87FT6k30fUmF/pR?=
 =?us-ascii?Q?YHhodUMGuRoec2Ki8SqVPkhCsrWi4eVk1m+/XtyHW3RSl5GkXwRHL1AJArmQ?=
 =?us-ascii?Q?HiKRXrkM/7LLvEcXLyc80JKRyWpwBcza+SihJyx9KB9rnJgXfjcl8l8iQKH8?=
 =?us-ascii?Q?g4RKn0VRL/OXGv1BUzMNHN+bmsU7p4uGMOY93DwpccG9LH/XnxdCqBGUuLap?=
 =?us-ascii?Q?JjX3zqS0CSs92WewKCAQstTlV5ocjy4YWHVMB+HQyp8t4sUNSrxyd2U3RXAz?=
 =?us-ascii?Q?fSeVj2fry4c4jyw0oVdQpP31DdTW5YbwN7/nvByPUmT4PaZNTdkUB8HvcU2C?=
 =?us-ascii?Q?ykmrpOEYyuyFyYYvgmUMSz3/GcstQNuOTRIeX2nxGPmGzBvN+t15qoFaKNgr?=
 =?us-ascii?Q?x01iwRsj/X1gBl6W1U4O2hcc+IM7XSYCmyl5d8b9gOPGIsdiRLWqyxWsMlvz?=
 =?us-ascii?Q?EhAd5F1Hw0Ei55q4P5sw7DZvbZefBbyO2n/B3iV1cgo554uPdKsCP26TAaXK?=
 =?us-ascii?Q?As9oa6rd+UKDmaqEFeAFBDWqAXrVUlDws6ULAR1i6AjpUjMw/so9wNYMm2IA?=
 =?us-ascii?Q?6CMbZrGD6KyAp7BRp/IoUZs7bY8XkEB84WuvZIuW+lw4l/fxBa1375SkQspw?=
 =?us-ascii?Q?avJkD820jUPphEnc0jOUyxSMW0R3EAg7WD4lphSiiJfZn+ZW7bPyhAO9zfWr?=
 =?us-ascii?Q?6TuaBxjb0dCznHCkHEzNUgnTgxMZX7SH+iPnBFznr7Lx4JfLs49qjlt9N1T/?=
 =?us-ascii?Q?ZGehHDYbixmSjnifrRYYX2xfQwglqzuMMeEjIYLRa3lIsgszDqwF5S5lTKEQ?=
 =?us-ascii?Q?sEGahAeiBKkaY3Cgp+/CZ5a92ucXXiYmYyXzy8Av3C9qpbQAbjjidjiXKqrQ?=
 =?us-ascii?Q?JdwhfdD7HZfb1vjtbLaZ/l/pblxHywFyFJaKWtLaH2M29JPP5FzTSzOutrHE?=
 =?us-ascii?Q?YkrP2NPgYSQj7NDb0+VofPcugF4YgcgG3+fIoz3CtRWPi9gGNB+fZCXiYUq+?=
 =?us-ascii?Q?If+8052oon/yDAD+rttk62fSP3WWXeXi+1W2fuBsnHkIwqjT8259mAxFWP0x?=
 =?us-ascii?Q?tMzeFUJX7GRnD5/GIxIzI9vx3n5GPst6paFI6oWHY8MpsAdu8n6XfTpn9nBk?=
 =?us-ascii?Q?N7w6Qx8Q1F5d+r97fGI3kPMuOUAcDgef1ATSXYcnZkjUZ2so+srCXifMXqzD?=
 =?us-ascii?Q?1lRFGkjOut5vHBZDZvwP2tDXLS8wPaI5btpfl5dWiGw4nFmhDZXVC5dnJc42?=
 =?us-ascii?Q?bDBFgX1RZ4N/pXyyRBWuUiGwdc/nutdjRU6bO+g3/NWINPjU5Uz0xmEQ9zpd?=
 =?us-ascii?Q?MhNjK+pM05g5xIZuAaiKB6XCJImn4HzpdSvfpFNMGChGC8IJ41uTzC3vTJGK?=
 =?us-ascii?Q?zzNqB9R2WU3nkJmukD87Ic5Zu0Tj/st4lkTmbRwUnfrJzYaWP9LaFTgp5n4R?=
 =?us-ascii?Q?9V8woLRVv+WFfHvyCJRTD9RAZ2j4qaVDzMHFAfjnunKaAqLLHzoiqKP5W8y0?=
 =?us-ascii?Q?8gTgveaV7j2LCCID1UgFtj8qJScuYesHD132KvdadlUR7crksIjVZnc5rJO6?=
 =?us-ascii?Q?gESH7qpZkmtrPX0Lviu9mDtHs89ElxcGj2v8/5lTZ2XCbEe6/jEf0S3UuYJr?=
 =?us-ascii?Q?FRGgw6ZKFD08KnUl2K77sRuJAcqHOw0=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ff5a0944-8b8e-4ba9-67bb-08da48a77942
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Jun 2022 17:02:15.8901 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YFwInPw+kU/R0hPgfnMsLrKAnkVgjbAe1uF0GpJuRp2A3zFv3d0bBYlDsBafggcTZtbym5zQCqvpzTCOBH7g5g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR10MB5787
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.517, 18.0.874
 definitions=2022-06-07_07:2022-06-07,
 2022-06-07 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 bulkscore=0 spamscore=0
 phishscore=0 mlxscore=0 adultscore=0 suspectscore=0 mlxlogscore=999
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2204290000
 definitions=main-2206070070
X-Proofpoint-GUID: NC02yQ8NGfVp4Gs_R9UELJmcGBsFrY5X
X-Proofpoint-ORIG-GUID: NC02yQ8NGfVp4Gs_R9UELJmcGBsFrY5X
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 07 Jun 2022 17:02:26 -0000

From: Daniel Axtens <dja@axtens.net>

We can receive packets with invalid IP fragmentation information. This
can lead to rsm->total_len underflowing and becoming very large.

Then, in grub_netbuff_alloc(), we add to this very large number, which can
cause it to overflow and wrap back around to a small positive number.
The allocation then succeeds, but the resulting buffer is too small and
subsequent operations can write past the end of the buffer.

Catch the underflow here.

Fixes: CVE-2022-28733

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/net/ip.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/grub-core/net/ip.c b/grub-core/net/ip.c
index e3d62e97f..3c3d0be0e 100644
--- a/grub-core/net/ip.c
+++ b/grub-core/net/ip.c
@@ -25,6 +25,7 @@
 #include <grub/net/netbuff.h>
 #include <grub/mm.h>
 #include <grub/priority_queue.h>
+#include <grub/safemath.h>
 #include <grub/time.h>
 
 struct iphdr {
@@ -512,7 +513,14 @@ grub_net_recv_ip4_packets (struct grub_net_buff *nb,
     {
       rsm->total_len = (8 * (grub_be_to_cpu16 (iph->frags) & OFFSET_MASK)
 			+ (nb->tail - nb->data));
-      rsm->total_len -= ((iph->verhdrlen & 0xf) * sizeof (grub_uint32_t));
+
+      if (grub_sub (rsm->total_len, (iph->verhdrlen & 0xf) * sizeof (grub_uint32_t),
+		    &rsm->total_len))
+	{
+	  grub_dprintf ("net", "IP reassembly size underflow\n");
+	  return GRUB_ERR_NONE;
+	}
+
       rsm->asm_netbuff = grub_netbuff_alloc (rsm->total_len);
       if (!rsm->asm_netbuff)
 	{
-- 
2.11.0


