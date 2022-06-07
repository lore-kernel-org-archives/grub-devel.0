Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nycbe-0008BS-Ah
	for mharc-grub-devel@gnu.org; Tue, 07 Jun 2022 13:03:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37626)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycbC-0007n0-2B
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:35 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:7572)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycb9-0005Rb-Cg
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:33 -0400
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 257F99l2006877
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2021-07-09;
 bh=OCgO5Em1sXYO+01xs7F0lAh5RX2DuOEbJDYRINwvWb8=;
 b=OKFT8zHfHa1xQM2R0I+33uHuW1/ies0+EBA382uP28I+oFFSrq5OFfiq+PgRs/ReYOGA
 AynLN5OmdwbsjIYzCjzE1i+R6Tn4oPvCKhpPRrr8nA1bWDmSUs9q9y/CW+P8IsFa14sR
 U/niQh89MXnSvo8kSjvCc5UhHDBLgliBenOiCbsgiFghgtTPzqNNPcfp0cYmgQvyd1sT
 9A7bBqj8mMVuKDmGBnGh1kpbQqzNvlodluGvC1z7HLGIX/e/yXp9fhLJovxDd6oCzGig
 PQ012O0SSC51+n4kza61mmAjgOY/uD7RP9zn6B5MUIYyvRsTqW1tIBdFjazmhNroWs8J fA== 
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3ghexebru3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:20 +0000
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 257H0Wjr035791
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:18 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2106.outbound.protection.outlook.com [104.47.55.106])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com with ESMTP id
 3gfwu2qyet-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:18 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=V9eEULwAafFHUh1sPP4tc2F4g6DLS/0Q3KjL/19nEWrouZ0vPy6v/x+A8QIw9w9KXyj67UODLHdm7+w17iiD96jrCnQP+tQUWCith3KDY6SrLnGBQo3K0xeNMjdgu5zKHO4/3hSgjRuPL4Gv2QyVMI49AG2K+sAGADH+g/F1wglydlKORhzETPd9Je/noFC6Cc9Qpg+u2QAOXY5uwtdB0j+JrWK36fRUNgbdOdGA1fEcLx5VjSba5sGSoIsGOC5dE94cMGSTZDo9B3wnNgDrvoJtoENAj6csbRydwU9cvMEjCR3RdURuuN7eUnXLoLTiVyEWcRcf3hFZKY4sI1v7dg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OCgO5Em1sXYO+01xs7F0lAh5RX2DuOEbJDYRINwvWb8=;
 b=Fkc+3lTJqiynp4MBAd1TFTYwZ6NT8O/CtRr8uyRIwiAFdYRl0CHWwEfc9g4N2BPkXtcL74m/xb9p3bdB0qoMHK2pDTnSWJ3VuCULgCARhMNTdpTIKdlNrTjqyySRaimdg2kSlo+fD0NoJO3/7EbNLZCbuHxRyPSn77a6QlXA6NOyzv/WLmLCHyGt1nx2WEOARr0puDKhYQy1HeX2xlm9xFOnP/nNjU0XhaQN4se0FvU0ESwEhBUC10qKgUtMM7KXgwmP3lnlPtKLu9koJoik+85rsxCw3ukEz7c/PAIBLZzFp+gv4WqqKk22llMd5rSaCWQY3j1a8n/Qdbj5Nv4HCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OCgO5Em1sXYO+01xs7F0lAh5RX2DuOEbJDYRINwvWb8=;
 b=qTHadGI2mPQfwyjQnnuYViDWCDzu2lttaKyi8ThLDHG3Uy2fzPe0tJ4moayr5yqOAfE+4cHnyuPxz5GahhwzlJ8yOPbqd4Pjd2azyEIgATaU4H0c9crhnvwyfu2DoYFam2DqYBFci9Zvb4dnnHP5frMx176zYsaaGiPohGS6w1c=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by BN6PR1001MB2180.namprd10.prod.outlook.com (2603:10b6:405:32::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5314.17; Tue, 7 Jun
 2022 17:02:16 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a%8]) with mapi id 15.20.5314.019; Tue, 7 Jun 2022
 17:02:16 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 17/30] net/netbuff: Block overly large netbuff allocs
