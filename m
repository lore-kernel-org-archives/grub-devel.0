Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mEXHW-0006xh-Iz
	for mharc-grub-devel@gnu.org; Fri, 13 Aug 2021 09:31:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50634)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1mEXHU-0006xH-Rf
 for grub-devel@gnu.org; Fri, 13 Aug 2021 09:31:28 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:42826)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1mEXHR-0007wY-Uh
 for grub-devel@gnu.org; Fri, 13 Aug 2021 09:31:28 -0400
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.0.43/8.16.0.43) with SMTP id
 17DDLk1Q021866; Fri, 13 Aug 2021 13:31:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type :
 content-transfer-encoding : in-reply-to : mime-version; s=corp-2021-07-09;
 bh=UVOFHpnLMIP8CaWVNrWmNXQ3NfVI1SzpUnfJa6IlgzU=;
 b=kcN21aFnV3YG0e392NLQOA6adFHsD/wEyOXieb521dYfwA7RZyIYk6VP/qbpHFj6d9bB
 GQtJnt8CukqwZ8/NM3O09btSlNC+AD9L03PX8pd9wzCYU5FuHgW/OkHifx4iShwpT2QN
 lEZkd5F+j/i3Kwfcq3NjBJXcOhNuIrAmnob5MIvGHnV2xXIYeCUTQI+Qw2WmEH+cuoYj
 GpzEA1PgmNSGtA7NqgB0Cp486kfv2BE2oER/vS92wx3IYZx+LoSHdHrML13ZwDPxI8Lr
 M2007dN4msMzxP2/+DBqgGHRZTPmNPcOSzMMagSYuAlIFhxYY0t7ZKjJTJFEoCehUtFQ vQ== 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type :
 content-transfer-encoding : in-reply-to : mime-version; s=corp-2020-01-29;
 bh=UVOFHpnLMIP8CaWVNrWmNXQ3NfVI1SzpUnfJa6IlgzU=;
 b=h7MD1xqHPUENCnd7mG5sGoNvi0SGOM3oV1NFa7uX6w0yNoS9RTLT7wn5o8yhOGvq7Kt9
 VFGW07/RAoSv23+p9scQogRBgmIEk9acCZ+BcMYrMA+DL11+hIMEshUqjEziEJtmI1yA
 MSRzLDHtVMX4sCSpSr1N/C+n4aJhQHnt8NcAONOSOctsWuZOyPsPQHY3n1EUgfwk5HK5
 zIHOmAIUevTuwReca7fRo6DB1n1xsoxXc7V6/rglfGR1xmwdDfzDWqR9j9EN3rDeZkcx
 NHQI26Fn7POhv8Mk6owiala4byhOZ+WHxz3CbAO2g6T0yQzbMPkam+W4TkmuL8WlJ7qL jA== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
 by mx0b-00069f02.pphosted.com with ESMTP id 3adsja815w-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 13 Aug 2021 13:31:21 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
 by userp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 17DDUL6M122563;
 Fri, 13 Aug 2021 13:31:20 GMT
