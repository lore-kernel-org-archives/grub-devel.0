Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lOvOL-0006IE-Mr
	for mharc-grub-devel@gnu.org; Wed, 24 Mar 2021 00:45:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:47224)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1lOvOK-0006I6-6u
 for grub-devel@gnu.org; Wed, 24 Mar 2021 00:45:12 -0400
Received: from de-smtp-delivery-102.mimecast.com ([62.140.7.102]:36866)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_CBC_SHA1:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1lOvOI-0005w0-2F
 for grub-devel@gnu.org; Wed, 24 Mar 2021 00:45:11 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com;
 s=mimecast20200619; t=1616561106;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=6+JAdGXr1HMobnbmH3WXKkAUqvrk2JC/A6G+QDVR0v8=;
 b=XAUVZGG9JNAHPQYn7o4KeAjYKUFzrJnk/pxh8nCsBPz9/+KvWYtT4HxS/nTN+Z/f48hdc/
 dzxBl/1P1XMm7SpMPz9VDb7G58KtE9374C6k/LCdyDg0b0NUVSkMfaUz1E9UVsVO5lyCkv
 Vbk5J2Vz9im7SdFADvgDOfpiVGlx1WE=
Received: from EUR01-HE1-obe.outbound.protection.outlook.com
 (mail-he1eur01lp2055.outbound.protection.outlook.com [104.47.0.55]) (Using
 TLS) by relay.mimecast.com with ESMTP id
 de-mta-36-LG_sLp5GP0-mX4zqDushGw-1; Wed, 24 Mar 2021 05:45:04 +0100
X-MC-Unique: LG_sLp5GP0-mX4zqDushGw-1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=isIyn02unch+S2/Gf9zL2H/8GLXZXZktjoQ0fJbzY/+eAZSvEQiPNtvLaJlhc8XTyJnu5SNx0X4lP7ep56oJk26ehnRrgRq4lRWYOwhmP5qWn+pT6kSMtmQD/pdE2l2pDiHCfmtDJ/FU3I/WwFELYgJADi/oFnaGg82z8k4ziyC6iqlcyKWLRfasjHKsZST+UG+MDyn7pd2XdWeZyNQnmGuuC+4IbtIgNhdv5XWVn1VF02zj8utxbQNEuuJsNhNPcU0/yPkuVnKirZcIH8OQMG9khJGjOmiIX1Rgfm53yp7sTk6lvgJ8wywBz96Z9OVT/cPw3Izd8uGfN7DGwZxU+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6+JAdGXr1HMobnbmH3WXKkAUqvrk2JC/A6G+QDVR0v8=;
 b=cxC6iZDO8lq7smr3KfWPPKXrkhsBuOl0V1nEZZE3pdu1sgf3iR4NLe97jKL5kN2WctvrmPGFdeFpdUaIAevF+Fh1FmET38bIbPnX9FujZ2hI5RrizdvKPz4UtL3Oy2me0kmxKJiqeyPhu1UZgQfKkpgdWmMZwMobXSOxz5ZqZa1DOaEQZBrh2/fnOqhfNfJKw8lkBskgjxTQYLo3IJrXyFKKn6doqKYgLS4XSPlwvc7/0hjWnfAfwUmIJswuR0Z7bBDEJzielUe8Fapt1B+jVI02nKRsWNQRiSamfP5hOSRT+4uF4zZ0Vra9pGh6RrPK+Mn+9eFx7Ba9tFP7XWIcTw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
Authentication-Results: net-space.pl; dkim=none (message not signed)
 header.d=none;net-space.pl; dmarc=none action=none header.from=suse.com;
