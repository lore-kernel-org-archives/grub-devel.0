Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mLyeA-0001U4-1x
	for mharc-grub-devel@gnu.org; Thu, 02 Sep 2021 22:09:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:52640)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1mLye8-0001Tw-00
 for grub-devel@gnu.org; Thu, 02 Sep 2021 22:09:36 -0400
Received: from de-smtp-delivery-102.mimecast.com ([194.104.111.102]:46859)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1mLye4-0004Gm-I9
 for grub-devel@gnu.org; Thu, 02 Sep 2021 22:09:35 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com;
 s=mimecast20200619; t=1630634970;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=i555LkUkkKguzVU+aTwIfVdaApTbvdiwCNrSNOGLSwc=;
 b=JOMntnhm9ugcjp8Q07lypPilxC69QFYUCIYSxxGmN0fuTwtujPzmQEqJCahUbIzprvElUA
 nX91/E8pOQqPosvaxNiGeQ46zEDajLQr4RG6RTm1E8RxmtY9oNpDLS9fuWBFO9AlyF0Wl/
 VgIA0J3gdpdti8ZF4lYYtHSE2xdTB/I=
Received: from EUR05-DB8-obe.outbound.protection.outlook.com
 (mail-db8eur05lp2112.outbound.protection.outlook.com [104.47.17.112])
 (Using TLS) by relay.mimecast.com with ESMTP id
 de-mta-8-lyU2AU0cOM--y347YyzoNA-1; Fri, 03 Sep 2021 04:09:28 +0200
X-MC-Unique: lyU2AU0cOM--y347YyzoNA-1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=clHCl/sogr/C6Zs3AOQEERQKcywRKKE6GdB6KnwHbjRAa3kzhHF7FOE36h1dWF3DXP0ZlhU0R6KHFLQEvIzxJnXN3SZXQe5kwSHfHQwgja4zksA3Gsg7QDFLf8VG340+ye0Al7b+WwJPqiZNTgQFtqTPWCmKSruE+XEq1A3Bo0bMM4HQAEWeHtJIyofj7UfZzQ8DEK31qdaEaF7bO59poGIZ2HP2dqa3fGQraMSoqsRpdm0blrhOBJxnwFe7eNa1L2XoOGPR1zrpnXWapU8bhzomv7UmvTetJUoEbnBmUcZ1cphk5MPud+5Ipl1lv6kPTKAdQdrTg5FbYrtG/thaSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version; 
 bh=i555LkUkkKguzVU+aTwIfVdaApTbvdiwCNrSNOGLSwc=;
 b=SupqETr53VaBB86pxxalqJBGQZ1E/8oH9L6+COlPZ/ydysb6lW8pzC4Z58TQpmy6Vya5yK6SHrRJYO0O6TJeHQabg5h3wkMS5OnSavhgJoHxdzSqMK7KZD9sttMhT+tkWnS04eWxhF5l6+AL93YKZZ5AkId9FWoTW364ipbXGMOhzXnUBzAfg0U7adgM2mjNRHdVMfrCl9Q5jgc9zpx/+UrTJDJ2lPYWu6XbODtdfnGuOoJu2ShHCe4fZIhrmz40KFzV7bYBWEvsuNZcvPnh0yx2YQEMhHmgo1R5/ehUcumYd4POVEXykfdWDrrUGy7kv2MGmfPSJabh0tiPh25RJQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=suse.com;
