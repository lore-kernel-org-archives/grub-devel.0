Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 36614EC8754
	for <grub-devel@archiver.kernel.org>; Thu,  7 Sep 2023 19:57:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qeL84-0004EH-2R; Thu, 07 Sep 2023 15:57:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1qeL82-0004E3-01
 for grub-devel@gnu.org; Thu, 07 Sep 2023 15:57:26 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1qeL7u-0005YW-Dg
 for grub-devel@gnu.org; Thu, 07 Sep 2023 15:57:24 -0400
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 387JEsSi004691; Thu, 7 Sep 2023 19:57:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2023-03-30;
 bh=NE//pdDWcX6BvfRBLIXM5JlCO4aMVwdiaDNHRx84j3M=;
 b=mqkoNEDPpW8+nWjobyiZ097whtokTOCFKiGpruKMbtOfP9XUhaMtbO0JJmdCpYEMac26
 w4BcaqI+60E7LMyPTDdp3vmDrHm68DIzANPJmEY++tYjtpjsfh+qSBm2QXhwhDT+/rMn
 BBQLXzt2D6MYQNd8pWZ9cu8mvx4iU8wczbw2b5zIV2UVTYWuYBbGxERtIjOhjdbjecc1
 OV2YeMqHa8d3UeCx979T6RCqYcRECDiXZ7tx7BQ+DEwGbX1JNpLDpvatpOFv0zL27ecU
 gnNguVG/46+7CPVdovp9kk+90TqSqMn56/B2ZYPzHJXKj3XcLz5qXaXNPOHm3nGNyBn8 Cw== 
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3symgk82mt-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 07 Sep 2023 19:57:13 +0000
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 387J5nAX005040; Thu, 7 Sep 2023 19:57:12 GMT
Received: from nam02-dm3-obe.outbound.protection.outlook.com
 (mail-dm3nam02lp2043.outbound.protection.outlook.com [104.47.56.43])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3suug8689w-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 07 Sep 2023 19:57:12 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=fQ3cOQifxtdulb1abLJvMxLVuaWOp624sfRvLPz7EsthJYz42VRJh2dq0C1L5OZjC0V4NCudZrsgOQXVKPzaoB3ctWlho9wuwkK6xfR+G96CD3ugTgZKbMAJzUV/IrcpZhEgwq7VXB1yD8pY7+IQtoWx2kv5551j4KV/UX9AtnooHencA5Sj/7wJqKNuPfIH0RAv83E/VG3VDRdHmVFNVePNBtlGqDfIX+fdMTz5pvqG/0cC71Q3e+5v9OTOH5cJYk0blRMOdBCpanhwLSgzlx/6TT02DdD9pE29cfzN4m1UlC/3+xTXWKeyOGzBIoHN9TGLE1e+ATIhEMTYLZzZWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NE//pdDWcX6BvfRBLIXM5JlCO4aMVwdiaDNHRx84j3M=;
 b=mqwJTIUwbhVw8VhJxHOjVRxfCWnsKiQbdw3f7y5wK0eLrC0bY6uLDInlCaA3aRhL7bUezBYuvrkD/MS1wuTA0M95jqt+JmCdGqlfWW0wnt4HoLIJB6nbafN6zQa7aZaIEFoKbcty/4WmJ2INvlIusPwnJbOI6+N6odGqsPdiQBmKLXyX8JfDABJaVZiCNxoAesfNUK6kecUICLq7zqaDuCE8Qm1jLhjG65A0yAj7uRM+qygLOEHKsPognJloY3wiFGe+jpMUPY5T1pdrGn8kXC65MknX3Bu8FgOvey4440Ac9XPYtzsMUS7D/XYPy4G88R2yhmm8CQShu23c737gkQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NE//pdDWcX6BvfRBLIXM5JlCO4aMVwdiaDNHRx84j3M=;
 b=kaluQPFlczlmiZUrybl48wLLqcz0em4OCEMzO5guqMIuFHQPr1dDCfDLNaV10eLM7HfQcYwJXjwUd2Vdl3+ugT9yciW9i+8VUvBkEPDSFD6fYMNqxeRry8Z8DX+9PaqsDFGLEe8EshKciSIiydF1+u67Psm+o0nrXC7UBZgGeHs=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by CY8PR10MB7337.namprd10.prod.outlook.com (2603:10b6:930:7b::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6745.36; Thu, 7 Sep
 2023 19:57:10 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::7540:7f6d:b62b:90c4]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::7540:7f6d:b62b:90c4%4]) with mapi id 15.20.6768.029; Thu, 7 Sep 2023
 19:57:10 +0000
