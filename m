Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A9988D2F353
	for <grub-devel@archiver.kernel.org>; Tue, 13 Jan 2026 18:02:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vfiiR-0007Z8-QE; Tue, 13 Jan 2026 13:02:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vfihg-000712-CJ
 for grub-devel@gnu.org; Tue, 13 Jan 2026 13:01:18 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vfihe-0006Sr-BQ
 for grub-devel@gnu.org; Tue, 13 Jan 2026 13:01:16 -0500
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 60DGs3Yn2887789; Tue, 13 Jan 2026 18:01:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:message-id:mime-version:subject:to; s=
 corp-2025-04-25; bh=gmGQrNNa8IISMO7jMrWhxKZUEf7OYZdEZoa/Ezand4k=; b=
 KRk/Nr/iHqusXulYWeurjON+qQmo2XnCr17YieueozqwtN3/TfkkQohnqbR/u2yA
 opxNMDJ8Qh+3qY6FSxJWgKNO8My7ygqGtKolBS866TPedU8CxKJLUAkzwSKTQJ58
 LI9+I0ewtFIJs9qHKz7Be0NFSqOtcVevAuxCFDHr3ZzC9uvJkKPA13Virp/6TrkT
 ax7tr7cu19S6Nz7HbDeRNiAdma5XeiqhmoBKMdmnWtf0fjeU1dWolTZZiuVvjCIk
 Z3Qdwb77vOH+nqMbQ7aD9PJnypkYH7HtZ6TCeWtS9gN22x2xQC1C8aScQkWdcItG
 +Bz1zH4y3EDziSogejEvGw==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4bkrr8buuv-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 13 Jan 2026 18:01:07 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 60DHIcfW029145; Tue, 13 Jan 2026 18:01:06 GMT
Received: from ch1pr05cu001.outbound.protection.outlook.com
 (mail-northcentralusazon11010038.outbound.protection.outlook.com
 [52.101.193.38])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 4bkd7jt17t-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 13 Jan 2026 18:01:06 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GGe9GdcrU2+bD9jk1DwKCYN67nDvV/fkCYgn/NyJgN7zo/Dr1uUtVVZhAVgNcZLpWJhu6jYfVsB2DR4e0LswSmxW0pIr7TH+bizL1NZ6Juz6aDvL6AwExohA/rUQtTHS4Ep8IbiMjDEkFtY5LodycS/LKvhtA6bgOX6ZlYj5jL2o+Uc8tb9NXiEKL/jw6xklisKrZmPqvOHiRnZjEh8AfxpGRtLdlhbE0cvBY00f8Vw3oP96D42TAH4TlXpq5C1CZu7CpavF/LF35kzG5sTCtg2mkvXs4vSgPVjZ8ubiQrT3PoWp08hUv2a+Q1KqNuPCbeTm8jh1istpimywEDU8wQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gmGQrNNa8IISMO7jMrWhxKZUEf7OYZdEZoa/Ezand4k=;
 b=IFtwwZJ6n73+r4aw6dFyns+aDbyPl4SPuHA2Z2uGgPjQ8uFclrUU65ndhv3eM9osG8gj/cLYrjf1wz/hV7SNSXGP7brMGkrPBTIpTLssR9i9EwxzZLL6W2fl6gjNlHd0JDWjn10SF0fCxZNF5fJCVjT5cmRv4ADTo+3XRhofzUAw2FPl0d4aQUvwoo42vWy847GrxyH7nDwo63LqYBHdoCNsujs60jTHf2/xECN5n9JcJPe1JKdtA+Onug5sP5MnIHnsS8hfMMDoLrUNfjnJl2V3lpUnu3lowMbA0IdWd02ul9+NTJq9a21OmoiDL5o1wk4U3fwqaH5gZr3L/ixyTw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gmGQrNNa8IISMO7jMrWhxKZUEf7OYZdEZoa/Ezand4k=;
 b=Nstx/tX/ZW5i8PJRqBCsDi1UnOOlJ3DCoWIvlfIl01bkI0T72SrlQK6g6jgxz6IoJRmp04zbN9w28npAyLyqDKzb3L5kVc0YB6+1Ph486qm502ZC+21RjBFdTS6FncJDskSHwgeOohxQSRx2r2S6X6zaGITarQQIKAE2gO5HMOg=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by CY8PR10MB6562.namprd10.prod.outlook.com (2603:10b6:930:5a::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9456.14; Tue, 13 Jan
 2026 18:01:03 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::fed3:ab31:a424:cf83]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::fed3:ab31:a424:cf83%4]) with mapi id 15.20.9520.003; Tue, 13 Jan 2026
 18:01:03 +0000
