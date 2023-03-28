Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ph4sQ-000342-NC
	for mharc-grub-devel@gnu.org; Tue, 28 Mar 2023 04:40:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <MChang@suse.com>) id 1ph4sO-00033k-8k
 for grub-devel@gnu.org; Tue, 28 Mar 2023 04:40:20 -0400
Received: from mail-am0eur02on20611.outbound.protection.outlook.com
 ([2a01:111:f400:fe13::611]
 helo=EUR02-AM0-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <MChang@suse.com>) id 1ph4sH-0005km-Gb
 for grub-devel@gnu.org; Tue, 28 Mar 2023 04:40:15 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=V7oEtjOB561gKYeqNMUt4UjPMbup4CLAoip30nRogRmWtpxULl3BF9S9qiFx6GtgPQU17uLQvHtrabtwtOaN+VS5NfiUvyw0HKCUCFPSN3A3cvFA9fVS3L6WvkPb2/UHbMTwBeNV5Yw0p3uzpIoOwAY63lY2s+N4YthJiDh+aQQfsyxgfpkOuKeeEMctKhU7kc0GaFH+ccuX97LUpd9FBM0LF5bPFUUUPkpagonk3KdtXFkwhf1Mcq+G8hdckDWLYOeqGGsiX/Ja9kTBBJfkHGhoqRRN1OzQmo64iP9dtG6dU1gNV5XzNO0zqG4yOb1zr9d8QzUSTWP3PbWVr4SOsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=X92jAw5lUPPJHGNtdRfduB41H8cs74RCSfp8gnD0RQ4=;
 b=EgN2tu8tvnMTZWtf7ejpEmMtEA35PQGO4LgTgFq/sCLauNGYiMDlE+P3t1guPwZ4uk4AeuZ4UEOkz+ppXeQAhGYPozqX0oE0XmWVr5Ep+KtaG4FLy58bG1DhmFPr3N1V7L2EODOrFRDWznaTOv7jupI0FuezO1K21l9brIArngTV3PZ7KozvyJH1rhQRyBxDD4Obm4v0Hw16XkOuA8isZTRgaprHzzBYBYgzxIu5L4gTC7O2ib5AWbYfptFT0V7TpEP7RHr1eyG4GcqDXaABuhOY+vp7rrDGn5T2IQg+3NPIE2oFkfLbUGlCyxoXA8pkLhZsPZJzH8gH0oyuRsIJxA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=X92jAw5lUPPJHGNtdRfduB41H8cs74RCSfp8gnD0RQ4=;
 b=u5GClgTlNBgiQsen3DAV709W/CK/4h0b2hrwI0MQ6n3d0k6rGwhEmh2LvvIivZniQTI9xDu4OlzcxEJ+aNzB+DKKNZTitX+yzkGR6vNwzx6vHcPu01hxt2T9efHK9TdUg6Wp4wGJ4eA3tTpAZ83RWd3a5/wfG0zOUM1D1aF9NxF963ZXaSlwWjf+Kt+qDPUFpJvJ4OkbTDCPDE7JYCu1zexnfTplu+ezYqgA9AfBevgpq17XDhvMJfaQhQdLKkWvezL98r4d54qGMtF0v8CyvX4QV4u37Qc/C9v00kvHq1jrt+B7YJYSPX7B36Dq4p9P+1nFbD4wqOIb5odPPOkgwg==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DU2PR04MB9081.eurprd04.prod.outlook.com (2603:10a6:10:2f0::13)
 by PAXPR04MB8489.eurprd04.prod.outlook.com (2603:10a6:102:1dd::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6222.33; Tue, 28 Mar
 2023 08:35:05 +0000
Received: from DU2PR04MB9081.eurprd04.prod.outlook.com
 ([fe80::f24e:f7d1:14f:b945]) by DU2PR04MB9081.eurprd04.prod.outlook.com
 ([fe80::f24e:f7d1:14f:b945%4]) with mapi id 15.20.6222.030; Tue, 28 Mar 2023
 08:35:05 +0000
Date: Tue, 28 Mar 2023 16:34:56 +0800
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: meghanaprakash@in.ibm.com, avnish@linux.vnet.ibm.com,
 brking@linux.vnet.ibm.com, mamatha4@linux.vnet.ibm.com,
 mchauras@linux.vnet.ibm.com
Subject: Re: [PATCH] ieee1275/ofdisk: retry on open and read failure
Message-ID: <20230328083456.rxspg42vvmdfp6lh@lore>
References: <20230328053001.90411-1-mchauras@linux.vnet.ibm.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230328053001.90411-1-mchauras@linux.vnet.ibm.com>
X-ClientProxiedBy: KU1PR03CA0038.apcprd03.prod.outlook.com
 (2603:1096:802:19::26) To DU2PR04MB9081.eurprd04.prod.outlook.com
 (2603:10a6:10:2f0::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DU2PR04MB9081:EE_|PAXPR04MB8489:EE_
X-MS-Office365-Filtering-Correlation-Id: c84ef89e-6da9-4e88-b970-08db2f675460
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: PBesX/RgJ1fOme6KougwB0d6Yyd5g9qMhqW+fdovNA8MaZCMH8jFUuodi755iHCH+WDNf+6JxQtUg3F13FKLeKw8sx9D3IUyDzh0WZPhOlwLvVIXYefTH0jseSYgvEKIQUL1CfWVMIXU8yK6ENF0fcSozjb+vkGiDqT6Tmi1gMeoEMSyfddpTncHKyXheWqJXm2e17B3N9SxWA8vytUpXXmfyAH9dHPngpREm9ZysQL9C6Hko1ftK2R2O0brLuqYnH3PGGoR3e2RVtIWG1FGT6VJUkY1yq88YTiaq2eWx3YyqUhmLePy0n6Vgg73olvGzuSkRXUGz3vuP4Ons5quW5BkPkOA048n0DoOPIsYTZibalywQpGoHYAGEH+GMM7Pln040Oj4aLVaoh8f6hMSAg2VxzM+YKqszlE6P7W2IN8Caq8xRtcmAmmYnsfP4VtXyo5VdxcYoABe7WYHVjrmKOk5kTIoL68Auiu3/1SGr3sFQ8J9VLcZiEfeCDBRPG1IzJILxnKQfl/KSa4jQeXyQYZ3PeCPB/z0YP6Nyc3p9gtnNZpbsovCLx3QOE67LuB62CxFdjTA57+U17TisN3jI9/jZryxjv8tsyTQNBSh5S759uZOrwbn+l7Li/6cMMV2sMMKz/EvkMa8AgQUpyq7/Q==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DU2PR04MB9081.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230028)(7916004)(136003)(396003)(39860400002)(346002)(376002)(366004)(451199021)(9686003)(6512007)(6506007)(6666004)(1076003)(6486002)(966005)(86362001)(186003)(316002)(478600001)(66556008)(66476007)(8676002)(66946007)(41300700001)(4326008)(6916009)(8936002)(5660300002)(38100700002)(33716001)(83380400001)(2906002)(216453001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?xyE3EtdJWpScRXxlip4ktCpeI7eGD/YioieXQe2C4qCngTRxnepmigv2pfG/?=
 =?us-ascii?Q?oHF7L/H5dWSCA/W17cMUGZCaYpkkAadsFRaZE91Qe0dFTXr2zevTGsDKbiEn?=
 =?us-ascii?Q?t1oNG1V92Xv8BLUxic0jR2bS6+s3EA6FtJuCWyUFvWar4O4Yhlh49Uu5/op0?=
 =?us-ascii?Q?DoWVWvnhRBqmuVbPxvF9yqFbFCb1rEpZyxO6bcBcemPxwIE8Uo8zu+2BagJ5?=
 =?us-ascii?Q?FU5TRmG8YDKO/6xMkBZiebVbBVPppmvKqysGKWMF/ufh6NqsYa/8Ue4PL3B/?=
 =?us-ascii?Q?izCJ+iIQMn/5+B7DD02JxoAwcGu/jp8Nl3vnwuPdYOm9k746b2IWddeZ4cWb?=
 =?us-ascii?Q?JWkXGgwwjFNQhNaQEIgO1ZIEBa7cac4yzFF6RBAHJEXtcHk2WD7y2b7BFdn7?=
 =?us-ascii?Q?5ejmJ/708dZwSB/S2+W0wplezidfQYyYi+7bSClK9Bg/lN8XGvQDLzM6MVv4?=
 =?us-ascii?Q?4lJdz9jXEfawNaTh1d8ifK/oa4VK8Agow4YkFUAQVfGv3G10YVES3mbVDgrh?=
 =?us-ascii?Q?FAgDThgohjYsoqwNc/8bU1olw2o+RiYdcQMhYx7eGuwO/j/03MkV8IbbU3wN?=
 =?us-ascii?Q?309YGqYSJI1Bi4f/SHmHp05qCfGtRZbCB/qywoDWOdtmjxAFBef7RMnAbCNU?=
 =?us-ascii?Q?rM6Mcoc2gePdQvKdrRx4BmgvBXiC79wYU3WPqv2zBe7J1h7DaKr1szg+c3dy?=
 =?us-ascii?Q?V396Zc7YucfkwnqTwEOp5qFxcWTc50APBRaGi9OA1U0Nrk/l1E3ZTab73Ucd?=
 =?us-ascii?Q?SLwY7rLRA//wcqFu2+nI1Y7KCKWwGn+y0z27tJqhxkBF7Kn3yn8/Pb2oVu+X?=
 =?us-ascii?Q?B6hmpSgjQiYnU+eDqms12W9dbZiVhG0dEkla4RHQL2UZrRJonJDZ3gMVwto1?=
 =?us-ascii?Q?22JRkUPEWJYiZb3ZJvnWGd/7ss7h/S9az+ucW+995ap3V9TDLh/JtFXmCpFc?=
 =?us-ascii?Q?oUTTX9hk34dvSY9ES6H7QjQAvoNWu1vFJyi8+LgH5KZl9OCGYVLtOrRx+NnI?=
 =?us-ascii?Q?ZudYyoAhExgG4JkzgvnEjxXQwhnZVsS7db8xRNNbpL9QvniWSavF2Df3pcos?=
 =?us-ascii?Q?CVejSn+dI65StXEwkhb2CXYB+lvaOACSs5wBeo0HKtiy0RWXlVfEiR49uotD?=
 =?us-ascii?Q?jXk8vymmRupMY8+0ofjHlr3BPjJend9k5kNg0FTgF3viwuqwY1GGvoZgdAIp?=
 =?us-ascii?Q?4224xjxfaBrltbrulG52d+zd+ATbi9didv7+qlctqDkZqZeH3JrAJzAfVM7/?=
 =?us-ascii?Q?rhHsZ9tI6VphYovawb1hAWOHZMUdptZgdqjZwDHp6Yhx3UMZCy/meRNvbh/G?=
 =?us-ascii?Q?okhgaMDfSXOT+N2c9ZpN7wdj3oOzkziH8KBFK+ulQo2gwwZwZNJirAheiEal?=
 =?us-ascii?Q?aofJ9VQ/mc4JGi9xWASR/TbdMjxnwFFg89bHyMkx7PYb4QQL1PPhi3YiAA+H?=
 =?us-ascii?Q?cqdoMlajlYGjca8L5ioeTUiP1BFW7fPgM8aknXgDSt+l2CSoSNK4r1ZraWxT?=
 =?us-ascii?Q?9PcdSuSzG9O5I1Rd8geLzJRLdA7GU+5EL+GUE5CPfeFUj5NkHAoDllQ5CpbW?=
 =?us-ascii?Q?D+Ck9lZnmRnKsU8Sqa0mhcIY/udds6MzReIHc74kUeiavqMYd0TXdI1O6Kn1?=
 =?us-ascii?Q?vC9BsmqZ/t7k66/o3c945HU6iEOwELIPr3t/tLJuld96?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c84ef89e-6da9-4e88-b970-08db2f675460
X-MS-Exchange-CrossTenant-AuthSource: DU2PR04MB9081.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Mar 2023 08:35:04.9589 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5Z6efQq4CH0GnJe7Pv7bMrzVvyrwL03JvhXcBSJ0mwInZCvrV4Pw5ad0uGyda1pr
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8489
Received-SPF: pass client-ip=2a01:111:f400:fe13::611;
 envelope-from=MChang@suse.com;
 helo=EUR02-AM0-obe.outbound.protection.outlook.com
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
X-List-Received-Date: Tue, 28 Mar 2023 08:40:20 -0000

On Tue, Mar 28, 2023 at 11:00:01AM +0530, Mukesh Kumar Chaurasiya wrote:
> Sometimes, when booting from a very busy SAN, the access to the
> disk can fail and then grub will eventually drop to grub prompt.
> This scenario is more frequent when deploying many machines at
> the same time using the same SAN.
> This patch aims to force the ofdisk module to retry the open or
> read function after it fails. We use MAX_RETRIES to specify the
> amount of times it will try to access the disk before it
> definitely fails.

To clarify this is a continuation of previous patch [1]. Obviously the
count of retries, MAX_RETRIES, has been replaced by a timeout,
RETRY_DEFAULT_TIMEOUT, which is 15000 milliseconds or fifteen seconds.
It appears that the description was not updated accordingly and needs to
be amended.

[1] https://www.mail-archive.com/grub-devel@gnu.org/msg32174.html

Thanks,
Michael

> 
> Signed-off-by: Mukesh Kumar Chaurasiya <mchauras@linux.vnet.ibm.com>
> ---
>  grub-core/disk/ieee1275/ofdisk.c | 65 +++++++++++++++++++++++++++++++-
>  1 file changed, 63 insertions(+), 2 deletions(-)
> 
> diff --git a/grub-core/disk/ieee1275/ofdisk.c b/grub-core/disk/ieee1275/ofdisk.c
> index c6cba0c8a..f4183a531 100644
> --- a/grub-core/disk/ieee1275/ofdisk.c
> +++ b/grub-core/disk/ieee1275/ofdisk.c
> @@ -24,6 +24,9 @@
>  #include <grub/ieee1275/ofdisk.h>
>  #include <grub/i18n.h>
>  #include <grub/time.h>
> +#include <grub/env.h>
> +
> +#define RETRY_DEFAULT_TIMEOUT 15000
>  
>  static char *last_devpath;
>  static grub_ieee1275_ihandle_t last_ihandle;
> @@ -452,7 +455,7 @@ compute_dev_path (const char *name)
>  }
>  
>  static grub_err_t
> -grub_ofdisk_open (const char *name, grub_disk_t disk)
> +grub_ofdisk_open_real (const char *name, grub_disk_t disk)
>  {
>    grub_ieee1275_phandle_t dev;
>    char *devpath;
> @@ -525,6 +528,41 @@ grub_ofdisk_open (const char *name, grub_disk_t disk)
>    return 0;
>  }
>  
> +static grub_uint64_t
> +grub_ofdisk_disk_timeout(void)
> +{
> +   if(grub_env_get("ofdisk_retry_timeout") != NULL)
> +     {
> +	grub_uint64_t retry = grub_strtoul(grub_env_get("ofdisk_retry_timeout"), 0, 10);
> +	if(retry)
> +	  return retry;
> +     }
> +
> +   return RETRY_DEFAULT_TIMEOUT;
> +}
> +
> +static grub_err_t
> +grub_ofdisk_open (const char *name, grub_disk_t disk)
> +{
> +  grub_err_t err;
> +  grub_uint64_t timeout = grub_get_time_ms () + grub_ofdisk_disk_timeout();
> +
> + retry:
> +  err = grub_ofdisk_open_real (name, disk);
> +
> +  if (err == GRUB_ERR_UNKNOWN_DEVICE)
> +    {
> +      if (grub_get_time_ms () < timeout)
> +        {
> +          grub_dprintf ("ofdisk","Failed to open disk %s. Retrying...\n", name);
> +          grub_errno = GRUB_ERR_NONE;
> +          goto retry;
> +	}
> +    }
> +
> +  return err;
> +}
> +
>  static void
>  grub_ofdisk_close (grub_disk_t disk)
>  {
> @@ -568,7 +606,7 @@ grub_ofdisk_prepare (grub_disk_t disk, grub_disk_addr_t sector)
>  }
>  
>  static grub_err_t
> -grub_ofdisk_read (grub_disk_t disk, grub_disk_addr_t sector,
> +grub_ofdisk_read_real (grub_disk_t disk, grub_disk_addr_t sector,
>  		  grub_size_t size, char *buf)
>  {
>    grub_err_t err;
> @@ -587,6 +625,29 @@ grub_ofdisk_read (grub_disk_t disk, grub_disk_addr_t sector,
>    return 0;
>  }
>  
> +static grub_err_t
> +grub_ofdisk_read (grub_disk_t disk, grub_disk_addr_t sector,
> +		  grub_size_t size, char *buf)
> +{
> +  grub_err_t err;
> +  grub_uint64_t timeout = grub_get_time_ms () + grub_ofdisk_disk_timeout();
> +
> + retry:
> +  err = grub_ofdisk_read_real (disk, sector, size, buf);
> +
> +  if (err == GRUB_ERR_READ_ERROR)
> +    {
> +      if (grub_get_time_ms () < timeout)
> +        {
> +          grub_dprintf ("ofdisk","Failed to read disk %s. Retrying...\n", (char*)disk->data);
> +          grub_errno = GRUB_ERR_NONE;
> +          goto retry;
> +	}
> +    }
> +
> +  return err;
> +}
> +
>  static grub_err_t
>  grub_ofdisk_write (grub_disk_t disk, grub_disk_addr_t sector,
>  		   grub_size_t size, const char *buf)
> -- 
> 2.31.1
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

