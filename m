Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jnciW-0007Wl-7g
	for mharc-grub-devel@gnu.org; Tue, 23 Jun 2020 02:47:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:48622)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <MChang@suse.com>) id 1jnciR-0007V9-F4
 for grub-devel@gnu.org; Tue, 23 Jun 2020 02:47:31 -0400
Received: from mail-eopbgr130058.outbound.protection.outlook.com
 ([40.107.13.58]:21860 helo=EUR01-HE1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <MChang@suse.com>) id 1jnciH-0005QQ-Bp
 for grub-devel@gnu.org; Tue, 23 Jun 2020 02:47:31 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=I0BIDwRvCyfjtl0ReaNacFY6Adz/WCD2nLoouT38xjURXX0EXKC+eYpXfd6Ub0XQ2PLfs3NvST1f+IRutkDGwU6Dqg4H+Q/21d8ZPPb/QtR3Sopi9DOsSbf2A/zn2AWrF97nYYhWu/hX7rNTUhTagxfzgpTDLhBUoOdcuRa5VtFHk0KyT0ghvnLFcW1/IcOzLqguFprQm+JFBAMbhHsi+lOdDXoiCifcCa8oTwR5SZrLFaL3+QtfxMFkSnUm9pZxoS20wySO6HSsolqhLzWGs4gpYozwUwUxBDABzN1KA0Dkzo1m9G/fVP0IcvZRgIOVXFmXPcZ16IKRSjMHKq5z5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dCCEGC+7ycw27IgNV8Hfphl9wXsPlJSoapx+JKA5hsE=;
 b=RKmDXRaRuvZfEl6Pyray8ytpSDSeZVNk4JUE/lHgw+LpRvKO0BG+lzNvHxlz67SRYW0JCF0zbDzZ7qJGdgJX68li4fjlOftgbx2iaDsVUAkIYEvfPNuOs0xZCNvVjpG/kp35zV/XX4O/JJn63VebVT6lVU5Uz0b1Xc+74v94wUCBBM9C6LEl4Ynv1LtzTwl22ztllGQ0PU+kFwKLs/oaYQG7HoG8QjEhJpmYoEHL5q7fioFB7f7LdL+k9zxqI84GpqJuLQ1mEMzbOJQp/OTiVNrrSkS15R7yy8+4rVOSSxNtEK5kPLEm10QtSE+1KBh8JP0AorF+IyN2yFqDQtqN7A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mysuse.onmicrosoft.com; s=selector1-mysuse-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dCCEGC+7ycw27IgNV8Hfphl9wXsPlJSoapx+JKA5hsE=;
 b=Ewh2V+GePI8Q4uKYlDWD1AS985ia/UyLUPkIelB66G3GZbrBWaLj2P59rqunJutai3bmkyLgpLDNrs0W12hizvTtB9TGgizR1QmkbM2kniQtlkML4vdfWLGwwlEYKwzuo915YPex6IbvZwD6a7o+fBh4Fmw9uFLmegzQSNAvKVPZ+PvAfTe8wQc8nCIYK/WKNBhP8I7CFm8q2+Mh24mPFV7diu7J+1ekD+VCXkyk/okAOicTvEJJfZOwdMCmVO01kkQu7cGfoT1wLL3ciHylpUeIo8KiwQ25xIsRrjQEhfrJkPUl9edp9M3CW4iw95NlhYaIUzOckbOZINrZyUb3lw==
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=suse.com;
Received: from VI1PR04MB4991.eurprd04.prod.outlook.com (2603:10a6:803:57::28)
 by VI1PR04MB5678.eurprd04.prod.outlook.com (2603:10a6:803:e1::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3109.22; Tue, 23 Jun
 2020 06:32:13 +0000
Received: from VI1PR04MB4991.eurprd04.prod.outlook.com
 ([fe80::381e:6338:c299:3a90]) by VI1PR04MB4991.eurprd04.prod.outlook.com
 ([fe80::381e:6338:c299:3a90%3]) with mapi id 15.20.3109.027; Tue, 23 Jun 2020
 06:32:13 +0000
Date: Tue, 23 Jun 2020 14:32:04 +0800
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] btrfs: disable zstd support for i386-pc
Message-ID: <20200623063204.GA16299@mercury>
References: <20191105091949.29559-1-mchang@suse.com>
 <CAEaD8JOP8haYS3_ZatzNNGwfvKbHRq08kM1MmX2h4oSAMO_Wtg@mail.gmail.com>
 <20191107045504.GA4084@mazu>
 <CAEaD8JMMXS34MejD0QotKqUB98fzgODmn+Gs7xP5pc7NP+5EeA@mail.gmail.com>
 <fd0473e6-c0be-d927-10b0-1f1bfa7b1b82@archlinux.org>
 <CAJ0EP40iRcS2sL2yROYY8SHww3i7GJupao9Bh6qJc1uYNjSTtA@mail.gmail.com>
 <6f2be4c8-e90a-d16a-1604-dacb1571cf8a@archlinux.org>
 <CAJ0EP41cw1U-hZHR96oKuoG8gwQgGRyOfH=9ENihQZws-F_0ew@mail.gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAJ0EP41cw1U-hZHR96oKuoG8gwQgGRyOfH=9ENihQZws-F_0ew@mail.gmail.com>