Date: Tue,  7 Jun 2022 19:01:26 +0200
Message-Id: <20220607170139.19968-17-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
References: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
Content-Type: text/plain
X-ClientProxiedBy: AS8P250CA0004.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:20b:330::9) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 99a6e293-7ab9-477e-9978-08da48a779be
X-MS-TrafficTypeDiagnostic: BN6PR1001MB2180:EE_
X-Microsoft-Antispam-PRVS: <BN6PR1001MB21805FB05D31747BD589B53CE3A59@BN6PR1001MB2180.namprd10.prod.outlook.com>
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: wkr+OVM3gbFLwvQMqEEUmOd9NHc0zGVrbmHwgUpS5bYmZPJ7yXlzTnsAJnti3yRoAbNsNLb+1YKKNiBVa3xr0N3e9jyXSa31e71lMFPHsK6m2z+KWl9gXt+rItt/PZE7aUTTxfg4NE9ZGVKT/quGn3KBVMMAJ1csFR8MuX0HJQwyMqD3pBkqtr/7h+dJJb3qgQ/KIciO/q+SBIyXt2jjl1ADbNT5/BhZ+BlhhQ4x6NDo+VsNW73dm9PXPXyulwCsuyHMa8W9IGYbgO/dMxxn8jbXje2mD4ulvDtk2FIeFegmi//RzZcvU+1vTTToR5J/G+bh8HyxhMTHYJ5noq0fUnqKus4cVRRFgP7r8eO77uQxIvEXIbcvrl8f3b/CwzIIukf63AtMXuPZG1jQPL5qNh5lgs8QYrcYGI6FJJgCoaIucq+/qMUf+f24W5ga6BTh3etCTEplydfsnG+wMJiTPu+lu9BnYyRRc+j5NeCxQnQgP7XIVnxQE3X+vJpnnjY+O5OfABqxBUbebY5FGnrBhK+l9mexwai2PW2ouvGD15lPPd0qJr9n09MuQtTk0/Hq/FYXHWff/+ZsPl2lwANDI4zemDLTh0luNDeuD2wK3fozCH9I9V4Mji7iBSITLDksTmh7qNAfbTF28Y6BIG38DD9E1KDOMiCzxC9wX4NZjIm6KZoyUdFSruLUHLwPHkW3HY3pkdswxLI/ooMbCQwC2g==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(186003)(2616005)(26005)(8936002)(52116002)(1076003)(38100700002)(66476007)(66946007)(66556008)(6512007)(6666004)(6506007)(2906002)(44832011)(8676002)(36756003)(316002)(6916009)(6486002)(508600001)(5660300002)(38350700002)(86362001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?gRDsmUYHUH8ZnWyKtVcIU4+Yn3DkBUAyKs53QeLLVVpcDg7pxWCgcdMbtIvu?=
 =?us-ascii?Q?uEPoqw9Fa4vYENNjHLim1HSfkDmW2Dlie8hX7B84jzfmQS1LPHBG8CJ3vcsl?=
 =?us-ascii?Q?bvFqG9EiubQfkEjk4jDO9J4eEJgHWiXf5EGeCvDCnymDZb/4l9ipoWaCCE0p?=
 =?us-ascii?Q?cYPrjIfL2eISQgTBgByuHq8znVv8tR6zLmtxxsItBG3W/YqEET2XVFgp6Wzt?=
 =?us-ascii?Q?CyRH76PWEpN+rUHN5KKfYf1pz+jaiYM/4o0y6H5EIBMBa0GSpeJBP7EyQnEU?=
 =?us-ascii?Q?prw9sHtnMdwxFFNOLLMyakVyVQnwHi5414nNjmhN/9+ToJ0ZdwMNhIgu/DBq?=
 =?us-ascii?Q?K06sn/qJnaN3HSgxpICrZ5xLoF+8nmMY0+SZ3jmij16nsZbukETNLBebrrx0?=
 =?us-ascii?Q?gvBY5/7A66oupkWm6fpz90rjTcMKkW5emwBeyR5r0gZJEHvqbBwI6thiNU2+?=
 =?us-ascii?Q?zkutqHXrnyaGQUHVkPGu6G+xxCHUxaKdkoDIxkJUdQlcfRg0XQOp+7Q92WvM?=
 =?us-ascii?Q?6t6wDwmxWiSPxg7k9TfIYLDo5LqlazrqqxwvxlhryU31M63/CDOJ8IpAiXX7?=
 =?us-ascii?Q?JWT23/aFdkRysTC0spApPPEFexj3AtU+rQYRtlAUInObVyxiSsK6RLwDyGwj?=
 =?us-ascii?Q?xjjqxW/y4Nnayt4Afpk3CaPO0lBiuy7F7AR9PPhKO0VndZERNTICHZ3YFw/p?=
 =?us-ascii?Q?vVD1Ac0LhjtgOWXXA6kH9IW9H4zupWU3yYj6EZ8YxNMZMV76tNYS23hCPsaD?=
 =?us-ascii?Q?O1qFpLkHAZgzeLP73ODNl+Y2ZHHwiRm1xRWdTvmE6aGMRyxBD8H6K5vYbaac?=
 =?us-ascii?Q?YaX9tzPPPc+U40Q9BDHqxVUdVMbj0T8mN0XM62NNhtvUoe82JJAzL2AuaRvX?=
 =?us-ascii?Q?FMIBj2a91WKFVdKtMdeahytbUwuAJ4GSv+ddScu8u9WnB0eaYAVXFaJctRoI?=
 =?us-ascii?Q?MoicfZoPSp+eISRg5YRlkK7xDrnE73ajWBUY9PATFi2Hgc+UK5msEGTjaEFW?=
 =?us-ascii?Q?X02mmwH7ZfmfU7Xzl28Dz/sKPNQSkzAOhKSUE+Ho/BRH7VrxKyX+5H/7XepU?=
 =?us-ascii?Q?6XZEG+Idf5qGZxVlxG8MMvZaPjvEty9O9VAGC1ua/Qs85gBTZdmSG2y1qlaB?=
 =?us-ascii?Q?NztIGdDqebJfEgEZJkDtueeSU4Atjpff05RbUUHGRffs1dcWUIpVGf6Rw+kS?=
 =?us-ascii?Q?Fk08Qq0tmT7q+eUYhE9eL9u35gENKGpkA/6FREAmRhWdtjvKnA8r1FtqPKDv?=
 =?us-ascii?Q?71gD3UNjbg1EgeofAcQva18kS5z6JdxBOoqR9MSrYidDkZe8Lw0rtkx2dM9z?=
 =?us-ascii?Q?pSszJQNbZCyFRqrTnlGyG2R3eYDNjOsg6rCl8TiQwBwPX2HrzoxxP2EUbo3Z?=
 =?us-ascii?Q?5PTHx8hw0uQE+kDRak/RgaxWnqWgSEGDDLagNXoa+lcWWBdfU54XIhJGIDF8?=
 =?us-ascii?Q?/zj9rBBbN/Rcgb9u7PZZgi5Rco8ua1SfUzgdxUr0SHnZCDK4ZbH6YL7QFbx+?=
 =?us-ascii?Q?ZO8feE3BnpaoDvAtrSFdxZJLDYEAKi4WkWYYfcOp2DxuC6LqmdZsgLD34WJP?=
 =?us-ascii?Q?+e0A5GO3OBfmx+EZYl5PRguuzTdHaFtUhpEbS5VbbuJVSnA4uUvBC9J69bOO?=
 =?us-ascii?Q?mI6Z6Oa1c/649wGf1YkUmQ2S58QjgZSeKnrs6dtGrkRoVardtHvObrVQYwYm?=
 =?us-ascii?Q?CWCmzm09Rc/i/rodyAb0dMoPsw7ZUe/iBIgmhrm7BiLqL0CERClmM12Zibnc?=
 =?us-ascii?Q?SinNh/cxJPMEwfc+cesb8SxvYepjpLY=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 99a6e293-7ab9-477e-9978-08da48a779be
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Jun 2022 17:02:16.7181 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JJuOgLaQgG9Uhf5ATo9PhBwdY39X++cwnJGiRzu/GKtmflxcrwfoWbFO3NdZkVgMFvXQY811SUzhLHbC9nJLlA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR1001MB2180
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.517, 18.0.874
 definitions=2022-06-07_07:2022-06-07,
 2022-06-07 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 spamscore=0
 adultscore=0 suspectscore=0 malwarescore=0 phishscore=0 bulkscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2204290000 definitions=main-2206070070
