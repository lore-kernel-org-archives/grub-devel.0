Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mD3pn-00035l-DP
	for mharc-grub-devel@gnu.org; Mon, 09 Aug 2021 07:52:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:44110)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1mD3pk-00035C-46
 for grub-devel@gnu.org; Mon, 09 Aug 2021 07:52:44 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:17002)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1mD3ph-00027C-Jm
 for grub-devel@gnu.org; Mon, 09 Aug 2021 07:52:43 -0400
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.0.43/8.16.0.43) with SMTP id
 179Bqask020373; Mon, 9 Aug 2021 11:52:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2021-07-09;
 bh=5xKNabM6BgevBRcDPBsb+XufL3rdLpCX2A0i0iFtOVo=;
 b=NzqJJmu65exf6ZHmwcBD7bh6zv3Gavqd5UHumO2UP8mKpiQtaFQpXj0qPPRE21bcMf/f
 pRmiAlQwrkyuD6cvRnW6dH3ZjTZnO3R/ecG2WtXoja6/ouNvadbi6BMl5G27scjOJp+/
 VcX1ZaFlZjJ46r2APvaoddicIQye6EAcYASP4pzSu7zoLIqClEi1PJiItu2v5OF3hnrQ
 TI0Q1BE0acftTxYKKnwwUwr3AWGzhHGyCWXB3NcWaHHL8/KAfa9T6qskLaLPx4M32rTa
 2Jyi4VgWfeIMvqklxISuLqqa4EiFIo60KzDAUHGLqeS65HFzHoLrXKS1dxiMkmvQre4F Rw== 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2020-01-29;
 bh=5xKNabM6BgevBRcDPBsb+XufL3rdLpCX2A0i0iFtOVo=;
 b=e2Je2X91xNG2AQnC6t9ArqnWiOz/B9PNjVlrHLuU5sZj8B0mm0cLGTpEq7lmmHQwAhZj
 m0TRxDd/gQg7Pplwp9qvNR1lkumB6PjV0MF5cS25Ffanznk+mddiyWog0ugs/9V0LOkt
 7XqADagqlRMNg+ClkIqjlgNopelcTmLBA2zlpzCXJ/bf5s9pAOqasGVHR76jmvUXddp1
 R0p12Tjdrm5/z2N7MbxaGy3T29hiOYHKUpK68voKhCz2fVjTOBdAZ/nyoZtrbVvW2OBe
 OX8XT6I52R7Dy01OD6GEJOeZM5ZUU/+n/hWf5iTdYPcpYmVoqklZ4iZRDAG6AF++j+Bd TQ== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by mx0b-00069f02.pphosted.com with ESMTP id 3aay0frp3d-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 09 Aug 2021 11:52:39 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 179BoSGS000959;
 Mon, 9 Aug 2021 11:52:38 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2104.outbound.protection.outlook.com [104.47.55.104])
 by aserp3030.oracle.com with ESMTP id 3aa8qr8219-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 09 Aug 2021 11:52:38 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=VurKy0N82b84l6lxBjspgLAYpr/OBCzT2rPyuDsaqzAm5PHFf1pSl3DHTLQ7F0tz3e0wOedkXo2mK8fVcmILA19Gl3QmvT32wKn7L1XdDgrDsuhkd+GZvWBI7BSVGe2vhbg8UCujAlwLl7Z79Bc+6ijF76YcpcE75YdXNYEzVF/rhtNTG89jSUryIiegW0ZVFww7kBj83yu7XTSEvdadZFN4xItMW3V1syxadRT/fGf1vAWtSB/k6sK/CinsVajp2FnDjVRA57p0xM1jJNgZCBEV3bpyQiFOZvqsk7dAHABsjLC7Pm4Bg3iOLIx68TqO8JMlLXMGaZbnwxYZC2nF2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5xKNabM6BgevBRcDPBsb+XufL3rdLpCX2A0i0iFtOVo=;
 b=Rw7yP1HuJebHACTGQoN8H1OyLhpk3M0767o2KwlnaoK/cHkkwfyoOxjwGXAdttVGBdFlIJuYfglaqPY6BxNOrNT9Ljs9zwtzK4RruLDKCC7Nx0rtfFHKJa+//zU4ftixh5H+5QxNwZBFcMa0JKOpSCPBAYPWKU4q3IygtAleDwh7IZ6iytCY4V1Dk4VHK2zFHVqDvE3qtj+Gi6M88w5DUtTd/cEGWW8edAm4PvOmS6wcXUbZmgLXYlsVNdXMJkp+hwQnUbyC9G6w0uTvdjf3F+otPYhmliZ2QOamEIePTnHZVx3QQkJOgng89xcpA5BJyZ28oCF9GVh9rAHZK57qFg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5xKNabM6BgevBRcDPBsb+XufL3rdLpCX2A0i0iFtOVo=;
 b=jzCRc2UI/U2SlBR23xLS1FXymDEWBa1fRO6AnlOIVwzgaMIXagadlVzIlAFZxw3V0eR3OZNrqkCcfsmslceM7IvCNa+TkHYrhs+XYXhDWMGFQyyIOQ4qzIGkLCB4tO/dMrspmN4PQa9SBte6NxsXCDQ6B4i5QcRIo/q804V+RJM=
