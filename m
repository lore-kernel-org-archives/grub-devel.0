Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nycbH-0007sZ-Vn
	for mharc-grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37402)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycb2-0007fR-Pq
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:24 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:64764)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycay-0005R3-6D
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:24 -0400
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 257F90dR018341
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2021-07-09;
 bh=b2GChM+Wtdty2xNn1Su5ILkmyBd+Ynm0k3xHIv6NC9w=;
 b=IDgNnnqLAz6Qvwj+kx3C1oNF67fiS8qpNIHpdLSCr6bzaJGDSAtX5Q4V0QsSCDcyXpHa
 qlDmwQZ5MejFIYukgV4ZxW9g6cNJ4wK+lrDYcBjp5PZ6s8CV2wYqx+CdaDBXDETH/sR4
 PCOGw6sKDib72bpxzkPdiEdaA9KuGyepOpbWy1yCSf/5PMxIycASvLGpGRC1yWB/k4dH
 cLWLOoIfwT2Sq7OGuE25ukrKlgDQwnQ3GIZgeCA/1t69Y1mgZCY0eLM4ibVf25lqoF7K
 CPZ5jx74tE6ocSeZ4fftaSCVHJJP4Eq0o0tuNRJNgqD5zDaBGkIMresfbUU2dpnuqqVY hQ== 
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3gfyeke9sx-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:17 +0000
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 257H0RFj012607
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:14 GMT
Received: from nam11-co1-obe.outbound.protection.outlook.com
 (mail-co1nam11lp2170.outbound.protection.outlook.com [104.47.56.170])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com with ESMTP id
 3gfwu2pxym-2
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:14 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=HbHv/cfpTgHP/k8e/KZRfvucOfFkSjydEoZ9NEEbgHMs/9+XJUJ5/gYLTwoGWBMc9VxBNd/ZmGio/hx1ftrXqZpQR19wPHRIl3olIuRGYEVBelAKn2YdOLc/1tJ1dJPhXOgaMfxGUq21LQeh+bokza47jaMqgfxlTDqBO5s+f2qqu99t5++LZ1D38m8nYy/iriuhufoV1u6bl0gZwrbQz7UBzrNasbQEClsUs5n0Yn1Drs7EZLHs3Bdx3lHe0vwDxQQDJDWazByAQXtCa8Gic7APm+U2Gs/EoJFEjuxTxdMN8aMVaZfHiC2R+Q9qZug0z2W72jn1kiqNU/wEZ6VaTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=b2GChM+Wtdty2xNn1Su5ILkmyBd+Ynm0k3xHIv6NC9w=;
 b=U9ssq+EHD7W1EP9xD4ys6l4t2osg77WTrL5A8JlAWIMvNLcAlv92d+e1V2S0rzBMMOXiONg6mLhvG8B5R+BcxKrbnH+8RCeB1ObfqPbmDWbR1Zbn2CGWB3r8ZeqknG0X3gPB8BY0C5vxcOrMnu37g8RaVXzlSvXbx9AunWlbHC/AeqIfgY0EfI1kCwtubscwyzX76jmSJ7dePgVj/hqbKoZFjw5YwBaUPxHgnJsCN8YQPJDoTI/Ih2g5xu+LuIc+nOtPU115Y6TvB6fmFUb9GA1Na5bpX9Jf7awOcWRrXmwE1Kr/33owgbd7DaWJXBX4OWgoNQHq1jIPByRwSZL1zw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=b2GChM+Wtdty2xNn1Su5ILkmyBd+Ynm0k3xHIv6NC9w=;
 b=J4SzNd9zqYhdnDSSqNwkdJbz3ZjQ0KWks1Sax+ADZX6jZ9M/Cdg8/FRvE90oLmZyaA1ThuSWY0CX7c1h9gUMZvNzigyqPklwKw/st+rziKP+J1Ui3ChbcwTy3g6ZKcdyjk1L4abV5YW0j0VdGSEfps41ADOXezgFGLc8IAYvbNU=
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
Subject: [SECURITY PATCH 12/30] video/readers/jpeg: Do not reallocate a given
 huff table
