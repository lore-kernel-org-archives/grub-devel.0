Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qEVFF-0005CG-6J
	for mharc-grub-devel@gnu.org; Wed, 28 Jun 2023 09:30:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1qEVF4-0005Ad-SP
 for grub-devel@gnu.org; Wed, 28 Jun 2023 09:29:55 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1qEVF2-0000Qp-Sk
 for grub-devel@gnu.org; Wed, 28 Jun 2023 09:29:54 -0400
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 35SBT1nX015519; Wed, 28 Jun 2023 13:29:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2023-03-30;
 bh=VfOIAEJ0nasaEUY7wgyCvIGG2oAC/kdVlGfm5r0O+BM=;
 b=E0xyhDAYcAELeGO7MNWV41j5Vfnh5bMXYyBIVa+jAD2BfDEDK7j0iOw2Y+6i1fbqaof4
 2H2uPhhYy9BgYLovZUb4BLGQ7j6ihtWfxDLokOTzEXIpVflbzbOBgvLr/yXHZQLooFL3
 46Cn2vFpsdWisSfge6chFPDiLm7MuNwhSwr6xIzBxjXZTRzFOFE8n3mfUN4ukxFA6SPy
 iBvYTPxNmWwGyZFPKVM3vHWPzjDIq+dxXBSMQy4jgj/NgODvxDJBhKFW1lXbFtrQiuAV
 LHwAnEqARTTM7Y4cf+TiCRU4HDQbajh5LBydPCE+60BXkCWF2zCrb41G+2VvK7b35D7b 4w== 
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3rdrhcqk67-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 28 Jun 2023 13:29:48 +0000
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 35SCrIfg004006; Wed, 28 Jun 2023 13:29:47 GMT
Received: from nam12-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam12lp2170.outbound.protection.outlook.com [104.47.59.170])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3rdpxc15gh-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 28 Jun 2023 13:29:47 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=oMq4s5qzYTTRiFjjmI5GbELUH4chPZ9/Y/WyEw/bH+c/VTHBF0s2C7EBDMMGjsYek4gkC5V4cp69mSeWdRZiwUb1i3HOJavhD6G0HPvoqw/zKka5XhEsBNdXHB61iZi7KCVIByzbk4cfLcgmHKZpHXIuLCTYK9dSr9EPER38T68PgFY7jIqM+/XoP4pPhx3v0HWeSOmFe424394KMRoFB3jyW8yq5ncIJoeOpAJ04/naFhfnibZf/Yx9XSD+gIr1sIS62WcX4I3upsWYg5Ut5pWnVJftnBxntQdTao3qWm0kcVcLcnCn6DFEzCJ1sMtUuhCxyhAC3eNg23rnTIaS2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VfOIAEJ0nasaEUY7wgyCvIGG2oAC/kdVlGfm5r0O+BM=;
 b=jSlugLdyNrvNzW9MIAjmJp03+qayen8bzC40wpN4A+VVf/qKgeeyk30UlfCtSGuWCLQJj04mIdmu3z+pHLq2PIwqzVkDIildbmCeXHMNYyOCsHt5WkGNe4zcUI5bTwUjpCFsm6c0HXKTXxwNgWjW78h+/+4K5+XhzgNumpMaY4WTt1eHurhEs6ewChNyv4KzvKs0fX8pEDOPXR03lU2+WT8Zh8oOWXkYBoNebniX6NvzgHYROeFInyLd1a9buYmyaJzU40mz5vBUmw7680OY7Zenl1JsCqA56L05W+u6u62Fc1oTnHPkoNo9uHbTAz6B0ncauiovWyv1GeeNzOMI4w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VfOIAEJ0nasaEUY7wgyCvIGG2oAC/kdVlGfm5r0O+BM=;
 b=KCwZgS9LCxecTUEc1I87bif6QDMIXvSeoODuAenLgX/D18c6zd/4CfW2LKFtWK9OmSBNXcsyTL98h8WLmeSaM3//0FtJPFmCsva9jXnTqdZnBKRNQvOrzppYeP9VFaKD59+6OycoKzX7tRBxYr0ezsSkMgtIWa71YLElICOejh0=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by IA0PR10MB6817.namprd10.prod.outlook.com (2603:10b6:208:43a::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6521.26; Wed, 28 Jun
 2023 13:29:45 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::86ed:de25:a973:cae6]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::86ed:de25:a973:cae6%2]) with mapi id 15.20.6521.026; Wed, 28 Jun 2023
 13:29:45 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Cc: ardb@kernel.org, development@efficientek.com, dimitri.ledkov@canonical.com,
 julian.klode@canonical.com, mjg59@srcf.ucam.org, pjones@redhat.com,
 rshailu.yash@gmail.com, tobias.powalowski@googlemail.com,
 thomas.frauendorfer@gmail.com
