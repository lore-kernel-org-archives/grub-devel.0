Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mZvuq-0002dK-L9
	for mharc-grub-devel@gnu.org; Mon, 11 Oct 2021 10:04:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39166)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1mZvuo-0002cc-K0
 for grub-devel@gnu.org; Mon, 11 Oct 2021 10:04:30 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:57088)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1mZvuk-0005Cx-N2
 for grub-devel@gnu.org; Mon, 11 Oct 2021 10:04:29 -0400
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.1.2/8.16.1.2) with SMTP id 19BDTC0c013064; 
 Mon, 11 Oct 2021 14:04:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2021-07-09;
 bh=9cvmU8vDJk9STWQI8XcV3Z8s+8ZdMf/O3v+4jd3HQ6E=;
 b=Yec0+kyS7RRoFfusLzeQBmg5FRy1PK1bFQna52PNtVtyPN1epiaE6o3BIcd/UhYHIq8S
 saQ1SBSa8KpNfeyf1w5zgiviPOR0n0Ek6k2gfIV2WbaOtKlXFeGBTOIhSHfm/oi7q1pO
 h3gvQwQFnd4SKHs2t4RUSbD5EQDYg9C7icwi7IJwFoKXYQkU2w1A4FibguPXQyTlfpeX
 GZl5k95NVqeU/nGejJviiT4bQ2fd3y7dDJvPNiMNBRjWOR6yhqDPtIc1jcfdLGdbWWF8
 wNbEOua7HVpXEjWKbH30S72qa6IQTaZqqTlZ/EZcCt05MVcO3Vx18tysQijNyeUDm4SS XQ== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by mx0b-00069f02.pphosted.com with ESMTP id 3bkwxh4ffd-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 11 Oct 2021 14:04:20 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.1.2/8.16.1.2) with SMTP id 19BE14GN160378;
 Mon, 11 Oct 2021 14:04:19 GMT
Received: from nam02-dm3-obe.outbound.protection.outlook.com
 (mail-dm3nam07lp2049.outbound.protection.outlook.com [104.47.56.49])
 by userp3020.oracle.com with ESMTP id 3bkyv89sjc-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 11 Oct 2021 14:04:19 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=bAX8S5faDxBTpLQouah9p7j4w0MHB6s6GU3gbt1nSZGIgFMExrstvXUkLruSfoyCmaUGmpwnVjJQrqNdcy0s1+LFB0w7jl2pvKcAVOLejrYag3r3755WL8d7Dn4kN/RId0QlCsIxdRImxJlJVSG032R8qAwTvqpMMvUl2X/6L3coFYMXhXhtz+uurBWTi79Bl6CAUwc3tKK/EaWwtGrTiUY/a4FiYPx4A4tm7SFDbkfyF45mAaH82rCXhDYWMfEd7ma57Tl5VWsGk2v7jcD+ywmFkEizHb41ipDWAamypPbctGs0wQdgWpzE5prNr+mCQaFfaNP4d1oc0O1AJ9gsPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9cvmU8vDJk9STWQI8XcV3Z8s+8ZdMf/O3v+4jd3HQ6E=;
 b=QJdvuaMXU2KsvBVqel0grZSTbOKheWs/XCg4iZUD286sjcEiqJot8P/bYoX1AI/RdlgLprcfvVmHtgeweLFaM72yN9gA8jhYhc8FlVPdu2dnqRr0HyOfs4Omr46CQ3inuCe3Lh40Oo7dbNV8b7Oa4wJLFUkvYdAHLMlyC6IRxBg3/kROhnAKhmZhdf5+G08sIE8C6CIazwMqSct+RHV0rdAdU6nd/XqEOrZ7xOio9qNqpwY7epI06ArRkmYSeyT4Yx4WL0vgeIwc5smWFrYuV+6YUvSFom/ZAaZmlrdk6TGNeXWJFB4CMh1pEbgDFwhgp0V5iOh/Wnwz0Badf29loA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9cvmU8vDJk9STWQI8XcV3Z8s+8ZdMf/O3v+4jd3HQ6E=;
 b=zrgh9jObA3chRNgrZ+pO/j/+fFWIduupVnYqjNmfd2kksO0aKyr2KMtAkMm+INQr6hL8A7yaSwMw0JWg9Tpaen6Oxny0Sh4F2cnQmPUBeUimAO7ziV4GUEfevxn4VU75kDAYOpzhRJb804nXlw8MjZ1+LCHvtur9eNX2teob3xE=
Authentication-Results: efficientek.com; dkim=none (message not signed)
 header.d=none; efficientek.com; dmarc=none action=none header.from=oracle.com; 