Received: from DU2PR04MB8648.eurprd04.prod.outlook.com (2603:10a6:10:2df::21)
 by DU2PR04MB8935.eurprd04.prod.outlook.com (2603:10a6:10:2e2::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4478.19; Fri, 3 Sep
 2021 02:09:26 +0000
Received: from DU2PR04MB8648.eurprd04.prod.outlook.com
 ([fe80::5586:d75d:b656:b85]) by DU2PR04MB8648.eurprd04.prod.outlook.com
 ([fe80::5586:d75d:b656:b85%7]) with mapi id 15.20.4478.021; Fri, 3 Sep 2021
 02:09:26 +0000
Date: Fri, 3 Sep 2021 10:09:20 +0800
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: dkiper@net-space.pl, daniel.kiper@oracle.com,
 alexander.burmashev@oracle.com, phcoder@gmail.com,
 Erwan Velu <e.velu@criteo.com>, Arthur Mesh <amesh@juniper.net>
Subject: Re: [PATCH v2] kern/efi: Adding efi-watchdog command
Message-ID: <20210903020920.GA10996@mazu>
References: <20210902165035.1986540-1-e.velu@criteo.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210902165035.1986540-1-e.velu@criteo.com>
User-Agent: Mutt/1.10.1 (2018-07-13)
X-ClientProxiedBy: HK2PR03CA0044.apcprd03.prod.outlook.com
 (2603:1096:202:17::14) To DU2PR04MB8648.eurprd04.prod.outlook.com
 (2603:10a6:10:2df::21)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from localhost (2001:b011:30d0:1e12:6600:6aff:fe77:a7be) by
 HK2PR03CA0044.apcprd03.prod.outlook.com (2603:1096:202:17::14) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4500.6 via Frontend Transport; Fri, 3 Sep 2021 02:09:26 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 1514f702-8581-4931-fa47-08d96e7fdb2b
X-MS-TrafficTypeDiagnostic: DU2PR04MB8935:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <DU2PR04MB893553C9C763581C2D7DFFE7ABCF9@DU2PR04MB8935.eurprd04.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:4714;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: bo208bzgjZuS+zzNIWMQvMtWSrEOcYIkagpziLDS9SWNFz7Pj+Ntoy2E2b8Z8dlhLZ/yELzMtmG4jtj/iuSy0LJ08e7ylx6qlBUlU8Piysz8Xpl/ApimX5rChnFLgsWF+vw8qRCUwnPoBaP3wcclvsbIxs8DfHxg1Yly5RN6WMBu/nF0QSc2Quwt4fBhZrazQqroEuhl3Gk1wnJLkI9Ke6E5NS4mu1Jl+GKMFdjs69G0uTSdCpDjyF3/Gj8P+5RWFyqIAo9lVSEYJHtPysVWrH4AOeaIlyoNXXBlOGO9hXm8/0heJeEGTW510l79b7buRSNlA5qfMyUK8mIcf/7FTTHE2bVirgznft7O79uwsDYsbDLuQZMLKg/nJ/o5ell8Aj0rvw1uRTBmQW+rISVU1SCN9MNDcpzEhjIdRTGThzMY3pcr5E2PMxEnLAC5nyiRvy1TcICwM7Al89ZDxsEUYxHFzwPks7zJk9q72z0UH1QJxNwaJTwgJ74bMypYF6XNFpyzFM0sELVF7rVed2jxawcY5K2bvlhCylXnEkhXMmJT1dKEvwixV3r9JWPZatNDEy0sLBimJbKg6ee6ioCYCYK8kd+4B1Vj0KqV+kxkGx9kpdihah2vbL/iPZ3RNXo36DzBqBdNBatrS6mPCsT1INTiG5Xb37GUyVHdiwm8x6XKhInzubpzQcGkYOdSqnAi+8YA53Vmw6QVAjB5j4rs1O1NcsIDjhXeTrZnhPok+FfcDwEvcwnzAsKMPdT2P558Hd8X6DDiRuwZIndzJziCAw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DU2PR04MB8648.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(7916004)(346002)(39860400002)(366004)(136003)(376002)(396003)(83380400001)(2906002)(33656002)(6666004)(33716001)(54906003)(6486002)(186003)(316002)(966005)(8676002)(478600001)(38100700002)(1076003)(30864003)(66946007)(66476007)(5660300002)(66556008)(4326008)(6916009)(86362001)(8936002)(9686003)(6496006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?BoDR4RDM9sRkktLTb5s6Dh2yy2uliAVJssh8txg2ojgZJWKDYttyhv6SpkJ2?=
 =?us-ascii?Q?3nxZV14E5fWFRt+xtiW8SFogXrhaT+bTY2rQMZP614skVV3KvvPSthFonlou?=
 =?us-ascii?Q?/3TEr0XLD3YK34dKJlN56oaglqfsD04ocGyl/QgYwakHUnk/KE7lexAFaog9?=
 =?us-ascii?Q?Pdv18nBUwaqrPZjfvSe742mW1LbjwBl464ZDbVgRYMUeIAsnSSLfmhfBfMw9?=
 =?us-ascii?Q?du8iAjOi9ZYS1KQBMagQjf/SYXfKWdfsDN/KRgjH6mzPU+3yiRJ6kqx2W3C3?=
 =?us-ascii?Q?FIxTuzzTkVnEsDDNNV37kkza5UtjGCmrYdNHc6efavqbHQJsisD7Kr0UGlID?=
 =?us-ascii?Q?SlO/AADDaNrkqwNLlVUCy1FsMuKuFYFamgi6aqbg32sQPknVWeUoieIDYhJV?=
 =?us-ascii?Q?1U5RMxYUmgvjix5kkZk0QpJdQtQCulmNbRao2KdLuBmBlcBpQu4+phkDzeQt?=
 =?us-ascii?Q?1qjjC23IEI8aLhloJM5/0kK+Xwgqle+pAuuO2eIEtWjw7oqDKSvmymhnaG/7?=
 =?us-ascii?Q?rs1kHsZq32Qd6+2YnnbqcxTUVjS1OGcx0WqLONnFNtTItydFFLEqAbMKAMTN?=
 =?us-ascii?Q?YNvshXM3Djta0aozyqad/ftpIZS7vg9vI+8uTQ5+47FbMFhL5nKYKmCbDQ1v?=
 =?us-ascii?Q?69ULO/mHlbUfsfDy3Qug8HCRZdHlKTY69uYv4zuuvyQE2b2kLK3EqTKrVI68?=
 =?us-ascii?Q?tRdRZrGPm02EhGo+RuhaKYL5lLVBL4GKD44VzmcyJzx0ItlFTX5ijas63ayd?=
 =?us-ascii?Q?uMKm57gXBrxza+1KUNYP2SwoI8npbRhWoUXv6Yl45hn0RAgGwaBqGrp+3/to?=
 =?us-ascii?Q?oLmgKqcko8eIkvjuN+4SGqG8n2b1+EygZL2fxVtVo93YjGKcpU44blX7F98r?=
 =?us-ascii?Q?uf9W3gozi4WKltvbo3CD76r6n5PKJ6TQiLwmanroCxOCahgSc/XoW82mXrvt?=
 =?us-ascii?Q?dG2WtMD6CfPk1LC+jwsSruGvihqoht2OH4/3NQhmaKRIwkGARjzJ8J4I/G5H?=
 =?us-ascii?Q?6intvWseyNoOSBUgyvNJA9zma2ZPqnoRdTY0xVHydReDaS/QzJbx6H9LlA3+?=
 =?us-ascii?Q?21IPyKMTC1n6hZBqi/6hJVQ1PZ3MkxNH7KJKeQHOgDHjuq9+WkJFzm1DS5Qf?=
 =?us-ascii?Q?84QU7PBBulbypLcLnD0RKS84/tpuIWqL0rqJHM+5MBIRW35ytSCG2UOfB4Wm?=
 =?us-ascii?Q?iPxaZAKYlL4JEXRXyHNOiGy4uHLqTzqG6wsPfnuIfCngx0Et3dtpcMyTkOI8?=
 =?us-ascii?Q?hQdJY7X2b+zh60qIKdcdZEfFPbvOIJdnefgLlgDAtxFr9l7037PoMmdRHF2a?=
 =?us-ascii?Q?OljeJWziHm8VXgYW8q9FUleeXlqyZokMiPMos7lkgCL/dV/mpOtJE2eyld5r?=
 =?us-ascii?Q?Mb9bBH4YdwEyBA0i0qtgiMMcqXNB?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1514f702-8581-4931-fa47-08d96e7fdb2b
X-MS-Exchange-CrossTenant-AuthSource: DU2PR04MB8648.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Sep 2021 02:09:26.8521 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4nXKu4Mxhn61vUnQy++U4Fw5OKgh8FVueV+gTl/C45sXfSPHn20ZhBaTdztXR2sW
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR04MB8935
Received-SPF: pass client-ip=194.104.111.102; envelope-from=mchang@suse.com;
 helo=de-smtp-delivery-102.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 03 Sep 2021 02:09:36 -0000

On Thu, Sep 02, 2021 at 06:50:35PM +0200, Erwan Velu wrote:
> This patch got written by Arthur Mesh from Juniper (now at Apple Sec team).
> It was extracted from https://lists.gnu.org/archive/html/grub-devel/2015-09/msg00065.html
> 
> Since this email, the this patch was :
> - rebased against the current tree
> - added a default timeout value
> - reworked to be controlled via mkimage
> - reworked to simplify the command line
> 
> This commit adds a new command efi-watchdog to manage efi watchdogs.
> 
> On server platforms, this allows GRUB to reset the host automatically
> if it wasn't able to succeed at booting in a given timeframe.
> This usually covers the following issues :
> - net boot is too slow and never ends
> - the GRUB is unable to find a proper configuration and fails
> 
> Using --efi-watchdog-timeout option at mknetdir time allow users
> controlling the default value of the timer.
> This set the watchdog behavior at the early init of GRUB meaning that
> even if grub is not able to load its configuration file,
> the watchdog will be triggered automatically.
> 
> Please note that watchdog only covers GRUB itself.
> As per the UEFI specification :
> 	The watchdog timer is only used during boot services. On successful completion of
> 	EFI_BOOT_SERVICES.ExitBootServices() the watchdog timer is disabled.
> 
> This implies this watchdog doesn't cover the the OS loading.
> If you want to cover this phase of the boot,
> an additional hardware watchdog is required (usually set in the BIOS).
> 
> On the command line, a single argument is enough to control the watchdog.
> This argument defines the timeout of the watchdog (in seconds).
> 	- If 0 > argument < 0xFFFF, the watchdog is armed with the associate timeout.
> 	- If argument is set to 0, the watchdog is disarmed.
> 
> By default GRUB disable the watchdog and so this patch.
> Therefore, this commit have no impact on the default GRUB's behavior.
> 
> This patch is used in production for month on a 50K server platform with success.
> 
> Signed-off-by: Erwan Velu <e.velu@criteo.com>
> Signed-off-by: Arthur Mesh <amesh@juniper.net>
> ---
>  docs/grub.texi              | 13 ++++++
>  grub-core/kern/efi/init.c   | 85 ++++++++++++++++++++++++++++++++++++-
>  include/grub/efi/efi.h      |  2 +
>  include/grub/kernel.h       |  3 +-
>  include/grub/util/install.h |  8 +++-
>  util/grub-install-common.c  | 12 +++++-
>  util/grub-mkimage.c         | 11 ++++-
>  util/mkimage.c              | 23 +++++++++-
>  8 files changed, 147 insertions(+), 10 deletions(-)
> 
> diff --git a/docs/grub.texi b/docs/grub.texi
> index f8b4b3b21a7f..f012e9537306 100644
> --- a/docs/grub.texi
> +++ b/docs/grub.texi
> @@ -3991,6 +3991,7 @@ you forget a command, you can run the command @command{help}
>  * distrust::                    Remove a pubkey from trusted keys
>  * drivemap::                    Map a drive to another
>  * echo::                        Display a line of text
> +* efi-watchdog::                Manipulate EFI watchdog
>  * eval::                        Evaluate agruments as GRUB commands
>  * export::                      Export an environment variable
>  * false::                       Do nothing, unsuccessfully
> @@ -4442,6 +4443,18 @@ When interpreting backslash escapes, backslash followed by any other
>  character will print that character.
>  @end deffn
>  
> +@node efi-watchdog
> +@subsection efi-watchdog
> +
> +@deffn Command efi-watchdog @var{timeout}
> +Control the EFI system's watchdog timer.
> +Only available in EFI targeted GRUB.
> +
> +When the watchdog exceed @var{timeout}, the system is reset.
> +
> +If @var{timeout} is set to 0, the watchdog is disarmed.
> +
> +@end deffn
>  
>  @node eval
>  @subsection eval
> diff --git a/grub-core/kern/efi/init.c b/grub-core/kern/efi/init.c
> index 7facacf09c7b..532e8533426e 100644
> --- a/grub-core/kern/efi/init.c
> +++ b/grub-core/kern/efi/init.c
> @@ -28,6 +28,8 @@
>  #include <grub/mm.h>
>  #include <grub/kernel.h>
>  #include <grub/stack_protector.h>
> +#include <grub/extcmd.h>
> +#include <grub/command.h>
>  
>  #ifdef GRUB_STACK_PROTECTOR
>  
> @@ -82,6 +84,82 @@ stack_protector_init (void)
>  
>  grub_addr_t grub_modbase;
>  
> +static grub_command_t cmd_list;
> +
> +
> +static grub_err_t grub_efi_set_watchdog_timer(unsigned long timeout)
> +{
> +  /* User defined code, set to BOOT (B007) for GRUB
> +  UEFI SPEC 2.6 reports :
> +    The numeric code to log on a watchdog timer timeout event.
> +    The firmware reserves codes 0x0000 to 0xFFFF.
> +    Loaders and operating systems may use other timeout codes.
> +  */
> +  grub_efi_uint64_t code = 0xB007;
> +  grub_efi_status_t status = 0;
> +
> +  if (timeout >= 0xFFFF)
> +    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("efi-watchdog: timeout must be lower than 65535"));
> +
> +  if (timeout > 0)
> +    grub_printf("grub %s: Arming EFI watchdog at %lu seconds\n", PACKAGE_VERSION, timeout);
> +  else {
> +    grub_printf("grub %s: Disarming EFI watchdog\n", PACKAGE_VERSION);
> +    code = 0;
> +  }
> +
> +  status = efi_call_4 (grub_efi_system_table->boot_services->set_watchdog_timer, timeout, code, sizeof(L"GRUB"), L"GRUB");
> +
> +  if (status != GRUB_EFI_SUCCESS)
> +    return grub_error (GRUB_ERR_BUG, N_("Unexpected UEFI SetWatchdogTimer() error"));
> +  else
> +    return GRUB_ERR_NONE;
> +}
> +
> +static grub_err_t
> +grub_cmd_efi_watchdog (grub_command_t cmd  __attribute__ ((unused)),
> +                      int argc, char **args)
> +{
> +  unsigned long timeout = 0;
> +
> +
> +  if (argc < 1)
> +    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("usage: efi-watchdog <timeout>"));
> +
> +  const char *ptr = args[0];
> +  timeout = grub_strtoul (ptr, &ptr, 0);
> +  if (grub_errno)
> +    return grub_errno;
> +
> +  return grub_efi_set_watchdog_timer(timeout);
> +}
> +
> +static void
> +grub_efi_watchdog_timer_init(void)
> +{
> +  struct grub_module_header *header;
> +  unsigned long efi_watchdog_timeout = 0;
> +
> +  FOR_MODULES (header)
> +  if (header->type == OBJ_TYPE_EFI_WATCHDOG_TIMEOUT)
> +    {
> +      char *efi_wdt_orig_addr;
> +      static char *efi_wdt_addr;
> +      static grub_off_t efi_wdt_size = 0;
> +
> +      efi_wdt_orig_addr = (char *) header + sizeof (struct grub_module_header);
> +      efi_wdt_size = header->size - sizeof (struct grub_module_header);
> +      efi_wdt_addr = grub_malloc (efi_wdt_size);
> +
> +      grub_memmove (efi_wdt_addr, efi_wdt_orig_addr, efi_wdt_size);
> +      efi_watchdog_timeout = (unsigned long) *efi_wdt_addr;
> +      break;
> +    }
> +
> +  grub_efi_set_watchdog_timer(efi_watchdog_timeout);
> +}
> +
> +
>  void
>  grub_efi_init (void)
>  {
> @@ -105,10 +183,12 @@ grub_efi_init (void)
>        grub_shim_lock_verifier_setup ();
>      }
>  
> -  efi_call_4 (grub_efi_system_table->boot_services->set_watchdog_timer,
> -	      0, 0, 0, NULL);
> +  grub_efi_watchdog_timer_init();
>  
>    grub_efidisk_init ();
> +
> +  cmd_list = grub_register_command ("efi-watchdog", grub_cmd_efi_watchdog, 0,
> +     N_("Enable/Disable system's watchdog timer."));

