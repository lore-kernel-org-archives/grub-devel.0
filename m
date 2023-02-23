Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pV5Vi-0005Rr-51
	for mharc-grub-devel@gnu.org; Thu, 23 Feb 2023 01:55:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1pV5Vh-0005Rh-59
 for grub-devel@gnu.org; Thu, 23 Feb 2023 01:55:21 -0500
Received: from mail-db8eur05on2084.outbound.protection.outlook.com
 ([40.107.20.84] helo=EUR05-DB8-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1pV5Vd-0006MR-Sr
 for grub-devel@gnu.org; Thu, 23 Feb 2023 01:55:20 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=UexfQyT+yy0Uz3N1QPmh6oqJ8QxM9I4KDsA/VAIGvNyTGYElY0E4exOvNwopwjCedCZ08A0gmQalrrx7kZ4J7ydnLdZTZEoR/BKZ2D7PlSu+emu5PhVOSXkxqLTa34lkztHa+NyynKssH6N6Ig+2FL/OuZUf2MHdzHs4bC/M35Feoz5OfZJl9UjimYaJkJqO/tuRUkocg7ewQTDwQ71LbTZQNcyUkpr2J5jA0kVcz/bQtSqpcPLEc6FBNt3fq1cKa2OouUDql4aShQa/+IXsXxT1A2gVPUzmk+jVKZjk2PK8A3yJU+q0+ZBIwyU9AEqB35bXaiEPoe4nHwnmlprAqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MxTHYZAKlL0hPTFBNvpKjMLSksOncH/S6EjW+cCTB6w=;
 b=MgvFCEgozi1WYhSEFJuUA+4x4YOxSrjQ0ilRdIAGzIpn0gr4Tlao9uMre8ZLKqgRnRm9VwSYxbjSeHUxrfzMuSXzBOVzNRu2YD1z+Ox6O8GDrq8ArgMzLDxe1sq7yVPW8kdy7d3J1gEL7BKvVZyBk8Wen6rQWOnmnuo0SmXZzQGQ/xViOvqtW6C5MNZ9EVBhmj7iXmfmBfYk9ZnOXRPZkXRyX83yx55Z9UABmEjYLvNwgLx3BWkpbIOMwEhX9093T1jB6He2ViMfdmWKNOTW01/aqozGAEeAwnip78uLA8GTDZp4DXN09n5rz0Bim1tK2vcSQcutjc/HWANf3JRycA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MxTHYZAKlL0hPTFBNvpKjMLSksOncH/S6EjW+cCTB6w=;
 b=QaX6lkmll85w+QsVmgUPPSq4TfrC2k47Vqw8M9vNe6ZHZBQFSD67DquPFkuopuvmaQ+0vVceKfGUtPV4QmlNQZHslk7xVpbzLnCq4teppEj5x8WzeuOwTjEppqcw806oehYkXwGDn4QjVoUMatDRwcZpmfc3ChEaR9Z8Bdpcn+cPWMCmIrd5q40vaip/RzalnOsGHT5O+X8pd2Q+zpyyEoH8tcMULZym1YZA57JgmYcpEf6IqaWO8Jvshq8QVTj9ZRZ2h1JL5SW6adFjzJe8rvIcPwDOettMzd8LQDfDJiPEzDCcEgOY06QK+/5HKIFTb0VWbR6864N8k5KYiifM6Q==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com (2603:10a6:10:c7::18)
 by VE1PR04MB7471.eurprd04.prod.outlook.com (2603:10a6:800:1a7::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6134.21; Thu, 23 Feb
 2023 06:55:14 +0000
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::688f:bc10:59e2:772a]) by DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::688f:bc10:59e2:772a%6]) with mapi id 15.20.6134.021; Thu, 23 Feb 2023
 06:55:14 +0000
