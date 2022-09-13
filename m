Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oXzT0-0002Gk-FY
	for mharc-grub-devel@gnu.org; Tue, 13 Sep 2022 02:32:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:49622)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1oXzSe-0002Bo-Gg
 for grub-devel@gnu.org; Tue, 13 Sep 2022 02:32:05 -0400
Received: from mail-eopbgr60076.outbound.protection.outlook.com
 ([40.107.6.76]:24822 helo=EUR04-DB3-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1oXzSb-0001RT-BV
 for grub-devel@gnu.org; Tue, 13 Sep 2022 02:31:55 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=RcWlwS1Dm1kcYPmmHzsqWFWG34MReEomWk82WSreoqKyNXFtNGJw4q6Ilwz424w3UaSilXQnKrBMr08JcbX8DG1iuRdnNsg9awThqbnh8BwOa6nDuUmdhfgCJ0DPD0EKZmeHn2IJiFvGO6kYf6nh+0Q+73qnOJiwTLmk+jHManNeuMTnj3P0gmIxDySmQhErwW1Liq75OuL2Rlwh6NIy79IT1mP2rJOZL8T2Q6Tvcwpv7JZNYfATuMDsZLx0xrm8WTvzOZrAj2Bd/T2sUdMt+cxs2KcwSTjmIWb7f20k7crHYaR+F5OiI8pjOgzXoyq7rYZ87UoMJ1g8mu8EQLbTVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kmc4YXVlqfoV/qoj8KAfOLyEDJRrAJP5PdLWoLSLpOY=;
 b=J22jqG5JRwKVntLFIiNpLME0XkuR55X5UjHjF87bkG/tmT5CgNkoqWnsU2wEk9nZ372GBXZAbHA90UKHKRtiK6FXywKGW5gvQmlOQRRz0vKG8XSzDwZoQtg+D3RU7bb5cj2OxNW+0FGbquoXzsoA+GxvBbTcBlo05df3z67EE9RKhs6AWtNbKTdIEmjb8a0pk8f2Zbt/B1E6IMd/9EuiGcRxSgAap46VuapgyBlRbO5wFuXed4i95n1333qP34lNnmHRXOhNnCVHxojjwVhSuWVpRZnx/oynQ/lH+DuF0utcME2tabsNycm+Pl3yxjewJZ/i8y90tDDoNp67kSpPYg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kmc4YXVlqfoV/qoj8KAfOLyEDJRrAJP5PdLWoLSLpOY=;
 b=YhcEp0gx1ldiUMrZjOQjyR5Nq8TX4VcQ2pRXs4yZEmkMuvM5Yn0m5xXq+YPKcYZCaIjKVPc/Q14OHvFM0ld6hwep1cYWTxGzFc9C5KMuTulMBE37+wvHV/uomi2Avvim7CKcU0XvrBna1sZw2bNQtHCSaW6p4Mq1HlI2XV5/oQdrx9qo3ssdxLgyXe7t/ck/sjcsPVR1NbvF7hAGefW8cXubD3JUemJMtosR5aqkx5itXsXsNCMPoROznEQ/iFzxyJxs0n8WjOxULbCloKqvxizNtJG1oNh1ZYXzHTx/lOelY1sf5P+3Lm9LcyP3l5ar5AHVY2bB+gh/1h8vcwdDvg==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com (2603:10a6:10:c7::18)
 by DBAPR04MB7271.eurprd04.prod.outlook.com (2603:10a6:10:1a6::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5612.22; Tue, 13 Sep
 2022 06:31:44 +0000
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::3c9d:640a:1d48:fc6a]) by DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::3c9d:640a:1d48:fc6a%4]) with mapi id 15.20.5612.022; Tue, 13 Sep 2022
 06:31:44 +0000
Date: Tue, 13 Sep 2022 14:31:32 +0800
From: Gary Lin <glin@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Zhang Boyang <zhangboyang.id@gmail.com>, jim945@mail.ru,
 dkiper@net-space.pl, dja@axtens.net, ps@pks.im,
 droidbittin@gmail.com, heinrich.schuchardt@canonical.com,
 langner.marcel@myiq.de, marcan@marcan.st
Subject: Re: [PATCH v2 0/1] Fix slow loading problem introduced by 887f98f0d
Message-ID: <20220913063132.4al5pfwdylv7b5xv@GaryLaptop>
References: <20220912174952.3046-1-zhangboyang.id@gmail.com>
 <20220913031619.jkwbsc7hdtxjezxw@GaryLaptop>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220913031619.jkwbsc7hdtxjezxw@GaryLaptop>
