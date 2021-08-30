Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mKj8u-0002zw-6R
	for mharc-grub-devel@gnu.org; Mon, 30 Aug 2021 11:24:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34534)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1mKj8r-0002zK-QU
 for grub-devel@gnu.org; Mon, 30 Aug 2021 11:24:09 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:41374)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1mKj8n-0004L7-Sx
 for grub-devel@gnu.org; Mon, 30 Aug 2021 11:24:09 -0400
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.1.2/8.16.1.2) with SMTP id 17UE4BBh032698; 
 Mon, 30 Aug 2021 15:23:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2021-07-09;
 bh=FGcI1pOhbvrNjpJLOpNH3IisEotEuE/m+HN4DgjFc50=;
 b=AoyEaZWOYI6nb9FhdTsH6b3WZThOvEBZlTat3Sf7szNNqVQ3YN4N1ER37ASAMheG8v/P
 6NnbgYIXjMIldb0hD/8kC9ntmc1ylSbVgtM5zz8IdIj1Jxu9toLowpfgUNx7ro5KMkCm
 5UFdtwsGdY0DGL9ruOdl9/lfDhVwX9Im8kpyhh1fV/Y9lhLd3wura/cVAAA85TOY1cVe
 gqbTP9e5N3wKIQICjqsY4dldt3QZcea/fKnLwhfUtItrwrFRsHn+867FadXYbOM/PmRx
 lBjbSwxKGWF2VNtL79ujmUpZDDbBrALaD5nifLER0d0tajQHG3VxGK3jEveuDMPGlgow Dg== 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2020-01-29;
 bh=FGcI1pOhbvrNjpJLOpNH3IisEotEuE/m+HN4DgjFc50=;
 b=LiquInZFcnl7BOPsBfl0BOhM8UUicC/vO/19b+O1f6MKXcxd4StNzSBsU08aUagc+2ZZ
 AHt0+wrWPu0y4GeopcFHmfluALAsKCPzmGMzIplCV5qGzl83M55yk0zLv1XX/4WN81WQ
 BY8LW+ENicAQ9Iok/3XVxmzs2Tzp3yoB9uNDBAjGBTiNXtH7v4EreN1z31HaeyG0XIQP
 1hL6ydgeSMw0chmqWnaNRodhW4vWqK3QSYilp0dIVbGdoJVfsa/9QbFa31a6XHfZ8hTM
 2Ahe7OkoQ+t2NJm5cfCG4hU/NNw5DnXsWD6kwALbtecZVRydkH4abU8DIjzPYEUeEFkd ug== 
Received: from aserp3020.oracle.com (aserp3020.oracle.com [141.146.126.70])
 by mx0b-00069f02.pphosted.com with ESMTP id 3arbxshvh9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 30 Aug 2021 15:23:55 +0000
Received: from pps.filterd (aserp3020.oracle.com [127.0.0.1])
 by aserp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 17UFFbAj088274;
 Mon, 30 Aug 2021 15:23:54 GMT
Received: from nam11-co1-obe.outbound.protection.outlook.com
 (mail-co1nam11lp2171.outbound.protection.outlook.com [104.47.56.171])
 by aserp3020.oracle.com with ESMTP id 3aqcy3090c-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 30 Aug 2021 15:23:53 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=P3AaCMev9nyLutKLz1zA0hRjPE1FY1OKf4vEXsYj78hKzMx7yZFv4zTNuDkLiPjSyfKMMhg78+u8lMtLspsEeiar81cTfu631sa19Iiwjlh2SNVX8NwG3n006G7Y6zHourF8c5TOM/0AjdxkLJKTut07K9u7TGScGOjaqy+7cLptCng0EOarwxuYEu/JvxPTtRnjs3EqQmsLRJX2LEveMkobZQEK/UkriTwSKZ49guN8AbBS5VW7KVO5AkJ9qn0+dx0pGGjyGz7GXaB2VE5vAeUMOwkgXuirlPnXyk0fVUXfS/mE88N9jWRW08slJ6fXS1vT6wucVQ5dbQszCbZlJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FGcI1pOhbvrNjpJLOpNH3IisEotEuE/m+HN4DgjFc50=;
 b=COdilghMvtgvmkE493fanaw0mzqCLV5TZA1G1liDc53XCR0VhM1BkyEtXx6Au/VlUsOLkffdrg0R3w3gNLV93DVRgf8fIYWClL7e4KStM9EaUh2feoB4+2ud6nBIKz6DquH+jJg3w2GDUl07pNGULHbgoU1nfthOPNN6luyBe+5Zx6B3I3mphtLhJVhc99y7QpJlLjwaTrI6HKEraT2Lpc/XB/dI+e2F6M9S5ZCcYW0kYieFVxiL6nJL3RZn96XjGqw+SJ9rK2zTjN8BLNgmCuZY6rRrA9TXObsJranKdg8AWauF5UgnqpFk/o02Mkm5/shLYaCXMasUasq2lHLPQg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FGcI1pOhbvrNjpJLOpNH3IisEotEuE/m+HN4DgjFc50=;
 b=oi9x2vnf8Tp/lJTAqiybkZeMxeDtbFeXa6ia3fu0o6r9O7yGcrCP87hMetZs2/r44ifCXxQAepcFCjhZLz86ypCl68jmM2jSr/sg4NG7OL4v82ipYI3eDk1wf4RRYJQFLLUakmrxyTmpiMJJoQMMUGnYDqAi8SQh2v+ojLWK1hE=