Date: Thu, 23 Feb 2023 14:55:01 +0800
From: Gary Lin <glin@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: 'Hernan Gatta ' <hegatta@linux.microsoft.com>,
 'Daniel Kiper ' <dkiper@net-space.pl>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, rharwood@redhat.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 HernanGattahegatta@linux.microsoft.com
Subject: Re: [PATCH 04/14] cryptodisk: Support key protectors
Message-ID: <20230223065501.hdpchqhov62nlgkv@GaryLaptop>
References: <20230222070054.5122-1-glin@suse.com>
 <20230222070054.5122-5-glin@suse.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230222070054.5122-5-glin@suse.com>
X-ClientProxiedBy: TYCP286CA0215.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:3c5::6) To DBBPR04MB6140.eurprd04.prod.outlook.com
 (2603:10a6:10:c7::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DBBPR04MB6140:EE_|VE1PR04MB7471:EE_
X-MS-Office365-Filtering-Correlation-Id: 0f9c5b98-7e20-47cf-667d-08db156aea37
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: BsAjqsj0Wmy0+MBpzBtvjHepB1PrkqQ88p+M03TwsQxNjR9ZBLLpODoj9nX9i+/IqEKcCAK0DlqrsNhZrkzYZ/T+1sbi2QsQ90rfqwn9pkKn2VuYo+FXSYRTCnxoYHitjmqjIBGmbJQ8MHEAzpvzBl/1VpcgS68elS9qw7BoiYQ05Qcm7iSEtEpJqJKVR6CHV7dHpJkkQKfoxTGKPFVCtFuWspklQszswzmRrO9AqbNTEF9wQTwOWj9AWzEC5yJvogrgmciljXmfg3YM0bvb+OIZn0YIbqgiiVx4R0j0XdDXV/vwc53L1Gsiq2obZUCN+JLBMozoarW9wVfQ/I9pt2dUDD9g1s937o2H87qRCCWg7Rhq/4ZgC/8bRaue6jxIEYkk1ibHqLMjf0laCr+B9tXjTPYBXxvmYRZgF1UWbIZYSxaQhl89aTwdjs3Hsn55rmU3LM/BtZauk0GGhWhFFjcpovIQBhctG4LsAtDVIwxjB1jltkii+MPI+ZLvMEXSTwcdjDePzaZzLpVmnKVp/b3vfwsmQoA6ENyDLXT1GadvgTXD3a9foCCGg/3lzQhyP1zq2gxYAlUjYTvX/1BOLXmnOD4j7zPErQC0zpohrdiGCVgzRqbmfQoE36sthUoH
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DBBPR04MB6140.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230025)(7916004)(366004)(39860400002)(376002)(396003)(136003)(346002)(451199018)(66556008)(38100700002)(966005)(6486002)(478600001)(7416002)(83380400001)(5660300002)(8936002)(30864003)(2906002)(6506007)(1076003)(41300700001)(54906003)(316002)(4326008)(6916009)(6666004)(8676002)(66476007)(86362001)(66946007)(186003)(9686003)(6512007)(33716001)(26005);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?QVQdRBeXQl5+d/cAorEYSwR6p3nlA6m4HJ4K04r5sJOXr9CB1ZhhXbqQIJG+?=
 =?us-ascii?Q?GrTHrzVWPI0lhKeJXuEERrw8M/3hLjI6qxbUJ+Pb1OZVQ9rbceGvKqwcaivM?=
 =?us-ascii?Q?lV2HdTDakjXUMCvKVf2XrZh6H87SK9+m+ZbqjyaqWPY+dVfqB+/LjTxUT0A9?=
 =?us-ascii?Q?flS+QAcK/NTFodS8Z/5LzR7Yq5yp2RxkA4oJ/VuTm27zggIH1pMue7NMt8DD?=
 =?us-ascii?Q?Be2jfY9meB4w1s/Bwb6X1GjboGBSt6Qi+JqOIR0ZS/V+nKRmwQDSjbqoX+dh?=
 =?us-ascii?Q?ehSBilhxuqNgnY7YxZNU2jXPe5BNQVcp/jHMxoHop3o0DOmzjXAG49eBNz51?=
 =?us-ascii?Q?OdlYBVmZSdcDtmd7st3ZIxoUrh6c8aBWy+g+T/n8fpapU2h/YUX9G31DBKq/?=
 =?us-ascii?Q?i20yTGCO6hqPKj0MJpRCcQV1b0xtYvi73ZjITZ1FYH2v7AxN1xtkVfsNVXZ4?=
 =?us-ascii?Q?CpxLEvilKKi8tyPjoajSXeKsiBiAVaeA+s6O8dCkHCpwSHia7Zjvs9vZZxqz?=
 =?us-ascii?Q?ztczDWyjxBJ8CiDl3VIHORwqDn/wfm5kyyQn+Y4MXbcoOXzYapeConTvFnbp?=
 =?us-ascii?Q?eoiwkBfLa0ckMwhmhkDXj6Qes6ZKCzVHRIJrAnH60shhF6KMVocxy75DR+MP?=
 =?us-ascii?Q?jjOrXwftHJjmfoGMsAtARkpK6Xz3Fs/mqOUuciO2EiXkNtVUCyMY5E7fTUPM?=
 =?us-ascii?Q?aVmcoohlZQ3wplo3IyosHs0umikL7CPidFy46VRxbggSemSYC2LuJUio5Ggc?=
 =?us-ascii?Q?yTf9iWV3KsX+AS+AdZmrFVsnpxZXmwyJ8flylD2qz6YUj1881J4ZzepniSqW?=
 =?us-ascii?Q?/OgRYYxfPOn7F3az5vwmv6IGePH25FFJ7kspQRLF3ANPKD2FZv2iYFs1KVRY?=
 =?us-ascii?Q?7ZvSYW9GHK968SihR1kmp+d5AmNHYPW4cFHCOWXtYHGyibCM4aySaOZnjNyB?=
 =?us-ascii?Q?LFinl0mM+nzZTaSlhlELYnPOyvNyzIdEfuf1hvIbzPICZnzSutQ0KewUHTsu?=
 =?us-ascii?Q?STZaVqXekYT5dps38t71hbGu5mMW2OVH0CNaLg8I9D6z7SnyCiMa2HQdd1PD?=
 =?us-ascii?Q?HxEvOOufgYYVMWb1V/iTvi5One5HFCNss/09VJeK7dbMCknHeWz0+YthWI+C?=
 =?us-ascii?Q?DFdR7K1QGgH4bKmz5RZcmuI34N6f+E5rnMOQBfeKfqC0p/bQWWnUwDRXNv0T?=
 =?us-ascii?Q?vAXoR8FssUaffJzQne0zV6lkFjW01sSn6TFjimiRuBHIeOdbxtX87klT60R/?=
 =?us-ascii?Q?dLoeOZmFSMD48ajoD6eO6DWdoswzZFLo0b/D6YV4K1T2sToDo3GTkuZh/NP+?=
 =?us-ascii?Q?D93W4PnzCAKhHeoVBKrnNTNcmKW3xu5JhyF6ame0/Ca2aTN/fxgAyvrpYy8E?=
 =?us-ascii?Q?A+gKg59waLWIzPgSNfp8Kb2WgUkyGsntfcIHqJxORedydAvZRwQgXqOTTd3v?=
 =?us-ascii?Q?YNdl+/7gePp1+urP0wuePfKhOhlHw8W2N/M6CbmA1BqVxqwS9yYdDs3p1d19?=
 =?us-ascii?Q?tq/7PhBaCxNitikzMW/cyansYJpAmnIHXnbE8OK6ljk8A31W2LDhOA+yofpm?=
 =?us-ascii?Q?V5NGN47svgEHNgNJSfKFd0z2vRlye8xWzEX1rLmR?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0f9c5b98-7e20-47cf-667d-08db156aea37