Received: from nam11-co1-obe.outbound.protection.outlook.com
 (mail-co1nam11lp2169.outbound.protection.outlook.com [104.47.56.169])
 by userp3030.oracle.com with ESMTP id 3abjwamjmw-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 13 Aug 2021 13:31:20 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=h6htZdrQpP44uX0J00WXKtOaXWEVQ/2ziV0otTiTwtExJwK60xTiMod7HmA1pgaI0SB4DlVDj4NKYKDXGCfooat+v9NSIlAzY/ipkiM43Blphe3Df+nP4sHQGFUH516iJ59SDlBnBqis9aJNnKWdFDcdC5UlhQAWhgGqyYl5cohHS3LftidgvJBdKMtunuM22udvkIFCm3f/wHXT47bMaa7ojJ+zBtINBOvVDw7wN5Vx+Dhsc3CgJ/SIecsMKLMqbuwJd7m2CLfXHPM5T64OiEhPRKg4IsY5MCKMUD17bUYcARez6oVl445Hb8pQxcB14JJaWiPw01vnhdowqv/LdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UVOFHpnLMIP8CaWVNrWmNXQ3NfVI1SzpUnfJa6IlgzU=;
 b=Ar+CxHOp5CYZkW+fCRWTIzhyHDgK8eOHQ/+y96J9jA0pcPxLZlLMGAyJeQzl9jMCMuHr+bX1Jn2IXoRa/mFS84pui4ePkLDPGVlc0dWVCwgUeFnJPCKIRlsfcSj2eLVbwOJqbLsiMZvsTM2TJWsFyi2nepxoh2fBGJkjs5qp4Bi+WsgUDJnxhmS/0ft9X9GjmhyyafHmKfMhoLjTaPRRqq1UPNFZKberOH1yCSJS49Eb3kViDcZiddNwrQn8nJNKEFv27B1ar3x3fkmd2rX7D2DpRXmLt0K2QLdLR/Nq9vBVeh2vyRvScCHhdVMDxoS0jjvfIU58S0avjJV/G0tCYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UVOFHpnLMIP8CaWVNrWmNXQ3NfVI1SzpUnfJa6IlgzU=;
 b=wG0CB95QfvTpLpC/wa1Egk8SACF5yBTwOaooGEVUzZ5L3I2JfSeDe3lQBJTN8Ih1blKbHrdrdX6s2JhHaagB1LV0U3BoOzoA7JrGoLRFk4uZ8xw3I1DfEmML1c2/ni8lXnsdsxu+nx5lwkRjDBL2ZzQz0b4NllwBm9xZY8qMz84=
Authentication-Results: canonical.com; dkim=none (message not signed)
 header.d=none;canonical.com; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN8PR10MB3732.namprd10.prod.outlook.com
 (2603:10b6:408:be::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4415.16; Fri, 13 Aug
 2021 13:31:18 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::50f1:baca:b51e:a240]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::50f1:baca:b51e:a240%7]) with mapi id 15.20.4373.026; Fri, 13 Aug 2021
 13:31:18 +0000
Date: Fri, 13 Aug 2021 15:31:11 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Cc: grub-devel <grub-devel@gnu.org>, Heinrich Schuchardt <xypron.glpk@gmx.de>
Subject: Re: [PATCH 1/1] libgcrypt: avoid -Wempty-body in rijndael do_setkey
Message-ID: <20210813133111.ztcujfl62gchbbeo@tomti.i.net-space.pl>
References: <20210813124910.267163-1-heinrich.schuchardt@canonical.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20210813124910.267163-1-heinrich.schuchardt@canonical.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-ClientProxiedBy: AM6P192CA0002.EURP192.PROD.OUTLOOK.COM
 (2603:10a6:209:83::15) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM6P192CA0002.EURP192.PROD.OUTLOOK.COM (2603:10a6:209:83::15) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4415.14 via Frontend Transport; Fri, 13 Aug 2021 13:31:17 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 9b7a9167-5d4a-44e7-2c6c-08d95e5ea19c
