Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nycbg-0008Go-VQ
	for mharc-grub-devel@gnu.org; Tue, 07 Jun 2022 13:03:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37798)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycbN-0007v4-83
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:47 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:18156)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycbC-0005S0-P9
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:44 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 257F98iI014272
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2021-07-09;
 bh=cqWi/zKOqGkc8TICwS0JpaM9O4wxtd0VODiQWTApI1c=;
 b=DFDgFjCRMB7j7iKTr9H2SFNcUIkTIs/gnoWpOaHqpgGSewlCoXzq9OrepVA2+B6kCBAh
 wM8HZMWxFjoNnUqAEAYnu0T9YZiunaQLNa92IJNrqI1RfDnzJDGkPEOS1pwCPbKdWb6F
 2IWD8tj4/ZqVcXWsS3feT9+Lx6HJYvPTz6+TGfgAHJcy7jUjVnI+Hk3PaJFc3n4O+HGW
 oL4UwNMeBbKK8eiLOWCl0R3SMALWxDpboRtYazL0i5UCeutNU6M/XrNTFL+v5oV4wG1z
 IElN07TizlqjJxCUx0AtcSZWbuZoq3bJv9Hl87bgd+o+rctvEt5TRMCgPEow/UyjDa2r ag== 
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3ggvxmvm0q-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:23 +0000
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 257H1uf0026744
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:18 GMT
Received: from nam10-bn7-obe.outbound.protection.outlook.com
 (mail-bn7nam10lp2107.outbound.protection.outlook.com [104.47.70.107])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com with ESMTP id
 3gfwu37x86-2
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:17 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Hx5Jr0jkpycXCVYhZ27ZjNTw/vxQM5beVHebD2fNS4RXXWAJpq4x9wgMb7FW9I15+7Ga6WZ/9isipQlQ//wBLa7ljo82hKaUxpVQA8asEUi0MTfE0v/FPjxHuzZL3Oyx8H+aW2FSRWxI9rmTEVGwFf/j4Q9UG3VjPVrhxkkzKCIgHs2m+O4hjUwNBaIqB0blM1KNMogorjFPMuB4GdiUX7p6CAM7oYcJqoO76xTVWaymQGK2d4LwYq0Oh8pqXjsbH1HDiivYlzG14nSypugRuJZSkh4Ow/0rr0F9e/eKKmC4Sr3GyqfGVwn09vo8cgb78bjSCNLEgGpUvqrH9vwO3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cqWi/zKOqGkc8TICwS0JpaM9O4wxtd0VODiQWTApI1c=;
 b=cXTY7tjhDI4rDBmzGEJsSTYDYkEJxjk53wqtd5mkb4asRyUNd/1TzCOyxXvSWdQr2MEZlA3frFW+0cXGfgz7JtUief7qtQpZyfUIDSBsgvPNwAQqKEdyfitW7bXptpTvH/0TeiTSwNgO6Lxc2XcTjtn8z2det73WZpQwlmUaucGY1Tbz0uMd9nYWwDZWYub7/wqHO4im435HVYAgPBjyItG4I+6LE5rbyVL61B68VPApJ4uDPj9nTzAlBAlMVsoI6nkCOhLYI/fWdXG7Tet/ijOo/pa1NJmfGsi8LWFmNoHIKjgSYOyKeQLtm+KgGZ4ooy81WH3/nYohygvzBAoa/Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cqWi/zKOqGkc8TICwS0JpaM9O4wxtd0VODiQWTApI1c=;
 b=ploAebrMrlpiKI+Ehw4psWx7y2+s7yYWEh39AejvsICQtby3goQhL00L7aY+o5mUlPHpmP4wHgkqBRbapXJOqNmMG+kjHPTOvqLGA9IIHVVO67YC+8RlRadXWE3YfkiNXb2NMCwyw0ZToV8WV6jZmFn9oj4O+w96aGq0Omnfv3M=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by BY5PR10MB4020.namprd10.prod.outlook.com (2603:10b6:a03:1b5::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5314.15; Tue, 7 Jun
 2022 17:02:07 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a%8]) with mapi id 15.20.5314.019; Tue, 7 Jun 2022
 17:02:07 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 06/30] video/readers/png: Abort sooner if a read
 operation fails
