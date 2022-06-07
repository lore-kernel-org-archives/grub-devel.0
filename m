Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nycbe-0008CC-Hm
	for mharc-grub-devel@gnu.org; Tue, 07 Jun 2022 13:03:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37622)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycbC-0007mr-OM
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:35 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:9156)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycb8-0005TD-Tv
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:33 -0400
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 257F9duY010428
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2021-07-09;
 bh=NXukThjWi5zb6jBQ0M6CB+2dqCwvmm7npA3wAlYHTHo=;
 b=jSVtRfl8ZFX9ifvzS93Ce1x81kMuy3SgZWSxVsGNx16q8ZQpU9spyZqN0U5Ziw4PAQzK
 iGWj77zOgq6YHdTGCh/WplQ8/x1Nytwoz/v35Q5gtNG2IWxv7XDM52QE+GmFrmwDuxth
 GNDAtVAZsC+JB8DvpxGFWjnZIO7V3v7+xERtTdzEZ0aEH7l0+Li7D23DqbeLFMuJrb4B
 dlf1m0+NTMNvue8MuuQp3zDk8etqoFlxPAP6/ZMXDeyrW0wLl0zsobXLH3Psmfu9YnHe
 F6ttdSLyhO3dvF2xGE7k0X5EYSIDqOVQnS8yXuVUgDDppPKVj+0V1eStGnu3b42Lxm+H Uw== 
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3gfyxsege6-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:29 +0000
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 257H1BQd026510
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:27 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2105.outbound.protection.outlook.com [104.47.55.105])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com with ESMTP id
 3gfwu9vvgf-2
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:27 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=S/3rCKi4tcDxXV1P/P05hJREtW616YJM+uD6QuUV2bv6QlhDLv/EOWIV1xgfuM90CUx/gGLNat5NHYwtf7DiOYVSsJaw9CbIBV6OxEyKxVubN9kdRERJDxbCRQ4ezwWD6DEs1f1vjwjjhGtzrE53/vOzfaJ8SP1iSgiAVKgeUG1zxD9IWSizd+6pGTzN24bWhK6AaDDYgqvaD0Fu7bcnzjaphIJbmuf0L45WZQ889fertMiE6ha/LGC5j/J9vmT4yaWC9RcDYZuFpUIFmSS1WrbosOIaYYCLM105YIbK8+n5iswnpvLjOUMUahFKSJJYj0GWP6QqCIt4YlB+MNOd4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NXukThjWi5zb6jBQ0M6CB+2dqCwvmm7npA3wAlYHTHo=;
 b=aFIncDypRcKwKHFUB+fM9cP+Cq9TLEpTPi+k63kG4Zv6hN3+1fM7M+FrAj7S8wdZAy18unDcSd3Az0Mlkc+XwQeJ/7Lg1fhdHh6KFZmxA+t6mPm/kq2xpZRw+CodxohMcj76DZsvalLMkYoBajmJb9EsMkr8LcEBsSczK3ytK7LFkIstVqU6BCwyrwA1vrxqcYQCiQUwD74RAKd5TJqoZhFsJ6lfTcoVs0KSlv5Y6B7c27JTOaU4ch/ZAWpHx5JfQ9CEXpZnD1PTlvEuNcuxjFC6r9LlJF2BJGjXkjNccBWQnGa3/NRtpyefx4/QxQ5jK/TJzLo/JyWHd9b2oNz0WA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NXukThjWi5zb6jBQ0M6CB+2dqCwvmm7npA3wAlYHTHo=;
 b=Sycv5kbSEx+VjYcCVS4Tn6rodg2H4Q2uQbgoPfc7L5wWB1d063fbgraz2v12QXsmBgsDyum8MQyhmBV+zobpeWWXzt/Jqb9VJ3i8lIRxOiHmg86JE4jPaorktvj+gvRHh/LXUi/YANk/PIdH2ogHeU+vQzAaFOHWbCKDBfEuOBQ=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by BN6PR1001MB2180.namprd10.prod.outlook.com (2603:10b6:405:32::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5314.17; Tue, 7 Jun
 2022 17:02:23 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a%8]) with mapi id 15.20.5314.019; Tue, 7 Jun 2022
 17:02:23 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 24/30] net/http: Error out on headers with LF without
 CR
