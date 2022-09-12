Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oXZ4d-0005ha-DE
	for mharc-grub-devel@gnu.org; Sun, 11 Sep 2022 22:21:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55934)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1oXZ4c-0005gq-B6
 for grub-devel@gnu.org; Sun, 11 Sep 2022 22:21:22 -0400
Received: from mail-dbaeur03on2061d.outbound.protection.outlook.com
 ([2a01:111:f400:fe1a::61d]:56801
 helo=EUR03-DBA-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1oXZ4Z-00018G-0h
 for grub-devel@gnu.org; Sun, 11 Sep 2022 22:21:20 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=jdRGRs6qoYYql9THEUQHZB8BwB/Wr+pKULR2aEjN8M8Wt9fP6fPO5X0a43MFuwF47uvX/nbGBPzLni/bVIbcLr+VQzfKVNy8wu7iRZAbcrZqPD5p4wJAUgy84XBoWyjfy9pBDrlWbQyT+RvU0cYgz87bWs2G2GLdA673E+QlKKDU3Ora9qCFC09b/C3F7x85sEArih7Ij1u2Ph0INDA1JmH3GwrJ32ZoMW9inf8GJU1MzzJO64HQc+xHAHxM35gM+Z/NjE9zbHBFB0V4LqO8a5zR/vrmToXoapI8N0dRISPcq0HC+agLSalSBPCujfvAK678xvMic0pHNCgbCADIdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=c2rnNpzzKVZw/tfbP1Hf1nF6hOMO4ZRZLQB62SraXS0=;
 b=kfGMmLT/r7skEWw31+0+bb6vbw8406RbMor4lQhMrprNADG5yIJxZjFscISCQAJAAgrSHzQfX0pzrR3y9V6uXA5XIDeRKac3Aplii8PM0MF+msp+zrgyFOG0WabrF3RQxxlHfI8zTHVaxeOvN6iC4z1LZe9n6Zgw8LIDfFKJRl9SSAAUNCercWwl5MSut9nuBcAgAMsWRMQRHcFVSte5wrKFlc6jf9rI3BFayYS5VDzKCPuMOsac5i2P46/R6Ri5b6RVMkENp451xRWetTqKJzx7p+Y94nh8hZ/p6immCrns2+jmN67gdJthcKlYVVsotsVISBvbSBe17mJ1hH+h2g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=c2rnNpzzKVZw/tfbP1Hf1nF6hOMO4ZRZLQB62SraXS0=;
 b=1GALT5uP3T/Kj9LzYSxJ2gDeo9xLhZqNnrX1kIVJGrcx6STSlWSjOHsEDluoJGlamb28x5XfV7ks4nHsHZOPyHPGs6vXoIAtb+cKIC17LeRuGqKPtIhRh+zJOsXKM+KLW12u4FfctuJ8fdgumM16U0+V8o7HtEXAZWDapFsdq3bdtVh7is4IhCCtu9iqXTUb4MiYRTZ3PY5XEevNibPGWsotELMukC8ayqWiTAGNjjSSzxepwj7ztI7RLmLR1zqCubh+m6NB9kccRButLjiG9COlYINO8vlEv8u4ClZMUevheaVyiGfbGD1A3W1pJvYmlj8Yet4qAx5E8ecyREZBJg==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com (2603:10a6:10:c7::18)
 by VI1PR04MB6974.eurprd04.prod.outlook.com (2603:10a6:803:133::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5612.22; Mon, 12 Sep
 2022 02:16:11 +0000
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::3c9d:640a:1d48:fc6a]) by DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::3c9d:640a:1d48:fc6a%4]) with mapi id 15.20.5612.022; Mon, 12 Sep 2022
 02:16:11 +0000
