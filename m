Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pNfNY-0000jv-Hv
	for mharc-grub-devel@gnu.org; Thu, 02 Feb 2023 14:36:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1pNfNV-0000jd-VP
 for grub-devel@gnu.org; Thu, 02 Feb 2023 14:36:14 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1pNfNS-0002GV-Ow
 for grub-devel@gnu.org; Thu, 02 Feb 2023 14:36:13 -0500
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 312IDo03006921; Thu, 2 Feb 2023 19:36:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2022-7-12;
 bh=2fY/dlJncof6tQVFMplCfysnDc5We0aO5ZwpqEnVkfw=;
 b=M8HHEDo6Qa/vZrMaJZpfg31cMz7nCzKNLFbTg6iA2Tw0msoogwG7rHKB4RJ/QJXci9JG
 U/EtHo1tz35LjwONoe2hTVgnsYQktPFeGsmTqREy5F5r9mS9hT12ez5sEGpvXZOyGEYq
 fJgJPzGYoBGP+sTDsi5SyWGskp511Aa2yOAnhfDvkyE+VP5nSWada0dbvfOPdvYv5nOy
 ngfCqV2i5m0/et1i1MxWUSGosmqk4hkpCE2ggeXfJyGtS+Fj44Se82iaWaGX/QBSuPkl
 Nwb+PAWbfl02B6f/5vGlUyTsAWzJTFEkVGryGyeqAJrNT2nr3bytMjCPRHKp3knldp4h gQ== 
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3nfkfe4684-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 02 Feb 2023 19:36:03 +0000
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 312JST2k034276; Thu, 2 Feb 2023 19:36:02 GMT
Received: from nam11-co1-obe.outbound.protection.outlook.com
 (mail-co1nam11lp2173.outbound.protection.outlook.com [104.47.56.173])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3nct5g34ka-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 02 Feb 2023 19:36:02 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=E8+h/G96mXZBmvwDpn11zb4PnFNa5Q1fxQhRV6xdHSYtwCOWU/EKD0yrhPbOaXmjMsdG+yNfFvymEAqyE45Xu+5Pmyv8dF0xe6gdUrQBotFczXcDV2zmvKl3aboD/hWXEoyoVktrqtQ7zGE6TLFoiyg+1xXaaryZxJl95geNmshulZMXRsWulBtcRWAVOGPdczBNw3ALyFTUb1ykXR5QUxg3zZVpYqFRYssslKvXBVtWiYNDKS39S8th6zMdjqM0nE/iy7Ew7JL1n5sVAIXm+JHxBT8bE2KBX/solW7XkmKK/78rUvNR2JCMz9rinX+i2MC2AKqeNp3Li3B3/0TpJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2fY/dlJncof6tQVFMplCfysnDc5We0aO5ZwpqEnVkfw=;
 b=FYfRpkG6gtEk9EO5TjahY/qrfdXbB8PJTt+jriqoTM6N4DgqMOKQ/s3x1P9hZonQqOaQkVuQelHDwOqQyUKVRDEZ3RxReGE80tnEhRjP24sneon2WA9KLh5HJNJX6oobOt1Az+MykrVAOFpDaPfMmsXCbd0KZbfho2cykFrGuhouc7yrFDszOK/UUFZ/bSgvcgYvdlUI94uWqWSAav8h8OOLzFw/DESmZAzG+c/dLpWojJD6Ml99B/L0uoWcw0AhzKi31dcRCkEIEJa8kvytHstElOe6GcHmAZTHGXTwZJeksJVkVoBp5GPZt/Xg2uT07nLZMffSiidzGk42NRWeaA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2fY/dlJncof6tQVFMplCfysnDc5We0aO5ZwpqEnVkfw=;
 b=NwRla0qsX1oo9U71aF2eByazdNMJqlx/UpwoPwBOownOzKNrQP8eOA984zjFIUdutjhNIk8lMGF8bAqMwTrOn5ephojH9kUMxdFgugnfik7afciKE8wNOb9p5xiAM3zrL5SiDcwTiDZv+84+zsOZH5kHwzxI7opu12ZyKSQjyYU=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by DS0PR10MB7456.namprd10.prod.outlook.com (2603:10b6:8:160::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6086.7; Thu, 2 Feb
 2023 19:36:00 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::e9e1:fbf6:6e3c:fcff]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::e9e1:fbf6:6e3c:fcff%7]) with mapi id 15.20.6086.007; Thu, 2 Feb 2023
 19:36:00 +0000
