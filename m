Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1m1jyu-0004lQ-Fj
	for mharc-grub-devel@gnu.org; Fri, 09 Jul 2021 02:27:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45282)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1m1jys-0004lG-Mq
 for grub-devel@gnu.org; Fri, 09 Jul 2021 02:27:22 -0400
Received: from de-smtp-delivery-102.mimecast.com ([194.104.109.102]:54594)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1m1jyl-0000ri-OP
 for grub-devel@gnu.org; Fri, 09 Jul 2021 02:27:22 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com;
 s=mimecast20200619; t=1625812033;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=nPgfy8KfaDxfbrcea9qOXF9A2Egbn3rEZHny5Ly54sg=;
 b=ZLXzYDnYZ56P+thQGV70Sfyh30wvHDTsZf4ibfIbrpR/4TT47BrCgqllPx2bHhMj1nGV/T
 cEth6ij84OvFguGC38PHIqsV8vH2PIE4Tee1DYKzihQpewqYpcSNigI0wW2EPNDe2TRfN5
 Q4gP5is6mcnGMrOmJ4ieSNBwczh2yi0=
Received: from EUR03-VE1-obe.outbound.protection.outlook.com
 (mail-ve1eur03lp2057.outbound.protection.outlook.com [104.47.9.57]) (Using
 TLS) by relay.mimecast.com with ESMTP id
 de-mta-31-E7E36SAKOWWETaqujYZmkQ-1; Fri, 09 Jul 2021 08:27:12 +0200
X-MC-Unique: E7E36SAKOWWETaqujYZmkQ-1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=bHAajuDibSAMu0s1GbHI777seuA7S6GxmWw5JEZAj8aAsOl4V2ORj0aRbjinfK5MvbaPELgm6GS2dXTcjuoOp002/xivZIK5kqCltEn/2gxC8ERFYMMQJliE3hFlsYV4h60zEzmiWjg9UiPusVq6lMu2uuf/ZfJw2naUK+Rzvowyo/MOlfNB12VJNTZT7/KVIjONL0yAtilwMpnbAl/eTWL379pWoEfLYCXqtUxPOZi2woADduewLpjjxk2CHDqlrAdjSECgKwZcZjwt12SX3AKdPSzxuUcj2yhmgN+CjkKQ90pK7BSrJkRn0IFQXzco5Wnn6jqTo1OW3uDLWa3t+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nPgfy8KfaDxfbrcea9qOXF9A2Egbn3rEZHny5Ly54sg=;
 b=BzguwOyBokllwsWgKoLP9zq1CS4SiJ9QgOXyodVa9/HBvaAkD/MpgBnOL1BoMHwJmmkbOsyO3ac8lOAhNUUH3hZBL3eagSlCn+NxPXAuAst/KwVDB3SWsGU3CtzQ4wcUSIqzeIm6BO2FcQz0tPNBlW7M9aDr2GjBNhZ8XEg1R5TwWPe8OOT7v4Z6t1xIOIkoy9+WW4YRmqzxlJ8/3V81OvBFFGJuqYfrw0P+0dQ9EWzvPP6fu0x8CAb/xUR1ROuhEQw385vmP3VSNkkaR+Z7Hpeo4wrgZr08FQ6LrpJuVZScrHnmP3UfMouP/TrN2XAuwQyC8QC7ZcyIu5Dwf0OIcA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=suse.com;
