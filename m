Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oBzyw-0001nX-Ig
	for mharc-grub-devel@gnu.org; Thu, 14 Jul 2022 10:38:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:36404)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darren.kenny@oracle.com>)
 id 1oBzyu-0001mQ-FR
 for grub-devel@gnu.org; Thu, 14 Jul 2022 10:38:20 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:30870)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darren.kenny@oracle.com>)
 id 1oBzyr-0001HS-A9
 for grub-devel@gnu.org; Thu, 14 Jul 2022 10:38:20 -0400
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 26EDcoLp006437
 for <grub-devel@gnu.org>; Thu, 14 Jul 2022 14:38:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : in-reply-to : references : date : message-id : content-type :
 mime-version; s=corp-2021-07-09;
 bh=gtFN0LMDjWnvZFMC+EjkqRNe5/3LZrBLvhGxz4BKqu0=;
 b=s5FqWAx3Er0ei93xDIbfyGrAYHrwc/Fb/wimIYhjPYTR7KUJS1UuQmGnJVVL6VYmWVcJ
 9IuPJbT4oIfsu1qrc+HVmjZ6FS2DedfSR7KrY8uCPVgifij0xjqLOvlCKZafMYDiCIeW
 huYvD98PBxEeLADp/nRNTWYE97otvl9BUSGpyHf2RJOAP+IKelEde2YrwYUMyQy2pIbw
 EpG83MpPmYMgxJR5mcmnsINIpzeuBw8rqZyP4KkO/7QIE9O7nTRiUY1wkdHa1z5iyZsq
 HFLWBGDy+dfbZhxV6YAlbiRui/lctmwyPUSj6Y8hlU+BkFwBMh5dXQQZsi3YEIgS0F1Y XA== 
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3h71rg56uk-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Thu, 14 Jul 2022 14:38:12 +0000
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 26EEYqu7036590
 for <grub-devel@gnu.org>; Thu, 14 Jul 2022 14:38:10 GMT
Received: from nam02-bn1-obe.outbound.protection.outlook.com
 (mail-bn1nam07lp2041.outbound.protection.outlook.com [104.47.51.41])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com with ESMTP id
 3h7045v9nn-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Thu, 14 Jul 2022 14:38:10 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=DB2KppfQvb/tBy0znMSqKtZ+BejASuZZBXPZorwtvwubD5W/413Mcv8ZUjLRfrKXFtAkpiSFVvp75Fe8dPmE6wrl60puTbh4pkGa1441/eaUWyzII63ZlT5A7KRnTzN48emuzT0M+e10YBi8FoHZg+avSTb7zEutoBNSgHv+r3c24lJ7M57jBE6HOF1HqWkZI6lHOVXlQQVTh3oHux5waQgakZ6rc/mDdkAb6LgKOBFQ5iamqXuJ/sv+seKCMpp9cHQdMduObwHIHdBOC2mWH2Zwm9shvG4OLc45YbrAU86LxoaFgLCS9QMYdwdAPDcFcVDOcJFE1rYA/zgBVo/+JA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gtFN0LMDjWnvZFMC+EjkqRNe5/3LZrBLvhGxz4BKqu0=;
 b=jvs9DCAUnuj/LD3zPFgxr12iHosy7ycP6lpT0gpzT9YUa3O8Dgy+oeoijYH42vzVRzjX5CpEVcDZAe5Oue+/Z5cZQgPDJstV8TIK2U/fjo9rBJoWqrapBzYr6Tyx24RyMf9P7sfJWWcoIo2fpKamwSwtXiH1vSZaMdSQ5EVQ8KR94/ZrmuKw+9q2i2U6Uz5U20CzTR06x7FPdyOVFVs4Jc2EB4Xb8lO0gAU2iwQlzZi8vH9GrD/MeLmZe60k6phijlq68mNMXP8lK/o0BghztijrwSYy2masWfFro4dsLGy3qQxfYi86TgMz6QFHuXsNdeZdYRHh84t5Nnl1zkYW6g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gtFN0LMDjWnvZFMC+EjkqRNe5/3LZrBLvhGxz4BKqu0=;
 b=rOSporMsOEsJ27HRiAR8Cn00UtdKf2fTZZXLcZDz4OQ1ui6IkpacIfnAbNbNi7u4VAm4FpkFxBEnIFC+chhN3xa9IZTmIGZ6+DgUcXb8Pve44q99rZRrYPkWMZXq2QfTcrrBjPfFeoCvzKxn4u4Wfm+usx0wqRdxPdDIhxtzMY0=