Date: Thu, 2 Feb 2023 20:35:53 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Lidong Chen <lidong.chen@oracle.com>
Cc: grub-devel@gnu.org, scdbackup@gmx.net, fengtao40@huawei.com,
 yanan@huawei.com, lichenca2005@gmail.com
Subject: Re: [PATCH v3 1/5] fs/iso9660: Add check to prevent infinite loop
Message-ID: <Y9wQmZjnBJsgxpRb@tomti.i.net-space.pl>
References: <cover.1674238184.git.lidong.chen@oracle.com>
 <81879d1fead0c199cbfaf12ff548e0f02784549a.1674238184.git.lidong.chen@oracle.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <81879d1fead0c199cbfaf12ff548e0f02784549a.1674238184.git.lidong.chen@oracle.com>
X-ClientProxiedBy: BE1P281CA0124.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:7a::10) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR10MB4822:EE_|DS0PR10MB7456:EE_
X-MS-Office365-Filtering-Correlation-Id: 1367bf3b-6792-433a-c35e-08db0554b67b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: xzTBLF5VxG8PJNND4A/SQVSDesrxn9XRQx8EwjHc5snUpVmKct0sOzyS/nqXOXJJePhHePFKVs13a9BJdlKs6E4Tpjt7+a+G0CYr33kl6k+i5UygUT9aYXB0pAr2XvRyZTkK8bUiD1y9BbEN2gvfylBCXP0Bg7BJqQBEo+h+Dv03+1IANbfUffJJfPeyTHBdfaKrb4WJNdeBXf+8n1yvTwUNWQM8xm+2U46bblBpc6LjsMsGKtDaHzBnlhT1aksMDfEiQo4VbRvl4ZZ44hqkDqBqzRZzv/6FpMShSaz/j7j93jv74bqg40VoF+eWUprU8aJjzSgnUdHROOiqQvgph44YaRjF7Xms6zuOFC9faMHXuXaRGETxYwtyFBzxs2mhm4ix4p/aqei5KAISQZWMAjNuLjtxjiapczd/OIeFnQNB06KEFYGq4qi5YLGtoUM91HcMZNdvaUGVCaG2hhMk53BvxhsERqc4dU71ay+Wmr9zPfCZhJKUThsXiXSO/DoW9RWvQrilaHUhxl1AFTou1Ze+BnocyUZ5gxJhz6AqLqoBwBxzKPPMtkspuZZyiQTNi1MulXp4a0ATJWkzHYQIHsUEXi+09qHtrB616OApK1Sp2Wtty4AXWUL0tSMA0qteGK0rcydUe7Y9W7Hdip6hfA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230025)(396003)(366004)(346002)(39860400002)(376002)(136003)(451199018)(2906002)(83380400001)(44832011)(6862004)(5660300002)(66556008)(4326008)(41300700001)(8676002)(8936002)(66946007)(6512007)(66476007)(9686003)(6636002)(38100700002)(26005)(186003)(316002)(6506007)(86362001)(6486002)(478600001)(6666004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?nrIckxerh4I2IgdgkqlSJQ3E1uwCpJRKoiS7Dvt+pEZSq6ihISxF3AuftBf5?=
 =?us-ascii?Q?CENC+NGSQ84HDE0b5Je/VhuQMIZaPWjKjmKPYZ+ooV1S4OfnYK03bPUi/g0E?=
 =?us-ascii?Q?+uWBnwRyCv/cAkjJEhSCkITZHfiDP+lhtlf3LdH8y6pt67o+yKlk7n9jcRmX?=
 =?us-ascii?Q?redoP+0j6i2HitTLJYbkZDnH+U6304YXfsJG+l+ZIyRiX+MpEHvyF+BJ+0+/?=
 =?us-ascii?Q?ZY/klIYdj+M53s1YlKAP04LwsveiRjBwQg8QIJ1OJnxsfToTKJuDpzpxtG1D?=
 =?us-ascii?Q?N2iycu1REVMSlaMA8KqzR9lNszURtz22gUi3MtMFosbWFmqgVUFA8WFWpNzo?=
 =?us-ascii?Q?A33+gSnPQwVQEtfsYkIg4O2GHII5TCgWqO7h1JDSFVhL8dduMPul8THbuGLh?=
 =?us-ascii?Q?6hFecZI2IH9iSdZ92nrpGTzuF0PvACHFdizSWxY1PEuKL6u686inHyTe5rcv?=
 =?us-ascii?Q?WTkkE+0ROHdmeazLhXiBiBjv8M4MJUE2De6sJA5TGdiAcdi+kfsqZ/wX5Cjx?=
 =?us-ascii?Q?0jhp2oyZkWTQj14swZj0Isl+hOEGRQ2RUjRuk+jB7iekHEuWNLz3zBoIn+ad?=
 =?us-ascii?Q?63aEzHiKDzlTAuyjuLGuSWo257RzWyzTlYaiQ7/trPVJ3Ln1DiXo+AMyF6TE?=
 =?us-ascii?Q?jEKBuOiuGCQB7hALSgyOrw7Hwr8/Qv3uNS5O3tiN4Uu78KuJHXOkEDcOZ1m9?=
 =?us-ascii?Q?m/RoBEpPcp9OgEVDRCjnrk+N1STylOBuc2kQH39ZKr3RA0nRpDgR0MWQahS8?=
 =?us-ascii?Q?512r+GTE4EbOXH849ibLdcIkMFE6LIm3fDfhM39Yib3fVEFNJW4RaiXAov5G?=
 =?us-ascii?Q?M5E/WcvTdpeSmbmyhYTN2JUIg36WQ31LU9fXlTyD9dhHqIFzBE0gE9TMRJql?=
 =?us-ascii?Q?aW2I10Tt1zffJcjHSJJKj+AzblM2uDwaXva/VdXSUodu6eq9Euo0lZjaQcA7?=
 =?us-ascii?Q?ALaYKDCGgLGQlECARt8IpDTCRSNO7H5HNZnerxwKugoYCMsk0ZzvQLbdrCCL?=
 =?us-ascii?Q?KdIMp7SIhT8Dn2ZOBt7eUmlLvVOGIoixJKXyFxoYGb0x8qiWNl9U2aNM6aPn?=
 =?us-ascii?Q?ruXV+MUW2xPPP8CglwK/z9FGp1ga9v6edVbKnOM3hs89YlEoA5SF+s/swyPO?=
 =?us-ascii?Q?ulJXVRIDks3pdKpkl40+dM56C5Gy4CevbIoCT241iEZ59hHk7+9QBDRIca10?=
 =?us-ascii?Q?JKNpJkvjZdkB3OdauAH8/nLU8HKqFo+aqc35BtoJCXO21cakb6T8RMkAdk5J?=
 =?us-ascii?Q?814IdNFsv6SxWKCoq+1w40Js/tR2IZpNNI477kECUpnZ///G+eKHFcnvSbuf?=
 =?us-ascii?Q?MjBOtq93dToO9lH0wukSjE8j1ZdXQBLWtVF/yqtMD+fO/0nMO1yiG9V0wYOM?=
 =?us-ascii?Q?YfSBUNVyE5udtQgsojmJ7/U9g6hMKGO3SoOVnH5C2jMkIj8fUc/R3ovxw5D/?=
 =?us-ascii?Q?qb6TKP1Jj+tfur6eYB0qGKKftYLnzFqwTiPiB7fe6/+JOpDvXQYUWXPKZdG6?=
 =?us-ascii?Q?6SfCzEnhzBfc5w4J1mksdYprJXiu7NZCgh29ndwnjGk9gq6N7Ejf5Jcdl/P8?=
 =?us-ascii?Q?oa+hg/NmUqJbSZbXhGVhyR3miHkI48yMPtnpuRcjUfZ8DWRvr6HPMXO9yHgF?=
 =?us-ascii?Q?Gw=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 5e93foQhui+bvi2IEmEy32e5VZGOvTvQLX06uEM81IoMGSbBK1E6gBylDE6S6Yq9+yqhJJvNLKAoi2lABLtAVaBXvQMYMNE1k9B/AnnPkVwSSpDPDyF/yJT6pnw81mPpm0oDphjs3PUask4wfZNRgzLr+0YAuf0bzqRIHTaEv+S2ri+DCQDHJvDVJ/rhJ8N1AP5Z78d1zrB2KntXQXR5NP8LFC2R27YCv3p7D5Vtl945tREUezC/Qa8uQLPd5vudXTNiYlVc/qv7AtPev6uLdcm5wodR/XgDGrdxC5BugilgJw2Mv1Wbq3USnrDmhKrzIGkF3vyA3SRkbbCpB0AKoO4lFBVofksPjIpw9SKHvQlrJf5W6paZQChJJlk0Hgabx0ZtbRKJa3eNyb0JiLt/S3kbqT1L2KJoJIXiJZhetcwqHOxgoZmd8009QvK20/yLkDJFXw/ptGWkuPoXyKYWYFLr+IwkeNfd+W96CNfCWCmZKkWXaKHib1Re+cyyGnQC0Z2kTT6yjjHZ+EC0spxPp9oi4oyGWMbAQwHVuAd4Tt5nJNJEJIc1EHZ4agzHD4pPkwGovbh3qpZPyTM44VGcNoG9X+f6uLker2vHA9fI+WUZIZT4n4BAqDIA3iutav60OPUsmF+qj1vARpqiPN48zdPss9EE9h1Y7CvcDS0aYsNiYbIbs8U43DhD7NY+eVJvGslpDs+gHypy5yaPOnossLWP1Huq8yx7JfoHlkuvJDD+NMsdXQT3kKS3FFpXszPXNe6NCokTPOUw3wViRD6DDDXs7PgNJJSIwRdUbVjL9t7F5k2OeuXlg7Pyw8cQMTpe
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1367bf3b-6792-433a-c35e-08db0554b67b
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Feb 2023 19:36:00.2044 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tUhvPP4CYXguHvRzrKD4ASW3/Eq8kGdDpwttYnU2sD+Lc0L5PdpJPgVgcZaJ4KVCd5GlAFtAfR+OSOSleOj4zA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB7456
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.219,Aquarius:18.0.930,Hydra:6.0.562,FMLib:17.11.122.1
 definitions=2023-02-02_14,2023-02-02_01,2022-06-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 malwarescore=0
 suspectscore=0 adultscore=0 mlxscore=0 phishscore=0 mlxlogscore=989
 spamscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2212070000 definitions=main-2302020174
X-Proofpoint-GUID: EFi9TDzSMMGFL6zupK-rFaNiPxn8KQs9
X-Proofpoint-ORIG-GUID: EFi9TDzSMMGFL6zupK-rFaNiPxn8KQs9
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Thu, 02 Feb 2023 19:36:14 -0000

On Fri, Jan 20, 2023 at 07:39:38PM +0000, Lidong Chen wrote:
> There is no check for the end of block when reading
> directory extents. It resulted in read_node() always
> read from the same offset in the while loop, thus
> caused infinite loop. The fix added a check for the
> end of the block and ensure the read is within directory
> boundary.
>
> Signed-off-by: Lidong Chen <lidong.chen@oracle.com>
> Reviewed-by: Thomas Schmitt <scdbackup@gmx.net>
> ---
>  grub-core/fs/iso9660.c | 21 +++++++++++++++++++++
>  1 file changed, 21 insertions(+)
>
> diff --git a/grub-core/fs/iso9660.c b/grub-core/fs/iso9660.c
> index 91817ec1f..4f4cd6165 100644
> --- a/grub-core/fs/iso9660.c
> +++ b/grub-core/fs/iso9660.c
> @@ -795,6 +795,15 @@ grub_iso9660_iterate_dir (grub_fshelp_node_t dir,
>  	while (dirent.flags & FLAG_MORE_EXTENTS)
>  	  {
>  	    offset += dirent.len;
> +
> +	    /* offset should within the dir's len. */
> +	    if (offset > len)
> +	      {
> +		if (ctx.filename_alloc)
> +		  grub_free (ctx.filename);

The Coverity discovered this hunk was leaking node memory. I have added
grub_free(node) call here and it stopped complaining. Now patches are in...

> +		return 0;
> +	      }
> +
>  	    if (read_node (dir, offset, sizeof (dirent), (char *) &dirent))
>  	      {
>  		if (ctx.filename_alloc)
> @@ -802,6 +811,18 @@ grub_iso9660_iterate_dir (grub_fshelp_node_t dir,
>  		grub_free (node);
>  		return 0;
>  	      }
> +
> +	    /*
> +	     * It is either the end of block or zero-padded sector,
> +	     * skip to the next block.
> +	     */
> +	    if (!dirent.len)
> +	      {
> +		offset = (offset / GRUB_ISO9660_BLKSZ + 1) * GRUB_ISO9660_BLKSZ;
> +		dirent.flags |= FLAG_MORE_EXTENTS;
> +		continue;
> +	      }
> +
>  	    if (node->have_dirents >= node->alloc_dirents)
>  	      {
>  		struct grub_fshelp_node *new_node;

Daniel