Received: from CO6PR10MB5426.namprd10.prod.outlook.com (2603:10b6:5:35e::22)
 by MWHPR1001MB2224.namprd10.prod.outlook.com (2603:10b6:301:2e::26) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4587.18; Mon, 11 Oct
 2021 14:04:17 +0000
Received: from CO6PR10MB5426.namprd10.prod.outlook.com
 ([fe80::8ce2:5d61:63af:eb84]) by CO6PR10MB5426.namprd10.prod.outlook.com
 ([fe80::8ce2:5d61:63af:eb84%9]) with mapi id 15.20.4587.026; Mon, 11 Oct 2021
 14:04:17 +0000
Date: Mon, 11 Oct 2021 16:04:01 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v3 1/4] tests: Add set -e to missing tests
Message-ID: <20211011140401.cxhg52ibqpn7hlv2@tomti.i.net-space.pl>
References: <20211007203327.159098-1-development@efficientek.com>
 <20211007203327.159098-2-development@efficientek.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20211007203327.159098-2-development@efficientek.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-ClientProxiedBy: BEXP281CA0011.DEUP281.PROD.OUTLOOK.COM (2603:10a6:b10::21)
 To CO6PR10MB5426.namprd10.prod.outlook.com
 (2603:10b6:5:35e::22)
MIME-Version: 1.0
Received: from tomti.i.net-space.pl (84.10.22.86) by
 BEXP281CA0011.DEUP281.PROD.OUTLOOK.COM (2603:10a6:b10::21) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4608.6 via Frontend Transport; Mon, 11 Oct 2021 14:04:16 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: a5ec52dd-fd86-4e05-887b-08d98cc00398