X-MS-Exchange-CrossTenant-AuthSource: DBBPR04MB6140.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Feb 2023 06:55:14.7179 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kPh9hQRzRKoZiRpKCknz9uvGOam8Fmqf11KOWwgZSjfG0xA0LeHUfCjUvMEsLwU2
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VE1PR04MB7471
Received-SPF: pass client-ip=40.107.20.84; envelope-from=GLin@suse.com;
 helo=EUR05-DB8-obe.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_PASS=-0.001,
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
X-List-Received-Date: Thu, 23 Feb 2023 06:55:21 -0000

On Wed, Feb 22, 2023 at 03:00:44PM +0800, Gary Lin via Grub-devel wrote:
> From: Hernan Gatta <hegatta@linux.microsoft.com>
> 
> Add a new parameter to cryptomount to support the key protectors framework: -k.
> The parameter is used to automatically retrieve a key from specified key
> protectors. The parameter may be repeated to specify any number of key
> protectors. These are tried in order until one provides a usable key for any
> given disk.
> 
> Signed-off-by: <Hernan Gatta hegatta@linux.microsoft.com>
The email format is broken here and I didn't notice it...
Will fix the format in V2.

> Signed-off-by: Gary Lin <glin@suse.com>
> ---
>  Makefile.util.def           |   1 +
>  grub-core/disk/cryptodisk.c | 175 +++++++++++++++++++++++++++++-------
>  include/grub/cryptodisk.h   |  14 +++
>  3 files changed, 157 insertions(+), 33 deletions(-)
> 
> diff --git a/Makefile.util.def b/Makefile.util.def
> index beaef1168..1da5a826c 100644
> --- a/Makefile.util.def
> +++ b/Makefile.util.def
> @@ -35,6 +35,7 @@ library = {
>    common = grub-core/kern/list.c;
>    common = grub-core/kern/misc.c;
>    common = grub-core/kern/partition.c;
> +  common = grub-core/kern/protectors.c;
>    common = grub-core/lib/crypto.c;
>    common = grub-core/lib/json/json.c;
>    common = grub-core/disk/luks.c;
> diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
> index 34b67a705..c990d5985 100644
> --- a/grub-core/disk/cryptodisk.c
> +++ b/grub-core/disk/cryptodisk.c
> @@ -26,6 +26,7 @@
>  #include <grub/file.h>
>  #include <grub/procfs.h>
>  #include <grub/partition.h>
> +#include <grub/protector.h>
>  
>  #ifdef GRUB_UTIL
>  #include <grub/emu/hostdisk.h>
> @@ -44,7 +45,8 @@ enum
>      OPTION_KEYFILE,
>      OPTION_KEYFILE_OFFSET,
>      OPTION_KEYFILE_SIZE,
> -    OPTION_HEADER
> +    OPTION_HEADER,
> +    OPTION_PROTECTOR
>    };
>  
>  static const struct grub_arg_option options[] =
> @@ -58,6 +60,8 @@ static const struct grub_arg_option options[] =
>      {"keyfile-offset", 'O', 0, N_("Key file offset (bytes)"), 0, ARG_TYPE_INT},
>      {"keyfile-size", 'S', 0, N_("Key file data size (bytes)"), 0, ARG_TYPE_INT},
>      {"header", 'H', 0, N_("Read header from file"), 0, ARG_TYPE_STRING},
> +    {"protector", 'k', GRUB_ARG_OPTION_REPEATABLE,
> +     N_("Unlock volume(s) using key protector(s)."), 0, ARG_TYPE_STRING},
>      {0, 0, 0, 0, 0, 0}
>    };
>  
> @@ -1060,7 +1064,8 @@ grub_cryptodisk_scan_device_real (const char *name,
>  {
>    grub_err_t ret = GRUB_ERR_NONE;
>    grub_cryptodisk_t dev;
> -  grub_cryptodisk_dev_t cr;
> +  grub_cryptodisk_dev_t cr, crd = NULL;
> +  int i;
>    struct cryptodisk_read_hook_ctx read_hook_data = {0};
>    int askpass = 0;
>    char *part = NULL;
> @@ -1113,41 +1118,112 @@ grub_cryptodisk_scan_device_real (const char *name,
>        goto error_no_close;
>      if (!dev)
>        continue;
> +    crd = cr;
> +  }
>  
> -    if (!cargs->key_len)
> -      {
> -	/* Get the passphrase from the user, if no key data. */
> -	askpass = 1;
> -	part = grub_partition_get_name (source->partition);
> -	grub_printf_ (N_("Enter passphrase for %s%s%s (%s): "), source->name,
> -		     source->partition != NULL ? "," : "",
> -		     part != NULL ? part : N_("UNKNOWN"),
> -		     dev->uuid);
> -	grub_free (part);
> -
> -	cargs->key_data = grub_malloc (GRUB_CRYPTODISK_MAX_PASSPHRASE);
> -	if (cargs->key_data == NULL)
> -	  goto error_no_close;
> -
> -	if (!grub_password_get ((char *) cargs->key_data, GRUB_CRYPTODISK_MAX_PASSPHRASE))
> -	  {
> -	    grub_error (GRUB_ERR_BAD_ARGUMENT, "passphrase not supplied");
> -	    goto error;
> -	  }
> -	cargs->key_len = grub_strlen ((char *) cargs->key_data);
> -      }
> +  if (!dev)
> +    {
> +      grub_error (GRUB_ERR_BAD_MODULE,
> +                  "no cryptodisk module can handle this device");
> +      goto error_no_close;
> +    }
>  
> -    ret = cr->recover_key (source, dev, cargs);
> -    if (ret != GRUB_ERR_NONE)
> -      goto error;
> +  if (cargs->protectors)
> +    {
> +      for (i = 0; cargs->protectors[i]; i++)
> +        {
> +          if (cargs->key_cache[i].invalid)
> +            continue;
> +
> +          if (!cargs->key_cache[i].key)
> +            {
> +              ret = grub_key_protector_recover_key (cargs->protectors[i],
> +                                                    &cargs->key_cache[i].key,
> +                                                    &cargs->key_cache[i].key_len);
> +              if (ret)
> +                {
> +                  if (grub_errno)
> +                    {
> +                      grub_print_error ();
> +                      grub_errno = GRUB_ERR_NONE;
> +                    }
> +
> +                  grub_dprintf ("cryptodisk",
> +                                "failed to recover a key from key protector "
> +                                "%s, will not try it again for any other "
> +                                "disks, if any, during this invocation of "
> +                                "cryptomount\n",
> +                                cargs->protectors[i]);
> +
> +                  cargs->key_cache[i].invalid = 1;
> +                  continue;
> +                }
> +            }
> +
> +          cargs->key_data = cargs->key_cache[i].key;
> +          cargs->key_len = cargs->key_cache[i].key_len;
> +
> +          ret = crd->recover_key (source, dev, cargs);
> +          if (ret)
> +            {
> +              part = grub_partition_get_name (source->partition);
> +              grub_dprintf ("cryptodisk",
> +                            "recovered a key from key protector %s but it "
> +                            "failed to unlock %s%s%s (%s)\n",
> +                             cargs->protectors[i], source->name,
> +                             source->partition != NULL ? "," : "",
> +                             part != NULL ? part : N_("UNKNOWN"), dev->uuid);
> +               grub_free (part);
> +               continue;
> +            }
> +         else
> +           {
> +             ret = grub_cryptodisk_insert (dev, name, source);
> +             if (ret != GRUB_ERR_NONE)
> +               goto error;
> +             goto cleanup;
> +           }
> +        }
>  
> -    ret = grub_cryptodisk_insert (dev, name, source);
> -    if (ret != GRUB_ERR_NONE)
> +      part = grub_partition_get_name (source->partition);
> +      grub_error (GRUB_ERR_ACCESS_DENIED,
> +                  N_("no key protector provided a usable key for %s%s%s (%s)"),
> +                  source->name, source->partition != NULL ? "," : "",
> +                  part != NULL ? part : N_("UNKNOWN"), dev->uuid);
> +      grub_free (part);
>        goto error;
> +    }
> +
> +  if (!cargs->key_len)
> +    {
> +      /* Get the passphrase from the user, if no key data. */
> +      askpass = 1;
> +      part = grub_partition_get_name (source->partition);
> +      grub_printf_ (N_("Enter passphrase for %s%s%s (%s): "), source->name,
> +                    source->partition != NULL ? "," : "",
> +                    part != NULL ? part : N_("UNKNOWN"), dev->uuid);
> +      grub_free (part);
> +
> +      cargs->key_data = grub_malloc (GRUB_CRYPTODISK_MAX_PASSPHRASE);
> +      if (cargs->key_data == NULL)
> +        goto error;
> +
> +      if (!grub_password_get ((char *) cargs->key_data, GRUB_CRYPTODISK_MAX_PASSPHRASE))
> +        {
> +          grub_error (GRUB_ERR_BAD_ARGUMENT, "passphrase not supplied");
> +          goto error;
> +        }
> +      cargs->key_len = grub_strlen ((char *) cargs->key_data);
> +    }
> +
> +  ret = crd->recover_key (source, dev, cargs);
> +  if (ret != GRUB_ERR_NONE)
> +    goto error;
> +
> +  ret = grub_cryptodisk_insert (dev, name, source);
> +  if (ret != GRUB_ERR_NONE)
> +    goto error;
>  
> -    goto cleanup;
> -  }
> -  grub_error (GRUB_ERR_BAD_MODULE, "no cryptodisk module can handle this device");
>    goto cleanup;
>  
>   error:
> @@ -1258,6 +1334,20 @@ grub_cryptodisk_scan_device (const char *name,
>    return ret;
>  }
>  
> +static void
> +grub_cryptodisk_clear_key_cache (struct grub_cryptomount_args *cargs)
> +{
> +  int i;
> +
> +  if (!cargs->key_cache)
> +    return;
> +
> +  for (i = 0; cargs->protectors[i]; i++)
> +    grub_free (cargs->key_cache[i].key);
> +
> +  grub_free (cargs->key_cache);
> +}
> +
>  static grub_err_t
>  grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)
>  {
> @@ -1270,6 +1360,10 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)
>    if (grub_cryptodisk_list == NULL)
>      return grub_error (GRUB_ERR_BAD_MODULE, "no cryptodisk modules loaded");
>  
> +  if (state[OPTION_PASSWORD].set && state[OPTION_PROTECTOR].set) /* password and key protector */
> +    return grub_error (GRUB_ERR_BAD_ARGUMENT,
> +                       "a password and a key protector cannot both be set");
> +
>    if (state[OPTION_PASSWORD].set) /* password */
>      {
>        cargs.key_data = (grub_uint8_t *) state[OPTION_PASSWORD].arg;
> @@ -1362,6 +1456,15 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)
>  	return grub_errno;
>      }
>  
> +  if (state[OPTION_PROTECTOR].set) /* key protector(s) */
> +    {
> +      cargs.key_cache = grub_zalloc (state[OPTION_PROTECTOR].set * sizeof (*cargs.key_cache));
> +      if (!cargs.key_cache)
> +        return grub_error (GRUB_ERR_OUT_OF_MEMORY,
> +                           "no memory for key protector key cache");
> +      cargs.protectors = state[OPTION_PROTECTOR].args;
> +    }
> +
>    if (state[OPTION_UUID].set) /* uuid */
>      {
>        int found_uuid;
> @@ -1370,6 +1473,7 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)
>        dev = grub_cryptodisk_get_by_uuid (args[0]);
>        if (dev)
>  	{
> +          grub_cryptodisk_clear_key_cache (&cargs);
>  	  grub_dprintf ("cryptodisk",
>  			"already mounted as crypto%lu\n", dev->id);
>  	  return GRUB_ERR_NONE;
> @@ -1378,6 +1482,7 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)
>        cargs.check_boot = state[OPTION_BOOT].set;
>        cargs.search_uuid = args[0];
>        found_uuid = grub_device_iterate (&grub_cryptodisk_scan_device, &cargs);
> +      grub_cryptodisk_clear_key_cache (&cargs);
>  
>        if (found_uuid)
>  	return GRUB_ERR_NONE;
> @@ -1397,6 +1502,7 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)
>      {
>        cargs.check_boot = state[OPTION_BOOT].set;
>        grub_device_iterate (&grub_cryptodisk_scan_device, &cargs);
> +      grub_cryptodisk_clear_key_cache (&cargs);
>        return GRUB_ERR_NONE;
>      }
>    else
> @@ -1420,6 +1526,7 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)
>        disk = grub_disk_open (diskname);
>        if (!disk)
>  	{
> +          grub_cryptodisk_clear_key_cache (&cargs);
>  	  if (disklast)
>  	    *disklast = ')';
>  	  return grub_errno;
> @@ -1430,12 +1537,14 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)
>  	{
>  	  grub_dprintf ("cryptodisk", "already mounted as crypto%lu\n", dev->id);
>  	  grub_disk_close (disk);
> +          grub_cryptodisk_clear_key_cache (&cargs);
>  	  if (disklast)
>  	    *disklast = ')';
>  	  return GRUB_ERR_NONE;
>  	}
>  
>        dev = grub_cryptodisk_scan_device_real (diskname, disk, &cargs);
> +      grub_cryptodisk_clear_key_cache (&cargs);
>  
>        grub_disk_close (disk);
>        if (disklast)
> @@ -1576,7 +1685,7 @@ GRUB_MOD_INIT (cryptodisk)
>    cmd = grub_register_extcmd ("cryptomount", grub_cmd_cryptomount, 0,
>  			      N_("[ [-p password] | [-k keyfile"
>  				 " [-O keyoffset] [-S keysize] ] ] [-H file]"
> -				 " <SOURCE|-u UUID|-a|-b>"),
> +				 " [-k protector [-k protector ...]] <SOURCE|-u UUID|-a|-b>"),
>  			      N_("Mount a crypto device."), options);
>    grub_procfs_register ("luks_script", &luks_script);
>  }
> diff --git a/include/grub/cryptodisk.h b/include/grub/cryptodisk.h
> index d94df68b6..ce18df883 100644
> --- a/include/grub/cryptodisk.h
> +++ b/include/grub/cryptodisk.h
> @@ -70,6 +70,16 @@ typedef gcry_err_code_t
>  (*grub_cryptodisk_rekey_func_t) (struct grub_cryptodisk *dev,
>  				 grub_uint64_t zoneno);
>  
> +struct grub_cryptomount_cached_key
> +{
> +  grub_uint8_t *key;
> +  grub_size_t key_len;
> +
> +  /* The key protector associated with this cache entry failed, so avoid it
> +   * even if the cached entry (an instance of this structure) is empty. */
> +  int invalid;
> +};
> +
>  struct grub_cryptomount_args
>  {
>    /* scan: Flag to indicate that only bootable volumes should be decrypted */
> @@ -81,6 +91,10 @@ struct grub_cryptomount_args
>    /* recover_key: Length of key_data */
>    grub_size_t key_len;
>    grub_file_t hdr_file;
> +  /* recover_key: Names of the key protectors to use (NULL-terminated) */
> +  char **protectors;
> +  /* recover_key: Key cache to avoid invoking the same key protector twice */
> +  struct grub_cryptomount_cached_key *key_cache;
>  };
>  typedef struct grub_cryptomount_args *grub_cryptomount_args_t;
>  
> -- 
> 2.35.3
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

