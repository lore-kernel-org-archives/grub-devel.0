Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q1uzy-00033U-4k
	for mharc-grub-devel@gnu.org; Wed, 24 May 2023 16:22:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1q1uzw-00033D-75
 for grub-devel@gnu.org; Wed, 24 May 2023 16:22:16 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1q1uzs-0006PN-Td
 for grub-devel@gnu.org; Wed, 24 May 2023 16:22:15 -0400
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 34OK9LVN021521; Wed, 24 May 2023 20:22:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2023-03-30;
 bh=1EgAgpy48ZTwAIkFCLREAR2ZiPWRf+CySqSTo00boew=;
 b=w2YFFNlFeps3RJT+cozx6vu0mkiapxojdtf1pr/11JcXWLMPhHwa20vkaTxRxZ06qb2h
 2zhQJ0WT/PnYNC0u9doVAaqTObxZxl+ttXaNWJSy5mOHG8KDv+clNUhCz5O8KKliP/Nc
 aYzyZG1VZ3DzU9I8XV2ITN1obBw3Borlm3WLEX/NmusIjBMyAp8aIBKRoaZDlHKAq9Tc
 SKoEDHW4PXVwTkLwBKaBAbD8w6EdzZOO46460pKAsDQ40Q+vAT9kdOBa/ZptWk0OGRw3
 jngHzJpvUnOXCVBqc3Be4SzO5X2HDl8uEMTATtIYV7+J+0lorWO99ADnHjYjZaYGanRc sA== 
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3qssc6g1d6-9
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 24 May 2023 20:22:08 +0000
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 34OJrquf023970; Wed, 24 May 2023 20:21:57 GMT
Received: from nam11-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam11lp2172.outbound.protection.outlook.com [104.47.57.172])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3qqk8w8ub3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 24 May 2023 20:21:57 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=jvwJ7iiF4a03CUVIefsalFLcO6PK13ge7Mo940585RoRhysZ+KSiYVUr+Ci8/HtFBGU7v5pC55zy21OS3yAQJOxDhKVjhiCR4TY24tqz7EWX/mFMomuU+uSodNOG+Zp2p88fckdS0R0LXJLGoC7KY0PVYSBfCy1qY9E0aFbr+SFnZvl6toPGgCEdLOthl2hP2b/Eq63MtXyAXO5uhmF/wkZTjOftH8M2hQFRvZniIwzSqcKwSAhIviMW4Tt8wtoF0KrkYnUNXUhERzN3Auaz9DzYpsgzrVDmM8aeuQO+hFFo3VltVZlqlnvfzsV+1zjXSYf6HHF53bLX0sYX3RqI4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1EgAgpy48ZTwAIkFCLREAR2ZiPWRf+CySqSTo00boew=;
 b=UqyX+pN54aJwF/KE6mDIcyGQr3bwLTTdm9v+D63Yu+GN9VzN/pItgsDM9dCZCL/pCQdx+JTKG7o27Jehc0umTtayId0ROY89Go7lviPQLTGwt05p5w50c5oRefQqFPpztYFiWkzeWXFR+nfMne7vNTgNq49cG/M+4SVfTI15El8X8wAatMCaCDOMadhFp6L2pkeYc4BTdp7EY1Yml6H7iaMxUbJG1mukvH3ZUoa1PE+8241EEhMVCfZjcMVebEm16mSk/bzR7obz4AYyBxybp+LgBUAAbv1+XxHiW0j1Sjlx6n95JVUFsv9CGJL0n3p39flUDgf11q3Ufpw9LUAKTg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1EgAgpy48ZTwAIkFCLREAR2ZiPWRf+CySqSTo00boew=;
 b=F3mvIj47OkMz74SEGvKZ5ToFim07/3IHTEhhTdRebWFX6i5FMWSLnDHoQFibwR88yhD4odM1NMB5r877qP9Wgn7hmzBAfPbD0GApaYe/seU18GjtPLlq/1xLWTGEcGBjinLdZHaENF/rJM0Cl8xS8JOdlhDBdBBm0L7wu3R3hgc=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by PH0PR10MB7027.namprd10.prod.outlook.com (2603:10b6:510:280::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6411.28; Wed, 24 May
 2023 20:21:55 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::4204:ec15:178:b2f9]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::4204:ec15:178:b2f9%5]) with mapi id 15.20.6433.015; Wed, 24 May 2023
 20:21:55 +0000