Authentication-Results: suse.cz; dkim=none (message not signed)
 header.d=none;suse.cz; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN6PR10MB1859.namprd10.prod.outlook.com
 (2603:10b6:404:fe::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4394.15; Mon, 9 Aug
 2021 11:52:36 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::50f1:baca:b51e:a240]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::50f1:baca:b51e:a240%7]) with mapi id 15.20.4373.026; Mon, 9 Aug 2021
 11:52:36 +0000
Date: Mon, 9 Aug 2021 13:52:29 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Petr Vorel <pvorel@suse.cz>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 2/2] autogen.sh: Detect python
Message-ID: <20210809115229.toe34etovoul62ss@tomti.i.net-space.pl>
References: <20210806064508.4489-1-pvorel@suse.cz>
 <20210806064508.4489-2-pvorel@suse.cz>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210806064508.4489-2-pvorel@suse.cz>
User-Agent: NeoMutt/20170113 (1.7.2)
X-ClientProxiedBy: AM6PR04CA0070.eurprd04.prod.outlook.com
 (2603:10a6:20b:f0::47) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM6PR04CA0070.eurprd04.prod.outlook.com (2603:10a6:20b:f0::47) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4394.15 via Frontend Transport; Mon, 9 Aug 2021 11:52:35 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: ef70d6d0-ea14-41c2-f07d-08d95b2c2e3b