Received: from BLAPR10MB5138.namprd10.prod.outlook.com (2603:10b6:208:322::8)
 by BYAPR10MB3685.namprd10.prod.outlook.com (2603:10b6:a03:124::33)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5417.26; Thu, 14 Jul
 2022 14:38:08 +0000
Received: from BLAPR10MB5138.namprd10.prod.outlook.com
 ([fe80::89fe:338:779d:6bb0]) by BLAPR10MB5138.namprd10.prod.outlook.com
 ([fe80::89fe:338:779d:6bb0%8]) with mapi id 15.20.5438.014; Thu, 14 Jul 2022
 14:38:08 +0000
From: Darren Kenny <darren.kenny@oracle.com>
To: Ross Philipson <ross.philipson@oracle.com>, grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, ross.philipson@oracle.com,
 alec.r.brown@oracle.com, jag.raman@oracle.com
Subject: Re: [PATCH] Initialize local relocator subchunk struct to all zeros
In-Reply-To: <1657806088-4908-1-git-send-email-ross.philipson@oracle.com>
References: <1657806088-4908-1-git-send-email-ross.philipson@oracle.com>
Date: Thu, 14 Jul 2022 15:38:04 +0100
Message-ID: <m2a69bzrn7.fsf@oracle.com>
Content-Type: text/plain
X-ClientProxiedBy: DBBPR09CA0025.eurprd09.prod.outlook.com
 (2603:10a6:10:d4::13) To BLAPR10MB5138.namprd10.prod.outlook.com
 (2603:10b6:208:322::8)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 34146b28-4f73-4d22-9005-08da65a67842