Subject: [PATCH 2/2] efi: Fallback to legacy mode if shim is loaded on x86
 archs
Date: Wed, 28 Jun 2023 15:29:15 +0200
Message-Id: <20230628132915.28651-3-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20230628132915.28651-1-daniel.kiper@oracle.com>
References: <20230628132915.28651-1-daniel.kiper@oracle.com>
Content-Type: text/plain
X-ClientProxiedBy: BE1P281CA0404.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:83::29) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR10MB4822:EE_|IA0PR10MB6817:EE_
X-MS-Office365-Filtering-Correlation-Id: 0eac86ef-a4d0-4965-7f33-08db77dbbcb1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: wb5phLDL5CuWdvOVZ5TKzEQ0puI4fxn93o+mn0u/8eSI2MUeO8yngEl5aFX4Xuac8zoyztXRq7nmTvFv9zW7/omQvNnHG5hXZrak50iHKXjQaRKsSCfHDys+9SVtJbOVn23Tat3+XisTpUyg4iDTe3jVQ7yWQfo2XEkzdDjkvGx0UEqotSxAYdIIL3HwZUExC/YvtP+cKLEqrQcdMgM/NRbFfV9YXr0jtYVC0OySn6ZxrgCldJOarYuG6DxJiJUtV5P2Ffjii1JuOPUEp4iQj/YAiN+JEYv4xG6zMDMMYPG0ZeM6+m2JQtVvEXiW1NqBSpEyvAqnrLgQ7xi6hOGlZSbFIzdBPltKoKHrooez+OSLaf8KpCCxMbNo62wyRy+iaGsD/Q4G71Rd1MRulB8w3NEmNpLDyjVbgxxeY5IWMMay34TPtUgIge09uidmRgPBXbw+RCuwLQdzpHA53yirlmEJjsXRpcIC8QcndRJfD4I1phIkKrAVpqjo3qdTX10YCNlWfh8FaHW/mSVznmPvMuf2gSLNM3bG9XdehNe9vYtG5XA54/q6f0iiBSxGvLQU
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230028)(366004)(396003)(376002)(346002)(136003)(39860400002)(451199021)(26005)(36756003)(6916009)(44832011)(5660300002)(7416002)(4326008)(86362001)(8936002)(66946007)(66556008)(66476007)(41300700001)(38100700002)(316002)(8676002)(6486002)(1076003)(6512007)(186003)(6506007)(2906002)(478600001)(6666004)(83380400001)(2616005);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?U8R8VLUZp4r6tk2mM6SDFM4CgCddPOluHsn+FsKE4JOuRSQ9oRFcqK15bfEX?=
 =?us-ascii?Q?h1cSbVZ5DyG6j2h1wrcf/hk/8MQPwp5WuBIFT8Nf074XP2nO4F4oCoHNb/Y+?=
 =?us-ascii?Q?ctFPThqCNCGoZsqfvYJE3JeWSCkz1jQ4SWv0aT9RBR5dynCQwAAVfozjaPjb?=
 =?us-ascii?Q?0Fwbhxm/RQ0zE/8VvlC8PG3VnPrMIFPTvGg8ajXfL7X/UcoasmKYd0g1xiKl?=
 =?us-ascii?Q?Jjbpq+Ih8UfEKNbO0mqoIrDnvLiopF2TG9SM+zmszGpVcmvymXRmnZqmJZQm?=
 =?us-ascii?Q?Bx+hX895+dp7zQVP+2eihGD4C4BCa+wY3xQ2loJA6Xth33cGb5Z6z8Ok17IF?=
 =?us-ascii?Q?lbL0DSIycWxpxixmluckwbHXGVan4QdqafkcGhPseddBWw+xk5alYC1mSkZF?=
 =?us-ascii?Q?hKKaZNR2FsB5qr+6JH0tkaT1VWVBQ7OdkMndonWdFk9+jyMOmHV9Dq38J6N/?=
 =?us-ascii?Q?N7WeLp361KySgk3C5jejIygdSOAe0QNVtNROveBmLrJVyAsgGZusSHzr3qUa?=
 =?us-ascii?Q?lRZHtS4GG/LP5PpOQXmTGLEeWwak2dGbXgT2V7ClSmottnCPjM9bB6q4gQM3?=
 =?us-ascii?Q?gNOK2ovpg8DygRfzO2n4qNS5EKBuxZdbSzaD+RkkGI8FfIZuC+JbsxOUk49U?=
 =?us-ascii?Q?TAEOPP6zjrvmWosG5lAYn8SwCWgNywxXutCggc/liL6N+Ia0+F4Rstq6m0VY?=
 =?us-ascii?Q?/IQlZJ4IS6K2qtTx1mym8D207Zf7mwSa6qoz3Jr2vkU/eUB0SxHJqoSVj854?=
 =?us-ascii?Q?FDPEj/AK73xucOhc7RIVlBry26Le/c7dFe/x1qcCWHk3HSk0GrUwowa0hBPg?=
 =?us-ascii?Q?hVkwnow1IU46Pc6xiUNiyBZ+1ePMNbgMCrmpAfnTzZ5S9KhCdTlhwsQxUK/1?=
 =?us-ascii?Q?HIDmH0JBKW97rshiygw3pN2svs+qPvhRoYsVDFkKlqeCR2aZAne9GaSo6wqm?=
 =?us-ascii?Q?46k/j3101NwfGf1h2F7xHtMHvAgn5pC69XJZSntgWddVcWgtPTzRbDfvDv3x?=
 =?us-ascii?Q?jiSXgmZWyDXBYEU2ksBoOQ4nMl4twqwRGTSiPdGl0t3JNbQcGuqA1srWBPmw?=
 =?us-ascii?Q?FSTv0YRoCOk0Xlx8fSAhnYBRcfqOQxK6bV0adK8W1CjgqN8oNXPi0p2GaQ/Y?=
 =?us-ascii?Q?RnGLZmtG5IW7Z/f6QQx0mevqboMSMZi3EAfATHm5pbqoIMzM9qMR0OdfrmW0?=
 =?us-ascii?Q?cnYcxD0HXe1aWW7AdHzDNh9WeZruU0+oRDS7htRC4NmoJzdUPFwJijRwzIq6?=
 =?us-ascii?Q?QKK8x+uN7aiSOsvPaM4IG2innQ5yC8aYl1IF9H7xPuvVhKd4GEG1UmHvxfzk?=
 =?us-ascii?Q?clqHihOGS3ZZ2FifQATfkHlfRRvPt/gTZ//wPfDQYdJ+y7UvqmmaBUx7Aovb?=
 =?us-ascii?Q?VfMkx+frl5QRhC/tbkieOhNgswFYo7Ey5ma1nDTmc8wQ+GGlU9zVgUr8HRF+?=
 =?us-ascii?Q?bW2Vl993krp4aDCHESN2i8VJdBlt3ZTVuSDBiXq2eJLyiU1pcHjdMNw/JuAH?=
 =?us-ascii?Q?3TgekzdYnw1mpf68oaDdRsVXYUfdcnhDBOKI3dIjiGQQ7IfCJ/qx8j9RSFoo?=
 =?us-ascii?Q?5giKhgQdjC5nIjbcO5SHTUMyU/ChVuLNSAesMMvC?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: =?us-ascii?Q?OEc1FxgffXc4338B9t5F4PTPWov1nP8ezBryr07ySBCWe116RGck60JxTO3e?=
 =?us-ascii?Q?034TtooFqUdYPw/eSTXJPSPV7JVknvTRBXdKMws7jfD12qzsVYT2O5OlHbMK?=
 =?us-ascii?Q?NvY3Z7OKYB4FVL1x2Sp6CD95EHeZEvU0Kup1v8YSMQ+z3zE2K+txiCxj/NY6?=
 =?us-ascii?Q?ht5vnXbRE7d818Ws2QIDb2QDZy6Zi0T5JUAXur9k8kbeQJr8P0igHF7qUibS?=
 =?us-ascii?Q?b9FJCO8pD59VtVOOPIAJfCAPs5ZybVRwtmCFTXM9/UQSqfmREv7TXqpbwziR?=
 =?us-ascii?Q?nokT89SvYIfwJn4r5OXwuhvBy4dXEYN1iyxWmhkIimFyJrHnvuXOTNUW8EQJ?=
 =?us-ascii?Q?T/IB9dwwRWSe5DNYFvMKTM+d8Ymo6ycE9GE1Ma+D4zHuFAHCq0oM84WMSN7U?=
 =?us-ascii?Q?AIDpWnVTDooFiOWiZzkFhVHtvfm2AwMUkcMh318x+UY/13McgK8ALiKTuikV?=
 =?us-ascii?Q?AL4/P04Khum180+PlQAxdhLZRXLWHFUzvlQmlClFyjM+ZBppLUK9WVLIlk+i?=
 =?us-ascii?Q?Pl1ddlN53cVXG8he/7XMCdswkCG+MSmc0MC405BclJagYevfSAqlHGBhcoUM?=
 =?us-ascii?Q?vyGClyi2Xom63fkGOvx8005YquLwcG5s5r2YOwJI7mwP7H98rOrdFXAhoj7o?=
 =?us-ascii?Q?NfUaMpcNCcJDtec98qZL3d1yUUgALrpWBQfOPm77I5r8UZc3zEieYAqwj1tS?=
 =?us-ascii?Q?CCx5uXvEEVJt++iC6RfmI5GuHbtb6YRXofFU5RKH8Fxs65I524y7WXmiLyX3?=
 =?us-ascii?Q?IN6ERkcf7XnReaRJSkmsbU00ZS7d6EQ6ftp6DCUeWwiiwz/felbmzYqKuziw?=
 =?us-ascii?Q?QcJNudqKz9LejrI+gk46FPswj+L9XTLpFdTbYhbqajB+J/oDTdooz6tsTOtp?=
 =?us-ascii?Q?izN6hGHdk4StILrHZ6Wv4k4Q8wkSyA+PuoJrtcn9JsQs3tlE37vyM0nD3Z86?=
 =?us-ascii?Q?HXQ0ats97hSo772f+c/JyPWLfXQCQNNQG1HhF7qnmdg=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0eac86ef-a4d0-4965-7f33-08db77dbbcb1
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Jun 2023 13:29:45.1109 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ELjEhlGHJM7u37+eJsi11bhrhTZvS3zh1H2TAdxXYkSPJ63MnngooF90e2/N8ncU2OKb/pEdX5L0ZVI0yIj58A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR10MB6817
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.254,Aquarius:18.0.957,Hydra:6.0.591,FMLib:17.11.176.26
 definitions=2023-06-28_09,2023-06-27_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 malwarescore=0 mlxscore=0
 mlxlogscore=999 bulkscore=0 spamscore=0 phishscore=0 suspectscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2305260000
 definitions=main-2306280120
