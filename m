Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ov0Gr-0001iE-IZ
	for mharc-grub-devel@gnu.org; Tue, 15 Nov 2022 13:02:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1ov0GK-0001Pv-1G
 for grub-devel@gnu.org; Tue, 15 Nov 2022 13:02:27 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1ov0G4-0007UQ-8e
 for grub-devel@gnu.org; Tue, 15 Nov 2022 13:02:05 -0500
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 2AFHx3u6022487
 for <grub-devel@gnu.org>; Tue, 15 Nov 2022 18:02:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2022-7-12;
 bh=vRbKq2Q1cAaYDxGDYvTjY9ZSF/+5w8ow7bCj/cku/+A=;
 b=fL9fSHtuaVgUTVQlZqTs2O/XmxoLSWa0VtamI/y1amcqshEiwr/oUpGeLHfOtzJ1jXpl
 wxTXQMnPNsQs5w1T6sLRHX48Y4nxLxDyrVrXNMCC6Pg11FVe1Tf42pF5+lnVabEj9V8j
 cCmeXpbFSLL1otRu9bFjV3a4VEgQ5uD20n0OG3VKGe9gUdLOptLl/nMMtqQz9d88sT3/
 zRQG/k4E6Zb3C4zqagXWVBVf80hqfcr0Isq+wh8Bu1+XDxkpSL2rclRn6J7jR3Vmt9gE
 Lp4v/bGjrbDiLIhj1WUScG6z/RVLiOG14YS8lr4SnUDIaHK4lGA7Ee5JEE47nYxoJgew pA== 
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3kv3ns2av8-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 15 Nov 2022 18:02:02 +0000
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 2AFGkDrA001358
 for <grub-devel@gnu.org>; Tue, 15 Nov 2022 18:02:01 GMT
Received: from nam12-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam12lp2176.outbound.protection.outlook.com [104.47.55.176])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3kuk1vyrq6-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 15 Nov 2022 18:02:01 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=H1FI/8BSlKGpZ1nYXioIn2I/iUgTTCgKrnQr/a0Rr7k/VCwfUZmLgBe+gto8l+2Znv5u1zUlMn9X8iNsUoNp6FHDYraHmysJE4yhbSvBWtjb/gwuDoFlhEn417EOi/1iqsWXOuNpop1b/9mhi1/YYfkaGob/ie63TR0ZhRY1E9zI/NqUkw9uroiYdF5iqKKzKobAp3zbjvPX67HRWaFFFW832+sEX99jJaULJL9NB/nYMo59nBCIAsYQokSTEwusVbjxy5bFhiYn/bhGkjRiyKv/PyJZggVHJrtUpy5S21mU6Qn/DmF9dsf1rD8C/O89FEH29olibsX/vqfIHSkdCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vRbKq2Q1cAaYDxGDYvTjY9ZSF/+5w8ow7bCj/cku/+A=;
 b=k5jU8Q2wjXVHMrUjjHfgwzf09D5xgp/xBw89+ed6MiusMeABWx6qOuEkz3jRux6NBhmc8QaKT9K4BdW8KNutD0EDN9nWcoDC8lD4AnL2+XM3fTyaGQTdxdbGbxeoUxBLg82xNnenosFhQUkacsORStiSXG7n1d9nMlCY/VpAao7jyXdCm7LssDGvXxCEBHFuRXJ4DC8oE3MJ9NU3mI4C8ffri1hysVPVuDqiy2m5lkCM72f1ChiBnF3D3Xotdkbq/jboE0oMneV4cwrdkKN7FuiJRHl9JKG3GAzTeUyikCYg5zheahKYW4EkUya2s9Rlm0T+CjSPSpqicECkXVWkHA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vRbKq2Q1cAaYDxGDYvTjY9ZSF/+5w8ow7bCj/cku/+A=;
 b=yD9re6S/ee6AtBvOJqvgnCAUKx4H4/sTfwQuBJPiPkNeS7PAjOtNz7cGlPoiMjxHaLoJbw78bjs2NPv87H88fpj4HYA28I6zVwxOuo1aV+qArFzVpzqzEd9dnWmXrfr45LTQGhDvzl1dkNt4DOfabJUTidfKr5nc1NJpCNxHKDQ=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by PH0PR10MB4711.namprd10.prod.outlook.com (2603:10b6:510:3c::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5813.17; Tue, 15 Nov
 2022 18:01:59 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::57f4:23ef:5614:96a0]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::57f4:23ef:5614:96a0%2]) with mapi id 15.20.5813.018; Tue, 15 Nov 2022
 18:01:59 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 12/13] font: Assign null_font to glyphs in
 ascii_font_glyph[]
