Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0A611E7AD78
	for <grub-devel@archiver.kernel.org>; Tue,  3 Oct 2023 17:13:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qniy0-00027b-OC; Tue, 03 Oct 2023 13:13:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1qnixx-00026E-KD
 for grub-devel@gnu.org; Tue, 03 Oct 2023 13:13:50 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1qnixq-0003Y1-1l
 for grub-devel@gnu.org; Tue, 03 Oct 2023 13:13:48 -0400
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 393DwkAB024410; Tue, 3 Oct 2023 17:13:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2023-03-30;
 bh=NntRHz1eL/eP5FB6BOzT3f4GRfTlqF8ZAQZ8DiU6mI0=;
 b=MdTwln04zxGxkBwO0YkFuNftn7YI+26fzziPuQ6enh3qZtEDdMintC9tT2YCWbOciryW
 B7FMKJlYbd+poci3ZJfT7X9mZoLd6kANf/yOkGoh75Yh7X854G6ldyiKoHYNQGzVSrPL
 HpIGTfAjDep9RVvF30FqBCi9WuX1htKM/MFzDJKsq8yELvKmrqCPgNHO8cbLbOVge7xu
 n+3B3RIay/zFb7Rfcv9zeqVbmSzy8NCLT5wlzOPzKvW8vh2i3x4IG+rDu2GWUdD5iSMO
 hI4WgM94yn7Yr+L9w7+QlroDukkh0oN+TujPhyXbb86c5q6Cj91hcNhojByW6z1MUBk4 Ng== 
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3teaf45a0d-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 03 Oct 2023 17:13:40 +0000
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 393Ggcqb002856; Tue, 3 Oct 2023 17:13:39 GMT
Received: from nam02-bn1-obe.outbound.protection.outlook.com
 (mail-bn1nam02lp2047.outbound.protection.outlook.com [104.47.51.47])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3tea46ajmp-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 03 Oct 2023 17:13:39 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Vfp65lcfgGe452KLyechbP9VAhuwZb1DmeYPjCdlEmdn8RADs7HxWBPYrt23XAzF0HntIqRm6jrzPogijp173t8i9Z0KOftrfN6V0kIteimYIxkhMnZ1OWiyrLd3ZgITcaPaQNSkx6GdvKmP1P8GrA3A50vUqZs/4Sq4OByGeTmBxoG7ZvOxwVb0nTCgaFIyAYun9pOpHTFj+Sjbn2klBYff5hs7ouYw2Q1Sv1swSf5eMbCHv6ceyaANy90xWiXfDMTwXV5F+b+PoxkXKBrLIwaecqpVpH5jfNpS4T5Q3baw05fx/TbnQtVI+WVhZyB75I8scN6fN8QNxOc0PIlefg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NntRHz1eL/eP5FB6BOzT3f4GRfTlqF8ZAQZ8DiU6mI0=;
 b=EuKKxMLMIT/7GL575nPLGzXbTmP9nnnBXIoUVTK1NkfNCDbRtdlYoPQlFrO6clWzLa5N0WTap9FygUR3Lc5BhnMlUUBGyMr/UXJ2HXL/OeioTBHOsD23lSMhVKcNbyam0KCFsMMb+JDR2yzH/0Kh5fJ2QT2VBqIgSLLSjD/EqjkoKBU9x+zQs0l2ek3noO4V4nCg7psK/BTRUGEWvbubdEJd1iE+U9kRzpgyZQ6z8LaXQnm7jF4XAAH5IRXLaTtN52q7pM/wWzCXk/A9MVP3dpd0Wz8BCl1cwa4oRrKvBgMY9uVatgB45kTT0z3wMQEeyty7NYVVpRwjurtE7sJKqQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NntRHz1eL/eP5FB6BOzT3f4GRfTlqF8ZAQZ8DiU6mI0=;
 b=qPRpXtIcri4FHLadeTRs0e9vVxsOjZb+ipiq7L9U/HGwDb/nKNjSHiz2pGXOCHv1ac7HqQww2bMfwujiC6SMJ67aiQFCaGv/Qy/21P2phPOwtNQG1/3v8J9iecTq/FH70+vcqvHPoIuoYejmHwW6cxRhNbJhYRHF2Q5wgOWkdmw=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by BN0PR10MB5319.namprd10.prod.outlook.com (2603:10b6:408:129::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6838.33; Tue, 3 Oct
 2023 17:13:01 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::511e:308b:285c:4dc9]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::511e:308b:285c:4dc9%4]) with mapi id 15.20.6838.024; Tue, 3 Oct 2023
 17:13:01 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Cc: dfirblog@gmail.com
