Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1poJ6k-0005Im-Bj
	for mharc-grub-devel@gnu.org; Mon, 17 Apr 2023 03:17:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1poJ6b-0005Hu-1E
 for grub-devel@gnu.org; Mon, 17 Apr 2023 03:16:54 -0400
Received: from mail-vi1eur05on20627.outbound.protection.outlook.com
 ([2a01:111:f400:7d00::627]
 helo=EUR05-VI1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1poJ6Y-0005IH-9u
 for grub-devel@gnu.org; Mon, 17 Apr 2023 03:16:52 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=MdkdatM9PbV43iqE1v+oA81aYQJTT2vyJ+ajIq/ToFm6UMLrUfMwh/G36IA5DNhljOgMZ2h3YXFeKe5gA22B/q1l2aSVZ6QJjkeneSNqiP/+NZymVutQFptFJCq5pUNESKKWRDhd3V8TAIq+NC/eETi/a0j5yPFhvujiv4NTw6TIkDZ6P5P/SFow5QLOdLHBsOuLxng7b1Pkrbrkr5x0ywb+1+60V7ZihjMq2M30QcZVn39x3D1O6liBSSEIkLewj3Ck0l5LfMOalCrPHw5I+bZMs2eGMQ5xqBdWPbTKDB/W2KQTEVyxZIgliuqIT4+u6rGqanihY8m47lVmYf47ww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YG3CJjXzDhoLWVawBQfQ48KQU02Z0yg7PDiLpoKG9kI=;
 b=NRn9IYt+qXSKf9KI8BzV+QaNndXBUiXBzwfQPwcm8bsfIZCIoJFyMuGxS6893aTi9pRzn+CGftZvrp8sVu5VGqb+jrznZ7zM1Fi8LId0ppqOTTxQsFU4xRkWQ6obyhY1e3rdn888aUmNaR2LAoLkZuArKk87T6OQdjEP4tYHBSQesrj2MDFtyA+jQgR3aXQdE0lFF1hZ3zUf7VrpWINxjeDj0Rzi/IFXeiFF4vWanss/KucSonXYoJGBHtdJArZIe7KfN4dsG4F7lnOuI5x+Mb+p5Zd5y4TDXRw042Ry8gKX5CmxeReQRkoYqjF+W5zxw9VL0EcodxPRf3f7vYyR/A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YG3CJjXzDhoLWVawBQfQ48KQU02Z0yg7PDiLpoKG9kI=;
 b=NWUcbh+r+XK7vYmhHo8/1is8QyJVcE89wuDGjYqqIRwFrgtSSXF/Uf9ihmrUhzWlYqghNpF1V8gDGA6/KFGvhRBN5jmGmJ2bonoyudnUJUdforAkUqsV6BAj65kjQykXpQaAaaNiNBJe6ygYoVuwfDbEruiFpMCbF01NiPi7Hp/830JkWjVpGMNuW4i7HP3AG7v2zZWBoEVvMLU/5c7Nob7kijNLgf0LVaHYj4ml38hR+QdAtcxXgocCHz0pQWg+D9X1z0rTpQW5NLYmZUW2jEz/87AjuuzgoXKIzXD1rjLzLPysEBhH/l22E/xml7KZjeJTLVXJua/8jHSWZBlKWw==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com (2603:10a6:10:c7::18)
 by AM7PR04MB6999.eurprd04.prod.outlook.com (2603:10a6:20b:de::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6298.45; Mon, 17 Apr
 2023 07:11:45 +0000
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::dc0f:b8e1:84c9:2906]) by DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::dc0f:b8e1:84c9:2906%6]) with mapi id 15.20.6298.045; Mon, 17 Apr 2023
 07:11:45 +0000
Date: Mon, 17 Apr 2023 15:11:38 +0800
From: Gary Lin <glin@suse.com>
To: Glenn Washburn <development@efficientek.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 'Daniel Kiper ' <dkiper@net-space.pl>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, rharwood@redhat.com, jaredz@redhat.com,
 jejb@linux.ibm.com, mchang@suse.com
