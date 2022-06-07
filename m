Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nycb8-0007jt-UE
	for mharc-grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37364)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycb1-0007es-AE
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:24 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:61012)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycav-0005Qp-VJ
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:23 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 257F98Eh014271
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2021-07-09;
 bh=snjSbfQw2N1i2sFUh1UwCY6rLbl2nMi7ZmOis7woW8c=;
 b=oR0S0+gUPS5RbWgHKj+nxkHSvpcZVtArABgKSROGWehhUXSFpR2kJ60rbp+uKyNE/kqF
 qGra3gjfwSLidrGIZxu11TiRKysLQ9LRw1/gvqmASHNZ9iJPtDMvULlZ500zva7DV0mM
 UXOaSinow5nDNxgxTrCRfelTr4Vz8x0WuwlM6oBiw0R+CaOnJMJvCs/sLHkT+1gudViD
 67E4+yJFRKD+IS87fn3RjB143XPjGSzhzwqi82yXj3F4bqO+I/mRsl5nYCmG69Et1Anh
 DJtiwx8g/D1c5dEybY4ammvP1v5opgCMUwmexW9pt53ESF+5Uye5jk1c9NOxRaYghwcQ rA== 
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3ggvxmvm0c-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:16 +0000
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 257H0RFk012607
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:15 GMT
Received: from nam11-co1-obe.outbound.protection.outlook.com
 (mail-co1nam11lp2170.outbound.protection.outlook.com [104.47.56.170])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com with ESMTP id
 3gfwu2pxym-3
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:15 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=kkFPVPdFEMOvgq14LS5RGTvGpZCR4qh5NJEvSRLbxTTJXdUl0N7SVNWtH0OvHgSC1yurrjHEqNzlswvw984jz1tgsxnul9c94/SK1N8POs83/ZqamroqdjlxxWl+7GPGe4sc7BAY8vQKGTJ3ez5B/SYgUDmvBFwKHJ6uYWjJ9XYox5rMZRO6NGfcCDKCbnuIzBl13BtFW3Xw7b7K8ESJ4fIPffHYkFYiOf/cnMczXRJ+JlCKhzBvdob4Hd1KQv/jmPHPpGPUSq29WrUVnP1SX5Exdn+JVqUiwBg1UfxtXrZgG8rDVGGY5hcEP4dVtuovzgrpO0xAOA0ogcpal7rKww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=snjSbfQw2N1i2sFUh1UwCY6rLbl2nMi7ZmOis7woW8c=;
 b=ZUIfRVUZOrllmS1KpoET9ETfsbITG2wKKfUiOsyZzyPU5EAbRWeM6NSxvqhz0B4kO5EiXQjwO55v7IVgPcEsnffQl7QNQ2EVIK/w89Gzf5ZFEpYChfOlmnVSLwk8C3noUhCuAdR8Ova3xNqPT9yOhzEkMHUlAmTJrKLBuPp9CkqwD+RdoopWgMwodoEOdusvvAP7GYqoYlYDzlyuf4dfRCqElwng0HNVaUp+5XPFS0UqoDULM55CcoCsJC1KGcVohY7SYI8AA9dQlveDpDPonsoikD/ZZTEb+fBFZRANmng+v88M/KdnndHfY2diRMSATUSNYgGkHKbRuTFzHBGwWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=snjSbfQw2N1i2sFUh1UwCY6rLbl2nMi7ZmOis7woW8c=;
 b=tYUrQifhnmYfzBwG9UP1jFJciCADLx1yu5eK7S8i0JY/FI8sxKjZoFliMhys9OtLjOzzha5xDNr0DhODfeOGicuekCvrf7La6GTErzacd/SXiz67Obwy6Tmhe6kR4gOReafBVloZ7Z6TpUKyK+4LGSI9gsFXgQvr/GzwvZ4846M=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by SJ0PR10MB5787.namprd10.prod.outlook.com (2603:10b6:a03:3dd::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5314.12; Tue, 7 Jun
 2022 17:02:13 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a%8]) with mapi id 15.20.5314.019; Tue, 7 Jun 2022
 17:02:13 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 13/30] video/readers/jpeg: Refuse to handle multiple
 start of streams
