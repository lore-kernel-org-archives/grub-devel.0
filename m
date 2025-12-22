Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B0B09D711D5
	for <grub-devel@archiver.kernel.org>; Mon, 22 Dec 2025 09:21:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vXc5p-0000c3-Gq; Mon, 22 Dec 2025 04:20:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vXc5o-0000bk-4r
 for grub-devel@gnu.org; Mon, 22 Dec 2025 04:20:40 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vXc5l-0003Ys-Mg
 for grub-devel@gnu.org; Mon, 22 Dec 2025 04:20:39 -0500
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 5BM7U1wc2041262; Mon, 22 Dec 2025 09:20:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=6DBO8ZpVdJGo9up9Q8
 DNGY2GSIhktriuKeLuW2KmS38=; b=Qt/IJSSh30tMykj6Io0yLK1rcxhDsGX4RT
 x41QqL+htucKJTsD4vpdyF6yWjShwY0NmQ5Fmpmx+06flfRbJec6p8nHUU+08K4b
 T/d+aFbZHOr8hlsVWL7mD8Pg8sIg4paP4YR+xtbCDo2BWnCIgVqYDDcXaPQHQwvY
 5Wug9aIAF/S2Mo/JZTx9yg/diHAhZW/pPkdALN+04QAKYHxQrZ8aDpo1EF9NY+mv
 AgWDfItoQj6Ek4mztSWawGwWvtNuX+fE+HbjmRzGsIlV7MweEwOTRGO8an8x4o6K
 lTVknKAxbpn1Xu5i6rbIHUFW5wmcUZr392XPuU1Pt0G8rK+5LM0w==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4b71na03sj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 22 Dec 2025 09:20:33 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 5BM6U6Zl002441; Mon, 22 Dec 2025 09:20:32 GMT
Received: from dm5pr21cu001.outbound.protection.outlook.com
 (mail-centralusazon11011056.outbound.protection.outlook.com [52.101.62.56])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 4b5j87410d-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 22 Dec 2025 09:20:32 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=r6BVVaKyK+pEbrxPwx8RxAeWAfzC0k8TiXjFmYnY2nmeNZ+x57HXffcP5YYH/jmH5KIXVnsFFRCE+u6G+wQOKyQ8E4f+77r5pL6FqmC2nSbV+FXeR8Kxkb4dIBOa1mcTiMqsXUxpKK4QPtpwL0Rhl1KOVg1H8vOLi5DKFtBRL8yrbMLXpl4qrfE6oXniHt9M07B7Phc1/fWX2TCRhQL2SziIXGCsaBD0yKSvnzk8bnTtXGFxvRiyG+E9sVIWpedGn7he7tc458zjepnDyfBzFoye31Fqje0Dmt7OxTQ4M1GI34YMXMEQYef25jWdL9wusNXc3lw3UOrX+hEL1hb/qg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6DBO8ZpVdJGo9up9Q8DNGY2GSIhktriuKeLuW2KmS38=;
 b=dW7aG7syrFUByXTt1x80uebvhnFmtxJGcyfEzMZ0ekGTtRC8gy73CrJNVvuIIEgc51nL3mFs2vLmnT8AHI6E3nV6hkrL/woG8z/8o5DVZDl4yU2XeOpqWwwrLZxaZKks4V+e2GzkGxO8BvXwHEIhge/VkMZZVgTk+SMkh3FaGTbD1HEGaXNdG5pZUcN3d80iuJ0jmWVTGr4EzamLlzD0XAazthVyUkEOtyPs+7/uWJjp97QXGIZijaVstEN8WqBUQbY+uoQGvPThL0eZVLCsYFhcAMiIMLgPbDsoMFpS5Iksr1uyWAXf/lOFX5JAv/Xk9VazZBwjYDL6p5Uta0wnBQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6DBO8ZpVdJGo9up9Q8DNGY2GSIhktriuKeLuW2KmS38=;
 b=rxYqbwS1l17sHQIoViAwwkAUViXVAGe3UDKYl31Vp8n6siZLuF2B+fb3yCYLu9MTzSC5GkL01YjHSp1ctNhyWQ0V7w6yn4D/HFIyUREaHUeqZ6PKbO4NmkTfvS7PWrB3p2t8A5hYl+MPt+K7cDbQeSBqJ+xp/egiXwmyfxd9O8c=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by PH0PR10MB5869.namprd10.prod.outlook.com (2603:10b6:510:14b::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9434.10; Mon, 22 Dec
 2025 09:20:29 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%5]) with mapi id 15.20.9434.009; Mon, 22 Dec 2025
 09:20:29 +0000
