Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pffaF-0006He-Mm
	for mharc-grub-devel@gnu.org; Fri, 24 Mar 2023 07:27:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1pffa3-0006G7-W1
 for grub-devel@gnu.org; Fri, 24 Mar 2023 07:27:40 -0400
Received: from mail-vi1eur02on20621.outbound.protection.outlook.com
 ([2a01:111:f400:fe16::621]
 helo=EUR02-VI1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1pffZz-0006BZ-J4
 for grub-devel@gnu.org; Fri, 24 Mar 2023 07:27:35 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=bT+VSgmx5D9Cu+wzo72BwIpSSkuRuxTiC6lfj9T7P03ZHNXtY+CQ7vacz23rm76jdSmcjYUQ0Xf1+DGdsTJ0EohlaZCqXp3q6UklqSHYgzNSykYcSEOj1Q9DHfJ/W3aXzXNN+T65WoitQwHQ+SwfeBHuLoJ2Ue8l2wsuY90k0q0XmBs8BF0Avc4ZAkVcxrF++OROqVQ2VibyD5m4CX4IO/aCUW5+8wsDYDj0MCsGVckW6HEWRPPQ2aTdkxQMjATToNSaS2Hh0kW258BZXIcSsIRXANRdUzTKuXLtsV4I6A+VY5hwXHfIKu7dnGHiRKgYgKR5pVohe38QPDI8foBh5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ODKjQYmAVTd6o6ps2Za8m9ozqy1GCBmtklFVmuou7yM=;
 b=kd3DOno5e+unZTXaDsGcGA+F3mOgGkizsUEPKNnlvoQ5pOY0+R4nC9D0CIyVL0z2paVKuUI9vOW/fJfSNGGPS+0dL05k7oXPQUrURAmFbkyJWDoN+jcfP48eWOyTc5cy0qBACDL0V7x/zaz/EKxjUUcGgD9ZrHU/KHVayKUhO3WVIrj5pRFpK0Sg3g5C7vw2AGbWB3ZFEL3O9VgkU5tV49JPZsx2+cK5M5p9h7QQdotFeH/EJ9yZY8DKkIDCRsEXiLO+qZEJPQERBDP6ZOGoecRVOteb2CRuvbP08tS1Szs4BEvuWPEX8MOGlqxZZoaX8Ip5yaCIDPERtB1RxCwA9Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ODKjQYmAVTd6o6ps2Za8m9ozqy1GCBmtklFVmuou7yM=;
 b=LoDk4hkSmwc644T1BCoEp6mbCgOdA5wXvetnhwazEPSciHPT66VMy3ga5wyu1lE1mRIvhHdcWrzc0Gx8ewY4F4n1upRZe1Ec9Znrrht6zPPTO0pLImnoht/MklwfhQk+4N2nlGhhhXwWtBOXw6NjtSbr7Oj/Lg+hkS6zOcBxQHEsEu6uQy3OzhFG7/G3Krja6LggN2wrrCPw9Q0wZSlPpzlq6biYeQS7WQISbIYpHQ6C6EwH95zI+8NqTKcNgtz78ItedmSUjeBaUrA5szmIB+am9ebAmeMtQ/VDOwivUcCd34vQXa0eYd7laeZW3A7MFOr9UktdbrK4+tzMrrMCLw==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com (2603:10a6:10:c7::18)
 by AS8PR04MB8881.eurprd04.prod.outlook.com (2603:10a6:20b:42c::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6178.38; Fri, 24 Mar
 2023 09:22:02 +0000
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::688f:bc10:59e2:772a]) by DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::688f:bc10:59e2:772a%6]) with mapi id 15.20.6178.038; Fri, 24 Mar 2023
 09:22:02 +0000
Date: Fri, 24 Mar 2023 17:21:51 +0800
From: Gary Lin <glin@suse.com>
To: Glenn Washburn <development@efficientek.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 'Daniel Kiper ' <dkiper@net-space.pl>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, rharwood@redhat.com, jaredz@redhat.com,
 jejb@linux.ibm.com, mchang@suse.com