Date: Tue,  7 Jun 2022 19:01:22 +0200
Message-Id: <20220607170139.19968-13-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
References: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
Content-Type: text/plain
X-ClientProxiedBy: AS8P250CA0004.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:20b:330::9) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: df5c005e-42a4-4729-974c-08da48a777bb
X-MS-TrafficTypeDiagnostic: SJ0PR10MB5787:EE_
X-Microsoft-Antispam-PRVS: <SJ0PR10MB57873DCD9819DC45C7DD9A49E3A59@SJ0PR10MB5787.namprd10.prod.outlook.com>
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: Wsr5ILnWyY9j1CaBFRh/lcp8qWKZtt3DzIaGIV1mgijAXrYJL6XVsFsr39V/aaiW5iGj7Gi5mvXzGiacruSeerwAQd3gNi5HX8DMZZnKghIn5VYitthYJRGPXbq6VyQ38OXtBQZrkvX6Y7tFLjpu/zRGfKj39WcGNYhr5008wz4mO1/CAtgRZr/cHG/Suarygv4Qn+k/Lef3olYTPT6fUvwYV6gabNCorY+qNKbmdzRRQElG9ll9aQvKaeT57A8MqgBPjrzbNTpyMDqsdq/TcpVwIwaz2iq5UC4dOc7m7vieoszZmxyQFGp4PaqO/rfLKGPoehoUdANUFZep8zZYC5fJbyVmmXsNSCx6UJ5ponM1J/zGhIKnq7XQBWWsqb0HROIEVJvB1cAD9N2IvQSPxL6eAqJNwgJFtusAA+2sYYNe/UaqpEgGPzVv/uLOAQJh8RR+vGmapS778LxmbME4oRw0TtJdCsurm/E788tlVGgflyrWNFhsrgSUppnQneDtA/T2sAAv/Q6W+46Prj0xXN7fhm8Gf/8LbIO7Rs//DNoLpe9fHZPQVGrObw7lFIy8hShF3CEr70eTMiiGlHmEDnik6mOhBCkmV0rMSWSDxs5VLDm2Vgn9rIsYg1AnKkrMEbJKdqh/gBsJUPsztqZRkcsCXjIOlbtCfhCRNnwoUrD0Ltvu1wSMue5gscnfxNGcGUnTuMqbvCU/4y/+lxwbhA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(186003)(8936002)(8676002)(2906002)(36756003)(5660300002)(44832011)(38100700002)(38350700002)(66946007)(66476007)(66556008)(83380400001)(316002)(6666004)(86362001)(508600001)(6486002)(52116002)(6916009)(6506007)(6512007)(26005)(1076003)(2616005);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?jqxfVsq1oDxIlHOR4HdsMQD+khT+xYyXEc9UiPaJPeQcIXpSFoDWAMgGFtcu?=
 =?us-ascii?Q?B80ONCUaLDBDG3j6jjWfjFRGfMiHB3w3tPizLLGig72WmEfJSo/lROw6zKWM?=
 =?us-ascii?Q?9bPikVLD0Cu3GkWJBDNZ7NXVEVh1ngwejnSI2XYiplfHVQnitrQjXPQKtcUx?=
 =?us-ascii?Q?/eyvBh7KFvVDaBPz4WkZ8j5Rnvgtys0R5/YEfUkGjiISX4lDYPOKYyHPxX6y?=
 =?us-ascii?Q?mWAbBeTZokZKu0TVPRY2DPlGEXVLk7PYMWU6yZbE/L85YwoFs4dNZj7mamLO?=
 =?us-ascii?Q?XMTi9laMpYwqNVigQHmid4zGaXH9gD3ddUbntt26c0eqx0quB4fIKF2U1LGl?=
 =?us-ascii?Q?H1viJe8Tu+pGDFH+WMlBlOQJYeLPAQftRXIOXI0lIzK93E0JnI/lfoWeQct2?=
 =?us-ascii?Q?vlWHN+AAMXU2Op72IppP7HtnRHR6nSWbsGpqW+73H9c7y0FbvRNQHFk1RXho?=
 =?us-ascii?Q?qQQSHUqw7paeH+ycPxZ7z01dLSQ3e3o9It+AfwTx9cBhnwud8NG57JCerrRq?=
 =?us-ascii?Q?8T4Bgj7sB5VPu4AMx1Lgt9Y6pgVrfG1xnPwuTJ00uqli6/9/atFGhoyQQRsZ?=
 =?us-ascii?Q?QqwqnCZeFRfevo8WUffp0X9XHoMO6PUtmG53xylew9cxIVFW1TFZIZ8lFfbo?=
 =?us-ascii?Q?DZf3X+LgrJuoBXSOO4EPFYpN+j/yz/vTrKkqrIqnYVx9AU4CI5Q3kpq96FAO?=
 =?us-ascii?Q?3IGB3iPLijRFlRPF1/e+3KjqdR+xAngp1Rxn2XOPkLRWMqsPStnkTCSpGNgX?=
 =?us-ascii?Q?SPoFBQYm1id7xvJF9EqG9M6+PEnW/u9QJuf/jgBhhIKg8kLngcUa3LpjPrtJ?=
 =?us-ascii?Q?6i5sLmkVGONmRzaFWY6v//vyA4wMwJnqcNugFwvKoJDg0ACiTgUQMOGl/aWI?=
 =?us-ascii?Q?mjeyxChNR4xybUUnxqmZ4qSBIDcj4bOHDh57h5dwLRvrOtrVXO4JVayLdDOS?=
 =?us-ascii?Q?Uh6pSkwf/QsYDGBXvo8hhmPjBy/JZBqUMsU8H1BVJFDagr2m5asEUEVx0T3P?=
 =?us-ascii?Q?q2qlsTwxg5bamqWSI+6CdMoWb+fchJUM+aucLqPQlnHoyD2yYBkj1FxN6QsB?=
 =?us-ascii?Q?CrIg58slBb2O84Po0WWn/eGbJZPoq59pQXICYW6zsHr4uCTYB32Fp3MCoCzn?=
 =?us-ascii?Q?JQvu1so6rnP//6vhSphOsNq1kxgYPT8qthdomAIv07PA73rEUHa+9/Xr+sky?=
 =?us-ascii?Q?KlEbuaIN0ijc9IfyEybaO+MB9M2uvUrFDto0C4zkHfVhnLnD2S5aYvQ69MOg?=
 =?us-ascii?Q?tk7LVjyjbat/PkcxUj+fPqKmRV/Uyc+CndAsW9v/A/elsg9NtZlTbF1lfK/m?=
 =?us-ascii?Q?MR2qDNCb57onmNxGzQP0UEzzey22+iHgQ+5uk2Wtp+lbtmvQ5NCVCtvITEzm?=
 =?us-ascii?Q?rD5zLQsKFTwoOXK2ehNPyi0E2krPbQejL0hQcIVOmb/wyc4Xg8NMZVXRA0zi?=
 =?us-ascii?Q?qD052f8kBRElURHCDSyySk/xMRwd9CjQRYNjosqXUm8tStcZzHFYMMnlEzFZ?=
 =?us-ascii?Q?0WudzmFNmiWgKxFxw0Olv4MtJ9WRcNCINnPUfZAM/5WE26OaY9KYRq+PLKgh?=
 =?us-ascii?Q?ghsbk6p3DZ5VaxFqFrTsATIt2+lgPTXGWK30gUkIaj/8bbrS5FRMFC+qjRg4?=
 =?us-ascii?Q?PWiS4ThK0EcidEmHlC/KRMqxvHum1sN3Nc7Ia2nIeBrllQZhouz4EkEwwRmS?=
 =?us-ascii?Q?t1X5ZBIZonmSGKeQ6sNuhgEWMI7TU7wFz659dRaasAiZESv/eUa3sJpe9OLy?=
 =?us-ascii?Q?gGh01d+jsb6+NJjXaguFkK98JhtPKNc=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: df5c005e-42a4-4729-974c-08da48a777bb
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Jun 2022 17:02:13.3273 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Cukv2kdetRry6q5FLzK3onkII+wnhUXivfRHwJ3Iy2FuDip44wIrWVRsPQSyXKDyzK8Cx49Yd3byqWJsHd+kAQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR10MB5787
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.517, 18.0.874
 definitions=2022-06-07_07:2022-06-07,
 2022-06-07 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 bulkscore=0 spamscore=0
 phishscore=0 mlxscore=0 adultscore=0 suspectscore=0 mlxlogscore=999
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2204290000
 definitions=main-2206070070
