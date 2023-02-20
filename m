Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pTy2C-0007Jy-E1
	for mharc-grub-devel@gnu.org; Sun, 19 Feb 2023 23:44:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <MChang@suse.com>) id 1pTy2B-0007Jn-9g
 for grub-devel@gnu.org; Sun, 19 Feb 2023 23:44:15 -0500
Received: from mail-am7eur03on20617.outbound.protection.outlook.com
 ([2a01:111:f400:7eaf::617]
 helo=EUR03-AM7-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <MChang@suse.com>) id 1pTy29-0008Kx-9C
 for grub-devel@gnu.org; Sun, 19 Feb 2023 23:44:15 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=V4HBognci7NoXZ5TM6/Jlir8E1ATOzAyBJwZcVp1KEchDcX6K+Yj8vDRG+BnvAcKefPewqq+NJ0zH/2+ofvXncFnXbvp3ZdiLCSuYRb2IGIxkUhXrVgs8j7PQAMQCGPvEj6rR7/Mp2U3zsey/SIqdqMjFMqvjxnaKa2NylTREQ3U9I0CRP6AT2U6e/YN5Ei7gzzkAlrhQet7Vg4uPKwG4TS28nDhfJCVgAXbrW0BV8/aGNsoXoIBjLaJuOr9XS1gh55nhfOK6k8dwKX5apuXyRL9+aOPiFMuEYC4cQSqs5d2te0vzhARrunC3nCOKGst1ZfR6uqU/9BYL0O33O7ymA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SoY/y+DP8JPUnNyKLk7Wkw63OW0li8YpzvWd83R62/I=;
 b=JWm25iIV9leJj7svHo9GKB9NpRYt7HZxoxyFO7ILf54hI9BzNYdA1vPKOjvvJTi0/sq/07oLxy96Qj2vadTsK+mr58ZZcbdeLoGgNwZiKrpCFMKZRHGoezwVk+VzW2YFm9FnD7K2DLIePPbovaIrIY2qTHmCculISbQwUDxTdF/GYqszlc7Pr8IHNeGUb68yJIAoWNJ8sgu5rPY6D2Iw24pWmPRfn2k0ZvqVzAy70wMZ+GRgOw2LOdTqEwLrVOt9hLM1WvjH5dSxga/pPVJ/oMUSnjQebp0InCXezmToe41xonwef4US6Egfk49MhfUPT1FVCr/EO12+yksI0Ftyaw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SoY/y+DP8JPUnNyKLk7Wkw63OW0li8YpzvWd83R62/I=;
 b=UPzrrK9eRCzDsqaq2ReDde+O2iGORO+MV9SLw/3KXX2f50XPydrRlNd/LVx25MZzulqTX/qarDRxESYnQpJZFWKz5L+16z5yWED+0hELA9fVDt1B+QHTO2aXHCxi74yoO+VmKD43PDEV8SQ9Itj1qTglI4sQHdtYI3KM/bq6EtM3XchmY5K9KKsQ3uk1N1hIgPbTlVRfBQ3KH65CcuDd84a1/NVGHKwhRAWzBQP9lujVMaiGrGxTszFU6VnbyZQMaq90I/v7h5TJW3upFt1j2Ry+JBxm4EsjG5jji6pAtSUIFmX10tzQKBvxES8/vgj7Hwkh2o/d281buXTQujhNcQ==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DU2PR04MB9081.eurprd04.prod.outlook.com (2603:10a6:10:2f0::13)
 by PAXPR04MB8093.eurprd04.prod.outlook.com (2603:10a6:102:1c9::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6111.19; Mon, 20 Feb
 2023 04:39:06 +0000
Received: from DU2PR04MB9081.eurprd04.prod.outlook.com
 ([fe80::298c:3cad:5c55:4b5e]) by DU2PR04MB9081.eurprd04.prod.outlook.com
 ([fe80::298c:3cad:5c55:4b5e%4]) with mapi id 15.20.6111.019; Mon, 20 Feb 2023
 04:39:06 +0000
Date: Mon, 20 Feb 2023 12:39:00 +0800
From: Michael Chang <mchang@suse.com>
To: Stefan Berger <stefanb@linux.ibm.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v2] tpm: Disable tpm verifier if tpm is not present
Message-ID: <20230220043900.umw7mtyzzmpecmog@lore>
References: <20221007053710.18345-1-mchang@suse.com>
 <cfea4799-f577-96b7-8731-b11d47490257@linux.ibm.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cfea4799-f577-96b7-8731-b11d47490257@linux.ibm.com>