Date: Thu, 7 Sep 2023 21:57:03 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Gao Xiang <hsiangkao@linux.alibaba.com>
Cc: grub-devel@gnu.org, jefflexu@linux.alibaba.com,
 Yifan Zhao <zhaoyifan@sjtu.edu.cn>, development@efficientek.com
Subject: Re: [PATCH 1/2] fs/erofs: Add support for EROFS
Message-ID: <ZPorD9iUKeSXrzxI@tomti.i.net-space.pl>
References: <000a01d9bb0c$1b486030$51d92090$@sjtu.edu.cn>
 <20230720123726.2669f0f1@crass-HP-ZBook-15-G2>
 <e4259ffa-3fea-fc6f-3965-e76562efcecc@linux.alibaba.com>
Content-Disposition: inline
In-Reply-To: <e4259ffa-3fea-fc6f-3965-e76562efcecc@linux.alibaba.com>
X-ClientProxiedBy: WA1P291CA0023.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::7) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR10MB4822:EE_|CY8PR10MB7337:EE_
X-MS-Office365-Filtering-Correlation-Id: 01e8d795-938d-4b1c-2245-08dbafdc9f08
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: peQX6pUN00zhmRTQGnGZuw7rpIw9d9gq8WVcES243AI+MFnfs6HRM1YW2GnPpo5+Nb12idQnxkqtPIsJ0Vm/PuiYPZ5b7lqMxJt40OdRuf8GSNDjW+s0nYp95VfRBp5ZJoOsCySRyxquPP5C/L/GSaQ4uij+b8zQ9z69yDbLzLNKlvyEkTbPaizw3bhaZqAHAGbTOOQYWAYS8Cl4DVG+zg7AS+zFIzqpTNj/u7nsEX0DEKxcXDjzXgoB+PbAF4Iip1SpZqEvopEMj45iV5AhNXZSVOuR9ctgdJ4KlC8tbQIe05WKeOc2yzQaXL7hc4idD3hVvnL+SWZrNJV3oLdDQ/JgMPJaFseRFMh6G+1N8b7HzAbKEEv15dWbVEh6KC0G/9Wg+SP6Q76kX3oMxel5KurHFzH3aWph4dTkyyIU2uh1LxI1EP3CcLPe6BTP1wtLM2g9lHrIR6DTu3D8sQgIl5l0sbBevFgnILcexXo3j85i/nUvrxn7EWqJy1wYMxWocO1vheeJBeYdQnAKQ+fqR8/jFIMCkl61eR/8FQ2wtZY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(346002)(39860400002)(376002)(136003)(366004)(396003)(451199024)(186009)(1800799009)(9686003)(8676002)(8936002)(4326008)(41300700001)(44832011)(5660300002)(66556008)(316002)(6916009)(66476007)(66946007)(2906002)(38100700002)(6512007)(53546011)(26005)(86362001)(966005)(478600001)(6486002)(6506007)(6666004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?RpKqaal/M85+7aWjS/9O6GsMMssE19rNoSWWLPLK4lhIAte+O698zS09+ddH?=
 =?us-ascii?Q?yBkkkRE0xwS5NjynPbPLZH/HvF4X+BO++ZXFOXcYozoOWmVbehAGypJh/qUP?=
 =?us-ascii?Q?8dzbjqnzrrgsP6XWecNHwiFfghrtghlIPXl8gKYxYk9BYMDeJ5BcZgkYbijo?=
 =?us-ascii?Q?FYD6RbU0fyFWqGKTmAlRT2ZslkjUgXLCBRODHHwU6ppv9/lB65sROHONAQj/?=
 =?us-ascii?Q?Ur0BIe1rUbDyTWS/zbw8b9v84dEvNdZU8Oe3lYRB+3HgPdgLOozzfiOkHoVJ?=
 =?us-ascii?Q?n1QSBmbhtB35s5y+yRKsfETFhbSoXFye56m0plX+YC4SFN/EnHOThexlg+O1?=
 =?us-ascii?Q?RO9zGrksC/DFkR1/hJb9UHwA39oTAjlylwNwfKK31EXFTpMV3jNpv6BbEplb?=
 =?us-ascii?Q?mjihx2JtBKXqIsMF0w4A/iG+pbP7kk0JTDupLCLvn/mLUr2Rxzdp/stWbUWl?=
 =?us-ascii?Q?TMVeUweR2DTSX7AU8uKz4U/eDjLnI3mNqqDrZKtDKKyPkVTXnkiClzopuJWD?=
 =?us-ascii?Q?APu6akxNlycMj4MkUOrhgccSSk1g6SdGdLsg3da6JQ3oEKwMzCqBgLBBACA4?=
 =?us-ascii?Q?qK7RamYyuYA4TrTT2TxVh66drxhjPV6HXP9pjOTkumg8DuF0R3A0ngLNcHlP?=
 =?us-ascii?Q?0mI5Eknb563mSvOM2sMIdR2A5MJOgPuF22GoOutm/k9taGKq3M9JQ/+XPibe?=
 =?us-ascii?Q?bpfj4gtYZ9YzocFJZzKW+GGJUgFO4XziAAbM6Zkd0MH13h01EXWWR4fsTjxe?=
 =?us-ascii?Q?LivSE8DBr3etyukXHFzrBgoYDiVBEZgseHYjpEOojNg9hcsluf6N/4+yb+CZ?=
 =?us-ascii?Q?jxTo6LVo6Zav80Oo0tDvHtZA7RuNxu7k+CBUBreedp50gO6zTPmgiSnn0zTN?=
 =?us-ascii?Q?Ax5mfIp2J1E5HTdG60uAXp95zNQD+e3tkGF5qOu2VLAJYuZKGLT9Q/IUhcYQ?=
 =?us-ascii?Q?ERv39RqiMqlYyZbzgZz02amOrtSYBvCEdVRPGB+OWHtuaW7FLRuD5nl4hCEW?=
 =?us-ascii?Q?FUOSfdIJbMT7Dv90bpYCw2l84/WGajyfItZYgNLeclwR7DyYOXSJSyrqMEyr?=
 =?us-ascii?Q?Zq2rbEVVMqCQl1MTTNCEuOPR5uZlhG0UySk+Wg68wAtEQypQ+0nbd8qkg0ow?=
 =?us-ascii?Q?h/wYUEtqjCeTRGOv9c3HXBkNesNz/sJiRJPu13Qdt4PvYwRXIQPko8ZAAdBX?=
 =?us-ascii?Q?wTZ9BGEtrjN42id74UJCiuKgB5H4xxdmOlbbFLiCD11Mvi0kKBxBnGq7ZMLi?=
 =?us-ascii?Q?repg8khVJvNktFL2qdDW7zfPe1qBnmNej+TAvO0KNfyRTmBISe1XIGzN2xfY?=
 =?us-ascii?Q?uv5e/0NIXibXuC7/bUCKWAvpknkRT/xyJttGGCWH3LN6z03nina/u0ii493c?=
 =?us-ascii?Q?LYeEzYQu8xe4ld5amrrCnmsVeImqdEMlCB7Oewhb0hMb6XFU2nUa8OVwR6OY?=
 =?us-ascii?Q?Siw5qHtGFeVGjE5xmh1CPDE/uDymYnffB02nfLleSE7dhfiXyNGCJiYXaMHf?=
 =?us-ascii?Q?wP+8CzJ0ZYSPgkstyZMDZPkPXINQWuqWLhjCOcJJoLttXtgZH7xU5pVUnq2s?=
 =?us-ascii?Q?IsC8FCxLh9Nb6vqvpMOmI7IuPna+vRY1h6LvYp3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 2J1sjhGW7I4LzDyeMokoTjNJ+k72a2nnbarDsTBzZDpVnemyD7vcSm+ex9jQ9WiDHafguK9NmlhGL82jSKRz6ATFwRifBgjH15AZ8wexg2a+SIlTgjy1K3k/4D9bwqo3GZsUmqP11OyIsulR5J3YVPp0XWffTaUnPKcdpepxI1MdOE0I1lhneyr8i8qnVrDIafPgFFVRWhJXerkyPSk0pVW9pOMob6OJtLzGYGwsPkyhV8EDC6vCtOmXa0ZAHiMPnBWjTH7O6VcHBGa5dAOITZRtAu/JDtfdNNyrb0/GcofMUPJlyu1CSKDoS8Y/lVCKPJfmr0htLRXxSynXcAziVUOEqwtEI3sQt6zJGgkuRdTKeEx7yZeeGsWAz8UdL/PIIYfUiE6cEu6Lj/HDPhVppAxI0PkohPvUuq4oC/o6ZHvZVUZUWcy9fHEeGqILTMnqspqKPi4IJD6SexlJ4W2sWIXHX7zt6kMxsYTxeCCkZhj+Xp24sPoNmR/L3oXmr/11D/EefjSbXRf2bC2n4RwAToFEaHOl2iylY5KEG/KAD8AaLvvbTUO6cKvSvAZXRpVCOoK5SW3E0S2fPWLgIPE+Pi+nHV9dgm7agNDeIyXNTrZARdwLJ6IwU1VfjYlvLxrv7xw8Nsw0Ui/CzHYdHwr132hCzosFVxMzsx1BBaYyzqcgDAwxN7aKKWYdviOjYR8bzcLudNYaGtmd0xkkDbhUAxNBNirtf1b2lj7HwkHHhqOp0zVJ4osjqrC21lC9kWEEm5BOQ8SnPg4gvYXZ7AbDYzKA1CdMjZPLDXQ2M8mMT2oCmFONBnvsXsVtwJ83Ef0cCqbyHodEFgcQp05ZTs4v7j0z6GACCVDpba5UzYXvCg8=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 01e8d795-938d-4b1c-2245-08dbafdc9f08
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Sep 2023 19:57:10.0612 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RztINthnK4LbvLCf67sZ3cUrwacUXwUAjV4G5ctp4xmpixcc83Ulbr4QZcsefh9ubZKlTiUXImTaquHnwHPzvg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR10MB7337
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.267,Aquarius:18.0.957,Hydra:6.0.601,FMLib:17.11.176.26
 definitions=2023-09-07_12,2023-09-05_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 mlxlogscore=999
 adultscore=0 phishscore=0 bulkscore=0 mlxscore=0 suspectscore=0
 malwarescore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2308100000 definitions=main-2309070176
X-Proofpoint-GUID: x9sZz2qlrYS-aLlA47UhvFfHA-Hfsomn
X-Proofpoint-ORIG-GUID: x9sZz2qlrYS-aLlA47UhvFfHA-Hfsomn
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGkgR2FvLAoKT24gV2VkLCBTZXAgMDYsIDIwMjMgYXQgMDE6NDY6MjVQTSArMDgwMCwgR2FvIFhp
YW5nIHdyb3RlOgo+IEhpIERhbmllbCwKPgo+IE9uIDIwMjMvNy8yMSAwMTozNywgR2xlbm4gV2Fz
aGJ1cm4gd3JvdGU6Cj4gPiBPbiBUaHUsIDIwIEp1bCAyMDIzIDIxOjE0OjIyICswODAwCj4gPiA8
emhhb3lpZmFuQHNqdHUuZWR1LmNuPiB3cm90ZToKPiA+Cj4gPiA+IFRoYW5rIHlvdSBmb3IgdGhl
IHJlcGx5IQo+ID4gPgo+ID4gPiBBcyBYaWFuZyBwb2ludGVkIG91dCwgd2UgYmVsaWV2ZSB0aGF0
IHVuY29tcHJlc3NlZCBzdXBwb3J0IGZvcgo+ID4gPiBFUk9GUyBpcyBzdGlsbCB2YWx1YWJsZSwg
c28gSSB3b3VsZCBiZSB2ZXJ5IGdyYXRlZnVsIGlmIHRoaXMKPiA+ID4gc3VwcG9ydCBjb3VsZCBi
ZSBtZXJnZWQgaW50byB0aGUgR1JVQiBtYWlubGluZS4KPiA+Cj4gPiBZZXMsIEkgYmVsaWV2ZSB0
aGlzIHdpbGwgZ2V0IG1lcmdlZCBpbnRvIG1hc3Rlci4gVGhlIHF1ZXN0aW9uIGlzCj4gPiAid2hl
biIsIGFmdGVyIG9yIGJlZm9yZSByZWxlYXNlLiBOb3cgdGhhdCBJIGtub3cgdGhhdCB0aGUgY29t
cHJlc3Npb24gaXMKPiA+IG9uIGEgcGVyLWZpbGUgYmFzaXMgYW5kIHNvIHRoaXMgdmVyc2lvbiBj
YW4gc3RpbGwgYmUgd2lkZWx5IHVzZWQgKHdpdGgKPiA+IHRoZSBjb25kaXRpb24gdGhhdCB0aGUg
a2VybmVsIGFuZCBpbml0cmQgYXJlIHVuY29tcHJlc3NlZCBieSBFUk9GUyksIEkKPiA+IGFtIGlu
IHN1cHBvcnQgb2YgaGF2aW5nIHRoaXMgaW5jbHVkZWQgaW4gdGhlIHVwY29taW5nIHJlbGVhc2Uu
Cj4gPiBVbHRpbWF0ZWx5IHRoZSBkZWNpc2lvbiBpcyBEYW5pZWwncyB0aG91Z2guCj4KPiBwaW5n
Li4gTWF5IEkgYXNrIHdoYXQncyB5b3VyIG9waW5pb24gb2YgRVJPRlMgdW5jb21wcmVzc2VkIHN1
cHBvcnQKPiBmb3IgR1JVQi4gIEkgYXNzdW1lIGNvbXByZXNzZWQgRVJPRlMgc3VwcG9ydCBuZWVk
cyBtb3JlIHdvcmsgdG8gZG8sCj4gc28gY291bGQgd2Ugc3VwcG9ydCB1bmNvbXByZXNzZWQgc3Vw
cG9ydCBhcyB0aGUgZmlyc3Qgc3RlcCBzaW5jZQo+IEVST0ZTIHN1cHBvcnRzIHBlci1maWxlIGNv
bXByZXNzaW9uIGNvbmZpZ3VyYXRpb24/Cj4KPiBUaGUgdjQgdmVyc2lvbiBpcyBhbHJlYWR5IGZp
bmlzaGVkIHdpdGggR2xlbm4ncyBSVkI6Cj4gaHR0cHM6Ly9saXN0cy5nbnUub3JnL2FyY2hpdmUv
aHRtbC9ncnViLWRldmVsLzIwMjMtMDcvbXNnMDAxMDIuaHRtbAoKV2UgYXJlIGluIHRoZSBHUlVC
IDIuMTIgcmVsZWFzZSBwcm9jZXNzIGFuZCBidXN5IHdpdGggaXQuIEkgd2lsbCB0YWtlCmEgbG9v
ayBhdCB0aGUgcGF0Y2ggc2V0IGFmdGVyIHRoZSByZWxlYXNlLiBTb3JyeSBmb3IgZGVsYXkuCgo+
ID4gPiBCeSB0aGUgd2F5LCB3ZSBleHBlY3QgdG8gYnJpbmcgc3VwcG9ydCBmb3IgdGhlIEVST0ZT
IGNvbXByZXNzaW9uCj4gPiA+IHBhcnQgd2l0aGluIGEgZmV3IHdlZWtzLiBIb3dldmVyLCBBRkFJ
SywgR1JVQiBsYWNrcyBnZW5lcmljCj4gPiA+IHN1cHBvcnQgZm9yIGx6NCBjb21wcmVzc2lvbiBh
bGdvcml0aG1zLiBXb3VsZCBpdCBiZSBtb3JlCj4gPiA+IGFwcHJvcHJpYXRlIHRvIGludHJvZHVj
ZSBhIGRlZGljYXRlZCBsejQgbGlicmFyeSBmb3IgRVJPRlMsIGxpa2UKPiA+ID4gemZzLCBvciBn
ZW5lcmljIGx6NCBzdXBwb3J0IGZvciBncnViPwo+ID4KPiA+IEkgaGF2ZSBub3QgbG9va2VkIGlu
dG8gWkZTJ3MgdXNhZ2Ugb2YgaXRzIGludGVybmFsIGxpYnJhcnksIG5vciBob3cKPiA+IGhhcmQg
aXQgd291bGQgYmUgdG8gbWFrZSBpdCBhIHNlcGFyYXRlIG1vZHVsZS4gQnV0IEkgcHJlZmVyIHRo
ZQo+ID4gc2VwYXJhdGUgbW9kdWxlIGFwcHJvYWNoLiBQZXJoYXBzIERhbmllbCBjYW4gc3BlYWsg
dG8gaGlzIHByZWZlcnJlZD4gbWV0aG9kLgoKSSBhZ3JlZSB3aXRoIEdsZW5uLCBwbGVhc2UgcHV0
L21vdmUgbHo0IGNvbXByZXNzaW9uIGNvZGUgdG8gc2VwYXJhdGUgbW9kdWxlLgoKRGFuaWVsCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVs
IG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21h
aWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