X-MS-TrafficTypeDiagnostic: BN6PR10MB1859:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR10MB1859AEC7D7AED353F1164849E3F69@BN6PR10MB1859.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:6430;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: X0EnqAB1VNRm9nOwXGQV24PGZiOLtVjJSlio2A5u3h+AQ3ogSPu9Uc4olANsH5RWGnaTJhf3jqSULZ6NRSQoDlyeLLWEyCTTY5Yl73JBLbQBTB3nCpka/bUcwrTilBIoBdr3DAN8L1wluk/tmtKyUVHogAO5swjfAyk4IVrdziYpSUi6hoND/ozWaHr1vSf24mpmAM/er0/m5In14C/pWL5Be9RgSTZK6qzobjRvK8A7lBHJIA1fU0KIp4ID58Lp64szDCxo19kycdFEQn/YzChhqn/l05buRiW/CcFwq/j9JE6Q35B2Sf1OOK0n8sQsCagP0K+2D3hfjrwjQYFXbyAsSrG5W1KppAyQm4PhJdsiTTg5aQb4CNaxvwsj6f/JD6k92oCbD0qvMw+8fb2zDbDTSO6IDM5v7/MHL0Qj7KDbezegtAgO67a8CWf4ogAc73qbjECNf7p3isiGsyPMPAAvsdmoZtL2KdgSQo5omq1eGTGNRQPPswOBG1DlVG9bM5IEMX8qnRyGa3/V2hrfcLDomS4Nr+JU2hshcdgKNoNmhpLMNNUW2ZskHp9mvsFhfWb3jQtp3hLSV+GvbCyf7GrNIPqO6yTBJXBP7r569Qsz12mINMdruw5uGsBzSKnRli0XYwgccNtLx1a/wM6XMA5c5f4WuqsMgRP+qm9OVBYoyA5FKQYBq+lfuXcLBRTFv64Wg4b/JVn19I4ubowvCg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(4326008)(66476007)(66556008)(44832011)(66946007)(508600001)(26005)(2906002)(7696005)(52116002)(86362001)(316002)(6506007)(6916009)(83380400001)(1076003)(956004)(186003)(8676002)(8936002)(38100700002)(6666004)(9686003)(5660300002)(38350700002)(55016002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?nsdscX/Toy3IwZBI0h7I5QAOMJO1fV4E/Wh1GFoCvp1vpzjX2eaAQ+A0YVDv?=
 =?us-ascii?Q?9eJSrTAT/ycg1JKT79Nxj/t021g76zbIiXVHOHjM3DJvx949bAbpZslY0rb3?=
 =?us-ascii?Q?y9YDRU1rZqoD7+Be6pSzXiU05e1B3mmDEtr1ftjfeGYwAAnMmFK/HtK21DGG?=
 =?us-ascii?Q?8fknh+DqDJYw0nByq2UD7a/LgmfvSFhwxihKF+ErggE7s8bs4rx2Brwh8FGN?=
 =?us-ascii?Q?jzrNC7li7NI529hoYpi9HJp7FxUkaBnTR1/94tFBPhwujN1J6qsv5ZSPFu0P?=
 =?us-ascii?Q?z7OdYOw1mSdzmVFTsa0JqNUu2EtM5MmUQXkTIsVol5p2ikuInZv0NgDzYEve?=
 =?us-ascii?Q?Xv4MmMxsLw7HFAqfW/ZgTCa8mhKgd9c16xwB5wMT2YECq/F8JFnlKfm8q5CJ?=
 =?us-ascii?Q?0YQESubb8etAkmnFSEy7sQEcwifjebaL48i7njgQj5+zH8X+K2qYZhR1kljd?=
 =?us-ascii?Q?e7Qb9YHHBXa2L+AsL+nh7UDSqyoTvzJ+u982d5KP1YvWO0JbfaCLOzUlSsM0?=
 =?us-ascii?Q?qY8vjyK4KPvmQ6D774yX2wTXrJl11LWbQlNA4I5siTheG6lqiUJbqgsQOEnB?=
 =?us-ascii?Q?TXnRCkY+YSkM9Y2zex09jkEaVceCAwiZyD1X5pzI/8Y4YqocGOIvEpTeaNV8?=
 =?us-ascii?Q?MMmUilMjtXKn01oFY8qDv3uzFx1ExhGlv0tDGmL/cu5/u2OZmu6drLC1vmX3?=
 =?us-ascii?Q?72MFzKTZXbv/8bmydhSsq8wEbVKYy9tQGOSxyiDX1SvGZn+EsuqDcwZbQO+u?=
 =?us-ascii?Q?nWyqhnIOskDaarpFCIEXLJDLy1WCz4T++i1a8AysMrG9J13E3F3seuIky9vR?=
 =?us-ascii?Q?KP7uzwQmAlHidsZ4HInmJBCGkKBRl7qqXddszxSkFu0Ixjhn0L/Cl+HhAv5I?=
 =?us-ascii?Q?+Go18U5XeNDLuX/EicWPE31xYCC0C6BlYRzdc5fuhM9spnD4TyT0BT3e45D3?=
 =?us-ascii?Q?eqYcxOF+pNuEn8tiJGFVTB5ZHBbpZ23RBg+HH6/IA6p70UMa6M1f0BzG1tO6?=
 =?us-ascii?Q?aps+2kfD94sJeedZJEdF2oawS2X5/5UgVpZ21PTFNz5K3LlIjGP2+7boRcVV?=
 =?us-ascii?Q?VTqZCNiiHUrull/cHMidszzuAuUhazbYgs7i5ShwJSvdQUbJdU+wyDyXEomZ?=
 =?us-ascii?Q?JezVGzOVwSMFzrhMr/vaEKXMLYw/qK2Mnk0i78xqoA+3IsXetn7CkoLipmy5?=
 =?us-ascii?Q?I0AvfN8ZGkZRuw6yEHZol7AwY7TCc8zprLrGCGC80o/ZZ44C09wZ4MvrgN2u?=
 =?us-ascii?Q?pQb9Gbnu7FXqIEF50yhvMs0oKQuslh+0NhhYp31sAgKap6+kfxTkuiNvOK3E?=
 =?us-ascii?Q?yIuW5Tv6Qktk1FmAkuPwpDa4?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ef70d6d0-ea14-41c2-f07d-08d95b2c2e3b
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Aug 2021 11:52:36.3393 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cwasOvpOEXyh0JMZAbV9s/WcGF1/6RQcBLL9s/GXoiqY9ma9oClcpYcm7NiHzxZbj6JK7T4SDH2P5QeRqEo+Dw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR10MB1859
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=10070
 signatures=668682
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 phishscore=0 mlxscore=0
 spamscore=0 adultscore=0 bulkscore=0 malwarescore=0 mlxlogscore=948
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2107140000
 definitions=main-2108090091
X-Proofpoint-ORIG-GUID: 1T4Ju5wV5fPL-hoF6RaYb5AVFWzUGIrN
X-Proofpoint-GUID: 1T4Ju5wV5fPL-hoF6RaYb5AVFWzUGIrN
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
X-List-Received-Date: Mon, 09 Aug 2021 11:52:46 -0000

On Fri, Aug 06, 2021 at 08:45:08AM +0200, Petr Vorel wrote:
> It help to avoid error on distros which has only python3 binary:
> ./autogen.sh: line 20: python: command not found
>
> Using bash builtin 'command -v' to avoid requiring which as extra
> dependency (usable on containers).

It looks the bash dependency is not specified in the INSTALL file in
"The Requirements" section. May I ask you to add it?

> Keep the possibility to define PYTHON.
>
> Signed-off-by: Petr Vorel <pvorel@suse.cz>
> ---
>  autogen.sh | 17 +++++++++++++++--
>  1 file changed, 15 insertions(+), 2 deletions(-)
>
> diff --git a/autogen.sh b/autogen.sh
> index 31b0ced7e..46f9e1a6d 100755
> --- a/autogen.sh
> +++ b/autogen.sh
> @@ -7,8 +7,21 @@ if [ ! -e grub-core/lib/gnulib/stdlib.in.h ]; then
>    exit 1
>  fi
>
> -# Set ${PYTHON} to plain 'python' if not set already
> -: ${PYTHON:=python}
> +# Detect python
> +if [ -z "$PYTHON" ]; then
> +	for i in python python3 python2; do

May I ask you to use (multiple of) 2 space indention as it is done in
most of this file?

> +		if command -v "$i" > /dev/null 2>&1; then

Ditto and below please...

> +			PYTHON="$i"
> +			echo "Using $PYTHON" >&2

Please drop ">&2" redirection here.
And I think it should be "Using $PYTHON...".

> +			break
> +		fi
> +	done
> +
> +	if [ -z "$PYTHON" ]; then
> +		echo "python not found" >&2

s/found/found./

> +		exit 1
> +	fi
> +fi

Daniel