X-MS-TrafficTypeDiagnostic: MWHPR1001MB2224:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <MWHPR1001MB22243126B9CDFD76DC22BE26E3B59@MWHPR1001MB2224.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:1148;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: yKC8lR45QdqqsFhy4e2i6SFOuBBDpK80vCbpyFfZJBXnu2rwBYuJNBpNciks9tY6NdPdRSY3rQP7WLVCSrhQASE1m8m51dWUVMDYho4WRviCCQ7m66VVfsaEvx5CzOW/8rUqM5SWU+akySJP7CfbDdr56rWItjZ5mUoNn389wnVFac0ShWgBRbszw0d4Ri4HoN1LJPEPEfbLc9LSjOVSdVcGJKZO2nfpslec50JP4JCh9aPhwA78Lphhuw+NzAK9ChwybqldUz+RmkziSKVrIXF5vXA6xcodokJ1rq+6EBISYYGxTNgwFDZ5vlRUeB9PPuI8vzXYGchFmdE+jaPETmQSoBCalfeiO910TUAv4RvP5qUzkMr2+DFN4TD9/EtQNSvnpIduPjjDlGAQsexgOJLlDDhoa7icCcRgojRNc0zLC+sDT6tR0AIS0GXl3+kQ/OpWxsc7yEWEexNRDcMtR7ubMp+LJqoUx4JsO/LN46h/BLjrHFBHVVWZgYTv06Jrk2VY/9T5ZLl47iO4WJMdOpAGYVlWmdiWWAjgWGxGcQ1nKzM7ZE68y2RgITbWrhb/LlBPPeMEEusDaMbriOYAMlAOQy91D+X/Y8NXU5gZNW2zaiWcmGQ5yjsT+RcmgNA14WL+LwU4pP0v3iAD6PiId1fndQPCHHkdv5T9Jd+VKE/K+4dqPUSw232+GT6f9UFFisBaoVTj9BEBFHhYYGUjIw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO6PR10MB5426.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(8676002)(4326008)(7696005)(316002)(508600001)(558084003)(52116002)(86362001)(2906002)(6666004)(38350700002)(186003)(9686003)(55016002)(6916009)(66946007)(26005)(66476007)(66556008)(5660300002)(44832011)(38100700002)(956004)(8936002)(6506007)(1076003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?9u8LgWYc1t+cLjv+nxeZzPZZW7ahhFYiaXaEV/MJGtaYjkpKhvS+yt5z5b8H?=
 =?us-ascii?Q?egPDN4VhngMSLCNCm40/eaP+Hvk2XvI8o8sAKNegz2RPygtanyAuCIszYha9?=
 =?us-ascii?Q?nCU5Nn/hpxbbk1Or+lbnRBUxzT7olU82jt3roAmrGfrmtOVYr2Rgbn3w+Q6K?=
 =?us-ascii?Q?jx0H2QVPOZrbfafHO5d0kPkQzLRVfJXVrWOmPAyoui0fXSAnM7C37eOOx2ro?=
 =?us-ascii?Q?/nhOhxml/xTJRbVNpsyMyIrgaxXM+7dmu0WL+itff2OVoaID6fDvXVqZE3KQ?=
 =?us-ascii?Q?lRZ1bnL9szue2iqqC353PZewmkb1ztKuNkW3H1/fk+rjnIOEAdZk/4jFIu9m?=
 =?us-ascii?Q?1Q2Q8OPPfeuKPcaJWiDBy6BEUSIawpMZBK+vc0doC5XUSjVBtMIOOH9N0QLA?=
 =?us-ascii?Q?SKzAKLRK8/HiW/4MZhHdYG1n5GYjbk/B1sWWD48rxe29/eOvI+tAxqN2bGwv?=
 =?us-ascii?Q?WpPkaqBpLAHEwdEmH9KY3ake7YorwleL+OoLuBPVmDL/BTE10FvWDevyNH2m?=
 =?us-ascii?Q?C+Shjr06tdV8vYv/7lA2AFS7G6sZ57x4Y6VGMd30kgLSHF42egL2vC7B9Dfv?=
 =?us-ascii?Q?FXYBqI0uqFNlEbpd+IdW7Hw9RRG4yslqPzOZpjGUUMtCWYd4t9R7MwvaMQ53?=
 =?us-ascii?Q?8lQd/falT4Ty/hBSIKKkZCZgwotJ+vBeLKerJz/HqbcXKPDjax/fr/JGDVVm?=
 =?us-ascii?Q?hr8UevMEySL7jbwJ7w/3mJ9Fl8FGUTvcE8x5qg2vC6oE6Cx5rB3InwZQtzRy?=
 =?us-ascii?Q?H5AEZw+IsUuKQwuwDK/9DhlpYJnfc8F2smaNoFJTk5Q9ampRtJ/dcCCUjlsq?=
 =?us-ascii?Q?CWGKUrqjF5gfxKkQRzySn9kDpTbDdykUHzun7q6eRh1HbPg5tCGwbV6F3sLN?=
 =?us-ascii?Q?XXRcNqU9ggfkxdjtTP8xbnYQVPffUGYLN/oDO+88NFdZryahy+aZ20b7TqTb?=
 =?us-ascii?Q?fPzG8WorwSZ4YP/WsjbLnrQ6OUp21GJQuQtV/k9SD+0UdWhedXOlgoT0TqjE?=
 =?us-ascii?Q?EvrnPhO06oijZuZTzuUfvMGC/gebtHcTWY5bpVoIbqM5mC0tUUnTudrES1Gz?=
 =?us-ascii?Q?3F8qdkicRc+dUO0cjWgGF94+eY8JX0siSwmrQRN0paKHkyI6+L+kEVGYAMtW?=
 =?us-ascii?Q?33EOwrLvE4ctROGq00LLUyAJGpKtk81FWQRgTeW2DWK7GXmxpkkD1tLoNRwY?=
 =?us-ascii?Q?KqEEkp4oEv1RwDrkiEmQ5YR++eUGt4vEphbZ4uuDJBeV1TJESEPnvEZMR2S8?=
 =?us-ascii?Q?t+2FLDtEuwUD4+owUCPcl2o+zd+eG5Z5u193L2kjU579vBngA9PndGeqoHI3?=
 =?us-ascii?Q?g+vbn7EgcOT22yRISfTIrjw+?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a5ec52dd-fd86-4e05-887b-08d98cc00398
X-MS-Exchange-CrossTenant-AuthSource: CO6PR10MB5426.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Oct 2021 14:04:17.3594 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lizgNswas1f6/3EBrrCzaAfgLVHpjjSImqhtJe0Ydl41JeT2taCnSuGMv4Wqvn3vhuBSyE+5OKkjjcdNGE7arQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MWHPR1001MB2224
X-Proofpoint-Virus-Version: vendor=nai engine=6300 definitions=10133
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 malwarescore=0
 adultscore=0 bulkscore=0 mlxscore=0 spamscore=0 mlxlogscore=999
 phishscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2109230001 definitions=main-2110110082
X-Proofpoint-ORIG-GUID: 8JbiVCrBNJ4K-K7L8SrXqytypTl82Qsz
X-Proofpoint-GUID: 8JbiVCrBNJ4K-K7L8SrXqytypTl82Qsz
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -8
X-Spam_score: -0.9
X-Spam_bar: /
X-Spam_report: (-0.9 / 5.0 requ) DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, MSGID_FROM_MTA_HEADER=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Mon, 11 Oct 2021 14:04:31 -0000

On Thu, Oct 07, 2021 at 03:33:24PM -0500, Glenn Washburn wrote:
> This helps to ensure that error codes do not get ignored.
>
> Signed-off-by: Glenn Washburn <development@efficientek.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

