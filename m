Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lH9MX-00022m-Ag
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:32912)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9MT-0001rP-KR
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:09 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:55332)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lH9ML-0008Mc-TZ
 for grub-devel@gnu.org; Tue, 02 Mar 2021 13:03:09 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122Hxa2w180624
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:03:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2020-01-29;
 bh=B3DyU2fSm3VDyDGIaEuVppln5+Nm4UGWnc9AFHHszhQ=;
 b=AqZAsWXlYVefTQ7wdpDN6H8aXrjsRhGwX4F43Uf70Jbprpq5E4LffUv+5l1gjH43Pi1H
 09yTusCSdk3CjL5RpChvxGWJDY2Afm0sU7BF9n24sYHiJSZnS6S6avoqssJejAvqVyjf
 H0baJhptxeEIKm8RVI7GdmFrA0m47RzJ3ignuN84PW4VE/Vv07MEjxq87Q+9r6ZgifcZ
 lgSiXIT4xrfMjn9nVuCS1klkCwXr/m6/C62nvE6S9gS8ldG7obM1PTEFGY3TUYfoU+UM
 x8GAtKELgKgk260OiKqevxLzkiB1w51JVzSoP42D1cPEkkB0hYXN96ZxZZCidzJ7kk24 JQ== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by userp2130.oracle.com with ESMTP id 371hhc21kd-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:02:59 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 122I11br135065
 for <grub-devel@gnu.org>; Tue, 2 Mar 2021 18:02:59 GMT
Received: from nam12-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam12lp2048.outbound.protection.outlook.com [104.47.66.48])
 by aserp3030.oracle.com with ESMTP id 36yynpgn1q-2
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 18:02:59 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=SP/E+NM7VAsAVVB57hTbuPv16TXx8ES53p2fkZM7SJ2/AaoQEzsnV7tRfD2b37frb02UuXecQffIDs3sE5O7yiY6+tAt6yGLxxjfYkArlCM98G0FIrQCSU+RnkKxHi1Hmmml9h+6yu94zW5uoxIz45WHZb5k41yGqgC5xTzXHCDRQuVfn46vdHo0YFIOnQSu89+0taTxoB7syWCEH2CysueKU920kgqMsadnnPmjWqLIBmig+ZWHNVebsoxQeA2RqE3ZGEHF/nUCExxVxR6EO3t19GqKWBYYOKOG3Eqe+pyC58aQ/YUytPuLhtO/fZPD3Wv7kCBZ6zn3tuKT/SvGCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=B3DyU2fSm3VDyDGIaEuVppln5+Nm4UGWnc9AFHHszhQ=;
 b=ftLxzffKDmtsGGj6Xh7F3xcZsdivOgkEp2Tx5dkNOFjxfH5QWmwvfgPmufC8M4aTO5Rs/2szKJwGxe2hzZXK38KOZlmCZoSK+N5YPNcVBw7EmATDDsJDmvU7JabxxrxQXz45uRFF5xqEBhKPxAdjDB6GGMJih1zpDAcAzkNIg+Xe2VSuV99kN6oB608QIMZBgeIY7e8R8Ov+AhaGxGP9yNDa2XcafEAtV/5WQdqkShVoTrqBEX7KCp8wWbm+J2ZMK/a9gu8FHmqM92BO7AWqcw3t99Z2Or39kp+s5Jnn3DsdSFtjh1bLNvsPiB2mDoCcqh6kWlUbaWgnfJQrew/89g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=B3DyU2fSm3VDyDGIaEuVppln5+Nm4UGWnc9AFHHszhQ=;
 b=ORTuXf+v/iF6jpwfJZv6tSETw0hGUDPMRPYNckGBfdyNmtS7jpDLNS+vcoUWWx3oxmxdmdXoP1+u9WKmpDvaFxTZwvMOntTfKTV3/RvS0DXJeYUg30rDgEE3+WNg0IiKDpK0sIrcWq6Qbi2QnB/a2Bt/88BANR7u8gurcr9mTjI=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN7PR10MB2723.namprd10.prod.outlook.com
 (2603:10b6:406:c7::26) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Tue, 2 Mar
 2021 18:02:56 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Tue, 2 Mar 2021
 18:02:56 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 022/117] kern/efi/mm: Fix possible NULL pointer
 dereference
