Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qFEmr-0004ow-PK
	for mharc-grub-devel@gnu.org; Fri, 30 Jun 2023 10:07:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1qFEmn-0004ii-SO
 for grub-devel@gnu.org; Fri, 30 Jun 2023 10:07:48 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1qFEmi-00078i-Ff
 for grub-devel@gnu.org; Fri, 30 Jun 2023 10:07:43 -0400
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 35UBOXBU027228; Fri, 30 Jun 2023 14:07:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2023-03-30;
 bh=h02jWimmDpMPrBrgS3OGKBEynQCn3fgV+BQoC36udxM=;
 b=QTL8b7lQLBgIiLyz+5/8t9X4ey/vCW6S+q23H6l+wTw/BRJJiGhAm6EW7eKGbLe/dKC+
 qzYlZ8NIEd4WOQHX2sZAuM9Pd4ukYPu0pM11RPWmuHAY133gHyhhBebVu7jGTSE6eJIX
 gMfBPRBAsXfjCtXy87bxakdyTU4/0oQdaTHO172oQIZjHbGdLAwdVIL2AXWx9JKCYIOv
 py3m9MBxqZayv2C0lZtaSnlOmT2wZKpqROt4770/K8ILuWfGWnCXoqcB0fVfRo47/aGF
 1ROAfQEftJNuJSysxqxZpOL9Zs2WQYRv1pp6CnBll3wnbG7vLcUrWZdSm+LUUlhyrbwO FQ== 
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3rf40ef24w-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 30 Jun 2023 14:07:36 +0000
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 35UDlcgo019985; Fri, 30 Jun 2023 14:07:36 GMT
Received: from nam11-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam11lp2170.outbound.protection.outlook.com [104.47.57.170])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3rdpxep5x0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 30 Jun 2023 14:07:36 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=C2YVjAQYAn8VXDzm3Jf5uYzIOeTGBEtUg1xC+3fVq92S3mbNySEX2Q1KSiEd099122+3a/Fh0bUWC14NeK+ZeE1auIVFaFjd4h7OOTy6nVFE2286PLD8ucvndxte02+u2DozAR6A6v3Q38nviL/xKm5ULLQYxwbAxqOpSJ4vAwXFSs5NXapRbuKXMoMZ+MAUlTAy2YbR7jC6Q2r9ccRmGbvjaGkb+verCxohAiLJoONkYNXlicnuPzIYsYLktCRZNe4ObZZ4qUZi+0mj9f3YhipVq22/0zxhi3hi4EHiLjxgQ6YwBl6JOx3FLXbo90LPNLsFZxU+4c2P0iEw1fGx/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=h02jWimmDpMPrBrgS3OGKBEynQCn3fgV+BQoC36udxM=;
 b=hFnWkGfJp7IAnqy+z4gwg4yN/R7dVZZrciRxBCyRW13VEsX3RIIeyj2v1WzrnqrNNbgHMcF12dc4kARHpSn8zAID7wsQ9kXpXFLd1C0IRzjSaH83ibZQ0LPNukaIEdbEQGzd5NfuLyHseWMVyqBV1M8pn9m7MMuIB0bKaFR4c4iLmOdelaRla2DR6cZvYLFsL+yJ7zlE1lISpwrUSCRFkipw2y537QxZ4FebbZPeBayGL1HEogvbNwntBZ8zV/QIFS7roC1EPlDG4VwddE/cpj009Agu52do5/8q5yX+4W6WnrNoVFaS8iwblORZGszMTFyb3Wllb9jeUyGBs5fk6g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=h02jWimmDpMPrBrgS3OGKBEynQCn3fgV+BQoC36udxM=;
 b=rYbSU+tOwwz8A1PvF38wVw27tzhWVVrNceFRVYM5FPhfIwxfJFSesRr5kf/o4U6OQzN2/f5X/xA8DVlaJjIyep9PClshQntQ4uPhkYtnWbNzc45S+wCOcwtJepKyxFfi9ylZt7pVqiKBATHweHLKkvRSaYmrVGttj4WAQ3UANmM=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by SN4PR10MB5623.namprd10.prod.outlook.com (2603:10b6:806:20a::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6521.26; Fri, 30 Jun
 2023 14:07:34 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::9e9:42ec:2d46:492d]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::9e9:42ec:2d46:492d%6]) with mapi id 15.20.6544.019; Fri, 30 Jun 2023
 14:07:34 +0000
