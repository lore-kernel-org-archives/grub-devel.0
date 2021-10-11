Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mZwLj-0004Kz-Lu
	for mharc-grub-devel@gnu.org; Mon, 11 Oct 2021 10:32:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45214)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1mZwLd-0004IW-Ln
 for grub-devel@gnu.org; Mon, 11 Oct 2021 10:32:13 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:52810)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1mZwLa-0007UI-5F
 for grub-devel@gnu.org; Mon, 11 Oct 2021 10:32:13 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.1.2/8.16.1.2) with SMTP id 19BET8LG012855; 
 Mon, 11 Oct 2021 14:32:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2021-07-09;
 bh=X1GfG8nHlR+qVj7/6c9U+hOrR9EVu8nFbYuLoewq80k=;
 b=bJAdqZlw+QIFXpzeHdD0bSTKVDfXN1cFPclWI30p/1sdwOezp18BfTpTn4eQg80BYsA+
 vk+mjVZIxW0qT8rUeaTtaKfUboAzseGpzWF0pY4CXc5iDjBVHIbVcWHlj/cD4puIdVbJ
 wkKOAsHJT1ixNWL8G2NFpbsLNr/l3/tyFGgbEKk54/OQEoM/Yw6kl7WNsNcHMERkmEbl
 RjoU42hRYbk7KP6YwDUe8ZIt+2Q81+VSBGmfVFfCga91obRUgmZSyTduOtB6rqfYEQKC
 g3SENpVEWF2I0PffMjO/m5W3AVyLB1P9NINOnu/VY8jxs1ADqolfIzAqp0ZPgV8e8W3b yg== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
 by mx0b-00069f02.pphosted.com with ESMTP id 3bmq2vg0jj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 11 Oct 2021 14:32:07 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
 by userp3030.oracle.com (8.16.1.2/8.16.1.2) with SMTP id 19BEP22r011668;
 Mon, 11 Oct 2021 14:32:06 GMT
Received: from nam04-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam08lp2042.outbound.protection.outlook.com [104.47.74.42])
 by userp3030.oracle.com with ESMTP id 3bkyv73wbu-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 11 Oct 2021 14:32:05 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=PgQmniimAOa28dF/+C7+/6kUarFdVJlwar/WxI1leWxTUJ1+AlM85lQ2BK1r2h7sArjXA7/y/mHNOdyWR4VJ7Ys3ZruJz05fkE7bvHqcSh6tvpsjXQ2d917DHBKMRCjKbzBW58lHNKbJo4EhgHDk2r1WFetZg1mSNLmjRCGiaP12dod8iA3zL9D9lZSAr1+mnqUDASUa1WkNmxBiNuFFkPdQoy/kihTlpCwV1J+fntRaQezX3HV2SKrXEOfH/yPB/oeWIQNTzo5Z9zZMGORt5XDDdpZUnPPzuxxCLt5FP98pjQ0FMdo3+vRcN+V6qgK96ias4HDyzOTZjRzPOBLJTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=X1GfG8nHlR+qVj7/6c9U+hOrR9EVu8nFbYuLoewq80k=;
 b=DJ9R9XZg2d0BL0f5Ck5V5iQA5ChwvyaSSMhgWS3RCfJ4lp1nUMIEs1o7wkPD3w6b6gJSP3bYv6Jo9PK+5btwWP1EylZuTxjX866BxTVn3e3sZnnSjj8chRapm3QAmFwluAAtn+1m32xjt+hieqZC3DOzlUck3BM9lScxHRUPfpaky43SK0v7YSYRIoyeiXfeR+fYmBhDAKSHH3lu5RLGI83MCg3EZXN+ySFl5fnDYVuFH3OUeVXm2vJKl29q5mVGS4+SNX8T4A04UMH38a1DCD6UZZnLvjXXdUooBMLQMnyoQRqbfAk4H6lLZhMdpUC++XV0Va+6yhAReBTQWA9EgQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=X1GfG8nHlR+qVj7/6c9U+hOrR9EVu8nFbYuLoewq80k=;
 b=dGMgA+Ccsa8xxOzD8QRtVKGBQHQtjXiLEUdh8X1zDOgKAUn2htwMgclAXlDHnwhWJvGsDM6MQeO/NerBYVxQz4EFMDyy/kDrwrrlZbseySHkCOsfLMn723Yi9t+7hfkJxxvW4Lmo55S9Es7JAU+dDN78Vg1VTduJleKTNoKW9ao=