X-Proofpoint-GUID: fleWncOerF6HFypPro6XCGSg_pMBK2-1
X-Proofpoint-ORIG-GUID: fleWncOerF6HFypPro6XCGSg_pMBK2-1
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
X-List-Received-Date: Wed, 28 Jun 2023 13:29:55 -0000

The LoadImage() provided by the shim does not consult MOK when loading
an image. So, simply signature verification fails when it should not.
This means we cannot use Linux EFI stub to start the kernel when the
shim is loaded. We have to fallback to legacy mode on x86 architectures.
This is not possible on other architectures due to lack of legacy mode.

This is workaround which should disappear when the shim provides
LoadImage() which looks up MOK during signature verification.

On the occasion align constants in include/grub/efi/sb.h.

Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/kern/efi/sb.c      | 10 ++++++++++
 grub-core/loader/efi/linux.c | 13 +++++++++++++
 include/grub/efi/sb.h        |  5 ++++-
 3 files changed, 27 insertions(+), 1 deletion(-)

diff --git a/grub-core/kern/efi/sb.c b/grub-core/kern/efi/sb.c
index 80cfa0888..60550a6da 100644
--- a/grub-core/kern/efi/sb.c
+++ b/grub-core/kern/efi/sb.c
@@ -32,6 +32,8 @@
 
 static grub_guid_t shim_lock_guid = GRUB_EFI_SHIM_LOCK_GUID;
 