Date: Tue,  7 Jun 2022 19:01:33 +0200
Message-Id: <20220607170139.19968-24-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
References: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
Content-Type: text/plain
X-ClientProxiedBy: AS8P250CA0004.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:20b:330::9) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 5158e3f5-d7a3-47d9-26aa-08da48a77d65
X-MS-TrafficTypeDiagnostic: BN6PR1001MB2180:EE_
X-Microsoft-Antispam-PRVS: <BN6PR1001MB218070DC1106AFF38689FE0FE3A59@BN6PR1001MB2180.namprd10.prod.outlook.com>
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: g3faQzk3CjsA3axN9UucpwMLgHcmsPZiqqJ5ITJLv7C2pxalrPb9rN3nZES5g52gRjofANqI4vzsHy+4Sj3w6hNs2guC3amyuv5OSMJzkcrAJAx5p0zD+shCIYSQ1eoSH87J0kUWZ5VJhPj2ag1cs9LqcBWPKZw4l8x8xN8U5fufV6YHYvQGuBzCzlcDurQu/Z4121tkITqAWD++R0GROWX/ffYecsNMEyItDnv/5na1bWMwqgOSMewloyW57i7SFUrZlpZY9qoVLMny6QL/1mh9oWWyNHQRzjesIAPyRqS4NpUkNuNVntc52gYAEy4rvnDV4dkCNl6tpd7o5v1cpYmhp9kkshF0wVJtneSYo1cmTq/LYyX+rGgfuTaIlUGNFSK0VDnP/gxntd9A153DfD6Y4eAQhUQ+yU65KNmY4BJOlozkzjCHNmedoELRdgyKiTe0TX8PNR3VCRkn1OiGSc8WaIDlT5xgJYzQgi0M9On46+S8//7g85iiEgbLaxuRLjFVfJE8LdEUMTjWC5NLV1N+3EVeTFiFCqRTHjH7a172AZQqwqZTb3K3hN/9Kj/F4U2t3VUrk/uyKyzZ983TMuGdJUVxIv5mBKh+DUTbjwFA9P1uNkqPWGVNXOPULqyGy3JizmprasArLH+2kV7plx15GNywZM7zblze448hHPtFLM2/fvGfGZ0Fg8cWweo6OTPqTMYsONsNwZGY+0KjKA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(186003)(2616005)(26005)(8936002)(52116002)(1076003)(38100700002)(66476007)(66946007)(66556008)(6512007)(6666004)(6506007)(2906002)(44832011)(8676002)(36756003)(316002)(6916009)(6486002)(508600001)(5660300002)(38350700002)(86362001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?RbP6tDAoZTZArCmrdQYvGKN32JhwTQKUTTo4foS6wOc13wCir/JNNLT6KjDD?=
 =?us-ascii?Q?k9xdWZjZsmtT32pPo/Em6Ezb8SV6yDr52gowK8ZMZjIg3EAkSMre3g/0pNnR?=
 =?us-ascii?Q?PolLMHKsKm5p6YtuFqLfmnFnMXdmofACyRGHXJsV+zZd574Z5vPrn6HEfyvN?=
 =?us-ascii?Q?WSApHnfakncNqagK0Kc3oNTBC9BqhX/ngJAzjo/yv2oVv0itBlJ4lU2I5bYP?=
 =?us-ascii?Q?KDLAb1ZdtsB2p//y/GoCb9w8jV8jRCPX75iwDj3FQjfkUz1143Iz+0qIDH8h?=
 =?us-ascii?Q?JYqc7otCF/luXtoF7WvIWw1KUPbMiNJcrTK+FtIt9oJEBgxk9w9/q0J8idi/?=
 =?us-ascii?Q?OU7dszzezAKHXWe6w3ctdTqfHyM6Gu6n/Zi/kzL26CSgqJ6jR5sApXYRsk6N?=
 =?us-ascii?Q?MtL2DvZeQN08HhoabDv3XCtsTuhe7tBelCIwxsU9zMDu2kS60P0TYuS/N6QW?=
 =?us-ascii?Q?b+A5rusOH7/PsMiUGoW1rcJBXp+Nz/HkenBn51d/c31gQNSQLvdQvrbF2Dox?=
 =?us-ascii?Q?q86IXB4lsSdPUL/ckD26pvTG31jV6PzJYDBUfP9L3/jkbM8TbC2e2Xx9eO3Z?=
 =?us-ascii?Q?R+P9s62sug3Po1jlDXFSM4GyZkIYW9fLzaRfLv9a1a8nb4b7w/qZrzc0PNLy?=
 =?us-ascii?Q?iGwAWcgcwbaeGlWYpVv80qzhywZE1F9cIpLNDsKifb99eFmb4+qnm4ETxKzW?=
 =?us-ascii?Q?hZOFcIqcbz/RCJUR0Tq0EvOEy2JMy5nMp2csHrEaH+h1kS17bqdMbwVtxUhj?=
 =?us-ascii?Q?oVab5GgjfHRAPzsdBfu6LowgJLkDdZDc6+PA3jucsQOXFgTdPlEkwkHqYf/U?=
 =?us-ascii?Q?KBazxxGYSQk+Dn09ccHuyPoegRZRJyn5yCGn9CM/cLR9bT9iVeZv9Z8LJYBm?=
 =?us-ascii?Q?X119SCwR2smdI1nv7ume8ziM5quf0WfFIpn1af2kvgOy7P+wG7MQ1oMq/rnd?=
 =?us-ascii?Q?ZKWuINBCHwwyoZV8yK8wekykwA/o0WwOsmAG816u4Z0htdl4P3wPuUGnOxWs?=
 =?us-ascii?Q?fMEZ53fr7C8Bu1K9ftjl1J4XEq3Z2L4ioOF5dCTJImiWUVwks4kuMnHGX/0N?=
 =?us-ascii?Q?hbnKSFm/KYS0062xyzBv8062JCuypQCmuNx1abg9ZUUQ4iFXyQW9b05kXGfU?=
 =?us-ascii?Q?6D27ANOR4mcXXZP/YaCXNwbkeXd2RrZDt3GNhAwAOMJ9ZI5QhQOkeFRPePa7?=
 =?us-ascii?Q?16RmfAaIeV5Y30K2E+2HlVM8HIAS1RAcJkBK5WCj4wHKBCx1Bl8bScZAe8S3?=
 =?us-ascii?Q?EmTGebEaHA70DUJnMnndnFn+wpAIX0mqRWn6gFnfRz48EOTYthqx64PDegMD?=
 =?us-ascii?Q?73Ur4MroWPwrr0UIa9v0kWqNRRuV2XItjBnNoNfQ8g/r87biasO+1nhJ3Ny9?=
 =?us-ascii?Q?zyfS8U0KdZ7PgjxMkjspz4LmnHMpl5x+3xlJCww2RyhctjHTJVIkbUZGLezI?=
 =?us-ascii?Q?k37qg7xVtyt9piDEhKZQcyqNjZNhWXnceH16VQ7idlgUo2mkI9yX/ZFEl9AZ?=
 =?us-ascii?Q?XyLXb4lRQLvjfG8gN96xy3lyIoJJUwHfv3d0NYj7S815JY+2arsPr527L6TW?=
 =?us-ascii?Q?Ny9YKDCRIBx+phMBwHActkFBKqdR4y2okUfnmCjX946CUmOg5kli3k+WxCul?=
 =?us-ascii?Q?Iuqi7kG3lyIhFSmEDK7nBwVADGWjPFDNqGHcEK+hgBQ+RvvaPqWP9wqCzVFP?=
 =?us-ascii?Q?RYVqkvrlg/ZbhcBHuMz1C6WZXms3Q7S6iyvf4D+P1pd1aSsNqRWcvNNKazxr?=
 =?us-ascii?Q?+JSyNRcirVKfNQ76PB5tUxM3MTgRYtY=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5158e3f5-d7a3-47d9-26aa-08da48a77d65
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Jun 2022 17:02:22.9521 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LOPCeEe+2PkKyljhdTZp1TUP3uAAfjf770mqZ9PoeiMwS5nb9/ZIcCF+fxl2s3z9WbvhOZKY+xUsG0raLXdg4g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR1001MB2180
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.517, 18.0.874
 definitions=2022-06-07_07:2022-06-07,
 2022-06-07 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 bulkscore=0
 malwarescore=0 mlxlogscore=999 adultscore=0 mlxscore=0 phishscore=0
 spamscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2204290000 definitions=main-2206070070