Subject: Re: [PATCH v3 11/12] cryptodisk: Support key protectors
Message-ID: <20230417071138.42kguakorka6w7vp@GaryLaptop>
References: <20230412061553.7597-1-glin@suse.com>
 <20230412061553.7597-12-glin@suse.com>
 <86042a16-9057-1c6a-13f6-841e46a39b70@efficientek.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <86042a16-9057-1c6a-13f6-841e46a39b70@efficientek.com>
X-ClientProxiedBy: FRYP281CA0009.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d10::19)
 To DBBPR04MB6140.eurprd04.prod.outlook.com
 (2603:10a6:10:c7::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DBBPR04MB6140:EE_|AM7PR04MB6999:EE_
X-MS-Office365-Filtering-Correlation-Id: 6940b25e-1263-4517-edd5-08db3f1300a3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: +qMVO2csieAEtqr2aNS9XyLziz9v6fju9UFXI9w12HGuT5vNX1v0s5QYU/0A5HVuXGCBTahmHMb44rU+9b4NET4EeOXsXB5BJL5UxGMe0WzYX9X9XIU9qLE0CQCv6iKN2xgNx3H28ByWUl8OPpP1cKjBbI/snCxxYDJlOFwk0i4yVS7tIDVgVoXSuJkn61ryeT/1m3ntQVm6t3Pl5KkhKhQfk4uYysm5DxsLO46GqPbCEpFkGgjDP83BV7Ae3JYfBRiiPbhOJh5JQCUjT54T92qp+FhHa6wRGJ3Ke48/VTzo5iEDK7IwtNUxpSQJNP3nyW/GrMzMhmBj/dyeVntbIqOar8U4J/2rliCoK7YEUu6Z3r5ffo8D7F+ifNGVzKTy//Bwa77zcgjgdLAJFWPoNiQ3RkCPKeG4q9fvlPPNlVuWFoaRC+ZpQPzoN7waqKL9LzvPOJMhyBz79gSaQZ5YHQCn1gd4PcbY8Bhsx+2YMLrbkqbMgWTDzpVaHPA8n6jmkf7IAzPqBxFPenKlcQXbdp9lZ8TCWsdusFh1Mmq9UUnOcZKf8qRPBGDl2KDUcM2P
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DBBPR04MB6140.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230028)(7916004)(396003)(376002)(366004)(136003)(346002)(39850400004)(451199021)(6916009)(54906003)(4326008)(316002)(66476007)(66946007)(66556008)(186003)(6486002)(478600001)(6666004)(8676002)(33716001)(8936002)(41300700001)(5660300002)(30864003)(7416002)(2906002)(86362001)(38100700002)(26005)(6512007)(9686003)(107886003)(6506007)(53546011)(1076003)(83380400001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?j71ShXQGQA9ewKYfLr1mqWZRWL9mIzl8qym2RPQ50xtkRLtHNUBAxYKu5tSz?=
 =?us-ascii?Q?mwIvTNKmXEiUVZhLaCcjgFm1zH/a2Tcsx9pb2R9TbqdyawK069rPE3ziDo19?=
 =?us-ascii?Q?YO46mju2u+RkTOZkqZDapASkIVU/18MLwoHV+V6+PlN3ndZzvSIKqhqD4PE7?=
 =?us-ascii?Q?FLEqci/KdiW+F/B2CixHmVgdNU85vvXoPmVQiPw9QqFZMXKa0G0G+iQD8opm?=
 =?us-ascii?Q?D+HwwlK8c4wPsSs2AFHZ61unsAcg15ibDSJ75R0pl5w0tWH6c4WjHw9Zma3T?=
 =?us-ascii?Q?YUyb8kZJw4N+ETEkDlcWdtjpOt8Ku1TINbL2ZT0gyUOeieMtQwyqKmIzhCl0?=
 =?us-ascii?Q?I09m1BnTDSH2WG5LQNhk9p8yN9kh1i8OYbCqaXpts956l22mxsUnTIlDxlM/?=
 =?us-ascii?Q?88KQwpCetc9msA7vlaXMcnHBdH4KauyoFvQwRdw0VJ2tOxkoU0AGKDnocVGt?=
 =?us-ascii?Q?jJFrN7ePRGHzOv3xn/j+NeGHV3aTY6Q4bkL8xVBESlozLZQaPJ0IVujJ4g1z?=
 =?us-ascii?Q?pIUuhu/b9X/jbftV4Uhgi+MaM2bt5i7OGCUsw52AEbW7Nj6jwt0b4g9SOm90?=
 =?us-ascii?Q?iwHJHJOJFsLtAAbkFuvRsKavM/67cB35HWQLiQ5BgfxdTjEQ2YiWr1sJOH5I?=
 =?us-ascii?Q?iln8kitpDNbh1Tb0QN0uFFWgC2ESE+jo1sIRJ2dTRdaqRtZ+P3POkznB2E3b?=
 =?us-ascii?Q?9Th/19bvkMp2/5wQXGr1JWs7X7DHiStkVuyIq+Jzp60pW/FTUpD3QX6iOfRV?=
 =?us-ascii?Q?AniVKvdgZh02SjearsHB7p3/rr3GjRlDWGzVIBABKlQ3r69Pqy83yzxemgLB?=
 =?us-ascii?Q?HKM2sqyPw69JNyi1ZyeKcI7kf2Fd39rZkDt4qoGDlqkyKNMT1I5/4o3Ll2Oh?=
 =?us-ascii?Q?xYBM/187uYDkqzDefeavYZ4dtMesWDo/H+7MQgJMLY0mc4IX0txHJfxFAbs/?=
 =?us-ascii?Q?jT6RJYctR+3RleswpEGdBS3OGUSPSvcBYHkUtUYoM4ZMDQjtiBGWwllYGtJR?=
 =?us-ascii?Q?1oaDYHwP2cNbohqpwLtVt0D9Ws3RhIKam1OtZjOWat/+V1GTUb8GCuUqjwz7?=
 =?us-ascii?Q?dApG5TXcM+RnQTnOzjRgQo7cXK2CNkFBMZ9Ov0Rz2RrWfITeNeVs09CfODOf?=
 =?us-ascii?Q?FeVDmKm2+lyoiwCFO6yq1ANNzPzjjrgHQjE/FT0ZvGgJSa1ShdQ80IYLdHAb?=
 =?us-ascii?Q?FvEa3chKXxpZWd0mVQREyptN2iAgp0S9SnD4TNGxtY9gEU8eQiQF38azpLtk?=
 =?us-ascii?Q?UBAPzk+yYJdBq1LMmH9rRxOX+/nqADYOQegASEjQRuP3xyiPy3A9e9rHadAI?=
 =?us-ascii?Q?naU6aWiMspjj5kb2lKi9P3ToMDKlw9NvT4LkGPv5m5/nJcqi0i9MKYJfB9R5?=
 =?us-ascii?Q?+P+Jd0bXKjO4fvmG/L5FrVBsUFvmEPQ+xYYFN5SXCee7/p7eusZYhezQzO/+?=
 =?us-ascii?Q?xjvoa9EvB+cZ+1Vv3GlJMItBF6xZG0Qj+DBCXWQGGWUTIA4sF3hDMDYUC+y0?=
 =?us-ascii?Q?KJ6OngRqCKfwTyq3/0TQaifF/ACa08LA8zNio4gNtIso5m+pbWqUoe7Hu8ow?=
 =?us-ascii?Q?XIP7rhiT5jGVs2sINbI=3D?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6940b25e-1263-4517-edd5-08db3f1300a3
X-MS-Exchange-CrossTenant-AuthSource: DBBPR04MB6140.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Apr 2023 07:11:45.5049 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iFk8QCXDR7Cxs2NKs+y+ZGb/PU4ymJIVaJhrrDcpStxMmP6wxYBf2ka9W27jC11b
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR04MB6999
Received-SPF: pass client-ip=2a01:111:f400:7d00::627;
 envelope-from=GLin@suse.com;
 helo=EUR05-VI1-obe.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Mon, 17 Apr 2023 07:16:56 -0000

On Wed, Apr 12, 2023 at 03:20:18PM -0300, Glenn Washburn wrote:
> On 4/12/23 06:15, Gary Lin wrote:
> > From: Hernan Gatta <hegatta@linux.microsoft.com>
> > 
> > Add a new parameter to cryptomount to support the key protectors framework: -P.
> > The parameter is used to automatically retrieve a key from specified key
> > protectors. The parameter may be repeated to specify any number of key
> > protectors. These are tried in order until one provides a usable key for any
> > given disk.
> > 
> > Signed-off-by: Hernan Gatta <hegatta@linux.microsoft.com>
> > Signed-off-by: Michael Chang <mchang@suse.com>
> > Signed-off-by: Gary Lin <glin@suse.com>
> 
> Except for some trivial changes below.
> 
> Reviewed-by: Glenn Washburn <development@efficientek.com>
> 
Thanks! I'm working on v4 for some improvements. Will fix them in v4 and
gratefully add your "Reviewed-by" :)

