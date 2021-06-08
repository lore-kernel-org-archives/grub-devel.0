Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lqfcb-0005sc-FA
	for mharc-grub-devel@gnu.org; Tue, 08 Jun 2021 13:34:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:47684)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lqfcZ-0005sB-D9
 for grub-devel@gnu.org; Tue, 08 Jun 2021 13:34:35 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:1142)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lqfcW-00072J-Uf
 for grub-devel@gnu.org; Tue, 08 Jun 2021 13:34:35 -0400
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.0.43/8.16.0.43) with SMTP id
 158HYAqI001364; Tue, 8 Jun 2021 17:34:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : content-type : mime-version; s=corp-2020-01-29;
 bh=hS67U3LcO3dk/Dnuc+0PeLHBF6JkghF6jNQ5d1G0tek=;
 b=gp6K32Uerg8AsdXgcHHVLrO950066Qljmbq0AVF7ccNH6fU5Gr11gXe3Yb6oB2HeMoV8
 hgPVfPDr+oE3iwxqTIhGZ9wSBnFmMhNq6kvNDRqnxT0cto0q+T5lt9xWFd/tL4bX8KbN
 e3k8TDym8mluOMLdnL8dDCTm6mO5IOQS+Iv6TCKEBbIk3N7T8bG+yM/iSFpp0tCtYdWS
 8J5s2tVHPSIjw2BpMZaYby4q3uEQx5TecOdvXAvOEDErzx/1tmv259CeboqsH4Ewzw3t
 1dF7ozJkAcPdTOqMo0fDnpJCJ3kOuv1cW0DgtwotJKzBtjLuKJQujsZC2AmRRkyuJeEE jg== 
Received: from oracle.com (userp3030.oracle.com [156.151.31.80])
 by mx0b-00069f02.pphosted.com with ESMTP id 3917pwgrng-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 08 Jun 2021 17:34:27 +0000
Received: from userp3030.oracle.com (userp3030.oracle.com [127.0.0.1])
 by pps.podrdrct (8.16.0.36/8.16.0.36) with SMTP id 158HV7OL129090;
 Tue, 8 Jun 2021 17:34:26 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2100.outbound.protection.outlook.com [104.47.55.100])
 by userp3030.oracle.com with ESMTP id 38yxcuvfst-2
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 08 Jun 2021 17:34:26 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=PcOWNmziJAaXTdiIaQ8O59w9WuwkvBIcW1/FnHR6KP2M94uYg3ZKpeGOU5Q6SxcG5UQXk2S5RycwgwBfznT4LEX3fB65Kn3dhCAQ5e3EOGaxnLK1LXOAox/U9lD3gr7n6vrlmHB6hLj/yKqmmVM7eP7v8Yles7ybxNKgiFcc7KumJhBhsPvrH/RX8K/Z9XR9neoxun8a5l4swHIFnKZUOA6sNW+6oHG4dB8VzjemOFmneYS7C0ndHbg35AV83V08z1RXlvgGOF18JHI8taWzP25EgHqdUN22QgrtyU3hboAAQ1svyxaMVef1hXTfYkba+LgXLwKF+1WaIVvpE5PoYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hS67U3LcO3dk/Dnuc+0PeLHBF6JkghF6jNQ5d1G0tek=;
 b=lDvYXzJOuCS3mFTvasDpc58zKdr4LHJzM7GhHYXojz1XEEZ3+OFKrxLnQVCAG+8u0qwu+Em2JpqMtio4xIfQELCdJkn1/XWUXCWSfSt00xo4E4QBuyBfD4cYGbxM+vho7xWFB+Z1k7XeIdvCQV9nbtcAjvwSUna+pBPfdNYEtVqzVX1ZnewPQk1YMua1n7mN5vV2/w7DfIwf+pVJbTzLfEev/UXRGEQE8QQAoN81c14NGQqAR9Tz4m5uPkJ63ipxVcWnEvVVJVtcXlRLcMpdMIQ1W7vu4JZ2WfVkcLkL6C0ogy4XQd/3mOs3hrh7ivOjswwCPx5XKjaqvk+qn0yz1A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hS67U3LcO3dk/Dnuc+0PeLHBF6JkghF6jNQ5d1G0tek=;
 b=WsEdWTOLSg2FW2PMxhN2ebq4uI/MpLth64FicthdnkxY33dfAmXDnBmO05fqMIB5llJpStuDJPJV2xCsSefsNkpZOPVqpzwcBSzhhh7wb8wOImjlYpQA4S/d33cfA4p7r8jjpW8TW8KGRRf9ny9//c27SKQeAwdyhnlzIpb7rko=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB4950.namprd10.prod.outlook.com
 (2603:10b6:408:12a::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4219.21; Tue, 8 Jun
 2021 17:34:23 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::ed56:7043:6d81:8547]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::ed56:7043:6d81:8547%4]) with mapi id 15.20.4195.030; Tue, 8 Jun 2021
 17:34:23 +0000