X-Proofpoint-ORIG-GUID: Hh9uMCZoZ0IeItiwoiAhE3Kw40OuVaFT
X-Proofpoint-GUID: Hh9uMCZoZ0IeItiwoiAhE3Kw40OuVaFT
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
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

In a similar vein to the previous patch, parse_line() would write
a NUL byte past the end of the buffer if there was an HTTP header
with a LF rather than a CRLF.

RFC-2616 says:

  Many HTTP/1.1 header field values consist of words separated by LWS
  or special characters. These special characters MUST be in a quoted
  string to be used within a parameter value (as defined in section 3.6).

We don't support quoted sections or continuation lines, etc.

If we see an LF that's not part of a CRLF, bail out.

Fixes: CVE-2022-28734

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/net/http.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/grub-core/net/http.c b/grub-core/net/http.c
index 33a0a28c4..9291a13e2 100644
--- a/grub-core/net/http.c
+++ b/grub-core/net/http.c
@@ -68,7 +68,15 @@ parse_line (grub_file_t file, http_data_t data, char *ptr, grub_size_t len)
   char *end = ptr + len;
   while (end > ptr && *(end - 1) == '\r')
     end--;
+
+  /* LF without CR. */
+  if (end == ptr + len)
+    {
+      data->errmsg = grub_strdup (_("invalid HTTP header - LF without CR"));
+      return GRUB_ERR_NONE;
+    }
   *end = 0;
+
   /* Trailing CRLF.  */
   if (data->in_chunk_len == 1)
     {
-- 
2.11.0