Date: Fri, 30 Jun 2023 16:07:27 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, ardb@kernel.org, dimitri.ledkov@canonical.com,
 julian.klode@canonical.com, mjg59@srcf.ucam.org, pjones@redhat.com,
 rshailu.yash@gmail.com, tobias.powalowski@googlemail.com,
 thomas.frauendorfer@gmail.com
Subject: Re: [PATCH v2 1/2] efi: Drop __grub_efi_api attribute from
 shim_lock->verify() call
Message-ID: <ZJ7hnyL1iqqzXa5+@tomti.i.net-space.pl>
References: <20230629180232.1023-1-daniel.kiper@oracle.com>
 <20230629180232.1023-2-daniel.kiper@oracle.com>
 <20230629203517.786136fa@crass-HP-ZBook-15-G2>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230629203517.786136fa@crass-HP-ZBook-15-G2>
X-ClientProxiedBy: BE1P281CA0091.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:79::14) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR10MB4822:EE_|SN4PR10MB5623:EE_
X-MS-Office365-Filtering-Correlation-Id: c3dbbf84-cfa4-4647-b35c-08db797359db
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: Jb9q4Pudv7iZkSeltzE1qCPJp/0PQzUrIQSJkqzw5icUdea62s1887suH22EqL9A1igB6kXEBpOLjv9NqAePNj8VipqenFzvYm3efi/KcCmokl2FZMONEoLvDd63dHzbcAOT0dxCPWvi0fLKQSQdATgZ0M6cfnIeoyoBrBLfElmcUtlxd5uig5XeMzvlA9+p4Fb4VTQ1xHBeo0nt64Zl3be24qOXMzykapHktLvk9bLaIP3TYHLGV/FKSHCvWDXoSnq1hzAYkD1IuXLNUL+nD7owQ4Uft6UT+PmKqnuOvnms1dEJusFAWp0ptpPtY5cP61upSbHFeGWtYSegub2MRA2WK6GTDZf9N5Oj5K1LEWIpmwE9Erl3kGrWoaXX+Y7gxuf2B15Vjh6Imb+kD4UQCHeZINRqHLnUqR0NIZkOqXdHiY6slydv5auDV3rb6xrxJs/8KTmvZVrWc5/COdgqlJIl3e6f6kUkQBOaMcslG99JzCwDlREUNXDiOqmaIGbgajo76Xk8elbk3/+Sx5w+HTaDgL8zFEeforJSEVFAcF0SlM+S0flE5DadmsfN+2P1
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230028)(376002)(39860400002)(346002)(366004)(136003)(396003)(451199021)(316002)(15650500001)(38100700002)(8936002)(8676002)(2906002)(6916009)(86362001)(4326008)(66556008)(83380400001)(66476007)(66946007)(41300700001)(7416002)(5660300002)(6512007)(9686003)(6486002)(6666004)(186003)(26005)(478600001)(44832011)(6506007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?a58AfAbVylb/5m8Kzk6mM12crdkw/5ZEksGLNquUObRQ8a62nzgI4PQqqpCQ?=
 =?us-ascii?Q?H4B++ZAnxdrBRWhiHZmBWfSj2m35ID/TZtqCE6BUgvEUgiVxYOQ5I2ucY3x4?=
 =?us-ascii?Q?u1MlnrBz/1OFgoQQoaBq4SERfgDdszS+uCECO6wQQs579zOnzAcBpmGRFnix?=
 =?us-ascii?Q?RD69xCi5UwMaqsMclhYp6rs8Ebq8a0W1mP/sOWOKXIq+VoJIx5K5KAiC/Yr6?=
 =?us-ascii?Q?hg/uwdX+rv6elBq7ICma2SwHfC9jnPHS199h5//C594TIeobXJX1RM3vSths?=
 =?us-ascii?Q?7a2L3pwuXJvYHh8HHt+LplEVtsnwU8sBcdMaPErw0C4CRJw11m4YoIGsqN9z?=
 =?us-ascii?Q?+0BUn1djJSYcXrckE4lRB//X1ZS70DYlFrkTSmBtmNNTer3hCXHbKg3vtNu/?=
 =?us-ascii?Q?4oJqGz8/HNqMQ9938ectfSm0Xzh1Jkp9+Ve7gyohDBs1aIpmSicdw6taHzA4?=
 =?us-ascii?Q?76HNYuoJ+R8VDKsMnj+hhzGeISScHQMgTGG8FyAwQxFgWdMqU+wp/oHXkL7C?=
 =?us-ascii?Q?V6dmfr9xMIofKdakj1puPawqmrjx3k1mH/awypdwAMXGUEyzRlSS9mvh4Tlr?=
 =?us-ascii?Q?FupK5hyZ5h8lHS4nT4BSlaEdAnru/F7qVpIF3Z5YQ7bng5ZNOLRwAhOc6do1?=
 =?us-ascii?Q?mFXToVlvYb+ldRfKxpiFEHXGjYsN5eI1FXgWYu6dwxlmz4tyXO90sEMyRY6e?=
 =?us-ascii?Q?IQjitWv4PaNvvqGZAXaQKj6ShQL/VizEFUtS1FUY3wgIahtRO1m0t41P6lLS?=
 =?us-ascii?Q?tkIUTheKFZCd/Rn9lqs1XECROVpmqwMLDr2X1+cSmhKtlP57B/zKY6EZVNpF?=
 =?us-ascii?Q?cCaIS9rcImQm715xf+xjQEfMrWihKEkT2dByNQ3cYiwJgWKGSmWBU+wYKKr1?=
 =?us-ascii?Q?x9Pkca4xC3BvFIWZW9koCQN15cI+G1iWVN2U3Djj1tiPX6BESPhD3wLeUKir?=
 =?us-ascii?Q?rIvAA4SkgcG1UP2Un0bUECsvXONksNImlVvmjXhwd05Z2NyqzZ1G7E5Ltnaw?=
 =?us-ascii?Q?Rn8kdQsI9BogxfBJyI1LRm6Hr3qPdkVLYQ89dFBWLU0B9o9MBapOxeg090V4?=
 =?us-ascii?Q?hzfeKqNw++ZnQzv2ZN0cVxfcm1gv6WV53rxvBCRwLsgaaMRtgTdSWSipUz+X?=
 =?us-ascii?Q?F7bi//7KJe9EUSM0J1KHkJTXNH/9nM6XgewL79EB/MULf56EHrVUCInXNZNj?=
 =?us-ascii?Q?QZu7LkmULbvpvxO4GOhe0uINGLEUP/6R6nwNyB0uccKJCXXAYHKCQzDVb7dA?=
 =?us-ascii?Q?B5Ovkua7etYvc+MExNMivcWHQpnB7vBX2OTpucBPjPlLN2q7FWaooemAe8l8?=
 =?us-ascii?Q?15oICvCSyCS5GLSgFPWbBPxannVQwhhWo5cDLfnGMFRrrcofJsiy/s389MOs?=
 =?us-ascii?Q?1QwKGJpoGgeS8UCoGeqURiYD154A6uoWJxdUNhej12ONGwXBKBXYfPTijsnP?=
 =?us-ascii?Q?2Si+GFHHvrKnB+S0nQAHhAqpyK/yigZlGL+OZQO12kHrPQYF1BQcTjQ5hlxt?=
 =?us-ascii?Q?9EFjj0WkBNROjSNkAX14GZn+a4/69KTdMDAS9e2poDVrD9RrgXvs3l/8ppxl?=
 =?us-ascii?Q?aiqOAmlB1fn+4RnW83ZLRLBrZ1a6enxrMMHoxjjg?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: =?us-ascii?Q?NbEyG9KAm7NGKUSHEFpzTi7gAJeY67gNT3TvqBVoXzc5FhcyXO8ElX5AhVbC?=
 =?us-ascii?Q?iP1E9HTHK2iqGOvP4mkb+75B0gThh0BirLGEmmUhwbdbTDydsxRzc9kIOBFm?=
 =?us-ascii?Q?X+mnoQd8xh98B4StGv0YQF5B32x80KoILqSq6TFfHfcG7NTnBOEXocJWfFSG?=
 =?us-ascii?Q?GMav7ELupOVHUOPNACxw6iDF9sVjT9rHRkeMIqisrkKhB9Si02SRfpNepM4l?=
 =?us-ascii?Q?74nixlDYooz6n4jGc7C4l8Y8m2kZmHyVGTdwOQJaffCugw/V7oeAIhFod87p?=
 =?us-ascii?Q?R8UebeIypP8sFSRFt5bELug4vCrM0VOEzGUHJvwa9CMibjxADjqobP2Hz6eq?=
 =?us-ascii?Q?7GBpRV01HaKEZxyGBoa1vygT4da8gKeqCSgRAe7v+Ms0p/8hmwmYaJhlLQLp?=
 =?us-ascii?Q?q2GAMRh353bibv1BLp8X7gBVQbvIBNohiCDMxFRSRTGciqw4toyEnHj425ED?=
 =?us-ascii?Q?juv6YcLZZbvW0if54Q7kQMvbMIoiUGwdySSgiX3C+HKPKG6iSHxsTqzP7IQM?=
 =?us-ascii?Q?aryZt+oQ56U68e5uXDOl+7Qkza7OqERyYOoT2AXH1Qqvb6Oi+uwysbRg10ds?=
 =?us-ascii?Q?pAsGfRlEEcW2jxp7bvIfIpn4bUUga6hLmsSCHioyrm3Y9XFkNebFZWVRKjAd?=
 =?us-ascii?Q?CRUklRUOD32xoqF7uWoBtnksH/hrOP0CD+poxYlS+8q1E9QyWATRaf8rOpB+?=
 =?us-ascii?Q?2SLUCMRAws4D/pKTf19SUYXKp0antmHaB7DPsCVHkYNX91fxtpAoQAYcfi1U?=
 =?us-ascii?Q?Zaq6HkQLabmDQn+wMgXmwgFRMDaoCw+VURtm0dGa2Vxi5hrR3lMZo3aL7mms?=
 =?us-ascii?Q?FXTfFvfrIUb5AZyoFEL6IFuH4tzQ9JyM1eXGuIZsoalLp5l7J9PWiLQqMp1e?=
 =?us-ascii?Q?JEApX5j7vfylWGRUNQ7DNKj5nxmp1btI381UpHMy5X7OGDbZEEmmFnKi5E9Z?=
 =?us-ascii?Q?kGqdEfLumCh1bwnnOJmr6IzQXka3NvZXiyZguvvcumI=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c3dbbf84-cfa4-4647-b35c-08db797359db
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Jun 2023 14:07:33.9900 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mxzgliPKdDqtBo1KR7quqXLRxPDbjafQmmEqmTKyHN+l2MiJSPoP5MAM5DszbDZWxVlbfBf+e338jtTpAWiOCw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN4PR10MB5623
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.254,Aquarius:18.0.957,Hydra:6.0.591,FMLib:17.11.176.26
 definitions=2023-06-30_05,2023-06-30_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 suspectscore=0
 malwarescore=0 phishscore=0 bulkscore=0 spamscore=0 adultscore=0
 mlxlogscore=999 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2305260000 definitions=main-2306300120
X-Proofpoint-GUID: p3jVkJ2Ic23qWad1Xup8TgnVbTYgEbme
X-Proofpoint-ORIG-GUID: p3jVkJ2Ic23qWad1Xup8TgnVbTYgEbme
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 30 Jun 2023 14:07:48 -0000

On Thu, Jun 29, 2023 at 08:35:17PM -0500, Glenn Washburn wrote:
> On Thu, 29 Jun 2023 20:02:31 +0200
> Daniel Kiper <daniel.kiper@oracle.com> wrote:
>
> > ... because (surprisingly) it uses System V AMD64 ABI on x86-64
> > architecture...
> >
> > Fixes: 6a080b9cd (efi: Add calling convention annotation to all prototypes)
> >
> > Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> > Acked-by: Ard Biesheuvel <ardb@kernel.org>
> > ---
> >  include/grub/efi/api.h | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/include/grub/efi/api.h b/include/grub/efi/api.h
> > index 16161e1f0..f3c50ed5d 100644
> > --- a/include/grub/efi/api.h
> > +++ b/include/grub/efi/api.h
> > @@ -1777,7 +1777,7 @@ typedef struct grub_efi_block_io grub_efi_block_io_t;
> >
> >  struct grub_efi_shim_lock_protocol
> >  {
> > -  grub_efi_status_t (__grub_efi_api *verify) (void *buffer, grub_uint32_t size);
> > +  grub_efi_status_t (*verify) (void *buffer, grub_uint32_t size);
>
> I would suggest adding a comment above this line, something like:
>
>   The shim_lock_protcol uses System V AMD64 ABI on x86-64 as specified
>   in __insert specification reference here__, unlike most UEFI protocol
>   methods, which use the MSABI calling convention.
>
> I may have some details wrong in the above, so change as needed. Also,
> I'm confused by your commit message. If this is only on x86-64, what
> about the other EFI architectures? This change's contents suggest it
> applies to all of them. Or is the shim lock protocol itself limited to
> x86-64 architectures?

I have added a comment and updated commit message as you suggested. Sadly
I do not know a link to doc, except source code :-), which describes
shim_lock->verify() calling convention. If we find one we can add it
later...

Daniel