Date: Tue, 8 Jun 2021 19:34:15 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Cc: alexander.burmashev@oracle.com, phcoder@gmail.com
Subject: GRUB 2.06 released
Message-ID: <20210608173415.wfzcvysid5rnkdnw@tomti.i.net-space.pl>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature"; boundary="5x6eaco7zs2wrwq2"
Content-Disposition: inline
User-Agent: NeoMutt/20170113 (1.7.2)
X-Originating-IP: [84.10.22.86]
X-ClientProxiedBy: AM6P191CA0102.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:209:8a::43) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM6P191CA0102.EURP191.PROD.OUTLOOK.COM (2603:10a6:209:8a::43) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4195.20 via Frontend Transport; Tue, 8 Jun 2021 17:34:22 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: c366bc99-7def-4850-9f40-08d92aa3a792
X-MS-TrafficTypeDiagnostic: BN0PR10MB4950:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB49500B8D0A3128AD614283E1E3379@BN0PR10MB4950.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:8882;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: oiH0eM0nF2CPfdHDIb8uQmsCu+9NiSY4P5b9JaQ5KnKkvyhnceJwXSS4xL31l3c+fUtV4yoVl9pdG29cpaWKpj0IwzxykucXjQ5Sf+Vy27RqlRKas4zIdhRFMeidQPHm3WMiMn0otKze7Kv8dVWxM0RS/JTJb4+CPg7wtbJ8W2TAyQEoYSh29tgIHBPPgt9k9WcGV/FK5wj0Xcp94J4Wf8fINZppkSflzolAa2yB+wXgwbwlZqMbaA/j4kyEq5SCTP9e973WsWWvWfkX5FK2WHpnBMXbWi0dGMS/00C0t28D3fvhGaHCPR7Y7PajeQftH9mDGUD4wy+RcFWH+0is0L11EOpPiRtoR94rp7O3Ylgi2eFw/lBZBrlR5sfhtJSrRnTp/efBEgwkoVvPBAjLJFN3raMmOFiXDZXpdAy4woL42n6jrUu6JuMNXcRR0bA8unROerOG3sr1zTGtdm7hpHhFMivIBUluCXJ03dlLqq8DJrTpENalrrrerwnwcv7p6djlGEGoDcUm0R+pwLYTF+qxpg/zMmjiDmkcl/ub7dMTkTXLzISCNV43SM6CaNmfr5H4CUu1HMxbreBtPrcpD7Hyyv4HxDfbOS/oTkYw/oCRGe55W4EQ+ysa+L/uJ+mluup/z8ndL//vSCF9lcH7vwxHix2rwGy+EtMDzXekWFgYfS16u6vWzUJf6sFD+0ieFanTgeIue/2Smwx8TyPMYo9VcGYAspnaKv6ewAgT0mRUdMRntRtoDkv2IPLAchFB29cDglIx/KC8f7F8yScwcrki5S39a6jH3pzMMkITreNcRq8TkSXmokVR6HPP9t8WBpsCw0ILrqYzR6UIZBOkJQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(346002)(376002)(396003)(39860400002)(136003)(366004)(86362001)(6916009)(8936002)(478600001)(966005)(8676002)(4326008)(6506007)(38100700002)(6666004)(5660300002)(316002)(83380400001)(7116003)(7696005)(52116002)(2906002)(38350700002)(44832011)(21480400003)(44144004)(186003)(16526019)(26005)(1076003)(9686003)(66946007)(66476007)(66556008)(55016002)(956004)(2700100001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?mtNeoRnBGUWM9v9EMOvzAZeC2fDPB3j76TqOmSIwWKKmMYtAF4KSwGIlaFGg?=
 =?us-ascii?Q?0t/7QlnNek7dMgRisRWNiY9JXbrwvO1sSnTZ+twUJeQYlY5+qw+Y/4C/MNFv?=
 =?us-ascii?Q?5fV+0fOkmplYIgvQchqpudllUMIiXkE4iXOFM4PSd9lLMC0smYLdvF3Nagh0?=
 =?us-ascii?Q?DvU3Zos5qPm5uxst7wAO98OZpc+5C3Nr4zut4+xgI5Q28/Qph1CrMPtHiUvG?=
 =?us-ascii?Q?EkGFWKvjM9FGJzw/ciaUaalmbZUS91dzWCDa5xy+/kP19OarL4wgBxX4y/3h?=
 =?us-ascii?Q?YX2jGY7Oh1WsgyAzjBSMa7kvQcWoJkgT4RMmgdPkgzj9z1XXvaclDZ3yrAcr?=
 =?us-ascii?Q?JK0NltpS0lA/pYQ9IF7YBQp1Km8rxt5dimck2Zf1gf96q/MCj8fWY9eGi943?=
 =?us-ascii?Q?YYH6yokkxzN8fzWZGEzIqBrp/ZwylWwCTVntcTEnzdvIDShrJ7LqJcYkL8GB?=
 =?us-ascii?Q?hdtjPxQmIih0E1wp/NTtkTBo7wHrTWF/PcOHa13F2nzE6eWlaw0FqDQo6UbB?=
 =?us-ascii?Q?prCI2FAz3uN4BooskD+BrbXs8xeN3H//OJ+WZhCuo18DRgKXGXHTLitnsA5F?=
 =?us-ascii?Q?xYjErZ8KOqOK+hhmoIMEfGoVqHKPF3jhPJ1TEcRFBUtmHEfw1jO7t7Ft0R9g?=
 =?us-ascii?Q?epLdzQ5AglPSvZ2p9cOEO9cAl04HnrBuOOjpobD8HnrzTl+6POUGDmYLoQCk?=
 =?us-ascii?Q?9LiVMIAX1SUlU3uFQSzQ62cxRLKfLLufl/pdaA0Nhn1qtPHZwz9HYjS+XnuE?=
 =?us-ascii?Q?3dINnLPnL9BEPqnbj0SBXuN1UfUh4x1Qg8z44Fy24u+HGtFQcnCLPJnT86LD?=
 =?us-ascii?Q?Flo+2NZqdUDV81USsDUidFZhehRzmMfgBo71QeDcGg85cRnkfy3NG64S5Zbx?=
 =?us-ascii?Q?Vzkv4CpI/WmzIbUGk2Uiqz1eLwZQ6PyFPHfJV/EG+m0qJ6uIbEd/1MfAk4JP?=
 =?us-ascii?Q?kQdpbpMjWpmXGt6sdBn5eOdPYrgkZLcsZXNmgV4HQ769JV8wzH4CJYE7b7rN?=
 =?us-ascii?Q?jglI69WDHGynahaxKfLlBOxhmFZbu5VJM2EM31A90pzbOtdtvpmbvckaDi7c?=
 =?us-ascii?Q?MqXRWN+891uPVs9AUC4iQ/H9R+Khy/od+pncDlfo372r8MwsK6BSt/bdyZ7X?=
 =?us-ascii?Q?eGSV6qkKndmlPdIC+9fE4GBBWqwazv06f96UE5JtYe85w5+cjhNzNZQFUDJu?=
 =?us-ascii?Q?CjL8ZbBKHRTcztuJAq/QnBplRI+GO2t7BnrHLml0+yfboQd32smzoM0WOuHM?=
 =?us-ascii?Q?Jw/TwvLZBIdCMtdL4fQQ6zuMzyEoU61858tZRKO3GH5D66zAoCgVZU0tE3cm?=
 =?us-ascii?Q?Dy6fJA4tLBBL4lqfr6PvasCb?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c366bc99-7def-4850-9f40-08d92aa3a792
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Jun 2021 17:34:23.5092 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RFXGQrkVM0ZwS4Qel4leR9eQsgVRY7XNB56XVQnhh67p95S+xrrQZUJ5zSUA4gFlRdHVfcvhSeKwbuTMo+WrFg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB4950
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=10009
 signatures=668682
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 bulkscore=0 mlxscore=0
 spamscore=0 adultscore=0 mlxlogscore=731 suspectscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2104190000
 definitions=main-2106080112