Date: Wed, 24 May 2023 22:21:49 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Ard Biesheuvel <ardb@kernel.org>
Cc: grub-devel@gnu.org, Glenn Washburn <development@efficientek.com>
Subject: Re: [PATCH v4 0/5] efi: Implement generic EFI boot for x86
Message-ID: <ZG5x3QOCTTgAWFm/@tomti.i.net-space.pl>
References: <20230523153145.822782-1-ardb@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230523153145.822782-1-ardb@kernel.org>
X-ClientProxiedBy: BE1P281CA0230.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:8c::15) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR10MB4822:EE_|PH0PR10MB7027:EE_
X-MS-Office365-Filtering-Correlation-Id: 72247445-e0c4-455b-f3ad-08db5c94845a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: oQsF+B1YLZidG1o5kl2a/KP6U5/f5Sw4QZ4Flk1pWInTKmnPEvTVn75xu4hYDYkWLlxWaWiBsrLEBaZbzapaD599VEoymwW3wH9ulhbcHU62N/hszan7Rw9ghxJCe3/ctmtmlLx+ISORoz5NWGaRhCF04vWUVJ/lWcDJsKPwRAiCQsHi3n3d/QE+yVoZf+LB+k0KwA28XEpG+thbT6TFJjBDlFTyTUfTbfG8aJCYvgphy2CZwPGVKksj+PNn8eQviUWcx6aMTEpUQDeW1QHatJl8UmwX7rFjnWy5OED/Sm0MlGNmkhqXQSLKCS3cJjdys1v+rV9V3r7hZ/PVRErCXiy44QewvZSTOKcfhVDDHhU5UtT+r/ymH8lh1cp1uaUrLipNr/ktz9uKNv4r3MpGKi8dODlxEYQ1eQtQJnAjSlr/VDIG1xCkb2ptROnaa0/o/M8qwTjYskU3KD0/or7GuuccL0wBOlAjcGpfaBJU9Xtt++Svi+g/O1YiAJ2kQjOXEUo9wo11d1qpGIDrh4YUamr63hVTiXxbCrxVC2oN5v+XnPFLjxFxTkEJ8MDxq84qauP744B18pdoUxj8J7Jg5L3cCcyA6E9EJwIeuJP7kcY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230028)(39860400002)(376002)(396003)(366004)(136003)(346002)(451199021)(186003)(6506007)(26005)(6512007)(38100700002)(9686003)(2906002)(44832011)(83380400001)(6666004)(66946007)(86362001)(66556008)(66476007)(6916009)(4326008)(316002)(6486002)(41300700001)(478600001)(8676002)(8936002)(5660300002)(41533002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?+ZxyFw5H2c16xW3LJuZxy79r1W7AdhIMSN0LuM6bkWZjffUIj8/jbseUr2kX?=
 =?us-ascii?Q?2MlpBPb0ufoz5BiI7HgFFAKGG1yirL0Hz3CpBOqowx4LHl1EOQkLQhF1Y8kg?=
 =?us-ascii?Q?F/yyTqPN165hCkXnefE6lBYucFBJ4FbS0iGTuft6bIXovg6R9+KRUGdCOoRp?=
 =?us-ascii?Q?jAnOPebV9QaX1PIT7r6ySVSuTCnywxtWbrjq+6v1WAPwzm3E24EXwCv/7vc8?=
 =?us-ascii?Q?JUD+4DodTUjvJRA7FRerYREUi9it40QgxKxHb7t7UNAZAJW92BiYSpNDGdIF?=
 =?us-ascii?Q?I4zYAUcQjw5vYJ6yp2vykZgf3qZr197NRJi0YoHsF4NZSI4xhRrO4lmMI+Xo?=
 =?us-ascii?Q?FVZqYEHgDkxy9/+jsHZyZ8BPJ5EexqYx1Lthsm3CHiUPDPoCsuuTqOxu6LZ6?=
 =?us-ascii?Q?Y1KD1wkIY1SkjXQ8hCMbEAVVXkG0TddjiGED5uNNVpH4Vt43xQl8M2HwmOr+?=
 =?us-ascii?Q?P/ikhaxqT8+4OFf3dMx3gPXNyahUHCkH/dZDgPfFONtAyoqUzt7jmGy2vKUC?=
 =?us-ascii?Q?H3+Ao2HQAgRt8tuTamnhaHE86zD7TdVLIHqVVN7DHjA48DKgW8sMuyJzhoD7?=
 =?us-ascii?Q?Nu1odHNQeiiVQqfXxkFEvPe34csrcy528uJ65gT7rK6mdMwRwofqkg3SoL3F?=
 =?us-ascii?Q?GfKm1CRCg7tphITWj1CUo8PbdyYZKwiag/teZ2zRo1lQaAfQVg8gS7OItMU1?=
 =?us-ascii?Q?h94lhXBNqt3ARENFaodSiOn62xechMOwJs2SCliIPdsk3rJUnhxJdCIBqNc2?=
 =?us-ascii?Q?nNocuj27B0nSC4OsSCtWcMdDMENaIT36G8AeyMhYn14pnIhA9wb9+jGY5t6r?=
 =?us-ascii?Q?fkxMMpiKTcPLUYGhm0VmwnGGaiH6GJeYGcGK6lfLzVFFY8GSvPhY1U+shhaV?=
 =?us-ascii?Q?UJaePghp9oX9k07hDHZglCi/gH2QFAAa4m6ei5E1Wqe7YP1hwRd0KJFS386S?=
 =?us-ascii?Q?E9d7xss8RTdR1zGXyJU23zwauLU2c9fS0rqQYX8+pojgOxUa9aRSaWt7yS9A?=
 =?us-ascii?Q?wtFhYBJW2rgKZIidVNfv6uUSETPJQM09PlJm9rjgF0DvQh6Miq3HaylCOoqm?=
 =?us-ascii?Q?DRdsb50MJA90GZ1Fti8QXjGZG85XCUhL4x3uOgFlrfHzZpXeagwABf3yhyCv?=
 =?us-ascii?Q?nxYhlsr7yL/x6zEIYm+shhM4oIBs0RbEUZRMPHIDIotvxcXrS4lzEbXwvblC?=
 =?us-ascii?Q?1pLBUz5zyjShkbgig5qqZpjSIA/26oVclIj0SOUW9a82658Tr2ca6USunzUM?=
 =?us-ascii?Q?uHEpnJRVaPhELY44x+oaScoraDj2B/hLlyOwm6gPw/QtNrnZ7nxKjGXRLe9I?=
 =?us-ascii?Q?exYboUzu4FNSmQIgX2IDDdpJ974zOmPha1peuzfzRiX/saGLTI/Exr8tGIEH?=
 =?us-ascii?Q?VHVH+Lpnj4nUsX0AtZNRM7BoZV4O9INkF/5oMiomUHF19VF8Hyorw1+KA1Sh?=
 =?us-ascii?Q?hbpV3Bu2nNIAHdTvUJs20C5dehGcFDkKys5uEVJ0HXvRqh4/7W1Rrs8JnJeh?=
 =?us-ascii?Q?XqAfma5DjbPfzkpPZ/wXqtqB3MxcqMzjdicVTZsr4Fy3FdKWu8PjVYkx9HPS?=
 =?us-ascii?Q?95BMCQ7hnOl+GEzcbY6d6X8s/+l3oIFfgjy4iBIV?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 88QqSiPxp/+QSu4Xc5/jOCWvf3xAKl24Gb7zQI0fGvDUf8B1gNQVDOgNP2DcGWLAu6uTulM/uToI/62kDwDbNI3JmYG/HZJWCewognCPlIfmiRf7iUENp9Cs0m2BBsi9sn2o1RNtlXMDW8NdbqCciw7SzlwKmgxife0boC7zKKWmcKcnaFpsgG3QfRqx5N5Q1lQxfRGlPJ1SHJ6+332u2iKVY6Cfos59CxbwYA0eE7ZZmwimDMfx9FqDsD0a0VOcT/gmJdrYf1KwM3GNp3uccZVIDhNoCG24ExC/kBQxkFPighRFYLu0E23w5Mh1Wr33brYDlwb3vbxVr6wmBqrtT0qiy4dKBRDXDkcHTKuK58JVigSLhzcHdIdWFPA6n/VlJBYPJtEDC6gK7rPdfmJLeYFPllOEf4yDD36og9Gc1bqzktRrkt9lqLXAf/eJM102dGqpmvj/sK37KojaL1tXh85J8AKwhU2psaCcpCk11+yyJheq5zGdxMjIu6q1A6h9UARwe4XpLhbnYzcd7CCjTkwHc7AMQs0temsKG6YYpyRaaNZ3qyqH071qxe407eopFwHzy2zA+zUuVSv5RtHYguCP0Wq+3xQ0DjH8CIZyTdmDwrgueqxxm+KfWLdG/olN27fgIYG+uAI4FOBDg62Tte7anPsDsfjNU9QjshCrg+vkS5N7HFiUPYfSYb73NdFikPcNlagDY5aVbm3tanqZc4zUoGSyPAewNar0FY0IQHWG4eswVF72pVE7YEqLxaMoJJJpvmunLoxrqRWOY8rieVXRH2OHLWMsz9KZkUKeFr6+xRL2jlZM3K11mWcX0Ioh
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 72247445-e0c4-455b-f3ad-08db5c94845a
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 May 2023 20:21:55.0784 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WwYilfG46CFKWZKHnZoI8WDBU6anfhAJG+VfyYPDCqu69Fw91altJ4z2nSXmqs5zJZwN64Vq9UY97w616vTUdQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR10MB7027
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.254,Aquarius:18.0.957,Hydra:6.0.573,FMLib:17.11.176.26
 definitions=2023-05-24_15,2023-05-24_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 phishscore=0 mlxscore=0
 mlxlogscore=999 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2304280000
 definitions=main-2305240170
X-Proofpoint-GUID: DV0zucz9jDqbosRqTv3CU0c06GEavvKO
X-Proofpoint-ORIG-GUID: DV0zucz9jDqbosRqTv3CU0c06GEavvKO
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Wed, 24 May 2023 20:22:16 -0000

On Tue, May 23, 2023 at 05:31:40PM +0200, Ard Biesheuvel wrote:
> Switch the i386-efi and x86_64-efi builds to the generic EFI loader,
> which enters the Linux kernel via the EFI stub and provides the initrd
> via the LoadFile2 protocol. This unifies x86 with other EFI
> architectures, and removes the dependency on the setup header and struct
> bootparams.
>
> Do some preparatory cleanup first, so we no longer need to rely on the
> MS to SysV calling convention translation code.
>
> Changes since v3:
> - add missing efiapi annotations to efiemu routines
> - work around dead code warning from Coverity by making unnecessary
>   changes to the initrd loading logic in the generic EFI loader
>
> Changes since v2:
> - rebase onto latest master, which has the Loongarch changes
> - retain Itanium support for now
> - simplify the fallback logic - attempt to load the image as usual, and
>   fallback on failure or if the image does not implement LoadFile2
>
> Changes since v1:
> - drop Itanium support, which is a maintenance burden as it shares the
>   EFI code with other architectures, but does not have a EFI stub in
>   Linux, and there is no way to test whether our changes break the boot
>   for it or not;
> - enable generic EFI for i386 as well
> - wire up the existing x86 code as a fallback for kernels that lack EFI
>   stub or LoadFile2 support. This removes the need for additional
>   changes to support v5.8 or older kernels.
>
> Cc: Daniel Kiper <daniel.kiper@oracle.com>
> Cc: Glenn Washburn <development@efficientek.com>
>
> Ard Biesheuvel (5):
>   efi: Make EFI PXE protocol methods non-callable
>   efi: Add calling convention annotation to all prototypes
>   efi: Drop all uses of efi_call_XX wrappers
>   efi: Remove x86_64 call wrappers
>   efi: Use generic EFI loader for x86_64 and i386

For all the patches Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>...

Thank you for working on this feature!

Daniel