Subject: Re: [PATCH v2 10/11] cryptodisk: Support key protectors
Message-ID: <20230324092151.myxhnnjiyuad4lt5@GaryLaptop>
References: <20230322081016.12075-1-glin@suse.com>
 <20230322081016.12075-11-glin@suse.com>
 <6be9a1f7-4705-aaa8-c855-0235434a3c8f@efficientek.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <6be9a1f7-4705-aaa8-c855-0235434a3c8f@efficientek.com>
X-ClientProxiedBy: TYCPR01CA0176.jpnprd01.prod.outlook.com
 (2603:1096:400:2b2::18) To DBBPR04MB6140.eurprd04.prod.outlook.com
 (2603:10a6:10:c7::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DBBPR04MB6140:EE_|AS8PR04MB8881:EE_
X-MS-Office365-Filtering-Correlation-Id: c1893602-a1c5-4c78-f234-08db2c493a06
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 2INuAv+EDsG1vkG32E2NhybnCCMqKj2TJ+8/wYGRIGAK7t4nZW5cDMJ/8npuYElBAPL1gpluf5fPwjRrwU4CLYXV9PDdTOoVNyGKVPKcp/E6aOYDb9WiVQ+LJBvt+T5+stIlipLyAB4BiyOp14WZq7KsiAuxE3bxzuhzC28y111d1jXeV/WsFPPze1TZJr5/blwKk+A9t+dasnWIiOYYkcP6yC3tNSag6lUYKV+6gvIYJHqVdZb2fpzNlSrzbXgDH/7rZvU1KuempziM+AIhTZ6P0iMbwSRSbJTticEi1e9k7e82NENutb/0ctmeSqZL7ZdI8M3fPNVJDxdIifcPn5vqYBr7GfuB8qLypY9+x2R9Hs26+ZDvkI+KAzPy8CaqfFq0ezC5j8f6lkGJzdv187xH73zRVISA3wPH3dPpu4ZbADT1SeaKlVWt1us3XTs/kUGwPIJSIHy95EwO1mf4aOzeKOqjn/EcdtiyYepoxNW/YCEHoNp69e175MVlzsfIpzGZfs+p9+dUNx3qsjorlvZ0I4Iyo2zM2aerPkN1SP4W7UQsds2xBGF6O9iiOXzO7pqlYrP13fkNc0BMi7bq2kd4QxzxhsEq6ZlbmoOMzGXoNo0vWOeq9mccBtxHs25O
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DBBPR04MB6140.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230025)(7916004)(346002)(366004)(39860400002)(136003)(396003)(376002)(451199018)(86362001)(38100700002)(66476007)(4326008)(41300700001)(7416002)(6916009)(2906002)(66556008)(8676002)(5660300002)(8936002)(30864003)(66946007)(33716001)(6512007)(9686003)(53546011)(186003)(1076003)(83380400001)(6506007)(54906003)(478600001)(107886003)(316002)(6666004)(966005)(26005)(6486002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?JKnXu75PG64ZwC7mEMadeQkPG90AQCwDn9r4a/pkDow4ErcIf6cPO8UvlGNM?=
 =?us-ascii?Q?BsKFiYbRGk+exbuHLdLqM2+iCPUiGyJFYuBYLTR5c3ek77IY59TQdVCfw7/F?=
 =?us-ascii?Q?tiUvXauxoQerJ6z2slT/ZzCnk6juxIPqrE5wvNKnk0jNw0DjGAuotUrJzmXh?=
 =?us-ascii?Q?ObQ6aOGbq41SZ2uJUgIpDv2tt678+PYk1N9+s8L+S1EsGAm585hfd8rCXvGp?=
 =?us-ascii?Q?1z+rfS2XkAd0XV8k7gRTW1PrYjh6YnBft9fYA+j3UxK79z/KM8k+QKGJ5vIr?=
 =?us-ascii?Q?/YPrV0u+y7s8u0PwsiagO5EwAtmLCVQwDbpRgOK0D/ZwtuH9hQDPJDk4HQO7?=
 =?us-ascii?Q?nn6e8TNan+namPg85N9iHM9+5aElCB0HfXOP2pqzRtYyZUEYtJq5TWoirtnc?=
 =?us-ascii?Q?gX+cI+ZMl9NJgEl3JKbJeZRFCR2Jm8f2pk0/BToknhk7cdO4xT2ZDe3yKBji?=
 =?us-ascii?Q?VZW4ELm2+AVvOSuxP8EqrgN1V8EhL9O4hrwi0GMq3DEe4KclAW98VxBMcD/o?=
 =?us-ascii?Q?+zmpD7B5QC/DfzmKm702WGm1gwByfwuR6TOLtrkVgYNPs80Kwnl1GC0/e0IH?=
 =?us-ascii?Q?p57PnVnO5lUyelS3pmVREDWxQ//W7PNUNGFhhiRphq/EvEBbxOH5W/51ldmo?=
 =?us-ascii?Q?VrSd6q+qI3WhKB8Mz+wX4iGl+lPEHitmUadIxs5cPMlHvyRlmBy2wPANCczX?=
 =?us-ascii?Q?sILmuyHd4sxWaehGtBbDcBHn9DiUeODCJEUP1Xo+m0SpkRlfwaqbwEtxjvwO?=
 =?us-ascii?Q?U69GNBZhdUPzty5yY4pZokru6aF87lWMnebPcDHE2aV+8M0DUHPkuO+2NQqW?=
 =?us-ascii?Q?dtLEnrteULPx3s2jpYNFlKFWf/bpJbktBOJkaHcLbZGN9Rt6PRAiCAkU/1dm?=
 =?us-ascii?Q?xiTbfqaSqB+s5Cgmh12tJ1XlvSiCRLl6ExM79jI9q9Uc7CTLU3v06WegmMCx?=
 =?us-ascii?Q?uOmI1R0d8WTBxhYXNw80IWuEvzP6/l5pt+iVYmPh27FxVlL6CFWmBwh9x50v?=
 =?us-ascii?Q?Kf6lSWUpReZQ6iJMhixmapjkRG9jDF8wpsFBZL8eb6Z4qVDscbzbsGnK/zM4?=
 =?us-ascii?Q?7/xo8AhN9GaU/klWrrvn6/9I+GnHgtgwrbOgMKkjm8JuawsqFVGDV0ynfzOT?=
 =?us-ascii?Q?UQiRLZhwQF5uLTD4FO6UaUvBG/YJ92VYNHUYVmEVFnsb7wKBFYIU5bqnEC3b?=
 =?us-ascii?Q?b3f+eHkkeGWMDhYbNqS7I0imfLB70DO3ZngHuW1IO7gl0vORxraC30w8/QAp?=
 =?us-ascii?Q?kvKU5gzP2PRpcxLBV0Qk4v07L6gx5wkmm78VrssJ848CeO3/uo0k/bqsUf72?=
 =?us-ascii?Q?dnbNVc8KNR0ByfFEJacwyzdVA6oLbxbKmTNMjK5AnSOZ1uDeK1VrfN6PQv1L?=
 =?us-ascii?Q?Y2XQEif10IJ4FVGPFZuvBZbdwBFKyT9H9ogSAwVJd9akRnZOKbOJ3UNenjWb?=
 =?us-ascii?Q?knn/xHgAka6qU0v3VatskO5SnIO9K5t7QznE6hlKZNTL/1g6f8tp489dSEVa?=
 =?us-ascii?Q?pFH+r2DRAsBgB1e3U5f1WCWMo3NiZ8R607wOECWFV0aBNMbovyndhSWCHMhU?=
 =?us-ascii?Q?IRAEnrrmmCadz3fxrg7wBQNEfphQTqu+PsdqEETc?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c1893602-a1c5-4c78-f234-08db2c493a06
X-MS-Exchange-CrossTenant-AuthSource: DBBPR04MB6140.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Mar 2023 09:22:02.2544 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Zaaa8UklEIVJfiyDv7FOvvmqPSHq2PLuUfWo9ZNdMA1W0TMyh4FZEQ7fnFDogdaa
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB8881
Received-SPF: pass client-ip=2a01:111:f400:fe16::621;
 envelope-from=GLin@suse.com;
 helo=EUR02-VI1-obe.outbound.protection.outlook.com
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
X-List-Received-Date: Fri, 24 Mar 2023 11:27:41 -0000

On Fri, Mar 24, 2023 at 03:21:57AM +0000, Glenn Washburn wrote:
> On 3/22/23 08:10, Gary Lin wrote:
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
> 
> I'm wondering, why Michael's SOB is needed here? Did I miss somewhere on the
> list where he contributed to this patch?
> 
Michael did the most hard work of rebasing the patch, so I'd like to
give him the credit.

> > Signed-off-by: Gary Lin <glin@suse.com>
> > ---
> >   Makefile.util.def           |   1 +
> >   grub-core/disk/cryptodisk.c | 175 +++++++++++++++++++++++++++++-------
> >   include/grub/cryptodisk.h   |  14 +++
> >   3 files changed, 158 insertions(+), 32 deletions(-)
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
> > index 34b67a705..c5974399e 100644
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
> > @@ -1060,7 +1064,8 @@ grub_cryptodisk_scan_device_real (const char *name,
> >   {
> >     grub_err_t ret = GRUB_ERR_NONE;
> >     grub_cryptodisk_t dev;
> > -  grub_cryptodisk_dev_t cr;
> > +  grub_cryptodisk_dev_t cr, crd = NULL;
> > +  int i;
> >     struct cryptodisk_read_hook_ctx read_hook_data = {0};
> >     int askpass = 0;
> >     char *part = NULL;
> > @@ -1113,41 +1118,113 @@ grub_cryptodisk_scan_device_real (const char *name,
> >         goto error_no_close;
> >       if (!dev)
> >         continue;
> > +    crd = cr;
> 
> Why can't we just use cr below and not introduce crd?
> 
Good question. 'crd' seems not necessary. Will check the code again.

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
> > +    {
> > +      grub_error (GRUB_ERR_BAD_MODULE,
> > +                  "no cryptodisk module can handle this device");
> 
> Every 8 spaces should be converted to a tab character. Same for all
> instances below too (and probably in other patches, though not in the ones
> importing foreign libs, like libtasn).
> 
Will fix in v3.

> > +      goto error_no_close;
> > +    }
> > -    ret = cr->recover_key (source, dev, cargs);
> > -    if (ret != GRUB_ERR_NONE)
> > -      goto error;
> > +  if (cargs->protectors)
> > +    {
> > +      for (i = 0; cargs->protectors[i]; i++)
> > +        {
> > +          if (cargs->key_cache[i].invalid)
> > +            continue;
> > +
> > +          if (!cargs->key_cache[i].key)
> > +            {
> > +              ret = grub_key_protector_recover_key (cargs->protectors[i],
> > +                                                    &cargs->key_cache[i].key,
> > +                                                    &cargs->key_cache[i].key_len);
> > +              if (ret)
> 
> Daniel will say this should be "ret != GRUB_ERR_NONE", and same for similar
> uses elsewhere.
> 
Ditto.

> > +                {
> > +                  if (grub_errno)
> > +                    {
> > +                      grub_print_error ();
> > +                      grub_errno = GRUB_ERR_NONE;
> > +                    }
> > +
> > +                  grub_dprintf ("cryptodisk",
> > +                                "failed to recover a key from key protector "
> > +                                "%s, will not try it again for any other "
> > +                                "disks, if any, during this invocation of "
> > +                                "cryptomount\n",
> > +                                cargs->protectors[i]);
> > +
> > +                  cargs->key_cache[i].invalid = 1;
> > +                  continue;
> > +                }
> > +            }
> > +
> > +          cargs->key_data = cargs->key_cache[i].key;
> > +          cargs->key_len = cargs->key_cache[i].key_len;
> > +
> > +          ret = crd->recover_key (source, dev, cargs);
> > +          if (ret) > +            {
> > +              part = grub_partition_get_name (source->partition);
> > +              grub_dprintf ("cryptodisk",
> > +                            "recovered a key from key protector %s but it "
> > +                            "failed to unlock %s%s%s (%s)\n",
> > +                             cargs->protectors[i], source->name,
> > +                             source->partition != NULL ? "," : "",
> > +                             part != NULL ? part : N_("UNKNOWN"), dev->uuid);
> > +               grub_free (part);
> > +               continue;
> > +            }
> > +         else
> > +           {
> > +             ret = grub_cryptodisk_insert (dev, name, source);
> > +             if (ret != GRUB_ERR_NONE)
> > +               goto error;
> > +             goto cleanup;
> > +           }
> > +        }
> > -    ret = grub_cryptodisk_insert (dev, name, source);
> > -    if (ret != GRUB_ERR_NONE)
> > +      part = grub_partition_get_name (source->partition);
> > +      grub_error (GRUB_ERR_ACCESS_DENIED,
> > +                  N_("no key protector provided a usable key for %s%s%s (%s)"),
> > +                  source->name, source->partition != NULL ? "," : "",
> > +                  part != NULL ? part : N_("UNKNOWN"), dev->uuid);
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
> > +                    source->partition != NULL ? "," : "",
> > +                    part != NULL ? part : N_("UNKNOWN"), dev->uuid);
> > +      grub_free (part);
> > +
> > +      cargs->key_data = grub_malloc (GRUB_CRYPTODISK_MAX_PASSPHRASE);
> > +      if (cargs->key_data == NULL)
> > +        goto error;
> > +
> > +      if (!grub_password_get ((char *) cargs->key_data, GRUB_CRYPTODISK_MAX_PASSPHRASE))
> > +        {
> > +          grub_error (GRUB_ERR_BAD_ARGUMENT, "passphrase not supplied");
> > +          goto error;
> > +        }
> > +      cargs->key_len = grub_strlen ((char *) cargs->key_data);
> > +    }
> > +
> > +  ret = crd->recover_key (source, dev, cargs);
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
> > @@ -1258,6 +1335,20 @@ grub_cryptodisk_scan_device (const char *name,
> >     return ret;
> >   }
> > +static void
> > +grub_cryptodisk_clear_key_cache (struct grub_cryptomount_args *cargs)
> > +{
> > +  int i;
> > +
> > +  if (!cargs->key_cache)
> 
> Daniel also prefers "cargs->key_cache == NULL" for NULL checks on pointers.
> 
Ditto.

> > +    return;
> > +
> > +  for (i = 0; cargs->protectors[i]; i++)
> 
> Maybe good to be defensive and check that cargs->protectors is not NULL.
> 
Agree. Will fix in v3.

> > +    grub_free (cargs->key_cache[i].key);
> > +
> > +  grub_free (cargs->key_cache);
> > +}
> > +
> >   static grub_err_t
> >   grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)
> >   {
> > @@ -1270,6 +1361,10 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)
> >     if (grub_cryptodisk_list == NULL)
> >       return grub_error (GRUB_ERR_BAD_MODULE, "no cryptodisk modules loaded");
> > +  if (state[OPTION_PASSWORD].set && state[OPTION_PROTECTOR].set) /* password and key protector */
> > +    return grub_error (GRUB_ERR_BAD_ARGUMENT,
> > +                       "a password and a key protector cannot both be set");
> > +
> >     if (state[OPTION_PASSWORD].set) /* password */
> >       {
> >         cargs.key_data = (grub_uint8_t *) state[OPTION_PASSWORD].arg;
> > @@ -1362,6 +1457,15 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)
> >   	return grub_errno;
> >       }
> > +  if (state[OPTION_PROTECTOR].set) /* key protector(s) */
> > +    {
> > +      cargs.key_cache = grub_zalloc (state[OPTION_PROTECTOR].set * sizeof (*cargs.key_cache));
> > +      if (!cargs.key_cache)
> > +        return grub_error (GRUB_ERR_OUT_OF_MEMORY,
> > +                           "no memory for key protector key cache");
> > +      cargs.protectors = state[OPTION_PROTECTOR].args;
> > +    }
> > +
> >     if (state[OPTION_UUID].set) /* uuid */
> >       {
> >         int found_uuid;
> > @@ -1370,6 +1474,7 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)
> >         dev = grub_cryptodisk_get_by_uuid (args[0]);
> >         if (dev)
> >   	{
> > +          grub_cryptodisk_clear_key_cache (&cargs);
> 
> 
> 
> >   	  grub_dprintf ("cryptodisk",
> >   			"already mounted as crypto%lu\n", dev->id);
> >   	  return GRUB_ERR_NONE;
> > @@ -1378,6 +1483,7 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)
> >         cargs.check_boot = state[OPTION_BOOT].set;
> >         cargs.search_uuid = args[0];
> >         found_uuid = grub_device_iterate (&grub_cryptodisk_scan_device, &cargs);
> > +      grub_cryptodisk_clear_key_cache (&cargs);
> >         if (found_uuid)
> >   	return GRUB_ERR_NONE;
> > @@ -1397,6 +1503,7 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)
> >       {
> >         cargs.check_boot = state[OPTION_BOOT].set;
> >         grub_device_iterate (&grub_cryptodisk_scan_device, &cargs);
> > +      grub_cryptodisk_clear_key_cache (&cargs);
> >         return GRUB_ERR_NONE;
> >       }
> >     else
> > @@ -1420,6 +1527,7 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)
> >         disk = grub_disk_open (diskname);
> >         if (!disk)
> >   	{
> > +          grub_cryptodisk_clear_key_cache (&cargs);
> >   	  if (disklast)
> >   	    *disklast = ')';
> >   	  return grub_errno;
> > @@ -1430,12 +1538,14 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)
> >   	{
> >   	  grub_dprintf ("cryptodisk", "already mounted as crypto%lu\n", dev->id);
> >   	  grub_disk_close (disk);
> > +          grub_cryptodisk_clear_key_cache (&cargs);
> >   	  if (disklast)
> >   	    *disklast = ')';
> >   	  return GRUB_ERR_NONE;
> >   	}
> >         dev = grub_cryptodisk_scan_device_real (diskname, disk, &cargs);
> > +      grub_cryptodisk_clear_key_cache (&cargs);
> >         grub_disk_close (disk);
> >         if (disklast)
> > @@ -1576,6 +1686,7 @@ GRUB_MOD_INIT (cryptodisk)
> >     cmd = grub_register_extcmd ("cryptomount", grub_cmd_cryptomount, 0,
> >   			      N_("[ [-p password] | [-k keyfile"
> >   				 " [-O keyoffset] [-S keysize] ] ] [-H file]"
> > +				 " [-P protector [-P protector ...]]"
> >   				 " <SOURCE|-u UUID|-a|-b>"),
> >   			      N_("Mount a crypto device."), options);
> >     grub_procfs_register ("luks_script", &luks_script);
> > diff --git a/include/grub/cryptodisk.h b/include/grub/cryptodisk.h
> > index d94df68b6..ce18df883 100644
> > --- a/include/grub/cryptodisk.h
> > +++ b/include/grub/cryptodisk.h
> > @@ -70,6 +70,16 @@ typedef gcry_err_code_t
> >   (*grub_cryptodisk_rekey_func_t) (struct grub_cryptodisk *dev,
> >   				 grub_uint64_t zoneno);
> > +struct grub_cryptomount_cached_key
> > +{
> > +  grub_uint8_t *key;
> > +  grub_size_t key_len;
> > +
> > +  /* The key protector associated with this cache entry failed, so avoid it
> > +   * even if the cached entry (an instance of this structure) is empty. */
> 
> Not a properly formatted multiline comment[1].
> 
Will fix in v3.

> Overall this looks okay, even if I'm still not in love with the key
> protectors user interface (but like the idea).
> 

Thanks for reviewing the patch!

Gary Lin

> Glenn
> 
> [1] https://www.gnu.org/software/grub/manual/grub-dev/grub-dev.html#Multi_002dLine-Comments
> 
> > +  int invalid;
> > +};
> > +
> >   struct grub_cryptomount_args
> >   {
> >     /* scan: Flag to indicate that only bootable volumes should be decrypted */
> > @@ -81,6 +91,10 @@ struct grub_cryptomount_args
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