Gary Lin

> > ---
> >   Makefile.util.def           |   1 +
> >   grub-core/disk/cryptodisk.c | 172 +++++++++++++++++++++++++++++-------
> >   include/grub/cryptodisk.h   |  16 ++++
> >   3 files changed, 158 insertions(+), 31 deletions(-)
> > 
> > diff --git a/Makefile.util.def b/Makefile.util.def
> > index c3b7df96d..7d8db722e 100644
> > --- a/Makefile.util.def
> > +++ b/Makefile.util.def
> > @@ -35,6 +35,7 @@ library = {
> >     common = grub-core/kern/list.c;
> >     common = grub-core/kern/misc.c;
> >     common = grub-core/kern/partition.c;
> > +  common = grub-core/kern/protectors.c;
> >     common = grub-core/lib/crypto.c;
> >     common = grub-core/lib/json/json.c;
> >     common = grub-core/disk/luks.c;
> > diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
> > index 34b67a705..8fdae74cf 100644
> > --- a/grub-core/disk/cryptodisk.c
> > +++ b/grub-core/disk/cryptodisk.c
> > @@ -26,6 +26,7 @@
> >   #include <grub/file.h>
> >   #include <grub/procfs.h>
> >   #include <grub/partition.h>
> > +#include <grub/protector.h>
> >   #ifdef GRUB_UTIL
> >   #include <grub/emu/hostdisk.h>
> > @@ -44,7 +45,8 @@ enum
> >       OPTION_KEYFILE,
> >       OPTION_KEYFILE_OFFSET,
> >       OPTION_KEYFILE_SIZE,
> > -    OPTION_HEADER
> > +    OPTION_HEADER,
> > +    OPTION_PROTECTOR
> >     };
> >   static const struct grub_arg_option options[] =
> > @@ -58,6 +60,8 @@ static const struct grub_arg_option options[] =
> >       {"keyfile-offset", 'O', 0, N_("Key file offset (bytes)"), 0, ARG_TYPE_INT},
> >       {"keyfile-size", 'S', 0, N_("Key file data size (bytes)"), 0, ARG_TYPE_INT},
> >       {"header", 'H', 0, N_("Read header from file"), 0, ARG_TYPE_STRING},
> > +    {"protector", 'P', GRUB_ARG_OPTION_REPEATABLE,
> > +     N_("Unlock volume(s) using key protector(s)."), 0, ARG_TYPE_STRING},
> >       {0, 0, 0, 0, 0, 0}
> >     };
> > @@ -1061,6 +1065,7 @@ grub_cryptodisk_scan_device_real (const char *name,
> >     grub_err_t ret = GRUB_ERR_NONE;
> >     grub_cryptodisk_t dev;
> >     grub_cryptodisk_dev_t cr;
> > +  int i;
> >     struct cryptodisk_read_hook_ctx read_hook_data = {0};
> >     int askpass = 0;
> >     char *part = NULL;
> > @@ -1113,41 +1118,112 @@ grub_cryptodisk_scan_device_real (const char *name,
> >         goto error_no_close;
> >       if (!dev)
> >         continue;
> > +    break;
> > +  }
> > -    if (!cargs->key_len)
> > -      {
> > -	/* Get the passphrase from the user, if no key data. */
> > -	askpass = 1;
> > -	part = grub_partition_get_name (source->partition);
> > -	grub_printf_ (N_("Enter passphrase for %s%s%s (%s): "), source->name,
> > -		     source->partition != NULL ? "," : "",
> > -		     part != NULL ? part : N_("UNKNOWN"),
> > -		     dev->uuid);
> > -	grub_free (part);
> > -
> > -	cargs->key_data = grub_malloc (GRUB_CRYPTODISK_MAX_PASSPHRASE);
> > -	if (cargs->key_data == NULL)
> > -	  goto error_no_close;
> > -
> > -	if (!grub_password_get ((char *) cargs->key_data, GRUB_CRYPTODISK_MAX_PASSPHRASE))
> > -	  {
> > -	    grub_error (GRUB_ERR_BAD_ARGUMENT, "passphrase not supplied");
> > -	    goto error;
> > -	  }
> > -	cargs->key_len = grub_strlen ((char *) cargs->key_data);
> > -      }
> > +  if (!dev)
> 
> Daniel like to NULL pointer checks to be dev == NULL.
> 
> > +    {
> > +      grub_error (GRUB_ERR_BAD_MODULE,
> > +		  "no cryptodisk module can handle this device");
> > +      goto error_no_close;
> > +    }
> > -    ret = cr->recover_key (source, dev, cargs);
> > -    if (ret != GRUB_ERR_NONE)
> > -      goto error;
> > +  if (cargs->protectors)
> > +    {
> > +      for (i = 0; cargs->protectors[i]; i++)
> > +	{
> > +	  if (cargs->key_cache[i].invalid)
> > +	    continue;
> > +
> > +	  if (!cargs->key_cache[i].key)
> 
> cargs->key_cache[i].key == NULL
> 
> > +	    {
> > +	      ret = grub_key_protector_recover_key (cargs->protectors[i],
> > +						    &cargs->key_cache[i].key,
> > +						    &cargs->key_cache[i].key_len);
> > +	      if (ret != GRUB_ERR_NONE)
> > +		{
> > +		  if (grub_errno)
> > +		    {
> > +		      grub_print_error ();
> > +		      grub_errno = GRUB_ERR_NONE;
> > +		    }
> > +
> > +		  grub_dprintf ("cryptodisk",
> > +				"failed to recover a key from key protector "
> > +				"%s, will not try it again for any other "
> > +				"disks, if any, during this invocation of "
> > +				"cryptomount\n",
> > +				cargs->protectors[i]);
> > +
> > +		  cargs->key_cache[i].invalid = 1;
> > +		  continue;
> > +		}
> > +	    }
> > +
> > +	  cargs->key_data = cargs->key_cache[i].key;
> > +	  cargs->key_len = cargs->key_cache[i].key_len;
> > -    ret = grub_cryptodisk_insert (dev, name, source);
> > -    if (ret != GRUB_ERR_NONE)
> > +	  ret = cr->recover_key (source, dev, cargs);
> > +	  if (ret != GRUB_ERR_NONE)
> > +	    {
> > +	      part = grub_partition_get_name (source->partition);
> > +	      grub_dprintf ("cryptodisk",
> > +			    "recovered a key from key protector %s but it "
> > +			    "failed to unlock %s%s%s (%s)\n",
> > +			     cargs->protectors[i], source->name,
> > +			     source->partition != NULL ? "," : "",
> > +			     part != NULL ? part : N_("UNKNOWN"), dev->uuid);
> > +	       grub_free (part);
> > +	       continue;
> > +	    }
> > +	 else
> > +	   {
> > +	     ret = grub_cryptodisk_insert (dev, name, source);
> > +	     if (ret != GRUB_ERR_NONE)
> > +	       goto error;
> > +	     goto cleanup;
> > +	   }
> > +	}
> > +
> > +      part = grub_partition_get_name (source->partition);
> > +      grub_error (GRUB_ERR_ACCESS_DENIED,
> > +		  N_("no key protector provided a usable key for %s%s%s (%s)"),
> > +		  source->name, source->partition != NULL ? "," : "",
> > +		  part != NULL ? part : N_("UNKNOWN"), dev->uuid);
> > +      grub_free (part);
> >         goto error;
> > +    }
> > +
> > +  if (!cargs->key_len)
> > +    {
> > +      /* Get the passphrase from the user, if no key data. */
> > +      askpass = 1;
> > +      part = grub_partition_get_name (source->partition);
> > +      grub_printf_ (N_("Enter passphrase for %s%s%s (%s): "), source->name,
> > +		    source->partition != NULL ? "," : "",
> > +		    part != NULL ? part : N_("UNKNOWN"), dev->uuid);
> > +      grub_free (part);
> > +
> > +      cargs->key_data = grub_malloc (GRUB_CRYPTODISK_MAX_PASSPHRASE);
> > +      if (cargs->key_data == NULL)
> > +	goto error;
> > +
> > +      if (!grub_password_get ((char *) cargs->key_data, GRUB_CRYPTODISK_MAX_PASSPHRASE))
> > +	{
> > +	  grub_error (GRUB_ERR_BAD_ARGUMENT, "passphrase not supplied");
> > +	  goto error;
> > +	}
> > +      cargs->key_len = grub_strlen ((char *) cargs->key_data);
> > +    }
> > +
> > +  ret = cr->recover_key (source, dev, cargs);
> > +  if (ret != GRUB_ERR_NONE)
> > +    goto error;
> > +
> > +  ret = grub_cryptodisk_insert (dev, name, source);
> > +  if (ret != GRUB_ERR_NONE)
> > +    goto error;
> > -    goto cleanup;
> > -  }
> > -  grub_error (GRUB_ERR_BAD_MODULE, "no cryptodisk module can handle this device");
> >     goto cleanup;
> >    error:
> > @@ -1258,6 +1334,20 @@ grub_cryptodisk_scan_device (const char *name,
> >     return ret;
> >   }
> > +static void
> > +grub_cryptodisk_clear_key_cache (struct grub_cryptomount_args *cargs)
> > +{
> > +  int i;
> > +
> > +  if (cargs->key_cache == NULL || cargs->protectors == NULL)
> > +    return;
> > +
> > +  for (i = 0; cargs->protectors[i]; i++)
> > +    grub_free (cargs->key_cache[i].key);
> > +
> > +  grub_free (cargs->key_cache);
> > +}
> > +
> >   static grub_err_t
> >   grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)
> >   {
> > @@ -1270,6 +1360,10 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)
> >     if (grub_cryptodisk_list == NULL)
> >       return grub_error (GRUB_ERR_BAD_MODULE, "no cryptodisk modules loaded");
> > +  if (state[OPTION_PASSWORD].set && state[OPTION_PROTECTOR].set) /* password and key protector */
> > +    return grub_error (GRUB_ERR_BAD_ARGUMENT,
> > +		       "a password and a key protector cannot both be set");
> > +
> >     if (state[OPTION_PASSWORD].set) /* password */
> >       {
> >         cargs.key_data = (grub_uint8_t *) state[OPTION_PASSWORD].arg;
> > @@ -1362,6 +1456,15 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)
> >   	return grub_errno;
> >       }
> > +  if (state[OPTION_PROTECTOR].set) /* key protector(s) */
> > +    {
> > +      cargs.key_cache = grub_zalloc (state[OPTION_PROTECTOR].set * sizeof (*cargs.key_cache));
> > +      if (!cargs.key_cache)
> 
> cargs.key_cache == NULL
> 
> Glenn
> 
> > +	return grub_error (GRUB_ERR_OUT_OF_MEMORY,
> > +			   "no memory for key protector key cache");
> > +      cargs.protectors = state[OPTION_PROTECTOR].args;
> > +    }
> > +
> >     if (state[OPTION_UUID].set) /* uuid */
> >       {
> >         int found_uuid;
> > @@ -1370,6 +1473,7 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)
> >         dev = grub_cryptodisk_get_by_uuid (args[0]);
> >         if (dev)
> >   	{
> > +	  grub_cryptodisk_clear_key_cache (&cargs);
> >   	  grub_dprintf ("cryptodisk",
> >   			"already mounted as crypto%lu\n", dev->id);
> >   	  return GRUB_ERR_NONE;
> > @@ -1378,6 +1482,7 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)
> >         cargs.check_boot = state[OPTION_BOOT].set;
> >         cargs.search_uuid = args[0];
> >         found_uuid = grub_device_iterate (&grub_cryptodisk_scan_device, &cargs);
> > +      grub_cryptodisk_clear_key_cache (&cargs);
> >         if (found_uuid)
> >   	return GRUB_ERR_NONE;
> > @@ -1397,6 +1502,7 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)
> >       {
> >         cargs.check_boot = state[OPTION_BOOT].set;
> >         grub_device_iterate (&grub_cryptodisk_scan_device, &cargs);
> > +      grub_cryptodisk_clear_key_cache (&cargs);
> >         return GRUB_ERR_NONE;
> >       }
> >     else
> > @@ -1420,6 +1526,7 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)
> >         disk = grub_disk_open (diskname);
> >         if (!disk)
> >   	{
> > +	  grub_cryptodisk_clear_key_cache (&cargs);
> >   	  if (disklast)
> >   	    *disklast = ')';
> >   	  return grub_errno;
> > @@ -1430,12 +1537,14 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)
> >   	{
> >   	  grub_dprintf ("cryptodisk", "already mounted as crypto%lu\n", dev->id);
> >   	  grub_disk_close (disk);
> > +	  grub_cryptodisk_clear_key_cache (&cargs);
> >   	  if (disklast)
> >   	    *disklast = ')';
> >   	  return GRUB_ERR_NONE;
> >   	}
> >         dev = grub_cryptodisk_scan_device_real (diskname, disk, &cargs);
> > +      grub_cryptodisk_clear_key_cache (&cargs);
> >         grub_disk_close (disk);
> >         if (disklast)
> > @@ -1576,6 +1685,7 @@ GRUB_MOD_INIT (cryptodisk)
> >     cmd = grub_register_extcmd ("cryptomount", grub_cmd_cryptomount, 0,
> >   			      N_("[ [-p password] | [-k keyfile"
> >   				 " [-O keyoffset] [-S keysize] ] ] [-H file]"
> > +				 " [-P protector [-P protector ...]]"
> >   				 " <SOURCE|-u UUID|-a|-b>"),
> >   			      N_("Mount a crypto device."), options);
> >     grub_procfs_register ("luks_script", &luks_script);
> > diff --git a/include/grub/cryptodisk.h b/include/grub/cryptodisk.h
> > index d94df68b6..0b41e249e 100644
> > --- a/include/grub/cryptodisk.h
> > +++ b/include/grub/cryptodisk.h
> > @@ -70,6 +70,18 @@ typedef gcry_err_code_t
> >   (*grub_cryptodisk_rekey_func_t) (struct grub_cryptodisk *dev,
> >   				 grub_uint64_t zoneno);
> > +struct grub_cryptomount_cached_key
> > +{
> > +  grub_uint8_t *key;
> > +  grub_size_t key_len;
> > +
> > +  /*
> > +   * The key protector associated with this cache entry failed, so avoid it
> > +   * even if the cached entry (an instance of this structure) is empty.
> > +   */
> > +  int invalid;
> > +};
> > +
> >   struct grub_cryptomount_args
> >   {
> >     /* scan: Flag to indicate that only bootable volumes should be decrypted */
> > @@ -81,6 +93,10 @@ struct grub_cryptomount_args
> >     /* recover_key: Length of key_data */
> >     grub_size_t key_len;
> >     grub_file_t hdr_file;
> > +  /* recover_key: Names of the key protectors to use (NULL-terminated) */
> > +  char **protectors;
> > +  /* recover_key: Key cache to avoid invoking the same key protector twice */
> > +  struct grub_cryptomount_cached_key *key_cache;
> >   };
> >   typedef struct grub_cryptomount_args *grub_cryptomount_args_t;
> 