X-Proofpoint-GUID: TXYqDRQuBwVkYVx2SL_lpKiCE4SMF3OU
X-Proofpoint-ORIG-GUID: TXYqDRQuBwVkYVx2SL_lpKiCE4SMF3OU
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
X-List-Received-Date: Tue, 07 Jun 2022 17:02:24 -0000

From: Daniel Axtens <dja@axtens.net>

An invalid file could contain multiple start of stream blocks, which
would cause us to reallocate and leak our bitmap. Refuse to handle
multiple start of streams.

Additionally, fix a grub_error() call formatting.

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/video/readers/jpeg.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/grub-core/video/readers/jpeg.c b/grub-core/video/readers/jpeg.c
index 2284a6c06..579bbe8a4 100644
--- a/grub-core/video/readers/jpeg.c
+++ b/grub-core/video/readers/jpeg.c
@@ -683,6 +683,9 @@ grub_jpeg_decode_sos (struct grub_jpeg_data *data)
   if (data->file->offset != data_offset)
     return grub_error (GRUB_ERR_BAD_FILE_TYPE, "jpeg: extra byte in sos");
 
+  if (*data->bitmap)
+    return grub_error (GRUB_ERR_BAD_FILE_TYPE, "jpeg: too many start of scan blocks");
+
   if (grub_video_bitmap_create (data->bitmap, data->image_width,
 				data->image_height,
 				GRUB_VIDEO_BLIT_FORMAT_RGB_888))
@@ -705,8 +708,8 @@ grub_jpeg_decode_data (struct grub_jpeg_data *data)
   nc1 = (data->image_width + hb - 1)  >> (3 + data->log_hs);
 
   if (data->bitmap_ptr == NULL)
-    return grub_error(GRUB_ERR_BAD_FILE_TYPE,
-		      "jpeg: attempted to decode data before start of stream");
+    return grub_error (GRUB_ERR_BAD_FILE_TYPE,
+		       "jpeg: attempted to decode data before start of stream");
 
   for (; data->r1 < nr1 && (!data->dri || rst);
        data->r1++, data->bitmap_ptr += (vb * data->image_width - hb * nc1) * 3)
-- 
2.11.0


