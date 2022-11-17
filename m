Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ovSba-0005ky-FB
	for mharc-grub-devel@gnu.org; Wed, 16 Nov 2022 19:18:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jag.raman@oracle.com>)
 id 1ovSbX-0005kb-JS
 for grub-devel@gnu.org; Wed, 16 Nov 2022 19:18:07 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jag.raman@oracle.com>)
 id 1ovSbU-0004aa-9J
 for grub-devel@gnu.org; Wed, 16 Nov 2022 19:18:07 -0500
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 2AGMi0E3003956
 for <grub-devel@gnu.org>; Thu, 17 Nov 2022 00:18:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : in-reply-to : references :
 content-transfer-encoding : content-type : mime-version; s=corp-2022-7-12;
 bh=FIzz7VwEDHoykk6ZFYmtgrqrYUnq8rls5dZtK6Pyiu0=;
 b=kCWFrPpu9Ufmli8hQWilpyRl29vl/Z4E+SSh2QJsXvqTq2S1AKM0QN8P15JTuOJIMjnP
 psi2/GyHzgWbGKCSKz9LDa1zIc0yS1Npq+XaPePi3tr3Sf8TcQgut8OHrk1DYyj+k+N1
 UVP2GgP2QnIegikTVYfhB+qehNTyIe0/is3W9PYMz0KBnIv7W1OWs9WnUDrpg/o0/DQZ
 jTm7L4VsK0lgIGef7siTDKWuuAF1oMSWNEmngUNryG+MVINWHxDsTLe15DvcoKCLDRSe
 UI7FZVZ3sx+1xMjM0lP0oNmgdv4abYGV+2sqgzsOEw25B2joxIbJLImqX3yAGKW5o85P DA== 
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3kv3hdxk4v-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Thu, 17 Nov 2022 00:18:00 +0000
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 2AGM84DK034790
 for <grub-devel@gnu.org>; Thu, 17 Nov 2022 00:18:00 GMT
Received: from nam02-dm3-obe.outbound.protection.outlook.com
 (mail-dm3nam02lp2041.outbound.protection.outlook.com [104.47.56.41])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3kw2dcquw3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Thu, 17 Nov 2022 00:18:00 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=ICP1CUvIvbMYYeACFAnorq9XMCiXjykVzopceR6psVGF7O1ms79cNrnm5/CVGifIuod/5CjyTOpZgFKInl18bjfeKBlNbP5b/v177LJcaaRI5aFIWSVQY+fC6ttlL3CN04JQZOBz14xoHAi9xpZKp21dS4nLKPZLIAjSbCb+F4pj0yOjNIOTcv3GgCIlB0HS+AGALPewZfEVNKeH/eHZb9pPlsNhFtt0urjXnsyD+qBkjeRo6v7C1igBSKALFq0rJH12PRttTdlczRbyJlfI/RmEJm19oAhJiFVhrGJacedwM03VsBNhJgBOqUZig6nKtsttU5dLEQRmPctuUKeDDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FIzz7VwEDHoykk6ZFYmtgrqrYUnq8rls5dZtK6Pyiu0=;
 b=LrpG84qOL7sEFXkEQ0XQ3LkGsK4LB8tI7YbBX7Iv3QrlVxsmk0ntSfLcYwJdiCvu8iG2LPL2zGuEsvPwh1ZlrPAzM7JJsA2xYHuJGSe/Swy0qhq4oZTH4xS2VRjXu4o61L1hD02LR+nLd4vYaLuVdDFgbPwBrR5deHliLAPAgGjn/Mk7/ok4W3v9xH64g52hHTYP4UHuk2hYlls6sixZRZd2LaMt0w8+lBZ4D7eGwUx8OLCkF1zvvhzs1+L67LhqLeKt7Li9TW4dtiNqJed4xjQAaF2Xce2y3Tpk+gPqxzc0gMyQuGSmwC0/CAc4gBZY449/kg56ZmPQzPGPx2j7VA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FIzz7VwEDHoykk6ZFYmtgrqrYUnq8rls5dZtK6Pyiu0=;
 b=OEWtViDYV0TmAED0MT7IwFPy3nxI92DWCMy5vKkwzCCfQeKpyue+kmfZ8wz1VGtE122jPWJFuU5cj7fsUnYPMax/qzrHly6OXocPgnP9CpDoTyh2iupFFrRfRs/c0tvVAfdpfODOFSWlpjiiBnWWuK6W2DUg7pjHJDywjj6AlQo=
