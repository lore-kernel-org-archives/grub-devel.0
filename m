Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mJJAF-0007cn-Kl
	for mharc-grub-devel@gnu.org; Thu, 26 Aug 2021 13:27:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:49726)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1mJJAE-0007Vd-8G
 for grub-devel@gnu.org; Thu, 26 Aug 2021 13:27:42 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:42050)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1mJJAB-0007hU-UN
 for grub-devel@gnu.org; Thu, 26 Aug 2021 13:27:41 -0400
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.1.2/8.16.0.43) with SMTP id 17QExipp010695;
 Thu, 26 Aug 2021 17:27:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type :
 content-transfer-encoding : in-reply-to : mime-version; s=corp-2021-07-09;
 bh=8jE4RtAAW3C+09o3gHlWcBpNeli3kKmyvOT7UDjSaCA=;
 b=xko9/icGpfvTbHimMTupolKxKo9q6o0wuuYxAS+XTuem9veh9/oZJpfI6Ey+BPuae/hP
 UTzwSVNkKWeA8fsOUgH2SSKztHBFb7xqn2HOP0GX39WKRWgjNE9hHFWgzklHbmmEgVXH
 VNFKPkluYwo3zBTZynT9bbGpZEXzXxs6yktJjzl3pN4g/ktjvqNuN+KZtJ5cxo02nXcI
 UeeD77xQF4b0+8Nh9Ihk551gE4GAcJ7SbhO1CRThg/zYW1XCeB5hza6z+Z14feeeNRjT
 aj5J5mSXUeK53yVU7CWOBT70lSOc5U8xZBTvU0K2AfuwCuocS4MvHDMi1ZsjBprasGZU Uw== 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type :
 content-transfer-encoding : in-reply-to : mime-version; s=corp-2020-01-29;
 bh=8jE4RtAAW3C+09o3gHlWcBpNeli3kKmyvOT7UDjSaCA=;
 b=L0Zp7wU2IYVyZJE3SulUj15r0Ms1yJKEWcgwY2FPd/Y7NwyMlweF7284PFIrXFj+sIM3
 QswGZuG7JAb5hJ5X7jUugl65lLVNp8BloM1qMSjBfTSIq09NyY1EdIRKoSZ2mwbAQyj0
 tiVR8nFb2Ir4ZzaxSV0Tf8XF7con0p8lsuuhKPrn0puwS2KftzHFurZj6Kkh+kaa0yuQ
 3I+cHdLg8R8CNmqJ6j8o+fpQTzcyP2pVXphXLyPLgXpxOuQ5O4BFJ9UUy3Ku0vMT5ICf
 uOimJ4V5JQb8GWc5LUcEIm7YCb/eRyobPNqqZxpxRRvUQzx6mJjsCE8+PQzvGO5/GNp0 TQ== 
Received: from aserp3020.oracle.com (aserp3020.oracle.com [141.146.126.70])
 by mx0b-00069f02.pphosted.com with ESMTP id 3ap4ekspuy-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 26 Aug 2021 17:27:34 +0000
Received: from pps.filterd (aserp3020.oracle.com [127.0.0.1])
 by aserp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 17QHPQon121368;
 Thu, 26 Aug 2021 17:27:34 GMT
