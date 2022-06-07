Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nycbX-00080k-0S
	for mharc-grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37746)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycbK-0007tt-Dr
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:42 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:6704)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycb9-0005RX-3D
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:41 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 257F98Em014271
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2021-07-09;
 bh=c64gCUvOpmI48C+T7f9Js+lWRLUBO1FdlPewKuBt68k=;
 b=zL245d/kdQPFpiyllAdKnDo9s2QSMqVM6/XGNDIPvaZr6mzbw8DGOsyCxKN4j3dQ2ClL
 mqmujBbQL3bFwymTIr4ue8cStfF7OBndAJ5gEvFBcOVudBOn1wNPdIA+033YyjjvADNy
 373YvDZz3ckNFErEc8OonfkA1RP/enoDKyXOtSX+vYvfY2JzRIT5Vebdv3ehERGjGHwH
 H2x3IhjjSsLgx6OjlB6z7W+tZyDySw68QjUekpYBZzm4pdxO1v8TN1mhSurnN8e7OQgQ
 uzCteZipPcTNybKOYP0QymTOZEkOfdiOC0jGlCGDsgeeU2w829SyHse3A8uc/fuAe2DW Uw== 
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3ggvxmvm0t-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:19 +0000
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 257H1vP4026760
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:18 GMT
Received: from nam10-bn7-obe.outbound.protection.outlook.com
 (mail-bn7nam10lp2101.outbound.protection.outlook.com [104.47.70.101])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com with ESMTP id
 3gfwu37xgt-2
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:18 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=bbUjZcVGsCMol0rwia2EFvovetoWG/EOGW/lQA9dccX99ABPkl4MLyR+vmXcQTHckp3RCy9olbHRaDHHkWVEhQo8O9hIDl7ulblW6DTOssykJ8AOVxxlG932edqcpwkNH/1n+gYfK0lprBfx5443KSDoSybJ64JFshP3YnFiSk2QkFQ6wjTCfe/e+IpSJCwbnzJsl+UZkSwABrIhQNRy9p0YgZD9yufeZkHjjCvWZHxDmhzxivleKuc3rMxDNy0/CM+Ct51Gbk8QQ/eJk21qONtpArEhB9wRSFVd9Ls0uH8vHT1bXR+obHFPdixd5HRQh73kjk/5eVdvOXJzpaKVDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=c64gCUvOpmI48C+T7f9Js+lWRLUBO1FdlPewKuBt68k=;
 b=UisI9LnVlCkiD7g+1FE1+tRPh0a8HJLl5DHKY397OYeFpjmS/9hVeNNxXWObnpi2aMAmCF/sfm3OWPPqFg37FR1noXv/92PFKc4IeM3gblak+Hoxj7M7KchIrYs5hOOWpPU0GUqUwUDNm5uii4Z9HF6telxeid++qIxPlgKF0eIwRt8Iu6Yu/u4NQc2FNAO3UtjDbY+rMikCk0+bqFG8jMc7k+G+w+ikc2RVvoCY7eZLXyqNTyx4qX3z4G5J0KP9sDedLB6uiBQBdv/tzD1EQCtpGazvSt48iXbONYKKs3liKCzo5Dh1r6wGI2TWAbkOk2rKJGTvxJC8H21SdCIwGA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=c64gCUvOpmI48C+T7f9Js+lWRLUBO1FdlPewKuBt68k=;
 b=sKNrFGu3GoBD6lPbkBCr3bm4+mD678/VWhDCiAuG6ng3nVA5LffClxxPdmd3TFUoOZKqQeODJoW5UTrN2W3X6/uhGQBCJTfTSC6oKUzaRmAfzP+EAOkPAojGldiJb/J3noAFqC9fCVVJSr9KupIQfPo+tmxWmRJl30jBOqDUQOg=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by BY5PR10MB4020.namprd10.prod.outlook.com (2603:10b6:a03:1b5::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5314.15; Tue, 7 Jun
 2022 17:02:08 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a%8]) with mapi id 15.20.5314.019; Tue, 7 Jun 2022
 17:02:08 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 07/30] video/readers/png: Refuse to handle multiple
 image headers
