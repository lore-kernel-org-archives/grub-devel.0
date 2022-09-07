Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oVk82-00043X-HW
	for mharc-grub-devel@gnu.org; Tue, 06 Sep 2022 21:45:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42684)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1oVk81-000438-4R
 for grub-devel@gnu.org; Tue, 06 Sep 2022 21:45:21 -0400
Received: from mail-eopbgr10047.outbound.protection.outlook.com
 ([40.107.1.47]:59267 helo=EUR02-HE1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1oVk7y-0000Nw-Ka
 for grub-devel@gnu.org; Tue, 06 Sep 2022 21:45:20 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=gQPABnBdBbaLkVDoqKWJTTiRMzAa7CSSJyW5ZJGdhqDz1FXiJA6kVW1SfM4eAOtWfGUGERZudoICB+bwTjQwe4MZtTpPHPfafEO0MswczjSa9kWb/M76qiEXDGtwD8/RyNynwnpmrOU5KyjWrmmhujU51EdInGouruYe27n3JVHMgTRHPtwV2EtdU9Q2M2yI+k1f41h01wk+Sn/utJOQkjfA2YB1rAOO50hCYAWdvceXWGYsgZThaj0f/Oj0UBHWffNsN2xqlyGcpDYjf+SK6kmJEdDgSHOyYztrDH91jTcTck+tEOP5ZFUkEcGcoD9CnQZvIySu9Q+PSJQiq2yMBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2uYR3EIy1rSeN0UBeyD/aFSw77oP8J2mBz1B8LfX+B4=;
 b=KTKV3CR48TZUSC/mwQ3IZBdWcVpLH8lDsmS9QuV2cGGkNytSG7VwcT3rHd1DxJt1JATZ6HPylsH+xauGqFuM8zR0zZR1QY+PC/QQaPO0yLuEJ6NbGzXiwmg7+GAwnt7K5XWQyl7lUCdmCy8uy6KS6qYfxqjVE8x+ClACpJxTQhn4OFRlKf+sjlacCUdOGEGI3a1KExx5flC73eGhmha5GDIvvrDN6sbxq5yVIMykwa97U8y0yYGJm2jqgZq4fjijQj+4e6T3Q3ANdFLCgBLbsCh97rvG+7fwn1wfcWeqRI1oOk6oFzjpra+jm0t9gs+uYqRaPS/+cFes3p/2J6Tj0Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2uYR3EIy1rSeN0UBeyD/aFSw77oP8J2mBz1B8LfX+B4=;
 b=K8AzxOIoZdeJGczskckItWEarGqbjAgkYgUvPkBCyKdlyV1lwpXeLcog25/uytjPRILzkzsjH8OoTW8ZihAbrq5O4gizQuFOT5zqshkytBrLwJbHvaQbl3qV9rlj2rN2bzhpy+MKWTa9ju3m6ZmKm/GmzZhYzYQ8J8m4qP5he0cZECLevEGXB8o6sUPfCQp2upyW7ID/6T4y2TpTavJX2AIUXCqoqlu9pSFbHahpyq99TMOgK+dLMZoazfVwSw3SjjwUb/CwGXVg5PeMXmVfzTQDMCDGw7A2JFUzELWFR4MyPXtL0Dcws1BsFxVUrvXmqjndsAEnzmP/8NK3eIpvKQ==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com (2603:10a6:10:c7::18)
 by AM0PR04MB4643.eurprd04.prod.outlook.com (2603:10a6:208:72::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5588.17; Wed, 7 Sep
 2022 01:45:15 +0000
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::3c9d:640a:1d48:fc6a]) by DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::3c9d:640a:1d48:fc6a%4]) with mapi id 15.20.5612.014; Wed, 7 Sep 2022
 01:45:15 +0000