User-Agent: Mutt/1.10.1 (2018-07-13)
X-ClientProxiedBy: HK2PR03CA0062.apcprd03.prod.outlook.com
 (2603:1096:202:17::32) To VI1PR04MB4991.eurprd04.prod.outlook.com
 (2603:10a6:803:57::28)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from mercury (2001:b400:e28e:f16c:fa9:e4b8:59bb:acc5) by
 HK2PR03CA0062.apcprd03.prod.outlook.com (2603:1096:202:17::32) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.3131.11 via Frontend Transport; Tue, 23 Jun 2020 06:32:12 +0000
X-Originating-IP: [2001:b400:e28e:f16c:fa9:e4b8:59bb:acc5]
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 0febb538-fc11-4877-f5cd-08d8173f2a52
X-MS-TrafficTypeDiagnostic: VI1PR04MB5678:
X-Microsoft-Antispam-PRVS: <VI1PR04MB567876265EFF6F027086F660AB940@VI1PR04MB5678.eurprd04.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:10000;
X-Forefront-PRVS: 04433051BF
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: UZPfuQoHnsbwJe1h3KBjiqK59kMNSLZHIJhPax4KkxxDxyQAKd2/6/7KdxmDeFLlUTnAAx8ZuOqzg6ssHk6SXBo1ohyqbLkhAGSClSSNBUxF6nCTXTVEzZGWV/glZmO9a0dZGgcJvsEbKukSvnR7WtCAJNsOuJB3KwnqYwzKHhOzjZQkRs0sOkSeJIeSFM+7IaFL/XiqSwD/nlN1kZsgln3hLZ38fau4pTmLF/pz1tbayi4n6qcKq4/vMoYKILYsnohpGXFKVN1fkk1/cYkKnI5YJA9rLAhydUz7SUNPqyRB8DQ4YLicxvYQce9rl38TeQ1r9FE0IcrsRbyCudxctJ1Q/vZZoisgDEIhNKL8t4+RcyhdjfOxueNj+FZyzIVBQAMWVfV0c6ODIMAFUyGI6w==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:VI1PR04MB4991.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFTY:;
 SFS:(396003)(136003)(39860400002)(376002)(346002)(366004)(9686003)(8936002)(55016002)(5660300002)(33716001)(8676002)(2906002)(86362001)(16526019)(1076003)(66946007)(66556008)(186003)(66476007)(6916009)(6496006)(6666004)(53546011)(966005)(83380400001)(9576002)(316002)(52116002)(33656002)(508600001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: HmxlzDqgf9/B3Y6O9OQGiPIz284zTP/JRF9wLiCXxL3sworRMexdBf2yxxVkXVbbSDazbHK+CKDNsj4UwKWWuflmch6mxMkhoA4OWM4Tnf70/yA7n4co0EY3CScT9yExlkVFGre2zq+Lzm6aX4MdnaGi8RwbrViLq18jgGnuMD8LXKio0y+ttFx4fmdoqyQLj/usB3AwKRGwILgp0hF7n4SUENEjgw3+rktBExpOg31o3a1I+Gw6JCvCSuBTzpxBeujEGN2NYRmtx04MKd6aS8JDd721caKLzRIxt6LMIYF/b/A+sQEvRrzfNSlWU+oKeOy3luY0MsjASkWssZATiCGJAI8N0RbMDewwk3L8dO7elS6Q3IrW2VFCFZHvhglwUKcnWzxu1Ba1DEGkeTEwXjmoWX3ELduKVFaFj1MatOsmZwlv0js+ll2UoDR5uhgL09OEwoLUTmf6q4uJ0YC4eCHqoO72e75OOI3VbMrl20S5EUm49nlYud3zsUpu6bqfdesNg1LDjEXkyqIgDsXryF7y/ZaY5cf88LEBv60aoO4=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0febb538-fc11-4877-f5cd-08d8173f2a52
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Jun 2020 06:32:13.5642 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 75WeRvqQENYAKpDMLGo0LUvzzhndvCuOquloq8ZZ5MFOH+Dwew3s22gGNYxjLLQE
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR04MB5678
Received-SPF: pass client-ip=40.107.13.58; envelope-from=MChang@suse.com;
 helo=EUR01-HE1-obe.outbound.protection.outlook.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/06/23 02:47:18
X-ACL-Warn: Detected OS   = Windows NT kernel [generic] [fuzzy]
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=-1, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=_AUTOLEARN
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
X-List-Received-Date: Tue, 23 Jun 2020 06:47:31 -0000

On Mon, Jun 22, 2020 at 10:16:49PM -0400, Mike Gilbert wrote:
> On Sun, Jun 21, 2020 at 2:56 PM Eli Schwartz <eschwartz@archlinux.org> wrote:
> > But anyway this isn't true. There are valid reasons to reinstall grub on
> > old systems, in which case you are most likely not benefiting from zstd
> > support one way or another, but in this case, rerunning grub-install
> > destroys the working bootloader code and fails to replace.
> 
> This sounds like a bug/defect in grub-install. Ideally, it would look
> at the size of the embedding area, and abort early if it is too small.
> This should happen before files are copied to /boot/grub, but
> currently it is done afterward.

Even though the system can stay bootable, it cannot receive any grub
updates afterward, thus breaking the principle of backward compatibilty
that new build couldn't run at all on an existing system running old
grub.

Thanks,
Michael

> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