To: grub-devel@gnu.org
Subject: [PATCH] build: Add grub-core/tests/crypto_cipher_mode_vectors.h file
 to EXTRA_DIST
Date: Tue, 13 Jan 2026 19:00:58 +0100
Message-Id: <20260113180058.15314-1-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
X-ClientProxiedBy: WA2P291CA0048.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::10) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|CY8PR10MB6562:EE_
X-MS-Office365-Filtering-Correlation-Id: 50225cde-bfb0-47e1-3eed-08de52cdb726
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?MUAjhgWNBasnmHEmUNyL2sWMXEf6EwIDO6EyIH7AVAuFf6TVL7/cUzlnLAzt?=
 =?us-ascii?Q?8vbpkaIXzOu0wtlTFFbGk72d5hehZh9/Ch6lKn5bwwzbRZry+xm/BXVjqfoW?=
 =?us-ascii?Q?uaQd8DTVfUGNcTueNirZBJeLVF4kxtRkSvGScYuyENaLewI2GAPfh6sUXweV?=
 =?us-ascii?Q?8h8LMFuXoXrcaRG7XaW3HCkC0zyHkkqsSfc5ADnj9WDa3F63GUKmDLurreYV?=
 =?us-ascii?Q?daxc3L6VW1NdGBhAgc1RSBLFp3LO5nYEEOEPKqfT0+xTa37C9ijLNCqV73Rc?=
 =?us-ascii?Q?YbeHB/ZFC6cVBu5C6KSYkGJX4OeuwsozH6cZd032F1TWzS6sJC/K39ewIoIH?=
 =?us-ascii?Q?Cf/2b7SlQnPXwSxQY2nHWsCa8bYVdOsFS7gwxIS+wiH93N/RP0L6IBIWCQZA?=
 =?us-ascii?Q?udihqaEG/oyXrdZNk9jBNEoWzwq/B7Ms9I6Fv/PSE/61nhaeUDeImIXPv+Sy?=
 =?us-ascii?Q?lnRYejqGTu/Fap9jlnPohuj+yOeoMROaPVTD6WeEA2mGd4YNkF07f1AgFaZ1?=
 =?us-ascii?Q?05IJ3huyOGmYZys87ix8oYg+/gxCrILRYEWuoTGc+kx82QR4lkaxufXPOVeq?=
 =?us-ascii?Q?L/XGbVxKo5mLcQF0Y5fHPW0TGskglMNg8QdennrRPgIF9uiK8siHXZifJBVq?=
 =?us-ascii?Q?7qUVRKAm7rNoMW5EoGUilA1XEKHfRCJLlXSuRlNCChXkI9kLBk31uR3Jf01+?=
 =?us-ascii?Q?67xilHbvkHFQpqDKyQEFL27qL35u0o+RwC8ZbWl46PdhxHqw3W0NPeFQjvMC?=
 =?us-ascii?Q?6nfz0VrvT24fbIx/45PrBoXZRS8AoUk+y+BzK1sI+DbeofhHNvxk7pk+N8pu?=
 =?us-ascii?Q?i9hCSFoxVxY5z+wAoYh/1+/yiJjKWgD1XoAiesdxDoLEkDBAEM6puoZhQIi6?=
 =?us-ascii?Q?Vyuv8Mzwi2UPosKPMojVTbq6gNVlpmu7FVgC6n4v6O01ZE+53vVWfvniO8xt?=
 =?us-ascii?Q?Gh8P6wyOzi4PreCLur32g+y/RAvq/S+yRmWrO0UWeb/9QF+FJIrmLRTyncvn?=
 =?us-ascii?Q?eDZANAHFBEg5eCpKOZtaqkzobNYFyQ4piPE4QEh7VqHxiGn4+hIfhFz9aNxB?=
 =?us-ascii?Q?fNp1pd7uFGR7j2Xfr+mZ0P2ozai+C48rKzBtHnPu9NaUSQ5btVfHcIqycodm?=
 =?us-ascii?Q?F2ZsgQkwtgOircywmfo05R7Ksw2ZVjy+ZhsNLw7uY/Xn51WQR+oj5XKIMpu8?=
 =?us-ascii?Q?x7sIOl9Q82SPhlOF3SOz9NsesRJfPsplHlJz4FBdUOJgqNdkk4tQdgvmpYB9?=
 =?us-ascii?Q?3Jtwj7zrCb1WeSW5LJZ3zLqUMwrnsNOQN/tRnG1KqpNoyK/iYviZwXTcmfb6?=
 =?us-ascii?Q?uo6+1J9QYgkxmKw/XHh1jlbGZaqWgkrPyiPS3OqB7gDbnESCJzKUnfD9h18u?=
 =?us-ascii?Q?6HSxkFYz2EUe7OxLmnLGcHJBs5+senwkI0srOvzrZdtDaVwBViB4ftrN5cSG?=
 =?us-ascii?Q?dXdN6/WpRjBwlRJDKhHGmiq40G5oL/M2?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?4WcvaDDy39KZMyD8gkqTsVZ6PFhTR0KWABta04RoUdcdIEZYjIrDeY36hFtE?=
 =?us-ascii?Q?4b7NqVG1XmCZoG2sbmiTwGfcPO40VqC+DiFqsHc1CbaO9GUVIkE/eYZRHy6S?=
 =?us-ascii?Q?UEu8PMXUbRnw7aVQzXA8Kie92iJS6cxl7e9ByHHs47pKxMY/kz7o80xhRrrT?=
 =?us-ascii?Q?GXVgByVcoVu6Sq+UgXC5e7FaCC1RlJhCJwNXpa80ylzzKUinLkArmU1lK/7N?=
 =?us-ascii?Q?2fHQagFxEnKtRlqGT0BexH/Fmy+ts/8lpMpi2YBQ0jV3nQrPSfh7O1N2NOeb?=
 =?us-ascii?Q?xifGG/4LLdwF2zl+kGE0VtkU6j5UIJ8mg8cCllk6oUKoS07wRPCte6zcpTNv?=
 =?us-ascii?Q?86/PT+DPow3ZMsukckb1DoRb2rHzxklbFE3vOB2XtOWtDJXjQEr8q9T9KZ71?=
 =?us-ascii?Q?N/GOEnjkzwYEnttbANbH+qGfTuZqYIwchxhBSzKFZpAb5+KSe8n/COfjGvo1?=
 =?us-ascii?Q?ylkl5++d93rKspzlLyZJa1dQb4MX9COk4jEJbDNzvKthnyib4eJy80u6D6xg?=
 =?us-ascii?Q?cEPoESjSHcGYuRSfmkKEPQ55XF+NIDvTjegSeTUJjf92PMzjVpWajcfMjlm5?=
 =?us-ascii?Q?2Ts4fJwcaJ9EndUk2BzyAuU/PWfL0i7YwnJUcUGNXda4uTNJn5o1dX2sNesh?=
 =?us-ascii?Q?0D9saIOxXUB6hhanA6jOaH01H37hp5kvl+tbxTaMauWovLMS5cbeJeE1hdhy?=
 =?us-ascii?Q?l0SEnWvenFD3dUzCLKodIPtn1fV0yB8oX/j/J6SQGWnaTvMiWA4dTpls/eX2?=
 =?us-ascii?Q?PdGZWIyLdxmLPWNObH5ydfwvxaUffJEU4/F3ixkJNCKmuoQLMNiRu/MsrM9e?=
 =?us-ascii?Q?bB/1mmtIeIRafR5FWoR1pof+OlSvywR1PMVbDcaOgu2mYGVDRfPOGsUWKf2O?=
 =?us-ascii?Q?s0gCr6bWyAJmO5VyWyS2/9uTyPCEl5/ZyqpRN3Ub1Dc9abM97oSS51+21bqD?=
 =?us-ascii?Q?s5H/tIH0BFjjytcbOf2KS6GJ/KcHLRsEZL4Zz08LEC/bwC9VJj5EC7gOeldv?=
 =?us-ascii?Q?NW7MU/xueig/NwQq2Cvp0R4sw4zbuZafiiaQVmnBHnSQgVxuQ0YpSLmLF+fW?=
 =?us-ascii?Q?Gb6KFwg7vfm/5ISvgAZtmXBxYfqLvrGZG5sYE7ak1KSPROd4xTkpJ5pgerxQ?=
 =?us-ascii?Q?I76xJOo242LtyJA/R317/1L93Cw5yzf2mwxpsztuzsdtl0ReYGWTzzYvurZb?=
 =?us-ascii?Q?891dIrgPZFXkUL4nwtjTpfOLW5KpINvdJm9cNHitUa+tbXTbQhbvhe9+v1F0?=
 =?us-ascii?Q?oPfoYvWBLlnV0MQkn2Gfes+2iMO3xB7ngmBJ+HITOAdtt4LCarxwVbADeZeL?=
 =?us-ascii?Q?kz0ucyFwmQ05u6YYElsQT4uniwKo5KDJNWb8NOQehhSlMVD6HgIs/8SeQMqR?=
 =?us-ascii?Q?VGCTwKteFcJ9VBjuc5kzkyRMgMjPzp8PoQIeFbpbhbY4NjId9PSCoy5Xqn4k?=
 =?us-ascii?Q?uKgfN2u3KgmFG/EgDmh9gi5FCwLZwExWyOwszOIQprrbySbiCDipDSDpmMRw?=
 =?us-ascii?Q?ufMFkYcIUxhCocGN8H9HT1jeeaE909rKb41AVx2+WckqE0FcurAu4tQwi7H6?=
 =?us-ascii?Q?7iN1RlcBayuQPgypCJqdODravMrH3WElDtlzcB6IvnhtqZrzKnfNpIio5CJ7?=
 =?us-ascii?Q?yuxBul4G4KSPKAX8OEsXEN+BLzc2eiT2IdJH4Rlj1yY+SK6ea6d9CA9cVtR9?=
 =?us-ascii?Q?VsZVjZiNhCdLACfzqIPxvm1h1myr2r7OzRJ+1hDeFfxIG8ed/AG3b5qKMxNS?=
 =?us-ascii?Q?3gElRNPbtg=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: hciYx4Y+D2L7LHje1mhjWmu+8i7Hn9XxnrDuoANK8Q9ZUUn/wj88kfv2A87WqXEQ6aqizUKT+4Dq48Au1wKTYDYKQlXrznR8wFLRqPnKy0VYmGVeIQuz09GaT3Z77+QZ6jEpuUgHL5kVtFLeEzaITXSyMK5JtLEeexIAnyNWb8N6O/mi7V4PNWYCdB18TMOd3gXt1SyMrCilnvfdXz2FHsCVdiX4wOKk0JJK5ZX+IpSEzdxg7bGN0S+5r/7V9wQtbOjiZBO5NFI/j/WLj/aeMu5taHDXbC2wR70DvRiW4LAJn3cnuipcl1+pqrYZ0ZULsVQ/Xi9w/TGsGB3JkE2P9vZFTxNsRAabH/Y+SZVIXx1+rg7GF2hr5lGXcZM+LQfNcGirMJYzURZF9pkjFvt4CVUDPP81EoapV67nC7tiQhbcY4b8DLjEqTkhBYDf82y8FoyxnChwum/82qTpkZK3lT+7tQY5o/6mxgf3/NMMdimZVdh3O8plECFM3aKEKqw3r6Dx9YA23gDrG7ZG3eoYBN1KevMWYZujOoKBmw+eZP9SjzSilVJ6swj6hfRw2HQoHNqDRFgjhiDCTbl0AinToxbk3TxHptEQVIPIwVFA/ec=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 50225cde-bfb0-47e1-3eed-08de52cdb726
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Jan 2026 18:01:02.8925 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Hd0CPqodjAYmoDiyAqzODvGWpNUBGzT23qW1xMgw03y116PlLZTFB4zHu8IuQpq9+bTGK4hWsTH4IHkobGgtwg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR10MB6562
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2026-01-13_04,2026-01-09_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 malwarescore=0
 mlxlogscore=999 suspectscore=0 mlxscore=0 phishscore=0 adultscore=0
 bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2512120000 definitions=main-2601130149