Received: from DU2PR04MB8648.eurprd04.prod.outlook.com (2603:10a6:10:2df::21)
 by DB9PR04MB8462.eurprd04.prod.outlook.com (2603:10a6:10:2be::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4308.23; Fri, 9 Jul
 2021 06:27:10 +0000
Received: from DU2PR04MB8648.eurprd04.prod.outlook.com
 ([fe80::245b:a7da:fcc:25a1]) by DU2PR04MB8648.eurprd04.prod.outlook.com
 ([fe80::245b:a7da:fcc:25a1%4]) with mapi id 15.20.4308.023; Fri, 9 Jul 2021
 06:27:10 +0000
Date: Fri, 9 Jul 2021 14:27:05 +0800
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Sayanta Pattanayak <Sayanta.Pattanayak@arm.com>, nd <nd@arm.com>
Subject: Re: UEFI Secureboot not succeeding with Grub 2.06 and later version
Message-ID: <20210709062705.GB7254@mercury>
References: <VI1PR08MB4477494D36C2590032C9BA6798009@VI1PR08MB4477.eurprd08.prod.outlook.com>
 <20210707131447.os4pkb6jgyevhfd6@tomti.i.net-space.pl>
 <VI1PR08MB4477E7B4FCEB1C7B1A7DF63198199@VI1PR08MB4477.eurprd08.prod.outlook.com>
 <CANBHLUiSpy0AAobdv7RvH4iRE6HkLm2fooz+GDQiFjrO39_Z3A@mail.gmail.com>
 <20210708120131.GA15135@mercury>
 <20210708133115.p5bbmcoi3ms5bs6m@tomti.i.net-space.pl>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210708133115.p5bbmcoi3ms5bs6m@tomti.i.net-space.pl>
User-Agent: Mutt/1.10.1 (2018-07-13)
X-ClientProxiedBy: HK2PR0302CA0024.apcprd03.prod.outlook.com
 (2603:1096:202::34) To DU2PR04MB8648.eurprd04.prod.outlook.com
 (2603:10a6:10:2df::21)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from localhost (36.226.47.79) by
 HK2PR0302CA0024.apcprd03.prod.outlook.com (2603:1096:202::34) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4331.11 via Frontend Transport; Fri, 9 Jul 2021 06:27:09 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 525266de-fbb9-4718-b1db-08d942a29518
X-MS-TrafficTypeDiagnostic: DB9PR04MB8462:
X-Microsoft-Antispam-PRVS: <DB9PR04MB8462E38721E2459411DB002CAB189@DB9PR04MB8462.eurprd04.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:7691;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 22lKUkQBzabSjpfMbkOXI80a14de1nDaGHIk+3jjaYRiYPv8wSDnJxHcfJQdseVmPTYTB1tXUtC375ZRSF3xUfPCDX4m00jUNmiBYVSj4wO4WH3fxAbHxNhHR7r8XBTqJ8iWOXdLCaoESAf2MoMpjU/JyFPU9u0r96LU3pb5Swtf/3lzrCWtecY4I81bnviNjg6JXibPD97lVpCRSbdqtwEE3lCKAiwY7wW0yZQTGYLC12AbvOjKkOvguD4mHZ+wt+lygcIfENAGGcuPiD0CpBgkUXrt2IVo8VKF6M6yM2gzoa90IIkL4xbP4Cgz26hhGVIMbxYXyMFu2eauuAsCktOM54IAjaBay6NaqTzX0c1iiKz4vFnmnjgMtaH14yIXOEyH0wi4KxaBXyA3jiSehqsksYX9ikdEsYsf+h2jtUDLLpqPJe0ZUTvyx30bRIg4LzJAeeG8VOv7XzvbYVaET6Sc0GrdpiXVyTo/YwmqBtVtW9M9MDN5S7cjvns7da6wSIYmEbiWLfbw4ZLqdt+igBWuwfSgRMCD6B2sIEDvbtqFhBs4XXYg/qdGJbGiCG/L0gc3Z8LLx10X71Sbo7VrstMp4M8TLA1S85TJhtLZj53qIpuEiPYEXKgO7+k8f4b5Gq4e7TpCVlXlxdeRuoaVcrIQO/mPcnGTNNsD6aB252WoQgHUd/EDalKPiQOV3ZVVa7V7jqytFnGmTECGVeu+UzLckpmM2fPcc1p0lOEQVpc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DU2PR04MB8648.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(7916004)(346002)(136003)(376002)(366004)(396003)(39850400004)(33716001)(1076003)(83380400001)(8936002)(38100700002)(86362001)(2906002)(8676002)(966005)(316002)(54906003)(6486002)(4326008)(478600001)(956004)(5660300002)(186003)(66556008)(66476007)(6916009)(26005)(9686003)(66946007)(33656002)(6666004)(6496006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?/qrDu0i7vjqgd9sBUarY3x7wjh1L15AHtuAdzZKK+IgXTZQbHU2eALC8mLrG?=
 =?us-ascii?Q?ELaFYnGy64QQqVT0rwq0eMlZfXV8sAUxbhVTvIRMgPO6TnuhyGclzeHMyDGf?=
 =?us-ascii?Q?owEGxfkEgUIh+PC3P+4DZMVt9jQprlEU+/WYEqJmzTtyeXvvLXA7vajWeV2e?=
 =?us-ascii?Q?Qc8yNi8pZvoADnrCODToP6C3UfOXcnlqwthFUSBwQPzE9tFAO17XfieEjwb+?=
 =?us-ascii?Q?VHikCWyMXH5Myf9dTD4CLblfb6WEenjXXup2VtdUDOxpE5D6EaVxg91bVIEI?=
 =?us-ascii?Q?qOscoNDoaaAQEAbsOdbTfnYyNKfTsk0QK9HC3icU+AOf/ZKmREDVG0A9js+q?=
 =?us-ascii?Q?XkiQ2a6fLBGlsv85YTI61TaP+vVd7T/9StQb3bvSEAtbGVvlWJVhk4wSIXrB?=
 =?us-ascii?Q?0DdY0s/+k/A2WdwhhTST9p8XamIKK+rTulmIwkXjTN+H0/MaO35623eLYaE4?=
 =?us-ascii?Q?6Wx5A1dft92Pgny9qVfQL2OS7j+v6TEQUyKiSKl42Udj4RF5vhQ4kX98orIL?=
 =?us-ascii?Q?Kv4Woq/iUF7WIE3UqSJqH/qkCsQKCo7doKsh+mprwuhwjP9LA5vDDp5K95Gv?=
 =?us-ascii?Q?Pm2GwfbuJk1TxeAIdaxYDcYZK+5kmJuvrQvsCEk9zsXEWo/cz6LMJnaYJgA9?=
 =?us-ascii?Q?TwC9ttD+Uo6+oLk1pCmcMEiPdPiFydcRQqTh0kfxkmOw3lsqbHw9ASxIdseu?=
 =?us-ascii?Q?WM5acJpQfneqGVDRPqX7MWubsxZ0syufh2AwW8wGshosoVsG37gw/DrhaWbw?=
 =?us-ascii?Q?28GdYsDvtLxMYHEcHVWD8+YhQwL9srVQxpPY7M0QAJ/9+G+mDYrLI9ymvtER?=
 =?us-ascii?Q?u/LMuBcxVq6tQMBgWNlS6rZWpWLIqIjA170S6fes79KOYfh69VFLWauHJtNc?=
 =?us-ascii?Q?Ya/A12iZq66NpYHM2s7jk44Tyh7Hd2tlx8QJjWXuURR4k2iRkx3RPqbg47nA?=
 =?us-ascii?Q?6nO2GnfiBgpnk+HQJTjWKLTeJKVSsZOYHJnzGEicMlPBbazz0qPf+kAdYE0J?=
 =?us-ascii?Q?E2KPnAxqovckvTChsmjjPteFj4hJGtyRXXlDUQAyTWU2uRavRQwTcxDDeCrB?=
 =?us-ascii?Q?YhH+b1Akw5Fcat9Zo3qf53dBqUqvwa0wqMEaqRWmksVVqnl2qZGzLnumSpD5?=
 =?us-ascii?Q?ltxE0Tp+soHqDQ859JORjtsz/6wo0t6edJYLSIUZidog8mjFgxvzWvtrxKM5?=
 =?us-ascii?Q?jRdo7zl+vm2rDsNER0fA94dQeNXESXlHrm1tZpTe7rLsiyal56zM0wcy8MTW?=
 =?us-ascii?Q?Vi1Ke6nqlxJ0i3JhfWZKRRNlmUFU448BGwQwraPfRUXPOIQf9PXSZh23uqzE?=
 =?us-ascii?Q?r168hYuKJo/rH/l0tmF/Ba6O?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 525266de-fbb9-4718-b1db-08d942a29518
X-MS-Exchange-CrossTenant-AuthSource: DU2PR04MB8648.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Jul 2021 06:27:10.3931 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7/SI88gSOvQcx5dfqT/rLkM0i5M7BJVSJzDwtXptbDVTI6rNzUYu76CXDu/Otos7
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB8462
Received-SPF: pass client-ip=194.104.109.102; envelope-from=mchang@suse.com;
 helo=de-smtp-delivery-102.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Fri, 09 Jul 2021 06:27:22 -0000

On Thu, Jul 08, 2021 at 03:31:15PM +0200, Daniel Kiper wrote:
> On Thu, Jul 08, 2021 at 08:01:31PM +0800, Michael Chang via Grub-devel wrote:
> > Hi Dimitri,
> >
> > On Thu, Jul 08, 2021 at 11:51:25AM +0100, Dimitri John Ledkov wrote:
> > > Hi,
> > >
> > > The below mentioned commands are useful. Hence we need to debug this
> > > further and establish further details about your setup.
> >
> > I think the problem here is that arm64 already uses LoadImage to verify
> > the kernel image so the shim lock is not really required. IMHO the
> > lockdown verifier should be relaxed for the arm platform as always will
> > be a verifier (LoadImage) used to booting the kernel.
> 
> To some extent you are right. However, please do not forget about
> detached PGP signatures case.

Indeed. I should make it clear that this is specific to
GRUB_FILE_TYPE_LINUX_KERNEL asked to be relaxed in the lockdown list for
arm64.

Thanks,
Michael

> 
> Daniel
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