X-Proofpoint-ORIG-GUID: _4vPZOoQRguemGIQ8n1XaG0ac3VqhFF3
X-Proofpoint-GUID: _4vPZOoQRguemGIQ8n1XaG0ac3VqhFF3
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 08 Jun 2021 17:34:35 -0000

--5x6eaco7zs2wrwq2
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi all,

GRUB maintainers are proud to announce GRUB 2.06 that has been just released.
You can find list of new features and major fixes since release 2.04 in the
NEWS file.

We would like to thank all the people who have contributed to the project.

The tarball is available at https://ftp.gnu.org/gnu/grub/grub-2.06.tar.xz
and its signature at https://ftp.gnu.org/gnu/grub/grub-2.06.tar.xz.sig

Release is signed with the following fingerprint:
  BE5C 2320 9ACD DACE B20D  B0A2 8C81 89F1 988C 2166

It's also available as a signed grub-2.06 tag in official git repository.

If you do not have xz support alternatively you may consider file
https://ftp.gnu.org/gnu/grub/grub-2.06.tar.gz and its signature at
https://ftp.gnu.org/gnu/grub/grub-2.06.tar.gz.sig

If you want a binary version for Windows (i386-pc, i386-efi and x86_64-efi
flavors) it is available under https://ftp.gnu.org/gnu/grub/grub-2.06-for-windows.zip
and its signature at https://ftp.gnu.org/gnu/grub/grub-2.06-for-windows.zip.sig

