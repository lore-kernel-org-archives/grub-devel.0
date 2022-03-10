Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nSSLA-0005H4-JC
	for mharc-grub-devel@gnu.org; Thu, 10 Mar 2022 18:37:04 -0500
Received: from eggs.gnu.org ([209.51.188.92]:36592)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nSSL8-0005A8-BL
 for grub-devel@gnu.org; Thu, 10 Mar 2022 18:37:02 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:50112)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nSSL6-0006kS-J3
 for grub-devel@gnu.org; Thu, 10 Mar 2022 18:37:02 -0500
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.1.2/8.16.1.2) with SMTP id 22AMxUh8011398; 
 Thu, 10 Mar 2022 23:36:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2021-07-09;
 bh=bMZKrensnGMzwo9jSUp/DBbCY1uTAB4Su9UNQYF1maQ=;
 b=Zoye6i7ucbyF3rktLW/BVMfH30oYAMKLaf2YfYmfFk50Fg4ltMKuOchTGO/19NGOTVKb
 DXvCbQzptK849tOu0T02JriAtF/hP06PEMAbGsq9qiNNwsXMz80ZiN2yRQhv0Mn9oun4
 kzEH4b9JIJv+JEyZnBU2nZK5SvAOceAhevLEfypGdOVSnf+51/L5G+x/NHz3mKv+u0vq
 xW33NaqN/VS8zai7ROVdl+HflBFwh/Swt3XLwvOmPSHUTT+O8IRkICaidv0t24Y1xz8T
 uJEE2nmdK7/GmNZk+gU84BmdhKVZWTI65mddi5W2RZMKsSWLgaVntHnlLPJa21cjbesZ 5w== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
 by mx0b-00069f02.pphosted.com with ESMTP id 3ekxf0xssy-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 10 Mar 2022 23:36:58 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
 by userp3030.oracle.com (8.16.1.2/8.16.1.2) with SMTP id 22ANQgvb123307;
 Thu, 10 Mar 2022 23:36:57 GMT
Received: from nam02-dm3-obe.outbound.protection.outlook.com
 (mail-dm3nam07lp2049.outbound.protection.outlook.com [104.47.56.49])
 by userp3030.oracle.com with ESMTP id 3ekvyx4f28-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 10 Mar 2022 23:36:57 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=baNpWduLpg4usi5PTu+mAcyKQ08df0P2MyEPVQES0hVxz0b2etZDFFt3JMrphYlJc5b588f21xJLgUWFdmmr/ox2jf3kWdWf6t31/X0G79LKzvFg97vQjqJc9PiYGcgIH2RaCibT1aGqV1F5IdGRQnuP0PlWZmJJTURL9wNh+6rVp7W2jnSO5VgM14dpd0wJP+cU5Y8I+w90HTRhVerQWQFF8qMrdzLDOfggzfdCvscWaiBrSuZf1hmx5XRG8BDZwT6FOxPttbLlpfieWP91jU5id6GUXtts+UmYDaw/d3+5wPShgdS+NXuLmvwwIjyUUBonDsYWhAPw84OjhbPWuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bMZKrensnGMzwo9jSUp/DBbCY1uTAB4Su9UNQYF1maQ=;
 b=GpVRkHxI8Gcbk0xX25mLql1aH03xiHf5dRRjJ509JeovGTgHUKQxxT4MFVw+qvSVdTGcI3N5dWluFRoDyqTAaQ1DjLaS2aZY+e66cNvr5VZuQ0h5pzbVYiJ+168gIgketxzUe2O68/YlD1q9kLOO2JVlH/FjXW+ZJoW5ErV+I2e1ryrTGWAAmCCvpzoynINLOr0lei/7zhGgMUaEzZ8VWdiANsXTa+Uni59glhVZ73oY9WGGR+9IzV3BG6LmSRqJON99HTJoMZMogXXItaSwdeIfTIgRAJ+b8LMz0IvIxUkYZJIwSeB5YcIjMgKOftSUJuwOg3rJ2Jlf9079z+2QYQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bMZKrensnGMzwo9jSUp/DBbCY1uTAB4Su9UNQYF1maQ=;
 b=cVLnekDMiTrrGhlwH7eM8IDUi0c/YJ801N56LklrH0dS5h8QKJLgJONfBfMMjWLFqJHPwHOsz0EEg4NMFO4Gy3ezHhuG487WscSAlPEOT/avCedvMJs8fUbcc4LxK80QjbqVlZZJRnSeJQjoFcli/p4sWVMlpFFNFkXJjFJw2qk=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by SJ0PR10MB4607.namprd10.prod.outlook.com (2603:10b6:a03:2dc::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5061.22; Thu, 10 Mar
 2022 23:36:55 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::2934:d61e:32ea:5152]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::2934:d61e:32ea:5152%9]) with mapi id 15.20.5038.029; Thu, 10 Mar 2022
 23:36:55 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Cc: development@efficientek.com, rharwood@redhat.com