Received: from MN2PR10MB4013.namprd10.prod.outlook.com (2603:10b6:208:185::25)
 by DS7PR10MB5903.namprd10.prod.outlook.com (2603:10b6:8:85::9) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.5813.18; Thu, 17 Nov 2022 00:17:58 +0000
Received: from MN2PR10MB4013.namprd10.prod.outlook.com
 ([fe80::b818:ecb:8641:57bf]) by MN2PR10MB4013.namprd10.prod.outlook.com
 ([fe80::b818:ecb:8641:57bf%3]) with mapi id 15.20.5813.017; Thu, 17 Nov 2022
 00:17:58 +0000
From: Jagannathan Raman <jag.raman@oracle.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, darren.kenny@oracle.com,
 ross.philipson@oracle.com, alec.r.brown@oracle.com
Subject: [PATCH 1/1] fs/udf: validate length of AED in grub_udf_read_block()
Date: Thu, 17 Nov 2022 00:17:52 +0000
Message-Id: <ad9409d1c408ba59b099261cad74d6644ddabf03.1668644102.git.jag.raman@oracle.com>
X-Mailer: git-send-email 2.31.1
In-Reply-To: <cover.1668644102.git.jag.raman@oracle.com>
References: <cover.1668644102.git.jag.raman@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY5PR04CA0002.namprd04.prod.outlook.com
 (2603:10b6:a03:1d0::12) To MN2PR10MB4013.namprd10.prod.outlook.com
 (2603:10b6:208:185::25)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN2PR10MB4013:EE_|DS7PR10MB5903:EE_