Date: Tue,  2 Mar 2021 19:00:29 +0100
Message-Id: <20210302180204.23887-22-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20210302180056.zq4bk2w2cuqhbvx3@tomti.i.net-space.pl>
References: <20210302180056.zq4bk2w2cuqhbvx3@tomti.i.net-space.pl>
Content-Type: text/plain
X-Originating-IP: [84.10.22.86]
X-ClientProxiedBy: AM6PR0502CA0048.eurprd05.prod.outlook.com
 (2603:10a6:20b:56::25) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM6PR0502CA0048.eurprd05.prod.outlook.com (2603:10a6:20b:56::25) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3912.17 via Frontend
 Transport; Tue, 2 Mar 2021 18:02:54 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 03349ff3-78f5-47c9-3297-08d8dda5678e
X-MS-TrafficTypeDiagnostic: BN7PR10MB2723:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN7PR10MB27230745360EC417DFD31CF9E3999@BN7PR10MB2723.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:10000;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: rqc9+MhnhBXQ2/ZoWiT6K/OY7RK0F36oXBd3XS1s48Gx1Snl6JDdz0LffpXPgLP/R65n5BK4BEi6rztRWDQfgagGYl2OymoZIbtxa6E7+aEfmnF5/fJEunOgJTd77E2AS0sv+JJmrE2jRL/RKq53CeU1tnGS6P0SBbEy6GYsfVY1sjFqzKWIxoicZmt6YpKC5NE3WjzOQhZYwAUN/1n+3dMVDV8Ng+NP4MO8CCvAKIS0TMGWrHAp5g4zLBxVoggW3i4KMCFgv3xiJzswNqTqofA7RzhHwS7z/AaIc9vAkXLxOnYk8aqES5mlfEYqzgAVftqurApyovXm27J3oTaTdmhCOEjLlRtG8GFm5T5deMp/F0GHBAy4iszPs3MP8QnLjVIRMymnIMJHBDDZlDS3ZuhTiTFhCRc+iCa3ytTtdz5yJDOqfD6YPvLJ9Njw0uJOXzUnHRP8EDWkURKvbToIKZm2NZz7RffRjGImk3ZTZZcEhg8ucPwjxMJExX7FSWTAzJNyhVQNl2he4666Oue8yQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(396003)(39860400002)(346002)(366004)(136003)(376002)(8936002)(66556008)(316002)(8676002)(66476007)(6506007)(66946007)(478600001)(6486002)(5660300002)(6666004)(86362001)(26005)(44832011)(2616005)(52116002)(186003)(1076003)(6512007)(956004)(2906002)(6916009)(36756003)(83380400001)(16526019);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?4XWF4n2sG4VuR4sSR0prHixUd5iGp6NHp71n0YZLexUk99VfFvdHECfWIiUo?=
 =?us-ascii?Q?lWU+wPE9aV7TqGq+I3MQ2RiUVfflOb8NJ+p7lYaxnc5NnTzfZA/qgwN27YBw?=
 =?us-ascii?Q?3CqA/imcb+3HoTu+BPy1sZmrvRecGpJRo/gZmTKi3UpejYxPMo/AfoPCaIp0?=
 =?us-ascii?Q?88JZMPurjwTFbFs+wKzqbe39NXtoRj2C279NJaoZeHP6N6pRlZQI61mXVKjJ?=
 =?us-ascii?Q?N8tG4Wq/B0oNbg0zIpCOl6Pf/9rhI3Ti56+L2AIUwLav9CGcXhDEqMd6h/BB?=
 =?us-ascii?Q?MNlTuJWETPYjfg0xYJyvHxI/uYZmfcy3FMIut7yN9pCEeFxTY/lKU6EL/Xfe?=
 =?us-ascii?Q?w6fW6S7FmWwQZND2hifXZw2U4HY6Tj1KyDsDKcQPvPeYGWI5UY5n1xff6EtJ?=
 =?us-ascii?Q?nffv8FFsHQ72WFPUHOUdqodESYdJ3s9N/u1OAoa5FCmG5uTDuneQoVwipZj+?=
 =?us-ascii?Q?wUdwjBRHGaYCAnz974oQD4BqEjvZ1ZH4+dvuinNTX6LRYVN8kXLg0mRP/MWP?=
 =?us-ascii?Q?s7Tgkd7286FlMZsoGsG3i7/ccCytaLYDVV4KJ3Od+SOqzhZFN5xu95+HBQNy?=
 =?us-ascii?Q?6MquCBGpwzbG+XrLLdzhIPHUTuMKmZEZoc34eSFOuM033Clz9EDX8YXAP4JM?=
 =?us-ascii?Q?eE7+vdMpTdLFTljZtdq8Yozgv1kFyHLncP5j2o56B4DajtPzyeCWww2Jd36b?=
 =?us-ascii?Q?IXd/QwFdwpDtxKvULXEQjmEc4nWO0h4CkbWIuKNtkmFuhTJy2X6ClWTvkEC4?=
 =?us-ascii?Q?wwmWbnqKDV2GhQRgxNyU1Lg9kpRxiaMUjFFC2TRwlu303GLnz9nY+WP2scBT?=
 =?us-ascii?Q?+UW8aV8+jU4FAM4Vo4Chbf/LM8UwrflCW7Sh8KcJ34el9NvMQm7gj/Yq3UXP?=
 =?us-ascii?Q?Yxf0MjCWh/X/D+a1WWkWIHWJfoYSRX043kQhdf5Nrw4a7KWqEO16Tl/iCke+?=
 =?us-ascii?Q?z7EW3x9UujVLuGScULDRO+IOE4fdXSBX3TH7OorW+pKf2LhcnVT+Fmp4xntV?=
 =?us-ascii?Q?+V3dcmMbihXU5AuMDo4zhaI6qvhWBNRRfXBsFuoMw9m5HnjRoa3n2cip1y6M?=
 =?us-ascii?Q?2X6NwlS7BZWSy4x5TpLG6IksVowL4TPTqZhu2cli3yEgRojNkdPS1MpLNfGE?=
 =?us-ascii?Q?aBMiAIkQNyBumy+papiimSdxGmmSnR7zt+9pvoQqkgs+yV4CFprCmKE2Ki1G?=
 =?us-ascii?Q?dL6kax1GAX7U8znH2CMcP60iF5RXUZNa+5idwNnxkCAtuFwmnjmUg6DVEbT8?=
 =?us-ascii?Q?fCvWCkL/AFzSWOTnb3Oj6/Uf1RSs2wp3ODn4wC22SRyjM8zhoMwPtjuO9PgH?=
 =?us-ascii?Q?aSV+D3eFMUvbi6ZTEua+rJm3?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 03349ff3-78f5-47c9-3297-08d8dda5678e
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Mar 2021 18:02:55.2218 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9pn588X3LaHnOKmolDrsIZULDL7aypJ872n3+kqLgoOPTe6BYCvDIQlTiE2uw1Zu2XtwyqQZqQEBOAK86SAqyg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN7PR10MB2723
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 spamscore=0
 bulkscore=0 suspectscore=0 mlxlogscore=999 phishscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103020140
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9911
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 clxscore=1015
 malwarescore=0
 mlxlogscore=999 spamscore=0 phishscore=0 lowpriorityscore=0
 impostorscore=0 mlxscore=0 suspectscore=0 bulkscore=0 adultscore=0
 priorityscore=1501 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2009150000 definitions=main-2103020140
