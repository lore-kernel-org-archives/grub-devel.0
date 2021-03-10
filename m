Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lJxgA-0003JT-4C
	for mharc-grub-devel@gnu.org; Wed, 10 Mar 2021 07:11:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:60124)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lJxg8-0003JI-HA
 for grub-devel@gnu.org; Wed, 10 Mar 2021 07:11:04 -0500
Received: from userp2120.oracle.com ([156.151.31.85]:42668)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lJxg5-000364-G1
 for grub-devel@gnu.org; Wed, 10 Mar 2021 07:11:04 -0500
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
 by userp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 12AC5H2C164387;
 Wed, 10 Mar 2021 12:05:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type :
 content-transfer-encoding : in-reply-to : mime-version; s=corp-2020-01-29;
 bh=k84//9Qhe47uC12R/RP6l7OCbqxLZjrqL6jsRjL/oy4=;
 b=ZHabPY4rf+PhRKzW9sHLJ6tKuLCFQuSbgmwSCY/FHgQfQdJgrciSEDA+72biWqFrh/MK
 sl3yEVCN6KEYUIPH6+Q24VhN2b1FmULH/4q1IPnE76kRS5MYW1rhkKCjouCzbjMiRez/
 dEwbtJ8pe32ovKzWRgX6bl7WImTSc8cbvVfET7SxtTXRnRjASGnDFs+ul6dFfQax6sEh
 9vIu7LFti1ArHApMRZYWuQF5NOLzAvOAj1l8P/wQ5Amtk1e0/tJbREgVLLWI32QPWg92
 /sJDs1dgcIQNCP2ZRExubTIuU9plz0cREh7Gb0HKdnJ+X9sUZEBTDq6S6EJhQr/Nc2F7 xQ== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
 by userp2120.oracle.com with ESMTP id 3742cnanyq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 10 Mar 2021 12:05:46 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
 by userp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 12AC5SrR009703;
 Wed, 10 Mar 2021 12:05:46 GMT
Received: from nam12-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam12lp2168.outbound.protection.outlook.com [104.47.55.168])
 by userp3030.oracle.com with ESMTP id 374kny9ana-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 10 Mar 2021 12:05:46 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=a5m+h+ju1xun9bDo1eMeZFqQJzi4N0PtwYJC9lO3lsTaWa3YcZENBiTRkBKZDIHAOIF4BjHZ/Vq3tTmlgli0ZwMGTArECfy9sJbPTeyMfXo7h7U3roWzWl1j7ckjmLtGAi3OZ/TV8jlnQpH56+tzFUnDT7uRJ88r2fMh0BP5kOs4HKlGJnAWn0HJhdxWeBx3LrQrUkIxfoE0MmYWClTtF6viPVKafX8z1SbfoUchymdZNoMpf22utMTDAJz5xBMK8JtMRZl1YF/aOkPf+9bh0cS82tLplzTz3MkdKI/xnr/PUzoayCUFE9eXpIIDlk5JyfzXX+N/B/AL5z0rvRxirQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=O117YuuKBl0XlG76eCMBopeVB7xwViFjU9Fqr5vRnSo=;
 b=JOaad3RCRDrpBcXhWSeTUbMYRVpu4ffx89L/5t3xRuyRb2dcBFZ6RNcek1g8LxsS7LiTtK/09vQqmXw3ULuYxUQpuq76OHoAXEqK6RmkkUPPbOqOJdTX3MAnA6YnJWQldWDnfoF7p4Vmsp8FLhjq6HWGFsJY4lTl5idhnBqatOpSlloDDj0cHs/7XTir9lY0q2D510ifsPhj8o4zCLSA39dK5WYZokyN5XNC1KWCUmGJzjSs3cJuWJ66niizDt/2b/vxLNzKyf5gQyakyZJhhceSpjEJQuHfaBTcVFPrC0wUNqoLeR9QgIKgE9p4wFndI/j1cEzJlCibs6wJ90ujfA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=O117YuuKBl0XlG76eCMBopeVB7xwViFjU9Fqr5vRnSo=;
 b=iom6KVj0TE9GlRg2ypLwxUg+euhkn0WyWTmhHyH63MTQT+7yiWpMy7NhcQNQlpqy43sARFkwWdZs2IfhxO2BlAPwGf5LQLEpk0Ryv3PvFYqeYUc/Pilo4aaRHx7i9FyhnqSTFbz0S/SCkmlA7B2vXAZEAfCF2NV8Tr1wEtQ21Es=