I'd suggest to move this efi-watchdog command registration to
grub_register_core_commands() in grub-core/kern/corecmd.c as that helps
us tracing or knowing available commands in grub's rescue mode.

Also it would be great to see the explaination why this command needs to
be in the core. To my understandng it could be that users may want to
disarm the watchdog to not interrupt their work in rescue mode during a
troubleshooting or debug session, but I am not fully clear about the
purpose.

Thanks,
Michael

>  }
>  
>  void (*grub_efi_net_config) (grub_efi_handle_t hnd, 
> @@ -146,4 +226,5 @@ grub_efi_fini (void)
>  {
>    grub_efidisk_fini ();
>    grub_console_fini ();
> +  grub_unregister_command (cmd_list);
>  }
> diff --git a/include/grub/efi/efi.h b/include/grub/efi/efi.h
> index 83d958f9945e..372f995b74f4 100644
> --- a/include/grub/efi/efi.h
> +++ b/include/grub/efi/efi.h
> @@ -124,4 +124,6 @@ struct grub_net_card;
>  grub_efi_handle_t
>  grub_efinet_get_device_handle (struct grub_net_card *card);
>  
> +/* EFI Watchdog armed by grub, in minutes */
> +#define EFI_WATCHDOG_MINUTES 0
>  #endif /* ! GRUB_EFI_EFI_HEADER */
> diff --git a/include/grub/kernel.h b/include/grub/kernel.h
> index abbca5ea3359..172599c58b23 100644
> --- a/include/grub/kernel.h
> +++ b/include/grub/kernel.h
> @@ -30,7 +30,8 @@ enum
>    OBJ_TYPE_PREFIX,
>    OBJ_TYPE_PUBKEY,
>    OBJ_TYPE_DTB,
> -  OBJ_TYPE_DISABLE_SHIM_LOCK
> +  OBJ_TYPE_DISABLE_SHIM_LOCK,
> +  OBJ_TYPE_EFI_WATCHDOG_TIMEOUT,
>  };
>  
>  /* The module header.  */
> diff --git a/include/grub/util/install.h b/include/grub/util/install.h
> index 7df3191f47ef..1276742d09e6 100644
> --- a/include/grub/util/install.h
> +++ b/include/grub/util/install.h
> @@ -67,6 +67,8 @@
>        N_("SBAT metadata"), 0 },						\
>    { "disable-shim-lock", GRUB_INSTALL_OPTIONS_DISABLE_SHIM_LOCK, 0, 0,	\
>        N_("disable shim_lock verifier"), 0 },				\
> +  { "efi-watchdog-timeout", GRUB_INSTALL_OPTIONS_EFI_WATCHDOG_TIMEOUT, N_("EFI_WATCHDOG_TIMEOUT"), 0, \
> +      N_("arm efi watchdog at EFI_WATCHDOG_TIMEOUT seconds"), 0 }, \
>    { "verbose", 'v', 0, 0,						\
>      N_("print verbose messages."), 1 }
>  
> @@ -128,7 +130,8 @@ enum grub_install_options {
>    GRUB_INSTALL_OPTIONS_INSTALL_CORE_COMPRESS,
>    GRUB_INSTALL_OPTIONS_DTB,
>    GRUB_INSTALL_OPTIONS_SBAT,
> -  GRUB_INSTALL_OPTIONS_DISABLE_SHIM_LOCK
> +  GRUB_INSTALL_OPTIONS_DISABLE_SHIM_LOCK,
> +  GRUB_INSTALL_OPTIONS_EFI_WATCHDOG_TIMEOUT
>  };
>  
>  extern char *grub_install_source_directory;
> @@ -190,7 +193,8 @@ grub_install_generate_image (const char *dir, const char *prefix,
>  			     const struct grub_install_image_target_desc *image_target,
>  			     int note,
>  			     grub_compression_t comp, const char *dtb_file,
> -			     const char *sbat_path, const int disable_shim_lock);
> +			     const char *sbat_path, const int disable_shim_lock,
> +			     unsigned long efi_watchdog_timeout);
>  
>  const struct grub_install_image_target_desc *
>  grub_install_get_image_target (const char *arg);
> diff --git a/util/grub-install-common.c b/util/grub-install-common.c
> index 4e212e690c52..dab94799a6c3 100644
> --- a/util/grub-install-common.c
> +++ b/util/grub-install-common.c
> @@ -460,11 +460,13 @@ static char **pubkeys;
>  static size_t npubkeys;
>  static char *sbat;
>  static int disable_shim_lock;
> +static unsigned long efi_watchdog_timeout;
>  static grub_compression_t compression;
>  
>  int
>  grub_install_parse (int key, char *arg)
>  {
> +  const char *const_arg = arg;
>    switch (key)
>      {
>      case 'C':
> @@ -562,6 +564,11 @@ grub_install_parse (int key, char *arg)
>        grub_util_error (_("Unrecognized compression `%s'"), arg);
>      case GRUB_INSTALL_OPTIONS_GRUB_MKIMAGE:
>        return 1;
> +    case GRUB_INSTALL_OPTIONS_EFI_WATCHDOG_TIMEOUT:
> +      efi_watchdog_timeout = grub_strtoul (arg, &const_arg, 0);
> +      if (grub_errno)
> +        grub_util_error (_("timeout argument must be an integer : %s"), arg);
> +      return 1;
>      default:
>        return 0;
>      }
> @@ -661,9 +668,10 @@ grub_install_make_image_wrap_file (const char *dir, const char *prefix,
>  		  " --output '%s' "
>  		  " --dtb '%s' "
>  		  "--sbat '%s' "
> +		  "--efi-watchdog-timeout '%lu' "
>  		  "--format '%s' --compression '%s' %s %s %s\n",
>  		  dir, prefix,
> -		  outname, dtb ? : "", sbat ? : "", mkimage_target,
> +		  outname, dtb ? : "", sbat ? : "", efi_watchdog_timeout, mkimage_target,
>  		  compnames[compression], note ? "--note" : "",
>  		  disable_shim_lock ? "--disable-shim-lock" : "", s);
>    free (s);
> @@ -676,7 +684,7 @@ grub_install_make_image_wrap_file (const char *dir, const char *prefix,
>  			       modules.entries, memdisk_path,
>  			       pubkeys, npubkeys, config_path, tgt,
>  			       note, compression, dtb, sbat,
> -			       disable_shim_lock);
> +			       disable_shim_lock, efi_watchdog_timeout);
>    while (dc--)
>      grub_install_pop_module ();
>  }
> diff --git a/util/grub-mkimage.c b/util/grub-mkimage.c
> index c0d559937020..fce7941a58fe 100644
> --- a/util/grub-mkimage.c
> +++ b/util/grub-mkimage.c
> @@ -83,6 +83,7 @@ static struct argp_option options[] = {
>    {"compression",  'C', "(xz|none|auto)", 0, N_("choose the compression to use for core image"), 0},
>    {"sbat", 's', N_("FILE"), 0, N_("SBAT metadata"), 0},
>    {"disable-shim-lock", GRUB_INSTALL_OPTIONS_DISABLE_SHIM_LOCK, 0, 0, N_("disable shim_lock verifier"), 0},
> +  {"efi-watchdog-timeout", GRUB_INSTALL_OPTIONS_EFI_WATCHDOG_TIMEOUT, 0, 0, N_("efi watchdog timeout"), 0},
>    {"verbose",     'v', 0,      0, N_("print verbose messages."), 0},
>    { 0, 0, 0, 0, 0, 0 }
>  };
> @@ -128,6 +129,7 @@ struct arguments
>    char *sbat;
>    int note;
>    int disable_shim_lock;
> +  unsigned long efi_watchdog_timeout;
>    const struct grub_install_image_target_desc *image_target;
>    grub_compression_t comp;
>  };
> @@ -138,6 +140,7 @@ argp_parser (int key, char *arg, struct argp_state *state)
>    /* Get the input argument from argp_parse, which we
>       know is a pointer to our arguments structure. */
>    struct arguments *arguments = state->input;
> +  const char *const_arg = arg;
>  
>    switch (key)
>      {
> @@ -239,6 +242,12 @@ argp_parser (int key, char *arg, struct argp_state *state)
>        arguments->disable_shim_lock = 1;
>        break;
>  
> +    case GRUB_INSTALL_OPTIONS_EFI_WATCHDOG_TIMEOUT:
> +      arguments->efi_watchdog_timeout = grub_strtoul (arg, &const_arg, 0);
> +      if (grub_errno)
> +        grub_util_error (_("timeout argument must be an integer : %s"), arg);
> +      break;
> +
>      case 'v':
>        verbosity++;
>        break;
> @@ -325,7 +334,7 @@ main (int argc, char *argv[])
>  			       arguments.npubkeys, arguments.config,
>  			       arguments.image_target, arguments.note,
>  			       arguments.comp, arguments.dtb,
> -			       arguments.sbat, arguments.disable_shim_lock);
> +			       arguments.sbat, arguments.disable_shim_lock, arguments.efi_watchdog_timeout);
>  
>    if (grub_util_file_sync (fp) < 0)
>      grub_util_error (_("cannot sync `%s': %s"), arguments.output ? : "stdout",
> diff --git a/util/mkimage.c b/util/mkimage.c
> index a26cf76f72f2..91b03801e628 100644
> --- a/util/mkimage.c
> +++ b/util/mkimage.c
> @@ -870,12 +870,12 @@ grub_install_generate_image (const char *dir, const char *prefix,
>  			     size_t npubkeys, char *config_path,
>  			     const struct grub_install_image_target_desc *image_target,
>  			     int note, grub_compression_t comp, const char *dtb_path,
> -			     const char *sbat_path, int disable_shim_lock)
> +			     const char *sbat_path, int disable_shim_lock, unsigned long efi_watchdog_timeout)
>  {
>    char *kernel_img, *core_img;
>    size_t total_module_size, core_size;
>    size_t memdisk_size = 0, config_size = 0;
> -  size_t prefix_size = 0, dtb_size = 0, sbat_size = 0;
> +  size_t prefix_size = 0, dtb_size = 0, sbat_size = 0, efi_watchdog_timeout_size = 0;
>    char *kernel_path;
>    size_t offset;
>    struct grub_util_path_list *path_list, *p;
> @@ -929,6 +929,12 @@ grub_install_generate_image (const char *dir, const char *prefix,
>    if (sbat_path != NULL && image_target->id != IMAGE_EFI)
>      grub_util_error (_(".sbat section can be embedded into EFI images only"));
>  
> +  if (efi_watchdog_timeout)
> +    {
> +      efi_watchdog_timeout_size = ALIGN_ADDR(sizeof (efi_watchdog_timeout));
> +      total_module_size += efi_watchdog_timeout_size + sizeof (struct grub_module_header);
> +    }
> +
>    if (disable_shim_lock)
>      total_module_size += sizeof (struct grub_module_header);
>  
> @@ -1078,6 +1084,19 @@ grub_install_generate_image (const char *dir, const char *prefix,
>        offset += sizeof (*header);
>      }
>  
> +  if (efi_watchdog_timeout)
> +    {
> +      struct grub_module_header *header;
> +
> +      header = (struct grub_module_header *) (kernel_img + offset);
> +      header->type = grub_host_to_target32 (OBJ_TYPE_EFI_WATCHDOG_TIMEOUT);
> +      header->size = grub_host_to_target32 (efi_watchdog_timeout_size + sizeof (*header));
> +      offset += sizeof (*header);
> +
> +      grub_memcpy(kernel_img + offset, &efi_watchdog_timeout, sizeof(efi_watchdog_timeout));
> +      offset += efi_watchdog_timeout_size;
> +    }
> +
>    if (config_path)
>      {
>        struct grub_module_header *header;
> -- 
> 2.25.1
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