Authentication-Results: efficientek.com; dkim=none (message not signed)
 header.d=none; efficientek.com; dmarc=none action=none header.from=oracle.com; 
Received: from CO6PR10MB5426.namprd10.prod.outlook.com (2603:10b6:5:35e::22)
 by MWHPR1001MB2191.namprd10.prod.outlook.com (2603:10b6:301:2c::32) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4587.19; Mon, 11 Oct
 2021 14:32:03 +0000
Received: from CO6PR10MB5426.namprd10.prod.outlook.com
 ([fe80::8ce2:5d61:63af:eb84]) by CO6PR10MB5426.namprd10.prod.outlook.com
 ([fe80::8ce2:5d61:63af:eb84%9]) with mapi id 15.20.4587.026; Mon, 11 Oct 2021
 14:32:03 +0000
Date: Mon, 11 Oct 2021 16:31:55 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v3 3/4] tests: Do not occlude grub-shell return code
Message-ID: <20211011143155.i4ijvdqcjnw5kvg3@tomti.i.net-space.pl>
References: <20211007203327.159098-1-development@efficientek.com>
 <20211007203327.159098-4-development@efficientek.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20211007203327.159098-4-development@efficientek.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-ClientProxiedBy: AM6P195CA0101.EURP195.PROD.OUTLOOK.COM
 (2603:10a6:209:86::42) To CO6PR10MB5426.namprd10.prod.outlook.com
 (2603:10b6:5:35e::22)