X-MS-TrafficTypeDiagnostic: BN8PR10MB3732:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN8PR10MB3732CC9770DF7B2F3EE44107E3FA9@BN8PR10MB3732.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:6108;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: Q7g1+ChLmqJ7Cenk7GE4rI/esrn73sU/ecF1XFDjf1fDyq5AdI1zM7t17RHAMNOxDpqdJ/eRnCPkbQNcDuwjoDhRu1G/baMVVOe+7z580ERkKG7cqPKDW0RVILU0GTm1TlA/vXEEfMJkXdvBMsvAtIiz2qSKpsSXiZt7Icn5WFG7lhveGILRlbO4OsUND3Nfsr29fruKhvP9PdM3GJCwZHYkgGj5VUBZnpLy+6Ic+/N1vj9B38d8d7RHFS+7jUwsISVE/K5VYXHVBJH/PCyfG2iv0om4YTXhj5f7Ry01vAGM9KRNwsWhHjuEtA7jNmZJa22oIvHzX75ag7rDasNFOt7VEoudcWrXPtMI/aRsyeZRzmgFMRFdZAQdbDB9SD9iGQsrT3V94PZaw27KunypASoeShItN4dRW5cztBuh63jG/D7NXWT4blMbzTGoKmytZl0+xwCYeg+svZCKG/ESVbRMVq7IONSuV+xSS8qCPt0qxVYvtMg9qUho/E+GzgjaZuNg/161b5+PScZS/6Htz27vKER2kZPH1Vha40Zm/LWc6mlsID/GRNtK3W/2j/grCGEnE/bjF6InBB93+uAB7g8hejBuB97nSi3egbBR5ITWaDwVed1fHjOeZvdT3/K77nbMEQH4Khwjf69+FSSp97LT9asEb7mhTahwpB128NzgfrJKfF2+zemMBYeNxDGzv/YrgAMAkdd4d8X2F2nAwA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(5660300002)(54906003)(186003)(6506007)(26005)(508600001)(38100700002)(44832011)(55016002)(1076003)(86362001)(956004)(4744005)(38350700002)(316002)(2906002)(8676002)(6666004)(4326008)(9686003)(8936002)(66946007)(52116002)(7696005)(6916009)(66556008)(83380400001)(66476007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VkZ3L0hkald3RlRQQXo4WncxelRoZEpVUXJuV212NVBFSEIySXlXeHBBazZM?=
 =?utf-8?B?ckpYaXlyM3pUcWtBQVo1bEVkVlFmSUN6L1dxYXR1c3pPU1luUHJETXJpeHUy?=
 =?utf-8?B?Zk1rRWxZdXNoSlErUzFXcVZQaUhEd3paUGRuMFhCVFdDWmY4YXczNzRtZVdV?=
 =?utf-8?B?eERaVEk3bDBvR3hRdVhaT2tEVEtlWUFIeVdsc2o4VDQvLzFrS3dydDl1aFhy?=
 =?utf-8?B?MWlxZmw3ZG5tL0x3ZjNmQ2lQckJzQXlDSDFOUk5BZmR0N084am1iWC9VYXhW?=
 =?utf-8?B?NWdRSllnbG5vOStLeGsrZHRZdEM4SEFnSDZHSmRFenRaQVdKNXJLS0RYaXhF?=
 =?utf-8?B?Qlp5K3o3Z2RUYkRqK0l6bFh5MXRpaFRNdmdOcGZ5K2I3YzRMOFlHS2xQd2Ri?=
 =?utf-8?B?NEZ0WDhudXdtV0pxdlJ6Q2FQMWRHYndqUnV6TThpSFFuYUpYM1JwSXpsSHhK?=
 =?utf-8?B?RFpEK1dsY1ZuTUxNRVM4Q1A1VWxONnphRmlGaEdRb3hOWVYwQTRxNERqS3Fv?=
 =?utf-8?B?K1h1N3RwNS9icS9YaWsra0pBM2pkZGEvdm05V2dnN1h5enVaSlRRMDNZRTlq?=
 =?utf-8?B?SjNyd2ZjMW5NWFBUekRIY0g0WWk3ZEdBWERvNWY2d3hrekt5WWJGaERNdG56?=
 =?utf-8?B?dUdVcjJaVnNyNkk4dEx1MmlYSEVUZlQ0b0xqanAzWjYxSlFLYWVob28xcFF6?=
 =?utf-8?B?NmVadGsrclJUWCtOU1JVWEZ3MmNYaFpneDhXbEFZMDZDSGpoZThSbVBHbzgx?=
 =?utf-8?B?Q09DS3cxSm9neTZncE0vYlJpZis3QlBmYm5vSnkxQi9SSjNnRTg0ajI2M0dJ?=
 =?utf-8?B?WXVxSzFWYjRCYmJXWWhEYWZPRGpUQU53Sm5SK1doSGxRU3BkOFRNKy9GeEll?=
 =?utf-8?B?VEZ2QkhMd0p4Q29qbFBWaEhvQnE2Z1pPZldpekVRMlYyNWh5SE45T1lFUW5n?=
 =?utf-8?B?ZzZZS2hxYWNScGhxNVViUFFQT0ZSeXdPQTlqVkJWQUZCK1NBZUo1aDVORkVx?=
 =?utf-8?B?aTB2ZWR1cTU3VGRMSEZRWStwbzVTR3B4L05lWFlUOEYwWmNUTEVjY3VNQWtF?=
 =?utf-8?B?QStDUFdPaTlKZCs5a1ZpbWNXeUNIUnVtcVJzdkl5Y2wwdUR5V0hHeVhXd1NR?=
 =?utf-8?B?RVQzVEdJR0lmY21oY1hwYkpDN0RLZGd2cVBLaGp3WEhvZ0NXaGg3SlhqZldY?=
 =?utf-8?B?Q21jV3dPOTlQRktYeHdCU3JaNnJuSmN0YWhFZUw5VUI4aE41TTNwNlQ1Y1Zl?=
 =?utf-8?B?TzJ0SExUTWhqdzVXS2taNmdlbFduWHRPcm16YlZwS3o2T05zVXltam84bmNM?=
 =?utf-8?B?dTVsdEE0WnJQL1ZsM2d1ZzdTRUNsMnBxeVZsamZOSGJrNUw5VVo2bTVhNGRl?=
 =?utf-8?B?dkN6WEY3a3FZU3hWZzhoT1l6cDRXcTloMUxUdkhPb0xNZUJ3NFhnREgvdTZt?=
 =?utf-8?B?SzAyVmErdEFxWGdzUDBJRzFPbHVERUxwcndsUHhUUk9TQnVnREFqZm05M2M0?=
 =?utf-8?B?eXhjS3czeTBMeDVQQXl3ZzN6eUtRdEs1bDlBMXkyWGd6RUpSTzQ1cUNqL0pu?=
 =?utf-8?B?TDJjNXVzVHBJY3VQMWdEeTdPejZ5TDFvNkhGTUR4YXR1SGk0ZEFvSmkweEN6?=
 =?utf-8?B?TmREamFKQWYzUUJwQkk3cTUwNDhnQkZyNVVFTVBoR2p0d1RMYndJMWpzNDU2?=
 =?utf-8?B?QWFCYXh0MEo2elhCSS9KVVE0ai9BdTk1akVaYmtyOWVPZVcrVklrWHlSNlhj?=
 =?utf-8?Q?t6k4/4HlFQse03+2xSnquIS37lxOYUriU+lKcIL?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9b7a9167-5d4a-44e7-2c6c-08d95e5ea19c
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Aug 2021 13:31:18.2138 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4nxiXGI5yRWjdqWBQEdcJCgPY/eTxDKSBwNTAPdsB40XyqgMDnCU3EjKFvnj4GG0404ShFIt3nWnInkrWK3b2A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN8PR10MB3732
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=10074
 signatures=668682
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 mlxlogscore=882
 malwarescore=0 phishscore=0 bulkscore=0 suspectscore=0 mlxscore=0
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2107140000 definitions=main-2108130082
X-Proofpoint-GUID: C7uNJlcid67Pb9QCe9ktWvd1FLu1bxVQ
X-Proofpoint-ORIG-GUID: C7uNJlcid67Pb9QCe9ktWvd1FLu1bxVQ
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
X-List-Received-Date: Fri, 13 Aug 2021 13:31:29 -0000

On Fri, Aug 13, 2021 at 02:49:10PM +0200, Heinrich Schuchardt wrote:
> Avoid a warning
>
> lib/libgcrypt-grub/cipher/rijndael.c:229:9:
> warning: suggest braces around empty body in an ‘if’ statement [-Wempty-body]
>   229 |         ;
>       |         ^
>
> Signed-off-by: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Thank you for the fixes.

Daniel

