Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mgCy0-0003E2-PX
	for mharc-grub-devel@gnu.org; Thu, 28 Oct 2021 17:29:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39142)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1mgCxy-0003Bc-1w
 for grub-devel@gnu.org; Thu, 28 Oct 2021 17:29:42 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:43336)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1mgCxv-0007du-5U
 for grub-devel@gnu.org; Thu, 28 Oct 2021 17:29:41 -0400
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.1.2/8.16.1.2) with SMTP id 19SKGY1J020637
 for <grub-devel@gnu.org>; Thu, 28 Oct 2021 21:29:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2021-07-09;
 bh=Q4IBsDG7AGBPe4ObSeaKp9SqCJ13ox7QB8FtfMlCC0I=;
 b=dU+mFq1idMgXGmVVzn/ZFxAyYpxuGYnI7Y/364Rdvt3c8JLAKUQavyQxXxiNDaCy0Q3P
 IyBho+nIFJAVrMCK98VlCbaYyfZveFugM27akoEH+8o2g/Dc6lrr/Se9/AyTtdcYCg6U
 nNyrhyRXI0Lmf4olWE7Wq6Bj5ZuhkHoN6+ZEU0qNspbA/HmngrMuu2W963yX3stkj6eZ
 xVKs32/y33rJUsWUbEdac5mfT6fDejx9LscqDGHh5t4NJaNrIAZ4TUOaTZQzAqmF+g76
 0W5R0xNe4YyHmjtImQVLf4PgFIw9x1i3g3UFtGYhWaXCAkSXlf+eAfg7WhzyrZXsw2oi cQ== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by mx0b-00069f02.pphosted.com with ESMTP id 3byjkf539u-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Thu, 28 Oct 2021 21:29:34 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.1.2/8.16.1.2) with SMTP id 19SLFMiE178010
 for <grub-devel@gnu.org>; Thu, 28 Oct 2021 21:29:26 GMT
Received: from nam02-sn1-obe.outbound.protection.outlook.com
 (mail-sn1anam02lp2040.outbound.protection.outlook.com [104.47.57.40])
 by aserp3030.oracle.com with ESMTP id 3bx4gc6582-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Thu, 28 Oct 2021 21:29:25 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=ZEASots/SSZO+nBWZatu1bW3NtafAIDgqlmyYaYej8hH3A0jX1nLwrRJtdGOtXFmOLPD5/ev1V8lUL2NQrKi/nHkVqg9mjXFCJFJwITZLFpnK+jEcgjgkDfDBYWNShoQQoMDF/nVRt+B0B9XBoha3xv1l8hInT9hw8n2xbf8QdO3b1aGe8pchAhihfbRGjFSbfZjdkAxXrN5HBGpqkuzIFZoWPv43Vt7NrgAt8UFwHBZEfnbRKS8eF+0Rf/aoJJ0c4A/sEs4+uOc9rNnVeWppYNC6t0o5AjDLBP5E9asb2/Fj0RwEKtV9Ab6WXcolfaDMeE4Q16OK1GMb3Seu+0Opw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Q4IBsDG7AGBPe4ObSeaKp9SqCJ13ox7QB8FtfMlCC0I=;
 b=Gx+2Rm7n7MB5yO94EgR7CryEQ/MwZRq33dmgNuKnAvXNanFJPtrBA9fV3iE7168qAJQjXIJMBwS4GfKNDSd/cFMcsn/3h2tUFfAlfz9CCDgW8CdvdivCc2lE/6Y6EafA2K7hmCTASOCu2/KlT4ySTj94X0o3HTxm5i03cf4/adltpM82VcPe1jLv+fpiFyVXctHRQwvJmQxG8wW7fKYUNM9f7z3lrdx1WivEG/d8/y86uQe4vungyb9DlEVaykAv/s3P1WfSgHKv/KTraG0YNed1BDa86BKaEUuRkK5h0WGQr38fEzBKyx+EiiPwnt9Lc2hxOO/nsT+kQIue/BR3gg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Q4IBsDG7AGBPe4ObSeaKp9SqCJ13ox7QB8FtfMlCC0I=;
 b=Csc3P8k6TbG1XVUin9TelBllnuJVDD6kMMVI6BpmOx0OxkMIDDAFCzjx58ON3yeF8XOyiU2XlkLvoRvs4ErmIrF9+XHx6phf0AmvGszlrg5OsQZKdIe10EWOwK5B0xhVHIRhHki+ARaNhXBSqvqk9TD2xlVEe/8dLcPl5nLBE7k=
Authentication-Results: oracle.com; dkim=none (message not signed)
 header.d=none;oracle.com; dmarc=none action=none header.from=oracle.com;