Received: from nam12-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam12lp2172.outbound.protection.outlook.com [104.47.59.172])
 by aserp3020.oracle.com with ESMTP id 3ajsa9ngg1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 26 Aug 2021 17:27:33 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=PAMRIND31G6meLYAQOVcbZ/nORK5y78IZQMGfVIqrNG7DPgid9zNQ+xUwGy3eVcPho1MsbVmIYMD81IjHEA101YlhGaXyETp7lCcmu2WIWO/0R7Q0ZbxnLjxIvVdh7sqUtWCWPk8aQym4KNjHARWXPms5oFzLz39f2NOspLGA9UMYt7zbpC06Tv43Racf6dXk2BHQc1FWR2enEkEchBTmb3En6IT8W1+R8NutgcLe9silBkfhZycophI8BLxZYMJcFnI2hst11ZDFs6CSMdfQYLeIwA0ssYFfU6aFPJKyLKO/4FDVg/EzobdPiBJtSs1wsfiKsa5UxTC5hjlX8eueA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8jE4RtAAW3C+09o3gHlWcBpNeli3kKmyvOT7UDjSaCA=;
 b=eZzxl81/qEsSRi1wEvaMpq6GZMZ5510axZWkjiwghhHwP4vN8yplqzKxoT4jDx8uh98FEfAArzxEjhuOP4I752R+pWDwjSB12yH+/T1wToPfNUj6SRKAEo6RSlp/l9tY8au5CkZVgXCqtyGNrMB7s9TrnNx8hGXiIaHTKZWtEsUQ8ve+Q4+RIP5uiLkkXALkJbj12BcyhpnB9C/kBevbc7o8DdX3N9+psYuvFmTixVVZJglp6VhQmYELROduUGBx6KqwAbujUSreVadPNRAkIYazG47oBFLESsKCxfXe1ZO++gwB2VcJdLFSgwrZrQsliBPZ2vcqCQCp5T6IHotaew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8jE4RtAAW3C+09o3gHlWcBpNeli3kKmyvOT7UDjSaCA=;
 b=DS1PJQbK+acR+ZCur2W5Mw+KX00WFaJzkhcE/5sndtnvTPkfz2iRIUlvoscFaXtW0ZuSg4y7LM4iu35j2Mxi3nEgovtEbVqf4blM6HJ3wfFCSyP79PRk8JmsO2Lm96gYE3dAgUyciKWN3hWoAYck1hn4Mh5YRjE0qMuVBBcwkeY=
Authentication-Results: google.com; dkim=none (message not signed)
 header.d=none;google.com; dmarc=none action=none header.from=oracle.com;
Received: from CY4PR1001MB2230.namprd10.prod.outlook.com
 (2603:10b6:910:46::36) by CY4PR1001MB2229.namprd10.prod.outlook.com
 (2603:10b6:910:40::37) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4436.21; Thu, 26 Aug
 2021 17:27:32 +0000
Received: from CY4PR1001MB2230.namprd10.prod.outlook.com
 ([fe80::e0a6:ce87:61ef:b0ba]) by CY4PR1001MB2230.namprd10.prod.outlook.com
 ([fe80::e0a6:ce87:61ef:b0ba%7]) with mapi id 15.20.4436.024; Thu, 26 Aug 2021
 17:27:32 +0000
Date: Thu, 26 Aug 2021 19:27:25 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Fangrui Song <maskray@google.com>
Cc: grub-devel@gnu.org, Alex Burmashev <alexander.burmashev@oracle.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Paul Menzel <pmenzel@molgen.mpg.de>
Subject: Re: [PATCH v3 1/2] configure: Remove obsoleted
 -malign-{jumps,loops,functions}
Message-ID: <20210826172725.o637wnyr2okghwcw@tomti.i.net-space.pl>
References: <20210826160232.1189046-1-maskray@google.com>
 <20210826160232.1189046-2-maskray@google.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20210826160232.1189046-2-maskray@google.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-ClientProxiedBy: AS8P189CA0006.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:31f::33) To CY4PR1001MB2230.namprd10.prod.outlook.com
 (2603:10b6:910:46::36)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AS8P189CA0006.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:31f::33) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4457.18 via Frontend Transport; Thu, 26 Aug 2021 17:27:30 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 77faafb3-09ef-4cc6-2eb0-08d968b6c969