Received-SPF: pass client-ip=156.151.31.86;
 envelope-from=daniel.kiper@oracle.com; helo=userp2130.oracle.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H2=-0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 02 Mar 2021 18:03:10 -0000

From: Darren Kenny <darren.kenny@oracle.com>

The model of grub_efi_get_memory_map() is that if memory_map is NULL,
then the purpose is to discover how much memory should be allocated to
it for the subsequent call.

The problem here is that with grub_efi_is_finished set to 1, there is no
check at all that the function is being called with a non-NULL memory_map.

While this MAY be true, we shouldn't assume it.

The solution to this is to behave as expected, and if memory_map is NULL,
then don't try to use it and allow memory_map_size to be filled in, and
return 0 as is done later in the code if the buffer is too small (or NULL).

Additionally, drop unneeded ret = 1.

Fixes: CID 96632

Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/kern/efi/mm.c | 23 ++++++++++++++++-------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
index 457772d57..8d380c054 100644
--- a/grub-core/kern/efi/mm.c
+++ b/grub-core/kern/efi/mm.c
@@ -339,16 +339,25 @@ grub_efi_get_memory_map (grub_efi_uintn_t *memory_map_size,
   if (grub_efi_is_finished)
     {
       int ret = 1;
-      if (*memory_map_size < finish_mmap_size)
+
+      if (memory_map != NULL)
 	{
-	  grub_memcpy (memory_map, finish_mmap_buf, *memory_map_size);
+	  if (*memory_map_size < finish_mmap_size)
+	    {
+	      grub_memcpy (memory_map, finish_mmap_buf, *memory_map_size);
+	      ret = 0;
+	    }
+          else
+	    grub_memcpy (memory_map, finish_mmap_buf, finish_mmap_size);
+	}
+      else
+	{
+	  /*
+	   * Incomplete, no buffer to copy into, same as
+	   * GRUB_EFI_BUFFER_TOO_SMALL below.
+	   */
 	  ret = 0;
 	}
-      else
-	{
-	  grub_memcpy (memory_map, finish_mmap_buf, finish_mmap_size);
-	  ret = 1;
-	}
       *memory_map_size = finish_mmap_size;
       if (map_key)
 	*map_key = finish_key;
-- 
2.11.0


