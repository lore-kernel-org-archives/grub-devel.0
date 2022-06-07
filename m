Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nycbe-0008Cs-Pm
	for mharc-grub-devel@gnu.org; Tue, 07 Jun 2022 13:03:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37672)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycbF-0007pb-Va
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:38 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:5428)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycb8-0005RS-Kt
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:37 -0400
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 257F90dT018341
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2021-07-09;
 bh=hcWZj7PcNWHWnRZb/k5vcHGJIeqBvnPM0J1bjhmYJA4=;
 b=u7BmJPrSqlwSXuOo74NdiWUTbKJGv1Y4FMAHYWvBUSMMPBgoE3csni3I4ZaeRZJFBRJX
 a1SZ4IiwBwa+Nv3rddGQiVnHJoC9drlt47dFtVZ71Yj+NwGEdaqv1qgJojdxhQocVqWB
 kFFNK4vmlPITQprOd0LL6tD94QY7QkrCccJkbKdYnQC2Ux+ZZYJ5Rp/EiqkLcNbzloz5
 5Nl6/dCzJvcyM9jXx1JK7OUjEt6GYVkAjHHR8rnk9cNBxwxXWE0GI1pkGlKo7RWweWY5
 Nt9PDZpguPcHzn4UxWrsDWF4657pV3fE0T/flBJwdbH1b7hkjwC7pWa605HNw+FJQGi2 dA== 
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3gfyeke9t6-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:19 +0000
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 257H1uf1026744
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:18 GMT
Received: from nam10-bn7-obe.outbound.protection.outlook.com
 (mail-bn7nam10lp2107.outbound.protection.outlook.com [104.47.70.107])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com with ESMTP id
 3gfwu37x86-3
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:18 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=hGkxCYqzhqmyuhDkOVbHBRK4+ubwpv8iAjTq9jFhsk979WgrtGp0v95EzGGmwqbObpWSxFr193os0PiLWA6CwvRRjDOEi50kmgRK82StQdNqmHPXBiiRYSFIWCjdidgfX9eJfZNyaAXWH+5k5ElsXQddHWac6PCayjyRqUFBGL5o+H4QjsWSuBmA9Kt3RNYiJTc5pQd4q5UBIudrHK+gAC9yys5GpjgbutOY0xHPyOtiSBwBN6zg9iif/mSWhKmb4Op74I93bWux5k78re/SAJwQzpnrZb6r8CzAjRsidW6TCT+Td15Ah0k70pLdA8pnmtLFr/IWRjJ0FF0bZ4QecA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hcWZj7PcNWHWnRZb/k5vcHGJIeqBvnPM0J1bjhmYJA4=;
 b=jQYYf9y9JhJt4OzM0bZZaO3U0UIz981iQE/JczvArW7Q0rW0lpyTNIDS8jzSQow2a4GbVJL7tnSrXUcbHM6itQ2sKa+uDg1Z90Lk5pfI7Jz+JOxHzIQGIZCLqLvPx07UgHbxMFg21YJi74y+HGqo2tuIwKs1zsIIMKy+pXu6rzcR09i/XedMm14iY9UHFn70kkEDKscsAKtnyiyIs8lDcSCnU2Byu0oVP+AaM08MpR2lc/x/GIGY51ihLZCm4yJpPIUQPqI5a2eXB6duAUxOuTH7lHDBXoMl+uNKNo8JAn2WXqTMN0SDQ/Y24BuzebhgpfwEh4sG0Bz0magmubIMLQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hcWZj7PcNWHWnRZb/k5vcHGJIeqBvnPM0J1bjhmYJA4=;
 b=jxd+uSkY6ZAyy+m3Dbdw3XDUJYCFJjagggGJ7SJBtsUkNtrWKuq0s4CBymGrY8vsvYq/Dlhk3/n4hSy9GxjES8w2fZQKOvmyBAlwjaWVvdeiaziJR+IHcdLRIcKR52H5dWdmIbsgj3qMEVt3qIAuZmAUzvE80BXNj32T6MwPnKk=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by BY5PR10MB4020.namprd10.prod.outlook.com (2603:10b6:a03:1b5::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5314.15; Tue, 7 Jun
 2022 17:02:09 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a%8]) with mapi id 15.20.5314.019; Tue, 7 Jun 2022
 17:02:08 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 08/30] video/readers/png: Drop greyscale support to
 fix heap out-of-bounds write
