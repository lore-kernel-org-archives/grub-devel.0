Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lHtGN-0002EG-ED
	for mharc-grub-devel@gnu.org; Thu, 04 Mar 2021 14:03:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:41744)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lHtGL-0002Dv-UP
 for grub-devel@gnu.org; Thu, 04 Mar 2021 14:03:53 -0500
Received: from aserp2120.oracle.com ([141.146.126.78]:36596)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lHtGF-0007hq-La
 for grub-devel@gnu.org; Thu, 04 Mar 2021 14:03:53 -0500
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
 by aserp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 124IsOc0047938;
 Thu, 4 Mar 2021 19:03:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2020-01-29;
 bh=d6q+aqb4O1E/r1LoccIPz++rSHylqT0VLm/8khJjvDk=;
 b=csZTHnOMEmlljczReqLPXh4igRtj5rBuiXFyL5phIqDaMXvNCNaxtpu0S9bl/vJm4Mxz
 aHiCnqwqWfM4iPsGYgwN7kBnGvNA6Ab4/GyepzLhou9zBJA+b3mfZdfnqZ4Nm2j9cHjX
 /pk0ddFUP+/+rXBBs02z7iQK9Xj6XjIjmfESasi8VZe3MXJGMWIpv268C69F+/1tL9tL
 AUHQtyX5TuorhelKqHho9iaJ6Wb8hgKAJVLe43nnsbZfIerAmBxCenNcCVGtvscBG9KU
 MLWSYm5s861xl4LPghEf6CeudcS/rz7ezyidqbyFIeBpdsjuh69Tp8RKypppkjk3agKF DQ== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by aserp2120.oracle.com with ESMTP id 3726v7dp48-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 04 Mar 2021 19:03:45 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 124Isi8F138639;
 Thu, 4 Mar 2021 19:03:44 GMT
Received: from nam12-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam12lp2046.outbound.protection.outlook.com [104.47.66.46])
 by userp3020.oracle.com with ESMTP id 36yyuv8915-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 04 Mar 2021 19:03:44 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=e29scIYzPuiUtESaItSpdq+cOc8JqOuaj1cO3AOmksvYYuErK9xoTk8fFaI1YikSh9DF6Gly+bLw07COjFW1qpLG+sElxshtEjQUMibKEuFgXyMGDamp3lcRd7rgzaFdMsuyRxdXE/CuaDD0sVN/xd1wve6ZWc8e05X4v1iWipqWKjYMaVmlUimxJkiFJdG0xInG/8n4Jg3xn92gytbdIIy98f2tRPbkSS/8LBONO8S269qqFuaPxRIAmbMdbs+W9c3/uTE43IZ/Rt7lQy/jYNeeo9jsfizlTZxTqOQL/eFA335mIcwx22eI+NK7T9BzGHWgliXMmwrEe5xgUpqIWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=d6q+aqb4O1E/r1LoccIPz++rSHylqT0VLm/8khJjvDk=;
 b=SK/5Uz7ZUz86XUFidmvwMHBGmc1QzKdN9N2fV+H/1hwWJ8voe5ycsNW/N50XVVKSFAaTS9FzYSeWkZmrxdvCGspP9I6YEYgg65b9vdP1rIc2x9OTGjJ/AZ7b4V2ofoj+D1e0RZuOPHC4k2iQkfg8l/sVYOuR3KhJGDnKJAC0MS9Zc/oqpPE0L9sl7T+J5HMDO0+XZUbK4a8fEI4DygxJAsqGF/YwlMDCCWPXPiQacHw1/NGebnMIi1KWiPVORo/kvrpqcXhlRDG1xnbmMSZ9NlrS8iiAH9YwMO1NqefLewQ5NCNDSkJl3ZXo6WQY/GeYFK3zOyOk6B/rxwNFdWWkbw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=d6q+aqb4O1E/r1LoccIPz++rSHylqT0VLm/8khJjvDk=;
 b=ZA0AOPHQ0IER0nV7PQUIuUIhTyWm56jeL1suzxCqFh6e4Ro1nVeS6TZqmn26UQMG0GbZFp1bsnfWRnZ+cSxX1Tcq/bkHCn1fTkgsyQJ/6cP2JLYHcuVDV5icmNFU32TEaCtg9/N9KG2Y5I9rkECI8vnhMWhyQmKnn2KmN6xN5sI=