Authentication-Results: efficientek.com; dkim=none (message not signed)
 header.d=none; efficientek.com; dmarc=none action=none header.from=oracle.com; 
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN6PR10MB1316.namprd10.prod.outlook.com
 (2603:10b6:404:49::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4457.23; Mon, 30 Aug
 2021 15:23:50 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::d542:dea0:e49e:26c2]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::d542:dea0:e49e:26c2%6]) with mapi id 15.20.4457.024; Mon, 30 Aug 2021
 15:23:50 +0000
Date: Mon, 30 Aug 2021 17:23:44 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, GNUtoo@cyberdimension.org, ps@pks.im
Subject: Re: [PATCH 00/12] Grub-shell improvements
Message-ID: <20210830152344.v6rgven6wnpnygcg@tomti.i.net-space.pl>
References: <cover.1617240986.git.development@efficientek.com>
 <20210825180630.5378bb5c@crass-HP-ZBook-15-G2>
 <20210826180032.qf7z5ybrizro3wdt@tomti.i.net-space.pl>
 <20210826170821.040d202b@crass-HP-ZBook-15-G2>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210826170821.040d202b@crass-HP-ZBook-15-G2>
User-Agent: NeoMutt/20170113 (1.7.2)
X-ClientProxiedBy: AM6PR10CA0085.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:209:8c::26) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM6PR10CA0085.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:209:8c::26) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4457.20 via Frontend Transport; Mon, 30 Aug 2021 15:23:49 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 5e69e3da-d4d7-4e39-574d-08d96bca2b6b
X-MS-TrafficTypeDiagnostic: BN6PR10MB1316:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR10MB1316E3BB24957DA390ACF41CE3CB9@BN6PR10MB1316.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:10000;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: h7SJtUNvXOfT2uMFPn2WoAuMEIwCAzgKuC4vGfejBT9DtU64+1NXGCWJ00c9PQzNJtHMKZo9ZNX/sU8VFv4wiwuDK1o1IdJvSVeV7Vg+EZuAr0jtugcvtkUB+lwJerVIZfMWUZB0om+mQ+767vnvC52z76O+UYL1NCdyCyAPTA/J3CqSYisKIJ+IolZorp+r6K8IIpIoMNRirWgHZ3+NVJDGu061JAFGCEDBvS2AlWnFBK9rmYFKN7JLJXjTspLn1DaSj1+GMkG9tW7fwNvVGQ6WTuJf1lUpy72V1Hx0wV3ixO8ZBSddg879uuM7VaBocMx4610pHyaGCG9o+Mc4WaIHS9uN496XBDC2Wadvb5XQrJqTMkb3fWaZgqsPC7XW0KjfwVdvW885CQXqcWd9IsFGxfMMvP5shNY5G2z5V+J+DW7tphm/2Vlc6xPxAhjQ9DBb/YPgyEHHUseNOkwfxtabni+56W0Bm+vKj1LPsiQd7VA7OfZvrCGAQ2sk43F2qiogzFUsBudE3HHUq07m9P6Ibal2/i8thj4v/sjJsKr59JZfUWqWa1z5AFZXR+FeHBn+xXXF4CkmT1p2XRR4FKzUP/H5mzGJO3beaCB5KcVMKfxWxayishJsuI5rrC/xCYLESsj5ecV5BY+4EBo0sIScohCaM+OP8sjHIoYaiSA9/55oTEQ48vxAZU9d1BXHU0pdFJZVr8U0FHTnDE/v1H635qU/oDHqr1ew2Y5F/DuMoxP5jjU8gHPNsGWY3uRLYK6CLVTLOMZtj9nqr8c4ADP0aTI4BpJO/rMxGuMhsQu1OOBlaUrJsneNUvuPlOz00+bRNLo+I1WCFKcCpl8xcg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(346002)(376002)(366004)(136003)(39860400002)(396003)(6916009)(8676002)(38100700002)(6506007)(186003)(2906002)(44832011)(38350700002)(966005)(478600001)(5660300002)(956004)(26005)(6666004)(8936002)(316002)(83380400001)(7696005)(66556008)(66476007)(66946007)(1076003)(52116002)(4326008)(86362001)(9686003)(55016002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?RsV+4RfNI9aAC/Yw1XNfohTYTJiLdifhbjcLTqabrrBh/phF7S5IhI3iRx74?=
 =?us-ascii?Q?L6dyxBljgFUfBigkFeFnhk9D0ZXlX+LzF415BTpdkyUWdGlyo2sHOAQfXtOc?=
 =?us-ascii?Q?Y8NBRayPwMA7ZiNlNt1s28AeOzXX1OV1cjEBECZyy48U64BdrAcMisMEzfu1?=
 =?us-ascii?Q?uaycixegQd8O1T9oOss1rRfwgO/MDurmbDvQCcFwTuONAqBBVZao+L6ui/BD?=
 =?us-ascii?Q?ZRXrIyLvc0J2ALHxEP/jGyhwdfWJdygmjW9zcjZqT/AQrZomQ0z36u7r6NHg?=
 =?us-ascii?Q?8oMPhmlnYjchtLqZj0MoCaEo14Py/6xT8+VlgB0cBtg+MGUApMHQT3M+zloH?=
 =?us-ascii?Q?+EJUaThH63QtpW2bCOOFUlPLReHEIvPDmVBoubA2TUR5g101bPZsSTPVYTSn?=
 =?us-ascii?Q?UtMkaodyIZr17aUjk1MYMnKtTG8yAxTTiUoUyF6UrYkHGYfhLZeO0KbTBCyb?=
 =?us-ascii?Q?8X6t+70jpje/MtOwKKYcBKMPI0Ib//CRNpsHFFzuZRrsoHO7AlLZTyr/7H99?=
 =?us-ascii?Q?yE3ZPp/9tmvUeCnkGzZ3/sQzDT3j0wxMMHZ3G355yioWhTxJcmr9DoLnSCEr?=
 =?us-ascii?Q?Rr9Qt4nnAHIfQfXE+yqGE9thFi4h3OVQhTa9JfPUOPXiseZQ9788cBaxsFk9?=
 =?us-ascii?Q?nlvn2ryMf6j2BcO68+aL+tBV5ZoTbppsSnLzdzshBxaZbfBp2alrjUhNWoGd?=
 =?us-ascii?Q?e/qEogLun3/2FoYlMl0sT51qxjdc/p6Md5C1Im7KE1wJTZPYopYRJCuPsybL?=
 =?us-ascii?Q?Vy4dBIFdGs8Yr2E5Vpf2B594Ed447IBrmzrL0I5edoDj2hl+7gcT4v+rcJ3l?=
 =?us-ascii?Q?ivX9CDQGV894LQzbgeu+jZ57LuTtNfvBHWBrYfFjLuwUdwY26myFcpM1MY2c?=
 =?us-ascii?Q?u+4pAnz+jq/Xvrf8th1mU5PbRD0Wolgurstu25wilgmtGTjPrbaPynxBaUx3?=
 =?us-ascii?Q?9qJOtbr5wSVZm0kKLYjie2GJvfQsS6AfBgqxxOLlJdpBATsyzENP3QUFtT/n?=
 =?us-ascii?Q?GL1in8xHL0twt8jmRkfiugYAwGCE9nuBgbpd1A9bK6390YwisMqep0XzhS2e?=
 =?us-ascii?Q?n37Vacb+wvht+Ug6qMe6iN5Szh0x7BUZd8yEKzXcDSZQ8QWh0vXLpXql7AvS?=
 =?us-ascii?Q?LTAd2n1Tl7VBF9UJwG8MwZ1IsfprohlPk8NAdPcyjr0d51GNXGnm5my7oWVq?=
 =?us-ascii?Q?7slhiI2a1j9RITOIl6MpfCLhViDUXaXlhNKE/fTpkw2/s/O+NHDE3FqPcrlv?=
 =?us-ascii?Q?B/CI9SXoU6HH3qG9xCWZvOsZ3hbwFbwSmROvNtERrKg9B3w8mUznmaxMZMaD?=
 =?us-ascii?Q?LOnjIcImkd1ENc3mZNEno7/t?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5e69e3da-d4d7-4e39-574d-08d96bca2b6b
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Aug 2021 15:23:50.7875 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RreizfO9rLlULsdyhx5IEC8N3BRh9+ZOJtNbtsSVFZ86iDzcSekjOeArTkr/kj59c4/0djUd4EmS0Cz4EaBFSg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR10MB1316
X-Proofpoint-Virus-Version: vendor=nai engine=6300 definitions=10092
 signatures=668682
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 suspectscore=0
 phishscore=0 mlxscore=0 malwarescore=0 mlxlogscore=999 bulkscore=0
 spamscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2107140000 definitions=main-2108300108
X-Proofpoint-GUID: OFcC-1Wfz0t7338NsOEed1yDYPrMsQpg
X-Proofpoint-ORIG-GUID: OFcC-1Wfz0t7338NsOEed1yDYPrMsQpg
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 30 Aug 2021 15:24:10 -0000

CC-ing Denis and Patrick...

On Thu, Aug 26, 2021 at 05:08:21PM -0500, Glenn Washburn wrote:
> Hi Daniel,
>
> On Thu, 26 Aug 2021 20:00:32 +0200
> Daniel Kiper <daniel.kiper@oracle.com> wrote:
>
> > Hi Glenn,
> >
> > On Wed, Aug 25, 2021 at 06:06:30PM -0500, Glenn Washburn wrote:
> > > Hi Daniel,
> > >
> > > What are the chances this patch series can be reviewed in the near
> > > future? Some feedback would be greatly appreciated.
> >
> > I can see the following patches from you waiting in my review queue:
> >   - [CRYPTO-LUKS v1 00/19] Fixes and improvements for
> > cryptodisks+luks2 and a few other things.
> > https://lists.gnu.org/archive/html/grub-devel/2020-07/msg00088.html
> >   - [CRYPTOMOUNT-TEST 0/7] Add LUKS1/2 tests for cryptomount
> >     https://lists.gnu.org/archive/html/grub-devel/2020-08/msg00010.html
> >   - [PATCH 0/5] Testing improvements
> >     https://lists.gnu.org/archive/html/grub-devel/2020-12/msg00246.html
> >   - [CI 00/17] Gitlab CI and test framework improvements
> >     https://lists.gnu.org/archive/html/grub-devel/2021-02/msg00071.html
> >   - [PROCFS 0/5] Add and improve (proc) entries
> >     https://lists.gnu.org/archive/html/grub-devel/2021-03/msg00264.html
> >   - [PATCH 0/4] Various LUKS2 improvements
> >     https://lists.gnu.org/archive/html/grub-devel/2021-03/msg00272.html
> >   - [PATCH 0/4] Miscellaneous changes to aid in troubleshooting
> >     https://lists.gnu.org/archive/html/grub-devel/2021-03/msg00279.html
> >   - [PATCH] fs: Allow number of blocks in block list to be optional,
> > defaulting length to device length
> > https://lists.gnu.org/archive/html/grub-devel/2021-03/msg00286.html
> >   - [PATCH v2 0/2] cryptodisk: Allows UUIDs to be compared in a
> > dash-insensitive manner
> > https://lists.gnu.org/archive/html/grub-devel/2021-03/msg00344.html
> >   - [PATCH] command: Add silent mode to read command to suppress
> > input echo
> > https://lists.gnu.org/archive/html/grub-devel/2021-03/msg00291.html
> >   - [PATCH 0/2] Allow overriding commands
> >     https://lists.gnu.org/archive/html/grub-devel/2021-03/msg00292.html
> >   - [PATCH 00/12] Grub-shell improvements
> >     https://lists.gnu.org/archive/html/grub-devel/2021-03/msg00390.html
> >   - [PATCH v2 0/8] Various fixes/improvements for tests
> >     https://lists.gnu.org/archive/html/grub-devel/2021-08/msg00110.html
> >   - [PATCH 0/3] Refactor/improve cryptomount data passing to crypto
> > modules
> > https://lists.gnu.org/archive/html/grub-devel/2021-08/msg00129.html
> >
> > Please sort them in the order of importance/preference/... Then I
> > will be looking at them (more or less) in that order, one patch set
> > at a time.
> >
> > I hope I did not miss any of your patches.
>
> As far as I can tell, this is the full list.

Great!

> My order preference is as follows:
>
> These two patches are only first because it should be a quick review.
>   - [PATCH] command: Add silent mode to read command to suppress
>     input echo
>     https://lists.gnu.org/archive/html/grub-devel/2021-03/msg00291.html
>   - [PATCH] fs: Allow number of blocks in block list to be optional,
>     defaulting length to device length
>     https://lists.gnu.org/archive/html/grub-devel/2021-03/msg00286.html

OK.

> This is a high priority because I think it should be merged before the
> keyfile and detached header support patch series. If this is merged,
> I'll submit and updated keyfile and detached header patch series that
> works with this patch series.
>   - [PATCH 0/3] Refactor/improve cryptomount data passing to crypto
>     modules
>     https://lists.gnu.org/archive/html/grub-devel/2021-08/msg00129.html

Denis, Patrick, are you both OK with this?

> Based on discussion with Thomas Schmitt, I think the first patch of
> this series should be dropped. Should I make a v3, or would you review
> it and if acceptable drop the first patch?
>   - [PATCH v2 0/8] Various fixes/improvements for tests
>     https://lists.gnu.org/archive/html/grub-devel/2021-08/msg00110.html

No, you do not need to repost. I will take a look at v2 and ignore first
patch in it.

> Then these in this order.
>   - [PATCH 00/12] Grub-shell improvements
>     https://lists.gnu.org/archive/html/grub-devel/2021-03/msg00390.html
>   - [PATCH 0/4] Various LUKS2 improvements
>     https://lists.gnu.org/archive/html/grub-devel/2021-03/msg00272.html
>   - [PROCFS 0/5] Add and improve (proc) entries
>     https://lists.gnu.org/archive/html/grub-devel/2021-03/msg00264.html
>   - [PATCH v2 0/2] cryptodisk: Allows UUIDs to be compared in a
>     dash-insensitive manner
>     https://lists.gnu.org/archive/html/grub-devel/2021-03/msg00344.html
>   - [PATCH 0/4] Miscellaneous changes to aid in troubleshooting
>     https://lists.gnu.org/archive/html/grub-devel/2021-03/msg00279.html
>   - [PATCH 0/2] Allow overriding commands
>     https://lists.gnu.org/archive/html/grub-devel/2021-03/msg00292.html
>
> ====================================================================
> Patch series with dependencies
>
> This patch series requires keyfile support via the -k argument for
> cryptomount. So it must be reviewed after a patch series implementing
> this. Also, iirc, this series relies on "Grub-shell improvements".
> Ideally this would get reviewed soon after its prerequisites get
> merged, so that we can be testing LUKS support. I'll probably also need
> to update it for changes, so let's hold off on this until I resubmit an
> updated version.
>   - [CRYPTOMOUNT-TEST 0/7] Add LUKS1/2 tests for cryptomount
>     https://lists.gnu.org/archive/html/grub-devel/2020-08/msg00010.html
>
> ====================================================================
> Excluded/Discarded patch series
>
> I'm excluding the following patch series because most of it has already
> been accepted or is in one of the above patch series. So no need to
> review this one.
>   - [CRYPTO-LUKS v1 00/19] Fixes and improvements for cryptodisks+luks2
>     and a few other things.
>     https://lists.gnu.org/archive/html/grub-devel/2020-07/msg00088.html
>
> Likewise this patch series is mostly a subset of "Various
> fixes/improvements for tests", and can be discarded.
>   - [PATCH 0/5] Testing improvements
>     https://lists.gnu.org/archive/html/grub-devel/2020-12/msg00246.html
>
> This patch series is the patch series "Testing improvements" combined
> with "Grub-shell improvements" with the CI patch on top. It makes sense
> to first deal with the patch series as separate, then the CI patch,
> which I'll submit at a later date. So let's ignore this one also.
>   - [CI 00/17] Gitlab CI and test framework improvements
>     https://lists.gnu.org/archive/html/grub-devel/2021-02/msg00071.html

Granted!

Daniel