X-Proofpoint-ORIG-GUID: jLGx0fQynE6w5m2B3KAuqFpGq6A8aerz
X-Proofpoint-GUID: jLGx0fQynE6w5m2B3KAuqFpGq6A8aerz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYwMTEzMDE1MCBTYWx0ZWRfX1Hpdh+j7Akcu
 3k+McNxQd+CKZLGLalSmIsboV9hL1vU77d2QjFJQv2uIm7dYkjUzja/WUg1c0XAb3rPm+fent7s
 VzCc120DyMsex0Ow8VthyCxle7PRi+Nm4C1P5PiCxfOe7iuNi1FgcPdTvOuz7Jy2WmZcHnOC+Tv
 8r+jrRTkNbPqr1Nds6NQw4cLv8wqfpNlkKqXq0uKsgVoHuSYpGAL/bsx5OMt62Go68pIh1CP2ZQ
 4Kk8jYsY0LRqlI23MK3Vua8dWpl0viJNETV6I5pPyGXKvr9ScEPYPeO5pPqVFY5rQaOWY9t7mll
 1Bu5bqzPc6qlFC5zOuCDy+H1l94FTddyVUEp6oCYngl+Bgn5mU/ACIZmVkFeJz69QcSI0FSgmMX
 DBo/oj0gIoYuDXIl+hEqPPreW50OJ1Je32GFN+GHZjXAJkv+1pbfnhUlJr0wZVcgDJAD5IS6vfL
 6Df4z/6GXg6UQ6FXi/mSG36COoNqdFjxykJXJk9s=