Date: Tue,  7 Jun 2022 19:01:17 +0200
Message-Id: <20220607170139.19968-8-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
References: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
Content-Type: text/plain
X-ClientProxiedBy: AS8P250CA0004.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:20b:330::9) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 94f82a2a-334a-4765-28dc-08da48a77511
X-MS-TrafficTypeDiagnostic: BY5PR10MB4020:EE_
X-Microsoft-Antispam-PRVS: <BY5PR10MB402026985B76012FBEF68837E3A59@BY5PR10MB4020.namprd10.prod.outlook.com>
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: uqOn5G2GHucnZ5oKgdPSaNO9oFLJDzWVf6+zAhYFaTrnKLczcFj9nMM+F4W7n1eeC4U94O3Gu4+BHc6wwNAo0uZzNiAh+JQzZC5sf4yzfWWLrYCz7uyChMqIFJugkmP3ZJzzOI5o5pyGwv6KmuCFx2ki80yhsk2aqfck3CdQii9mjMxVnrrR3qHeNGX9cNwWJ9lC8jpKOQeaYw5nHYIqs0VdKxGSBytnIPqTuC/WLP59G/8g7wlNZ6gJ7DRyZaDDsZ+zSBbvOXzol1dLUOjSIdpOd21VV7S0OIe+pnH2gy2Jd1O2DXfwbgzJNlDL+OpZiVLQGz/joE8RBJdSbi+yEeuZJQq/ji8ae7l48/hbOeu9LkJheFn2AU5yFOhAmgLFCSmBg4yMDKIJIy0OxgVaaZzuSxgi/6XqulHjOMXJU0rIIhICRQQLm8mZFCWF/jIMiv2Q6o30QRQ3gt2PmvYL0S1yPvMy0V99AmWsm+tYuzzhhm8pivr5VpqviqlZEQ6tF0tAMJ4kGc5ARdcXve1oE06QqPr2xKUE+QBsXQ1gVfcFcqpT8BpXObjdpetvx4i/FYBts0YrMpj9umi0YFDWHY6ueBWCwgArYMe0hARYFkzgs8+Aug3a1WsnXI53QCECJJNtdp5Zri0tolz3O9zilct8VdqirlGtLBRudvtCpaqwGMnfIGwOgvtREs6MmyyRN7gVwFYb4RdqWYn7egJmhw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(38350700002)(66476007)(2616005)(2906002)(38100700002)(1076003)(86362001)(6506007)(52116002)(6666004)(316002)(6916009)(26005)(6512007)(66556008)(66946007)(186003)(36756003)(8676002)(83380400001)(6486002)(508600001)(5660300002)(44832011)(8936002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?nR4vwYTsacEAU9IozNC8Vc0RkRcmmRAbyPlW4yGhH78NFCiPwrEm5f83EA9g?=
 =?us-ascii?Q?QtnWp3FS0NCzl9+Sd1LY7hkOQePnK5hZ4oD7K23xJkcvvj7tl57ZXt3GrTJA?=
 =?us-ascii?Q?AOSHdJaJyTKY77/zbOCrvHVZWjbPVQEaw6LV9QQ4LDIzPFxAZee8KHA/u3ET?=
 =?us-ascii?Q?7w5g6oSIE85o29LcEG+CL9+tTE+E/iUB5fM+ApQtLwEpnyIjV6uUSslB6S0F?=
 =?us-ascii?Q?RlbP62RflAiwZC0CtIuG8q+qOP6EuIgGG9lhjiYeqOQhxHEnGNWG7bBBVOVb?=
 =?us-ascii?Q?xiaBmevoC6pUaBcj9Y5/pmiGQwV2foVp+L9wi1OpvOnd7HLi9+AC2158/dVM?=
 =?us-ascii?Q?TtMTUE2OBckOlwDkoGd/QD2brJF6YiXWzpGZ0sgz0/tfBALj6ua+a0k4qK8p?=
 =?us-ascii?Q?RZYgkHVqspMt9a8BMF4RnNvLaBg2BnKPN64zcUnJoGC3U4K7bYAVL/+Nlz6R?=
 =?us-ascii?Q?TcBfdg+pxtN1szDHrMCQrR2lfBfcMPRDW9QwyPDax7QuLzvJUVPL31moy1Ny?=
 =?us-ascii?Q?Svo/O/cEm3n9uVpa8pQRRYBXoKhSLuyi0c3CYbqReOAt4sztcASkyhcyOjLt?=
 =?us-ascii?Q?HTVpBauqztNngiytAkuBwfDmjNYtgWcNU4emQNIrr68m1J+UWyax/gkt69UK?=
 =?us-ascii?Q?0gyxt/50/tHsa9w/slbJM1kqtpKKmx1LbwK2n+PVq/cAq/cG5KzDSxv1l42P?=
 =?us-ascii?Q?YtHZjAwVJQHTieV5uczOaZ3YH+jX4urX7H9p1RMC27djmY8Kpvu+YLm9xrQc?=
 =?us-ascii?Q?kaUpU7Y4u35icFFmIwlO9CpXgNA+TnQ6QXT/7/ZaA1bXOZ0nSRPBkLIznaQ6?=
 =?us-ascii?Q?6T+NB1uBoOcXOhdsan0fLiR7NGMlOkHCTWYffeJ3U+eN2XpWLn+MHhZyzdI9?=
 =?us-ascii?Q?eSqxVsFlPY5Xi1sfq9cUTm5QUrH2eNYxhR9Eh4OhA2EOCwj7IUVR+iChtwg6?=
 =?us-ascii?Q?RwGpUKuOGMyHMKcGNb9Wt4OIg51lq68sbe7iLjsbUdrw8QcUJBYhO0XdJlZh?=
 =?us-ascii?Q?slnhC/cPVAIhL9hL7E9uTTkgT8rWJHPckhdDncW/Z00wyLMW/hmjC3JakiWh?=
 =?us-ascii?Q?WcLi74OLywTI5RPtRPlqdYRG+brhn00GJkV4nzq8BqWIO9QLXacBQg9tGkrl?=
 =?us-ascii?Q?odXtB6vbEKt9XOJ0Gc8ywcK5N9ruotbjLfGosjDqUlX58dQM1CODXWJ+q0xi?=
 =?us-ascii?Q?oHinJY30gd6NulazxzJpntQBESsozueQ7BCChII/b2QTQWanz7WC7maL9pf9?=
 =?us-ascii?Q?znV6CuptusFpcPbu4CXhLJz6m6LzntRSa2jnnZpTMIV9jzEBV/L1ylu9rF12?=
 =?us-ascii?Q?jp1ap+jTJXt/Zz7WT4SOjrVX7VGzfbabkG47pfJyZ4ZBrhiXay4GbLvjKPdk?=
 =?us-ascii?Q?wEKK0/WUrQPw+3fMsaRsMjJlETvTbWtkn397pR7nke5OGlBBtaoJnfC+nCsG?=
 =?us-ascii?Q?nBBKQEZcudH1fkLIYtdcx1EC7WvQvROmzvoBL1iNlm63kqzhhtRcLtK3Ef2x?=
 =?us-ascii?Q?vuM7LJMY28F2p52IQtBYChoMf0dxr0Z/sGIb/8XuMSLWfsV0+e2/QJY4xxVQ?=
 =?us-ascii?Q?5bOXPZai9QE0ZTFIEOqlgtAHmkJxIdS8NKFBcj12u6UDPqgczROZeeG5PJql?=
 =?us-ascii?Q?GPW6aiS+FXF1AHtl9AygTNnp/5ivVjOhZgi8CGyOYFfZLBQqOHml8+LAd5Ih?=
 =?us-ascii?Q?FC8nUGWdo6DlifRQw2Or9+e1KJTLWsZ5jmk7+QJ5Cm2gelVhRgM9IrLsF9z4?=
 =?us-ascii?Q?mGJeh/BBnqbMK31FPmXvgnSK+7o8fOQ=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 94f82a2a-334a-4765-28dc-08da48a77511
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Jun 2022 17:02:08.8705 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GBpvRI4ZXZ66pZyoI82WQpresYsiVQNInnlYyuPKBPPTDIWXOyzrk2Utq8LNNDFijJlumQDk2GnxpcoVFQDDFQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR10MB4020
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.517, 18.0.874
 definitions=2022-06-07_07:2022-06-07,
 2022-06-07 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 mlxscore=0 bulkscore=0
 malwarescore=0 phishscore=0 adultscore=0 suspectscore=0 mlxlogscore=999
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2204290000
 definitions=main-2206070070
X-Proofpoint-GUID: AU3QI8k-ELib2CcBbrQDmHSdt1CeHQXX
X-Proofpoint-ORIG-GUID: AU3QI8k-ELib2CcBbrQDmHSdt1CeHQXX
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
X-List-Received-Date: Tue, 07 Jun 2022 17:02:38 -0000

From: Daniel Axtens <dja@axtens.net>

A 16-bit greyscale PNG without alpha is processed in the following loop:

      for (i = 0; i < (data->image_width * data->image_height);
	   i++, d1 += 4, d2 += 2)
	{
	  d1[R3] = d2[1];
	  d1[G3] = d2[1];
	  d1[B3] = d2[1];
	}

The increment of d1 is wrong. d1 is incremented by 4 bytes per iteration,
but there are only 3 bytes allocated for storage. This means that image
data will overwrite somewhat-attacker-controlled parts of memory - 3 bytes
out of every 4 following the end of the image.

This has existed since greyscale support was added in 2013 in commit
3ccf16dff98f (grub-core/video/readers/png.c: Support grayscale).

Saving starfield.png as a 16-bit greyscale image without alpha in the gimp
and attempting to load it causes grub-emu to crash - I don't think this code
has ever worked.

Delete all PNG greyscale support.

Fixes: CVE-2021-3695

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/video/readers/png.c | 85 +++----------------------------------------
 1 file changed, 6 insertions(+), 79 deletions(-)

diff --git a/grub-core/video/readers/png.c b/grub-core/video/readers/png.c
index 35ae553c8..a3161e25b 100644
--- a/grub-core/video/readers/png.c
+++ b/grub-core/video/readers/png.c
@@ -100,7 +100,7 @@ struct grub_png_data
 
   unsigned image_width, image_height;
   int bpp, is_16bit;
-  int raw_bytes, is_gray, is_alpha, is_palette;
+  int raw_bytes, is_alpha, is_palette;
   int row_bytes, color_bits;
   grub_uint8_t *image_data;
 
@@ -296,13 +296,13 @@ grub_png_decode_image_header (struct grub_png_data *data)
     data->bpp = 3;
   else
     {
-      data->is_gray = 1;
-      data->bpp = 1;
+      return grub_error (GRUB_ERR_BAD_FILE_TYPE,
+			 "png: color type not supported");
     }
 
   if ((color_bits != 8) && (color_bits != 16)
       && (color_bits != 4
-	  || !(data->is_gray || data->is_palette)))
+	  || !data->is_palette))
     return grub_error (GRUB_ERR_BAD_FILE_TYPE,
                        "png: bit depth must be 8 or 16");
 
