Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nQEEC-0005Sk-A4
	for mharc-grub-devel@gnu.org; Fri, 04 Mar 2022 15:08:40 -0500
Received: from eggs.gnu.org ([209.51.188.92]:37918)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nQEE8-0005Oi-TP
 for grub-devel@gnu.org; Fri, 04 Mar 2022 15:08:36 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:5372)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nQEE5-0006nB-Tt
 for grub-devel@gnu.org; Fri, 04 Mar 2022 15:08:35 -0500
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.1.2/8.16.1.2) with SMTP id 224K7QIW011983; 
 Fri, 4 Mar 2022 20:08:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2021-07-09;
 bh=R/rxYDjdwE8MOFy5ENiWjEjmUNelAQe7ieMtsAx+LPw=;
 b=iVz6wu8n6lWkgmw62yq3tESogU9Bc3zbB6Z1UuAuQluJZqIgBSkOS8b65Ua7Sw//qxbI
 kD+R73fgBq19cTkxxwMH09E7PzP8Y7ktID1bJaFvepJ2h7NBrtNKAz3SCiTHNWP/q5EQ
 cixSfcFgJxO6qChmCdMePKspTyM2D8uBkeurPTzn7n4RSRIZnCd/+2IGJuzb031ZBfVl
 3oR8ZIHxZjve9e5iS5pfQOgHweK0SJgip8P0cNkwm/eWCJaOAbU3j1QAlTufOIKYmADe
 UhyYf689KKvoGWGSsvwvNqqG7vWp3urY3Sy+5mXQaVcZxL1KwUKwfgE2q5czLKLdf0p9 0w== 
Received: from aserp3020.oracle.com (aserp3020.oracle.com [141.146.126.70])
 by mx0b-00069f02.pphosted.com with ESMTP id 3ek4hvjs9c-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 04 Mar 2022 20:08:26 +0000
Received: from pps.filterd (aserp3020.oracle.com [127.0.0.1])
 by aserp3020.oracle.com (8.16.1.2/8.16.1.2) with SMTP id 224K70DC142431;
 Fri, 4 Mar 2022 20:08:25 GMT
Received: from nam11-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam11lp2169.outbound.protection.outlook.com [104.47.58.169])
 by aserp3020.oracle.com with ESMTP id 3ek4j94qhu-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 04 Mar 2022 20:08:25 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=FTloDS2tPRPZ5A04xyFNM3bRHGYHw+3ogrs2VJJS4KBFjeZ0GiLOocgXvbSEEfbmhN7vmpvASkVqr3B1jVq7hYq+ll7xgP9l+UaFNjrY/gfzNTHSD6UBvu91zOWWPs6oylIRrHhm/zi8MSXCmk4dpBKvD+bABEbVMK3ldhFBIFpGYBSaEBJHuwQSl7eL42mSeZ1XkqD6mW554IDBmQOSv8taRJe723P2oXeu2esAowduLB6UYZ7AkdhYRbATdx1jz/XfWAavIFRqpzCOHkss6BbhDWyiteSKjIhQ0fOrlIRlTCOpMDJN2DM85tIowS8rpdFQP01qpMKaf/NnKmLziw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=R/rxYDjdwE8MOFy5ENiWjEjmUNelAQe7ieMtsAx+LPw=;
 b=TefSwc0Mmjwoj4FXKmStqmuSryqDjft/9MN7vS2veesCBikd9+tJrgIr1bSyQOSwebiGEmfrjzGcYLzSbe648Z8/bvXhP780ic6rerC+6zoXs1Tv/S3f9qcN3P/0vImqXoBgxgJZLOJyuhhkJ+MTNbfcoGmFhwzth2WoBHAV4v0gSEaLXoSAwizqC/SCqr2EmX5tWWNL6njugQoJfP+FfsM1rVpI40op+r9XLEPgezD1PW0zBDlfIJ1xG4qLIKLFwgFXCSWfmAehgdtrlUPZuh5HrJBQpa4mkMDWiGoBNRYXVS9ocbPOr7sBUNoa0aF3lgNCjRER5Jpl4clTs8mtnA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=R/rxYDjdwE8MOFy5ENiWjEjmUNelAQe7ieMtsAx+LPw=;
 b=lRse5kbPJYeofD7nVz6k5efeNwHpq1jiMTcMPqB2AC2VGnNnfFzeGFgdh0rjmsUTpTKUgOORUTRkGvHVaM7FxE89FJAGQHfwURcneKU2NseDrX46IowngZkytH4ndUABZcp3mA5K1Klvywm/a+/ZFojHwYjxwA6jYIqGt+KJs7w=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by BLAPR10MB5282.namprd10.prod.outlook.com (2603:10b6:208:30e::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5038.14; Fri, 4 Mar
 2022 20:08:22 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::2934:d61e:32ea:5152]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::2934:d61e:32ea:5152%9]) with mapi id 15.20.5038.017; Fri, 4 Mar 2022
 20:08:22 +0000
