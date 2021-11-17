Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mnMpN-0004Zu-D6
	for mharc-grub-devel@gnu.org; Wed, 17 Nov 2021 10:26:25 -0500
Received: from eggs.gnu.org ([209.51.188.92]:40356)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1mnMpL-0004YK-OR
 for grub-devel@gnu.org; Wed, 17 Nov 2021 10:26:23 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:15090)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1mnMpJ-0006ER-AW
 for grub-devel@gnu.org; Wed, 17 Nov 2021 10:26:23 -0500
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.1.2/8.16.1.2) with SMTP id 1AHEuwCT011601
 for <grub-devel@gnu.org>; Wed, 17 Nov 2021 15:26:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2021-07-09;
 bh=fVLn2qUMdnG53q/p02f48Z/9e+lnj3hiVYr/xKjyiEs=;
 b=lJrNUR5/yRAfmJvv8+z8v8hIZZuU2IVbSozWMQPARzUd2T5OhGogvoavba9TiBe1YA+n
 gfw0+63y5JDyPhFzcTKRXrH/NqkdRb7sO5/2koYm2/eCKJXIAHt/0DVXRa2zkHyAawtB
 T9XtSRLkN+bSY86VB1k6WDTe2INc289+8EKO7sFJ7rmAMRqQJkrQzHzzcPmH7kfo072n
 n6VxetBx7bfMxyt11fC7dGDhS9gD22svAfOMtGZyjtr7pycuyZNKeLaA4EKplIz+kCbo
 +cm0WWsQWyq3f50QaIqei1x5uqg3oyRYGGO699G68dFArDZGamOTseLi7Lu6yEYKMcCd Mg== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
 by mx0b-00069f02.pphosted.com with ESMTP id 3cd3828qw4-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Wed, 17 Nov 2021 15:26:15 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
 by userp3030.oracle.com (8.16.1.2/8.16.1.2) with SMTP id 1AHEoHhQ029233
 for <grub-devel@gnu.org>; Wed, 17 Nov 2021 15:26:13 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2101.outbound.protection.outlook.com [104.47.58.101])
 by userp3030.oracle.com with ESMTP id 3ca2fxwt3v-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Wed, 17 Nov 2021 15:26:13 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=gh3WroD8fqDv1OrqQjsF9i8ZLNP7B8Je2Eb0FDNcnxCuyeTmvQgzvefNRXLEmAcdz5jn6/n2Uy5xv3OjKpaI/4q08qHHZsrKFsZE3rztJZRuuo4Iu09B/4NJYB78yEr7GxzGuj39/U68jxRUTJZaCLCCY97HzJs1k5Z/pp6nUDr7ZSevD7l8FB8u4//hqvgvEqFCLDSg6O0bf/+R4IPYSbECwpR2Lpjrwag79aqACEal0TryvP08mEQtd1Roi/Phj5ebB9fFiKpOX2eOTQXYMmgLyPx9bCErKPKRPtkQ5iHQAf3u7DGxo/I0YPrOHTlR6WRL2cF9whsj277/X9IFKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fVLn2qUMdnG53q/p02f48Z/9e+lnj3hiVYr/xKjyiEs=;
 b=czpKhs7DVWL+fidJRcLqEsdEBJW24HsBh2x4Kiys+6QwJm9n3nMpuJetzNFXCz3UVDONPF8W+gPDjisOscgzd+CZ/Z6ISREEdBmcjsoYntrGxyWaVbOxQONKLDh6+pqUplIHrK0NaHUbNCIYYI9Yn5Yo9sKHZO/x21oSa/rndlWtRB2uqdK8W4agLIu31qBoN3tOsZN54y5eljIniJTFur/rs/zFrCzkJbm29PwpJVGKC+LJJYzaXYtKfgV624/48SU8PQwXYuii2/Y93BKVpRoC7MTmpmj+ivlR5B+ack9ySYiYOcAVOqd4cldexsCN+6n/q6ChKFvAWjZzBCRZyA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fVLn2qUMdnG53q/p02f48Z/9e+lnj3hiVYr/xKjyiEs=;
 b=Lia/ij7hcxU/0n6W27VzwLjKZCc6xvs7ol5mb92Sl+xta+976tfMa5/tvyAm+MnjJrN5o529qvzreaBaky9F2dwgMXo0D3lDGkGKyPoITILzr4laGZoOa2pHJcLsDvQajOsVUNn8ABgwR0ya9KVYYLufMLisTcscaP3hj6VqssU=