Date: Tue, 15 Nov 2022 19:01:09 +0100
Message-Id: <20221115180110.26303-12-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Y3PTtCjpSbg2T9LZ@tomti.i.net-space.pl>
References: <Y3PTtCjpSbg2T9LZ@tomti.i.net-space.pl>
Content-Type: text/plain
X-ClientProxiedBy: BE1P281CA0065.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:26::11) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR10MB4822:EE_|PH0PR10MB4711:EE_
X-MS-Office365-Filtering-Correlation-Id: b41bf7e5-1e00-4ca4-83d9-08dac7337d90
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: /grMZXcLNTbfK6hmmWcCfOVWKcnJntmrjcoh1koTfwIj4JTi1qqhumR7ojIw0AGBZ7VX2lba2BdpA6E3vlvO7YSkrj98K+pHSo2iyjKvio5P+W77w41QyrB2NUdQOwqhIYfivWD3jrgvJnY6wl4noTE6vBj6av4VhdK0G8uSKXZDA9rojLPw1q3Asu8Js5xu9iq7yJtdbNExjKippDnZ+v9vSnl79Fw/kd+u1wcNYH9Ez9lAanojYyDwj/hRSuWveapczZQZPs9SvGFLGjbEmVA1TMoKCUPFLcMYkdncsbqLk2ZLzcl1aH2cLH0oQwlTCcChIQZW0eLFC03Te7Npkvxc4Bi3/ze+2vMB79MPF1aCYC9uEYDgyM05ketq837RsZB6YH82L3ZdlHWPFRTMa+QiqcxU9e02fL50fqIrlu220/UVUPngAbbaI9u/oE/ly/qLc5HmVKBNA2nb5bXH6fbaR0XSYyg2xGw4Lj7mWlW3iDG68PvzgmRtwTLsbYQEIF/dnBmvo82Q973pQsHzr5TciTBMqcB59G8vg2LM0AOcXImc/70WsC+1KbvifKiak7habXyF1GzHW+d7G2SoLHvBqDVHR2xJCH0czcS2lhM/BuuVGJ8iCkTlB10O+oPxQPhzQ7m4w9w95p/i470uVMEP1yD9FAJmXWKDY62DrnS3VxHJJIFTPZkSIZ9D02noKzpznk+NABHIqWMGyYp5ug==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230022)(366004)(376002)(39860400002)(396003)(136003)(346002)(451199015)(36756003)(66556008)(5660300002)(38100700002)(86362001)(2906002)(44832011)(186003)(1076003)(66476007)(41300700001)(6506007)(8676002)(66946007)(6916009)(316002)(8936002)(2616005)(6486002)(26005)(83380400001)(6666004)(478600001)(6512007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?cDY4WGFTuI35CDK9pOtt5iacIEXYZn5WZ45IRKFmnYyWeJz2QkCNMceDe1VI?=
 =?us-ascii?Q?vxH2OOowvpYLb6uWPGMSvGRO9hcBPm+IaeS8ndqYwxk2uQWwrBvXtVKGRAO/?=
 =?us-ascii?Q?UNLvZTcStYNuk3gVy5IUcqzdOB0r4wqHx0UW1avfm46/pxETlF1RpW/MUAXr?=
 =?us-ascii?Q?8/eDDTQdJtU5AYpA3PB06kgo02K4l68YGfrLJcPzhqOeHJ167BNaqW1bENbh?=
 =?us-ascii?Q?VndDlIgGvs/rGlYCZxxONaLZeBn1w+BJwyHJjMb3jPW7r4BhHhzGw1JS0uTD?=
 =?us-ascii?Q?70d+5O2LSXE9d/Bzuqcud7lKwhGE2osTaNQEwEshTAQKCNB3HCqtEVZYaV1R?=
 =?us-ascii?Q?GiikpiaqDuJU7ljnx19fwpBk5WAEmWU0sogMw3YUl3NzXlt/rX7pOJ4ze069?=
 =?us-ascii?Q?FLAj2Od0gCb/6OfNey9y0n3lLjObM5Yhbp8N3hcp8unaQdMe16jOtOd/c6+r?=
 =?us-ascii?Q?GZ3n/scC2XLysEyNrkmw95pnebFfYgJO1hcmXvY0iDSkmzvlNizdk+tG3AU9?=
 =?us-ascii?Q?7GN9iMPKxXet+ntVBbjTXVeNxUl2Qj19NLNkYGDma4+3PL+KJAM3VvA+9QRA?=
 =?us-ascii?Q?GaIBVDteOy4x/l+pwZiSvGayUVnUbrfZrouRSmdWgWLyLoMV7qZlHoO/L1mH?=
 =?us-ascii?Q?6o61Fmptv1WxCZFfXcp7YkwB9pSe+v1iPkiMQTyiO9aVBmzL9VOhhN5QEGJz?=
 =?us-ascii?Q?YClynpf7i2DC8YIpxjzfMwEzGzTgU8Lk+QQUdrxw2TN3dRx+VyfGtWr0IM22?=
 =?us-ascii?Q?H8VQS4JpW743BChOiR+l5DFpfm2BuTRku9S4625tzJniXCJ7LVR+OhvH+JgP?=
 =?us-ascii?Q?Bz3TV6vtgqygDjQqQSOCmE6gMzRFNgk0ezZRvqsE7s8cavg5g5kA+aRKGTBW?=
 =?us-ascii?Q?+mwsPBruVM2Nbx+jfARM9OCZluGR8d/MFPdHUOxvfnuRDSA5GTlNWgKsegwJ?=
 =?us-ascii?Q?Fmwml5tDp0OKXMq3icAbz/NeAvsYokI0ioz/Gmj1UZTM9EDxKGF8zz7l/Pxy?=
 =?us-ascii?Q?SJP+3mbIllXrj+KPjYWFxIskFUWHlHkqRGagvdOGm0d7r6ioN/WiTkQVFzA+?=
 =?us-ascii?Q?q74q98skXWIFBfMzq7MK//UVH71X2spw+rIBZhQTZd3RbRazfF5WgWM5q+TC?=
 =?us-ascii?Q?pX0byDi+XrLgC8Rgowpih3Dv64oOrWDHO/NZM3WlpoObqdUQfdDwyNv6aafF?=
 =?us-ascii?Q?tKeKRhHuNpTE5Oa5Segz+NmnMAldMUCy5g6XTQM49nUlQ/yN2uIVPFJBetNV?=
 =?us-ascii?Q?zHCp1vMmIApbmoDSrIgsqk/d6QPBxUaiz3GhgJAzyRNo/jCC6B7maIRNt7zI?=
 =?us-ascii?Q?4PNp2hnfOPdcQ1ogHDmiE9WvfMiW7d6BiKppJTw9KTXg+Bx/dxpZaWCH5p9R?=
 =?us-ascii?Q?PfO2uf/hex3qaPclDDqR5jjrcyTsA/l0ebSQvLaFHQKRLxCOFPcLR28B7YCB?=
 =?us-ascii?Q?HDAu+j36n4gd0R2zQDTv8U0Bl+XL65I+SpLBm60gf3qu2yQgzmJquNxRkivJ?=
 =?us-ascii?Q?bDnt8iy+GrTBBqD97UpJZJWeR1pSAIG8hCESbgl9Db/fW62jC8CJtSRgWk1/?=
 =?us-ascii?Q?N8UIZtbu1W9v9ZC53NNVGHv1bhN1ygqN67sjrWJZ?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: BVLrI4USf5C6a+7lDR7NwrQ5sgjWBrQMdBVAK4Pk11v7H7/F3XCmKcoqmbGUtvqX7zw8M93nE+BdwPl5CXF+TEjRPHEOi6e8Y7DbHoWkGMlZI6KhGY20Htq1KwVpf0zMvh/bhP6Cb9D4jA90zkh3T5nmPEgG6eHAxEYoWsaZEUYVkMfaRsDEVsfnO6TPkgMx/Y52WtBZ3pv8evUMCh88Y/bTG7ZM7kseKVKhuysxkexVh/6J1VM54DSr9I5LAtypD1rCCQqWwfar0FhufKe3pQqrhSPjT5m37uO2dXlZ6g2F87X7efj0Ye4D+9d0slGX+99WQb4j8K8BJdtzheVoRO4JAA8cDm/v/I2M78r4OjChvJZBRRo4hxOtQOHj4ZUqvXrFHhAk+RNACWXdCugWeI2sYdsL66C+6jBWCzlHs2Uv4lRVi80rw5mP24IE6CNVvBUhxM0L8+ZZ8+sjCR8k9TxSkFDizr9aUjE+Pg75IZp+v9nUDvvtTCX4jCKdnvt2RB7KPSdx5rPLW1Z3UygnuIwXBGnIdGQZxQHL9Ro8v34OJcwjVdDgCR2bGU+HJVCcAfEkbNUV9Bn2EJ2om/NRX1oy2tZ74X6EQ6kKnlTGRN0zem6zC9RbEXi6bjcxCzRHGAFa5ujn1m5mvuy85MJnB6NWg4FL/9MKrtd3cDxXUS9uT9rxUowj4bfQPpURxfn2iUq45cgXP3/P804ktttj4FNMUujeU807WD9Bq4lC5fxisoS6CZOiV4/hCTR9h3w7
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b41bf7e5-1e00-4ca4-83d9-08dac7337d90
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Nov 2022 18:01:59.1010 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9xmhyhfxuKW1EfaqrluTT3GiVTBxfhsqBpMXAjyZsE+frSqJXGz4d++KzzRBzsB7SN58RG50rDAP0SywlKqlSA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR10MB4711
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.219,Aquarius:18.0.895,Hydra:6.0.545,FMLib:17.11.122.1
 definitions=2022-11-15_08,2022-11-15_03,2022-06-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 bulkscore=0 spamscore=0
 mlxlogscore=999 phishscore=0 mlxscore=0 adultscore=0 suspectscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2210170000
 definitions=main-2211150122
X-Proofpoint-GUID: roBLV16u-UwLbYPi6kQUpFuq8T7gXNEP
X-Proofpoint-ORIG-GUID: roBLV16u-UwLbYPi6kQUpFuq8T7gXNEP
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 15 Nov 2022 18:02:29 -0000

From: Zhang Boyang <zhangboyang.id@gmail.com>

The calculations in blit_comb() need information from glyph's font, e.g.
grub_font_get_xheight(main_glyph->font). However, main_glyph->font is
NULL if main_glyph comes from ascii_font_glyph[]. Therefore
grub_font_get_*() crashes because of NULL pointer.

There is already a solution, the null_font. So, assign it to those glyphs
in ascii_font_glyph[].

Reported-by: Daniel Axtens <dja@axtens.net>
Signed-off-by: Zhang Boyang <zhangboyang.id@gmail.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/font/font.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/grub-core/font/font.c b/grub-core/font/font.c
index cf15dc2f9..3821937e6 100644
--- a/grub-core/font/font.c
+++ b/grub-core/font/font.c
@@ -137,7 +137,7 @@ ascii_glyph_lookup (grub_uint32_t code)
 	  ascii_font_glyph[current]->offset_x = 0;
 	  ascii_font_glyph[current]->offset_y = -2;
 	  ascii_font_glyph[current]->device_width = 8;
-	  ascii_font_glyph[current]->font = NULL;
+	  ascii_font_glyph[current]->font = &null_font;
 
 	  grub_memcpy (ascii_font_glyph[current]->bitmap,
 		       &ascii_bitmaps[current * ASCII_BITMAP_SIZE],
-- 
2.11.0