Date: Tue,  7 Jun 2022 19:01:16 +0200
Message-Id: <20220607170139.19968-7-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
References: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
Content-Type: text/plain
X-ClientProxiedBy: AS8P250CA0004.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:20b:330::9) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 58ab527d-88e0-47c5-5402-08da48a77484
X-MS-TrafficTypeDiagnostic: BY5PR10MB4020:EE_
X-Microsoft-Antispam-PRVS: <BY5PR10MB4020AD9B65E9F60F877911D3E3A59@BY5PR10MB4020.namprd10.prod.outlook.com>
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: AAv/mbxg9wp8VyVEXnQkmjj6gwEDjvXDl1FVdPz0oOvtzJaqc0OW1OuQvtf+v6sxbjT4lk5tvEtAkR3aQLCYY0BUnxw1fmo6k9YaIzrkiLtPDxDZrXzHl2AnJygbnSntYxNnd5ILgpASpGX4TVSB1NEf9pnY76J8wVXjjesW/CwRUHVAWMeL/lsLnj/FaEDJQ5nLYknrmEnESrKOQtwU9B+7MSP4AcnV6YkhmcfD+pZ+M0HqkJsBBO0LdJRbYFxATh1QvxgQQcXFn7w/zoAl5f/o4624n8dJ1DI4GBkD9RWZW8neT4Z+cUYvAnTXX+IPIDMqIV+AWWi/cJkZZKYGhukeoIs6VI5L7LTUdqSw4RtIE1XkfRs5NuqTaVEhBDEYt5TAeIOvZu70XxQenwxv5wt8lQ6ag7+dNKcK4cQ9RkFe0SJRvxQcys+IuEzyRaOeV7PWVzWlCgeahE+L3tOA2dF0d77w9vZd9x2PN4xjViW9USZIY+7Kjc0g9+VqEQACWMxt0LD3RQRGSZv1HmOsXY5zkGHkNvjJlk1dg6a5klXGyLMe26w5zjSSn7R+TgMHSVEvznW8IbVCGYwGmaXCl7R9QfL+vj5qdsDLNs/nL50hMkPwnQw/y2cA/IfJSCIQ0HSPHrgzWAU5N7ExT6Dtkqn4WMZRS6pA2BbpC46/DfKr/gUInWImv0DmjzH7b5fXV+wU22vi1eRMLhrqDK9A7w==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(38350700002)(66476007)(2616005)(2906002)(38100700002)(1076003)(86362001)(6506007)(52116002)(6666004)(316002)(6916009)(26005)(6512007)(66556008)(66946007)(4744005)(186003)(36756003)(8676002)(6486002)(508600001)(5660300002)(44832011)(8936002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?kSLg0Ofv6kLX6jx75d2X9SEY7JnmI7k2/r6r7BpZsh8B+a7kZZ0f6OFouoQ9?=
 =?us-ascii?Q?wxfhds5Q5OihtK/m8LDNQHepKDfi+AhqsW/1DI+CP1+yKmbUCnZZGqMSfjd1?=
 =?us-ascii?Q?NEFE4I/Fyo9hO5YWWVpIHWiZ/lOR3TjQ/r9b6H0bJXq0xuFNGapwOVh7UENv?=
 =?us-ascii?Q?ISdcXiqQz2DTNEe9+U9KkppVcRYDVzt1FFakl6yQzbjHa7l3A1vxkHDPkCly?=
 =?us-ascii?Q?XSoUhnepaSyWP45nqlOBygzowsIzSB+9p8oopuHQHW6AiOa1fhoWUZZ+WNiq?=
 =?us-ascii?Q?1ie3Jp6WZifxQ0GPEYdPgQTb5EtYnpBLZ6pnQ1snV0b1I/Jb6x/2x4CN24Va?=
 =?us-ascii?Q?Cm9OS6tka4dCidFKq7KOXkz606IbGxS/PBOLLeVK7WrmalkQV34uNivkrJ2Z?=
 =?us-ascii?Q?4aJOkb5qfCTU6ltLS8rl3RcqeGXH0ktyIRAv4eJ/C+IPRy4RsiTeUIq6VHbr?=
 =?us-ascii?Q?8vf0wLa/UDUJx5N6D6IkOTA8IzhkllwYQTfLB5i6re8w5zUxczICzotyeErK?=
 =?us-ascii?Q?AWwoYA1wWjUQ6yMVMZjjgbrd8LHII+ooLbfkvaY/uFwo7yP92+l0/P9sCYVS?=
 =?us-ascii?Q?A2PrCvwZdnpQOnPohJfOTBX0OkOmSkfOE5LDB4T92LJEdtagIM3cKkX1RsEF?=
 =?us-ascii?Q?6vSEsOVH+P+NFK5uq4gTaGZoQc1GbKC8v68dav1TBwbdptDyveVO5V8d9Hlg?=
 =?us-ascii?Q?usuobvunTCgrC3g0Cv1z72lLIfRw0h1IYQ5UTqRe0WERuO6AXizGM9LEd4wk?=
 =?us-ascii?Q?ItMbgCeBv5XnTf8vo++aCyWTw+Rlgs5M6Vuc30rzSvz+xpCm3XcoeW2TozLY?=
 =?us-ascii?Q?eA6lSviKmUJqeW1rJjyY4GWaPds2trajV6vxOWXwa3uK5Iby3+Lfi6P3jsvx?=
 =?us-ascii?Q?fTdWjLtdCo/UBJ5yTnH93OEMuRafCqn+1D86M9HNIjBO/QdhhJ3fdl/bKgbI?=
 =?us-ascii?Q?hhfywth6eX/qc0owgp0TVF8YI/w4gMh9wFDgh2P3rLl5CuPp/UR82Fhh6LZ0?=
 =?us-ascii?Q?Et0QbhiXx9xkX3aD6qyouf3WKEdaG6mCduLvm7kkDb8sNmir0/XSeKRYK3Fu?=
 =?us-ascii?Q?iHqyDtrQ8gvY1TaPkz2Jh/oaq9MBRbOYuu9RHuV5LUcJHuQ8HNLNfI4OI1WU?=
 =?us-ascii?Q?AcwHJfX9U8TcOfuriIhk0FLvl67OwTT42QTKcwKImGPoM7TQBsD6sKxu9V3h?=
 =?us-ascii?Q?T2xBkxQ+7faxxBgS+D9dV+tuQ5ErbMXYnwYdmv3bR6sNTDygWfkIqY/U2+CT?=
 =?us-ascii?Q?vDqsAPC+OBM12ZF5goBmpoqArcu0vHJ/8Kudgvt8bP1lN5UOqXwVKFO2ulyH?=
 =?us-ascii?Q?bmWWQGdB5BtHHJLwaNp43O4/a48wZGX8lYrROal6VToLoXmpsvbrOsc6+s3X?=
 =?us-ascii?Q?HtUnU3VVIpj+taqOHLGSEg7tz3ZXXiPOtRoqNT8XbC4xV9pUKXD2m157e55T?=
 =?us-ascii?Q?MbCUCUtNkiRgHMqI6lnA+tWx5excem3brBAWq/uxx8TC8RkQAYji0qVC+uHk?=
 =?us-ascii?Q?n6vS0cKxMTArWXqY9SwRE6M1RxvDS/MjkzN8gmCyj6N2IZTHg9JcL8aeqHhk?=
 =?us-ascii?Q?oRlgCGP2+IO0fV7zj12qJqC2/NXa0Lua4wIvSD3ucsMpQ6PxJtZ8EjHo8Tw6?=
 =?us-ascii?Q?EcGWsrkZAQBxQZdLuh5K29cKSnzHjyeSLBt2dHM86/54LNpvvZ9E6eDoXHWo?=
 =?us-ascii?Q?hfZ5CJMYtMZtYFMVeFKnC5acfr/hBXMFmKHRhZ9MuS3mW825jztIfCWmwYRh?=
 =?us-ascii?Q?2UgiY/UHeW5CX/dJcaosbUtF4S1vXUI=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 58ab527d-88e0-47c5-5402-08da48a77484
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Jun 2022 17:02:08.0269 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: a7Dh3W1vRNBpGpDj0uXtLzbXGKQ6eKmW+gYEW2kWom3nkPi2OPyXMjQ/yXV4RW5i+A6aVQTxqO5p4YEdUpO+vA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR10MB4020
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.517, 18.0.874
 definitions=2022-06-07_07:2022-06-07,
 2022-06-07 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 mlxscore=0 bulkscore=0
 malwarescore=0 phishscore=0 adultscore=0 suspectscore=0 mlxlogscore=999
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2204290000
 definitions=main-2206070070
X-Proofpoint-GUID: 3aDY7oIMXZHyagrnlGC0XL3wlHO2w_vD
X-Proofpoint-ORIG-GUID: 3aDY7oIMXZHyagrnlGC0XL3wlHO2w_vD
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 T_SCC_BODY_TEXT_LINE=-0.01,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 07 Jun 2022 17:02:43 -0000

From: Daniel Axtens <dja@axtens.net>

This causes the bitmap to be leaked. Do not permit multiple image headers.

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/video/readers/png.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/grub-core/video/readers/png.c b/grub-core/video/readers/png.c
index d715c4629..35ae553c8 100644
--- a/grub-core/video/readers/png.c
+++ b/grub-core/video/readers/png.c
@@ -258,6 +258,9 @@ grub_png_decode_image_header (struct grub_png_data *data)
   int color_bits;
   enum grub_video_blit_format blt;
 
+  if (data->image_width || data->image_height)
+    return grub_error (GRUB_ERR_BAD_FILE_TYPE, "png: two image headers found");
+
   data->image_width = grub_png_get_dword (data);
   data->image_height = grub_png_get_dword (data);
 
-- 
2.11.0