Authentication-Results: efficientek.com; dkim=none (message not signed)
 header.d=none; efficientek.com; dmarc=none action=none header.from=oracle.com; 
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB5253.namprd10.prod.outlook.com
 (2603:10b6:408:12f::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Thu, 4 Mar
 2021 19:03:41 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Thu, 4 Mar 2021
 19:03:41 +0000
Date: Thu, 4 Mar 2021 20:03:34 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] style: Format string macro should have a space between
 quotes
Message-ID: <20210304190334.d6gnyll4oizmi4ok@tomti.i.net-space.pl>
References: <20210304015104.524019-1-development@efficientek.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210304015104.524019-1-development@efficientek.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Originating-IP: [84.10.22.86]
X-ClientProxiedBy: AM5PR1001CA0024.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:206:2::37) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM5PR1001CA0024.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:206:2::37) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3912.17 via Frontend
 Transport; Thu, 4 Mar 2021 19:03:40 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 62b7b8c2-7085-4046-3d69-08d8df4039a3
X-MS-TrafficTypeDiagnostic: BN0PR10MB5253:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB5253D6E3725D4852AC324006E3979@BN0PR10MB5253.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:4502;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: lcz4RJXgKEyQWjU3pPTpi7udcsWE4+uV3rRz4muPyEoYon3qUvWEOCLEII2J+MTP4Cv3auuqOLVdXu5NqGHe4wTH66cG92IUe3nBlZRn95Jrwjk7GsecZBB1XRvDJ67Lh8cbUm+T3ZvTuxM7OlzEb5rlABPxTIKOC+wxPXyxC0VS+l3oPQvC3GIsxiUNVJo+mdkYVa8+zFgrAvvltGgB3cr3Lfgy1kyHlU8BJwONf4/wPRilnF2Nqjp6N2dnWcJKetVFRspFKQroia5Nhi0HSzyUG3h2XicW4q3JNrKjRa+mYhawllM+uGeidGyYEmTAkzQCtGvbDRaq0/U1GKPkXFB7ScGtazBuUvqlsEYFtiV6fOGUVnAzmo1mqVXn4xnoe6BMT/VBBU6yZ/VucY/5ujc77F4PVPz4GVNNHnXK1OI08QFxAEp7Zh5UZdbK1/ZZcGp3qUuCrEAT6LgG8G66e8yOmlE+MuYj38gQIYkLMAL6IJkd90sPnk05gOOEHKSTHmfxoxRUkfETxEvUrqcKGw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(39860400002)(136003)(396003)(346002)(376002)(1076003)(316002)(956004)(2906002)(83380400001)(8676002)(5660300002)(4744005)(26005)(4326008)(55016002)(186003)(9686003)(7696005)(52116002)(16526019)(478600001)(6916009)(6666004)(44832011)(6506007)(66556008)(66476007)(8936002)(66946007)(86362001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?NNpKbjuAzi7C6E41iw1E87YP6RDP8W0NyL08T86qrm6NinUJ9BtzVEA0Ewym?=
 =?us-ascii?Q?RsRapXEOcaoK3ewytRNohGmWIbCABXCiBalq4dRXipWUWoYfzSKjNN/wwG8w?=
 =?us-ascii?Q?k9eLhFPYsou7FtHwlslJLZ4aooX/Yqh4k6JpjUrOIKfAOm+u5CZbtxf2nzie?=
 =?us-ascii?Q?iVJQDi4q/BbChl8ZH54kj4/48pubjEf3Qs45f1KMW0cB+uRbltuyySCGlWTf?=
 =?us-ascii?Q?VV/Ajrjwe9P+cRsWKQbPT5/QWQDzpxB+Zg2up35/yYjKD4nFliWkblo6c8l3?=
 =?us-ascii?Q?AhY5RZpkBF1RMTCQLlCGT1beuhkcqFk+wxXjW8RT0+NarDS28OlA7o5PEKeL?=
 =?us-ascii?Q?8YUlKDIlTN4TKAKvttbrl7NtL1MOLBav5B5GSYkMizzZq/b8dxoBKKwsDUqW?=
 =?us-ascii?Q?wbpiqU7iVWilPBrKNbYJZQlo5bjCJTOsWjqKkNCbQYlBKCsfRbEcmxZ9p6l/?=
 =?us-ascii?Q?0OT8XdpZnkKXdGE63g7rkz/NVdsMMirpnbmQ3Mh2SzDVSp2nIg/ZltVkgKmN?=
 =?us-ascii?Q?keo9MapK3Xim5cLkaVfojsdVIX9fSTOX6yEzs/jEs/mxtFCRSAVo0HGjsZJj?=
 =?us-ascii?Q?GqtQx4x3Rkx/zBMBLhkVqHqeBhMyxC8VI8KLxi1Tj9Pmmh9u5vrZiAZhWc4+?=
 =?us-ascii?Q?P8Dm+5T8X5LzTAJ3Ud4ExVUwsaK20xoaovngtly5jCmAWWFpUppFu+9Zbbdy?=
 =?us-ascii?Q?Oimd66jhFwVnrVMOgQKHKhmeBc1wIv8ElUFI6XKZwSjkwLRv2DZTNpkNkGNw?=
 =?us-ascii?Q?TEq9cladgsz8Z6mZ5k0WiHvNWFqfFw5O4TS00lLv/fRrSWyTkWkwP4FfVMrC?=
 =?us-ascii?Q?/9HUZsZQShDmT7yfwpLgibbVpDvBtmws1qHRVJOllaM+mbDTnVIj3+r0Y3kG?=
 =?us-ascii?Q?zkBvDJTiySfE48xQxLJOGQXJKr8WNnt0i8KbtQVjhJ8bwcSURSE0HmKM/XhQ?=
 =?us-ascii?Q?fSdtF0twZno7N70dP6oE4E0Qb14KkYMDgSr2Dw3QjiYhHT+5YGVQlznMZ4vF?=
 =?us-ascii?Q?7/vE4+PZf5oy3gNMjbrypkXKgaoSmKeXzdhRNgKTKSotqr69zdRaffP4WYep?=
 =?us-ascii?Q?WXzbzJi5CYNx5XHnA/vdFylPB2RTshQUuydLq3yNlisp07hxIlHIaAqa+5xU?=
 =?us-ascii?Q?pt5cruQzBzGmUGPCcqwmReIuQOvpT2EW/fWrjaTQtqq4UVNExvU9MaEgTjxx?=
 =?us-ascii?Q?XvVySXIqYhEDNr+89CpW8oqjmM3sCnjEtVftnf54r7UtjFqgptYkatV1wNX1?=
 =?us-ascii?Q?OBXHKxEEHIdM8pkwFLOLOov13QxFAVQj7cVP6pxdR8aRz6LVGxbLAfFnfLon?=
 =?us-ascii?Q?z1m9dNsalHZz1pUxaC81fVrY?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 62b7b8c2-7085-4046-3d69-08d8df4039a3
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Mar 2021 19:03:41.2134 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xlG0vCGOhzIN7c56opCGXHTg+XWJlZXa5uuoy9q5UtHJYTol5tPo2Zi58gbQv4dvWTNzBfOtPVM0Llp7m5XMYQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB5253
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9913
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 spamscore=0 suspectscore=0
 mlxlogscore=999 bulkscore=0 adultscore=0 phishscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103040089
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9913
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 impostorscore=0
 phishscore=0 mlxscore=0
 suspectscore=0 adultscore=0 malwarescore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 spamscore=0 mlxlogscore=999 clxscore=1015
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103040089
Received-SPF: pass client-ip=141.146.126.78;
 envelope-from=daniel.kiper@oracle.com; helo=aserp2120.oracle.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-List-Received-Date: Thu, 04 Mar 2021 19:03:54 -0000

Does this patch fix all such issues in the GRUB source code?

Daniel

On Wed, Mar 03, 2021 at 07:51:04PM -0600, Glenn Washburn wrote:
> Signed-off-by: Glenn Washburn <development@efficientek.com>
> ---
>  grub-core/disk/luks2.c | 38 +++++++++++++++++++-------------------
>  grub-core/fs/xfs.c     |  4 ++--
>  2 files changed, 21 insertions(+), 21 deletions(-)
>
> diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
> index 7460d7b58..125e8609a 100644
> --- a/grub-core/disk/luks2.c
> +++ b/grub-core/disk/luks2.c
> @@ -272,7 +272,7 @@ luks2_get_keyslot (grub_luks2_keyslot_t *k, grub_luks2_digest_t *d, grub_luks2_s
>        grub_json_getuint64 (&k->idx, &keyslot, NULL) ||
>        grub_json_getchild (&keyslot, &keyslot, 0) ||
>        luks2_parse_keyslot (k, &keyslot))
> -    return grub_error (GRUB_ERR_BAD_ARGUMENT, "Could not parse keyslot index %"PRIuGRUB_SIZE, keyslot_json_idx);
> +    return grub_error (GRUB_ERR_BAD_ARGUMENT, "Could not parse keyslot index %" PRIuGRUB_SIZE, keyslot_json_idx);