X-MS-Office365-Filtering-Correlation-Id: f53296fc-7b8a-4de1-4166-08dac8312e61
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: azHNcCpNmvqAgjGcZcvmcFufc+VBvYbY9Pt3OWtWb+c4J+u0onEFs716+BrKrcl+4XzsKLvNibAf1TfHgQfHcCapatDE//YqjU2jXOxlW1JxuHLzg1htAxSSEsJ4qeMglATvM+w/gHhq8RMpNLOT7lQF2PuQ+P1uXY8DkEWcCDoNVA1F5/TxqjNaunfJQWZbcK6nvpKXwD/EhX1kbfr8fu+QE1pm+IRgipVi15vjDbINfXL+k4Ycf2uM36IARsbEM6vOlnvTNWxS2k0QpjCVPLe/EObgJFS9kGwHOw6UkN8Gq9+1yx1ZZqEobx4rt7eJv7oHr4ivcF4/zTygDevkNq7tbMKqDM/CAT86kY+Tp5o/oj0zyP0B4Pvn4AilSXharJZ1UO3Ofs/5v2VDxR5O5CY2S6HE/Ohy/rq17jQwUQJ/27ZhCcLLkPRPZA/yisYu70UHAnT4jePHmkusqakLCVkCJdw5TpePjnqon6tgH1L+yDGtSYJKTdrUsBHHDZGUgN4mUiQpFJlYzylytAagBbP5w9f9qNjom5ZFg+N+0FtaLKBeAORNCvuS7lOJOyKTCHK8xy1MEXEjhCkw4UTslgrBtFU1U+0EvPAENC+KgxyICCn5zFTzo7u+zW3a5I5EsI1zR4b496HXsSiIiiQLyBpck09i6/LOpa+EdqDk/5n5Yf0/wXcNkiS+o3G8NLbatrpTXUDMqDzrmR9JMHXAMg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN2PR10MB4013.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230022)(346002)(376002)(136003)(366004)(39860400002)(396003)(451199015)(478600001)(38100700002)(6486002)(15650500001)(316002)(6666004)(107886003)(86362001)(6506007)(6916009)(66476007)(66946007)(26005)(4326008)(8676002)(66556008)(83380400001)(186003)(2906002)(36756003)(41300700001)(6512007)(5660300002)(8936002)(2616005);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?BfdgXcEwcba/KO+Jom8Pvux7FZPXl6Bs7b8NmkPfRP0zJw1RSXGw/NRaMdup?=
 =?us-ascii?Q?gHW91OaO4Ul16wOfzQFk7DkKfhdMVb4gtHMEDGdQKnN9D5rDCGIvhx4gF67T?=
 =?us-ascii?Q?VJR6AWm2NIoj8dtSg0uW46CoDrSNay6QFt5crrk6R/QIJeU7ZL5qu4v9Wdse?=
 =?us-ascii?Q?siUaVWT+1isoOXomzJ43+aU603aotilQUpB7ZhGKZNDOsFmf/T7IvCq7FGXP?=
 =?us-ascii?Q?8HS7UykAyykXI3Siyp2qErW//fb31tOqgkbfhU6T9bHjoVnMYdYxHA0A/eKD?=
 =?us-ascii?Q?11Kpw/UbNbZY3pOIUuM/EhUjNfb07ZPYqxFIJ2UPtPNRFfA925J1GL2mHw9m?=
 =?us-ascii?Q?i8BvGaThdrXIBY+YVmNNLR2+NFgqT2wcN8o3qaBT3PVJXBK7S85IGdAc3GSJ?=
 =?us-ascii?Q?hjIQ3V+TaeE+WzC/BNmQgWsGizqx5+//U6ECoUEms1aeihbyEwwjQKul6hUK?=
 =?us-ascii?Q?sqqXcLoBfRJeFkt1aOUbch5aR/OYrvdlhaXE4zD5nIgbgXmo0BCjoNH1gBIy?=
 =?us-ascii?Q?PXAiMHcj2xnTq6JnWraw9XMJ8n3lGikEz9wmXm8n7O8HIT0o6gWlHUwK2gds?=
 =?us-ascii?Q?cjng22w+/Ca2HchVP2RFmBI7tH6HzOkA2e0rmu9JR8Yvc5IThrF6QDVCESH6?=
 =?us-ascii?Q?V0+Hv7yZWttED1IJyozYkncK8aPvuxWmcX87Q8rDd/XRhvX8NBGMn5+4HO4E?=
 =?us-ascii?Q?LoAScHqW2QWnE/EHDR7mKWoSWmKPvdSIJx7ZbAt4ZCksCN4+JJE1V79vh1YC?=
 =?us-ascii?Q?ymAEpzxls/FjVd4X89zBI5RPn+LkraGaf4j055XbPiGgSd/ZvxXNuWpflE0J?=
 =?us-ascii?Q?sh5aU7ByqbLtOIqU9AJSVU9YRXVqavJ1DVD4Pl8F3fg/lwRK8o5pWjpTg1+1?=
 =?us-ascii?Q?oNEHkvmPMGENVl6XfvFsjtldPTR+9l7NjHjbpSA3eg8bAn5rkoQj1gInGdQQ?=
 =?us-ascii?Q?PG1jehiETyikcY+Ws7Vf0P7VuuG1gIj83ujv3B1Wyc61Gdj3NvXoVvP+y1rP?=
 =?us-ascii?Q?LjkcHWkL1Vzmm9ryGYx42FtkC+HolcNcp4IaJGT15OZpuGRP9o1xHfFatCV0?=
 =?us-ascii?Q?owq5bg+rjFgOSLB+a/vxPMqei55yC6xy2cU1M6OuboB2FZ+sEjmV25ruWKY6?=
 =?us-ascii?Q?sIknnU4w9xxN+I/H+oXz32IXSUmNy2rkwwNLIy1l2lzkv+mn4COj2HXCfSxY?=
 =?us-ascii?Q?NEUaWmMVDywsaEDvpDGGAL5tCuJKYXDRRrEPziFEQYKmQmGV6zuaRrBaeIhv?=
 =?us-ascii?Q?PbdGXhIXYSzLOt5b6gKgNUYjlOTabLKxUGyw3Tq4C+dAvVNeapiAHLjrf+uq?=
 =?us-ascii?Q?9mI8kQU1ZZUi4e+cHCuMuEH3xeH9Id3a63QYjlv/RB7apZTlEN34Q4RCJ+p5?=
 =?us-ascii?Q?bjmob9luzzH5KUr3zrFvGOSbZs8mLb5drGNxBGJolk999BAG4aE1mzZYzYty?=
 =?us-ascii?Q?qlSzxNhT4Z0RgY/Yl/kC0ZESZHzoAEOmjFfd77rq5Vy6KmJK5NqArQcy0jIQ?=
 =?us-ascii?Q?EZuhxJnY7X14WISVGJSKeJsDQJWehU9Az5E/fnMs1GC0JO4yTpkW9Ae93EyO?=
 =?us-ascii?Q?iqR12raGuzcHdzVxS//B7jjbhbv59W7sQ4DAapmt?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: o9HznG4wajDF90OrquRRxcTp4mDgNNy3Ko6zUrfRbsYU7JKJRBVU/bamtWg/2k+WzBKBUzK5ahQU7MdTKLm6MzDs1AnE1xaxWUdOFiPtKg9DiV7F5BOAapVA0MbnEabRZ/vvzwII1S9WdYodPFPygNr5a0ZerQKsjoLHcoSUOS/U9ois6QFdmYmPc/Z2Qwkf3osXVfNwCCbXjDJaAdaRq4Wui7M2vEtfQfJdTZ7RY1j+KTd5UC8xXfCP3FoYyjNcbh8iwOXvu/Ut/9QWFqrZDfcSp+qCI9X9i2pU4a5+re5FSNTtS88knZg1V7TiOB9SNXmRHfuNuG9OGXTn5oL5QkQ7WO2a8n2T/w31Ie702OxWen7u5JRkua5g4IpPPJM5PsDvrA9oKz0nkMc+MY2RwbFkSRgvy8DztmLLpvmmv6qV3A0Wmbz/n699YQW78/zf5TUDDC3jcrwrq7bg2xVRgM0ovlmB3q8AJAiIMG9CASVB/FcCTcleCbUKGhWGT2uwKtIHuFQLeeAJe2XNjNVwYTnesdxMB51dJ59cupKzD3erm1T2ZFoXRbPKDSCfiE6CfZHcxBn22XgZJCCOp/qEQ5TU58jmHI7kfY9djoJhC65kueP6ZEwnMZ3VZv035q4II69fTkB2+rxjdkhf0hRutNkPbwTM8vfuRA2IhrBSaUFW1eG854Xe3fUWjxqt4F1GjKO+aj169lemc983z5EKJicUi4O52ySB49jCKPlOHTL2XYl+ujfEgZwpJyZAVKcV
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f53296fc-7b8a-4de1-4166-08dac8312e61
X-MS-Exchange-CrossTenant-AuthSource: MN2PR10MB4013.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Nov 2022 00:17:58.5299 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KLzXjGqQ3TyPKPnXJH75xj+c+6L3DA8QYDKEizypCWUeQf39NibRW2k7iNBtREInYrznuupJ3P9RBol29TQnTw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR10MB5903
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.219,Aquarius:18.0.895,Hydra:6.0.545,FMLib:17.11.122.1
 definitions=2022-11-16_03,2022-11-16_01,2022-06-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 phishscore=0
 malwarescore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
 suspectscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2210170000 definitions=main-2211170000