X-ClientProxiedBy: TYCP286CA0106.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:29c::13) To DBBPR04MB6140.eurprd04.prod.outlook.com
 (2603:10a6:10:c7::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DBBPR04MB6140:EE_|DBAPR04MB7271:EE_
X-MS-Office365-Filtering-Correlation-Id: 1cf8c96d-074d-4f3b-bcfc-08da9551a05e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: xElrUOzV0mvbuPX/l82xAyU/JR4ErODnzPsIE8J2WlRniHzwY/+GNil42QvzsMdwG1H2Q76iWZYP0+0SkZ8tjamIYOqIPpxOB96kbCn3Reg8q7KYxGYgCDzt/9jvcZTmKEgARd6WWUSCP8Jv6Z3blWmg6yR6S1zSQcM4oMOUniiwQhqdWyBHm6W3M4Y1KhpFV4JPUUDXsm4odL6CG1VRg/VjH8IDk7/GsDSa9t7NPm0JzUgDIF5+3kll7L8q4hxcaIVGTeOJclxoGjnKKecREg0ZYEjSs7B2bT5ZOsNkq3VlSrDjZoaEXIio8H5R23W2zIePhh67CxJlNHDOisx4dvDxYnBaUXgRuU3uHLitSSQKub1NfYubsoA3nfNLQDxncLejnVlN0AmlIQlHH7KCSX/CotEZo4YWv8yv6zbaCxyYEd86qxpkOSYtpYI+GQp6CiTvIKlfhYwwUDQDtw/alUZS8f/BZb55GffOWnT0K+NZBY4+GuVwvc1b8AH/FKiy9Rj8FB6K0sdMeutVNYkxWQ9fj2vX+6aU8xcZMl5rr8g2FGNrKNi0GjmYGz09oDgmTK9egAOYcGd2QW9tpoInqg/QF4HMGcd27EjnR7LQiToVRXFyyuoUqJGzglDPUPdcLFOUUbxwu3g60NYopR0Kh0zNq1F4g8/56bcm+TPo/UPgSO+pnoYBnHBdSPXI67nbt7ssK9K7c2pCqdZOUFIOKMY+ohiDuAqElm5wXZyv588=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DBBPR04MB6140.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230022)(7916004)(366004)(136003)(346002)(376002)(39860400002)(396003)(451199015)(66476007)(33716001)(6916009)(66556008)(4326008)(8676002)(38100700002)(9686003)(478600001)(66946007)(316002)(966005)(6512007)(6506007)(6486002)(41300700001)(8936002)(7416002)(1076003)(186003)(2906002)(6666004)(5660300002)(86362001)(26005)(83380400001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?lbmqPy3wsGChOs/L4NkPcZX9oDQ1g2LWfUipWck0pI4CvafVYowwJ+J1/Z0t?=
 =?us-ascii?Q?PEEeUO/oO12WXwZ22wo0Xwl9XZrAxH4G3eUehBGox72yT+7kQpzCygeXzrxb?=
 =?us-ascii?Q?vSkj+9wUGY38QOx19awlrnw7fufLqucQIg2GEQzYWep3HonGM1VLPEMtxBSl?=
 =?us-ascii?Q?ad54rQrGnLHlZ8PLI8x37OWVhP8NSYYc0KIU3Lj3aKjjkv72k/dfqFZuaMc4?=
 =?us-ascii?Q?u1nXzrS88jNlPWYuHn6SocHVsPtbP44JHMebDshxrhlyjn96sHbi+vDKfkzv?=
 =?us-ascii?Q?+ipap9d2hgqNTfvMDyCQ8kv6aLVj/u3G+5mvMMM9uRUejIMaO/q7kO1deCZR?=
 =?us-ascii?Q?DEcaziEm3kr3j75Ue1MSqvnSuLBqSdKe8BXsy46v88TbdeW1GlUcwo9gMdcP?=
 =?us-ascii?Q?cpn30Rx7H7zAbaoqZUJfVd3iyehlMSEqIEv9Yw/Y19M8I/LQwJXWTmDs+QbW?=
 =?us-ascii?Q?ypkw9cR+AGlrd6ty8McTQ9XHPJrMyLc3fFmePOevV5k7yrNVEHnEHJz1TAAB?=
 =?us-ascii?Q?Y8a2WIqyWuvkYqU/TV5ZD7PJ5UHQl+dd22AmIA11zvtDoCY6AqjPZuWwKfvq?=
 =?us-ascii?Q?PjCAP2w7nIcUL2CxpAwVZmzhfJsHWnuyRqvGxtMBZdSEB609GniBQhmudEH0?=
 =?us-ascii?Q?knnvqC0z/iGpWJpLD+OV6MYjWg6HpPOHOSfTI0wv3Pgaj7hRx++6GJLwydtr?=
 =?us-ascii?Q?SKB2hM3xUpRKb/VEYk0AqOcelAZcs81sg+eG6neU7I/VOCbfAXVDdXOV8JuW?=
 =?us-ascii?Q?S2jx+bjeurFC355bgSZPXyEzmdC0oqaCgI6rgBe5m46QZ3CqLi6a//FiDOFj?=
 =?us-ascii?Q?O9YCK82aBRWeCbScbSzUdMeUYn7XeOfe4orWc+Px1emZyb3WkKZiaSVRfB1V?=
 =?us-ascii?Q?cOfjUVMeWNajMbaVGPinQnedgy5kF/Wo0hetXAtsX8aOPqLpM613Rd0htVPR?=
 =?us-ascii?Q?hJdGR1fIlw1HAgflD1lfMd9R/23BfiTccnQuyCMZUWFjRCT3kmzeGsU86A3S?=
 =?us-ascii?Q?s+IaLNXE27YulzizVTm20DGIaYMQl8acOwFPIsVtvGvk/QEEEpt7acJtJa5I?=
 =?us-ascii?Q?NW3fisqezR9L5+6Xh72LW2Zo2a1toZlMYuRHaL3F6udg11C0fPWXMjar45Q2?=
 =?us-ascii?Q?KklTPitrJHOqm5Z4VQZW7YdyizwHjCuvxg4QKQGIL92m2+IcK6jk4qxnB/gb?=
 =?us-ascii?Q?UsoG7YIoMyDsY8DPVzx4fCNx2HrieXuXxSUcXVoPZRrUE3tB+18pMRYc8Kfx?=
 =?us-ascii?Q?jiNtb0H+Y5NH3XPIKosN4EErpsmqlmCQwpuVYdTBZo6N8igNWwP9jqGQPd2J?=
 =?us-ascii?Q?NJEjWZB6HVYlu807I2igxViCWpqvDoUvjxBxYKAi2HY6b/FHnS2k/821O36E?=
 =?us-ascii?Q?JFu7pGKNzaFts/VzJORxoFaltNqA+vACSTCapWAJdoOgKdKMikxAiGIyZGWz?=
 =?us-ascii?Q?Fz+0M+MmfrV3SWkUSDONe8Y3VcEjWBYAnE5KMYcGajq5J2rIq3Zo7bX30RAy?=
 =?us-ascii?Q?UoGQIt9go040AZ92BpW38ekZp5LL2FAfdFmnKpdtjG7CVqGRPdy0aUkL/RXq?=
 =?us-ascii?Q?e/3sQ5oUYHh8iYG65Zc=3D?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1cf8c96d-074d-4f3b-bcfc-08da9551a05e
X-MS-Exchange-CrossTenant-AuthSource: DBBPR04MB6140.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Sep 2022 06:31:44.4611 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IpQDAiUdyqFUQNKfedkjoPnon7ziElujqqmav0RFBvU2BycRzsiZ9x42ll6QG/yh
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBAPR04MB7271
Received-SPF: pass client-ip=40.107.6.76; envelope-from=GLin@suse.com;
 helo=EUR04-DB3-obe.outbound.protection.outlook.com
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
X-List-Received-Date: Tue, 13 Sep 2022 06:32:17 -0000

On Tue, Sep 13, 2022 at 11:16:19AM +0800, Gary Lin via Grub-devel wrote:
> On Tue, Sep 13, 2022 at 01:49:51AM +0800, Zhang Boyang wrote:
> > Hi,
> > 
> > This patch should probably fix the slow loading problem introduced by
> > 887f98f0db43 (mm: Allow dynamically requesting additional memory
> > regions).
> > 
> > Although I'm not against increasing default heap size, simply increasing
> > heap size may not fully fix the problem. I think the root cause is disk
> > caches are always invalidated when almost every malloc() after default
> > heap size is exhausted.
> > 
> Deferring disk cache invalidation may not be a good idea because disk
> cache is not mission-critical, so it's reasonable to invalidate the
> caches to squeeze more memory blocks. The real question is still about
> the default heap size. The memory allocation path is not cheap and it
> should be avoided as much as possible. If the first allocated heap can
> fulfill the most cases, then users won't be bothered by the performance
> drop that much.
> 
I see your point now. Instead of keeping a minimal heap, your patch
maximizes the heap to a certain point and then invalidates disk caches
to sequeeze the last memory pages. This certainly benefits the
performance.

Gary Lin

> Gary Lin
> 
> > However, I havn't reproduced the problem, so I haven't tested my patch.
> > I would appreciate if someone can test this patch.
> > 
> > Changes in V2:
> >   Use GRUB_MM_HEAP_GROW constant instead of hardcoding 0x100000.
> >   Renamed "rsize" to "grow".
> >   Check "grow" against sanity limits.
> > 
> > Best Regards,
> > Zhang Boyang 
> > 
> > 
> > 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