X-Proofpoint-GUID: LGtBIEw5qqqr07NjL70nQ0IT6xwZMrad
X-Proofpoint-ORIG-GUID: LGtBIEw5qqqr07NjL70nQ0IT6xwZMrad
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
X-List-Received-Date: Tue, 07 Jun 2022 17:02:35 -0000

From: Daniel Axtens <dja@axtens.net>

A netbuff shouldn't be too huge. It's bounded by MTU and TCP segment
reassembly. If we are asked to create one that is unreasonably big, refuse.

This is a hardening measure: if we hit this code, there's a bug somewhere
else that we should catch and fix.

This commit:
  - stops the bug propagating any further.
  - provides a spot to instrument in e.g. fuzzing to try to catch these bugs.

I have put instrumentation (e.g. __builtin_trap() to force a crash) here and
have not been able to find any more crashes.

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/net/netbuff.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/grub-core/net/netbuff.c b/grub-core/net/netbuff.c
index 72e529635..8da327bfd 100644
--- a/grub-core/net/netbuff.c
+++ b/grub-core/net/netbuff.c
@@ -79,10 +79,23 @@ grub_netbuff_alloc (grub_size_t len)
 
   COMPILE_TIME_ASSERT (NETBUFF_ALIGN % sizeof (grub_properly_aligned_t) == 0);
 
+  /*
+   * The largest size of a TCP packet is 64 KiB, and everything else
+   * should be a lot smaller - most MTUs are 1500 or less. Cap data
+   * size at 64 KiB + a buffer.
+   */
+  if (len > 0xffffUL + 0x1000UL)
+    {
+      grub_error (GRUB_ERR_BUG,
+                  "attempted to allocate a packet that is too big");
+      return NULL;
+    }
+
   if (len < NETBUFFMINLEN)
     len = NETBUFFMINLEN;
 
   len = ALIGN_UP (len, NETBUFF_ALIGN);
+
 #ifdef GRUB_MACHINE_EMU
   data = grub_malloc (len + sizeof (*nb));
 #else
-- 
2.11.0


