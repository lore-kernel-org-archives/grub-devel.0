Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ny5QG-0004LM-4N
	for mharc-grub-devel@gnu.org; Mon, 06 Jun 2022 01:37:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34630)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1ny5QE-0004Hp-1W
 for grub-devel@gnu.org; Mon, 06 Jun 2022 01:37:02 -0400
Received: from de-smtp-delivery-102.mimecast.com ([194.104.111.102]:27436)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1ny5QB-0003JO-Nn
 for grub-devel@gnu.org; Mon, 06 Jun 2022 01:37:01 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com;
 s=mimecast20200619; t=1654493816;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=hh+N/S3EAC/SXtSkhnU0SZKowZw9HfarsWRgE6HjZg0=;
 b=I0jDDjCUCHnXC/MsXagIS4ivcfvNDgzv2g8d9tEGpJz/bJHw18cWIqa/O+4WkjrY9n0f96
 vlXlimLVncaiEVCi7kOJ3ghzW5fFOQqGRIKUP9vaZZTVMLYWKwxcBBVtqb9Tvgf7EKFPS2
 RhISyvc41wRcTn6vvU4vPAAG46DB8Tg=
Received: from EUR04-DB3-obe.outbound.protection.outlook.com
 (mail-db3eur04lp2054.outbound.protection.outlook.com [104.47.12.54]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 de-mta-28-7ECBCi-KNeK9HYAmx2ASdA-1; Mon, 06 Jun 2022 07:36:55 +0200
X-MC-Unique: 7ECBCi-KNeK9HYAmx2ASdA-1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=CSb9LXJnA/VF2jMStOCTB77eNGz04Sot90jLk4VAIVzhPix87Fzc0H8k9/zKkFtLX2a8u8GjEItuTZEo+Fbm7rwxN/yaXTYRvNxI5DF5mZvNGhFJBCgMD4ljlTiSshLtEjfk7K9pfmJvyt6EZOLe7BWnF1L1PM7ld1aifUZM/esbzbYE6ZaoMEGLWUgKQuFLLgh7EljZvdlW2WHwe8kKeUn24U0MCkRRizICSm4HKrlOFazfRuF/r1qnPGb5fQf4WPPLGHq5JWBuEO3j5AqRgW47G4jtDg1P6wv48p3pa6BZqqxuq5AdWRdsWDtrZ7+zEOkaNsvjskppHBgvJ6Y4OA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hh+N/S3EAC/SXtSkhnU0SZKowZw9HfarsWRgE6HjZg0=;
 b=haDALUl4OqpQiPjHZjTibl/sBz8QW3wrW0bTEi87OzEO+9tcUlHpwPPoAk6eIXGvnHiPGRDQ6qOn8w/eirEN/QMRNQK0LG2XeUdy6fhXPLNcTBf5Tdqq286nh2J2eRLmbpTfuHUBW+GBXAIyvU0C0LJtfGo7l22kOWlTKM3/A4Ya5tD4oSzgYWE1o/xYu6D473ZCN64hvxM8ZjdUTKu3hca9bzu/EJIgHNyszgAaaFaf7Hk5Dp2peD6U3aqKa6tBUhHC1w64ZfaR7zOFbaVVtnLkWi+GAVBbmSqL0HnG3vZFwdRbE7s9pJp9MCL3XfdahoL7JYNUBkF3WHtrd5VXew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DU2PR04MB9081.eurprd04.prod.outlook.com (2603:10a6:10:2f0::13)
 by VI1PR04MB5695.eurprd04.prod.outlook.com (2603:10a6:803:e9::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5314.19; Mon, 6 Jun
 2022 05:36:52 +0000
Received: from DU2PR04MB9081.eurprd04.prod.outlook.com
 ([fe80::bcf1:779a:12b7:ee7b]) by DU2PR04MB9081.eurprd04.prod.outlook.com
 ([fe80::bcf1:779a:12b7:ee7b%7]) with mapi id 15.20.5314.013; Mon, 6 Jun 2022
 05:36:52 +0000
Date: Mon, 6 Jun 2022 13:36:47 +0800
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Support for unsealing TPM keys in GRUB
Message-ID: <20220606053647.GA20958@mazu>
References: <CAP3OdJQ199vcHaRKokMGjtaM7mz9gvLikGoDWo9F=L1Gv6V6xg@mail.gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAP3OdJQ199vcHaRKokMGjtaM7mz9gvLikGoDWo9F=L1Gv6V6xg@mail.gmail.com>
User-Agent: Mutt/1.10.1 (2018-07-13)
X-ClientProxiedBy: AM6PR10CA0036.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:209:89::49) To DU2PR04MB9081.eurprd04.prod.outlook.com
 (2603:10a6:10:2f0::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 5f9f2cad-de5d-4b7d-413b-08da477e8ef7
X-MS-TrafficTypeDiagnostic: VI1PR04MB5695:EE_
X-Microsoft-Antispam-PRVS: <VI1PR04MB5695E691F131B1C6ED2BD8A5ABA29@VI1PR04MB5695.eurprd04.prod.outlook.com>
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: XRI5Q7s2MHWBnM95YAHYsiC/YRAwW8X8Fe6zkDgK1kReQLAIJ5cbm7xyVuS/4NbGIf0Wj5MRaWNUiL/IsaHbRMZc3CGNm0vgWRToUK1rPpFQSaftekeosQwZV6Dd4/NMVyif+5iL0zWP1d7SFN4lya3Nnuj4+jDxq/ZxbHoPxGLLarWwB+EyTTjH+Y1FMVg3wa2/j+kI1z1fwgWOGlcH50k7M5ZMpYoangiAjsg4bwkGS3jL3R9iWyZN4qEYttn8jG/RLhQlqqVbNszoWkJAXmJ84eb69YugKarDupi/O+7TtSepbDZgXfKh7dYhvFdItR8Zvqx/R+3K6y0FpGrazfkonLylb/JkIJEIp3jlg4ofAr4dJE9VdB4ydhew3QKi2rnovyqa9h/UUT7eot6d2wFzIwYoL3Hrv5oQFF4m++pKRLTbrmkQiELJh7V7g4uWO0O9jr+Ao8C6obal+K3rz5WMsjEoDzvnqpctjNuePrMy79Os3xXiY1ZC+ap+m5ddr6CQK35WL/QEdfxMIA+GS5bHkcm5itIhcHpx55WmwmkObCkcvi0nC8IxClU3f/4j2jQYXyapT8wARyvL5o/ykYK0BT6DniPVSHVTTNZkEG2Op2mhiQ7UzGCcMYg02ehVlFHZX+Up2Z/qEMu6vSiNyTBRIh3Fk6d+29vNh7j2vFrD6fpwqdDFgNkWgGAnOyjABawsoQSjq+sbZI8VfpEHXYWgfotvPvokXhEQznwuSNBsM0iZt83CORlFhslWNmgvmdYlnKew8gLziNWsEsrrbg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DU2PR04MB9081.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(7916004)(366004)(8676002)(66476007)(38100700002)(66946007)(66556008)(6916009)(33716001)(508600001)(6666004)(5660300002)(2906002)(4744005)(186003)(966005)(33656002)(6486002)(316002)(8936002)(1076003)(6506007)(83380400001)(9686003)(6512007)(86362001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?mQD4ZyXPrZPdpboJVgjfbIajx+EWNeiIi8unor5zEUaBZHm8uOyUavIqnvjs?=
 =?us-ascii?Q?mq5A6FXIv1STAeK1lKiEXW/+PGM2VkTMIUbyzLhCn0MDyFdSB6GrvKLTc1Vo?=
 =?us-ascii?Q?OxkxC58vNq+h8zwEBrm65TCgSjQc0HY2eLm/5kLMJztvBCYUEQ0BtfdgQx7M?=
 =?us-ascii?Q?/cA+GFmqab8nWJLHtZhYau+QXes0aFBE5WPropzrMPlr37I/YrSBYymstZmX?=
 =?us-ascii?Q?JvUeVLgEkcNVeH7S74MasXoHQqv0Z9aVtPgD+E7zpd4adHwQiJhu+rZUrUtX?=
 =?us-ascii?Q?pECCdST1S7wLwgNBGvng0yhLGf1ZwHYM5o5fgmWshSp6U4vAeHaai9/CZn5a?=
 =?us-ascii?Q?5ia8Ip4vhgIetJdJg1J/EKn07L/8CpzqpX4sm1wuSzJ/FZcQrDi1d9hIPyyH?=
 =?us-ascii?Q?lYr3OFwfxsAuNmSYAWUfIAkXjfS04/Y5z1jCP0hpULiWc5SL/e8OkaejXls3?=
 =?us-ascii?Q?4HtJpjTRVXJCaZyeJhBZGap5sWrGdOG1n0oE7uL4KzkEhIeIfkn6TxFTefxT?=
 =?us-ascii?Q?RhBsYTcwBwGCeI8D3jqDCT1VYaGaDZ8GLeZ8v80c8IqvqdLVjXYEc9uSehXz?=
 =?us-ascii?Q?NNexBugnrCsJY0UmwoAgTc/ZzbAqq8X+rg3C+fBWteNC9y8fKGi946LXXRbx?=
 =?us-ascii?Q?B6i/BpAE627MRgLg+GQgTOZ4o+S487R+iijNmDK1QeNxyzcvwjuyh4EZxgga?=
 =?us-ascii?Q?0EUpJYNI3BrOK8t9/gfhhwA077msmjiJcHQQYDua9zgyMP52Lx+a0vHlX0Ms?=
 =?us-ascii?Q?A90MUiiYZzPIc2ndjIdfijhYWGJZoESA8sJgP4KNALtycCLfR9qEwQo1Cixp?=
 =?us-ascii?Q?X6MpJMtmwpI/UikC+jTRTfZaWx2lv3EWwBy2sD1NkctVvhfINWolubAnbdR5?=
 =?us-ascii?Q?PO48lNxJ2BcdOEMo81PX/hgIxIZdBXqd4QAIqHCs/IgptgySk3eijuR0AHPw?=
 =?us-ascii?Q?WC/Fl10vHwih/ujqNB38kaX3MZKBlG/txeYFHk3YGC2GQFiUljxuK0tPMAYe?=
 =?us-ascii?Q?ctsl42mxsOGXAHXomeNxef7NWXYooRprATHZIEsKbO63TGz6RyzyPSoehSYT?=
 =?us-ascii?Q?9LXRBAqDN6uSshIZW8/RK5zUWEzeg6EqHeQFw1V5BTma4rDfg5FJrxnAqnzb?=
 =?us-ascii?Q?VRTNhyapHrJn0iJ6HtwL9MKctnoYxyyNCBaufzFKpqEeKMaQakTVX5/AAUqE?=
 =?us-ascii?Q?OJgaIXzhP/K+lFzHpzgKy2yZnfzg95QnmteKcy5nLfBllHZGg69+G/0NDMLz?=
 =?us-ascii?Q?Fan9deu0j6+M2lHGSSiDrAhEvzpUdjEP6bghPQltuzleBG9prMxMxOM9XOfa?=
 =?us-ascii?Q?10v9GBlJGV65p65Ogg86RvyrhDNU2L/dAaKBDmWjQkx/iigSW0PAfOmng86M?=
 =?us-ascii?Q?9Te72T00tDZS9JiRvy3FyBkag1GoZSLt4AhvCHtjkGsd4F1d9hTirCpMAY3o?=
 =?us-ascii?Q?/5i7mLIjx+U+l/B0BTXtjlSykneh3SJu1oWPaHcyd0AN6P3HZT/Wa1IM/hBc?=
 =?us-ascii?Q?LS8R2zIMq4K8rmmVh8JlnIUk1H0dY9oCfABTQUAIsBG+BZj6ZOI3L5irjVFv?=
 =?us-ascii?Q?a051jmmpmta+fcjW8nP766wJmEiJKquB4hGEBDvWvkXeZfDU2ZTFgiuz7YpG?=
 =?us-ascii?Q?ujxyp4uq2CDHY6nvKf3o6kbPF6oOsId+KKg/srv2jI+tDiIQ2BlWPX15yWjJ?=
 =?us-ascii?Q?W5dks5GawewvEMdtJaU65BrpJXSe8LWX5lWAO1djuYVc/KMvoVZQsawpv5GG?=
 =?us-ascii?Q?OD2zBb0XcG2b3rPA64YMWJp212HYVpz/iwRcn4xWxbyI5P+yiYf4F2KKaMh3?=
X-MS-Exchange-AntiSpam-MessageData-1: 9EW4/TDfVPVA2A==
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5f9f2cad-de5d-4b7d-413b-08da477e8ef7
X-MS-Exchange-CrossTenant-AuthSource: DU2PR04MB9081.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Jun 2022 05:36:51.7928 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XIp1bZUUyr5hnjb24yhvvqrWZJ3gRGQnEiEOTk1oWNzSWj6xuOmu8n9oP7YE3Lev
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR04MB5695
Received-SPF: pass client-ip=194.104.111.102; envelope-from=mchang@suse.com;
 helo=de-smtp-delivery-102.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Mon, 06 Jun 2022 05:37:02 -0000

On Fri, Jun 03, 2022 at 03:56:10PM +0530, sinfinity 85 wrote:
> Hi
> We need to unseal TPM keys in GRUB2 (2.0.4) in order to decrypt the kernel
> and load it. But, I see that there's no support for unsealing keys in GRUB2.
> However,  support for unsealing keys is present in TrustedGrub.Has anyone
> tried to incorporate this into the GRUB2 source? Would there be any
> challenges to this?

FYI. There's outstanding work of integrating TPM 2.0 unsealing to the
UEFI platform.

https://lists.gnu.org/archive/html/grub-devel/2022-02/msg00006.html

Thanks,
Michael

> 
> Thanks,
> Ram.

> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