@@ -331,7 +331,7 @@ grub_png_decode_image_header (struct grub_png_data *data)
     }
 
 #ifndef GRUB_CPU_WORDS_BIGENDIAN
-  if (data->is_16bit || data->is_gray || data->is_palette)
+  if (data->is_16bit || data->is_palette)
 #endif
     {
       data->image_data = grub_calloc (data->image_height, data->row_bytes);
@@ -899,27 +899,8 @@ grub_png_convert_image (struct grub_png_data *data)
       int shift;
       int mask = (1 << data->color_bits) - 1;
       unsigned j;
-      if (data->is_gray)
-	{
-	  /* Generic formula is
-	     (0xff * i) / ((1U << data->color_bits) - 1)
-	     but for allowed bit depth of 1, 2 and for it's
-	     equivalent to
-	     (0xff / ((1U << data->color_bits) - 1)) * i
-	     Precompute the multipliers to avoid division.
-	  */
 
-	  const grub_uint8_t multipliers[5] = { 0xff, 0xff, 0x55, 0x24, 0x11 };
-	  for (i = 0; i < (1U << data->color_bits); i++)
-	    {
-	      grub_uint8_t col = multipliers[data->color_bits] * i;
-	      palette[i][0] = col;
-	      palette[i][1] = col;
-	      palette[i][2] = col;
-	    }
-	}
-      else
-	grub_memcpy (palette, data->palette, 3 << data->color_bits);
+      grub_memcpy (palette, data->palette, 3 << data->color_bits);
       d1c = d1;
       d2c = d2;
       for (j = 0; j < data->image_height; j++, d1c += data->image_width * 3,
@@ -957,60 +938,6 @@ grub_png_convert_image (struct grub_png_data *data)
       return;
     }
 
-  if (data->is_gray)
-    {
-      switch (data->bpp)
-	{
-	case 4:
-	  /* 16-bit gray with alpha.  */
-	  for (i = 0; i < (data->image_width * data->image_height);
-	       i++, d1 += 4, d2 += 4)
-	    {
-	      d1[R4] = d2[3];
-	      d1[G4] = d2[3];
-	      d1[B4] = d2[3];
-	      d1[A4] = d2[1];
-	    }
-	  break;
-	case 2:
-	  if (data->is_16bit)
-	    /* 16-bit gray without alpha.  */
-	    {
-	      for (i = 0; i < (data->image_width * data->image_height);
-		   i++, d1 += 4, d2 += 2)
-		{
-		  d1[R3] = d2[1];
-		  d1[G3] = d2[1];
-		  d1[B3] = d2[1];
-		}
-	    }
-	  else
-	    /* 8-bit gray with alpha.  */
-	    {
-	      for (i = 0; i < (data->image_width * data->image_height);
-		   i++, d1 += 4, d2 += 2)
-		{
-		  d1[R4] = d2[1];
-		  d1[G4] = d2[1];
-		  d1[B4] = d2[1];
-		  d1[A4] = d2[0];
-		}
-	    }
-	  break;
-	  /* 8-bit gray without alpha.  */
-	case 1:
-	  for (i = 0; i < (data->image_width * data->image_height);
-	       i++, d1 += 3, d2++)
-	    {
-	      d1[R3] = d2[0];
-	      d1[G3] = d2[0];
-	      d1[B3] = d2[0];
-	    }
-	  break;
-	}
-      return;
-    }
-
     {
   /* Only copy the upper 8 bit.  */
 #ifndef GRUB_CPU_WORDS_BIGENDIAN
-- 
2.11.0