Subject: [PATCH 6/6] INSTALL: Add more cross-compiling Debian packages
Date: Fri, 11 Mar 2022 00:36:00 +0100
Message-Id: <20220310233600.25910-7-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20220310233600.25910-1-daniel.kiper@oracle.com>
References: <20220310233600.25910-1-daniel.kiper@oracle.com>
Content-Type: text/plain
X-ClientProxiedBy: FR3P281CA0002.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:1d::12) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 97b52421-fc88-4fe9-4bb2-08da02eedc6a
X-MS-TrafficTypeDiagnostic: SJ0PR10MB4607:EE_
X-Microsoft-Antispam-PRVS: <SJ0PR10MB460765BE4917C0B978901632E30B9@SJ0PR10MB4607.namprd10.prod.outlook.com>
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 3/W+KKIWGU8zfQ9794HQI5UWQJK0MTVIJZGdKpB00OoYXNaeVhBhH8CpzrQiERW6+1lmPTuV184HcRTx/rMxDfLCjgau/h+ygM8bUKjUkObPC8Nk3Yv7cp7AxZ/Yg5wJJTnDUuHhXInTSBJIuGvPIxULYPrDJ2dFDkbBLWSMIHTJbludesKJ6y0G5FU3ZmL07pBRIE5V2xnb4xlAFtjWKTQWkHTj8JtYloXMLBNwiohyFasrZHepgRDSPJxvZGfosGvsXOrKuEsb74mnWodf8B9NzNd9xMZXCS8SWKHQFQZWVBSL3w7VrMrhNv+ZLSZECdVN8y5E7Vr7/ewxe28sh+3zpFinckGHZV3PWz0NWbPRFVRes8TAfC1CUfWb9VnwxaSLKtqtstAhWXHF9Rxrt5h+wx04d0DoLFe8AxU8sQWsoMI9JK/9VdeAISdvYF4TvxGuFuBaaWFHiYHvLcFXmAbip8faepmCM/CMv/p67Yfrpnt+ufRV8f3d8U3dVBBGOTvAqVNYX9F8bpgapEiqMRgbwjZ0SMXLvC78IFc760STWpzFO+w1Dl6O4pj73vGZIef04A0K595uynFTobvtH9AvvIfozy67anIpb7LJI3mAyL1kovWi7FkmnHogvzoMQnK94+gnXZ1egEIz9YGrhcyH8GpS7WGsjs4/Iq2roKmuVI0Pty7wDK21Y0cFQF3M9JRDtIznK9liCDDTsK6Q3w==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(2616005)(508600001)(38100700002)(38350700002)(83380400001)(8936002)(86362001)(52116002)(6916009)(4744005)(44832011)(2906002)(6512007)(36756003)(5660300002)(6506007)(316002)(66476007)(66556008)(66946007)(186003)(4326008)(6486002)(6666004)(8676002)(1076003)(26005);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?vPFKi60RlN0zLbbBoGqfpejwpiugOp2yHptQZruISLGXC063lclQcXJpoY+c?=
 =?us-ascii?Q?Kg6ABisHAUjv0tRsB25T4kqhghFUhUhRBZ8KfHh9s6MuGEx0OwvYsOViu1Rm?=
 =?us-ascii?Q?UXrSood5DLJ70MrALD6zL1T4VnjXCV1IpMsFo15z1io7TA6xuyOdxHcqxM8u?=
 =?us-ascii?Q?c05lAp+luAWAqddbOpfxu/bVdUAXKxZgjmxYYYslvuAF/Wn9fWyiQXvnuC5I?=
 =?us-ascii?Q?itDhufKwgRtePfY/oLyMsPfk91P1hlOkJwESXJvc2VOLeR8lN0mnpZpsuDHx?=
 =?us-ascii?Q?9LYqQgYr6M6fMK0l+P/jnjdHxFlqfVkxDSgzMLvxSqMws9MSrZW+AOG826T7?=
 =?us-ascii?Q?svN6CptWJhDjkE8Qjby+injr+5k9I3GLsqJ1gcnGOrZ0+EA4RW3byVtfjRqL?=
 =?us-ascii?Q?FaPhhjEzR/gEqnVGU3UkYxgrt9tRiLY25x6FndKiLeYUvAcS9EaGPYSeK/lI?=
 =?us-ascii?Q?YJ3979/gi/bPB0V8FlCA2NMLmc+Heo4uQZMZAVFewjRnoLIsehOHJG9yBywA?=
 =?us-ascii?Q?CGNZVcVHSh5AvaJizt9ypIS5ARJ6hkHpPSbLOpPWrPSlTQWSDciqVjVbd1Ck?=
 =?us-ascii?Q?XMfAJb2MkbfGMf9ZbbkI/v53hhGZcjXsJOGk1eqgY/saEhmSsTIMOwGc6H3u?=
 =?us-ascii?Q?6tSksY/yRkz/3PgaLZYgf2vsNzsFwgKDMhkQrR/w9qunmjLYcDoy6FXm281Y?=
 =?us-ascii?Q?2Bmo6ybv4VOdtwDVWqaclbw6VUxZ1PcvMwxRzdM3/pX0StmEtHgP2kyoipEu?=
 =?us-ascii?Q?GP6xMCpZFcgPzeKmjKAFgg/siov5M1U9MSDemRaN94xYPaFNDnn+vgJRauFq?=
 =?us-ascii?Q?GrPlD3nERmKa9omSgObnLKNQhh/aypC6iAiUBvZSsAIJdbWBi4QYxqARlb3g?=
 =?us-ascii?Q?p/B515JWxf7mMGaVwizmD85vfjttHgzANaDUuzFLnkEQJUHOvp7w6OGWWY60?=
 =?us-ascii?Q?K2ybDh49qiYpFdtlmBYjJFDzNG0Pa+Bjq5K83uWdl82pdLWZ6Ao96bWfoSfx?=
 =?us-ascii?Q?iSN+JcwpfGF2Y1u+IojEvKlewTYFTmlgfNokP1RL6sFzymYygClr+wvQ+0OA?=
 =?us-ascii?Q?oRA3m4jQdpRxCLPex9LRjJPiR425y1OR8W25NqAd3q7etI/8SS3lWfL/51Ju?=
 =?us-ascii?Q?xMEu0oKYmW42bLA8TjYHwrJ6oeLD7nOeQ0imw3U8CHcnnmbDzyBtMcdQklcc?=
 =?us-ascii?Q?LGfJKDOHHsVZvMNMdt9G/sewzXDw64knzV40aB3Q2K+ExHUlJ6x0nj2b1NL4?=
 =?us-ascii?Q?byFILZEc63jEPkOwH12U8QP+hZZRZe03lKPruZolCAvoP8pAH5tuIOFx1mov?=
 =?us-ascii?Q?tG58CTqA/AN4KUhuMnFuEtSkGPWmhLrFJzkyB/uwNQzI39zZSR/kcKxPrKus?=
 =?us-ascii?Q?Pep7fOW8UsgcjuXTlAuK17D41pFIkL9J0+j37xXkgkFRIi7FKXSTOeO1dS6d?=
 =?us-ascii?Q?8zTWKfQsXYi1xPRfEsmHVgr6nwbLP7Jx?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 97b52421-fc88-4fe9-4bb2-08da02eedc6a
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Mar 2022 23:36:55.2427 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YCBfq/jLSpts/ALsx2XaYM/4dVwT2QRJUWaGtUVznP2pTtY2t0628oh/xw3tK6aNZvXgNeDYdPGrNB4fsMh79w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR10MB4607
X-Proofpoint-Virus-Version: vendor=nai engine=6300 definitions=10282
 signatures=692556
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 mlxscore=0
 suspectscore=0 bulkscore=0 mlxlogscore=999 adultscore=0 spamscore=0
 phishscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2202240000 definitions=main-2203100117
X-Proofpoint-ORIG-GUID: OhbFoQVYKlSvAaRDcMSnCERwauudSb1l
X-Proofpoint-GUID: OhbFoQVYKlSvAaRDcMSnCERwauudSb1l
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-List-Received-Date: Thu, 10 Mar 2022 23:37:02 -0000

The mingw-w64-tools is especially important because with out it some
Windows builds may fail due to lack of proper pkg-config.

Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 INSTALL | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/INSTALL b/INSTALL
index a64f63723..aff44f75c 100644
--- a/INSTALL
+++ b/INSTALL
@@ -52,7 +52,8 @@ need the following.
 
 Your distro may package cross-compiling toolchains such as the following
 incomplete list on Debian: gcc-aarch64-linux-gnu, gcc-arm-linux-gnueabihf,
-gcc-mipsel-linux-gnu, and mingw-w64.
+gcc-mips-linux-gnu, gcc-mipsel-linux-gnu, gcc-powerpc64-linux-gnu,
+gcc-riscv64-linux-gnu, gcc-sparc64-linux-gnu, mingw-w64 and mingw-w64-tools.
 
 More cross compiling toolchains can be found at the following trusted sites:
 
-- 
2.11.0