Received: from CO6PR10MB5426.namprd10.prod.outlook.com (2603:10b6:5:35e::22)
 by CO1PR10MB4481.namprd10.prod.outlook.com (2603:10b6:303:9e::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4713.19; Wed, 17 Nov
 2021 15:26:11 +0000
Received: from CO6PR10MB5426.namprd10.prod.outlook.com
 ([fe80::8ce2:5d61:63af:eb84]) by CO6PR10MB5426.namprd10.prod.outlook.com
 ([fe80::8ce2:5d61:63af:eb84%8]) with mapi id 15.20.4690.027; Wed, 17 Nov 2021
 15:26:11 +0000
Date: Wed, 17 Nov 2021 16:26:04 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Alec Brown <alec.r.brown@oracle.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 0/2] Fix some Coverity resource leak bugs
Message-ID: <20211117152604.huk2aekjpevwjf3n@tomti.i.net-space.pl>
References: <1636577369-15390-1-git-send-email-alec.r.brown@oracle.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1636577369-15390-1-git-send-email-alec.r.brown@oracle.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-ClientProxiedBy: AS8P189CA0022.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:31f::14) To CO6PR10MB5426.namprd10.prod.outlook.com
 (2603:10b6:5:35e::22)
MIME-Version: 1.0
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AS8P189CA0022.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:31f::14) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4690.26 via Frontend Transport; Wed, 17 Nov 2021 15:26:09 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 19b8133a-5cba-47b6-3d87-08d9a9de95bb
X-MS-TrafficTypeDiagnostic: CO1PR10MB4481:
X-Microsoft-Antispam-PRVS: <CO1PR10MB4481947FD28F59CDA5CFF8D0E39A9@CO1PR10MB4481.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:7691;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: UgqTZ4cS7otrXYY0LkFvrabvz0TaE2uzna6E3lNLVRVYzEkqhuG+Wb6iiYe9fM2NMPTxSYZtijy0zzBbmo6wVzGGj0Hf++U5/KGwfC7xMSnBnBeHHHn6v+K7mIgD4H3B2cgWVI13nSWw6i0yvyfKC1kcy/DhwMb01Xe59AoS2K4Kdq7kSzZvBfHF/W+wfj3g40Km/npnwad5FGyDK2WMve6JbnWzmwpbx+NcR26HVwYT5gkv4HXPtkcFVKPO1ux8kd/QsbYA4DOLRemrNgGZeUz17YeQ68ef0C1NtsQ/xxhup4qfFnTcjcWaZj1y5Uts3jUVl4S3acgP7dyMrXInvpbx2MD0ycepMfAnE3QxvyiXuNhDbBb5aVKN2WpwV1syTseJz86BEaVcK6zvZ+ORynnRXDSnJlZyBOcH2OYxHsMLKLRYhrWxFSS2OgYg+5AJC22cmLy4BqZkvMXxkF35+wd0mRpKvubTaUHsOJJvtyAhzzR0kPm1P4hHrCKhZNJL+55yyy6bENBZmWBj4UYz1746pEAufr/Lg5ZK+WnUFtEemJazyFlwAaO15hmbBOrGlsxTlGJj1eNQwPexRr4E4OEXhfPMeSgmAtpMqtGeP4dElBXhvTIM3vKt++bcPPJqqzA3C8JlK1FTDjKO24qgDq0CTMH+iZq+DfnGO1SuljX1f2C/vZ9cmlfj92bVn3XByb0wnc2R1RfgCH7M5ZHGyw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO6PR10MB5426.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(4744005)(6506007)(9686003)(38100700002)(26005)(66946007)(8676002)(38350700002)(316002)(86362001)(2906002)(44832011)(6862004)(8936002)(6636002)(186003)(956004)(4326008)(66556008)(5660300002)(508600001)(1076003)(55016002)(66476007)(6666004)(52116002)(7696005);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?dkfPWGjqkJB+zd3Me7dvKwlWyxmg1KNtKNvbqeo/6a7TegdXAeW9h6WrGmwT?=
 =?us-ascii?Q?Bnpg2CkYc2+1385JeLGWE2iQPRIEmZLnI1jsNafsZT2/0qcGFOCwxi7va6rU?=
 =?us-ascii?Q?WCZdu3WBbzuW1Q5M2Ncl7tc2SLj59gj/qxojWl9UKRbfeYDUmOTw4Fs0WcZv?=
 =?us-ascii?Q?p8+IT3PraOseZ7M+7fGXEiU7QifDzAajnlOAf+aRn9GVrQ6AfZ6sGoCe9G8/?=
 =?us-ascii?Q?nYOxVTavVRuumPsAacZcyJ3aMxrAW2c5+HeThgNfTjCPkPA5JsQDGyprddZ5?=
 =?us-ascii?Q?P4u5FPXMQwaPPf4c8QthxKrXLjK7WzQVe6BRZVAuTIg6R/nOvORn2Wue4a1/?=
 =?us-ascii?Q?o9WhcL1YGaRqdd4Y/OFPdDK/gqYD4FsQDntL9OrZDUk6SSL0Eys11v2gabR2?=
 =?us-ascii?Q?ItGjqU6eFywDI4ICRQuOUgpSnkzMCBr2LRhJohE2ok//zbzwCA7v3b1MNfrc?=
 =?us-ascii?Q?AYDOVqrSFpFw3Lq6Xcn7JhD+cAhdDuDUcV5z4sHy9aNyO08LqHUYnaF09LuG?=
 =?us-ascii?Q?gX11QXsgMAFTa3Jpkz52p74ouhGGoilm5r3cKnsdta4cI6mwB195IUsCBO64?=
 =?us-ascii?Q?pvLJD0B5tQ9meMK/or6MW5pF2ggILjK1JNHEyOfeExhHhumJEmmyd9XKUyPE?=
 =?us-ascii?Q?w+OyXxyRsSk8/HozsHfNZSyT0gAHVpYXmjGjG4KA/AQrAc6alzjS2KsB0acG?=
 =?us-ascii?Q?dcnMWsSzhyFTx2LJW3XWLth13qjVrqt0WQxxgfVlrblba/7Y+dYTBOnj/l/v?=
 =?us-ascii?Q?YVvpzwewfmCz+gTGZ1XYuJuDwyz90A2QcyequoTnnZe9G0eULLxI1iSHx8qP?=
 =?us-ascii?Q?ifFbsWVFC5fXINKB2FzV06gU6UF4+PnpHJmkNw6bgHa4fclNd1qzQ19z1iIy?=
 =?us-ascii?Q?uVHqtPplD9aGO2zZWv1OD3snKsX9HbB4vwwXX+vshSyt2Ux9MKrhA9zMUtnI?=
 =?us-ascii?Q?Z223lOmyPnh8ImQCa/j73DpE684PSr85JWDjpFYc3TZaC6Y9oAVaHTQqYlIo?=
 =?us-ascii?Q?S2Ez02lubOCfbNUzTEzQRtT1aa3eZCrQScGiKvp5PscQmYyvfxqOBS6DhGNI?=
 =?us-ascii?Q?RWvJxTb/L6di4CZXsWKFHYWZQ3Xm8K1UI0FRHVc4FAnHJ6imzfvI/EnEcPtW?=
 =?us-ascii?Q?tcmcAUHhpg03uwcwuuHNw3UG6HQduf5Wov+JNs1U6MWdpGGyAxKuYuESyuUT?=
 =?us-ascii?Q?e1T7PiPbA2o5qDGK+yhpOuMgI596K6lel6eHP4G7U+KhrjPq0KYrs0oUYNDa?=
 =?us-ascii?Q?+OsXZiYs0LiHzhZFYBLHljPAZ5EsRBCCqtJctG19EZPaOUY4tf+AoQrBt8pq?=
 =?us-ascii?Q?snHQACGilc+Gg8VH5tSRfH+T6sn7ednyZ+p5Hfgrb+aI2WlovASWTz5kCOYO?=
 =?us-ascii?Q?IYTP8SkrDhTEqnhZMnwDB9pPrip3hfVKUGIMXSlP1fdtVKVJTyS+v62u32Uf?=
 =?us-ascii?Q?/ZMTgOThIMZNzg/1FJC4j2Egigph8ndyC9F6sIeHcsYgcGokVNZHEIC21vqX?=
 =?us-ascii?Q?J0WniJw1w6GH7tEr6f8H1GJgcUpfGpO6MHotOWLXoEcC40YqIGwh2mq0WLvo?=
 =?us-ascii?Q?Akp1ULz9tVPNfXbojEERoHwWz3DICuHiZh0V+8p4r7JANVAnR/FX+F3TvO9x?=
 =?us-ascii?Q?6L+uDJBM39l6285WLod/0sU=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 19b8133a-5cba-47b6-3d87-08d9a9de95bb
