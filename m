Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pclgd-00014p-Hj
	for mharc-grub-devel@gnu.org; Thu, 16 Mar 2023 07:22:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <MChang@suse.com>) id 1pclgb-00014T-Ef
 for grub-devel@gnu.org; Thu, 16 Mar 2023 07:22:21 -0400
Received: from mail-vi1eur04on062c.outbound.protection.outlook.com
 ([2a01:111:f400:fe0e::62c]
 helo=EUR04-VI1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <MChang@suse.com>) id 1pclgY-0007ch-V1
 for grub-devel@gnu.org; Thu, 16 Mar 2023 07:22:20 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=T06OWIfbtMx8zhHRmKYa3luMOkSlrU3euH5OgRMVmHdP3YAnX71AerhIOrWqA1wHuNSAkzsvYNuwv5Po0EWFpH5MxFezltM2hwHunjhXx7w1g7mK+grCvyhp5fWOWeJ6nkTE5umcd5LofL9ocsN+p34hWXcpUmCi2aFNyuHw/SEzUYE6Jih4woA3aMkJywnIoGuFAAirGcgyWBcelQFI1P0CvohlkM/kcR7gjz9tM/Meh8/Uyi6/P8FJUc20jNn6Y5cUE7hAJIfzDRBTgr4seAZynIuowN4tM0slxU/BL6cLLogaeNBQh5r7IE3AdBJbIPaOqdtViFecV02UeNxr4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Oiip8bvKRkYWrPMLh7gXRC1gCAvzUvVTFQkEVvc+6CM=;
 b=F684bjQdDehfhmN+zGElkaEeDn6VfipJibRvei+rVt/0Hsur9lznIyRBFuPpIqwT14jFlfGW7PFKZYdU8oe2waxISPPUU7ZuGSWf5ICuc34fNEkKoR8XvDmS9+SjjslKXMxEPEphovFQVjfbR912jjp9N15UNaIE5anHok2VmA10w7D1/nU/Ny68vLA1U8CSc9lA/kjPq+hE8SDxmt1e01c18mChHtgX5DRXMgu8EGX1HyVEFoz7+YYwK4u1kDUCmmcVFtxbUkfY1cWXYVUrxxb9kMKsQ+fboUYDzNctJ1q1DGLLiqSuweABlzWNZmRGech4of3Tl7q+ZhB8wyHGnw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Oiip8bvKRkYWrPMLh7gXRC1gCAvzUvVTFQkEVvc+6CM=;
 b=TuP5IMnsyzBVagjV8jnW4mH9gZ9M3iAs0OfqAUSgAzGoo/+JYT0btNDEOw5bH0+y7hStMQuVCyteJAQao0ejc5x+7GLIJBHECj0ijs3M9udF5P9v7xa/A0ORAZZTfJcXSXME1tQynwNVQ1mliw6WPuKatlAskVjXHk3oAB+Ho7Y83A1q5UYAlUfVCQvPn8giI3jCJ7HetUObgr5SPYOhkJxaIzloKaVrbZCDHRoWQFAnlxiV/Tpa+4xm51Qn88200vHOkpI2xuG3/Y+smK9QljTw4edybO6UP+3hZtG9j6Uy42lCSlUSZqzxCn8pEv0WCNrmyAiY/wvbzxAlCLAlpQ==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DU2PR04MB9081.eurprd04.prod.outlook.com (2603:10a6:10:2f0::13)
 by AS1PR04MB9502.eurprd04.prod.outlook.com (2603:10a6:20b:4d0::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6178.26; Thu, 16 Mar
 2023 11:17:11 +0000
Received: from DU2PR04MB9081.eurprd04.prod.outlook.com
 ([fe80::f24e:f7d1:14f:b945]) by DU2PR04MB9081.eurprd04.prod.outlook.com
 ([fe80::f24e:f7d1:14f:b945%4]) with mapi id 15.20.6178.031; Thu, 16 Mar 2023
 11:17:11 +0000
Date: Thu, 16 Mar 2023 19:17:02 +0800
From: Michael Chang <mchang@suse.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Stefan Berger <stefanb@linux.ibm.com>
Subject: Re: [PATCH v3] tpm: Disable tpm verifier if tpm is not present
Message-ID: <20230316111702.zuxuxzq7hekzuull@lore>
References: <20230220063618.tdyhtvfkgrgiln54@lore>
 <20230313132941.oyimgkssuzu2pjci@tomti.i.net-space.pl>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230313132941.oyimgkssuzu2pjci@tomti.i.net-space.pl>
X-ClientProxiedBy: TYCP286CA0103.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:2b4::16) To DU2PR04MB9081.eurprd04.prod.outlook.com
 (2603:10a6:10:2f0::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DU2PR04MB9081:EE_|AS1PR04MB9502:EE_
X-MS-Office365-Filtering-Correlation-Id: 694e48eb-85b2-4268-d791-08db260ffcd4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: GOsdh7TC4H180LBEGNAIUiYhnWFhORcTvVRWKulUmFfF0l/qLfuSGfmzXF46H5k2JminmGJg79dTuK8iCVn8KiQJjGvoQTPfsFE+KmnBFMtyQrr4uQQoE2kgCF3723b0jk48EbnUZRiKxImdaW9ZipiVp2qpSvIxkT6uNQh89Hxn6/XAPCo7mipOLT/ukFJ1/ADwW6RboSID0UwmK+4lKRj83+s6NArh6dvr7Swoi/1q+sadse+SIqoRQT0w4jEpI0XZpI7aNstUnv5zHX+yt3n6z3DU6V1ohIUeLk/Ab5DshYn5cT8S2g4wtMX7OHcW6+Opq7Q0kJ7uT83m/nCcIZAfYAxcQ3behVpteH3cdT87vv8IALKriNsFfrMNFvLV2uy/sXW0h+dLY2KxR10RNoOuHU3jhTRCNAXdT4uyyWX2k869mB5SFxSJpsO8JE5FqEaDDF05FSkonnf6ObAa+Lic0GFbL8ujZsekcQkU87uaeUbea37NkqmQmSFv3stBroC+ltkl2VjEsrpekFrXnSdk8//fUH3NH0pW5LHwp395VT5a0NwZ5/E0VWpnGjVqJ2whMsnNbCj/pOeH1++T28qqeLhuFGyLsXlMBtjS9muzHaPOOdfLsy6akGw4pdo3a6ZgsXQmb2H9iLMEmfS4cA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DU2PR04MB9081.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230025)(7916004)(376002)(396003)(136003)(39860400002)(346002)(366004)(451199018)(38100700002)(5660300002)(8936002)(41300700001)(2906002)(4326008)(1076003)(33716001)(9686003)(186003)(6506007)(86362001)(6512007)(83380400001)(316002)(6666004)(66946007)(8676002)(6486002)(6916009)(478600001)(66476007)(66556008);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?62tSK0X5T/gLmyxj4gDmoKhnkoWfwlSPHtGJMW5eniPSqxE2iFmsVQJyYKIB?=
 =?us-ascii?Q?+aB141ij1WXQd1hv7K351Hdmumt/cYilagnD80N7LkloCHHlXYX6Cbo/yj0V?=
 =?us-ascii?Q?0UISReE2vNyi6+CNkqY6hZv1IVyxDz8oOCLbSLIp5OqYh9SlXD93qtzK1gF5?=
 =?us-ascii?Q?fbaaZ8S+5yIDzCYg+GpGtdI58gAScWGU84g2Lhgfju6XmFDhtqDGdscrvMX1?=
 =?us-ascii?Q?SAXTKgQB+22BKZep51kTIAUngOcPhOwxBEnibiNc92Y6EdKRcdsoO10TvB3c?=
 =?us-ascii?Q?VXCodFfD20G2ep5bsbSNTe2PYiejLmXOW8jwuXEJyXRQCHvaK5C64dhJET7L?=
 =?us-ascii?Q?pJxI7WO/NTtuUs9bvp5smI6IY/M0DRoWMh7cfcrUvVMv1mUGjWUlkQczsAgv?=
 =?us-ascii?Q?kpLdKeI1BMio6f6ROmL2AVsowaVT5KBOHcblbI9nw3iD2/EPwFL6kiJIVtfY?=
 =?us-ascii?Q?rk1F6WC8FckN5Tkd8CeX5IW4y5UdPMJTftVaRErgk6mmCMU9IzIb4A3QjdFb?=
 =?us-ascii?Q?iMuFLakdTsiaZRybHOCsq4iaYUe1LZxDRV5+RTyMyjSolQDF/ukTCR7xlCkJ?=
 =?us-ascii?Q?rv8rmf8Q8UtAiFD37wBWubgVseaygFJmhYsKX5rS3jrE6aqyLJUum5iycZJh?=
 =?us-ascii?Q?Gv3HqIElJCCqR7Bq0OlN3lVpk2hIbR7RZnGIKLyc4wwo72xeS2EXcf2gHXus?=
 =?us-ascii?Q?XpSQLVREps7fImH2B4bIfwPFaTO2F7YZD14lRH25R+r/j9G1G4U9w5tfc8rO?=
 =?us-ascii?Q?KwRrMv7QN78fz+olWqXYK0WOa1H9jdSAKnx2S/LC7u+NNsXb/jZfMxS/OMOP?=
 =?us-ascii?Q?4jHyJ2cxeIvoWzs77PoX+zj0p1MltkVfSGhrtW9Ns0DblPFlgyewupEgXvgt?=
 =?us-ascii?Q?rl1VjjaI2tjq/0DDf7r+c9ZGE4MJteBDDgEYpjckBMasqy6g3la4ih78BmSB?=
 =?us-ascii?Q?VZJ+Bt8HjMe2q3d3QYZkJMzSxtVkQqC/uDvjbC3q2693xxCycO1JdtkefmTL?=
 =?us-ascii?Q?aXwZtAfVDOKWnvKglyfGN1LsfcE/H0tnQZnx2GugitNhdExXlVsbC390mS14?=
 =?us-ascii?Q?RxQKcs5gUf8LaKdq271nFBxo1v6pDmaoUf1qV2OP2cBEg27o/MejVGPlYCM6?=
 =?us-ascii?Q?/arFbKPDclkfjret9U/sQLZDWSZov0xHdZCo+kV0VNl/Ga9c5c2S1Oeta1uX?=
 =?us-ascii?Q?NWSMuH01KnpqRyiDsLhvJye/TgZFniaPLSfX+4PWaG/1R24sOqRr96eoR1iI?=
 =?us-ascii?Q?oujanw3+sfvSMN+kvlq7RPpQQ8EzUw7MugVIZwg/Vp/GyD6bGIfuw/spDRTU?=
 =?us-ascii?Q?OLZ2X0nmX3nenB8XPfu1x0yWBMzs385x1xSt6LkgfiQSVW5cD6b82EzBKDl7?=
 =?us-ascii?Q?/cjlD7JEOYF7XK2e819vB/+4I6VCvfhUwXhxiBGSSm08R4DUGBRJqDZlWX8M?=
 =?us-ascii?Q?OeSrZl+eBoLjeWWmudNCcj52ULJm0eGnMy9wpEnF2yqAYb63F26UimLeMdX9?=
 =?us-ascii?Q?28e//vH6cAVlWiJqvGL7qd1fBefRLv3y1sGmdRypQNTVOWg6NM+qGuLA8V6A?=
 =?us-ascii?Q?WS81rPDsGsdq8udtfmBSoG4di7m4hhPDEAZXl2MCZcwc6xu4swV8rAW8C8Yt?=
 =?us-ascii?Q?gN8mce/ZOTMWvXcVXInJLIX1g3oI/al259kp29EPFKe3?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 694e48eb-85b2-4268-d791-08db260ffcd4
X-MS-Exchange-CrossTenant-AuthSource: DU2PR04MB9081.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Mar 2023 11:17:11.2635 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nBrD7eIBkqBfkFjESrx6KKP10S6BMJ6uvVkYffuMlwkDwnFtdv5SdjYD0uJX8k/Q
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS1PR04MB9502
Received-SPF: pass client-ip=2a01:111:f400:fe0e::62c;
 envelope-from=MChang@suse.com;
 helo=EUR04-VI1-obe.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 16 Mar 2023 11:22:21 -0000

On Mon, Mar 13, 2023 at 02:29:41PM +0100, Daniel Kiper wrote:
> On Mon, Feb 20, 2023 at 02:36:18PM +0800, Michael Chang via Grub-devel wrote:
> > This helps to prevent out of memory error when reading large files via
> > disabling tpm device as verifier has to read all content into memory in
> > one chunk to measure the hash and extend to tpm.
> >
> > For ibmvtpm driver support this change here would be needed. It helps to
> > prevent much memory consuming tpm subsystem from being activated when no
> > vtpm device present.
> 
> I have taken a look at this patch once again with fresh mind. Now I think
> the main advantage of having it is that we do not load files twice when
> there is lack of TPM and there are no other verifiers present. Though it

It is *at least* twice the cost of memory for any opened file until it
is closed.

> is difficult to get it from the current commit message. So, I think it
> has to be changed in the following way:
>   - the problem description,
>   - how the problem is solved by this patch and what are the other
>     advantages of having it in the GRUB,
>   - how the problem is mitigated by the recent mm changes on the
>     platforms with TPM enabled.

Thanks for your time on review the patch. I will try to come up with
better description according to your comment in next revision. 

Regards,
Michael

> 
> Daniel

