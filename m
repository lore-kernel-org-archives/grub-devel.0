Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1llZMt-0008Ty-E3
	for mharc-grub-devel@gnu.org; Tue, 25 May 2021 11:53:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42570)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1llZMr-0008Ll-MW
 for grub-devel@gnu.org; Tue, 25 May 2021 11:53:17 -0400
Received: from userp2120.oracle.com ([156.151.31.85]:53342)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1llZMp-0008KZ-5p
 for grub-devel@gnu.org; Tue, 25 May 2021 11:53:17 -0400
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
 by userp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 14PFnZQ8088247;
 Tue, 25 May 2021 15:53:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2020-01-29;
 bh=YalXY5nMdjvVMM5y4s1u+teVX4PgziHdOddulbc2Axo=;
 b=Yqo6mVdhryXKeEtC/Vexd0055BWJ7IuzaaiCLIBStnz/4VGVxJ8hIFelIl5361/aGr9f
 nGThVG/qO+plqzUIWbzkiDtoNsIKk0690vPIBfksZjZgxCuKbSNyyK+C5a50uqTGlhRW
 3SvXQXcC2QRusATIEc42g6cgSrW1+UJqq2ejkjaflWXRe5EBB2GyFH6zj/Ay82AlLD+2
 aXANzTLdDnkTJGNcmbNGlLupUOXZHldkbvMOcCGIjeZ6kWNuux264CBkW7qKsVqnoEmg
 PeEQH+b1WUczQh1lTYjBIJDKlQ75AmyQ7Xh7RKW9kvOLD8NtgSwetaL1mrg3yHKKreSp 7A== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by userp2120.oracle.com with ESMTP id 38ptkp6g93-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 25 May 2021 15:53:11 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 14PFkB9N074931;
 Tue, 25 May 2021 15:53:10 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2105.outbound.protection.outlook.com [104.47.55.105])
 by userp3020.oracle.com with ESMTP id 38qbqscjr1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 25 May 2021 15:53:10 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Qm3Wv3J6+DHSh3zrFAT0R6TKgA94hT0hAd4kU+AW9BmsQgflqPUdFLlbUwVZFnr2QdWjiYJLNksdMR/VAW3X+RhdEFvEdCdsPmhf62v8DGLvF9x5I9XAwUuVVkrFX2AojR2stVjj5Takf3vr9e76Db3WtABECNcnERRytOOjlloN8wZ8zx6mjP8epEK0CnnguxSgYBVK4CucOoCmeuCAvyA0b/mcZdAFOR9+UNSn0l1GG+k/Mgr5dtvHOJtI2OmEEBtNBC9hcdFXwIj6zhUaFbQADEyMdgUG6wxAMQ0qFX6oB3i3M79w8zHDRzUoqRNaCK1Yfb9lDBegRgfsC3W6gg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YalXY5nMdjvVMM5y4s1u+teVX4PgziHdOddulbc2Axo=;
 b=dC7tQhENJXAZD661WZPQKX/6qbnfpdH/N5fKntqrE1CB7sB0KDtFvQC/+5AEHwWtYoZxiKiWenPXLaQhgR/qocNe25Gnr9SQ2J+SBH1a/y6lbcYJw3GE9lAySuq8DcwDQtc6OFtPf0g1EL+yKJbybB/w90dEmXRqN6gmLWJaFFel5hcW4fj491jQTOCE5ZuaRooZ59XhNx1srFfpyVmKzZAjWyx0aI1b3aMmIQTjYahuLFAb/143HiUne9tHSJn8Ka7hmCYiXx/e5/GlqsnYKtOulTMu8APCpmDxwyi4jAz2aCsS2gMAwVJ4UckLQenfy27tn4uWpmFGvcslj4Evyw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YalXY5nMdjvVMM5y4s1u+teVX4PgziHdOddulbc2Axo=;
 b=Z4Te+2km8ojynCmiGmZsxPBFn/QKXudKDfYjiZbzR2Rt9QP+LgyzqrVvnGf/OYgsG8tHHmY+cuShIE0IAaSx82nz11KIvfs+DErBSba301Gh+vEuEx1FdqkEj6OliDuLNSafOcSxHSQzH22VWTykpA1ZpoizH/pA96U0+6lqF14=
Authentication-Results: redhat.com; dkim=none (message not signed)
 header.d=none;redhat.com; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB5062.namprd10.prod.outlook.com
 (2603:10b6:408:12c::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4150.26; Tue, 25 May
 2021 15:53:07 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::ed56:7043:6d81:8547]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::ed56:7043:6d81:8547%4]) with mapi id 15.20.4150.028; Tue, 25 May 2021
 15:53:07 +0000
