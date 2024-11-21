Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 37BA0E64004
	for <grub-devel@archiver.kernel.org>; Thu, 21 Nov 2024 18:47:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tECCX-0007XU-3V; Thu, 21 Nov 2024 13:46:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tECCV-0007XL-3c
 for grub-devel@gnu.org; Thu, 21 Nov 2024 13:46:47 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tECCT-0004EK-03
 for grub-devel@gnu.org; Thu, 21 Nov 2024 13:46:46 -0500
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 4ALIBYvb012836;
 Thu, 21 Nov 2024 18:46:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:message-id:mime-version:subject:to; s=
 corp-2023-11-20; bh=XumVYuLEDNJWZXCGeyiulSAoE6i36zyUfJCSnim9Ee4=; b=
 aiS50Qj8XJ9CjY/kSgX0tfIPVKFeVP3IY6Cjrtt0q+HMyTpepnZja4xsOdGvpY5J
 z/ODgulSpz7EohBfjUAO7JdQvJWbsmB9t4S1oqug9KgZNu2dawpACei817KEErAG
 IEj9qO86bklqyeOqfJCGanNNetaJh3gNMzmRyHZDz/3FrcKafaQlEPKuRUrqO9iS
 yvDj8I7CMYJ5lm2cP+NCpPLkzwoeTMSALHVgvMOaKj0RpzvwBABF38TgEZo4Wuki
 NqpilbnHaT2eM4IHFu+T+EmbRWnveojwWmgqYGy3a6OmLq7lYOCSrnSFzBK6siAj
 QEfcejUf3GnFYNSjZ0omDQ==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 42xjaaafg3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 21 Nov 2024 18:46:38 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 4ALHtRKq008575; Thu, 21 Nov 2024 18:46:36 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2044.outbound.protection.outlook.com [104.47.55.44])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 42xhuc4t89-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 21 Nov 2024 18:46:36 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bbwRDpNUiphGWwxzF/ckCAk9/L3OLto+MJsIUJrEmuvF8tPrS53zUS76gFYS7pMzJE0jG21p20SnBsigo7UCIieZAlcV2bDr3GF+fSXL0fz85V/oAQWaOSAIWL690C2yGoQkQ+aLkR4aNuf8gOruMXvQE/aOxtQiCOfk0LMVVtqyI9XXeFy8rfEYPrzn0mOFaeTfEeXHs0nogubl1PixTkbS8MV5t8Qy4Me4V6wxPQkAEXfzU2CSCDSu3v1527oVe2MFxXPhOUWAqfoJgNfTDLWH+whYy+J2tFTohuOblEYFp8EPhO5V7Vq8VodmlNU/wtdgIBQq4T3PGNw3sRnBAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XumVYuLEDNJWZXCGeyiulSAoE6i36zyUfJCSnim9Ee4=;
 b=MP96xwFTGPfam+m4lFDqY/wtYCJ9Y1BUpVCUaGc31+PHYoW3XKrb+wzpg0JA2bClyKctgsyebBvKgV20+MmhNWE/qmRFW+sWYIUZZYV2Fp74CkTnkbAqOU4lxFK4QXAEoP2SsDsvURHucyOMjo8ue/M08eOYNrUGqqOeEJyxn6nQFCD8woSQ/Uc3y9AW195aFc1QHVVbnOcJ38a36iGu48xfJaoJEVu4RGZP6fih1bUcUL6perxuVZzzWMzfIMWFJMa8phgst7IjkpVBPXVyWXRSgRvuWZvUzi2H4pguBPEf9qkWzK5mDN95h/wIBTMbYVsqs+Wu+t1r5xsqr7ne0w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XumVYuLEDNJWZXCGeyiulSAoE6i36zyUfJCSnim9Ee4=;
 b=q0/Cms11nafQsL+0OIxG5eO+h2SgQ6kK4sFeKW413UPes9VjdtBZ3WAXEoSUe8rnOZvztzTsIGYkUi7nAEcKZGZWhZrgUvR3rLXLsPV7uIgWtubj4hVLQLgv1xb4gkW4Za8O29yeogjJZQOJYdkYr9uwRoKtDJ7y6PblJI9msz4=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by IA1PR10MB7237.namprd10.prod.outlook.com (2603:10b6:208:3f7::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8158.22; Thu, 21 Nov
 2024 18:46:33 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%6]) with mapi id 15.20.8158.023; Thu, 21 Nov 2024
 18:46:33 +0000
