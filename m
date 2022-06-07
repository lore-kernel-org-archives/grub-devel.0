Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nycba-00083j-Tb
	for mharc-grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37480)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycb8-0007iN-GQ
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:30 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:63978)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nycb5-0005Sf-Nn
 for grub-devel@gnu.org; Tue, 07 Jun 2022 13:02:29 -0400
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 257F9SuV010579
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2021-07-09;
 bh=/LKE2NLmtGO/tLuvhHxyzonwPkyCrBQHU/jkUlpKDWA=;
 b=jaKo7oEt/1e0SZWYl7wXMzZJYKjKbVWmxdlLyVjT1IRzJkXZlTp7JHp03+vf/plHfBFs
 aOHTDgspoh/NWC904OAZMmEK0ipLqBP4YO+n3VHLy2pL4AJzpvwO4BknC7A3Bvw9Z8lM
 ulXEMPE4z3aFr7LD63DNjyJgg9LVdr2mJayf0GaguC9JRP2ganbAXhdGrWB2So1Fclp2
 0/PXLQ8cYRsBalKXkf72hpKHW61Jy5tpJA0lG7bRVSzSXVVPgJPcutmNnxWvhUpcOxkL
 7I9ZMD96WUm9XiTB29v5wBqGIpdO8kATlN1nzsdyDk/zBLLocwwLa1p2nk6CCx2PPrf1 7g== 
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3ghvs39ue7-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:26 +0000
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 257H0WYb035766
 for <grub-devel@gnu.org>; Tue, 7 Jun 2022 17:02:25 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2103.outbound.protection.outlook.com [104.47.55.103])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com with ESMTP id
 3gfwu2qyfu-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 07 Jun 2022 17:02:25 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=bNk0BpzTMCiBRYZNtjDzUJj1Hp8og4NsUEVDEyjEDVQja+DfVYtf+tnM6AxDHg/v5PABQILX3MRUqWZgKVpRrtYchB1IUaZMmBJL4Zxb4NmzwTpjBbX2vLlzIWaLDiKpIScmukx5rizKX2nNsiBskSgzAwxiO4AXQPKwgpwJuhst7ssJ5iDz/uNgtDkFJxJ8yrxJ5NqbGMavKE0G4hPINSk9RRiifLjjLMQCVLMmCztkUrkKnqB9XokeiVDUDuv+URgaj3VDvo6hJVmz4IJiL+nyHj1KhQMYimICFZAMw4l1dBnpfNeQEX3bauTtllchzuTL4ii50+nb6z8SNOpmcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/LKE2NLmtGO/tLuvhHxyzonwPkyCrBQHU/jkUlpKDWA=;
 b=Lfy4VObU+5cWt6gL6hO3eLClFVbJy+aTDyyj3+XTSW75qH5opaa8Ay531Uuogcn39N+luhmZ2nNaTYKMp8AG+uatlF6rOSmhwlVT/5Lq9wsrB7t3oAJk5fuqolp4Pj/Y0XXh2WUp/TPxtrk4Y3rFTksnCrfMevdUmXjFyWRvjJn++K3zU82dLQ94BjC/iwDhQZlNmNd4LsrKfAS8vtZKCzRnIUDVYovkcIKHXXTqx3AomIN11Aox1712yde9lyxLXm1YwxfdP6eignLuAta7jvFGW7pL8Gpn4O/QClXfL/APeyrwy6VRBIfLQ55yOsis+lH2B/64WlarEloJxM/2Lw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/LKE2NLmtGO/tLuvhHxyzonwPkyCrBQHU/jkUlpKDWA=;
 b=ZjEhUqfYZjKE4r61+Yh2LmcjGkqPXZuzcrUIomMxLOyamwMz0W3+frA0OBIP1hS4LHPaxPKre9QlCvU+8lLeJU/QwU8EmQ1TjffM2+rAdMiHFxAle/m8IN4KlDRpqpvwB9mDT3U/sfEsHXgczf/oe5LPMfaTBs/ERJBQCPdd7u0=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by BN6PR1001MB2180.namprd10.prod.outlook.com (2603:10b6:405:32::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5314.17; Tue, 7 Jun
 2022 17:02:18 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::b83f:8a21:4959:6d3a%8]) with mapi id 15.20.5314.019; Tue, 7 Jun 2022
 17:02:18 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 19/30] net/dns: Don't read past the end of the string
 we're checking against