Date: Mon, 12 Sep 2022 10:15:57 +0800
From: Gary Lin <glin@suse.com>
To: jim945 <jim945@mail.ru>
Cc: grub-devel@gnu.org
Subject: Re: Slow loading and GRUB work after commit 938c3760b
Message-ID: <20220912021557.cb5xo2mya33vamh2@GaryLaptop>
References: <cc5b5650-a8ff-7702-2578-e3b606f88fb8@mail.ru>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cc5b5650-a8ff-7702-2578-e3b606f88fb8@mail.ru>
X-ClientProxiedBy: TY2PR02CA0013.apcprd02.prod.outlook.com
 (2603:1096:404:56::25) To DBBPR04MB6140.eurprd04.prod.outlook.com
 (2603:10a6:10:c7::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DBBPR04MB6140:EE_|VI1PR04MB6974:EE_
X-MS-Office365-Filtering-Correlation-Id: c9fb5e0d-e788-4d99-4e10-08da9464c316
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: mUAfIewFB6a8cZkeT54GBt34Royc2JpJZNQM2psSRJM3zUe03PLT9FSCGxew7cNKMWdvPHPj1Mn6lAFl6cSTUBa1ERoHTHc/Nc0E7Jla0U2kvSiEaa9MMMoAg+4OivlyZkYmXcitcGgfzhzEhxn5N8A+9I6ato7wOl2c0W1KjvZLOLkUuMseAT8zoC0WI+76d0JAv+dYKk6LiEiF0psiK4pAXSs72cg6Rh7ioib49Ts1FruBvB/l//l0ipIME6bQzAFIVzhj/4aeV6LVenioe2nKbK6awAfacoYgwIt4v14/nE4XWK8luLCx4Ijys3mTFXWj0XFSy/VjbuXyFTPxCFsNVOfDPoI3Dag2GcXbWDe4fgwm71I7KzOdj5ZMsjeuQcmbpR0BEFhsNKuWQGmBwYdQUKOULDe57xlVAgIdbcm1fIPEZa0KaJudcpuyWyKrR1hUzsMgQWCEpLKDgWP/JrDrrnC9A0/VKFOUHl0C5mqfH24NctRma4ZvbOziIPmaAz5qopzpbk4N8tXwVNNHtGm8yMLyQJvO9TMyxUxx0v7KhOGuD6edMgnvoyOcSrUIWR5M3QVTp+21ANdXL2ycSm1XnyeDd8UcCA9yEL6q93jRxNg5dAcRYgS9D7+ae3meINVEXupXCj3a6T6RKn9att/eVXEj9ofvg478VFlwkr7Q5i24b2AZuFfjyXXaUN/R4Gv1R4zo4sYhJGY7kEutK4dkVlU0KSGpoM1Mstla1rA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DBBPR04MB6140.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230016)(7916004)(396003)(376002)(39850400004)(366004)(136003)(346002)(478600001)(6512007)(6506007)(6486002)(26005)(9686003)(6666004)(966005)(41300700001)(1076003)(2906002)(186003)(4744005)(5660300002)(8936002)(33716001)(6916009)(316002)(66476007)(66556008)(66946007)(4326008)(38100700002)(86362001)(8676002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?IYs283hDfwSUQucCiogwrXvf+at2iKkrlib+bOiq3kkYwuk6DBXjGnq1DP/3?=
 =?us-ascii?Q?Bn4/XQbjSOdNgAZWh5M84v9NByS6hppKdKM8BMtamdaonXAqOW7sNJG9UI1l?=
 =?us-ascii?Q?oh8ja4dqfo2vkmqowkZNDx3FcWxv+XenB2VVLGZ9o4FG87r80rAkERT3NCDY?=
 =?us-ascii?Q?r6fbP74ag2mMfDVYwDWm0xA6fa34I7UHYXaySoC9bXZhSaKIF2qvfawDDKVb?=
 =?us-ascii?Q?MwA2vKVW8xVV7di7uC3qzgF4mb0/d3KcrCr5k7TLBWAao5R2H4OlAHjak4tr?=
 =?us-ascii?Q?EwMLEyJ62vomARypjiNHLJt8T7rl18ZgI8EQ3k5iWqWur9NVLT6OH7r3YtwT?=
 =?us-ascii?Q?+pnOWzCH8nmGaai+npl4Lcb8SwJlZpIstl0k5jlZaStKnQTRmifHGtaH8Dci?=
 =?us-ascii?Q?g7t+WpMwl18Vev+IhtHx7CSq7mHV2VluPFrjt0MkGYFXTHr/gbKXrjbsXh4/?=
 =?us-ascii?Q?fCoMsgul0RXpy63Xgk33nhvdk60KNDpu5rWy9u+8P6c6E3NNfL3+gi57H3B8?=
 =?us-ascii?Q?CRPwwhoN35tbhqxDdD+IlcnujPQjqTF1o8D10tnfRf0m2IC7u2co2oAj978/?=
 =?us-ascii?Q?OuooaXVIb1PIDyeyu+0/70KmPztukM74dt4bwoZW8/azPOWCe3P2UcROsMB/?=
 =?us-ascii?Q?hZxGiySwbwEpoJWXsyemJC9fsYHhUXtjr0vHHbENfCFCgaUqZ9JVj1glUiin?=
 =?us-ascii?Q?QS23HOsiiGO8Q+RyOvT2FR7KJH+vip7lfJDGuv74c8wT7c8TeZwjQuZWuNHZ?=
 =?us-ascii?Q?nNipPBEIxZ1XvlcQmmTtVk5q3Zbzw3vl7eeeWDlH73ctCd+yi4HJ8OrO6grh?=
 =?us-ascii?Q?9yvN9uDDmXmkDkLIS8a0mYyPHCBXHgWsYp0wZPHbXpfR1t73WJ5SAZIgHy+1?=
 =?us-ascii?Q?JggUr7Nw9d9GpqPCVhhZZ1Mk9z0Pui4BFGMBjhMeehkSpQyEITmFxkh+wcSo?=
 =?us-ascii?Q?g5e3rOo8G7qd9Sl0yEfdnQg0Zh4QL9nWeaIvBP2uK2kDzddcbJQiY9aUGXgv?=
 =?us-ascii?Q?Ufozre3/2xhVYQBPuonOS/juXWg2ZfNkuLkVb1knfdkkJgWkj27CmwJrg9cT?=
 =?us-ascii?Q?gUV2BDDb0m7Qb/ff8DzgIDP/iqj4YPaNtwpzWdvw6SIfJ8vMkl0eP7aOnVZD?=
 =?us-ascii?Q?r8cmeTP1VCBHSeSnn5/g+C5vXNz/Zw/95zaYWIH4aSW/CjP18mwW7h6ceuy0?=
 =?us-ascii?Q?eTHn2b4COYQn4H9PD91vApLhlPZ4wjteziwmuZ29eF0CsqYyJb1XmQnS3Orb?=
 =?us-ascii?Q?ICk1MBjs/eLVN6fp38OEwaYHbYLE+qjO2/l+gr7q/5U6iQ0DDW+feQuWjpc+?=
 =?us-ascii?Q?TT9zaX+U9q490uaGEMKZThQx8XLN6p7CB5scZmFgcmaFZluYMYRaEDMQp76W?=
 =?us-ascii?Q?xs9nxTmtsShDhIsjKqdEHEoj8qD93W3aZ62U5BeyRMcBXqvy4roem4xFClmv?=
 =?us-ascii?Q?QG338ItONCTb5gWdGF/JjzyPF9+Cv5UfXTy6qyDTWXDCgTMgs+twZkaTQ4OU?=
 =?us-ascii?Q?XTDYlBeQNlZw9Z17tjkm3gL9LqG4wPgYcdrkkviWRkFfRH4nrqGsu1jzYFtx?=
 =?us-ascii?Q?jZnr+RY22beOyZ03yMw=3D?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c9fb5e0d-e788-4d99-4e10-08da9464c316
X-MS-Exchange-CrossTenant-AuthSource: DBBPR04MB6140.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Sep 2022 02:16:11.8255 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cec465F2jDJstWB6tWawRcRy72COyeSpv51bhkNskpE+36EvCGYujjbzXnOQBKSs
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR04MB6974
Received-SPF: pass client-ip=2a01:111:f400:fe1a::61d;
 envelope-from=GLin@suse.com;
 helo=EUR03-DBA-obe.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Mon, 12 Sep 2022 02:21:22 -0000

On Sat, Sep 10, 2022 at 09:33:47AM +0300, jim945 via Grub-devel wrote:
> Hi,
> 
> I am compiling grubx64.efi with modulescpio exfat ext2 fat gzio iso9660
> loopback lzopio newc normal ntfs part_gpt part_msdos probe read search tar
> test configfile echo xzio squash4 sfs memdisk
> 
> The prefix is stored in the sfs container.
> 
> After applying patch 938c3760b, the boot time before the menu appears
> reaches 15-20 minutes. The work is very slow.
> 
> And in Qemu this problem does not appear.

Sounds a similar problem discussed in another thread.
https://lists.gnu.org/archive/html/grub-devel/2022-09/msg00005.html

Maybe you could try to increase DEFAULT_HEAP_SIZE to 0x2000000 or some
other larger value and see if the loadiing time is improved or not.
https://git.savannah.gnu.org/cgit/grub.git/tree/grub-core/kern/efi/mm.c#n42

Gary Lin