Date: Thu, 21 Nov 2024 19:46:28 +0100
To: grub-devel@gnu.org
Subject: [ANNOUNCEMENT] Open Source Firmware, BMC and Bootloader devroom at
 FOSDEM'25 - CfP
Message-ID: <Zz+ABJWJumYBy9FB@tomti.i.net-space.pl>
Content-Disposition: inline
X-ClientProxiedBy: WA0P291CA0011.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1::23) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|IA1PR10MB7237:EE_
X-MS-Office365-Filtering-Correlation-Id: a003cf1d-9ec6-44ae-1ed5-08dd0a5cd1b6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?LIYp1Pl4TcBikMCh3gJ6U/qXKnz2HUbOJrcnJg3hq80F5dCuSK0aZCP+uY4V?=
 =?us-ascii?Q?vngAtL9nZN+rhka388nwWBVwUxBDUH4U6215W2hPBQsiocn2UHjVLjqM44yi?=
 =?us-ascii?Q?ZaghxBwq/cGxNshdLSqi9ovStgF1Bg5cA1zMk3mH1fm5y7Hk4c98Ci1WjK/v?=
 =?us-ascii?Q?G06t6aYzc1hwiByhkgM7HLx2WCMT964o6XKdhoNdNsIJIzX1bTmThWEb4DAp?=
 =?us-ascii?Q?IvmWnqRLJGB1bnHMYaSDbqDQsYEQ3XwzunOWOb2nwRUgk/UxjhklNdRwXZSf?=
 =?us-ascii?Q?CoiPcs7L7n3xKiiTcJGAuKLWdvpEzEhiR4eWGYpQCatPIPIKDg6IzIZBtBvH?=
 =?us-ascii?Q?THQqXujx/tNynbNLKq2M6yevtaDQiez4ETl/rvGRfj9ysqi/Nw8w0HsM7qQt?=
 =?us-ascii?Q?R8D+uAqauJ/OIkA4X6tiw8R9yb1cISJJV1BHIr/53x5WZrgsEct76AzzrXQd?=
 =?us-ascii?Q?EoGtCemL9uQcSruqsj/H2wcfSY/ox1ltlJKrP9gY8q7cXAi5WOwAt5JZwLcl?=
 =?us-ascii?Q?O1AZldGm1fckN164haLbkbVXEwlTeQqZGNuJ/EJn6DPbJfMUw4Tse63EM9jJ?=
 =?us-ascii?Q?LYuxIxTx/VqfoprZyWsaoNlmxalJquwRBTxEo/wuo1+X/jmciLHJX8jfU5tx?=
 =?us-ascii?Q?BSOCqWvO08WADye485R9ANCNjy+X2YQWSSmthtbAjdAOceOReRxBElWm1+Nf?=
 =?us-ascii?Q?b+UGMwCOOwoRV8/g8xi0iH5xtqWlaLHP24ZobnlwkCfBbD4/SaP2ti5x2vT5?=
 =?us-ascii?Q?Y2/PYp/7TH4+E+fMDEgrMRhQhrA8VJVUT+MeoBKGuNBvSmH4jUUi8Cd/oD9s?=
 =?us-ascii?Q?hPfZ5VsRfsHBR3K14oDdabHlFeNkwXOp+6XZF9iScpXYaPKs8E8cAP/Ujo5V?=
 =?us-ascii?Q?IF/J6f5niC4vk+gUn53EnaJdnYAsgjCTm17x5SHcf5junxErsLU5g+onQZkf?=
 =?us-ascii?Q?/SZyzmA5VHYE9o+rrK6OvNc20SSju7HvNVJp7W4+mHO5lYtyKolj6ZbbnGqa?=
 =?us-ascii?Q?TuLNJgAFntK3Vd8I0WbGBTdLnYYbs/Bzfu+ljQGQIRN5QZYAkbnkv4+nCxK0?=
 =?us-ascii?Q?NBLNxxZuUYmzzqn8Bqh61a9IZohegXm5OdAvqxm9ehUCWMuwABTRYhC1f/RO?=
 =?us-ascii?Q?LBVrZaPr8WqzyDePUBl2AHm4GxJsw3zFlch9lDWtLdoYmSKFDUbaMGLo0szm?=
 =?us-ascii?Q?LTj2mWwzxrOP3qEkubiXlC2KAvmmsflRDuEfRpXj/mT/5R6xJvOu6VNoAAwk?=
 =?us-ascii?Q?4eSJiZcAkjxQMUi3wZPD?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?dsyfsgfodjRcPg5rQjJhCEpXRc7bxRVwGvHR6bKWyORHBEtsQ39mZS6jW9Z3?=
 =?us-ascii?Q?Z3jYHF3anVVUNH1D8GBrdcbqLUaOeY0h7PzaE3Qa7NVYR3DSLodgw3/iYHHb?=
 =?us-ascii?Q?BP19TAmtHm7Y/s/Fd4oyAh7kJi3NHb3miiiENhLygh9XTfgS1zviHTKXn4Vr?=
 =?us-ascii?Q?iZzESROtH3TkH6w53zkee3hr5tTxwk+lIjrt/0rC7U4ZasN2AGwjmJ2PI8gs?=
 =?us-ascii?Q?9M9eGV6qv2EC4VfAPEjSE21BRBdZJAczLNSSUTD9GARuxzPEZMBvV0niIV0l?=
 =?us-ascii?Q?uUmegBRcYnM4Z3PM5bwuR4LrZkS0E/9LXWbofak958rXUmfGvwYHuuR3rI2D?=
 =?us-ascii?Q?7r4qegDVqoBtkf0+RLVzewdprK8+uZsqkLOXyZxfDz1adreXNBYVM9frBpNG?=
 =?us-ascii?Q?PqsP/ljgsR7uVzj7rWObt9G56x9tg9ti8cLBDDOdxOsqX72YZH6qr+BOeIDF?=
 =?us-ascii?Q?Dv9VhN9x3eZvglpi2IRQELI+02g+QE57OUmj7GLUikHI7kV2LWwlxTld8Whs?=
 =?us-ascii?Q?uN1p6KTfMuQnVqaUxXGQlMxtGQyW577Buc/rF0ePZFuxX9UQ5JiC9eWFHX/N?=
 =?us-ascii?Q?eAKPtYK21bI3TuX5zby9LRXo2JOzcE0Ln+cbxmW7beWebozQhUwjwDgogCi5?=
 =?us-ascii?Q?2U/1Buhp5vED7a7++a+evNBmad1LdWSk/5SQc3yFNMK/1LSp8zHlUUS5pruv?=
 =?us-ascii?Q?uSe54QraRZXh0THqjUxgSEJtkQYcjVqlAbFXBbvTWc8QXuCnz4yglkl5zE3U?=
 =?us-ascii?Q?JxA2vUNxvPTaEvb5PxjN6Ok25UyV5vRT/wQ9SZujeZqTxChHS4zZyBB+IZzM?=
 =?us-ascii?Q?fe3Y+EPZz5+7hEUGY1a373iKQISCZnJ/FG+Z16QIPAyg/uK61I2a/PVSeZX2?=
 =?us-ascii?Q?cRWi1ZqXUX5EdmdQb4VwqIncFEDXT+hZB7hGX9RPuJT12BbvjuNT+P90rtbx?=
 =?us-ascii?Q?5E/7x0PpqLzGZuCDO2IprxReeI8zbQ9cpjvFcOJ2wL2R7lXXYhK34A9c+Bg2?=
 =?us-ascii?Q?NQHg26T16eBWXFWcl2C/F6Yf8L3iYhvH5BHApfCDiDvr8hWnB4aCGNgzfh//?=
 =?us-ascii?Q?3q7cWfNRLDWGOVHXqsNdiVZ2gOreyQinIU1fcVd/o49BCLFewY8pdLv284T5?=
 =?us-ascii?Q?ykSRD8fEuekObr1lkcFN3JGQ90dtm0gSbUKW7Wl1JB3Jn9oUoqsTYMLYueEr?=
 =?us-ascii?Q?b8yXd26ssLZyKPPu4aAQF4h/4fKSKV8EtE0T1pIadORH/GwUESsr1/r93ZPJ?=
 =?us-ascii?Q?NYzwpq+IMGXZqMjNagErfNBIl7Ejh5VWS4JUS68JCSEOsqMS+z0jSCLRzu1Q?=
 =?us-ascii?Q?eUc1MGc8sOPrxupKd39EMUDJA9y1T0WSvxyfbxsaBzSTjY1l22yswR2HbiH8?=
 =?us-ascii?Q?i+S0GOJOAkRjHekMMhQV4dE+nR3zUUR3y2XVxpsXH2u0L/JxWHbbrGcbrXqQ?=
 =?us-ascii?Q?bSPp2UdArpLwcSohqv7BCeGAlWSMIHn/cdmIUKLBPNZfFS2REpVl7kiCSgnn?=
 =?us-ascii?Q?Fto/QZd5Q7knRTi8rZzHo40/LfZ7jGc/gdBzSn3v24s0z6Cob5nHcSOd0gIP?=
 =?us-ascii?Q?ikwP7M/3UT3YrkgLYxQS4/nb+6t1TarZLjI9IUYj?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 9CLIsyyrZ3kguB+q4T/aqWjeCbgOwSNaTVihkT3wxBjoVLfD+TiyPwo4vq0415BNthbNlHz1GYKDVJWxtE0P2EMwjNlU+5R92s31nSoVdmn2BMEy9Y2a1R2VOyyBh0+1C9sQ+EzpSLY/PS0rhUNzcHj2GkPEwY2HfnKPOTbXLs/fDjphFM0DDLmC/aoii+7nPSWbc0xQ/yaLIDbQDD5USXDccehoao+LDe+LBAPttFG1sQQSFAoAFaUw/3otAUe6NpkK13aAkSeh12z2DQMaZpRRAT16HjezjC1ynxj65ng05CNcocsvjQ1vHvVHJQj4r/RNQamoBNjczgwU1FkW6q7F73v20tVE06a+RjFXVO+bRaAi1wXal4dJ6vt8DGMbV8cOxJ5pYiONrDI5/0D8c2bnXfXrGXth5we+7andPFy1xgAR0vnw54AXBCW85Otn7ibPEr+nOmY6PwPDUe5PSxF/jxwLGgS65f5/wzGjZYyqPO5ttW0b6bmDK5e0WC8OpiwVvdnPmKb7xEgCja8/8RlXq/A9u/DTlQe4MT3JZsAO468iTG3DUvnGnXEGuMA1GiGcjKaKNC3UXGP0H0BmHNsrxTCpcAVYOqbst+Ds9w0=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a003cf1d-9ec6-44ae-1ed5-08dd0a5cd1b6
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Nov 2024 18:46:33.0926 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LWAfiJAVpLOa2LC+qujSTlceQ0Wv68f4o0LI5dsVUgDDpq2IBUhAFj1lB8T9DszWOcNVtEmrD9OktVVubBVy2g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB7237
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-11-21_12,2024-11-21_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 bulkscore=0
 malwarescore=0 mlxlogscore=889 phishscore=0 mlxscore=0 adultscore=0
 spamscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2409260000 definitions=main-2411210141