X-MS-TrafficTypeDiagnostic: BYAPR10MB3685:EE_
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: E2eiLvORjYT8KTFoXqdQTOPAgjM7WQr8yKQRobGwiG9ahx/Sb+3VRblHvdREIap+HIagAFOk+Aq6FOHLXNbyoXZvHflUmAJL43/KyTDWDCguIlPOdTaEyHH/8s/mL/K/I1UfD3qDxa6zFa6g2WIDvCo/hQpLlB4wFTcHE/ZqRED6282fnIAay5aL/pXs3Sm+K7AY4z957o39rjGj26jqoPMRca9Wb7vCp9XNl2hl/vIDR5gsVxZUv7+bey5FAD8SWdIdAVtDRRIkT2wu5vtZPVa709POudeoECaXaM/+fCekbyu5XtPn7Pt0JRU7vsSqx0o+2kj1zu8r+y7dM3nrOlfGLApLHTJa0Xy9U2WyipEu72BWEZRCLJAPfZnfflqadgIBch0mat3TOvzDIKOo2CoADeY545crQavSxDdLCe8Ix4anKKEg0Sct7f2P5E9RLnHDmKQj0ptIok0OUnfh372DvL1OlW/Y0VKJ9IiH+zvqPRwX1NhbCCK6jz+vBQBu+rfiseETkSRU4HB5nLo1UQRC8WA4X/vGw7ZjZoz3x6udlQPKtmux7DL0VaLtKCLkCr6R1Ez3CCuKGdwK6W3bM/e9ZXBd0XjiFK3PX6TUn0vIamDLPowfZNpC901N2HV/h2SCu8rJUPlcPXLkUZFPg9MfHmR+IWnl22/HSqVoJ+1Mj3SrAch80hPNit7yGsusMAR9tuUpTGNrPImVuPWt3E5ga/xICNh5dyYIEII6U8woTPToKrB5qFxCVvvfkh5k
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BLAPR10MB5138.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230016)(39860400002)(366004)(346002)(376002)(396003)(136003)(66476007)(66946007)(86362001)(316002)(66556008)(38100700002)(8676002)(8936002)(41300700001)(5660300002)(6666004)(4326008)(26005)(36756003)(6486002)(107886003)(2616005)(83380400001)(6512007)(6506007)(478600001)(44832011)(186003)(2906002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?oljPdPHT3QG1Nf28JrUx/XtJalHOU/BZpRk5xIUPdoq+epE3OvlGNK//QSRP?=
 =?us-ascii?Q?rEmpIAsQtiHBY8WmwliqJP12KQotK4DMV8qt2W3TiHwFJ0rnTpsgEC3EvjnM?=
 =?us-ascii?Q?Dt28l6HOVDqescNiwbWZIGCNZs13YkJ+udP+E9ToXwpLfBVd822FSfegS84w?=
 =?us-ascii?Q?sbpmWzPObSbOE0TAMeXIZ3sO6EP42UwSOC76jDHSUWvKP6frdqOpAK5Khvho?=
 =?us-ascii?Q?8kP/PjKgSt4CScLq2XXo+SekFxKxO5KkxlngRpkwDLpukVnCIWQNCq4W2Z6Y?=
 =?us-ascii?Q?OfE3iJvzz6ctFLRpHKSq8xTfKSB2+IkWAW2gdUefDzdiJbcZ9pgV5rgHIjdF?=
 =?us-ascii?Q?c13L+ZStQ+0k+NLjPWOlM85FFgytVYb+X2J7b/7MlL12FmY3MnQE63q0CGf9?=
 =?us-ascii?Q?iKCxK6YVjiUm66Twa7EDtwpdJRMfWwUe8GqoAVUUlCWosuE8CsMh/eYPjg5C?=
 =?us-ascii?Q?WldlRedDZvk+CTaZ44/xyxP8RW3buEQHBeZC8v4nGZ4hTzXLtNtYxhOL9yEM?=
 =?us-ascii?Q?WXEKy+UeLorODPpKM7yx43+QU94yH4p+OdMCpKsWurdbsXGCy3RhEpX2iPlr?=
 =?us-ascii?Q?AjfGY7xnQW8aFuidJ58iEzNGrA4mJ/zRZUjrhsYRPIFTAFBZfKA5C6MgmQpV?=
 =?us-ascii?Q?zYvnKBJrTYNTZ6WekU5bs8Lvn6LyM/GNx22hQhddb55FiJ7giLiJPfcn0Een?=
 =?us-ascii?Q?BBINr4PEcxiE0fJmzk/SJsu0XZa8ngMC3oScLRtbyr+D+X2MDX2b9b0nWUFa?=
 =?us-ascii?Q?OP2+HQ96VlctB2VSiecy4wA8QBOuX2SyVgHB7gUIHaJEIGOfr0Qb9NrjBEfH?=
 =?us-ascii?Q?iNz6JGYd9AACWrQmTt8UbcWDZuky/VHuLa8U6WqwjQsyPXFlAixkMRG2TmYB?=
 =?us-ascii?Q?DBINPrScB5yMzXwFr9AcUWfLLZTb7w9Cu/6sPAmHzRZEtJ1RRc7S/Q6WuxV2?=
 =?us-ascii?Q?wiGYne6PMoTWYFEmytxQaDyY2iTlhqvWW6I2Xi13zX7K0blxOGcmTeQtH+XG?=
 =?us-ascii?Q?avkFPXqTswowQhpEn+TI+q4jwfv5tLvsqlpVti2+Dj9X6uZMX2gGVLGQ9Ho7?=
 =?us-ascii?Q?WCQPrxfwR3csldb0/Ug9Jv4zcbLXDzGVl39ip67q59O/umOTPN76zjiHxblv?=
 =?us-ascii?Q?ch0Wgh4lkFXs3THW77Tsp4NQQpHvo7Vg+hyKp73cjEgNGWfAgdV02r5uM5kz?=
 =?us-ascii?Q?+HUQSdqQDqCs4htONiyx6SxaVo/GGsHvKWD8bcFCKiS7/1dfpjbtzZbESx5f?=
 =?us-ascii?Q?8T0ntC0dADd1ySZYCfzPoODFwfr9x6RAooY6wrU3p49TLJ7UET7ixfh9o9XC?=
 =?us-ascii?Q?os+BjqkaikLIL32CafC3dKHPof8HXydse4TATXqbeEm0FrmO7JAGy5kKF8pB?=
 =?us-ascii?Q?vwtMYgHV1uJzuDoC49e5Xact8AHMBsqIAb+zxozAG7kjlffCD6+GrEQF2UVv?=
 =?us-ascii?Q?3EY4MqDorOJsS2iFklvvrr8+i6cQQJRbuP2ohpNWAqNoa+DRwc+SlLOZsY9Q?=
 =?us-ascii?Q?J894TkUQm1o5GwcOzcGqoyffKIk7tDvJJFeoHCgopaFuQlZbpFoRE3kLnfc/?=
 =?us-ascii?Q?mBT6JEu6DB2IaaFarc+Na3oNjT5JbUrwJq5/hwBN?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 34146b28-4f73-4d22-9005-08da65a67842
X-MS-Exchange-CrossTenant-AuthSource: BLAPR10MB5138.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Jul 2022 14:38:08.4669 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AiTlQTAX+UmyNeE62zxplRNp0dF9rxnhhl8ArbejMn4SSqRrBFn0RcYkeosWo8gcNV5sCdZt/A9NKAP0+8GrTA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BYAPR10MB3685
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.517, 18.0.883
 definitions=2022-07-14_10:2022-07-14,
 2022-07-14 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 mlxlogscore=999 mlxscore=0
 suspectscore=0 phishscore=0 spamscore=0 malwarescore=0 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2206140000
 definitions=main-2207140062
X-Proofpoint-GUID: 4dOwdmInr-YBSUOfyAEfS8cUEtunzfBg
X-Proofpoint-ORIG-GUID: 4dOwdmInr-YBSUOfyAEfS8cUEtunzfBg
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=darren.kenny@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 14 Jul 2022 14:38:20 -0000

Hi Ross,

This looks good to me.

On Thursday, 2022-07-14 at 09:41:28 -04, Ross Philipson wrote:
> The way the code is written the tofree variable would never be
> passed to the free_subchunk() function uninitialized. Coverity
> cannot determine this and flags the situation as "Using uninitialized
> value...". The fix is just to initialize the local struct.
>
> Fixes: CID 314016
>
> Signed-off-by: Ross Philipson <ross.philipson@oracle.com>

Reviewed-by: Darren Kenny <darren.kenny@oracle.com>

Thanks,

Darren.

> ---
>  grub-core/lib/relocator.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/grub-core/lib/relocator.c b/grub-core/lib/relocator.c
> index 68ef128..bfcc70d 100644
> --- a/grub-core/lib/relocator.c
> +++ b/grub-core/lib/relocator.c
> @@ -989,7 +989,7 @@ malloc_in_range (struct grub_relocator *rel,
>  	if (j != 0 && events[j - 1].pos != events[j].pos)
>  	  {
>  	    grub_addr_t alloc_start, alloc_end;
> -	    struct grub_relocator_subchunk tofree;
> +	    struct grub_relocator_subchunk tofree = {0};
>  	    struct grub_relocator_subchunk *curschu = &tofree;
>  	    if (!oom)
>  	      curschu = &res->subchunks[cural];
> -- 
> 1.8.3.1