MIME-Version: 1.0
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM6P195CA0101.EURP195.PROD.OUTLOOK.COM (2603:10a6:209:86::42) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4587.25 via Frontend Transport; Mon, 11 Oct 2021 14:32:02 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 0c8b7d25-91f8-4753-978f-08d98cc3e4b7
X-MS-TrafficTypeDiagnostic: MWHPR1001MB2191:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <MWHPR1001MB21917231823B32E2088B646AE3B59@MWHPR1001MB2191.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:923;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: sdzk2niznejq/lPLSm0N8Q+rIaKmicAPlJj1kSl6ODlSm+Q9fUeFxraIyvk1tszD0UznIP2zB1pTRYusNj8crgWOX8jshrLGfzMex4Ky0FliqdDWh7AXvRZ3a5oBJRqw9iE+cCOiKmme8gT4Est+Kn1cgFteYXlbHKzVnlkXfemrNJJvj7ltBk8KHk7PQ3GZGH9IYgjb/cAtBGI32C4LUgRZdf54aG74zWmDhQ/quBMTsmDVzB7JjTb4RuVY5pFHQ4dwuXrBfgv9gIqtFv5Ib1c+YKku4rAL3wupuy+jYTB3jO3jV7kL2o2i0K49bBzI1inqgFflF8GKLSUjkQKlipJkbrj9SQw7wKfSgeDlmdNYGssKonTke3OQ25XMHJ3SWqmLOETnAMioQXv8au3HBopf1C7ES/FfpomAZv95lPCzGmeWQCpCRG7UlbuNG1xQ08jmrrIUKeTUmNR0/RAyxQPT438/xP4P8W674QBVsmJ2fzgqMtPPd8tYeNKLvCSqQKvN+ezAV0YHNyYZchSkL6PkDyVSGXwJaU4VT+Zo+xBO7+FBWY7CNanqWjTLr8Eshc/0+UQxQ11hMtEWFEKUtQygTehR8oFU6+bie8AsdzarAQ9Z+6yRzQ5JdRGco+GnAsXEw4dSZTM9Hybz6xVvGbWkjfCPq5+MSOmYwLQt+7zfCnxrO+DXov7cWOXvd2+gXWRLmTP7GxYEgE6Bs9LNjYDMlPN6b2gUYzcYC5wgl2fo8B1Df87Vcc3ov2TkfiSx2F/sz8kiL6kdmNjChlTmw3lEgiQ/pMCmwGZDwlrpkRc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO6PR10MB5426.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(66946007)(66556008)(66476007)(55016002)(9686003)(1076003)(86362001)(38350700002)(38100700002)(6506007)(26005)(8936002)(5660300002)(956004)(44832011)(186003)(508600001)(83380400001)(6666004)(7696005)(6916009)(316002)(2906002)(4326008)(52116002)(8676002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?F12T1KAmdRf4Y2uKYdjB6zyAKSFIiLmb/HXLdSkQQl/DxDdsUOO4OHJ5JYSY?=
 =?us-ascii?Q?ql+NZ2y+5cyjaK5M2Bg1i/aodViQssFmDIPlyVWgiKah/lIEQHr1RIiio6av?=
 =?us-ascii?Q?YYmxs9BYRM3IdkEToIrt7bOsJLRSkryig0YLxVoxu0IfLYS/lys+u3cB0lEX?=
 =?us-ascii?Q?AcbQM8SCr+A5ZjL81KEKb6PPkr55gPERyZdwmpPaAL1v5k/nht1dIZUaGy18?=
 =?us-ascii?Q?k7IaAf4iE9+nkHkP/eurwM7VAIGNGwulAfjroTZ2AYI83H/GINXUCQvYoEoz?=
 =?us-ascii?Q?0imTlKsTsl7mDRLCV2CH4aMmHwMkxExbGoG9ohMxX6m4QE4zhRBDu72dRPIy?=
 =?us-ascii?Q?hcuzMoCFL1M9SJhxV3DUyd46o6EAooHiVQGe3k8SfGzxRcK9wk5e8pK+xX1T?=
 =?us-ascii?Q?iD6n+JYY/qS5FU0dUlPXcTvtq2Lyu6N9LZS/24RJxUAimwks5WhkOPqLaFdr?=
 =?us-ascii?Q?Hs1GlwWLxyMTVcVi6zn5KnmWviaVQlfvwvIhsXNOKsF3w3lbpYzN+I74hsGF?=
 =?us-ascii?Q?3U4DbhvgBCoDCodgdZs80jUmLciUyPdPU/G6nD6VNiULqTMnFK732vbxh6Jm?=
 =?us-ascii?Q?PeVS8oJ+kpF8ASDzGhHVmwvKuMsqpZaY3AlAmEIkaasV9bL5g9dBUI6vyy1F?=
 =?us-ascii?Q?Ai9IuYayYLJIdGJwsYz5AGr7Rej+LDqKaji5og4INVCGUGLC4EP7EDWhd7fe?=
 =?us-ascii?Q?ncteJH/PLEzwTez+56aTxGbDR8hn7sLDTVXiTj5Oyy/J4h/AOR8ULAXupzml?=
 =?us-ascii?Q?hy78j/T219upcoVQDD2NYTZS/q0utZptFNd5gVqFS1TQZl+IZpw62vLAvzIj?=
 =?us-ascii?Q?yzDDdyfSa9YObNqoKiaoWDYRPknlaUYJGbUGChSiZlHr2QRnYqM81+B81XR7?=
 =?us-ascii?Q?DQQuPN6box1kW1ng0NiQL443O6yswfVHw46jpXwu1Jj9M4Fxkyt/vIeDHUQs?=
 =?us-ascii?Q?cukqqOt8U4tAAy9zNr6FyxkJvxuqHuhMDUnQBMxaKBCs4nCvWycuBYuZARW/?=
 =?us-ascii?Q?7yv1bknNzrWM93wHNCGu55e/QBa9wfZqjZzR4QQ+OIX2QqhcMbCD7kbfAQzj?=
 =?us-ascii?Q?n+WWAKO7dFLgYQRsOOByO3spKExhqdVya0YlwNyM51N/fGx4USyLlQWvsLsE?=
 =?us-ascii?Q?en5ltu9cPzvL++prciWAJ2TTR5xRcD04opFGr4mMCbGFAhmT18mFPjwvQLKN?=
 =?us-ascii?Q?p27fJLZ4aBBlDcQ4rgauMu6dw34UZo0KcnpYWOCaOeH8VMeOEvPJzlEg0zXx?=
 =?us-ascii?Q?lIHMD2ajqqhguGSfEDJKhYEAs0GjA12dup/+LQHQnB+VJYDps4HsUsKhpaFg?=
 =?us-ascii?Q?cWsW1vFDHaXYbJp7SJnlZ7oR?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0c8b7d25-91f8-4753-978f-08d98cc3e4b7
X-MS-Exchange-CrossTenant-AuthSource: CO6PR10MB5426.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Oct 2021 14:32:03.4549 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1j0NuLEccHJG1CgScqHg4nVpe7rhrUtDAoHVTZzn4gHDd4ZX+EzBQk9U9+xp72pixWQ6tbJBiM3O/TAnLJj7iw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MWHPR1001MB2191
X-Proofpoint-Virus-Version: vendor=nai engine=6300 definitions=10134
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 phishscore=0 bulkscore=0
 malwarescore=0 adultscore=0 mlxscore=0 spamscore=0 mlxlogscore=999
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2109230001
 definitions=main-2110110084
X-Proofpoint-GUID: MEp1nK-sORl-gs3XrSbHxFp0nxfXxCjJ
X-Proofpoint-ORIG-GUID: MEp1nK-sORl-gs3XrSbHxFp0nxfXxCjJ
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_BL=0.001,
 RCVD_IN_MSPIKE_L3=0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Mon, 11 Oct 2021 14:32:13 -0000

On Thu, Oct 07, 2021 at 03:33:26PM -0500, Glenn Washburn wrote:
> The script grub-shell does the bulk of the testing. If it returns an error
> code, that means that the test failed and the test should immediately exit
> with that error code. When grub-shell is used as a non-terminating command
> in a pipeline, eg. when data needs to be extracted from its output, its
> error code will be occluded by the last command in the pipeline. Refactor
> tests so that the shell will error with the exit code of grub-shell by
> breaking up pipelines such that grub-shell is always the last command in the
> pipeline that it is used in.
>
> Signed-off-by: Glenn Washburn <development@efficientek.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com> except...

> ---
>  tests/ahci_test.in             | 4 ++--
>  tests/ehci_test.in             | 4 ++--
>  tests/grub_cmd_date.in         | 3 ++-
>  tests/grub_script_expansion.in | 3 ++-
>  tests/ohci_test.in             | 4 ++--
>  tests/partmap_test.in          | 4 ++--
>  tests/uhci_test.in             | 4 ++--
>  7 files changed, 14 insertions(+), 12 deletions(-)

[...]

> diff --git a/tests/grub_cmd_date.in b/tests/grub_cmd_date.in
> index f7c9ca004..f9156691e 100644
> --- a/tests/grub_cmd_date.in
> +++ b/tests/grub_cmd_date.in
> @@ -9,7 +9,8 @@ if [ "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" = sparc64-ieee1275 ];
>  fi
>
>  pdt="$(date -u +%s)"
> -dt=`echo date | @builddir@/grub-shell | sed 's, [A-Z][a-z]*$,,'`
> +dt=`echo date | @builddir@/grub-shell`
> +dt=`echo "$dt" | sed 's, [A-Z][a-z]*$,,'`

If you change this line could you change "`...`" to "$(...)"? to align
this code with what is before and after it?

>  dtg="$(date -u -d "$dt" +%s)"
>  ndt="$(date -u +%s)"
>
> diff --git a/tests/grub_script_expansion.in b/tests/grub_script_expansion.in
> index 9d0dcdd29..98d5a9068 100644
> --- a/tests/grub_script_expansion.in
> +++ b/tests/grub_script_expansion.in
> @@ -17,7 +17,8 @@ set -e
>  # You should have received a copy of the GNU General Public License
>  # along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
>
> -disks=`echo ls | @builddir@/grub-shell| grep -av '^Network protocols:$'| grep -av '^tftp http $'`
> +disks=`echo ls | @builddir@/grub-shell`
> +disks=`echo "$disks"| grep -av '^Network protocols:$'| grep -av '^tftp http $'`
>  other=`echo insmod regexp\; echo \* | @builddir@/grub-shell`

Ugh... Next "`...`" usage... Though I would live it as is to not complicate
this patch... Or fix this in separate patch if you do not mind...

Daniel