X-Authority-Analysis: v=2.4 cv=QIllhwLL c=1 sm=1 tr=0 ts=69668863 b=1 cx=c_pps
 a=zPCbziy225d3KhSqZt3L1A==:117
 a=zPCbziy225d3KhSqZt3L1A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=vUbySO9Y5rIA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=yPCof4ZbAAAA:8
 a=8sqlT1goU_0jwaecSxUA:9 cc=ntf awl=host:12109
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
From: Daniel Kiper via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, alec.r.brown@oracle.com,
 development@efficientek.com, phcoder@gmail.com, ross.philipson@oracle.com,
 ssrish@linux.ibm.com, sudhakar@linux.ibm.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhpcyBmaWxlIHdhcyBub3QgYWRkZWQgdG8gRVhUUkFfRElTVCBkdXJpbmcgdGVzdCBjcmVhdGlv
bi4KCkZpeGVzOiA1MWViYzZmNjcgKHRlc3RzOiBBZGQgZnVuY3Rpb25hbCB0ZXN0cyBmb3IgZWNi
L2NiYyBoZWxwZXJzKQoKU2lnbmVkLW9mZi1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJA
b3JhY2xlLmNvbT4KLS0tCiBjb25mL01ha2VmaWxlLmV4dHJhLWRpc3QgfCAxICsKIDEgZmlsZSBj
aGFuZ2VkLCAxIGluc2VydGlvbigrKQoKZGlmZiAtLWdpdCBhL2NvbmYvTWFrZWZpbGUuZXh0cmEt
ZGlzdCBiL2NvbmYvTWFrZWZpbGUuZXh0cmEtZGlzdAppbmRleCAyODhiYTFmODcuLmQyMmI2Yzg2
MiAxMDA2NDQKLS0tIGEvY29uZi9NYWtlZmlsZS5leHRyYS1kaXN0CisrKyBiL2NvbmYvTWFrZWZp
bGUuZXh0cmEtZGlzdApAQCAtNzIsNiArNzIsNyBAQCBFWFRSQV9ESVNUICs9IGdydWItY29yZS9s
aWIvbGlidGFzbjEKIEVYVFJBX0RJU1QgKz0gJChzaGVsbCBmaW5kICQodG9wX3NyY2RpcikvaW5j
bHVkZSAtbmFtZSAnKi5oJykKIEVYVFJBX0RJU1QgKz0gJChzaGVsbCBmaW5kICQodG9wX3NyY2Rp
cikvZ3J1Yi1jb3JlL2xpYiAtbmFtZSAnKi5oJykKIEVYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL2Vm
aWVtdS9ydW50aW1lL2NvbmZpZy5oCitFWFRSQV9ESVNUICs9IGdydWItY29yZS90ZXN0cy9jcnlw
dG9fY2lwaGVyX21vZGVfdmVjdG9ycy5oCiBFWFRSQV9ESVNUICs9IGdydWItY29yZS90ZXN0cy9h
c24xL2FzbjFfdGVzdC5oCiBFWFRSQV9ESVNUICs9ICQoc2hlbGwgZmluZCAkKHRvcF9zcmNkaXIp
L2dydWItY29yZS90ZXN0cy9hc24xL3Rlc3RzIC1uYW1lICcqLmgnKQogRVhUUkFfRElTVCArPSAk
KHNoZWxsIGZpbmQgJCh0b3Bfc3JjZGlyKS9ncnViLWNvcmUvY29tbWFuZHMvdHBtMl9rZXlfcHJv
dGVjdG9yIC1uYW1lICcqLmgnKQotLSAKMi4xMS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