Date: Tue,  7 Jun 2022 19:01:21 +0200
Message-Id: <20220607170139.19968-12-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
References: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
Content-Type: text/plain
X-ClientProxiedBy: AS8P250CA0004.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:20b:330::9) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: ba22bd19-8b45-4e37-b5d3-08da48a77733
X-MS-TrafficTypeDiagnostic: SJ0PR10MB5787:EE_
X-Microsoft-Antispam-PRVS: <SJ0PR10MB57871271A05A6D0247B5F3D9E3A59@SJ0PR10MB5787.namprd10.prod.outlook.com>
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: it82wkCb98w1jygHXIbUd4VB9KqG8HYh6OV4oYDYe80vvFWglzlx4Aunmp0I3SVVU4TC6IU7m4ttNkvH5qhZSV/Fd+QK1fe1XnyzAcik9uhuuEeeoE4OsPi2Y+Ycx+7kuzkrt7z975hFPm+1QuhwU93dNvxOMgyEhUE1DmbFmiUf9NB5WD/xBMlUx5gtXQgj8ob8cFuJf8WjFjeyou/JBS6MJ2son/TPZMNIx8FHen3IkbID8Y2BE2y3VeNsU/Zv5v9pzb3HIll7RLfnq8ULmxuKYq1T5xsAdoB4ze9EDvbmQjEzcIjCR5zu3WKaBvojvFl4VRRpKXPzBgqI/Nx69uHTRtar7xgDkMaBiGEBcXIZ1/SsEz12CUrssxkeF6Gyq5GIw1sdKBuB5F4cQlfGWauwqK3ormjMBHK4+SYKvsv/RosRG2K9v1Y88+2YOZYzkhznYAdMX2KW43Ok4wGzZ53WZTGs2k+MqFa5Q5rRFlocNGpMO7OSJNKpj8BAwFEuEON5+puo6AGm7tglZWdPtpuw0n5NehDiDbh3t9DoVUnDrBqw9QTzvmFMNBu71XiKz6kPXNI17FGAee7OjnzI3lCnv9sOXzcCBJdhDC+eC7snWAdgD+k5Ip2K6aqJGzCerhFYYtmAQ5h6Noh2ABtSUxh85/nO52QAybczfIHVCiA+De8LqWAGU9X2Ng823ILqM+plrE7MMhGDHIkJgSZhwA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(186003)(4744005)(8936002)(8676002)(2906002)(36756003)(5660300002)(44832011)(38100700002)(38350700002)(66946007)(66476007)(66556008)(316002)(6666004)(86362001)(508600001)(6486002)(52116002)(6916009)(6506007)(6512007)(26005)(1076003)(2616005);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?FgYlvANys+xDAYAuuOY6unBbCLA0ZH7pYHwmmBxRPlD2wdDTpn/3RVqRKm4B?=
 =?us-ascii?Q?kvZdMlRvWhx65WV1gIqbnnBYTlUEkx9pRMrBuIC2Tp5DR0NeCfIFUVA0u2+9?=
 =?us-ascii?Q?Uf3aRbaKjc+/RrgGAC13bRp6N5ApIAScK1og6+M3nUvRZ86kk3fWW64hMtcq?=
 =?us-ascii?Q?8+806Sa/iq/Pc/wtsWl9TSjotyzhGMKq9N8knOBzGY+sh4CW6o5bv2P8m6AK?=
 =?us-ascii?Q?YVG1KczMQlHdfKhuEsg4aJx3Ti6q6VEGPKQ15wq7QorBoXMv6ze7qqtNkId6?=
 =?us-ascii?Q?cIguMAY4coLN7rCmsNHoJkrNDRIsWtY6e9jpJhhO3QDNtNocAdK6qlYkY+/q?=
 =?us-ascii?Q?wedS0vx5DXndgmePz7iq8pMbqoO8dy9D4aTv4oNatw2162XVPLyejLG9kiOT?=
 =?us-ascii?Q?qDUwZ+j1q1T//tew40FH4VwDbWGVz3S3li2GSi9ZBbImwRWRny5dnjYSS+q0?=
 =?us-ascii?Q?ZvW01D1p7KPOa/pVKYpsMxAS43PhQxrhmt/iqjbL6fLeIb6amNGfgPN+xYyK?=
 =?us-ascii?Q?vfBWXl/ewG8NfxRB9z8gtzF3SxjU6p5c3CMYweK/yjjmNcGMV0gvrVzG15bv?=
 =?us-ascii?Q?84sH+kmoZpx2tCm3cttCJppzRCEmO3ZW1H+jv7TettYn7zcefc+HCM2l+TBO?=
 =?us-ascii?Q?uhmFlE6+Ksu4KoYYdGrksEHeOVR5f6I4yz6NFLFDvwBY/IkXaVvTMLMNMw4t?=
 =?us-ascii?Q?N26FX+l2R/VOasq1hV6HnXJHsxDTq1w7p3kDSes2hSbxRFUOFGYK4VeDfrnc?=
 =?us-ascii?Q?WS3h0g9m7P4WzEKzATixIvlcUTD9PsSkwMvgIMqZqK64TJlXySzpbqWWgIqc?=
 =?us-ascii?Q?aT4WHu0LE+PHw+Gl3LqXctdnl6apI2DTCBz/pw2KFeeXFenYie5kaT6WiGtt?=
 =?us-ascii?Q?XT8bIndfYB81cPkkyQ5FBVDomsqyE+Nk4tlDsfDeOGJWoRgjoG+11qg1i93J?=
 =?us-ascii?Q?ix8PTiAnWG7PebHeze/uickQAWzX1DdJzCXMNInpo7NtSzIX2OosNSjT1W8F?=
 =?us-ascii?Q?MTdKWYZJ4vfv8GqqpZS6Def4W4dOrKBIIzz9Vjp1LFzMPLYwfcDjnch89tQK?=
 =?us-ascii?Q?5DS6dtxUB4xXkauUIbWtyM0/zUd/hRGxAmMSMpKkz/11bGlvHGqb2aBdUVLA?=
 =?us-ascii?Q?fzhG5uaCUTbr419LE/vswxcIelyOaMfwcL3u2Q4QAAK0EFr0GOnPyC8tAWjy?=
 =?us-ascii?Q?98eYu1d4AkYvlu02VmpWDGN+Hjm2mgOIDN/bQMjjNXOylZ0Htw9wpfa3S4Ug?=
 =?us-ascii?Q?kqwEWr1ja+I9qcm4Lqm6qynfoHdKhBB75MpRvdTHq+yaxfirBqReSkr5s0Oy?=
 =?us-ascii?Q?MpnXCzd3XOIWsP+GQA9nLdZs3sosIi28adpGv/8ta1P31d/1xIRZgs292GCg?=
 =?us-ascii?Q?3htBWBpbIvntZA6DUdwfsLS4fKTBHpfhzAGaypznlWP1RJmRvWL9HEaaiJdO?=
 =?us-ascii?Q?whCyimHAo5dqTPcY7szTx5F4WH0ofU13wtcENkIowjPhGI855fy417pTynY8?=
 =?us-ascii?Q?r3cfzqKxgdaBfD2w5rdNXnLCRu0bL8LZkB9X/bwDE+p7mL5DHhr3oBGrKtIU?=
 =?us-ascii?Q?2LaxaUXeCR/S38VRyLqy41jEPnfr/CuDEVrXk1FI5AyXKNYJBvrv7WK71S7D?=
 =?us-ascii?Q?VuFpy4U7G29lWQTeRRaaUxx/ZKBoapvdAgDqdFdQSDBrNsfmBd+xSfN+14JE?=
 =?us-ascii?Q?onrDoPvalMyP2hKAd0hVofFIPbZ9VoPckIChjkaXdpiSfUcPBl3jUk8n3Ucz?=
 =?us-ascii?Q?wBMgbDiPNWgKZhvJ4+VLmtR9iiPu27M=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ba22bd19-8b45-4e37-b5d3-08da48a77733
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Jun 2022 17:02:12.5305 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vEZnsBoNI5mlchtM5BjMJI8O3pXGMpq8U8Mg6CCnRRudt6uOXuk86EQzxE7jJLhJZipq1HTl2ftmwxd2qUwHYw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR10MB5787
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.517, 18.0.874
 definitions=2022-06-07_07:2022-06-07,
 2022-06-07 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 bulkscore=0 spamscore=0
 phishscore=0 mlxscore=0 adultscore=0 suspectscore=0 mlxlogscore=999
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2204290000
 definitions=main-2206070070
X-Proofpoint-GUID: fxpIb7Hs8x5DvFAugKXHMfMDvjX9_tHj
X-Proofpoint-ORIG-GUID: fxpIb7Hs8x5DvFAugKXHMfMDvjX9_tHj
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

Fix a memory leak where an invalid file could cause us to reallocate
memory for a huffman table we had already allocated memory for.

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/video/readers/jpeg.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/grub-core/video/readers/jpeg.c b/grub-core/video/readers/jpeg.c
index 806c56c78..2284a6c06 100644
--- a/grub-core/video/readers/jpeg.c
+++ b/grub-core/video/readers/jpeg.c
@@ -251,6 +251,9 @@ grub_jpeg_decode_huff_table (struct grub_jpeg_data *data)
 	n += count[i];
 
       id += ac * 2;
+      if (data->huff_value[id] != NULL)
+	return grub_error (GRUB_ERR_BAD_FILE_TYPE,
+			   "jpeg: attempt to reallocate huffman table");
       data->huff_value[id] = grub_malloc (n);
       if (grub_errno)
 	return grub_errno;
-- 
2.11.0