Date: Tue,  7 Jun 2022 19:01:28 +0200
Message-Id: <20220607170139.19968-19-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
References: <20220607170032.cnhkkxtnsvrzg6te@tomti.i.net-space.pl>
Content-Type: text/plain
X-ClientProxiedBy: AS8P250CA0004.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:20b:330::9) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: cc790d88-6784-4ce4-8857-08da48a77ab4
X-MS-TrafficTypeDiagnostic: BN6PR1001MB2180:EE_
X-Microsoft-Antispam-PRVS: <BN6PR1001MB2180180BF95D0D7BF83C41A7E3A59@BN6PR1001MB2180.namprd10.prod.outlook.com>
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: ls4rVLKlVPe1eEiD5LTLTdeEfj3OqtlkPeWvsR+rII/FRemY4o2fGBUls5686m7Z1DLm962357wOAzmIezrdwvyRwunMZVRiNr6IvSe/4aFqwYvd1WHQ0U3ZBqIRS4wI8QspUKcgwEeExwBiOckD+uXYqcrsQ7JM3QpiXxMML7j8IbV3Km9B/nIlGJIuZn+lHwOwHantmORllBlEgnYi8Try42157beaLdJYckYiq7Nn71a8evHHuZ/1DeIdE5ZpRynp0lm+8cpkCmZiTKkoAqLBbJ0t9hBRKpYpKQxg1ctBNgeCOPdNmciT/1zeOMv3dNMPke6TbXLyHjCPHmunRgQ4kbDFh1/kx9CncoYwgK5DZIeDgWZYBdeCJonOa7IAd9VoiyCdTNI0xR9Xp3XJJXVp2evw2zcfHe8KUTNofO3ohDs1sNthxz++tv7hsTsCuuUiG2vI9VdF6r7mIvrI9HdOhr6oKwXvIw+zCc67K0aZIS7fk48uDHRG97C6LPJSG4qPkjhNOjIYpSsccYWTsz1/Piubbee6O2tM7H76lp3mEhd3B7f8qTWUK2pIi2ITtHIMkx3pisbiJUzCF5QfZ/oDnqeXA99zeUoD+051Yvmffe3rvc5RiGaaa6BK6ywAD42eoBfA4PtLOniWHYaUdKjDB1ZASXGKDqyeRAgZLMvoDSt02d5YcR1fvYcml2m1MW5SnLKENoiPhFGTBRb/Ew==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(186003)(2616005)(26005)(8936002)(52116002)(1076003)(38100700002)(66476007)(66946007)(66556008)(6512007)(6666004)(6506007)(2906002)(44832011)(8676002)(36756003)(316002)(6916009)(6486002)(508600001)(5660300002)(38350700002)(86362001)(83380400001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?z0smshvKdD5dgAu2RGVM+UJj9ptXmwDP/E5QldljYG9YpgcOSCnT30kcm8db?=
 =?us-ascii?Q?qwPDoOM3wllPulBj0iD5Bgq1wLlv5YFUiSSAoyDhcGAdl0hEjV8JTe19fpAJ?=
 =?us-ascii?Q?zbbN+SsTbd3JIN6VnEcTYNzjcHochoMGhj5LzecZEEWRKX03bEb41tzsRhDD?=
 =?us-ascii?Q?rQIWhbtXNOo7O2yf2BxFxKNlzktfOUALc+9SP/I9liaNxeFRSJ/6j/q+V7uZ?=
 =?us-ascii?Q?UPHUsKPQPZ9kxfArpTW793HOt0zTUGmqbvWaej7X9vVG6KpZhDbd6uXDE2qY?=
 =?us-ascii?Q?J2EIzFb0MO1IaKe2sHLDhexyagyTVN8ZFLy74GzEjnTQ1/fN2AY42VUwTTc3?=
 =?us-ascii?Q?+g7ZkEBErsEnbzhgHDvXaXrIG0DLQ0wklt1nilVVYJgS0LR1Fzz2GafMoHuy?=
 =?us-ascii?Q?sTasBTDQSgvE0NcP/Uour0kKznkNEd+DLk/qNwKaauU4fK31J2WDRtKbzHca?=
 =?us-ascii?Q?FUgvH71E4kAgddk+LG5fRaJxA4Z25GT5lLjURTP+/+fqI+Vbw7NVnIEF2kmA?=
 =?us-ascii?Q?eefF+8BY6KYzvflfvYg2Xb9VUHlEY9WUBbW5HlPih98slZtkeKTpWdOGeZ1w?=
 =?us-ascii?Q?VOg2jQ7mikAcqFvoe/CroLGcWSy7coO5CIiwlzwOdgCRX+n0QM2V/I8cbOIp?=
 =?us-ascii?Q?pXmnQZrPL6GYhJmm2mxnnvtExbINLhM04hawmRjwhmzfYO9xla6gM1G2xXrR?=
 =?us-ascii?Q?f0C7BkuSSF30RR5iylierOdDJg70z82GdjaaR+5dl51MigpQ6ii/LenAeR/9?=
 =?us-ascii?Q?iaImrm4z/cztTK/0VvoxQJezICW/DxzK4qFbucxNBbi2NoHWd2D7WzmnEZpn?=
 =?us-ascii?Q?E37YRv5HpRNyoasPNKQsvB2MZNt9orRu/54lJgmwHP+HJ0d7oW5UVahZW0TG?=
 =?us-ascii?Q?QRtz0G2X973oNGSh8eH5RER7llg9nVdGJWwizuzjcstzqATokJRhFoMZg8l4?=
 =?us-ascii?Q?Y5HIVTjhTMBYaioKuTeeO7HFq7216gRFZvs//YqwjkCiK19uHe3Cl1+HuzQ3?=
 =?us-ascii?Q?GWfcbIVnwYHWlIWrWKTw1DASSabklxw5N/f386TbNn+T81Mp9h2v51mdDXqQ?=
 =?us-ascii?Q?CQqMCieDMQrBMm02HI4RNBB+jWgS4qLapGIQRRrddHnVDxl5l56h5oTYAdFx?=
 =?us-ascii?Q?6+5i//JqRSky5otbAPzTHEVcvnjh5zvLmVHlQpNSH1b0sbpAYEf2qU60vV91?=
 =?us-ascii?Q?CqWiqfVYH4N/WRnf5JeR1t2Idckq2EI5jsIMs/ybOxnfuAVWX4r9NSe2SZ4r?=
 =?us-ascii?Q?e2LM0H5usqAi2LeigntsJTpyk4ciGEXX6JdkegA7Cbpo51Byxkz9uf2mKxHR?=
 =?us-ascii?Q?G0nLYOsbLpfYLwoNZQAeybMv4tC7KPLwWiBNGzbMUEF4bI/RCLRzRkpmc9IS?=
 =?us-ascii?Q?BC8D6CExLEUWng8wgH2ehJdub/G/zbrHIA24VyiNrU5Zgo5CY4yGUL51Jnlh?=
 =?us-ascii?Q?ZzM/phr/R0RWDeVoVxmhCcOm76PW0QIXqqNbNKoNRlL0v/nMShRlA0R8uGZV?=
 =?us-ascii?Q?EmekdE+s2u7D4k5mz6mci8BGIsBb6bbK+a2xd+z6Va+EK4pWtk6m5irT3eTK?=
 =?us-ascii?Q?Vf2ZXhuv/w0NUu+OqDWRfab+gAF1w0gJ0bDo08GZMk0CrFr/qGOeyVYqlHKf?=
 =?us-ascii?Q?p/TBUDUHI1/MnMs8BIXmTvZM+bysjXvpQm5uiNITw+9rn1uLLA+3IRjSp4hV?=
 =?us-ascii?Q?hLxznIHP4gd7Ocrhd+1Z+I5GYtKSF1Qssfynfx4fJ8C5uUAubzky8N24bkoj?=
 =?us-ascii?Q?LwlMDjcywiUWPohXahyrDhSY4R6CZjA=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cc790d88-6784-4ce4-8857-08da48a77ab4
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Jun 2022 17:02:18.5798 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VxV1oUr+My2ni7o1SsXSiN6apiqsYiLW3Ced8CePDdWkk+LM7k/aef9fsXxoM955moe3m6aehUo0JHGUW4tZZA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR1001MB2180
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.517, 18.0.874
 definitions=2022-06-07_07:2022-06-07,
 2022-06-07 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 spamscore=0
 adultscore=0 suspectscore=0 malwarescore=0 phishscore=0 bulkscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2204290000 definitions=main-2206070070
X-Proofpoint-ORIG-GUID: yLO80zt2RFkJkwJ4QaRulsglVKlc88PW
X-Proofpoint-GUID: yLO80zt2RFkJkwJ4QaRulsglVKlc88PW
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
X-List-Received-Date: Tue, 07 Jun 2022 17:02:30 -0000
X-List-Received-Date: Tue, 07 Jun 2022 17:02:30 -0000

From: Daniel Axtens <dja@axtens.net>

I don't really understand what's going on here but fuzzing found
a bug where we read past the end of check_with. That's a C string,
so use grub_strlen() to make sure we don't overread it.

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/net/dns.c | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/grub-core/net/dns.c b/grub-core/net/dns.c
index 841ede51e..afa389494 100644
--- a/grub-core/net/dns.c
+++ b/grub-core/net/dns.c
@@ -146,11 +146,18 @@ check_name_real (const grub_uint8_t *name_at, const grub_uint8_t *head,
 		 int *length, char *set)
 {
   const char *readable_ptr = check_with;
+  int readable_len;
   const grub_uint8_t *ptr;
   char *optr = set;
   int bytes_processed = 0;
   if (length)
     *length = 0;
+
+  if (readable_ptr != NULL)
+    readable_len = grub_strlen (readable_ptr);
+  else
+    readable_len = 0;
+
   for (ptr = name_at; ptr < tail && bytes_processed < tail - head + 2; )
     {
       /* End marker.  */
@@ -172,13 +179,16 @@ check_name_real (const grub_uint8_t *name_at, const grub_uint8_t *head,
 	  ptr = head + (((ptr[0] & 0x3f) << 8) | ptr[1]);
 	  continue;
 	}
-      if (readable_ptr && grub_memcmp (ptr + 1, readable_ptr, *ptr) != 0)
+      if (readable_ptr != NULL && (*ptr > readable_len || grub_memcmp (ptr + 1, readable_ptr, *ptr) != 0))
 	return 0;
       if (grub_memchr (ptr + 1, 0, *ptr)
 	  || grub_memchr (ptr + 1, '.', *ptr))
 	return 0;
       if (readable_ptr)
-	readable_ptr += *ptr;
+	{
+	  readable_ptr += *ptr;
+	  readable_len -= *ptr;
+	}
       if (readable_ptr && *readable_ptr != '.' && *readable_ptr != 0)
 	return 0;
       bytes_processed += *ptr + 1;
@@ -192,7 +202,10 @@ check_name_real (const grub_uint8_t *name_at, const grub_uint8_t *head,
       if (optr)
 	*optr++ = '.';
       if (readable_ptr && *readable_ptr)
-	readable_ptr++;
+	{
+	  readable_ptr++;
+	  readable_len--;
+	}
       ptr += *ptr + 1;
     }
   return 0;
-- 
2.11.0