Received: from VI1PR04MB4991.eurprd04.prod.outlook.com (2603:10a6:803:57::28)
 by VI1PR04MB7072.eurprd04.prod.outlook.com (2603:10a6:800:12c::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3955.18; Wed, 24 Mar
 2021 04:45:02 +0000
Received: from VI1PR04MB4991.eurprd04.prod.outlook.com
 ([fe80::28b7:e423:c3d7:7ccf]) by VI1PR04MB4991.eurprd04.prod.outlook.com
 ([fe80::28b7:e423:c3d7:7ccf%6]) with mapi id 15.20.3955.027; Wed, 24 Mar 2021
 04:45:02 +0000
Date: Wed, 24 Mar 2021 12:44:52 +0800
From: Michael Chang <mchang@suse.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Colin Watson <cjwatson@debian.org>,
 Glenn Washburn <development@efficientek.com>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Marco A Benatto <mbenatto@redhat.com>,
 Javier Martinez Canillas <javierm@redhat.com>
Subject: Re: [PATCH v2] i386-pc: build verifiers API as module
Message-ID: <20210324044452.GB4620@mercury>
References: <20210318113026.24963-1-mchang@suse.com>
 <20210322152000.ebheegnkkhpqa4d3@tomti.i.net-space.pl>
 <20210322161626.GN26923@riva.ucam.org>
 <20210322151906.5946fb23@crass-HP-ZBook-15-G2>
 <20210322204527.GO26923@riva.ucam.org>
 <20210323163312.xmhzcsxfqovgm27y@tomti.i.net-space.pl>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210323163312.xmhzcsxfqovgm27y@tomti.i.net-space.pl>
User-Agent: Mutt/1.10.1 (2018-07-13)
X-Originating-IP: [36.226.43.123]
X-ClientProxiedBy: HK0PR01CA0069.apcprd01.prod.exchangelabs.com
 (2603:1096:203:a6::33) To VI1PR04MB4991.eurprd04.prod.outlook.com
 (2603:10a6:803:57::28)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from mercury (36.226.43.123) by
 HK0PR01CA0069.apcprd01.prod.exchangelabs.com (2603:1096:203:a6::33) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3955.18 via Frontend
 Transport; Wed, 24 Mar 2021 04:45:00 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: f0edcab2-4c12-4518-b79f-08d8ee7f965f
X-MS-TrafficTypeDiagnostic: VI1PR04MB7072:
X-Microsoft-Antispam-PRVS: <VI1PR04MB70729CC21B2E955F2C158476AB639@VI1PR04MB7072.eurprd04.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:10000;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: XPJynFkZoK0wb29V4jNMxqVSwB5npD7T2N2edewS3zJeYHWIAWIjn1lbkuXXwtqjSsa37MobfAoy+5Y5Sx4+y/0+G5q1QZ0A3JGYtmmaAA5CzPbS7a6CDgYVjBUoN6AJ9fd/HqMR5QsM2QH9YbAo9IpwENav9wLcpM7/Z1ibaJPOaqJ3NFccVf8jc+qlxJgIvVC83tVuoFzDOat0F+5bd5MrezNQcvux7zo7WS+VfJXMl5jU+maIGUvfklLm4u/Tx3j6ENfTPcA/fUVLzbtJrd70jEhi33fce4EQIQSU5+S0qAuGQ8af5WDFFqQK526Zpn3PZEzhrUzKbZbVaFOEXUrl34e8PoKsPRV08dlayBrrLnz15twgWKc93VUnLmGltyCa7ICPxcWNzbIYkGgX/j2OCrKifWrsR0hVtJF4lOm3zVbBgfGt7qwHvxBiSquNXu7p5MJL8md+xXHL7KS1sODkf0VArUkaLacwrXACceW8URzW+3zULCIloOcLofCiK0urc4IKyD/a++NWc4o6W/q4NRuT96qgjrxoXLtELI5KGXSUdqWjt8KfsHivYALeudCMomDB/hcC9Lmr/ttUUAG9Rhmj10DcWe6/4D7O+a1t35H/t2UyJnvUqYJJlSZDY21L1nZaV6b3uenxcWsgOg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:VI1PR04MB4991.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(39860400002)(366004)(346002)(376002)(136003)(396003)(26005)(316002)(6666004)(8676002)(8936002)(33716001)(54906003)(4326008)(956004)(6916009)(16526019)(1076003)(52116002)(186003)(6496006)(66476007)(33656002)(55016002)(478600001)(66946007)(66556008)(83380400001)(2906002)(9686003)(5660300002)(38100700001)(9576002)(86362001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?xBN2SWipBC6ddXXhk/JHELafCzJztmVqYzlGRjd/k3Tt75QfGk7ih6xfAx5h?=
 =?us-ascii?Q?C7rg2U+cjofIBshFyShUy5+bnKqKOQQbEf0LPYMA1CH81mpzDDKXnPQHschA?=
 =?us-ascii?Q?8zGIKezg3eSYXBFxKOS1pajRXxz6d6Ba3em449n51RR1KlVbrb++DuWLR9Zy?=
 =?us-ascii?Q?pVknQyKwFu5NuZObbNEKQBXYi+uivCE4wKKnNdqGA8h0dev5IJZ3Is5QFvsp?=
 =?us-ascii?Q?tXbEQlhYViY/25Bd3W4Qih6WqrVUu7lxzHtxDhOzN9322TBffAbF8nXVGOwp?=
 =?us-ascii?Q?aTb+d1+0tFzTlL0/JFIpd696G2mZU/rRaUEE7dm6H84QHx0oLwW0Dvx6g/2e?=
 =?us-ascii?Q?MU9jl72jHKVyuKr1+HLGvi0WpDVF9p/s5n5c5YKZykmdT/1Gv+hvRDedb9Tq?=
 =?us-ascii?Q?ateBjgtNFA4ao/oeo+BTRsF5MypQfKMHcn93fIvTDWImQ4dVsp4D5KvcS6VP?=
 =?us-ascii?Q?Qc0so8B3hHR3u4fkbnJYt02TiAz/yqiKb1WIVW5WMy0h4n8CSZKm4T9X84PL?=
 =?us-ascii?Q?6XjYSaWnSxzV3mrqOrRPC1xPFJNfuTRVylhZzz1eRHr8/Nyyn2WRPc9DGfPO?=
 =?us-ascii?Q?VDQ2eyjeymhAUrBj4R6kD4pjYuZxTehlipiDrMaRO3oMdD77xeSWIt3w9sV1?=
 =?us-ascii?Q?lJ/6Gd7pY4V8gpHSzlBzb4p00gQ2n71ZZ59H3fCkkgtalAqVpj7jIeO+hTOt?=
 =?us-ascii?Q?83/tdvOTx/wSAY2rxUj58sYLnDtFvgnAC1UwQE+zvZXmUTzeNAkJOXF+4R+b?=
 =?us-ascii?Q?wlicZZVOwuFGGpof2keCggpYZhw/uEBMHFw7cokvm331KRXno/2XkKIZ7izL?=
 =?us-ascii?Q?Tffcf9zC82a69Iv2jvumwZET+KKyItEvS3WOf7DToH0VOSl3yg2JdhsZ5LNQ?=
 =?us-ascii?Q?RuHoOjvqLhoc7joJebgTkAZHRvHsplbK+QXdsKy8py9pRLkeCLCBrO5maUTo?=
 =?us-ascii?Q?vxsUrCa0VOpW6xqDkLp4W4PIn8n0cxPWO9Op012UHNm061aUHjs8NJZYVe2V?=
 =?us-ascii?Q?Lx5EpefVCLD3Dm2CAubUT8DPA1ACXCMQAtQO1LS5WCiBdTR0QX+O6IO1mxw3?=
 =?us-ascii?Q?lZo3xOw/I1F2i4XTx+f2yfEyQeAF/8H3FgMBtjmmI6M0UzXPrsKm+UACTTOY?=
 =?us-ascii?Q?HvXTJJ+ovou6ZzX6FcvTMdi+7DTk3zwOTRRpfqvBZ8dMf2kqWGJn5oaVodLn?=
 =?us-ascii?Q?+mDhCV/dye6ggMPvUTl7FzU4I1VDKc8v5Z9LWQDY/Xnn5JV/nWvMnan6Ja/1?=
 =?us-ascii?Q?uiodp2XS0VemT5p9HU9L7BD6QcUHYVcsJyWuADGuikyD1HIBPAYuLbvhl7jy?=
 =?us-ascii?Q?VLfJ9j5d7rDbhOx8KYycBgNK?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f0edcab2-4c12-4518-b79f-08d8ee7f965f
X-MS-Exchange-CrossTenant-AuthSource: VI1PR04MB4991.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Mar 2021 04:45:02.5776 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 01B43/7Q+TlLuz5SplggVMB2TfoJs7l4BOnN0eu7MS/uF2Zju1a1HAhC64mlUML/
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR04MB7072
Received-SPF: pass client-ip=62.140.7.102; envelope-from=mchang@suse.com;
 helo=de-smtp-delivery-102.mimecast.com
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
X-List-Received-Date: Wed, 24 Mar 2021 04:45:12 -0000

On Tue, Mar 23, 2021 at 05:33:12PM +0100, Daniel Kiper wrote:
> On Mon, Mar 22, 2021 at 08:45:27PM +0000, Colin Watson wrote:

[snip]

> > rounds of security megapatches we've also seen that the amount of
> > divergence between upstream and various distributions in
> > security-critical code is in fact a serious problem that needs to be
> > addressed, and so I'm not happy about adding more to it for things that
> > touch e.g. the verifiers framework - obviously a security-critical
> > component.
> >
> > However, we probably won't have any choice.  Bugs of the form "I
> > couldn't upgrade without reinstalling my entire system" are quite likely
> > to be considered critical by any distribution worth its salt, regardless
> 
> How long are you going to support such systems? 1, 5 or 10 years? This
> approach makes GRUB upstream as a hostage of small MBR gaps users.
> Anyway, I think we have to make users aware that small MBR gaps are not
> supported any longer. Otherwise we will be playing whack-a-mole game
> which we will loose sooner or later.

IMHO It is doing the right thing to declare MBR gap is not supported, it
is also doing the right thing to not breaking updates. We are yet to
seek out or arrive at right time to have short MBR gap completely out of
the game. Maybe a few years later nobody would care as the legacy pc
bios is diminishing, or at some point of time everyone here would agree
that we really have to blow up the limit in order to move on and convey
a clear message that people who is running short mbr gap won't receive
grub updates any longer unless they change it - given we have give
acceptable grace period for them to do the migration ...

Thanks,
Michael


