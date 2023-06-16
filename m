Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qA6oG-000224-EP
	for mharc-grub-devel@gnu.org; Fri, 16 Jun 2023 06:36:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1qA6oE-00021q-Kq
 for grub-devel@gnu.org; Fri, 16 Jun 2023 06:36:02 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1qA6oC-0007v6-6k
 for grub-devel@gnu.org; Fri, 16 Jun 2023 06:36:02 -0400
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 35G6OqmP028250; Fri, 16 Jun 2023 10:35:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type :
 content-transfer-encoding : in-reply-to : mime-version; s=corp-2023-03-30;
 bh=VQi4BaK3yFcFcdrpkrXovc/jrozK9dMxSpvLPcVEaCw=;
 b=vyoZIIymWWVtEw0zGNdJ7CR7IeL2gLZN94ilHFdEe9idG53piFi8lBl1QhzqNIXkyLBL
 cMrgN+kZ3Qa+GGDmCH4oWT0XqOAXx5q3UhfDHmYI8gRiO/KKXt6UAQKNRn4FMKel/eEh
 Rnon/JaX8lggWjRjYNyOWPPuuS3UB0pqd3dtRl4jEZ0Fncmx0ZkwB+/YtCfM6N7N7cai
 IReAxy1B1U1gvbE3QOoMAUpuOG/xF/MAXmTdDh7EhVTSMLPMXrD1C/g3yOLCQTFFJqR4
 FqRSUDeC+wkDNijvQuBE5hO2Pgt6sYFO6KcV3zU8a2bvP4ZURPaB8cMs6wHzUAXfV6o0 ng== 
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3r4gsu3u23-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 16 Jun 2023 10:35:46 +0000
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 35G8GjRU012439; Fri, 16 Jun 2023 10:35:45 GMT
Received: from nam11-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam11lp2169.outbound.protection.outlook.com [104.47.58.169])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3r4fmec480-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 16 Jun 2023 10:35:45 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=g0P/Dq6jMdh1P8bjPFye9bnk77RVlyRh0UvlQSvek/NmtbOI9VjkXGCcBLRDoGHCIy2+/udaqdgXNHptIe9GjER77LNytZmXsfm1aCdqcskFlHqw6MN4g3smeFTPYb14J3KNF2pN5AbyhzIlrRX2/bKaDz37KDWUCdOtEwtHesVz8HY3WaFOUg6NJi0oipjsZ2rpKToPgWDvTBoo0Kn1pFIq349eZm4VGnZvsAupVr9tPjtUPTtzrVpubrqU72NWsydXEBgFbZwOZCz/5hQ6QmTOAyvRGG9B+RKMR8hMwnFUQ45qKGyo6PlXebQOIiW1wVAKFOumR6cT0iK5XhdgOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+OAPkNd9LnZwJfwcwpDrCGBd4bSzsyZ3GPpG9O450fY=;
 b=DHABw1RRRO8Z9zjibAS+wq+MOLpIkV3sLEXaPTGEMD6X3u0QIDjELN3tyGkBpP6TvTS50/O7QJ7LQ2r9vMWgbZbK2GLWHdSQ75N3WSRfAwsj3q9TDyymALihqTnv5RF58U5AzeD2TQ8fyOSijSTMw7JA325XTDsLXeOYwb4oUYB5Ls52zNo/ouHsO4tAwYmdwkEtOstdMhbYH83SEfUC1/g/R8kXbYAnmfUDsqY3auTFWjm4ItlQiqQsPXqszxxxPs88NucE1RnY0R6R4QkuE0qbr2FTbHeNeKBSt4U4n/dTwv4Q9/wmrRB9kNK+dJ0Oj/MaG2+EoVbL/tu1iMwdSA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+OAPkNd9LnZwJfwcwpDrCGBd4bSzsyZ3GPpG9O450fY=;
 b=hcpSfaIat9Hmw89H55x/rZR6jmviJZP+7GIgilc478MD1dNudRPoCAa+xGZL70LMNaI6wB/UbM7qP+5N4ybj9MXYB7LhlPhVqgIYadD+q+ypBoDKNCucYIC2I9gz7E9JaSV03XwmEagpRFQkOKtkbDY82c/7XVH7U+eCZZ5mV48=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by PH0PR10MB4598.namprd10.prod.outlook.com (2603:10b6:510:34::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6500.27; Fri, 16 Jun
 2023 10:35:44 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::86ed:de25:a973:cae6]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::86ed:de25:a973:cae6%2]) with mapi id 15.20.6500.030; Fri, 16 Jun 2023
 10:35:44 +0000