X-ClientProxiedBy: FR2P281CA0084.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:9b::11) To DU2PR04MB9081.eurprd04.prod.outlook.com
 (2603:10a6:10:2f0::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DU2PR04MB9081:EE_|PAXPR04MB8093:EE_
X-MS-Office365-Filtering-Correlation-Id: 9e873d82-6179-45bb-6f6b-08db12fc6542
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 2vgHgjF5+3GHOjzIgVSWlSCrMS2joTMi/CeMT94lwcnX0llGs5uiQfg4SvWNxxZZKvVcN78+NBY6+sjuXC07jIOC5y1Rmt/yPmw7Fvlt4dbnRR6XQ+4x0oXawPW0mg6uxIOtspywatYUIT0qodq3i21PsiMmBDGvCr1cZvOqufQcXO5vKK+hIl0NkTIHeSFMlpb2s0zXlsD+VRSe1ipN9g1KszLLG8BvYYa8uNXGaHKwyFb6YkaIBXV7IhzWN3PkxVhoPO7GD8g7Ye0BEJVa/baKXK48B8kT0yN3uPgsmBIf0+SnvsSOsSkBDv0e+A0fNc4pMgGKJDstEYb0++7kZkJwgf2gzJT+LE/KwuwE0zYSvfBl8xKWTPtWir+pyKtcpWu4OZwwSINMByW+1oEuqibOqBTGcwyhhA2HUuLeVN7QyoJqPoXCLzpnQPhVDVNgDzs3o4iToScFkbxMy82YZ/yeVgRloF20fI25xV8H8UBkOfIY5l5CnptuU5vCOCyRxu1dmN+FjhgUEtkc8rjPUaiuB09xoNQtbYCLqVCYVEA3Dx/8mcrUfdcYFHrhzWfsDmrXhqY/D9Cq+MMjoTUiFxHVfqLOZk+9nBOVojKXEDD1SgJ1hmHnGRpMug604eZkstxWI15GrEt6qJxopTUN+Q==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DU2PR04MB9081.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230025)(7916004)(346002)(396003)(136003)(39860400002)(376002)(366004)(451199018)(6916009)(83380400001)(33716001)(5660300002)(8936002)(2906002)(38100700002)(86362001)(6486002)(53546011)(478600001)(6506007)(6666004)(4326008)(66476007)(66946007)(66556008)(1076003)(6512007)(8676002)(9686003)(186003)(41300700001)(316002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?uefh5jGttZdcWNwhYCkJ6JbkgzjGtKexcvwzYdDZT0VKMOgXwHWrXEXWm8wN?=
 =?us-ascii?Q?1/loWMQoF6k1dKUL/Aub8fVpefWxegUKGXUnkj3EyY3dQtD+A9vTxwnHmiha?=
 =?us-ascii?Q?ElZYNR6E/JWnbR/pZAelMcqu29v24BizC+DQkXVzOy/C8v5XBXsdPRkrcpWk?=
 =?us-ascii?Q?Zg3kadfk09Eu79yA6UL9IqTdRjGc5CaeBVC5Qs4mIygwbV6Sb7MeY4UROOJB?=
 =?us-ascii?Q?C43FPSUMUk2Eh7jJ3KJGa3WU7BBm2AjwT+/7BxjvTXalSInZm3kiaqpqE8Pj?=
 =?us-ascii?Q?FIUGe7qkafiFxxORuVag3nuSHiyEaaLN9uvGBaq8l5QaanOp4Mpaia8kw9sm?=
 =?us-ascii?Q?riOyBn89crgoNvTosSH4JlTQp1LN+/s0+D6HO1qhmaB908BYakzB36U4Fh2x?=
 =?us-ascii?Q?yGLzIKAkWkw7hhrqojyO8i915RV7AXAM2jXn/eBm2DXFnUrip1uCygRo/RZx?=
 =?us-ascii?Q?Y577gWDZyrzt4/xCTSLmsR5s1M7caaQkv6hJMq2Mf07oFWxye3GS7Q+bESr3?=
 =?us-ascii?Q?q7MrA0WMJtrTciyIn4bmdm/HhPNwdqkaWnKor07YAbgLugA05cLi4emS8htj?=
 =?us-ascii?Q?oFgO8WEp6P6ZhYekRWFZledoKY38PxieCJynxDQzfjGZJVWdelWuh37iyELX?=
 =?us-ascii?Q?FBevMv0j+Zrk4n3sNKFV7lRcDxPOyaN9RnzISf1alGxvEs85OBmxR0amBA6a?=
 =?us-ascii?Q?Tbnjs41uYz87lKZNmfey28jwWkERkihaeRTBLBiIDSNxpl8bE11jTn7eSoC3?=
 =?us-ascii?Q?HLviqmCKXHCvYzT08N1mGkdObo/mCRTdJSmUaalukvT+5NGAe0r+KhCy0PBb?=
 =?us-ascii?Q?OfbGdIPysq5dQzFy69EJXHPKaFP3TExONDfS2hKnA4SK1p/RPKPZpLa1leak?=
 =?us-ascii?Q?grzBUNEt8gOegLwY0gX1xxOmR1yr5NRWaCFOyfbUHpIeTmGDEcp4T2Mjl0y7?=
 =?us-ascii?Q?fE08fjQEiZpg5U+Bmjsx7Ym4KB7ACQhlOlTMKjCMFoQ+5kCbvjBHIhDaJayO?=
 =?us-ascii?Q?asfLcYrYEMZAIQWSIaBC8kmG2CSWcSmINUL7Jl5Dyegv9XW1gc0y41LLMw/c?=
 =?us-ascii?Q?CkHgXQo6NMrc13ZnNVi229ENWPC6XZPDI+LALIE+IH48wm5xoZfKs4YzXKjW?=
 =?us-ascii?Q?YKPfJqyoTXfuQE2r/RVLpS2qXRtmPk+DhZkA0v1C7KrcNTx8Z3hnf0045KzA?=
 =?us-ascii?Q?PGcIolbMxVa0/rXOi7dq1TsgmWa3YIfXbPwJRYqgV5LzlzOBgAVI30phbJpa?=
 =?us-ascii?Q?i4eZxcV89YO5m/ZaTiRn8oc76zmk8MsqWljJsUPUFYpAXWgs8pbz94NfRwgc?=
 =?us-ascii?Q?t6M6DFgVe5aNqH7oaensWQKVzkWDDa46bsXmD/G2goGN0bvAAf0ujlQp2hgE?=
 =?us-ascii?Q?yATTRkvTsDes6j14ZZDQd+4P15RsE/oSVVHRwAGEvQAr1JZFFC8GJyM8dsYJ?=
 =?us-ascii?Q?pNZKXgVppuHsHwGP0yutQ32xaXvwJ8pyfJvz8WlaGte6Kvyb9QMxuMZt01YH?=
 =?us-ascii?Q?2xSjlaHzv4nKoEePrRKwexvIQoWIqZ6l1/08U7hOf+eM+6s2ycUt1/52/O3j?=
 =?us-ascii?Q?MHGFifLKmgxn0SkqvbADQ/bVJ7fPHuClvFeSVCRFeM9hcTowPrPBfh8znUH6?=
 =?us-ascii?Q?FMCD+ja9Ur+/wgQa7pJC9ehVkOFRMKEqZ7IHdsvk3G7j?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9e873d82-6179-45bb-6f6b-08db12fc6542
X-MS-Exchange-CrossTenant-AuthSource: DU2PR04MB9081.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Feb 2023 04:39:06.0147 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JGiMknGOIj0QzzgItUOwTX7ENTi3fBR9+PJTnc3h5sjEiVlE7sdlzxgA2pgT9KQz
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8093
Received-SPF: pass client-ip=2a01:111:f400:7eaf::617;
 envelope-from=MChang@suse.com;
 helo=EUR03-AM7-obe.outbound.protection.outlook.com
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
X-List-Received-Date: Mon, 20 Feb 2023 04:44:15 -0000

On Thu, Feb 16, 2023 at 01:02:00PM -0500, Stefan Berger wrote:
> 
> 
> On 10/7/22 01:37, Michael Chang via Grub-devel wrote:
> > This helps to prevent out of memory error when reading large files via disabling
> > tpm device as verifier has to read all content into memory in one chunk to
> > measure the hash and extend to tpm.
> 
> For ibmvtpm driver support this change here would be need. Can you merge it into your patch once the ibmvtpm driver is in the repo?
> 
> diff --git a/grub-core/commands/ieee1275/ibmvtpm.c b/grub-core/commands/ieee1275/ibmvtpm.c
> index 239942d27..e01759c17 100644
> --- a/grub-core/commands/ieee1275/ibmvtpm.c
> +++ b/grub-core/commands/ieee1275/ibmvtpm.c
> @@ -135,16 +135,6 @@ grub_err_t
>  grub_tpm_measure (unsigned char *buf, grub_size_t size, grub_uint8_t pcr,
>                   const char *description)
>  {
> -  /*
> -   * Call tpm_init() 'late' rather than from GRUB_MOD_INIT() so that device nodes
> -   * can be found.
> -   */
> -  grub_err_t err = tpm_init ();
> -
> -  /* Absence of a TPM isn't a failure. */
> -  if (err != GRUB_ERR_NONE)
> -    return GRUB_ERR_NONE;
> -
>    grub_dprintf ("tpm", "log_event, pcr = %d, size = 0x%" PRIxGRUB_SIZE ", %s\n",
>                 pcr, size, description);
> 
> @@ -153,3 +143,13 @@ grub_tpm_measure (unsigned char *buf, grub_size_t size, grub_uint8_t pcr,
> 
>    return GRUB_ERR_NONE;
>  }
> +
> +int
> +grub_tpm_present (void)
> +{
> +  /*
> +   * Call tpm_init() 'late' rather than from GRUB_MOD_INIT() so that device nodes
> +   * can be found.
> +   */
> +  return tpm_init() == GRUB_ERR_NONE;
> +}
> 
> 
> Signed-off-by: Stefan Berger <stefanb@linux.ibm.com>
> 
> > diff --git a/grub-core/commands/tpm.c b/grub-core/commands/tpm.c
> > index 2052c36ea..cb8ed6b94 100644
> > --- a/grub-core/commands/tpm.c
> > +++ b/grub-core/commands/tpm.c
> > @@ -86,10 +86,14 @@ struct grub_file_verifier grub_tpm_verifier = {
> >   GRUB_MOD_INIT (tpm)
> >   {
> > +  if (!grub_tpm_present())
> > +    return;
> 
> Even though this now calls grub_tpm_present() from GRUB_MOD_INIT() and I have this comment in the code
> above, it does seem to call it late enough in the initialization sequence so that whatever discovered
> 'device nodes' before your GRUB_MOD_INIT() is called, enables the ibmvtpm driver to see the device nodes.

Thanks to the clarification. I think it is worth to keep this comment in
the patched hunk so the reader won't get confused by the comment
followed in grub_tpm_present.

> 
> Per my tests powerpc grub now measures and logs for PCR 8 and 9 correctly and also extends PCRs 8 & 9.
> I hope that nothing will change this initialization order because there seems to be little control over it.

I will merge you change and submit a new version.

Thanks.
Michael

> 
>    Stefan
> 
> >     grub_verifier_register (&grub_tpm_verifier);
> >   }
> >   GRUB_MOD_FINI (tpm)
> >   {
> > +  if (!grub_tpm_present())
> > +    return;
> >     grub_verifier_unregister (&grub_tpm_verifier);
> >   }
> > diff --git a/include/grub/tpm.h b/include/grub/tpm.h
> > index 5c285cbc5..c19fcbd0a 100644
> > --- a/include/grub/tpm.h
> > +++ b/include/grub/tpm.h
> > @@ -36,4 +36,5 @@
> >   grub_err_t grub_tpm_measure (unsigned char *buf, grub_size_t size,
> >   			     grub_uint8_t pcr, const char *description);
> > +int grub_tpm_present (void);
> >   #endif