Received: from CO6PR10MB5426.namprd10.prod.outlook.com (2603:10b6:5:35e::22)
 by CO1PR10MB4548.namprd10.prod.outlook.com (2603:10b6:303:97::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4649.15; Thu, 28 Oct
 2021 21:29:24 +0000
Received: from CO6PR10MB5426.namprd10.prod.outlook.com
 ([fe80::8ce2:5d61:63af:eb84]) by CO6PR10MB5426.namprd10.prod.outlook.com
 ([fe80::8ce2:5d61:63af:eb84%9]) with mapi id 15.20.4649.015; Thu, 28 Oct 2021
 21:29:24 +0000
Date: Thu, 28 Oct 2021 23:29:16 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Darren Kenny <darren.kenny@oracle.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 0/6] Fix some Coverity low-hanging bugs
Message-ID: <20211028212916.zwb6obdgft6olw5i@tomti.i.net-space.pl>
References: <cover.1635260363.git.darren.kenny@oracle.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1635260363.git.darren.kenny@oracle.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-ClientProxiedBy: AM6PR10CA0073.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:209:8c::14) To CO6PR10MB5426.namprd10.prod.outlook.com
 (2603:10b6:5:35e::22)
MIME-Version: 1.0
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM6PR10CA0073.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:209:8c::14) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4628.22 via Frontend Transport; Thu, 28 Oct 2021 21:29:23 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: fe23d357-97f6-4625-47f5-08d99a5a0369
X-MS-TrafficTypeDiagnostic: CO1PR10MB4548:
X-Microsoft-Antispam-PRVS: <CO1PR10MB4548E7CD93EF997BA9F69D57E3869@CO1PR10MB4548.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:9508;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: O1er/PC+9wp3L9JGIm946cYwpZODTfVNN+lqOEOeuuslppoFwzmFp5IOcoMj9mEmN7EJEvRbuGp9augeTQ5pz+jYB9DhuknrM1Gjj3MA+sZ4ZgT2cf7o5+RdfqzjqPGO0fk8oGagmENNhK5PNmb6DcfQkzzmDR0IGTy8O9twNsJZzNxmUhDhOxeh6eU4VPDgvC5G+wDkP7fQeZ2Y6RB6ApYVxQX5YKQp57fbNJkBvqUK7khpyThSKF7QoyS/38PjPvrF4/VEbpFEaxS59rRnBDIGuunNUABeJNkF8wSBQaSwUMzkQbaUV6LuM9nRoPY9rczZ4rCO6/9K7b2ter/3lD+y+ZExFrb3zc7f4QJpmnpMTzi38a8KwOxbtgLjgqqUSugRkIDjmoql6cBIcvyIjaS9Vga7aTx72fp/Dopg19gjJunr9BPpze8v/yd4HxEhHgGOlLoF13jDFKtK8tlCQV/RdDnou1QS3LBFBSEMKeae0wPBccRQFAqVb5Dp+fI86mvUkhVo57LqUie6ZXojyKL6ii+KvqsI3GOBnCNR6Kn85CKGGrbIwNxALJL95+csb8VZy6O7vY57IK2PyPjjhZeHc18/xx0U2KnQ+z1/HgfpUcAnUyhWPDlN4IhFAByMtuyJSLhl//i1BwArfENJT795/5aPUHPbKzas9HvLLm3epjS0LJPWs/Dr0yh+Z/CTHoToOdl7h5/QlJWiO3s6LA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO6PR10MB5426.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(66556008)(316002)(5660300002)(1076003)(6666004)(956004)(508600001)(55016002)(6862004)(38100700002)(38350700002)(186003)(66476007)(8936002)(2906002)(4326008)(6636002)(9686003)(66946007)(6506007)(7696005)(26005)(86362001)(44832011)(8676002)(52116002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?6VPvSMaf92Uz5PGnp1/mskbgPj3IHUAGryc1MyxetiijFBaYm8jrt9BPcgO7?=
 =?us-ascii?Q?x2NHZYM3EAVLXxvteovZfAJ1fvHgtyxYdGkzaQoiMdEG2pDX37mfXSV/exi8?=
 =?us-ascii?Q?C+ke+BC/IvphL0Byd9SNUr9x0DqSMHwqMVI8xaW6t4aC4qu2p8KBiJlH0b/O?=
 =?us-ascii?Q?b5FQbtXLMabz4WP/8fkxKRfbeZ2ldhLOVEpFtjzxCX/KKbV19Jdxdqkengv7?=
 =?us-ascii?Q?J9YCrjkfBALx9oL1abS2fLOXckbKOy2P6X1rcJ+I0tWH+oiEiDQBrtdhf5jp?=
 =?us-ascii?Q?gXzUNac3wi244jGr51NVxFFAH0qqwvHYHqlitclSMg/7wYzcWqk7kXDrQLey?=
 =?us-ascii?Q?ZkROudi5ACsuj4UDp96cI6JLxyi9zO49C+D5cDYp971QS+ZONgI4g7sLy332?=
 =?us-ascii?Q?hzyYMzkjRrSco/yu6kT0/bIB/pge0/iTSFPupvQMp/X0kjszkXq6Gp498qBu?=
 =?us-ascii?Q?O/06IYRl6dx/kSaUDzaSMvmphYI77eDJ7tzthaUx0zERPB4epNnkCLHJkY6b?=
 =?us-ascii?Q?c9WN9nAEZnTXHND+POHYMUDUm8nIIiqJicL3btrlEhBaZuJu46Ar4GN0JGX7?=
 =?us-ascii?Q?5r60u9NBS+hzncWQJtSKbrtQyu7tJ4wirLC+GZc7T9V+YutKM8lgEapRLayL?=
 =?us-ascii?Q?lur5dbM12m4yeg6quyFB+kkTjhZPO9U+hNy0n4qYIT1yMcj7S1dqpVCzYsni?=
 =?us-ascii?Q?+kUVqlOMcE2LTiJft2PI4O4B9m4djxBFCu+g9y+GeN16VTD0KvFInyBTAIz7?=
 =?us-ascii?Q?1myiu9UJ9VJqMkZ4CJ2KbqRURDrtW8JerCeQ/2h2tGFEfs2csSqQdjL5IIov?=
 =?us-ascii?Q?TuxX0YS3uBrUXuKWEjWBbV9IJtdKgZ4AnzEx4rzOrwHzwcpFWIYz+q45Roye?=
 =?us-ascii?Q?naIY94ODDRt28zyI1wCPLGZMNsGVjn+pWhLFyPgVG9JPssoBmkBZ9RQ7Gf4G?=
 =?us-ascii?Q?NplW+wUcKpIVY7EMx5jPlK1FPjdTyZ3QSiXAXxLb5uFA1owLM1COoK3Bfbwx?=
 =?us-ascii?Q?9Q/X0RlwH4XXd5Ho1vhSFnDebjCP9MzYQsD8ofU6iNbPIVCV66qVgt0LbhnF?=
 =?us-ascii?Q?TmcKbNEAhrIVqx73M5GHRqPXfjJQNekavC2YfFxVJxCfoN+fCkQiD417Qio0?=
 =?us-ascii?Q?TJTX2GwysQEZbg0y6q4+Ew3vF5Hpo6KCqPKjJ6HEsKBqtAtCoBgjfILgTaP7?=
 =?us-ascii?Q?W9nJckgH1b6ezXqqz/A1gZfmAFy7V2DXSnE0t5ahB7/w+YwFlYhyRmZ/cNnM?=
 =?us-ascii?Q?ilFaMuVyoEKJdFyVx2fNauPDxTvsDEq1DLgPGopbQtphUQbdzKlZUCfMzjLg?=
 =?us-ascii?Q?y6KZkh3XTxDJStYc7n1yarXjcvdOUvCmyVG0bzWbpYlHlituZS5Q9jit15BU?=
 =?us-ascii?Q?K+AFvsQVcL/intIhPQ7LZ2S41BRvDz3mdB2rDqOvX0Bx4YmnxBEt0HiMrlUN?=
 =?us-ascii?Q?M2H5RBOZ/CQdjN5rOEJ8FmjAFZz5c1Q5tfBkjiIglJNd+V1nZ+btQ/ffFzlw?=
 =?us-ascii?Q?YvpHGOHsXQTXzP9v3GOUVCenGeFgs7Djxw3LHQDTK/AsQT55znatINhB0nL5?=
 =?us-ascii?Q?38QRnS3fMYXkz91Aa+eRVeDmGfILL/EVUCLGkFAT796g3iAME87RWOGW9EbW?=
 =?us-ascii?Q?SKkXSPDk5C3SUeRtx4gprP8=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fe23d357-97f6-4625-47f5-08d99a5a0369