X-Proofpoint-ORIG-GUID: nhHEiT2bhBKFQubCFcG0wTF_P5cFO_W7
X-Proofpoint-GUID: nhHEiT2bhBKFQubCFcG0wTF_P5cFO_W7
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, piotr.krol@3mdeb.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGksCgpUaGUgM21kZWIgYW5kIE9yYWNsZSBhcmUgb3JnYW5pemluZyBPcGVuIFNvdXJjZSBGaXJt
d2FyZSwgQk1DIGFuZCBCb290bG9hZGVyCmRldnJvb20gYXQgRk9TREVNJzI1IFsxXS4gRXZlcnkg
eWVhciB3ZSBhcmUgc2VlaW5nIGluY3JlYXNlZCBhdHRlbmRhbmNlIGFuZAppbnRlcmVzdCBpbiB0
aGUgdG9waWNzIHByZXNlbnRlZCBhdCBvdXIgdHJhY2suIFNvLCBpZiB5b3Ugd2FudCB0byBwcmVz
ZW50CnNvbWV0aGluZyBpbiBvdXIgbGl2ZWx5IGRldnJvb20gYXQgRk9TREVNJzI1IHBsZWFzZSB0
YWtlIGEgbG9vayBhdCB0aGUgQ2ZQCnBvc3RlZCBoZXJlIFsyXS4gU3VibWlzc2lvbiBkZWFkbGlu
ZSBpcyBzZXQgb24gMDFzdCBvZiBEZWNlbWJlciAyMDI0CmF0IDIzOjU5OjU5IFVUQy4KCklmIHlv
dSBoYXZlIGFueSBxdWVzdGlvbnMgcGxlYXNlIGRyb3AgdXMgYSBsaW5lLgoKRGFuaWVsICYgUGlv
dHIKClsxXSBodHRwczovL2Zvc2RlbS5vcmcvMjAyNS8KWzJdIGh0dHBzOi8vbGlzdHMuZm9zZGVt
Lm9yZy9waXBlcm1haWwvZm9zZGVtLzIwMjRxNC8wMDM2MTQuaHRtbAoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QK
R3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2dydWItZGV2ZWwK