Date: Wed, 7 Sep 2022 09:45:05 +0800
From: Gary Lin <glin@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 0/2] Adjust the default heap size for EFI
Message-ID: <20220907014505.zfm2zkzvmaxoa44u@GaryLaptop>
References: <20220906082256.1277-1-glin@suse.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220906082256.1277-1-glin@suse.com>
X-ClientProxiedBy: TYCPR01CA0129.jpnprd01.prod.outlook.com
 (2603:1096:400:26d::16) To DBBPR04MB6140.eurprd04.prod.outlook.com
 (2603:10a6:10:c7::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DBBPR04MB6140:EE_|AM0PR04MB4643:EE_
X-MS-Office365-Filtering-Correlation-Id: 75f8337b-d145-47af-03b9-08da90729c14
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: HmJGDxtmrsMs23OSIVj0zFl6su/kAvujPeWX0dWJ5cyRAa1oL62uVV6ESmCBrw6uyc/Hj+7pue+k8W8UTJ1z4XBhHMyATgczmIAerloTY2/sw5I++dFuVTroPKzANg/3nJGHjkSrCtq3mN9HZ3u5jgzg/ApnFqVHH6eMeUv6wfwDYPrrySlqhEG1FeorOVRczacX0+a6mKzrKm37jDe5qZsZM1IiYWjL9tddGbR2Fg6m8ttUFtPKRmxaBdIRUz6NMLBBWAvSs2N2LC0zKYCJIdAzm3FxnTACi4tQyb25eZzIovfEBtTO1V9Dv5orCym1GdsNnnIo8gHUsCi75AtAjR57Ad8p1QscauY6t4R7p20dmDoOewhsHm9tLT3REva9IAHy4nSoEaa5zGOkVDj/DGszh8/IVfuQjUtTmwd7mqSgGYOerYU6Cl7TyTaSSfVBJC1MztaJzCyXKH/qRq/qHKPzOpG66EJGznFreE/bnIiYnsqmEtz0EPpAyUBq/jdyC3m5+eY0uXkzxdt2XLfaKcrd3dEoPBqqHasyJosrQobpMavGK9w/EkHn6pUlrQDv7w9At97zo2O5t0uq06til+fRBWjf5V4zLBSPhcXIVisJRx720HOnXOLWXQRZPquopK5BZY//qsAQnUGkpjMZf52tTLnK5fQqk8P30wdeM8FH/GFWE3ozPXT9btvv46GEXQvDwlVYtaIqEOFtDeFtJ/9aWXiV3wH2i50pw4/AOSM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DBBPR04MB6140.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230016)(7916004)(366004)(396003)(39860400002)(136003)(376002)(346002)(9686003)(33716001)(2906002)(8936002)(86362001)(5660300002)(4744005)(41300700001)(66556008)(66946007)(8676002)(6916009)(316002)(6486002)(966005)(38100700002)(478600001)(186003)(66476007)(26005)(1076003)(6506007)(6666004)(6512007)(83380400001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?xVZwVmSQ0BW5uiTEGWuD2wBR+RFQA35ptIcudrJJdHo0+xPzsVsuNxTE4b5E?=
 =?us-ascii?Q?TIvEbM1KGQ2f9IaCdvw00H6TlfwZxt4f5lSxXdTY64EHPVHObDPg7OG3Kiwc?=
 =?us-ascii?Q?D85tjisCVghdqQfzAF1MdbdHnegDqYROWGg5UrrKbBWWm1pSZwgyfUnF1c/o?=
 =?us-ascii?Q?/p3OKj8a1u450GBeBMi44RE35eE51yAi8VI2SQ3kOnWpyIVpeDTEzXq7oAsY?=
 =?us-ascii?Q?1Q61HyKzbnW0yG5Ec6RcayvurYS/gi/i3X7+GtHeZMgS+huzEu4CwJH3P5Yz?=
 =?us-ascii?Q?8Iv4+dlK7IgWaYupITSrWdobnGjOkMGcqNMczFtq32RAgluhkHD3l3rta6TC?=
 =?us-ascii?Q?FoTw9aW9fMM7meR7UKCG2PhG0pKPYHZf0WvxK4W1Rk+6WLj4b9U485dpjwxa?=
 =?us-ascii?Q?tmNBkrZ56rYGuzEltJn8cCoOrqsWKZzlu2+rKCmrv5z33p1ySWoN7sluQmvA?=
 =?us-ascii?Q?YlmguF2sFWusK8Yc96a4J2xFHGBJRBLB65qvSdHZf27zkgHOVyC67Fj6wvHU?=
 =?us-ascii?Q?n+IxsAA9o6Gf15VdqUmCljMVr8+fwPWFzVY86uCYgcHsOvpkEtPNsMiPOfSn?=
 =?us-ascii?Q?ThoKFqCYcTk5h+utHwTwq/J/+UbIm8Tty9rjS7+BhIU9yaSPm9Set0OQ7266?=
 =?us-ascii?Q?ykR89J6OVezBTwxrk0sBVhg3ymvzjqjQTxqbsiCkQcFDxaeGADWGZwOCn8N0?=
 =?us-ascii?Q?2x6eZckmMoK0vDBnVMuEHMs1Fq/6bUepEw0BvHMh+8Hv0bcFZLtG52HmO3ah?=
 =?us-ascii?Q?Uct3V9CgbSUE3sZqSdkzwWCdTORN4uHtPdJURt52lF8Cl0GUbs1fB8q56iMI?=
 =?us-ascii?Q?nCvlZWoWpohI83t3KGEg6uQqmFIsgeyj75mQpgXJOhHGIa2hEWN+bkk5ICFU?=
 =?us-ascii?Q?zs2SMkAdZe3Vrr8VUaRsm6J7sty2/MMCXDVsNLCGvQFHCaKAyGPkmn9s5OZo?=
 =?us-ascii?Q?ayF8RQYq5nPvpyEBOwvBwG0Whwq1INXWgbBu2DHro1uylXxU/33snKot/f9x?=
 =?us-ascii?Q?/OkST4eNFt0Oq31bGS3nznPuCwsCmnyHr9oQlzc6NeBaEntGTTdnu5gdb1uj?=
 =?us-ascii?Q?cnqnlhZTw1qA1CSN5TIhkTow+kGAcO/7p1PfeeYFoMRPod8f7p6cs1bXlP7e?=
 =?us-ascii?Q?Qdds+G0Ev9u+NUhT5JA1uLbKoOPd7x7zcf8rQTiaAvbnus9O/hqiIoRjS7HA?=
 =?us-ascii?Q?W0dDGqSeNP7PqEaXaD5imUIUYoDBIN3aqEUwoqtOY/N9uxVBkgsfe/iPLyBw?=
 =?us-ascii?Q?vJuVNEq0sxlt3K4uHY2+1JN7yA1dF6bvTBh54YEPbva60Kbvuy6HhvSVI7/E?=
 =?us-ascii?Q?T5z66bIQW9WcDKnenBoqYf4JTwsIFzAHOScJuVfw28i1QXNvHhJ29fGncX0m?=
 =?us-ascii?Q?612h1cidxolAYPv1w6ulPOKNX677diuydAm3Ez1KD2PAGH5Kkg530diGabSK?=
 =?us-ascii?Q?gVcuq/hrSR6yUVEax2cmO4mtGCzmIbS0VLU633z3P+bTIcHQm7IG7ggcMlzY?=
 =?us-ascii?Q?2WifbdF5tePa24AvyMOvdv+sd1Mn8kvG+zf1quX+Wi1EfpMcI+8zE6VJNzju?=
 =?us-ascii?Q?D1n4YXAZ2QF8heZ/S1s=3D?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 75f8337b-d145-47af-03b9-08da90729c14
X-MS-Exchange-CrossTenant-AuthSource: DBBPR04MB6140.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Sep 2022 01:45:14.6981 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /N4C10Y+aeZpwpOXYUWQo6ZIdKlfqNC5Ie8QbUSYxqp+dOn6QSv52lD3ydg8zWGV
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR04MB4643
Received-SPF: pass client-ip=40.107.1.47; envelope-from=GLin@suse.com;
 helo=EUR02-HE1-obe.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 07 Sep 2022 01:45:21 -0000

On Tue, Sep 06, 2022 at 04:22:54PM +0800, Gary Lin via Grub-devel wrote:
> The current default heap size (1MB) is too small for some cases and
> causes noticeable delays when loading files. This patch series
> reimplements the previous heap size setting to allocate a larger
> heap to avoid the some possible delays.
> 

I found that it's not necessary to extract the function and some
duplicate code can be avoided. Will send a V2. Please ignore this one.

Gary Lin

> Gary Lin (2):
>   kern/efi/mm: Extract function to get the filtered memory map
>   kern/efi/mm: Allocate the initial heap based on the available memory
> 
>  grub-core/kern/efi/mm.c | 134 +++++++++++++++++++++++++++++++++-------
>  1 file changed, 112 insertions(+), 22 deletions(-)
> 
> -- 
> 2.35.3
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