X-MS-TrafficTypeDiagnostic: CY4PR1001MB2229:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <CY4PR1001MB222947FD167509A324C86416E3C79@CY4PR1001MB2229.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:4714;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: l2GfHpV4ZZpw4KTQFqgqdTTrxZZyybDcNCzgsZZ0+k1c8Iwx5f57O5LtE8GPDO96MFNQALVQp3fOjYP9buTgqwNqBLi6MMpJVtVcCMDJ0rt4h8UsFsJ5gxn3xIIqPGz1mgoBxUiq+lwfioKRmxuHVF62TjZJHIby+C4z+1jpf7YQorPzGeen3NsTrvzXOY10NeLiooUh55ILRYl2kZyz3xaU3M4qkkE8xCIaBKm3mV9f4+O0FaXDmilNK//lHnNcjQYyqSmroEHNzZW8igG0gSxzDsad+6GkJ+cBCIRjYIaF9asCpx64yS+hHNq/JYAi4A1+G2RYTNLmovuGv/wK6mkWqwzEPVdUB0ZmFsiPpSimdpOsdPY2UDtBmZ4ba6L4+bFSQnO18p+QnPC7IqLhIT4/xyMwB4Hmnvbm5zrnUDJD60oXFp6a6Lc6gN+zqtGlhZtaoDPIWlvDIDDThSIg7UTApQku5r3xUAp4377B4GotzYNeHCTp++touBsI1n/+8DLu+R9Ffb5yIOiWBK7s7VAy9pfcDeftNXVG3RYr/Hjevnf4tfSZmDVMaQswu/DIbSZ8CR7/HCCQ8iZ7pC3j5Dj3pN7PgIzgaXvxGgGSayiY0RPdQ1NGpo+jv/5qEpmQl3201H/7h8JH65HyH05IAtFdXPQ1gABEcRpVtoH/4E1So44qb++3Fq7V42yxpmddwHnazw2cvTXBF0yKyFtQGw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY4PR1001MB2230.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(39860400002)(396003)(376002)(136003)(346002)(366004)(1076003)(2906002)(9686003)(44832011)(8936002)(26005)(316002)(956004)(83380400001)(54906003)(8676002)(38100700002)(6916009)(6666004)(4326008)(38350700002)(66946007)(478600001)(4744005)(55016002)(186003)(86362001)(6506007)(5660300002)(7696005)(66476007)(52116002)(66556008);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eFp1dGMwS2d1WkFNYkliY2ZlU0dUbkh4aDlmdDI3MnJ2TS9TczNkZWIzaC9X?=
 =?utf-8?B?b1FnSnZzRlFzYnh3UFJyWW5BdktvNW1uTXRlUEppM3RDRWZGZFFWWE5jNzRN?=
 =?utf-8?B?MnJnbngwTmc1WGZ1azdxc3lqanBNcGlVZzlHWUJoQ2FpWVRISFo0KzVicGVM?=
 =?utf-8?B?cUVYODFSWCtPbGM0aVNIbGlVL25sOHh4RjM0UHNLaFJDNTJEMTlSbzhGVFhi?=
 =?utf-8?B?WWxlVTB6MTRjMW1QR2NjeHRMeWZ0R010R0F6V0pMVHltdlRaTXJFMkdxNGwv?=
 =?utf-8?B?MGp2VjFDakF6ZzNxNUpNa0RUWldoY2FCTmJES0ZEK0F2aDdUbmN2cGR6cGNv?=
 =?utf-8?B?YjQ2UHZqVWtSQ20vSHY5SHNvOEdKWlJCcXpWMU9rWEZrTFNoMjVyc1A1M3Zj?=
 =?utf-8?B?SXhDbkFXem5LVTR6R1c0dWlaS1VabW1QeGc2aVl1SElXb0xNZlhaY0ozM3R5?=
 =?utf-8?B?RVcvUG1zejF4Qks2TUp0ems4VllqVXVGb2xhdHRGekUrTzRJMlExNEMvdWVo?=
 =?utf-8?B?Ukw4YUtPajlQUlZJc2txTUwwOXJZalVvRGtSb2tXNCtRNmtZN1lYUGhWUFox?=
 =?utf-8?B?UkFqY29GUDcycmhhT2FhY1J4aU9QR0UxNVZzWVZkc2lHYmZOT1Z3dDFNR2U4?=
 =?utf-8?B?dGtMSTBjVVJ5cUVoQnBHMDNsYkJMR081R2N2MndwUkxMaktCSWx3WXFuS2xt?=
 =?utf-8?B?ZVhERkovMm9nYzNiQXdYZ3ExbDBOYlk4TkVpVkJKbGw0Yk9iZ2pWVlp2NTBI?=
 =?utf-8?B?alNUM1Z6N2crQWhvSVU4Zzd6Sm9kZFBhQlBMcnZydm1ycW5FcFYvY3RoRUZ2?=
 =?utf-8?B?dE9rVHdBUkhXeDhxbmVGbHE1WithTlJFTTNpTElJZG1rdFJ4VHo2dEFPMjg0?=
 =?utf-8?B?bVdjbDROZ0Vlb3VCMmtRNzFncFJUU0JXcTQwNktuaW5jQzBmbm5IZEN1Sjdl?=
 =?utf-8?B?R29OK3hWQ2lvUDVoMllXTGRscUZjMnRVaFNFTzYxQk1hc2psWnA2YlE3QWFt?=
 =?utf-8?B?bUZVc21YMUovQ3BoTUorajBnRVBtamF4aWk4RGZ5UEVSL0xoUEw2ekFNZVlh?=
 =?utf-8?B?OXhBa21kOUs0VGhXWll4dnJ2aS9pOTZMMDV5WnIwSDlNbGlnT2NlVjJqZE14?=
 =?utf-8?B?Vk1jamVObVljVnlnaG1qbkZiUG81VjNvQnpDUU9RZzZEWk5Bd1hOekZJcGU5?=
 =?utf-8?B?TVltU2hkOVBPSmVJRmJDYVc1WmxWZnY0OUtGUlEzeC9tVUNXckVsdWRKWWVy?=
 =?utf-8?B?dVJGZDdVeThyZG5RU0FCK1FhODFRWHVoZXdBTVJOUXVHS2tQTmN4cjJZVk0x?=
 =?utf-8?B?VSt6dFp6NDQvVld5SDlMRGYxZEhPd0hYSEQ2aTVRelNFMmJuTzl6a2dYaTBu?=
 =?utf-8?B?bzdXK3M3OHpRc1BwQ1dYaytLR3FBa0lQY3VTQTBzdVg0WVRqdmd1c1o1emJM?=
 =?utf-8?B?NmR4OTY2a0d0ZTZpNnY1ZGsxcFpBUVhnZlVDQkFYT01UNW5FVVBqaUdJQ1V2?=
 =?utf-8?B?eHNZdzR1dGJrNU5ZamJNMGdUcVArQmdhZ2gzSTFHZGt3dTR5WUtmSFhjUmtH?=
 =?utf-8?B?R0hQMmwySlp4TGFjd0I2bE9VOHh1anoxVjNyRGJ3K3dlTXpnL0R5VDJyRFZV?=
 =?utf-8?B?b3RvRlUyeUZmWk9nSkovUXlNcWcydmt0V1FUUUxIbnF2SnVhKzErRVV1c3NI?=
 =?utf-8?B?ZkxyV0Zidk5DUDRwbTlIU2dqSWlMbVZQYTVXNXM4MktBWGtCY3hxZnFmR241?=
 =?utf-8?Q?a/dEWkX9QwcIYy4JdFSJA4kOv/gToQefylLkZI/?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 77faafb3-09ef-4cc6-2eb0-08d968b6c969