The GRUB documentation has been also updated and is available at
https://www.gnu.org/software/grub/grub-documentation.html

Daniel

--5x6eaco7zs2wrwq2
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEEvlwjIJrN2s6yDbCijIGJ8ZiMIWYFAmC/qhcACgkQjIGJ8ZiM
IWZ94RAAz9Hf0/Krr1vb6CC7PY0sLZ2GRBBHxvReGstOt97h9+E2D2Ilj9bZJdEF
UxXcKboeGDuigksdsgsu2tfmz5U0zke7wYUZAQ5F41gu9EZeu3QGQoZKpkrS+OQ4
tP+2iJbxGPOMnjR0M5hzyWEOoLeBX8bk/GwpzwNNwANl3rNVmftESnPP1Ggt/Ck1
SNHGzDpZGbKyjAVXaso81aSjvwuAJ7LtEBiAEpRavSskhWZxVClyIKE0VmK+V4Jx
FamUMbVVwOLMv+bynvqkDhuQO6X0umOKsOZppjmA7EN/5uNqyIayOKE59WT1DCDm
sU7rMgYlhMX7i+LSlYeVnhSwlN91MOrSTuQT8T9+7l3ouWrQPBe3xTf0BZUxe3h/
ib6HO7p8ZMMKdh1F2uzHugFeTxaIbIY8pBkvhUL7Pe2YqQLCkZAgb0VHLG9NPWbc
1CbxJwwIzBaInb1yzOi2/lYWnhHfjsXNs17Md5c+8ONkRN2OsY/o4NFAuOP61UnH
1ENsZz7EZXUNJYWyOcin0hIJcBvRW3DfQBRhm4lykJqbsZ6AReZIrZfiWDv7oPR3
IcK13NwEBz1K2YwKswHI8DVVxaSVwoxJpA1I7L9D124zXxN7KKtLBEChabPtVYfn
ullDclN+nA+GLwVgUnMRWL7cfB/FFy38kQ7B/4lhQi2EoI4N50M=
=VIbm
-----END PGP SIGNATURE-----

--5x6eaco7zs2wrwq2--