Date: Mon, 22 Dec 2025 10:20:24 +0100
To: Andrew Hamilton <adhamilt@gmail.com>
Subject: Re: [PATCH 1/1] INSTALL: Add new requirement for configure
Message-ID: <aUkNWOpkqhaDx6Er@tomti.i.net-space.pl>
References: <20251221154335.145378-1-adhamilt@gmail.com>
 <20251221154335.145378-2-adhamilt@gmail.com>
Content-Disposition: inline
In-Reply-To: <20251221154335.145378-2-adhamilt@gmail.com>
X-ClientProxiedBy: WA1P291CA0022.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::29) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|PH0PR10MB5869:EE_
X-MS-Office365-Filtering-Correlation-Id: 609f2931-8729-45e7-0bed-08de413b5955
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|7053199007;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?KVfbZhQ5c5EJn0AS7maemK6hQAmpTJSi75S26CdigqF5jNZDEGrH1FkQe2dY?=
 =?us-ascii?Q?Kh0d3DM8zarXxwicPEPOMO37ye6Noekljk+82kGJoSO5yN/3wHoEYzS53Mu8?=
 =?us-ascii?Q?hvaaEKr5J5h7mDbscyAp/m/afdBvS4J0pNfhHQ5LsLQoB8Vkui5RRzMu5itz?=
 =?us-ascii?Q?tz74FHCh/cJ3O1i35AcGpLOAAaw4UpvLaGhLCKiPTJsU4Ztu8kUZEyRPD6lo?=
 =?us-ascii?Q?jfBZZcFixqT3ACoQSMiqppwuyZEuCvjH51I38Kbn5swArqboqbIqXZ5VVvQr?=
 =?us-ascii?Q?2O9MdEb9E099M+mIV1wET7M1ncwRpcrZIE8/za66nNhC30Z8ZG2VIXxphRJC?=
 =?us-ascii?Q?M30/huFowRl9ytNtPz9KSSIKCzBdIl0peewcKQVQtafdLneur+y4hY91vWV2?=
 =?us-ascii?Q?k74kSZuZIF4WLyBFWPeTarR8RQOClWEneKrCaZPGwy2Sls7Yji1ArU2hy/4i?=
 =?us-ascii?Q?8MWixNaJsHDoAjOhcw2d/Sw2sxgCy2luW0epOGFslfl2+4Rd2OBRhjP6gqDE?=
 =?us-ascii?Q?NZd7tdDN9dal76YgVVjxNKN27SizqmpvKzGwQhd995zUcSSjmkOIBvHGHKUe?=
 =?us-ascii?Q?KgyvheFk5UQki69wVSXTzm+vqj/qMO3y5mOTf3mfIzWZveI5UpLTwdl2zuSB?=
 =?us-ascii?Q?sK+BVUtlMhU3lSwhLwvjGOX/+RJ0HR3kYKNDyIFxR1lyb1V3AajCIoZoyBNh?=
 =?us-ascii?Q?k6p7hh0LSaObR5L63jQnwaokRZZNtSFbFrTHWww/8icCTX/dq5zoTUrPSKuY?=
 =?us-ascii?Q?Muwvc33A2md+FjldmbF+/Qy4TwgsYGrU1A29JMGmYxpjUO4BpD6lU4/7tzCw?=
 =?us-ascii?Q?1uCbowuszMwU/eDe4/SJXjgHSvK/OZn4GFnfQJfibp+vCf/7QtSPKjM0hJIR?=
 =?us-ascii?Q?sDXpz23gdjmNmLP6FVVfg9Q/4XaQL6KIfTzpZVEHz3jHLMzgiotj+T+uVSzm?=
 =?us-ascii?Q?pbw79AwqVmjbJRFnJqh1Kkmz+1+sg6IA+NniFVJVK7YC4Ycp3QL5h+XOJA2z?=
 =?us-ascii?Q?XBbJ7SZz250H3lIWnXDH928nTnwSh+Ro+clAbACN75Lps9Q+B49Gss10uOAX?=
 =?us-ascii?Q?fHN2Qw9fBrEvjU1tqMEJLYw9mvsXR3yLGkT0XmJZYoXBkyF5Q7uePn3w52DW?=
 =?us-ascii?Q?vCa24aOCF6Hgviwf7xIGlQ8Dc4m73DhwNOpRZcXumPyYKnj2GqyyRSppOmlO?=
 =?us-ascii?Q?muz7hm3ei2RA0L2118R3TUIUA8RTjNpW6LndEnk/prdiFIPUXJ4oOnyIBTEw?=
 =?us-ascii?Q?/bzrpggFEqAhIuQN002rAfD0R8k4CVQc4/HQozBpu0X0yCAP4NxmjBx/iCra?=
 =?us-ascii?Q?RJnuqzWBY/JIP8xvTnpYF7imJX77nwUjob5xQcbTHVQGxtcYmCTnV5PayReW?=
 =?us-ascii?Q?gd8M8A/xhF83JeGli4xytH7D/z4ydLpIwBkV9V6Gx8WVVbZbi3a6LuLXtyZ2?=
 =?us-ascii?Q?RzK6hlKXU2upFB0XrvXOIqYQYY2bBbNN?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(7053199007); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?xMHsJwKYtNhmxtZAaase4C87KqBwP8wOR1yRpdGfiSCyov9rug9BFTEUYmPB?=
 =?us-ascii?Q?xy+4ykrGrU/mdXVCylSd9z7N21t+Fb3vvCxFEx1mahYy2G5eDHUofa/XpkgO?=
 =?us-ascii?Q?0E7U7aorAVWMMMggVdC+/WqijhgKYDRHbN2go7g/ir7K536T0REKEdhmXOBz?=
 =?us-ascii?Q?g0wGCeZX+y88a/lgibV/GjSqL5hWijajaZv1ziklpovKzl94e/aa3fpTYX+I?=
 =?us-ascii?Q?xsfAdw1F0Lbypk07ey/vi3EtJTdvLfDd/j/m9pP/BJfPlFaEc4vfjIDplJ7S?=
 =?us-ascii?Q?IF31zwbmwY+7K7x+eElJMIdU2UjI4kGvm3N5HO2VNYgsMLfZG7qMR/Rx5751?=
 =?us-ascii?Q?rAXZzqCSifcV1uk/hAcsd1WxRcbDGT4FQdfzPWxfacioAYFOjrgcWomJQ845?=
 =?us-ascii?Q?yvnrCBOqbX4DZaYTMvBMQBFY6rzPTGpahbsaJQdlWJPrp9Ui1pRshgBnfvT1?=
 =?us-ascii?Q?bAS04vYIqIr5PL397Sa9aJ44Tor/EFHhy2c5bx6bC8y+RFeKHSl0leAlNx6x?=
 =?us-ascii?Q?dw7N/64zRcVg4MD+e9dTrxbeTQvrsPm9Oqxf+MJAO1ehs0h6+aP/AjIKGZRW?=
 =?us-ascii?Q?Jz71s3UuKs6qpZGuvcvukRJan7xyVYXfQ5cvjYkCqi/DNFdf3f2PyjgqeHcE?=
 =?us-ascii?Q?nLJw4c7lhw7+md/8nMCO7wsvjtZ6p7ZLw/RpK3GlLjOmgtj8ri0JMyf/KIAQ?=
 =?us-ascii?Q?e1mwKaS4rgU0xhf6C8p0iFnBJBEsGVgUtiYCc5RFUOzvaos0fuuAoFp7xNEq?=
 =?us-ascii?Q?+hrJNewlDPCO7MKLpwuXBfcPz5ZgdKQcJS15vNDqWJHuHMYubnRVgG9OMjuL?=
 =?us-ascii?Q?ZmzXIwkNslFZ/fnaGZ2kelAg+KV+k/4tAbukqwG77O5U4MCFT9TQ8KElURE2?=
 =?us-ascii?Q?r07Nwi8S9Yc3t2X/KpPnb8dWkWHtEK9n6pqVgFqe3nF0L+2Iheza6sNgsr28?=
 =?us-ascii?Q?tVOPj9WHqrcoVOk6/0NC9pIV1CsmF6uvrSx82fIjNtJHoFGBt1kWX8BRlWdU?=
 =?us-ascii?Q?uO9XSJ5eHck6Bxhk6G3+CysiPIolqyM+QCj6kJNtQfuYRg4qcJq5Tdnzzhu9?=
 =?us-ascii?Q?rmv14l5TNWv+CwtR7RWA9TNMuUgN8uioTkxeVCGFS7k/8TdPmEnmMPVSOVRJ?=
 =?us-ascii?Q?gshBz4Nvay5ikniAP9LHz+BU5yAFTag7x5INB9KXKBlqEdDBe/xQIn5cAPhT?=
 =?us-ascii?Q?hNEwaILqwo/ZUXTFpVTqYsYMrx1niM8kSmXJOzUJ7Tgj2AdWpxTR2QPB795t?=
 =?us-ascii?Q?RJA6VpYqiUa/ovxQ9C596Xn9leb7Bk4R4F0EN0Cedbastvan3z6zSOr9Ff8Y?=
 =?us-ascii?Q?kmSxLxlUlqgEWtQxh/ns/vuBmctkBhmrpeioEokXJV43owDlkYm/BgytXnlN?=
 =?us-ascii?Q?K6OfkotWKCUft6L9xY/dz/k0En1QOO3+ILgNQz9rPQa6H9EBiJMFNoi0Fh7e?=
 =?us-ascii?Q?3qoqHRGvHOOnBO7qvCagZUJGARjpgiKjdOOZZg6jZ7AbWaw/hMyMK4eKNcZn?=
 =?us-ascii?Q?l/a6Hzu8DKuWPL3AMsfhbspRNrnkT30gXk5377iCzTsPrqrC6NCBjWOVw03B?=
 =?us-ascii?Q?qHb3ckFrQ4XZCu3sgwLLFVBnPRUld51BDaywxAjqWAiqTJUbWztg8WjzWB7P?=
 =?us-ascii?Q?tNAfZIdYf4PQKkpq/eyE0b4HedMeyK7+uOTw5u1MuCCacSEs7mIN9z+4yGwN?=
 =?us-ascii?Q?R/r+QZyEvp/SJo5Nq8TvM1t4bA3rsVrAuqfqQ5nwaX4FKsn557+RZs6cIOdb?=
 =?us-ascii?Q?Rr+Y9mAKIA=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: xR1yF/Z00nnQu/1lEK9EF8Gs+O768G7zD2pCLlqddkmME5iNMFPkNwA5PynGJdfW/lxZRADabljhOG4r3RnWDnoSLM9Ruf58idGX3Sqb7exsGCT2hOCe1kusCoCA2Kn3lGw2DsYUAI1b8/ubiw8WM01CdG5SasvLbFdstUVEcyIxT/iP/H2/XRaGpDqAPhP4pzDi2l7bKIVdL4pgBDZFm1Q8Q3xOLU68elWJXcLm7k3Rn64H0ZD9fnTb97kR/MZ5A+spfOVC7PG6apGn9M7rXFeYT6tBEm1EHZvFJ7P+Pe8oXvKfA+km6JkFjvZQOKnhul65cM+wziX+88k6hvtpaQole5/efirJc5IT/+Yi9w0U2aC3HUbcun8svFbuA5IReynGSvKZFuuHEqMKPJDH5IgehKkyr0Oyk7LO9D996Sx4cCz7eWnqnnpxL8RE78F8+y4snx/eV2Ov8XjykbkEp0s11fuR3bKNF52lmYYO077lOZgACA08QCrHteYmAlqNUpoENirUYzVsUiqiLxk0OpXFv1tqFwn53yum/nzv0jnCnhcXrq0r3Att2BUW9uFGpek4MgVUaQUHi3m9dbP38Ga6mX9j9k6XXFSBrAaPYYM=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 609f2931-8729-45e7-0bed-08de413b5955
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2025 09:20:29.2609 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EBzuYYpEDUEa++2rjQHg9H4iRH+7p5XcBs/qvZxPdQPKMUUcVefej9pNeueOKa5LiAXgwdVHFJmz94KGWeZzVw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR10MB5869
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-12-21_05,2025-12-19_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 spamscore=0 mlxlogscore=999
 phishscore=0 adultscore=0 mlxscore=0 suspectscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2512120000
 definitions=main-2512220084
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMjIyMDA4NCBTYWx0ZWRfX7Jp+qaY6MsPb
 uQ+EgtySDTWyt90XzIFCHTjH7n7kQ4y/LuhYGqWO4Yvdy44dNVjdDkidSWd5u5nKRPoDZhTUBcv
 arPozzuRk0wYXfucl5xOros3HUBJtmRCVchHA2txMDqmSQJwhuQEgStFZNCMJUDupWtAU/ciVMN
 a8kFhLExqsbbpvg2ljq9o8BA6npxIHAvlKKSjlWua/Q2D7sTDt9TShWhKXAPg/YEvGicaz7l9sP
 v1jl8YL7JKRROuq6ZAJHKl8jsZi4XVteaQhzUM4qINih0nOqVhWBLou0oz96E6GuSiqrRbad+E2
 OK1PjSdU58GSg8uIo5lSZbc13HppfqanI/9TXN7uXa+b0qAnD7PSMDURX7rm1Ccn4otqCFhVQ4q
 g3fb7ortqvBkrWfTUFadlDEIUGmcgRcRXVH1hIc/ySAdKSJ+IqlmZVG2q3BVqGYRW+56zgoZobC
 CnbJCoCirRWrF/C/4WQ==