Subject: [SECURITY PATCH 6/6] fs/ntfs: Make code more readable
Date: Tue,  3 Oct 2023 19:12:28 +0200
Message-Id: <20231003171228.17251-6-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <ZRxK8s4nQV2jBq/9@tomti.i.net-space.pl>
References: <ZRxK8s4nQV2jBq/9@tomti.i.net-space.pl>
X-ClientProxiedBy: WA2P291CA0027.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::18) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|BN0PR10MB5319:EE_
X-MS-Office365-Filtering-Correlation-Id: e809766f-f2b0-480b-8d7a-08dbc433ff51
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: UR2cYkp4N/nwQWcDHtC8Ql60O+6rJQgAFnSAFTrnr9+huD1lv0HH44UqjB+86AblF7tCeeIceouumwUa7l/fzMKPM8RZFEPcx6CJEAcR2g8jmGp/kO3bldItsYZNGBIx2XVbINN+KNLRfV3mRh1C5Olj5pgO/LeM4pRk00ddzcKHgSZUBDl5avL8BaXhxN+RLRJBrrEeGc34eCqaa41qEQaIYHg/nimD0Tcektxnse77IXhl+4R7jwjFP2O8ZQ+i/SY14leWIt5w+gi4qyHncCJf93iTJkOtbLHr8Lg9mDXvAe9bveJjY2TI+kv0I8R0+1tfv0+SGJCt8kAZkm+gip3b31tIpRFYtcHTX0H7q5oCzSCS2O6WuhppgS8SNiTfRirX2Rj+/mAwPWzu6kZaZSBP/5TF92QB4tZxfFvuAXsvQE153KDVxByzDWZc4jidnzt/9M6jCstkg8xbjs53WvraOVTrgTpCU58uAS6jg2LtWfsddtrbDSBmtB9O9LK1TB/vmCAJvyMlXCCg2ktCmk78raOjf++6dRbAubyEPBz3vf/pzfABFuOi6s2NvPme
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(366004)(396003)(39860400002)(346002)(376002)(136003)(230922051799003)(186009)(64100799003)(451199024)(1800799009)(2906002)(83380400001)(86362001)(36756003)(38100700002)(316002)(6916009)(66476007)(66946007)(66556008)(6512007)(6506007)(1076003)(41300700001)(6486002)(2616005)(6666004)(478600001)(4326008)(8676002)(44832011)(5660300002)(26005)(8936002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?GjZBdWYHTZAA05F4Bgul+xliP+OWIltTq2MSHmToHypqCr3ZDvzvpi/xbvFK?=
 =?us-ascii?Q?oEKdUt0cEZ9qmO7XwInr9E3bp0sODeE2cBgp+QBzDNXeDex4c88RLS3LJLNW?=
 =?us-ascii?Q?IvODDxl8hnZ5ujlfZpb+6Q5nKPNnoQ+cfDMasUq4b2TDWWD4YXhynEn1V1rk?=
 =?us-ascii?Q?5trnko+KkPns5VKsrgilWMIWNFDge/2Zk9ik/q7qpE8jhxPCTA8e8rqqxh6W?=
 =?us-ascii?Q?ZJkN/kSzd4NIOlwxgvniFHUpIQ9s4MS25p/U9YTDCVeklOauO4oXuDEPjA2k?=
 =?us-ascii?Q?RBdITVhVOAgys4EoBrIlTNc9rO1eAotynD11s0RuMpy4uMrFKxuF1joPDwNS?=
 =?us-ascii?Q?e/akYG1NK+pxPL3USoK7mGVARkHMpk7noeJgYiLYtrurgGy65lL90HblRbuY?=
 =?us-ascii?Q?H6raJViNOT3HStKCS2P0JzbPAHUL5YG/RfcxJ4TXuUM9JZk0ATVXUAtydJ82?=
 =?us-ascii?Q?kQMXCzXic26MV4OBQoARIQrNF0NoMd25qmch3SiFSMk++beogPT9+gtwxSzV?=
 =?us-ascii?Q?lRpFjYMkvKgN9FsPwGmblw0XITjkc78qY/LoAgGiZliQVYIq6OHqu/33RMlk?=
 =?us-ascii?Q?eySSO5tg4qF96RCIWWndH8M31cyuvbJNzqnm/DWgkrEd9dcMJPguAJrHhY+g?=
 =?us-ascii?Q?XwqBxQ5kKznXwRJPgQtzOVfqvtt2MZbFgwHjMyaTDUnzM1/HEL8zk+2N0aOv?=
 =?us-ascii?Q?TEAjXg0HJ/9qTlomq/ae7LNrPPB2Bo6IxuLueBHT7uVEl2ZQFYagZb0zGj2v?=
 =?us-ascii?Q?3x8dfufNcd365d7ECJEN4JiWwImSDmqzcCAUGXqeiZTaFTAbqbPMrQ+KS3v1?=
 =?us-ascii?Q?VdBVtOf/YQwOTrq5llEZIw6rc+pdqIvmGKKzXIWatFZYJFLZFQZ1QE+urdOg?=
 =?us-ascii?Q?Lfu+MYXN+cXWx6kZWs2HjfiSeagr19od5c+9lG3hhR5mxPCmn6ZJ3Oiq0DAc?=
 =?us-ascii?Q?pEVvkRqizvjpSom0XeUFzstHGUHEZAU3ivvzPpftz+WZoCfz35/jiN0MknEZ?=
 =?us-ascii?Q?jQ4Us9ZVYHqnzg8G/qzQD0jhrfkAIqAhJWH7mCh51ZiYeqIn+wT5xiTIyDbz?=
 =?us-ascii?Q?WxlKNlj8GqklzmGslKIu79Fea4Vu+UAhB0fFmWAE+jVooRSZF4Pjx7Jtmf0R?=
 =?us-ascii?Q?9TMd0Uc4Yf0LDuDy7rCUdckqaZpJtKSIAhTugleYJIAJyUdLPv/oYKn1WfOT?=
 =?us-ascii?Q?x6SuOBnywjyuSAKxYHjfsNvyPuAj+CJJbeiXL8uN6l8yo2GYWQBr7DDjC5go?=
 =?us-ascii?Q?D0Xc6W5u6o0IAHr86sMRakF1b+pw1vPOEC7J2uwpfy/uVLuW7Kn0uo8+WnzK?=
 =?us-ascii?Q?78XdCtlfBxk6eh2/sANV0mTXWBjvitstMIildtvtecN2aPEAh1dyDTmIkNeJ?=
 =?us-ascii?Q?LTpAk0b1k0YfbahqOb2W41U/UFabCKLfP9xrUyam+YaMsJq7WwY/HTzKn0WK?=
 =?us-ascii?Q?IEzoUqVbyaLG5uuqNHLOFFuPWMoyQxECq/I+9lqFMFRZ5k6WBSOr+Oaoi8EM?=
 =?us-ascii?Q?ZbMNSPuvgF0moawBITY1vQLtmZVuRhsfJuziIQ5H1khra93q/vgRy05lKeHR?=
 =?us-ascii?Q?EzGXgNhCEaXfI0HiYv7NFegKugjtHrVVSwueLw+4?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: l9SA1g4hH6frByuQDu56yPiIoKC/XOVmXtP0bUx47yWQUws/8Egysvd2a15XQSYAN3JY1cejcqYbOG0kQIZrGNuAK5iih0hpVIpkPc5JAPhQN6DdC5tLN+jkBpw7UJoIRmK16K6o2T7tRUpNmCPqOM3UHGeRRDpyC3F+oSngm/r/7+K+zcMNtt8TJCdvYTZA222zwz/9H1x3YCTGPw62PM4peVCWhKTrveT+lKqnCFj6/hUYLNWMA4rL0sxEhWT3s3KOFdbxtIsmrdZ4JI4zyuc4Y+qZDCXAm43dSkw+0Eys6Fn9NzxWbApC5m8T+m/e++gqUb4xrgl+l8pUDjwIZsBExkHpOsERJe6IKDWOF6BumE//9h4pFz85dTU88MZdyQzuFfA2vWo2uuDUGnEUSDclv9RcsTE2/8xYBrzc5bdzJ4EhIKHnkrm9gkYEqHV72afaJl57SsywYQEgmLA4t3Sk42y0RH1NZrD/6MaW1O57cv8UETiDO1nGMkuS5xAuq1eyV/L3AndKvzwxCnAlL6KPjjgJVhpwGuV/WANYnAddlqO25QEc0tlJaC7aKS0VDDZSK/aMalRzVWwy8VJFwUiufdWcGAacYWGJGQrIqVEhmgnmxatIDLO6/mkOfEnw+g8W86LDj+wNDxlxCF6tAJlbeORpITlWqIHlVN4km54NVfPPKoPUt59KofKtFTViA/L9K63IoqSr/0oJS5qszUMbARwO5pDHjYOW0u7lQYIE4pm7hyRWBOBbygsMRhI3MxmUrKvhGPrEliimSe8Oww==
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e809766f-f2b0-480b-8d7a-08dbc433ff51
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Oct 2023 17:13:00.9539 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: s4KZ+XG2U7SItckH2HQdQfS3JqOwepE1tt7m0Fbml6IAbJHyf3pBuu9Wbsv/6WVtN7Hi/OSVvjh3iXi9BguRow==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB5319
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.267,Aquarius:18.0.980,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-10-03_15,2023-10-02_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxlogscore=999 mlxscore=0
 spamscore=0 malwarescore=0 suspectscore=0 phishscore=0 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2309180000
 definitions=main-2310030131
X-Proofpoint-GUID: fKHYEte3FFMBGryzAdca4_YSEGjda2lb
X-Proofpoint-ORIG-GUID: fKHYEte3FFMBGryzAdca4_YSEGjda2lb
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogTWF4aW0gU3VoYW5vdiA8ZGZpcmJsb2dAZ21haWwuY29tPgoKTW92ZSBzb21lIGNhbGxz
IHVzZWQgdG8gYWNjZXNzIE5URlMgYXR0cmlidXRlIGhlYWRlciBmaWVsZHMgaW50bwpmdW5jdGlv
bnMgd2l0aCBodW1hbi1yZWFkYWJsZSBuYW1lcy4KClN1Z2dlc3RlZC1ieTogRGFuaWVsIEtpcGVy
IDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KU2lnbmVkLW9mZi1ieTogTWF4aW0gU3VoYW5vdiA8
ZGZpcmJsb2dAZ21haWwuY29tPgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lw
ZXJAb3JhY2xlLmNvbT4KLS0tCiBncnViLWNvcmUvZnMvbnRmcy5jIHwgNDggKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrLS0tLS0tLS0tLS0tLS0tCiAxIGZpbGUgY2hhbmdlZCwgMzMg
aW5zZXJ0aW9ucygrKSwgMTUgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2Zz
L250ZnMuYyBiL2dydWItY29yZS9mcy9udGZzLmMKaW5kZXggZmY1ZTM3NDBmLi5kZTQzNWFhMTQg
MTAwNjQ0Ci0tLSBhL2dydWItY29yZS9mcy9udGZzLmMKKysrIGIvZ3J1Yi1jb3JlL2ZzL250ZnMu
YwpAQCAtNTIsNiArNTIsMjQgQEAgdTY0YXQgKHZvaWQgKnB0ciwgZ3J1Yl9zaXplX3Qgb2ZzKQog
ICByZXR1cm4gZ3J1Yl9sZV90b19jcHU2NCAoZ3J1Yl9nZXRfdW5hbGlnbmVkNjQgKChjaGFyICop
IHB0ciArIG9mcykpOwogfQogCitzdGF0aWMgZ3J1Yl91aW50MTZfdAorZmlyc3RfYXR0cl9vZmYg
KHZvaWQgKm1mdF9idWZfcHRyKQoreworICByZXR1cm4gdTE2YXQgKG1mdF9idWZfcHRyLCAweDE0
KTsKK30KKworc3RhdGljIGdydWJfdWludDE2X3QKK3Jlc19hdHRyX2RhdGFfb2ZmICh2b2lkICpy
ZXNfYXR0cl9wdHIpCit7CisgIHJldHVybiB1MTZhdCAocmVzX2F0dHJfcHRyLCAweDE0KTsKK30K
Kworc3RhdGljIGdydWJfdWludDMyX3QKK3Jlc19hdHRyX2RhdGFfbGVuICh2b2lkICpyZXNfYXR0
cl9wdHIpCit7CisgIHJldHVybiB1MzJhdCAocmVzX2F0dHJfcHRyLCAweDEwKTsKK30KKwogZ3J1
Yl9udGZzY29tcF9mdW5jX3QgZ3J1Yl9udGZzY29tcF9mdW5jOwogCiBzdGF0aWMgZ3J1Yl9lcnJf
dApAQCAtMTA2LDcgKzEyNCw3IEBAIGluaXRfYXR0ciAoc3RydWN0IGdydWJfbnRmc19hdHRyICph
dCwgc3RydWN0IGdydWJfbnRmc19maWxlICptZnQpCiB7CiAgIGF0LT5tZnQgPSBtZnQ7CiAgIGF0
LT5mbGFncyA9IChtZnQgPT0gJm1mdC0+ZGF0YS0+bW1mdCkgPyBHUlVCX05URlNfQUZfTU1GVCA6
IDA7Ci0gIGF0LT5hdHRyX254dCA9IG1mdC0+YnVmICsgdTE2YXQgKG1mdC0+YnVmLCAweDE0KTsK
KyAgYXQtPmF0dHJfbnh0ID0gbWZ0LT5idWYgKyBmaXJzdF9hdHRyX29mZiAobWZ0LT5idWYpOwog
ICBhdC0+YXR0cl9lbmQgPSBhdC0+ZW1mdF9idWYgPSBhdC0+ZWRhdF9idWYgPSBhdC0+c2J1ZiA9
IE5VTEw7CiB9CiAKQEAgLTE1NCw3ICsxNzIsNyBAQCBmaW5kX2F0dHIgKHN0cnVjdCBncnViX250
ZnNfYXR0ciAqYXQsIGdydWJfdWludDhfdCBhdHRyKQogCQkgICAgcmV0dXJuIE5VTEw7CiAJCX0K
IAotCSAgICAgIG5ld19wb3MgPSAmYXQtPmVtZnRfYnVmW3UxNmF0IChhdC0+ZW1mdF9idWYsIDB4
MTQpXTsKKwkgICAgICBuZXdfcG9zID0gJmF0LT5lbWZ0X2J1ZltmaXJzdF9hdHRyX29mZiAoYXQt
PmVtZnRfYnVmKV07CiAJICAgICAgd2hpbGUgKCpuZXdfcG9zICE9IDB4RkYpCiAJCXsKIAkJICBp
ZiAoKCpuZXdfcG9zID09ICphdC0+YXR0cl9jdXIpCkBAIC0yMTMsNyArMjMxLDcgQEAgZmluZF9h
dHRyIChzdHJ1Y3QgZ3J1Yl9udGZzX2F0dHIgKmF0LCBncnViX3VpbnQ4X3QgYXR0cikKIAl9CiAg
ICAgICBlbHNlCiAJewotCSAgYXQtPmF0dHJfbnh0ID0gYXQtPmF0dHJfZW5kICsgdTE2YXQgKHBh
LCAweDE0KTsKKwkgIGF0LT5hdHRyX254dCA9IGF0LT5hdHRyX2VuZCArIHJlc19hdHRyX2RhdGFf
b2ZmIChwYSk7CiAJICBhdC0+YXR0cl9lbmQgPSBhdC0+YXR0cl9lbmQgKyB1MzJhdCAocGEsIDQp
OwogCSAgcGFfZW5kID0gYXQtPm1mdC0+YnVmICsgKGF0LT5tZnQtPmRhdGEtPm1mdF9zaXplIDw8
IEdSVUJfTlRGU19CTEtfU0hSKTsKIAl9CkBAIC0zOTksMjAgKzQxNywyMCBAQCByZWFkX2RhdGEg
KHN0cnVjdCBncnViX250ZnNfYXR0ciAqYXQsIGdydWJfdWludDhfdCAqcGEsIGdydWJfdWludDhf
dCAqZGVzdCwKIAogICBpZiAocGFbOF0gPT0gMCkKICAgICB7Ci0gICAgICBpZiAob2ZzICsgbGVu
ID4gdTMyYXQgKHBhLCAweDEwKSkKKyAgICAgIGlmIChvZnMgKyBsZW4gPiByZXNfYXR0cl9kYXRh
X2xlbiAocGEpKQogCXJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfRlMsICJyZWFkIG91
dCBvZiByYW5nZSIpOwogCi0gICAgICBpZiAodTMyYXQgKHBhLCAweDEwKSA+IChhdC0+bWZ0LT5k
YXRhLT5tZnRfc2l6ZSA8PCBHUlVCX05URlNfQkxLX1NIUikpCisgICAgICBpZiAocmVzX2F0dHJf
ZGF0YV9sZW4gKHBhKSA+IChhdC0+bWZ0LT5kYXRhLT5tZnRfc2l6ZSA8PCBHUlVCX05URlNfQkxL
X1NIUikpCiAJcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9GUywgInJlc2lkZW50IGF0
dHJpYnV0ZSB0b28gbGFyZ2UiKTsKIAogICAgICAgaWYgKHBhID49IGF0LT5tZnQtPmJ1ZiArIChh
dC0+bWZ0LT5kYXRhLT5tZnRfc2l6ZSA8PCBHUlVCX05URlNfQkxLX1NIUikpCiAJcmV0dXJuIGdy
dWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9GUywgInJlc2lkZW50IGF0dHJpYnV0ZSBvdXQgb2YgcmFu
Z2UiKTsKIAotICAgICAgaWYgKHUxNmF0IChwYSwgMHgxNCkgKyB1MzJhdCAocGEsIDB4MTApID4K
KyAgICAgIGlmIChyZXNfYXR0cl9kYXRhX29mZiAocGEpICsgcmVzX2F0dHJfZGF0YV9sZW4gKHBh
KSA+CiAJICAoZ3J1Yl9hZGRyX3QpIGF0LT5tZnQtPmJ1ZiArIChhdC0+bWZ0LT5kYXRhLT5tZnRf
c2l6ZSA8PCBHUlVCX05URlNfQkxLX1NIUikgLSAoZ3J1Yl9hZGRyX3QpIHBhKQogCXJldHVybiBn
cnViX2Vycm9yIChHUlVCX0VSUl9CQURfRlMsICJyZXNpZGVudCBhdHRyaWJ1dGUgb3V0IG9mIHJh
bmdlIik7CiAKLSAgICAgIGdydWJfbWVtY3B5IChkZXN0LCBwYSArIHUxNmF0IChwYSwgMHgxNCkg
KyBvZnMsIGxlbik7CisgICAgICBncnViX21lbWNweSAoZGVzdCwgcGEgKyByZXNfYXR0cl9kYXRh
X29mZiAocGEpICsgb2ZzLCBsZW4pOwogICAgICAgcmV0dXJuIDA7CiAgICAgfQogCkBAIC01NTYs
NyArNTc0LDcgQEAgaW5pdF9maWxlIChzdHJ1Y3QgZ3J1Yl9udGZzX2ZpbGUgKm1mdCwgZ3J1Yl91
aW50NjRfdCBtZnRubykKIAkJCSAgICh1bnNpZ25lZCBsb25nIGxvbmcpIG1mdG5vKTsKIAogICAg
ICAgaWYgKCFwYVs4XSkKLQltZnQtPnNpemUgPSB1MzJhdCAocGEsIDB4MTApOworCW1mdC0+c2l6
ZSA9IHJlc19hdHRyX2RhdGFfbGVuIChwYSk7CiAgICAgICBlbHNlCiAJbWZ0LT5zaXplID0gdTY0
YXQgKHBhLCAweDMwKTsKIApAQCAtODA1LDcgKzgyMyw3IEBAIGdydWJfbnRmc19pdGVyYXRlX2Rp
ciAoZ3J1Yl9mc2hlbHBfbm9kZV90IGRpciwKIAkgICh1MzJhdCAoY3VyX3BvcywgMHgxOCkgIT0g
MHg0OTAwMjQpIHx8CiAJICAodTMyYXQgKGN1cl9wb3MsIDB4MUMpICE9IDB4MzAwMDMzKSkKIAlj
b250aW51ZTsKLSAgICAgIGN1cl9wb3MgKz0gdTE2YXQgKGN1cl9wb3MsIDB4MTQpOworICAgICAg
Y3VyX3BvcyArPSByZXNfYXR0cl9kYXRhX29mZiAoY3VyX3Bvcyk7CiAgICAgICBpZiAoKmN1cl9w
b3MgIT0gMHgzMCkJLyogTm90IGZpbGVuYW1lIGluZGV4ICovCiAJY29udGludWU7CiAgICAgICBi
cmVhazsKQEAgLTgzNCw3ICs4NTIsNyBAQCBncnViX250ZnNfaXRlcmF0ZV9kaXIgKGdydWJfZnNo
ZWxwX25vZGVfdCBkaXIsCiAJewogICAgICAgICAgIGludCBpc19yZXNpZGVudCA9IChjdXJfcG9z
WzhdID09IDApOwogCi0gICAgICAgICAgYml0bWFwX2xlbiA9ICgoaXNfcmVzaWRlbnQpID8gdTMy
YXQgKGN1cl9wb3MsIDB4MTApIDoKKyAgICAgICAgICBiaXRtYXBfbGVuID0gKChpc19yZXNpZGVu
dCkgPyByZXNfYXR0cl9kYXRhX2xlbiAoY3VyX3BvcykgOgogICAgICAgICAgICAgICAgICAgICAg
ICAgdTMyYXQgKGN1cl9wb3MsIDB4MjgpKTsKIAogICAgICAgICAgIGJtcCA9IGdydWJfbWFsbG9j
IChiaXRtYXBfbGVuKTsKQEAgLTg1NSwxNCArODczLDE0IEBAIGdydWJfbnRmc19pdGVyYXRlX2Rp
ciAoZ3J1Yl9mc2hlbHBfbm9kZV90IGRpciwKIAkJICBnb3RvIGRvbmU7CiAJCX0KIAotICAgICAg
ICAgICAgICBpZiAodTE2YXQgKGN1cl9wb3MsIDB4MTQpICsgdTMyYXQgKGN1cl9wb3MsIDB4MTAp
ID4KKyAgICAgICAgICAgICAgaWYgKHJlc19hdHRyX2RhdGFfb2ZmIChjdXJfcG9zKSArIHJlc19h
dHRyX2RhdGFfbGVuIChjdXJfcG9zKSA+CiAJCSAgKGdydWJfYWRkcl90KSBhdC0+bWZ0LT5idWYg
KyAoYXQtPm1mdC0+ZGF0YS0+bWZ0X3NpemUgPDwgR1JVQl9OVEZTX0JMS19TSFIpIC0gKGdydWJf
YWRkcl90KSBjdXJfcG9zKQogCQl7CiAJCSAgZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0ZTLCAi
cmVzaWRlbnQgYml0bWFwIG91dCBvZiByYW5nZSIpOwogCQkgIGdvdG8gZG9uZTsKIAkJfQogCi0g
ICAgICAgICAgICAgIGdydWJfbWVtY3B5IChibXAsIGN1cl9wb3MgKyB1MTZhdCAoY3VyX3Bvcywg
MHgxNCksCisgICAgICAgICAgICAgIGdydWJfbWVtY3B5IChibXAsIGN1cl9wb3MgKyByZXNfYXR0
cl9kYXRhX29mZiAoY3VyX3BvcyksCiAgICAgICAgICAgICAgICAgICAgICAgICAgICBiaXRtYXBf
bGVuKTsKIAkgICAgfQogICAgICAgICAgIGVsc2UKQEAgLTEyMjYsMTIgKzEyNDQsMTIgQEAgZ3J1
Yl9udGZzX2xhYmVsIChncnViX2RldmljZV90IGRldmljZSwgY2hhciAqKmxhYmVsKQogICAgICAg
Z290byBmYWlsOwogICAgIH0KIAotICBpZiAoKHBhKSAmJiAocGFbOF0gPT0gMCkgJiYgKHUzMmF0
IChwYSwgMHgxMCkpKQorICBpZiAoKHBhKSAmJiAocGFbOF0gPT0gMCkgJiYgKHJlc19hdHRyX2Rh
dGFfbGVuIChwYSkpKQogICAgIHsKICAgICAgIGludCBsZW47CiAKLSAgICAgIGxlbiA9IHUzMmF0
IChwYSwgMHgxMCkgLyAyOwotICAgICAgcGEgKz0gdTE2YXQgKHBhLCAweDE0KTsKKyAgICAgIGxl
biA9IHJlc19hdHRyX2RhdGFfbGVuIChwYSkgLyAyOworICAgICAgcGEgKz0gcmVzX2F0dHJfZGF0
YV9vZmYgKHBhKTsKICAgICAgIGlmIChtZnQtPmJ1ZiArIChtZnQtPmRhdGEtPm1mdF9zaXplIDw8
IEdSVUJfTlRGU19CTEtfU0hSKSAtIHBhID49IDIgKiBsZW4pCiAgICAgICAgICpsYWJlbCA9IGdl
dF91dGY4IChwYSwgbGVuKTsKICAgICAgIGVsc2UKLS0gCjIuMTEuMAoKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