Date: Fri, 4 Mar 2022 21:08:17 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Hans de Goede <hdegoede@redhat.com>
Cc: Robbie Harwood <rharwood@redhat.com>,
 Javier Martinez Canillas <javierm@redhat.com>, grub-devel@gnu.org
Subject: Re: [PATCH 1/2] EFI: console: Do not set colorstate until the first
 text output
Message-ID: <20220304200817.fo3n7uumsiv55a2l@tomti.i.net-space.pl>
References: <20220128114349.87480-1-hdegoede@redhat.com>
 <00756ad7-23a2-df56-f05d-e851989d2791@redhat.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <00756ad7-23a2-df56-f05d-e851989d2791@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-ClientProxiedBy: FR3P281CA0088.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:1f::16) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 257ab561-f406-4717-9a7c-08d9fe1abbd2
X-MS-TrafficTypeDiagnostic: BLAPR10MB5282:EE_
X-Microsoft-Antispam-PRVS: <BLAPR10MB52821BF8BAABFFB7A93D9712E3059@BLAPR10MB5282.namprd10.prod.outlook.com>
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: TwSz9pm/3k7dDkv8ldQj/Nfh5WKpTVDYDYqeEQZJr7Wicfu4IAl0s9gvLnsLd2w6yPkwFZfZLqwI+SX7eNcDM3FzfySW1TFq37p/r9r3ot7989xL0pTyHCE34aVe8WFYMLtrl9K4u9EorFD+TQS80EqR6FNYMsPSqZOJ4vbKkfWYIkhWSDnBVN8vO1WbyDvu/+/3d9B2kaoel5dG9QV1GHuFdtflP4dWboYcLQKOdk3G+g9E5SOvvKIEU0mxBjlRAiDkM5Fal6zgIoU4T6vBEFofXJ7/lyQ3mX/LmtgeY5Baqv3cSsOhWPoUyuZrDqeyfHl8QbcqjzRprlzEgAyx0IJsyAiw15qkx3jcumz5SxImjLrMD35E29jYMsHCmfVNDoPl0B/tG16i9IFkCN7U2IYHTiBsJ+cnIKzEmVUjyfzygOyNotEc/xDjiaIHeOHn8m7yeV/QZ4UzYEGHq5BLYN6ocNcK0zcor3vQrKjL9m08/Lhp868Moi/f+vTzQBgrfjBRJBElwcbx9dt+sNxkgQpj8D+fRaBcHGHJPgmevx9Ngw85U0Iij9Q8FrDpPlVQ+Ny28ciUx/E21OZJ70OeqK2hbOyEMfVPbyNA3mZOgzwH0tejn/HHRbISPi3LMofEEoPuazPxbHk9JpRkbSqzQczmUIEci3qxlPb0+evMX9Iq4Z1COPIXSyTqevYqF2gDK8aWEooWT5pyPVYeDDi5pOqfxhyUam2XTco5bDxY1zZ72e8HXDKQ+UepWZCr1zqAolo5SvVEsYth35Dfr7sUJu4YR4cUVXwktkAmtq405ro=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(186003)(316002)(26005)(6486002)(966005)(6666004)(53546011)(52116002)(6506007)(4326008)(66556008)(8676002)(66946007)(9686003)(6512007)(44832011)(66476007)(2906002)(8936002)(38350700002)(38100700002)(86362001)(1076003)(83380400001)(6916009)(54906003)(508600001)(5660300002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?mbWfWbQJSYeqip1lI3cPI5cFPnTfIcXjEDjQ4u9bhYLJmxPGsxZQkHMLJedq?=
 =?us-ascii?Q?SHiNI/u+TzzyZYBa5/3EbddYA1k7OXL/K6OFNlMVjL1BotODk8NA08oDu9LP?=
 =?us-ascii?Q?2pQ4bvLRvYsQZtfM6ykEP90/eIGmAQtcofh51/a84fHjh4JlA6MwoxKAXtYt?=
 =?us-ascii?Q?UbOXW+mqiIggKdsXsF3xhflpKpdobcmMrwBUafn1hR0KOYv7g9tPg7CGjppY?=
 =?us-ascii?Q?qXhHyWH2vuStI4rmZcrY0QQUwWbHxp8jv95HiBaycasSxwDGUOLmgR9UUd4g?=
 =?us-ascii?Q?USYNVCHBy5UwjW9AWbtc/w/sJGSWBCz0V25MbboeT+U8XTyeucUhRfl4OecO?=
 =?us-ascii?Q?u6+aUMIXTDBfbr5ZIP/066kZmWZ1Wwh6LgzqxJpMsssbE9IWR6jW5rsfd9Kw?=
 =?us-ascii?Q?BvEpeTc89wbhMyGGRv4Zqc0Tf2t10UJ1o2k0xvezYEus0j2nByZ9exrAohfz?=
 =?us-ascii?Q?qBGh/KI22ja/zvhXZqxkeKpm1eqlW4jQ4eUzgSs5V186Ocbxu4bkLnoPnm8q?=
 =?us-ascii?Q?8gPeyV5/K8RO5TsfhQw4TTlspzNkg2cDbQddwkh6FiUs+QY8G2PO4rH2EIbU?=
 =?us-ascii?Q?97BjJE06jzizWGRxlZXHzdPRKL6obVG8VwVOVIymImgE4e2IZA3lXRPId9xY?=
 =?us-ascii?Q?Nw22CTuEl6enpSR1p6X9UVayxDM/iqX0jdrLNy09lzo6KpYSGSRu3fZzshyq?=
 =?us-ascii?Q?5lO4n3zrCkmDfCySxE4JgvPeILbwy/VrPNI1E0MnrXQ3Oa4F+aRgwAqq8B6g?=
 =?us-ascii?Q?K937HWWW3S1fVyWgefVS9jigEfQl+Qjm6eNfjP5xp9xdYQS+s+lRvcm97/l6?=
 =?us-ascii?Q?C7mXhZk8V9YDr75RD+fr6b3fJI15hkgOVwHIRX3WEaDW5L1NgCKmTzQu07Vt?=
 =?us-ascii?Q?GwjsE++PmsbyQogZyiQiXQ6Jn9I/f5Br7ehd4HRA7EkrHXD6bUCY9vf0aUfk?=
 =?us-ascii?Q?TFV76qbiK4KO+pPV2J1tULtMXRqUqZZnh6QF2t6IIKPyzsLPUNkHJW7lw2Pg?=
 =?us-ascii?Q?4lEdqp5mhNa4p0p/uMa5kgKguz1SBv1X6xa9loAE+FaYoBergruO/NHlS43X?=
 =?us-ascii?Q?SLvufZolJiUJQEbdJqNj9iAUFvcieBwu1QxOOIPcE1ASDDICbhFfgc8Sg5be?=
 =?us-ascii?Q?M0vsCCUpxwrsnn+QWir+qBJRBjlk9EET+pusj1nISti+4qw6E4Cvig9cTA3h?=
 =?us-ascii?Q?OLh52kqxSfbMmdwX/5W0f6D5gQ99NWLxDhGl5JHJFb11bt7nHq0/Kqv2Kr52?=
 =?us-ascii?Q?ZzpB/3EI+4Uo6V3TETIb/4veqA95QDDxAOOXNGbX1SvsLKdw0hT3u/4ou6ZU?=
 =?us-ascii?Q?BKSEqpfckRzwYdNn0XbMdOQn6hOnPZS+IcvohDoBSgOP1jZdtX1eBO3c48Tz?=
 =?us-ascii?Q?J/8uOK+fzPopVzIcjIJEIaEOLUmZXLKh7HTutyG8V7lZVwVMQ/uG7FpWNGJI?=
 =?us-ascii?Q?Pr1TnPT3RpdlVG+jI7I0LXLt9E4a97VTZYwnkucuA+OTKQ3xElh8uAuA5WHp?=
 =?us-ascii?Q?nfP8jyTdaDeBLICMkoh99wdjv1Hdzu1GiGgDeFRnkj2rEc0hqnSl2UX86alE?=
 =?us-ascii?Q?94but6Qp3uyTxpIjaGSOOVk/Ydopr1BkpM5T6RJe4YNw9RR8zz4g3u3L94Wy?=
 =?us-ascii?Q?aeqxmwLJd1FBK+3jMKTW+2Y=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 257ab561-f406-4717-9a7c-08d9fe1abbd2
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Mar 2022 20:08:22.5569 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sVtNJC8mvOBwdi/0ysguZit5F+kl7lUDpo7koGEIyUArYZ5rHl9KOMIZXpr5IW7t6iIX8NsTKJOuOSyzHc/p5w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BLAPR10MB5282
X-Proofpoint-Virus-Version: vendor=nai engine=6300 definitions=10276
 signatures=690470
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 phishscore=0 bulkscore=0
 malwarescore=0 mlxscore=0 spamscore=0 suspectscore=0 mlxlogscore=999
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2202240000
 definitions=main-2203040100
X-Proofpoint-ORIG-GUID: FFrGdujZloZQaJV0uH4ZalcE5Yu-B7Iu
X-Proofpoint-GUID: FFrGdujZloZQaJV0uH4ZalcE5Yu-B7Iu
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 04 Mar 2022 20:08:37 -0000

On Fri, Mar 04, 2022 at 11:30:13AM +0100, Hans de Goede wrote:
> Hi Daniel,
>
> On 1/28/22 12:43, Hans de Goede wrote:
> > GRUB_MOD_INIT(normal) does an unconditional:
> >
> > grub_env_set ("color_normal", "light-gray/black");
> >
> > which triggers a grub_term_setcolorstate() call. The original version
> > of the "efi/console: Do not set text-mode until we actually need it" patch:
> > https://lists.gnu.org/archive/html/grub-devel/2018-03/msg00125.html
> >
> > Protected against this by caching the requested state in
> > grub_console_setcolorstate () and then only applying it when the first
> > text output actually happens. During refactoring to move the
> > grub_console_setcolorstate () up higher in the grub-core/term/efi/console.c
> > file the code to cache the color-state + bail early was accidentally
> > dropped.
> >
> > Restore the cache the color-state + bail early behavior from the original.
> >
> > Cc: Javier Martinez Canillas <javierm@redhat.com>
> > Fixes: 2d7c3abd871f ("efi/console: Do not set text-mode until we actually need it")
> > Signed-off-by: Hans de Goede <hdegoede@redhat.com>
>
> What is the status of this series? It has been well over a month and both
> patches have received 2 Reviewed-by-s and no other comments:
>
> Reviewed-by: Javier Martinez Canillas <javierm@redhat.com>
> Reviewed-by: Robbie Harwood <rharwood@redhat.com>

I will take a look at them in a week or two. Sorry for delay...

Daniel