Date: Fri, 16 Jun 2023 12:35:36 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Robin Candau <antiz@archlinux.org>
Cc: Christian Hesse <list@eworm.de>, Ard Biesheuvel <ardb@kernel.org>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Glenn Washburn <development@efficientek.com>
Subject: Re: [PATCH v4 3/5] efi: Drop all uses of efi_call_XX wrappers
Message-ID: <ZIw6+OlOsLww+Ivw@tomti.i.net-space.pl>
References: <20230523153145.822782-1-ardb@kernel.org>
 <20230523153145.822782-4-ardb@kernel.org>
 <20230612191953.740546c8@leda.eworm.net>
 <ZIdslzoT4Ke6N/67@tomti.i.net-space.pl>
 <706ea8ac-16c3-4985-b6dd-f8c3326b712f@archlinux.org>
 <ZInZnxU6+hoIXKzC@tomti.i.net-space.pl>
 <ZIsondJJsDD10q4I@tomti.i.net-space.pl>
 <20230615233640.3b707d76@leda.eworm.net>
 <e242772d-4e8b-3885-e74c-d7aebb5ee7ef@archlinux.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <e242772d-4e8b-3885-e74c-d7aebb5ee7ef@archlinux.org>
X-ClientProxiedBy: BE1P281CA0488.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:7e::10) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR10MB4822:EE_|PH0PR10MB4598:EE_
X-MS-Office365-Filtering-Correlation-Id: 097151d9-fbac-4497-a946-08db6e556ff1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: jjlu/a/1VL9TJTvwCMKoPhzTsf6fcdpvxa2JYaPxvDWqL1fWu3hRmCvOwHNamc8AtC9AQ3m28w4A9OocszMhHRxvucrrXnvXfFXlf1/Wm0p+oTYtqrHHi8HBJaYTtADJpqY9m3qOjqNryuY/WcIExAtcZ6C7sKgKjxjjQWL4de5gmigId0IzaFpRoQbVvJIa/jL5KG3COrqWvFjFwKHxz7/wr7AUHhyIUPPxTmLSKQ5wNHMptU3fZeu0DoKFAWDieCRSnpeLxEVq96bO5BieCMA7DW2D1INcRJeRiG+ykNMHOi4lV8tXxWq86UprjN7FCnbLF9Cf5rCmFtOqpJsI2Z4th7agwcq5BQJ6nOMe1/mbOKKYR2SQcLukbipoelHDkPuBEHN+1Zl/hBMFbSy8hS2XW2/UIfCLgIcnwBAoKsPV8gXp06J/Si339GaU6C2Y/kUVQbc6XM0B5N4+cQ7KooE9kJyn/WDVjLZyd+fb7eV9wUDlnK2NtIiwLNUf2TxHeFkoAGuozBSnedR+nOVIWd2Dv4ZZqwyPbZ51l7jEwuIF0sE39k6GzQ3BGxrA+cCj
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230028)(39860400002)(376002)(346002)(396003)(136003)(366004)(451199021)(41300700001)(4744005)(8676002)(6486002)(86362001)(8936002)(6512007)(26005)(9686003)(6506007)(44832011)(5660300002)(66574015)(4326008)(38100700002)(66946007)(66476007)(66556008)(2906002)(6916009)(478600001)(54906003)(6666004)(186003)(316002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?KUm1XdQI9UxD56Ul5k6QkFRDEiBV2XF1FuP43nY5QrGaCLdzYei1D4hrXL?=
 =?iso-8859-1?Q?iizwgr1VvpVvtqyFKBO9hzNeVLXmw32+LRQsQ0n5/tO16p12d+q/Q58OIz?=
 =?iso-8859-1?Q?rFhYUDsIFTeMD7JNAoCLYQ1dip7YPXb1fPetu0efwk0xxZSilg/5L+mgGp?=
 =?iso-8859-1?Q?7UsGFfj7C/ZvOO7pvkG2N8ag3b0TkadsUqMa8MiJNya/5vrcsB7iZwMGW+?=
 =?iso-8859-1?Q?Kqg9qKv3sRgm8hv6DVZjNkekLqsUauWKLZBtPrz9cnRNz5cVYWadAJ/rL9?=
 =?iso-8859-1?Q?9DqAuW+WAbqveEruwngnsTGQlkxoJLQKur9rr6fczj8hbHmG4ty+whKgHJ?=
 =?iso-8859-1?Q?EwlduJ3tDLA36K3zjXDOsKmHi6yUTYF618g3fM5XAupBGaqu1jmjMcbLGx?=
 =?iso-8859-1?Q?gRHUqfcEBTjWYyReep+dl/GwECeAjWzkgj7Ra7sUO+1+RPkaE72pzb6kn3?=
 =?iso-8859-1?Q?beKrWBEt6HecB2Odml/rBGmJGZPfBlanFDqh5zmlVoPet0hzkBtyJOBT/M?=
 =?iso-8859-1?Q?T4GACV6zra7NAaAcaS0UAVVEYXse2LA2SLzhwJfiVnpQVig62Sj+j7oGAG?=
 =?iso-8859-1?Q?z+Q8KQg3+vmX7Mr6/gK1cTozZ7a3rDpQXYziO0DdJEuoUpX4tiGcueGWEf?=
 =?iso-8859-1?Q?gFbfvARio91nCtYBqJjSkExJVUs74diEBmh/V84wx8pJGKAs8KKnPKFZzm?=
 =?iso-8859-1?Q?B7NOwdVCOYSyfUT/vixd6+WJgCW1LZoCaBOaP2k08YHuqbsIUwGIeEgAwm?=
 =?iso-8859-1?Q?1+DtD6h8kGLM4Hxc0Gx2NyHmmDpUKNks50ldej/g+OA8dFl0Cmbl9sgQgz?=
 =?iso-8859-1?Q?tErlkkIifvrIlmvLXk38g4e15cLVp3W7fTmH6e4IJS603fblZl+BZBjaU0?=
 =?iso-8859-1?Q?1MR8VdawvdGcXCRGOWhTtu7HK1bHgSC50FpKNE+Jphfz85yh6wl0ld8JsY?=
 =?iso-8859-1?Q?Ai72vxFPDMdGwSEmbc5i9bTPA72LaQNNOQ299SQYavsTnmyub7/GAnBMlT?=
 =?iso-8859-1?Q?WWIfsFDpKPzm7dy74820JKOmT9+jY9S9YC4hdnQfpqwkEA3AEVirddszms?=
 =?iso-8859-1?Q?G4B6lnkGqQG9BMW5Wa+VpK7YsvehnhPG5gLIG59nLhoeyU8QjgMnrcE8ri?=
 =?iso-8859-1?Q?f1HuhnkLYlmzMs856TBjsbbJbKYJbDkYULLV7QekuOp4FVHS8jU8D+2VNt?=
 =?iso-8859-1?Q?dDjzUfe62Nv76HgKaBWMti7QQEAwRhL5uYqq8diUDxaBdYMd24ISMq46lD?=
 =?iso-8859-1?Q?HKcvqfG4EvZBnNeDDWoceawBvLPLYZy7dlV5p2RDD88bAxVBWilj6duI8J?=
 =?iso-8859-1?Q?Qy6Tj1L70WUvlZ34S4SqjiVQ3TdTJtqcJwVbYQV3CPXzeFf+s9WHWdL35G?=
 =?iso-8859-1?Q?Ld5IcbBvnasyRQdFho1vbExVy/dGt/IL5NNkUkDaw2CTpS7SiZPO1GW+Zs?=
 =?iso-8859-1?Q?oeSQ03Jv+wntUTOWlYUNlUsWXQIqFyxgm+/t39kne+u5T+M+hUIZIV/cMf?=
 =?iso-8859-1?Q?dvAyG/Rdo57zgrdJZSuVEPvJGajo5R3+tfqNeBOwSDOPaqv/RAUO3xAO7G?=
 =?iso-8859-1?Q?MEmRc0+MKqlIkded9gaZYctP6sD5pnzAmZCUK3BR263fF+PdATVE8UOi4l?=
 =?iso-8859-1?Q?fmxNdzvn2BYHUeVuRhu/Pf7bQRX27F/UBU?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: IIWzGVP5htMIpOymRGHIKxM2U7jkB7AT40o6NeVVf6q/W4naBA2s/IdtVQXA9SC789VEtCN+bs0SV6oHc4ynuPVQvvc3mbseXYqIBPJvMBOJosChfKCiekKW3vDebAefDSH9n/Dr6YbkhGsafdjo4UiPZvGDfT7MShO31eCVn66yoZBNAKK6CM1UfbaoHHFuvGF0mpVN6nC/v306/8QhNxiM3GDDrpciQxNbjiECdzbBBu4MNdbv5Ctf4zFnGVk1cylQ58DdWKl1KhT8R9hCPK6AkpOhlq2JEDbt/O2YIFctYl6E0xCUxLZJSswXlJM2o3L5Ur2FBSMVjiD+m+ie7eV1eEF91JKS/lmQdXhVzQFTWABH1mP2iajwSJaPrNDywRZeQ7UZCsNgg/rFu2QFap2W2gjggfkHrSPIofGnAh5DsDLXawAV0VtQu0c06Ew0+1RwGO8UDj4cYWNa9kaSdfwy7X51klSytQLge9brHj3686ZCE1tNFaVOFd89+BEl+dDalS8LG0U8SxhTOOKL/JzlykvxNN9jufKxCkGkVwDtenZOQwG5MH4jI3ZtHP8LU2sqogK7wQ2wvoZ6NtjggXqdHDx+446+smR6JEz6SH52dH8kmHh5qSAihQsd/Z9HjjSD2ROGguPKahHbPeHNsn37Lo7EzpbIrsFhc1P/XmAukF6wOvwVpymK4RzkYM+lIadSouiYUQhxc1gIZKO4+e2DrmThubzz0399OSm30sma1uS2ft97pb5wGg0iQ7SbYM2KzLHCbECIGEk9f+1ZJxWU403ocfLEXblHEP+TVuyyUVo5zeTi3axlOeanRizOKs9+N2Thqnsw44j6sWcQYoxCl+M/FxgPe+wBO3Cz9LePZv69Y16OEd40zCEx7gz7
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 097151d9-fbac-4497-a946-08db6e556ff1
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Jun 2023 10:35:44.0439 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2cqtaPn3Zo1OWvYk5T0A4C3xD7BMyFMQsQRavigPCRcLaCYTMiz9njnKXoUWq2drd4KQ5Z7sw5yryHWX+axAIA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR10MB4598
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.254,Aquarius:18.0.957,Hydra:6.0.591,FMLib:17.11.176.26
 definitions=2023-06-16_06,2023-06-16_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 phishscore=0
 malwarescore=0 mlxscore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2305260000 definitions=main-2306160095
X-Proofpoint-GUID: UbPWKTHILTnrBSdZflx_DjZSqq567OTT
X-Proofpoint-ORIG-GUID: UbPWKTHILTnrBSdZflx_DjZSqq567OTT
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-List-Received-Date: Fri, 16 Jun 2023 10:36:02 -0000

On Fri, Jun 16, 2023 at 09:15:19AM +0200, Robin Candau wrote:
> Le 15/06/2023 à 23:36, Christian Hesse a écrit :
> > Daniel Kiper <daniel.kiper@oracle.com> on Thu, 2023/06/15 17:05:
> > > > It looks I was able to reproduce this problem. I will be checking what
> > > > is going on in following days...
> > > Here [1] is the fix. Please test...
> > Works for me, thanks!
> Works for me as well, thanks!

Cool! Thanks for doing tests!

Christian, Robin, may I add Tested-by tag on your behalf to the patch?

Daniel