Date: Tue, 25 May 2021 17:52:59 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: grub-devel@gnu.org, Carlos Maiolino <cmaiolino@redhat.com>,
 Eric Sandeen <esandeen@redhat.com>
Subject: Re: [2.06 RELEASE PATCH v3 0/4] Add XFS bigtime and needsrepair
 support
Message-ID: <20210525155259.2fjle2prlyh6kq3l@tomti.i.net-space.pl>
References: <20210524174007.3201036-1-javierm@redhat.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210524174007.3201036-1-javierm@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Originating-IP: [84.10.22.86]
X-ClientProxiedBy: AM6P192CA0039.EURP192.PROD.OUTLOOK.COM
 (2603:10a6:209:82::16) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM6P192CA0039.EURP192.PROD.OUTLOOK.COM (2603:10a6:209:82::16) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4173.20 via Frontend Transport; Tue, 25 May 2021 15:53:05 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 8e91a625-4889-4b27-fe0f-08d91f953029
X-MS-TrafficTypeDiagnostic: BN0PR10MB5062:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB5062B0B08CD1F2E4353780B2E3259@BN0PR10MB5062.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:8882;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: V/1+2t0e8BnJvfqyDoVCEdrGflmPjt+sm5fnV+yoI/IaLF4/z4OOn4UcWpy7Kq0Fxf+rt6vlQnbWVWVYDAkiX2U/WNI+SwDICKPkbaJgroz9mRn+EdGmWiYTPAtETuVOg1qtaX8QwxHvF5x+VmIsv1v9EDsSifofKeFGX9oN3ETXbceqbFKRZj7aznTNnuCHMJCVRS7yRJSkem8BedPZ4d92hFrNOSctYVWaCE+gHaXUPxMoWfIS6C2A3t+tsW5BzIzydkNP/n0BzAjf9LYSWa2YdHMOoicKmSucdVm/9XUwfuXoVhYVOyqRjCio2pqk4hBjRk4YImN2DZ9sn7lcJKN1AH6uFsVPkW/Gt/fq6Fn8p1BTBxfxcHDMLffsm7cDoGrf4QRta1Uhs6OIwfCboFNoD+CrhbFVWt69KDHpkDs2E7A3SfxWeOj/udKfUidRZvnSA5+EiEJBhOJUpoxq3RmhQXZilGw8R8W8jbAygMeaiabYKcN6RUQ1rtmV1N82uTqttv4hmZbePXGtMfLPLBHV4IwuPg2YgDT2jd2kaHjzAMmOd16NaD/cB9dO7IzWgRjBrbmSKgBg09J+CuntBA6KVP4GPcW6iCmcm4+NnfoNW2hEFE9sUHrfi6PhYHTvvPFRzLGNjAx+y9Yk4k/3vw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(376002)(366004)(396003)(346002)(39860400002)(136003)(8936002)(5660300002)(9686003)(6666004)(7696005)(4744005)(2906002)(4326008)(66946007)(66476007)(66556008)(6916009)(83380400001)(8676002)(52116002)(316002)(1076003)(44832011)(6506007)(956004)(26005)(186003)(16526019)(54906003)(38100700002)(38350700002)(86362001)(55016002)(478600001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?ArhkZYYc5A4t4czkiDjZTGRVkqvY+fDNY6dm9EhsQU9qQQ8AozHhuQVJ2E39?=
 =?us-ascii?Q?Hjkt/TDI6Ksy50BOYLdhNd8n7+TV4LAn2PzLcVd9GrCmQXotOSpLU635perv?=
 =?us-ascii?Q?nkAarLnDZGO7WP6qqo42ezxRZd+Nvdh1FgVpXIAYzxnTZM3/zOfPlsxRW9by?=
 =?us-ascii?Q?StWIkon5L1FtkU5GfMSusZHOUBEJdlsArCtmuNkyN+lyDjnGMbu20q3Fqeqs?=
 =?us-ascii?Q?cwBS789KOiKX5+NM5cS/tVdHAziStn1Ky1FVYdcaLFGbCTGpMdZbUPSaNhsI?=
 =?us-ascii?Q?Rkocqe58thxpHsoGVBNQ7H1feT4u6X9YRD6ZLO26Y+gdxP75iU4VBsRQR4mp?=
 =?us-ascii?Q?ApiyVWipOQddNxA+z0Pr5FCrOPUQVKUP5VNf5r+hNcAuDO6SAIZK4xyD7ptE?=
 =?us-ascii?Q?a4P+NwZVEjLUsZnb6OeauLz1t+MtMYC7Koa6WLtGwI8/gArYYv1+BlUcMNuW?=
 =?us-ascii?Q?aInYeNryWr0y9pf3bbi3EAtQ/49LJsLTWYnXi83A7nSyf2zBl9/waz/R/Mqx?=
 =?us-ascii?Q?e6uRyUDkS5626a4vtRJXWnYdgCkCvD2QqRZuxAOd9jynG8MC5lRQkVb7Ll0T?=
 =?us-ascii?Q?NBF1dffWCPDSUeQ7FNaYagR+r/x35nd9s8YybWNobM4ZfhRC3LEZpmcUVlf+?=
 =?us-ascii?Q?qV03n7iYBR2ktN5WERVzEMmwVXfnXUR76UuuhXXHpnIdXcbYcjyT697HxrwZ?=
 =?us-ascii?Q?7GnjWjl0Bw9pbDktggba0nstj7mE9M5/ufdtlByaFQyW+mJdLPGQd6JhXyFO?=
 =?us-ascii?Q?tY8HExjcx4t0TORXzvdSvz5Z0FKMUUMfL7Bp1Oi26B2XfZDOApGI1sgbVQ29?=
 =?us-ascii?Q?WIm87jSiUmR+/GDsWAsyhB4vYC0SF48H5M3t7yaukJTExQIW0etGlro48toH?=
 =?us-ascii?Q?sq/a6YgPvzlYdIUDbHbpEjPUypKSNtlupscDTIfWSPxy77aF1mzX6v4LIPUL?=
 =?us-ascii?Q?Bn6YF8c+Kyh6HoNHK0vwH/h8uPT3c6kI8L2ontZhsWxqiVdC3/e7qlxh1Juk?=
 =?us-ascii?Q?Rq3w4qipCqQbCtj7q3bSrvdIS/2YNERmFgy/mJZINJrPr29W5jUSDg5OkX+y?=
 =?us-ascii?Q?+2kiUdGzOzkDLFO1cE2dpk8j86JrPncVTuJ6n+hNpD1XPC9+6fHjMlvTaD1v?=
 =?us-ascii?Q?VWpJhuXD5mEUhlbEQ/qt+6GjIqCnUZLuFxYGeaX9MJ+5jNbpbuFGiCMU0krp?=
 =?us-ascii?Q?0zlFLga8M8ZyC8osLNSFncKDm/seNoOEQvSixORQJgOf60HmP7G4v/dGyU0e?=
 =?us-ascii?Q?TiqFuGVwJDfU/uLCCKQVyFoUNcKC/Tlqa85mB/HagUKGM9Y/Xpsr8VXpwKai?=
 =?us-ascii?Q?L9L2dDCjrslR013ewGZTppvL?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8e91a625-4889-4b27-fe0f-08d91f953029
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 May 2021 15:53:06.9711 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0Y+jPQueEl+hKI+l0J7AVFC/2dt0qgr04v97LfJr44d6nPWdal1YX9lJkqt9m/o9ZX1Pl/KPEFjefkiFMgq2wQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB5062
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9995
 signatures=668682
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 phishscore=0 bulkscore=0
 mlxlogscore=999 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2104190000
 definitions=main-2105250096
X-Proofpoint-GUID: ITz5lEEIfVPtRa11tHE2xhF7-R9Mw72c
X-Proofpoint-ORIG-GUID: ITz5lEEIfVPtRa11tHE2xhF7-R9Mw72c
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9995
 signatures=668682
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 impostorscore=0
 mlxscore=0
 suspectscore=0 bulkscore=0 adultscore=0 mlxlogscore=999 phishscore=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 spamscore=0
 priorityscore=1501 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2104190000 definitions=main-2105250096
Received-SPF: pass client-ip=156.151.31.85;
 envelope-from=daniel.kiper@oracle.com; helo=userp2120.oracle.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H2=-0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 25 May 2021 15:53:18 -0000

Hi Javier,

On Mon, May 24, 2021 at 07:40:03PM +0200, Javier Martinez Canillas wrote:
> Hello,
>
> This series contains patches to support incompat feature flags that were
> recently added to the XFS filesystem. This is needed because GRUB checks
> if the super block .sb_features_incompat field contains incompat feature
> flags that are not supported, and if that's the case it considers the SB
> invalid and fails to read any data.
>
> Since having a XFS filesystem with the bigtime or needsrepair flag would
> lead to GRUB failing to access it, and due the fact that some distros are
> going to turn them on by default (i.e: in the mkfs.xfs tool) I think that
> these are 2.06 material.
>
> This series is v3 of a collection of patches posted before separately to
> the mailing list. It addresses the issues pointed out by Daniel on v2.

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com> for all...

Carlos and Javier, thank you for making the patches!

Daniel