X-MS-Exchange-CrossTenant-AuthSource: CY4PR1001MB2230.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Aug 2021 17:27:32.2914 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UsdAtRv8wwHDwUV4mkzeRUWfz9buxifkF2dP4Go4hBU6A/fTSvHcLDdcDtKAtLtdmZfwj/OOzumnr86drQZ3eg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY4PR1001MB2229
X-Proofpoint-Virus-Version: vendor=nai engine=6300 definitions=10088
 signatures=668682
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 spamscore=0
 mlxlogscore=999 bulkscore=0 mlxscore=0 adultscore=0 malwarescore=0
 suspectscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2107140000 definitions=main-2108260096
X-Proofpoint-GUID: 6vplyQe_SfHnC-lfZJZP_fQP952uHWG2
X-Proofpoint-ORIG-GUID: 6vplyQe_SfHnC-lfZJZP_fQP952uHWG2
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 26 Aug 2021 17:27:42 -0000

On Thu, Aug 26, 2021 at 09:02:31AM -0700, Fangrui Song wrote:
> GCC warns `cc1: warning: ‘-malign-loops’ is obsolete, use ‘-falign-loops’`.
> Clang silently ignores -malign-{jumps,loops,functions}.
>
> The preferred -falign-* forms have been supported since GCC 3.2, so just
> remove -malign-{jumps,loops,functions}.
>
> Acked-by: Paul Menzel <pmenzel@molgen.mpg.de>
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> Signed-off-by: Fangrui Song <maskray@google.com>

This should be in the following order:

  Signed-off-by: Fangrui Song <maskray@google.com>
  Acked-by: Paul Menzel <pmenzel@molgen.mpg.de>
  Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

I will fix this before commiting. Otherwise LGTM.

Thank you for making this patches.

Daniel