X-Proofpoint-GUID: SKpzaPJxLTGwL2qvoywZhQ5Esl3uFAAC
X-Proofpoint-ORIG-GUID: SKpzaPJxLTGwL2qvoywZhQ5Esl3uFAAC
X-Authority-Analysis: v=2.4 cv=DMeCIiNb c=1 sm=1 tr=0 ts=69490d61 cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=wP3pNCr1ah4A:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=pGLkceISAAAA:8 a=Gk3fUCEXL5T1wGsyhwYA:9 a=CjuIK1q_8ugA:10 a=zZCYzV9kfG8A:10
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
From: Daniel Kiper via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gU3VuLCBEZWMgMjEsIDIwMjUgYXQgMDk6NDM6MzVBTSAtMDYwMCwgQW5kcmV3IEhhbWlsdG9u
IHdyb3RlOgo+IFNpbmNlIGNvbW1pdCAxYTU0MTdmMzksIGNvbmZpZ3VyZS5hYyB1c2VzIGEgbWFj
cm8gY2FsbGVkCj4gQVhfQ0hFQ0tfTElOS19GTEFHIHdoaWNoIGlzIGRlZmluZWQgaW4gYSBtYWNy
byBwcm92aWRlZCBieQo+IHRoZSBHTlUgQXV0b2NvbmYgQXJjaGl2ZSBwYWNrYWdlIChhdXRvY29u
Zi1hcmNoaXZlKS4KPgo+IEFkZCB0aGUgbmV3IGRlcGVuZGVuY3kgdG8gdGhlIElOU1RBTEwgaW5z
dHJ1Y3Rpb25zIHRvIGF2b2lkCj4gZXJyb3JzIHdoZW4gcnVubmluZyBjb25maWd1cmUuCj4KPiBT
aWduZWQtb2ZmLWJ5OiBBbmRyZXcgSGFtaWx0b24gPGFkaGFtaWx0QGdtYWlsLmNvbT4KPiAtLS0K
PiAgSU5TVEFMTCB8IDEgKwo+ICAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKykKPgo+IGRp
ZmYgLS1naXQgYS9JTlNUQUxMIGIvSU5TVEFMTAo+IGluZGV4IDdlNTM5N2Y1OC4uYmNmYTk1MTNm
IDEwMDY0NAo+IC0tLSBhL0lOU1RBTEwKPiArKysgYi9JTlNUQUxMCj4gQEAgLTU2LDYgKzU2LDcg
QEAgbmVlZCB0aGUgZm9sbG93aW5nLgo+ICAqIFB5dGhvbiAzIChOT1RFOiBweXRob24gMi42IHNo
b3VsZCBzdGlsbCB3b3JrLCBidXQgaXQncyBub3QgdGVzdGVkKQo+ICAqIEF1dG9jb25mIDIuNjQg
b3IgbGF0ZXIKPiAgKiBBdXRvbWFrZSAxLjE0IG9yIGxhdGVyCj4gKyogQXV0b2NvbmYgQXJjaGl2
ZSBtYWNyb3MgKGF1dG9jb25mLWFyY2hpdmUpCgpTaW1pbGFyIHBhdGNoIGZyb20gR2xlZW4gaXMg
aW4gbm93LiBUaG91Z2ggdGhhbmsgeW91IGZvciB0YWtpbmcgYSBzdGFiIGF0CnRoZSBpc3N1ZS4K
CkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