X-MS-Exchange-CrossTenant-AuthSource: CO6PR10MB5426.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Oct 2021 21:29:24.7418 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: k8kLDU63tf2u3yyalM5Y/OdM7a3zG1BvRVmN/fkf6ozMxo/lgX/XHqXo2j74XaJz811n6SqCwEIzzhB5p4zs+A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR10MB4548
X-Proofpoint-Virus-Version: vendor=nai engine=6300 definitions=10151
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 mlxscore=0 phishscore=0
 suspectscore=0 mlxlogscore=999 adultscore=0 bulkscore=0 spamscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2110150000
 definitions=main-2110280111
X-Proofpoint-ORIG-GUID: P3g7WhhBEgjlpPOGtuhkiWeiSMQPOHxx
X-Proofpoint-GUID: P3g7WhhBEgjlpPOGtuhkiWeiSMQPOHxx
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 28 Oct 2021 21:29:42 -0000

On Tue, Oct 26, 2021 at 03:02:34PM +0000, Darren Kenny wrote:
> Coverity has flagged a number of small issues that should be fixed to help in
> cleaning up the code - these here are primarily memory leaks or uninitialized
> variables.
>
> In theory leaked memory is significant, but for short-lived processes it is
> minor.
>
> Similarly for unitinialized variables - some compilers will do the right thing
> and zero out the value allocated on the stack, but some won't. So it is better
> to be sure of the content that leave it open for possible misuse.
>
> Darren Kenny (6):
>   grub-install-common: Fix memory leak in copy_all()
>   grub-mkrescue: Fix memory leak in write_part()
>   grub-fstest: Fix resource leaks in cmd_cmp()
>   grub-mkfont: Fix memory leak in write_font_pf2()
>   zfs: Fix possible insecure use of chunk size in zap_leaf_array_get()
>   gzio: Fix possible use of uninitialized variable in huft_build()

For all the patches: Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Thank you for fixing these issues.

Daniel