Authentication-Results: manjaro.org; dkim=none (message not signed)
 header.d=none;manjaro.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN6PR10MB1313.namprd10.prod.outlook.com
 (2603:10b6:404:43::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3912.30; Wed, 10 Mar
 2021 12:05:43 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.038; Wed, 10 Mar 2021
 12:05:43 +0000
Date: Wed, 10 Mar 2021 13:05:36 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Philip =?iso-8859-1?Q?M=FCller?= <philm@manjaro.org>
Cc: grub-devel@gnu.org, alexander.burmashev@oracle.com, didier@slint.fr,
 glaubitz@physik.fu-berlin.de, lsorense@csclub.uwaterloo.ca,
 nyanko@10x.moe, helmut@manjaro.org, bernhard@manjaro.org,
 alastair.cooper@outlook.com
Subject: Re: [PATCH] templates: Properly disable the os-prober by default
Message-ID: <20210310120536.irmw7qckzi3lof5y@tomti.i.net-space.pl>
References: <20210309211014.37879-1-philm@manjaro.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20210309211014.37879-1-philm@manjaro.org>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Originating-IP: [84.10.22.86]
X-ClientProxiedBy: AM5P194CA0024.EURP194.PROD.OUTLOOK.COM
 (2603:10a6:203:8f::34) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM5P194CA0024.EURP194.PROD.OUTLOOK.COM (2603:10a6:203:8f::34) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.3912.17 via Frontend Transport; Wed, 10 Mar 2021 12:05:42 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: aa0e49df-c5b2-43ea-3d8d-08d8e3bcd4c9
X-MS-TrafficTypeDiagnostic: BN6PR10MB1313:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR10MB13136BBA1DB8563926F362BAE3919@BN6PR10MB1313.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:9508;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 7zH5AfBqr+8Zz5IBsttfU3IQaEX7wDFIx25j68LHgQ1nP8N4/afmqeVhRVzLfEuDaZoXtRgteR0xv8s8IqPYi9pOxtGhL/aolqZ9jgoY3Ma3TuGdUn34l5yZEmB7oCXwgGbna3VuMvzYcLaz++Wtxs7A/hgvUymVVxkvMd2wI0KeIMPxeXml+8Yz5dQ/KtPxTXKgsSBF3RY22ZgSIzUlTilLd6GZbpgvjPYWQb5lS4ljL35vnt8/nWy2At6GltCRIQCm1w5FwcS7nRp13NyWbECsuIbEAFcaJxxrqugQZJJGNXyW8rVk3mcBpDYZOLqsVQO2Hqs2Kdb3o9hCaNaslbDGEoTMkDP56Gg94AUGdSeZcbcJQLC0glYSf3cUqyBAMgYAXgATJstN8BXak3D3mL4sOCwKb5Z9O+d33V10MDs/T6K5MoxcnXrT+MzAywlW+ES/50BYcGevry3pSRmPVrb7bwAGDl9rjuRxFG6B+2SkJUzNcXIl0NxNcK6lTZvAfBlUNTtubINcu+tqjdwQGQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(136003)(346002)(39860400002)(396003)(376002)(66556008)(6666004)(9686003)(66946007)(66476007)(2906002)(83380400001)(55016002)(1076003)(5660300002)(6916009)(478600001)(66574015)(52116002)(7696005)(956004)(86362001)(8676002)(44832011)(8936002)(26005)(4326008)(16526019)(316002)(6506007)(186003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?iso-8859-1?Q?y/xaczhlTTdo/87k4Aj6Cn/5WarzDRofGeNFCj87npAVq1K4E2gOk4xvCV?=
 =?iso-8859-1?Q?OaA3TI7pi+yCycXVE2CpMDYsO5hQPMxr8QDinhePhatvzfkcjfB4Gc3+Ho?=
 =?iso-8859-1?Q?Pg+1jSWzXC4ttxzS2DQs3AC/4dBmFEtMxp5fdbmsJK7ijtM2DxseDiqZlq?=
 =?iso-8859-1?Q?NVbA/J3rxC8IkGn42Fy4Sd8h4S8cr1zau+lLAb8oBGne0xFj0ZcPZP5KS9?=
 =?iso-8859-1?Q?cupu68bgAGxWnW1UcDnGDzc4WdP1Ex0zXLd/CjkSqizee3V5C58RM4OS0F?=
 =?iso-8859-1?Q?ExplqYbL/vlVuoSZsMs+6XKhoge0+jrLHyx8pbKe4n3UND0MPT/zVI4/wd?=
 =?iso-8859-1?Q?z+8e0pPZepLeC12+5Lsw7U8Qs+Lz1QVfjDLwNisZelRYZAcqMqeSqgUn6A?=
 =?iso-8859-1?Q?4aY2lXefto+4umy0EPcS+lvqVjdAvkzWgYOG4T94Bcw7uX56iFt8flJmEe?=
 =?iso-8859-1?Q?9Gzb92FXAHw9F+2Qr2vsrEj3bxLXrx8JV6OLEI/pxxdZ1BIcWJ+L5zjazq?=
 =?iso-8859-1?Q?nUODkVfYWf7RegJUlYv3jsujAp0q//h1cQl1vqBiGd7RFEqt9UVhykaUty?=
 =?iso-8859-1?Q?qFkjmAntbw63oqdrROrxPGWb51/oB2GkjNHDEJTb3dvnbNp0aL6cGC5W3T?=
 =?iso-8859-1?Q?9SzQUsv+FEZFlLQhQbS/nmzHZ0nbvucCh9eJXKz3kbJVpgESBq6dYFlNzq?=
 =?iso-8859-1?Q?tLnL+cPqZWZMJCJFjqbaCyqpjnhKE3RsRpvLOO+ll0XWpw9KVnC77lAkz2?=
 =?iso-8859-1?Q?PoVPv3pejlpTVLx/cFFteKpuwd2MGQ9xY6stvj9bXUT3zYXBuv0kmt/4pB?=
 =?iso-8859-1?Q?bJwQxE8Wa61zqOOrgXYh6bpfLG8g1GypvSXCrGrnqR7+7/KfHgf4o3HahE?=
 =?iso-8859-1?Q?zQx0/f6apPTYuvwZWpFvgZ/yWhCedD05doeJBbnzEg5GzzDvkoFYhbFA3x?=
 =?iso-8859-1?Q?yoLD2OykvlqWKGHnRpweQca34oasS16qUJtTvGMlegQPkD5DMaJq5TXK2Q?=
 =?iso-8859-1?Q?SUBbcZKpCqelxUj2kwl4QIf/74AnoW0NhPxrWIQ6hsuk5bEdTpY+a76DzK?=
 =?iso-8859-1?Q?fjrBmBaTFhCCABbJa2+YKFI/IXqzQhecbFPiiiA7bCat2S+tYmU7IGv0p6?=
 =?iso-8859-1?Q?z9PZy5rok7GWOGo7qY3sfqKJfYM3pSGWdfwjRwToBFyqc7cqJcZaj/dPze?=
 =?iso-8859-1?Q?vlVs8O4TkEGWzNByJXGLKPSCEJlyobBMEU89t5nnU7BOC6ebn4sch2nGbM?=
 =?iso-8859-1?Q?/wsFR0Jov1c4dL87Yu8r8biWmKcsswyxI0nmkVrcn+5OcMBs8uS+BpnjRS?=
 =?iso-8859-1?Q?eEsVj96/+mJwww+Dn3KBH7th1MPNBI9mwLJE6j3ovzCb5eg5U6pyS2cjPF?=
 =?iso-8859-1?Q?JEln/1iv/I?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: aa0e49df-c5b2-43ea-3d8d-08d8e3bcd4c9
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Mar 2021 12:05:43.8588 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: E9ml/+ZYbEY9NGQ7Jsa4HDTsUxNrYs8AXNnY3abc3puc0KxaZBmQpoxYnD/KS/OLGMk5TonAKFW65eltCm/bKg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR10MB1313
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9918
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 suspectscore=0 adultscore=0
 phishscore=0 malwarescore=0 mlxscore=0 bulkscore=0 mlxlogscore=999
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103100059
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9918
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 suspectscore=0
 clxscore=1011 phishscore=0 adultscore=0 mlxlogscore=999 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 mlxscore=0 impostorscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103100059
Received-SPF: pass client-ip=156.151.31.85;
 envelope-from=daniel.kiper@oracle.com; helo=userp2120.oracle.com
X-Spam_score_int: -46
X-Spam_score: -4.7
X-Spam_bar: ----
X-Spam_report: (-4.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.251,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H2=-0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 10 Mar 2021 12:11:04 -0000

On Tue, Mar 09, 2021 at 10:10:14PM +0100, Philip Müller wrote:
>  - disable os-prober by default in grub-mkconfig.in by setting
>  GRUB_DISABLE_OS_PROBER to true
>  - fixes logic in 30_os-prober.in
>  - update grub_warn() lines
>
> Reason for code shuffle in grub-mkconfig.in:
>
> The default was GRUB_DISABLE_OS_PROBER=false if you don't set
> GRUB_DISABLE_OS_PROBER at all. To prevent os-prober from starting
> we have to set it by default to true and shuffle GRUB_DISABLE_OS_PROBER
> to code section, which is executed by the script. However we stil give
> the option to the user to overwrite it with false, if he wants to execute
> os-prober after all.
>
> Everyone who added GRUB_DISABLE_OS_PROBER=true in grub.cfg can remove
> it by now.
>
> Fixes: e3464147  templates: Disable the os-prober by default
>
> Signed-off-by: Philip Müller <philm@manjaro.org>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

> ---
>  util/grub-mkconfig.in       | 5 ++++-
>  util/grub.d/30_os-prober.in | 2 +-
>  2 files changed, 5 insertions(+), 2 deletions(-)
>
> diff --git a/util/grub-mkconfig.in b/util/grub-mkconfig.in
> index d3e879b8e..f8cbb8d7a 100644
> --- a/util/grub-mkconfig.in
> +++ b/util/grub-mkconfig.in
> @@ -140,6 +140,9 @@ GRUB_DEVICE_PARTUUID="`${grub_probe} --device ${GRUB_DEVICE} --target=partuuid 2
>  GRUB_DEVICE_BOOT="`${grub_probe} --target=device /boot`"
>  GRUB_DEVICE_BOOT_UUID="`${grub_probe} --device ${GRUB_DEVICE_BOOT} --target=fs_uuid 2> /dev/null`" || true
>
> +# Disable os-prober by default due to security reasons.
> +GRUB_DISABLE_OS_PROBER="true"
> +
>  # Filesystem for the device containing our userland.  Used for stuff like
>  # choosing Hurd filesystem module.
>  GRUB_FS="`${grub_probe} --device ${GRUB_DEVICE} --target=fs 2> /dev/null || echo unknown`"
> @@ -201,6 +204,7 @@ export GRUB_DEVICE \
>    GRUB_DEVICE_PARTUUID \
>    GRUB_DEVICE_BOOT \
>    GRUB_DEVICE_BOOT_UUID \
> +  GRUB_DISABLE_OS_PROBER \
>    GRUB_FS \
>    GRUB_FONT \
>    GRUB_PRELOAD_MODULES \
> @@ -242,7 +246,6 @@ export GRUB_DEFAULT \
>    GRUB_BACKGROUND \
>    GRUB_THEME \
>    GRUB_GFXPAYLOAD_LINUX \
> -  GRUB_DISABLE_OS_PROBER \
>    GRUB_INIT_TUNE \
>    GRUB_SAVEDEFAULT \
>    GRUB_ENABLE_CRYPTODISK \
> diff --git a/util/grub.d/30_os-prober.in b/util/grub.d/30_os-prober.in
> index 80685b15f..a258ce71d 100644
> --- a/util/grub.d/30_os-prober.in
> +++ b/util/grub.d/30_os-prober.in
> @@ -26,7 +26,7 @@ export TEXTDOMAINDIR="@localedir@"
>
>  . "$pkgdatadir/grub-mkconfig_lib"
>
> -if [ "x${GRUB_DISABLE_OS_PROBER}" = "xfalse" ]; then
> +if [ "x${GRUB_DISABLE_OS_PROBER}" = "xtrue" ]; then
>    gettext_printf "os-prober will not be executed to detect other bootable partitions.\nSystems on them will not be added to the GRUB boot configuration.\nCheck GRUB_DISABLE_OS_PROBER documentation entry.\n"
>    exit 0
>  fi
>
> @@ -36,12 +36,11 @@ if ! command -v os-prober > /dev/null ||
>    exit 0
>  fi
>
> +grub_warn "$(gettext_printf "os-prober will be executed to detect other bootable partitions.\nIt's output will be used to detect bootable binaries on them and create new boot entries.")"
>  OSPROBED="`os-prober | tr ' ' '^' | paste -s -d ' '`"
>  if [ -z "${OSPROBED}" ] ; then
>    # empty os-prober output, nothing doing
>    exit 0
> -else
> -  grub_warn "$(gettext_printf "os-prober was executed to detect other bootable partitions.\nIt's output will be used to detect bootable binaries on them and create new boot entries.")"
>  fi
>
>  osx_entry() {
> --
> 2.30.1