X-Proofpoint-ORIG-GUID: lkPChxsxs69LTI2h0fVR8gXSIglgFaGu
X-Proofpoint-GUID: lkPChxsxs69LTI2h0fVR8gXSIglgFaGu
Received-SPF: pass client-ip=205.220.177.32; envelope-from=jag.raman@oracle.com;
 helo=mx0b-00069f02.pphosted.com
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
X-List-Received-Date: Thu, 17 Nov 2022 00:18:08 -0000

Validate the length of Allocation Extent Descriptor in
grub_udf_read_block(), based on the details in UDF spec. v2.01 section
2.3.11

Fixes: CID 314037

Signed-off-by: Jagannathan Raman <jag.raman@oracle.com>
---
 grub-core/fs/udf.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/grub-core/fs/udf.c b/grub-core/fs/udf.c
index 12e88ab62..d19fa3987 100644
--- a/grub-core/fs/udf.c
+++ b/grub-core/fs/udf.c
@@ -510,6 +510,20 @@ grub_udf_read_block (grub_fshelp_node_t node, grub_disk_addr_t fileblock)
 		}
 
 	      len = U32 (extension->ae_len);
+              /*
+               * Ensure AE length is less than block size
+               * per UDF spec v2.01 section 2.3.11
+               *
+               * node->data->lbshift is initialized by
+               * grub_udf_mount(). lbshift has a maximum value
+               * of 3 and it does not cause an overflow here.
+               */
+              if (len < 0 || len > ((grub_ssize_t) 1 << node->data->lbshift))
+                {
+                  grub_error (GRUB_ERR_BAD_FS, "invalid ae length");
+                  goto fail;
+                }
+
 	      ad = (struct grub_udf_short_ad *)
 		    (buf + sizeof (struct grub_udf_aed));
 	      continue;
@@ -563,6 +577,20 @@ grub_udf_read_block (grub_fshelp_node_t node, grub_disk_addr_t fileblock)
 		}
 
 	      len = U32 (extension->ae_len);
+              /*
+               * Ensure AE length is less than block size
+               * per UDF spec v2.01 section 2.3.11
+               *
+               * node->data->lbshift is initialized by
+               * grub_udf_mount(). lbshift has a maximum value
+               * of 3 and it does not cause an overflow here.
+               */
+              if (len < 0 || len > ((grub_ssize_t) 1 << node->data->lbshift))
+                {
+                  grub_error (GRUB_ERR_BAD_FS, "invalid ae length");
+                  goto fail;
+                }
+
 	      ad = (struct grub_udf_long_ad *)
 		    (buf + sizeof (struct grub_udf_aed));
 	      continue;
-- 
2.20.1