X-MS-Exchange-CrossTenant-AuthSource: CO6PR10MB5426.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Nov 2021 15:26:11.1756 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Zsa2aKLu9QLg4ij8X0emQL/vl+z9/HBax2iPj7za34ix9aJgWtG1SQNA6aYjH0ZOFjzmzvHA+kSzldd7Y3YwpQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR10MB4481
X-Proofpoint-Virus-Version: vendor=nai engine=6300 definitions=10170
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 phishscore=0 bulkscore=0
 adultscore=0 mlxlogscore=999 malwarescore=0 mlxscore=0 suspectscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2110150000
 definitions=main-2111170074
X-Proofpoint-ORIG-GUID: 8tXtE-69-pqkwCX6cV7f4GKnfkHdoBlz
X-Proofpoint-GUID: 8tXtE-69-pqkwCX6cV7f4GKnfkHdoBlz
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Wed, 17 Nov 2021 15:26:24 -0000

On Wed, Nov 10, 2021 at 03:49:27PM -0500, Alec Brown wrote:
> There were a couple of commits which made fixes to a few Coverity bugs
> addressing resource leaks, but missed some cases where a variable was not being
> freed before a return statement was called.
>
> The Coverity Bugs being addressed are:
> CID 292443
> CID 73804
>
> Alec Brown (2):
>       commands/probe: Fix resource leaks
>       disk/ldm: Fix resource leak

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com> for both...

Thank you for fixing these issues.

Daniel