Date: Tue,  7 Jun 2022 19:01:15 +0200
Message-Id: <20220607170139.19968-6-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
References: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
Content-Type: text/plain
X-ClientProxiedBy: AS8P250CA0004.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:20b:330::9) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: f2879311-8b11-4341-fd51-08da48a77405
X-MS-TrafficTypeDiagnostic: BY5PR10MB4020:EE_
X-Microsoft-Antispam-PRVS: <BY5PR10MB4020C026C425E5A66D05329BE3A59@BY5PR10MB4020.namprd10.prod.outlook.com>
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 8yP9aDvymAU5XxKOWYnbyV4N4nM6BFJl0LU6D2ejYwyvCliWhpUqZqNiJyhIn3RlikkPUy5EGeRnWtVqkgls03RNa1GVLKuS7eGSQacPqtg1saqcX99N5UztZdQNv/IH1ya31rR41qNbQ8e/18RoBy0E+HMupIvr7t3FG56akBtwfevtBJ9V/oV+px6EdAF4v6Uxq9hBMPah4HSCfCBE/7PNsDXQOZ3Q3gOHnmSWKLpL+S281gtPAWprM7vxvgMTmYlU3t23RWVMIaQaL2pDDNCca6xd7KuwebrszsssLQW4oHyZ31cDoVcaDtPZEhoiP5xjNRbDDPMUZzM+2LsdMeH9L2C0JkGRaYqWICYvxvoCyII3r+NYx8yajxJfucI0VG51msZoTsecLrH7f1HJWxSbQOyT6ooFpdr6Zcbs9lmCs9UAn7yYhkUZGuHNIvbh50lpe6zv95QssUfHnRJVWp+uCENqMYOiDrnHAoZGpXbYhXqZc89onGYE4UXFEPPskRpSRYLbo5DmAhJamfJv59HfCzx2PUT79nqtjSTzJuAD2a+LOzB5vsAI5Ma6JpOWEHtkQOFbbVf0E2ZNFwYNscrGC+YpFpZx/dRDdsnPV1KRs9/Nz7tXn2x4xYG8Q9JyqdBRbzi+0cJzsb1R2Vrta0c721Mnua5Ie6OUReQ7cItfma+PtICkgWE7ag0O7euXksgHwrMlTrBP2pInHPe9dA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(38350700002)(66476007)(2616005)(2906002)(38100700002)(1076003)(86362001)(6506007)(52116002)(6666004)(316002)(6916009)(26005)(6512007)(66556008)(66946007)(186003)(36756003)(8676002)(83380400001)(6486002)(508600001)(5660300002)(44832011)(8936002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?uVIvA1ZrAt9zlXiXiJET60yZ3Q4f7ws0qTH9VPT9qfapZTWyluDh8VStbqrl?=
 =?us-ascii?Q?89dByHUhxnQSbHp6iaROHlBeedMrPg+Op0ZWIVP3esfl+N8R0hFil63Btchg?=
 =?us-ascii?Q?VlsNLjFtpaWjcdzfJDtGrWrGy5w61yRelsN+WureAqEaQPes5ivpuUcWI90H?=
 =?us-ascii?Q?tPrOXHxxVxmblizYE4mkZhP8PVWKmmc5qz8REDGIJ4hYZc+/kPMYtNUZHBH6?=
 =?us-ascii?Q?7S3vXixvf1qeo8OOo4Zl4s/7ul2C6qdV+sLuCzVQQH5HjCUqq4obeyr8cCzg?=
 =?us-ascii?Q?V4C71aTbak4+tb7sGoVtdFBFAEQzh7Gx+BpwkaN7Zq1co/B7Miz9PsdjvzcW?=
 =?us-ascii?Q?ulzl2xi6IP/0ge7bucdu8mMOcxu3z/uw7119ICc3L7NM9xsFogY3fCfI5Mpq?=
 =?us-ascii?Q?mGr310XOUfYnJ14ufiBFeuqa8vpZzsvG7fBi8HXlpUCpi2ZGeYWQNMTUDb9x?=
 =?us-ascii?Q?sF3M7//3Rx9vBp8r/Ul+Ixp8v1kCVcehQ+nsbJjbHsyXbmvZ+FXUZv1Z6xp1?=
 =?us-ascii?Q?mVjaKJg2j+ekSaGPPv9EVGctpEepCzSLE2RYqLBsLIbBdchn7RCjjbbaPckK?=
 =?us-ascii?Q?W3+8f87iQmVBprJAK3tD2A8SOshF2qOG8JqALgPRLhfwlNykoVxeJhfLawHE?=
 =?us-ascii?Q?9TX4FvHx05mSRRVNxa+5UTYoEihti41IlqXukzTQxbmnG2g3K7uNgLlhzx4N?=
 =?us-ascii?Q?l7oOu6zN5wSzLpI/R3s6QRp0ga9fGHqI1gUKwZlMit+iJ3IH2tgHfQUlBiWq?=
 =?us-ascii?Q?C5Ltg9qsv5gsBPpAmPtoU4I3oYaoxn8dtENNGvLTICahRvXFqEZ4L4j4vrH2?=
 =?us-ascii?Q?SoJZ2A4srAPqHccNNqj9sdG+OMF5LEyXz0Id/KmmJPlmmdSFEFyT0MfeESwZ?=
 =?us-ascii?Q?Ey2RWPNsYXP+RQs3xtUxgcctwedsSkE7myGpIN0v6WZumGwA5kruP2rdAY53?=
 =?us-ascii?Q?58SwRBk1wudMAwp4soI3DJSTyEnp6f8cksqClb59X3eVk/NU8FsTOVqIDbde?=
 =?us-ascii?Q?XD3oLfegl7XVp3zgNJ8hapkth8FRUwHQ+HXNF6JFiuM07wllkf6KMsP0+ooq?=
 =?us-ascii?Q?1VilytF1T+s+RUUVppzQ/utgXK7vkGnU96X0E3bjw+9Tr4YWpuD3WB+Y1yWx?=
 =?us-ascii?Q?FauwcUJ9hlFg0+Q8d8p54LLUvYh6biHkQu7k9LzeOCU05vxzEAtXq+7hqVtw?=
 =?us-ascii?Q?tOoC8kIErF4rNUtWjg3c62mm87k8D2AgA2rv7tunAW1JivrnQN4hT434ghbS?=
 =?us-ascii?Q?TZjItZUYuLXtoGINk2wadOpwrGiPI3MhGgo1D49pduRv6gSmaKqb+w291gSq?=
 =?us-ascii?Q?UQQMY9LJ7srY9qbJpYhqIIjZp8+iEbkJZVo/IX5f1yfYuywxkFOEdpsrWjdX?=
 =?us-ascii?Q?wtNROhfIWj1rMqt0i/0hN84arTzXAnc0D2s4BInx+9NgDKd6rueH72tN881L?=
 =?us-ascii?Q?2Xfd3Y7N6LBhuKyQgDbGdEJXTQOJc/LBrbdNlYUrjkl8HVbD+4By5FKpjwB9?=
 =?us-ascii?Q?+BrCqMMqa4SFM2sv1lcuqbS2yeqUahl2rDfHsiOu9sDS7NZhKODgGXGVYjS2?=
 =?us-ascii?Q?DGiuvBxAviUeWqXu720ld8b9+uah6iDDVmQ449yyv+PCw+5JhJ1j7tJmiUbk?=
 =?us-ascii?Q?s6EFLsKxxGPScNqL4guu6inCctlZfyditOxtwDFYsBMoA9Y5ISD2duf5GVll?=
 =?us-ascii?Q?J8UVbYJgif/fRYZ8UJj7L+ve9TITMkSptK2oliBH7Wo9GzL/VqpdaskXtg5M?=
 =?us-ascii?Q?YrAYO9sH3Q=3D=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f2879311-8b11-4341-fd51-08da48a77405
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Jun 2022 17:02:07.1352 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EDgSUa2bnHuQ15XEUB8TV0GT5iX/1eBjC9WQzFx1hczY0BAlMZ9I8YXXLGJlM6pM23aaM2tqZ3y39oijPPDY2g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR10MB4020
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.517, 18.0.874
 definitions=2022-06-07_07:2022-06-07,
 2022-06-07 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 mlxscore=0 bulkscore=0
 malwarescore=0 phishscore=0 adultscore=0 suspectscore=0 mlxlogscore=999
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2204290000
 definitions=main-2206070070
X-Proofpoint-GUID: W1MmCw1h3b2G1kEFkDu2lmnXChkUoO-D
X-Proofpoint-ORIG-GUID: W1MmCw1h3b2G1kEFkDu2lmnXChkUoO-D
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
X-List-Received-Date: Tue, 07 Jun 2022 17:02:49 -0000

From: Daniel Axtens <dja@axtens.net>

Fuzzing revealed some inputs that were taking a long time, potentially
forever, because they did not bail quickly upon encountering an I/O error.

Try to catch I/O errors sooner and bail out.

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/video/readers/png.c | 55 ++++++++++++++++++++++++++++++++++++-------
 1 file changed, 47 insertions(+), 8 deletions(-)

diff --git a/grub-core/video/readers/png.c b/grub-core/video/readers/png.c
index 54dfedf43..d715c4629 100644
--- a/grub-core/video/readers/png.c
+++ b/grub-core/video/readers/png.c
@@ -142,6 +142,7 @@ static grub_uint8_t
 grub_png_get_byte (struct grub_png_data *data)
 {
   grub_uint8_t r;
+  grub_ssize_t bytes_read = 0;
 
   if ((data->inside_idat) && (data->idat_remain == 0))
     {
@@ -175,7 +176,14 @@ grub_png_get_byte (struct grub_png_data *data)
     }
 
   r = 0;
-  grub_file_read (data->file, &r, 1);
+  bytes_read = grub_file_read (data->file, &r, 1);
+
+  if (bytes_read != 1)
+    {
+      grub_error (GRUB_ERR_BAD_FILE_TYPE,
+		  "png: unexpected end of data");
+      return 0;
+    }
 
   if (data->inside_idat)
     data->idat_remain--;
@@ -231,15 +239,16 @@ grub_png_decode_image_palette (struct grub_png_data *data,
   if (len == 0)
     return GRUB_ERR_NONE;
 
-  for (i = 0; 3 * i < len && i < 256; i++)
+  grub_errno = GRUB_ERR_NONE;
+  for (i = 0; 3 * i < len && i < 256 && grub_errno == GRUB_ERR_NONE; i++)
     for (j = 0; j < 3; j++)
       data->palette[i][j] = grub_png_get_byte (data);
-  for (i *= 3; i < len; i++)
+  for (i *= 3; i < len && grub_errno == GRUB_ERR_NONE; i++)
     grub_png_get_byte (data);
 
   grub_png_get_dword (data);
 
-  return GRUB_ERR_NONE;
+  return grub_errno;
 }
 
 static grub_err_t
@@ -256,9 +265,13 @@ grub_png_decode_image_header (struct grub_png_data *data)
     return grub_error (GRUB_ERR_BAD_FILE_TYPE, "png: invalid image size");
 
   color_bits = grub_png_get_byte (data);
+  if (grub_errno != GRUB_ERR_NONE)
+    return grub_errno;
   data->is_16bit = (color_bits == 16);
 
   color_type = grub_png_get_byte (data);
+  if (grub_errno != GRUB_ERR_NONE)
+    return grub_errno;
 
   /* According to PNG spec, no other types are valid.  */
   if ((color_type & ~(PNG_COLOR_MASK_ALPHA | PNG_COLOR_MASK_COLOR))
@@ -340,14 +353,20 @@ grub_png_decode_image_header (struct grub_png_data *data)
   if (grub_png_get_byte (data) != PNG_COMPRESSION_BASE)
     return grub_error (GRUB_ERR_BAD_FILE_TYPE,
 		       "png: compression method not supported");
+  if (grub_errno != GRUB_ERR_NONE)
+    return grub_errno;
 
   if (grub_png_get_byte (data) != PNG_FILTER_TYPE_BASE)
     return grub_error (GRUB_ERR_BAD_FILE_TYPE,
 		       "png: filter method not supported");
+  if (grub_errno != GRUB_ERR_NONE)
+    return grub_errno;
 
   if (grub_png_get_byte (data) != PNG_INTERLACE_NONE)
     return grub_error (GRUB_ERR_BAD_FILE_TYPE,
 		       "png: interlace method not supported");
+  if (grub_errno != GRUB_ERR_NONE)
+    return grub_errno;
 
   /* Skip crc checksum.  */
   grub_png_get_dword (data);
@@ -449,7 +468,7 @@ grub_png_get_huff_code (struct grub_png_data *data, struct huff_table *ht)
   int code, i;
 
   code = 0;
-  for (i = 0; i < ht->max_length; i++)
+  for (i = 0; i < ht->max_length && grub_errno == GRUB_ERR_NONE; i++)
     {
       code = (code << 1) + grub_png_get_bits (data, 1);
       if (code < ht->maxval[i])
@@ -504,8 +523,14 @@ grub_png_init_dynamic_block (struct grub_png_data *data)
   grub_uint8_t lens[DEFLATE_HCLEN_MAX];
 
   nl = DEFLATE_HLIT_BASE + grub_png_get_bits (data, 5);
+  if (grub_errno != GRUB_ERR_NONE)
+    return grub_errno;
   nd = DEFLATE_HDIST_BASE + grub_png_get_bits (data, 5);
+  if (grub_errno != GRUB_ERR_NONE)
+    return grub_errno;
   nb = DEFLATE_HCLEN_BASE + grub_png_get_bits (data, 4);
+  if (grub_errno != GRUB_ERR_NONE)
+    return grub_errno;
 
   if ((nl > DEFLATE_HLIT_MAX) || (nd > DEFLATE_HDIST_MAX) ||
       (nb > DEFLATE_HCLEN_MAX))
@@ -533,7 +558,7 @@ grub_png_init_dynamic_block (struct grub_png_data *data)
 			    data->dist_offset);
 
   prev = 0;
-  for (i = 0; i < nl + nd; i++)
+  for (i = 0; i < nl + nd && grub_errno == GRUB_ERR_NONE; i++)
     {
       int n, code;
       struct huff_table *ht;
@@ -721,17 +746,21 @@ grub_png_read_dynamic_block (struct grub_png_data *data)
 	  len = cplens[n];
 	  if (cplext[n])
 	    len += grub_png_get_bits (data, cplext[n]);
+	  if (grub_errno != GRUB_ERR_NONE)
+	    return grub_errno;
 
 	  n = grub_png_get_huff_code (data, &data->dist_table);
 	  dist = cpdist[n];
 	  if (cpdext[n])
 	    dist += grub_png_get_bits (data, cpdext[n]);
+	  if (grub_errno != GRUB_ERR_NONE)
+	    return grub_errno;
 
 	  pos = data->wp - dist;
 	  if (pos < 0)
 	    pos += WSIZE;
 
-	  while (len > 0)
+	  while (len > 0 && grub_errno == GRUB_ERR_NONE)
 	    {
 	      data->slide[data->wp] = data->slide[pos];
 	      grub_png_output_byte (data, data->slide[data->wp]);
@@ -759,7 +788,11 @@ grub_png_decode_image_data (struct grub_png_data *data)
   int final;
 
   cmf = grub_png_get_byte (data);
+  if (grub_errno != GRUB_ERR_NONE)
+    return grub_errno;
   flg = grub_png_get_byte (data);
+  if (grub_errno != GRUB_ERR_NONE)
+    return grub_errno;
 
   if ((cmf & 0xF) != Z_DEFLATED)
     return grub_error (GRUB_ERR_BAD_FILE_TYPE,
@@ -774,7 +807,11 @@ grub_png_decode_image_data (struct grub_png_data *data)
       int block_type;
 
       final = grub_png_get_bits (data, 1);
+      if (grub_errno != GRUB_ERR_NONE)
+	return grub_errno;
       block_type = grub_png_get_bits (data, 2);
+      if (grub_errno != GRUB_ERR_NONE)
+	return grub_errno;
 
       switch (block_type)
 	{
@@ -790,7 +827,7 @@ grub_png_decode_image_data (struct grub_png_data *data)
 	    grub_png_get_byte (data);
 	    grub_png_get_byte (data);
 
-	    for (i = 0; i < len; i++)
+	    for (i = 0; i < len && grub_errno == GRUB_ERR_NONE; i++)
 	      grub_png_output_byte (data, grub_png_get_byte (data));
 
 	    break;
@@ -1045,6 +1082,8 @@ grub_png_decode_png (struct grub_png_data *data)
 
       len = grub_png_get_dword (data);
       type = grub_png_get_dword (data);
+      if (grub_errno != GRUB_ERR_NONE)
+	break;
       data->next_offset = data->file->offset + len + 4;
 
       switch (type)
-- 
2.11.0