+static bool shim_lock_enabled = false;
+
 /*
  * Determine whether we're in secure boot mode.
  *
@@ -215,6 +217,14 @@ grub_shim_lock_verifier_setup (void)
   /* Enforce shim_lock_verifier. */
   grub_verifier_register (&shim_lock_verifier);
 
+  shim_lock_enabled = true;
+
   grub_env_set ("shim_lock", "y");
   grub_env_export ("shim_lock");
 }
+
+bool
+grub_is_shim_lock_enabled (void)
+{
+  return shim_lock_enabled;
+}
diff --git a/grub-core/loader/efi/linux.c b/grub-core/loader/efi/linux.c
index c1eef7c98..5fb2ad01f 100644
--- a/grub-core/loader/efi/linux.c
+++ b/grub-core/loader/efi/linux.c
@@ -29,6 +29,7 @@
 #include <grub/efi/fdtload.h>
 #include <grub/efi/memory.h>
 #include <grub/efi/pe32.h>
+#include <grub/efi/sb.h>
 #include <grub/i18n.h>
 #include <grub/lib/cmdline.h>
 #include <grub/verify.h>
@@ -458,6 +459,18 @@ grub_cmd_linux (grub_command_t cmd __attribute__ ((unused)),
 
   grub_dl_ref (my_mod);
 
+#if defined(__i386__) || defined(__x86_64__)
+  if (grub_is_shim_lock_enabled () == true)
+    {
+      err = grub_cmd_linux_x86_legacy (cmd, argc, argv);
+
+      if (err == GRUB_ERR_NONE)
+	return GRUB_ERR_NONE;
+      else
+	goto fail;
+    }
+#endif
+
   if (argc == 0)
     {
       grub_error (GRUB_ERR_BAD_ARGUMENT, N_("filename expected"));
diff --git a/include/grub/efi/sb.h b/include/grub/efi/sb.h
index 30c4335bb..49a9ad01c 100644
--- a/include/grub/efi/sb.h
+++ b/include/grub/efi/sb.h
@@ -22,7 +22,7 @@
 #include <grub/types.h>
 #include <grub/dl.h>
 
-#define GRUB_EFI_SECUREBOOT_MODE_UNSET	0
+#define GRUB_EFI_SECUREBOOT_MODE_UNSET		0
 #define GRUB_EFI_SECUREBOOT_MODE_UNKNOWN	1
 #define GRUB_EFI_SECUREBOOT_MODE_DISABLED	2
 #define GRUB_EFI_SECUREBOOT_MODE_ENABLED	3
@@ -31,6 +31,9 @@
 extern grub_uint8_t
 EXPORT_FUNC (grub_efi_get_secureboot) (void);
 
+extern bool
+EXPORT_FUNC (grub_is_shim_lock_enabled) (void);
+
 extern void
 grub_shim_lock_verifier_setup (void);
 #else
-- 
2.11.0


