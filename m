Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pIhA7-0005xM-GK
	for mharc-grub-devel@gnu.org; Thu, 19 Jan 2023 21:29:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1pIhA4-0005x8-Bo
 for grub-devel@gnu.org; Thu, 19 Jan 2023 21:29:48 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1pIhA1-0000kL-5E
 for grub-devel@gnu.org; Thu, 19 Jan 2023 21:29:47 -0500
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 30JNEFED018129; Fri, 20 Jan 2023 02:29:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : references : in-reply-to : content-type :
 mime-version; s=corp-2022-7-12;
 bh=fQx7+xNvckVtvvVm7bKbMNBebpNkxdGacYZ8O03SJ6c=;
 b=DGyVyUGkcM0y6A2Gdqn+0o8mD36sQTYB9F7x56LW+7ZL1s0HxFCebQ9xmuaAb70L/dl1
 payQRfx5bzzty+hHlM60vz4ZZB7KDdoiAIHOXkY7O4RbZE2g89BXkKtW4GDUhnNW6HD/
 u/tJAR8lvLu08M7/dnzKWsMqfsbVAudiZqK047tBvecYaqSv26RiE9kL8AGr8khzOIBE
 B0XEmo94f7zwJJm/KbCMSnQsTRUDoQgyddA1gAuNuCYPuNiBzLELPMb+grYtzxLau/dL
 lXh2WyQ5fPigH/lrcsBExzbVbNjkwgwoarrD55pOoVRi+bWxCkVIJ4JXUDTNR53x1abE gA== 
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3n3k013qjm-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 20 Jan 2023 02:29:36 +0000
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 30K00JXd000822; Fri, 20 Jan 2023 02:29:35 GMT
Received: from nam12-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam12lp2045.outbound.protection.outlook.com [104.47.66.45])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3n74d20gyr-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 20 Jan 2023 02:29:35 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Bdv705CQ7LIWyx1Na9ISqtju7tsziPCK8/HRAKseQvrqOCbJDEHc8+v+0ACfaFAc9YBy4nWmoRCiNpWihXsb31ZXU2yhmATU6z8WDl20wPc7USccpQjN8QUlNNqMW55ejITJb0nPH/dwwE9paLAKT0vldkDFWIudWp08bO/SLg+optAZcMjytY8UbWMQWQ4BuJn2K1QiFMxBFvfGkhhbCBQVJsRLWnHe/r1x7HknuN2TESfWqcKH7qKtqh2GTkjZTFi9PzVOcxcbaoWek/fCARmXVxF4vyh81YtV9Irhwg/PHiYUZE3a5JaFUjtSKV1rM18k+nB9tIV160oufdyLcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fQx7+xNvckVtvvVm7bKbMNBebpNkxdGacYZ8O03SJ6c=;
 b=GpeyHxTkRhvVOlZrfPDLT9B0qATfORDjqVRiSmOKyKw2cnxTDNxn92B8SbMfrBe5I9fX2AHGkPKxatTsqm6pui2Q7f30IAdWFLs9X2JLoWJB1fzK97yncSjZRHSoKJviZvpJaADLpLxbzNFPKQZEe3WoQBF9sZqHayviheRaiH7csJ1oBi9ro4FuLDqRo3xtk4PW1HtdcHYjMmh8269s0fPFOAE1GnoSfn0I+nCHUqNdF4q63iEm/P3qcAaLs/5sxna8u02Xg2NJqDHjSxuoK51nq/EGErCR/vEAd8XuOgSCXD6S1/6Z/1UsxrcwTbnQc0CYqzbfO/ekw7UCXX+myQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fQx7+xNvckVtvvVm7bKbMNBebpNkxdGacYZ8O03SJ6c=;
 b=xbnBMWzSezXaHNUxhLVoCXC+A848iUaYbFK3WNJ4oIIEo+q8CSJL9v14e7vuV0SCdkKi6uWkAOe8o76APFfudKhm6ScCDmvISvSXITObwgA+4c5CGgBu2HrRFWVQCafl89BVG8zWhPN98N87dM5e02bEjOw8trPJTLNm42kxwJc=
Received: from DM6PR10MB2860.namprd10.prod.outlook.com (2603:10b6:5:66::32) by
 CO1PR10MB4658.namprd10.prod.outlook.com (2603:10b6:303:91::13) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.6043.6; Fri, 20 Jan 2023 02:29:32 +0000
Received: from DM6PR10MB2860.namprd10.prod.outlook.com
 ([fe80::fc98:2034:a009:4372]) by DM6PR10MB2860.namprd10.prod.outlook.com
 ([fe80::fc98:2034:a009:4372%5]) with mapi id 15.20.6043.005; Fri, 20 Jan 2023
 02:29:32 +0000
From: Lidong Chen <lidong.chen@oracle.com>
To: Thomas Schmitt <scdbackup@gmx.net>
CC: "grub-devel@gnu.org" <grub-devel@gnu.org>, "fengtao40@huawei.com"
 <fengtao40@huawei.com>, "yanan@huawei.com" <yanan@huawei.com>, Daniel Kiper
 <daniel.kiper@oracle.com>,
 "lichenca2005@gmail.com" <lichenca2005@gmail.com>
Subject: Re: [PATCH v2 0/5] fs/iso9660: Fix out-of-bounds read
Thread-Topic: [PATCH v2 0/5] fs/iso9660: Fix out-of-bounds read
Thread-Index: AQHZK1sllAJPvSkx3kiECWuEVBv+fK6k8iUAgACx1gCAAPNbAA==
Date: Fri, 20 Jan 2023 02:29:32 +0000
Message-ID: <EF18BFAA-2C70-47D4-9FBB-B8E093E0AA21@ORACLE.COM>
References: <5E5AF397-9011-4B59-BE15-20D8521B40CE@ORACLE.COM>
 <22670392960858409154@scdbackup.webframe.org>
In-Reply-To: <22670392960858409154@scdbackup.webframe.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-mailer: Apple Mail (2.3696.120.41.1.1)
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM6PR10MB2860:EE_|CO1PR10MB4658:EE_
x-ms-office365-filtering-correlation-id: dbc0c33f-8721-4ff9-adaf-08dafa8e29fe
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: WyLa0itBO5+xj0zUGtMm2Rn7eT2pnCGWhGSucXnddw2Bix46BklAPfAh5VwFM3xcC7PlgRaPSVU8uTz+cQUUmG/m/vsvyisNYjjcWZjFDzYBGW7eh+Mxa2+EbWlsJGng65CgvtUaEDFfAmM21OYHHkZUt6qEXVaub7Qvm0Ps59O/eSwDbfDnLRg76/MyDyzhTtT7L6k3VfbhmMszs0WOirRnuRQaVuc2sM7QkxgaPARXaeAZJhzA0vyVJl+brEFKwS0d1/eVzXryQWqPMz5Cj5raTfoeJynO8PM3L+qcktLI8w3tElhZJo6Y29kyuk1I8KdT0Tj8gg3vcixF/1HL6rUc7m51jZDwKYleqaEEUUYr+PwtBsVdDWzFqGCMo2DdMTJyjCh5W77YBFaX6oHsBMfz6io+XOS7Exb3FSKqtyqc0zQI4ddfF65Q6IuikbDS052rIzzi3Rn1olmA3RsFzHbobTq8F1QFTv3zzZO7yq1sZpwMav9C2CEP7AoRscieKr0epw6c9WGftBjaqLLmBDEAREEcNI+ZSrYZY7Lyq08ygZ+caXABcMMUZnY0l/RSc6PTZgJnqtpvx1AGczJtvyVVIHSe5LTzY7CH0ibaFH/c+WvmGfmOYp4cNlKXIFL5b2UhM+JPgIhfYQe2FSm5U92os3bHn4HTWs84E0IODQwYIspEBsy547y6+f9/U5Lw8GAhTEGDoTtBSNqNnwWVIQMHhWRynS/6atg1ZeogcqYjBKUxJSiFGQSjBm8mqEvuKXQlFoHHtX6GAHxJez/xSQ==
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB2860.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230022)(39860400002)(136003)(346002)(396003)(376002)(366004)(451199015)(2906002)(6512007)(186003)(54906003)(6506007)(53546011)(316002)(2616005)(966005)(6486002)(478600001)(36756003)(71200400001)(122000001)(38100700002)(86362001)(166002)(38070700005)(33656002)(83380400001)(41300700001)(4326008)(5660300002)(44832011)(8936002)(91956017)(76116006)(66946007)(66556008)(66476007)(64756008)(66446008)(6916009)(8676002)(45980500001);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?hEjcjmSy9Ps1Cu8f1vG5XtUP2/UOVoINgbK3GdEzKBYxB48RokgkWr2NmCVS?=
 =?us-ascii?Q?o7NQn706819x2+niusdRkZTP/87XsCbkWQMTp9P5eaHSZJfROSghx1fkRz9Q?=
 =?us-ascii?Q?GPYH1pO8WB/VQyydy3EgoJ7CM50RbC7nBmk0ajhyRdu3W0leG9v+Jd8IdULC?=
 =?us-ascii?Q?jrassX/3L1f37W7oHzVkJoVQpHDbSU2Nad5MCLpRro/YxJ1ShgpRENqGh1vl?=
 =?us-ascii?Q?6FKXHAJq8aqdPG8rs2i0B8onNfKzMNWNkRGWR8Zl4Lc6vlvZRS3GvVSEBho1?=
 =?us-ascii?Q?4vLiI7SEp+T/bQuo8yChmolBnrfXn19+6qJc82W1m3zJgX2/e1L+DU1a5N03?=
 =?us-ascii?Q?d9kQygayPsPhacCd4GlUU3NpuOZZEo01m/bjodlwuAfNeCyw5rFoTZdXpPXj?=
 =?us-ascii?Q?lxxzrVgHWE1s21M0DmiFxW8ltj3HsbRhSK+lxaoaXBECxPFFJbcBk8hZnXI8?=
 =?us-ascii?Q?IYimsRtvijpi59cqkgiOXCfiiNVRJOb8og1Q37sNZ8iXUKTnLkZMViRu/WY6?=
 =?us-ascii?Q?Qfdj8h8cYKJ9ZHfxxOqX+GkyRkqtemIWdRjrLIHYCuaPg9BkQDu5ofICkvO6?=
 =?us-ascii?Q?NhLbLc6rsMboz+MqnZSUt3SFp8qrqsuhaYCbLNFFId1cdbu+J8s6/AA2oTcB?=
 =?us-ascii?Q?k+GEH7OxFPHKb5CN17RcGoUZJfOx+qReVd2j8jyU/iYGtdK5GnfLHfCGrCxR?=
 =?us-ascii?Q?f/g5Ph7sCmm5ETVscXp8iNCQj+qHBMoDiqgLqxck9mO/5BZjobSaQceOgEW+?=
 =?us-ascii?Q?/Qp6fmKpwBlF1fLxF0Jpp4uT3EDDypOCZ8+sKdvezhe5RhIDRGOJ9liJbaY8?=
 =?us-ascii?Q?KvMilnru5f9jdlsNudbu71zpi0t5H8Pc0V27y1YOUILhgJa8XPaSk64OjKMk?=
 =?us-ascii?Q?olQLDYUza00jNLgqBvoDC1oH/aDWYPE1ebsAwHz3ZRZvzeU1OQocN6l+NTLn?=
 =?us-ascii?Q?VdTnwCgWz92Bawe8yhTwvbhLvGONfoBm5saoiMkE3kxkKZlIGWBNwTOCRsi8?=
 =?us-ascii?Q?BwpV90eFqdTSTXG0j1gz+qcUZ/DJP2KylO2cUA50Ktk0c40hRWULYuqC+Thj?=
 =?us-ascii?Q?dIVOgF5g2CiTd7RIWe66PP+WvZYbTjUMQ+ZtNGIWXOHM33FSnA/mYYWxqtPI?=
 =?us-ascii?Q?E+3GjFXYFZZDQr335CynyPi60wM2mwyVfaHO4FfrX+S7X7p7zXSP0WuIeafg?=
 =?us-ascii?Q?d+oZ3M/4F/TMe3wniGBMEPVOoH5a+2+CRwYwuTaB8jsaGNNXcGH0yJSVWJEj?=
 =?us-ascii?Q?twxh+iLpsY5OPVQQyt6Do3I95MXsNYPkpTrI9Wzx/YSt1p18m3ju7icaJq+W?=
 =?us-ascii?Q?ijztPN2uRmqCfTBds7CGwS8PNrJH5rACvZGLIiwezH4mtYkdxii1eSYSPhhV?=
 =?us-ascii?Q?rnfOfHSlrSKzUw8OaPxLJ8DwOBZqs+AOSpjEzCVH/Cu8yR1kz8Gx22s8+zMb?=
 =?us-ascii?Q?6USBoWisqqPnoIwMFwOeyTYEV6G1Pr4kWYwaOqt1mxaqB2nVH8/w1lryJadw?=
 =?us-ascii?Q?/XNH3sdgV4EBFBujdnmNCYCmmmvjqC+dLs3HjUM8Gg3xT3bJZghHXUDHmoS0?=
 =?us-ascii?Q?K8ZZznMOwMARK4pQ9YW9E/9NZVBuUDeBZW3O/5C/gmnzohtE23Gi0R8Lvfjj?=
 =?us-ascii?Q?7byigwFq65rEklBrOiBBec9FIOaSsZu2gZ+wcfCx0b+mgTHLFuYX7BYiN/3X?=
 =?us-ascii?Q?k+itFg=3D=3D?=
Content-Type: multipart/alternative;
 boundary="_000_EF18BFAA2C7047D49FBBB8E093E0AA21ORACLECOM_"
MIME-Version: 1.0
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: lBmwhhMrbIZkWyUQ6o48A3maJc5EKLck7gf7qfzk2ewuluWRqWmciu0yzlrGdYy3/5/noosaHB49oXWXg0t/1/YarEtiUHoRREjDesRuV/M+GVrRV2pEHGqvdcQNszE8/24k/nIqF830lTJaJBjH/UGleIWGn+D9Xf7+B3G6PK4bvnP3LYA7I1q0Xv9sGoRbyH2eXmNQWF1CVQQapVGWMcNc+XLsYVOlITcZ7rkZ/GMC4GYcngmKAgKmqTxLUsHqoJ9Fg2gf8eBrSzTy7IC7hNmpT1k7L/daXLSxhyS9vdPABv0p1aFT4NMj+kQ7X8n9Xmt1dsms6VGMvWdDTnsAWQhxDIFJJnS32lQoavAp4tpqHfnDMFEtjNgtxp/xeiNYHr3DCqehoidNGI7tCtKq+l5ptJzecZ67mLQ3QXUXq1QkBUVcEBqH8l3zRxTsM7wKwTlAsX7+Uu668g3Abcdi1usByCDg6vnReEk/HFmGe9K+GcctdQnLMCZLRIId+rH/EovVbLSePlgydTqP1EXO5uuLsN1ieXTDFGYcM0Fh38oNfOZs2mx/Kzqu95mhXhuqUkpw4/BSp/QU9xK6aIgpxBg6POS8WMNgDcmqQgNbdcgkchGgUd+uPId8BQMszC08MaDN9sACjC0e5+9AYQ4FVklZg8z1fEehSib5/iksLQh01TV3+7vI/otbEfGlf5qu5b6QJ1YwI2mFC7RQ8TzQ+cf32RV3mgQeOwLzDEWlWh1eaMEwXR1wOuCKy68DOY2dKPf4OI0hTC7DNg7+5nbcsKiELCpgmEjrYOzzJh5tKfWo5bVoHIS4OeU5qtAXFRTT
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB2860.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dbc0c33f-8721-4ff9-adaf-08dafa8e29fe
X-MS-Exchange-CrossTenant-originalarrivaltime: 20 Jan 2023 02:29:32.2578 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 9j/9qd2d4D3st4imOfACatsyKkDO6wAiwj5PGvM5dWWZ2jOoTh+nLYEKGtG6FZPrSUbOK+/PsaZ17fiCkj9o2A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR10MB4658
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.219,Aquarius:18.0.930,Hydra:6.0.562,FMLib:17.11.122.1
 definitions=2023-01-19_16,2023-01-19_01,2022-06-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 phishscore=0 spamscore=0
 mlxlogscore=999 bulkscore=0 malwarescore=0 adultscore=0 suspectscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2212070000
 definitions=main-2301200019
X-Proofpoint-GUID: Q0OgVpumGlb-J7gXUsDzI-6oy4Ed9Czw
X-Proofpoint-ORIG-GUID: Q0OgVpumGlb-J7gXUsDzI-6oy4Ed9Czw
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=lidong.chen@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 20 Jan 2023 02:29:49 -0000

--_000_EF18BFAA2C7047D49FBBB8E093E0AA21ORACLECOM_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable



On Jan 19, 2023, at 3:58 AM, Thomas Schmitt <scdbackup@gmx.net<mailto:scdba=
ckup@gmx.net>> wrote:

Hi,

i wrote:
libisofs and xorriso are in the process of getting an adjustable curb to
prevent the production of ISO filesystems with files which would not show
up in Linux. I decided for 100,000 hops as hard limit but set the default
to 31.

Lidong Chen wrote:
I am not sure I understand the hard limit vs the default in terms of
checking the number of hops.

xorriso produces and reads ISO 9660 filesystems.

At production time, the limit will be adjustable. The default will be 31
to prevent files which don't show up when the filesystem is mounted by
Linux. The maximum adjustable limit at production time will be 100,000.

At read time, e.g. for extracting files or for adding another session to
the ISO, the limit will be 100,000.


Since the limit of CE hops has been decided,

I meanwhile deem the proposed 1 million allowed hops quite high.
An opinion by experienced GRUB developers would be helpful.


if the previous proposed fix still stands, I can create a patch for it.

The fix by hop counting is the right thing to do.


The tough part for me is the testing.

You can use for testing
 https://urldefense.com/v3/__http://scdbackup.webframe.org/ce_loop.iso.gz__=
;!!ACWV5N9M2RV99hQ!OXku0fFl7fyFeTon9H7cdACNDHk8OrsvozKrR5iTCzbjwS90Ys6gZI8k=
pfDlpAgRKh2q3YKxK7ROWT5K7cg$
 SHA256: d86b73b0cc260968f50c30a5207b798f5fc2396233aee5eb3cedf9cef069f3c2
and
 https://urldefense.com/v3/__http://scdbackup.webframe.org/ce_loop2.iso.gz_=
_;!!ACWV5N9M2RV99hQ!OXku0fFl7fyFeTon9H7cdACNDHk8OrsvozKrR5iTCzbjwS90Ys6gZI8=
kpfDlpAgRKh2q3YKxK7RO7e3E4Lw$
 SHA256: a6bde0c1562de8959d783bca0a79ad750da2bc129bdea2362b4a7c3e83426b2c

ce_loop.iso currently causes no endless loop in grub-fstest, because
the CE entry at the start of the (bad) continuation area is ignored,
against the prescriptions of SUSP.
It will cause an endless loop after patch 5/5 is applied and the
self-pointing CE entry is not ignored any more by mistake.
 ./grub-fstest ce_loop.iso ls /

ce_loop2.iso already now causes an endless loop with
 ./grub-fstest ce_loop2.iso ls /

Both endless loops should be detected and cause a GRUB error when the
CE hop counter and loop breaker is in effect.


I ran grub-fastest with both ce_loop ISO files. The endless loops were dete=
cted
and Grub exited accordingly. I didn't know where the grub error message
were stored in case of grub-fastest. But, I traced with gdb, and saw the
code reported the error. If the diff looks good, I will send the v3 patches=
 set.

+#define GRUB_ISO9660_MAX_CE_HOPS       100000



   struct grub_iso9660_susp_entry *entry;
   grub_err_t err;
+  int ce_counter =3D 0;



          struct grub_iso9660_susp_ce *ce;
          grub_disk_addr_t ce_block;



+         if (++ce_counter > GRUB_ISO9660_MAX_CE_HOPS)
+           {
+             grub_free (sua);
+             return grub_error (GRUB_ERR_BAD_FS,
+                                "suspecting endless CE loop");
+           }
+
          ce =3D (struct grub_iso9660_susp_ce *) entry;

          entry =3D (struct grub_iso9660_susp_entry *) sua;
+         /*
+          * The hook function will not process CE or ST.
+          * Advancing to the next entry would skip them.
+          */
+         if (grub_strncmp ((char *) entry->sig, "CE", 2) =3D=3D 0
+             || grub_strncmp ((char *) entry->sig, "ST", 2) =3D=3D 0)
+           continue;
        }



       if (hook (entry, hook_arg))

Thanks,
Lidong



(I can meanwhile provide ISOs which have 32+ CE hops without loop, i.e.
righteously storing 64+ KiB of data in the chain of SUSP entries of a
file. But that's mainly interesting for testing Linux, not for GRUB.)


Have a nice day :)

Thomas



--_000_EF18BFAA2C7047D49FBBB8E093E0AA21ORACLECOM_
Content-Type: text/html; charset="us-ascii"
Content-ID: <9B6753D0A7E37D49A0CE2DD117C9E15A@namprd10.prod.outlook.com>
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dus-ascii"=
>
</head>
<body style=3D"word-wrap: break-word; -webkit-nbsp-mode: space; line-break:=
 after-white-space;" class=3D"">
<br class=3D"">
<div><br class=3D"">
<blockquote type=3D"cite" class=3D"">
<div class=3D"">On Jan 19, 2023, at 3:58 AM, Thomas Schmitt &lt;<a href=3D"=
mailto:scdbackup@gmx.net" class=3D"">scdbackup@gmx.net</a>&gt; wrote:</div>
<br class=3D"Apple-interchange-newline">
<div class=3D"">
<div class=3D"">Hi,<br class=3D"">
<br class=3D"">
i wrote:<br class=3D"">
<blockquote type=3D"cite" class=3D"">
<blockquote type=3D"cite" class=3D"">libisofs and xorriso are in the proces=
s of getting an adjustable curb to<br class=3D"">
prevent the production of ISO filesystems with files which would not show<b=
r class=3D"">
up in Linux. I decided for 100,000 hops as hard limit but set the default<b=
r class=3D"">
to 31.<br class=3D"">
</blockquote>
</blockquote>
<br class=3D"">
Lidong Chen wrote:<br class=3D"">
<blockquote type=3D"cite" class=3D"">I am not sure I understand the hard li=
mit vs the default in terms of<br class=3D"">
checking the number of hops.<br class=3D"">
</blockquote>
<br class=3D"">
xorriso produces and reads ISO 9660 filesystems.<br class=3D"">
<br class=3D"">
At production time, the limit will be adjustable. The default will be 31<br=
 class=3D"">
to prevent files which don't show up when the filesystem is mounted by<br c=
lass=3D"">
Linux. The maximum adjustable limit at production time will be 100,000.<br =
class=3D"">
<br class=3D"">
At read time, e.g. for extracting files or for adding another session to<br=
 class=3D"">
the ISO, the limit will be 100,000.<br class=3D"">
<br class=3D"">
<br class=3D"">
<blockquote type=3D"cite" class=3D"">Since the limit of CE hops has been de=
cided,<br class=3D"">
</blockquote>
<br class=3D"">
I meanwhile deem the proposed 1 million allowed hops quite high.<br class=
=3D"">
An opinion by experienced GRUB developers would be helpful.<br class=3D"">
<br class=3D"">
<br class=3D"">
<blockquote type=3D"cite" class=3D"">if the previous proposed fix still sta=
nds, I can create a patch for it.<br class=3D"">
</blockquote>
<br class=3D"">
The fix by hop counting is the right thing to do.<br class=3D"">
<br class=3D"">
<br class=3D"">
<blockquote type=3D"cite" class=3D"">The tough part for me is the testing.<=
br class=3D"">
</blockquote>
<br class=3D"">
You can use for testing<br class=3D"">
&nbsp;<a href=3D"https://urldefense.com/v3/__http://scdbackup.webframe.org/=
ce_loop.iso.gz__;!!ACWV5N9M2RV99hQ!OXku0fFl7fyFeTon9H7cdACNDHk8OrsvozKrR5iT=
CzbjwS90Ys6gZI8kpfDlpAgRKh2q3YKxK7ROWT5K7cg$" class=3D"">https://urldefense=
.com/v3/__http://scdbackup.webframe.org/ce_loop.iso.gz__;!!ACWV5N9M2RV99hQ!=
OXku0fFl7fyFeTon9H7cdACNDHk8OrsvozKrR5iTCzbjwS90Ys6gZI8kpfDlpAgRKh2q3YKxK7R=
OWT5K7cg$</a>
<br class=3D"">
&nbsp;SHA256: d86b73b0cc260968f50c30a5207b798f5fc2396233aee5eb3cedf9cef069f=
3c2<br class=3D"">
and<br class=3D"">
&nbsp;<a href=3D"https://urldefense.com/v3/__http://scdbackup.webframe.org/=
ce_loop2.iso.gz__;!!ACWV5N9M2RV99hQ!OXku0fFl7fyFeTon9H7cdACNDHk8OrsvozKrR5i=
TCzbjwS90Ys6gZI8kpfDlpAgRKh2q3YKxK7RO7e3E4Lw$" class=3D"">https://urldefens=
e.com/v3/__http://scdbackup.webframe.org/ce_loop2.iso.gz__;!!ACWV5N9M2RV99h=
Q!OXku0fFl7fyFeTon9H7cdACNDHk8OrsvozKrR5iTCzbjwS90Ys6gZI8kpfDlpAgRKh2q3YKxK=
7RO7e3E4Lw$</a>
<br class=3D"">
&nbsp;SHA256: a6bde0c1562de8959d783bca0a79ad750da2bc129bdea2362b4a7c3e83426=
b2c<br class=3D"">
<br class=3D"">
ce_loop.iso currently causes no endless loop in grub-fstest, because<br cla=
ss=3D"">
the CE entry at the start of the (bad) continuation area is ignored,<br cla=
ss=3D"">
against the prescriptions of SUSP.<br class=3D"">
It will cause an endless loop after patch 5/5 is applied and the<br class=
=3D"">
self-pointing CE entry is not ignored any more by mistake.<br class=3D"">
&nbsp;./grub-fstest ce_loop.iso ls /<br class=3D"">
<br class=3D"">
ce_loop2.iso already now causes an endless loop with<br class=3D"">
&nbsp;./grub-fstest ce_loop2.iso ls /<br class=3D"">
<br class=3D"">
Both endless loops should be detected and cause a GRUB error when the<br cl=
ass=3D"">
CE hop counter and loop breaker is in effect.<br class=3D"">
<br class=3D"">
</div>
</div>
</blockquote>
<div><br class=3D"">
</div>
<div style=3D"margin: 0px; font-stretch: normal; line-height: normal;" clas=
s=3D"">I ran grub-fastest with both ce_loop ISO files. The endless loops we=
re detected</div>
<div style=3D"margin: 0px; font-stretch: normal; line-height: normal;" clas=
s=3D"">and Grub exited accordingly. I didn't know where the grub error mess=
age</div>
<div style=3D"margin: 0px; font-stretch: normal; line-height: normal;" clas=
s=3D"">were stored in case of grub-fastest. But, I traced with gdb, and saw=
 the&nbsp;</div>
<div style=3D"margin: 0px; font-stretch: normal; line-height: normal;" clas=
s=3D"">code reported the error. If the diff looks good, I will send the v3 =
patches set.</div>
<div style=3D"margin: 0px; font-stretch: normal; line-height: normal;" clas=
s=3D""><br class=3D"">
</div>
<div style=3D"margin: 0px; font-stretch: normal; line-height: normal; color=
: rgb(47, 180, 29);" class=3D"">
<span style=3D"font-variant-ligatures: no-common-ligatures" class=3D"">+#de=
fine GRUB_ISO9660_MAX_CE_HOPS &nbsp; &nbsp; &nbsp; 100000</span></div>
<p style=3D"margin: 0px; font-stretch: normal; line-height: normal; min-hei=
ght: 18px;" class=3D"">
<span style=3D"font-variant-ligatures: no-common-ligatures" class=3D"">&nbs=
p;</span></p>
<div style=3D"margin: 0px; font-stretch: normal; line-height: normal;" clas=
s=3D""><span style=3D"font-variant-ligatures: no-common-ligatures" class=3D=
"">&nbsp;&nbsp; struct grub_iso9660_susp_entry *entry;</span></div>
<div style=3D"margin: 0px; font-stretch: normal; line-height: normal;" clas=
s=3D""><span style=3D"font-variant-ligatures: no-common-ligatures" class=3D=
"">&nbsp;&nbsp; grub_err_t err;</span></div>
<div style=3D"margin: 0px; font-stretch: normal; line-height: normal; color=
: rgb(47, 180, 29);" class=3D"">
<span style=3D"font-variant-ligatures: no-common-ligatures" class=3D"">+&nb=
sp; int ce_counter =3D 0;</span></div>
<p style=3D"margin: 0px; font-stretch: normal; line-height: normal; min-hei=
ght: 18px;" class=3D"">
<span style=3D"font-variant-ligatures: no-common-ligatures" class=3D"">&nbs=
p;</span><br class=3D"webkit-block-placeholder">
</p>
<div style=3D"margin: 0px; font-stretch: normal; line-height: normal;" clas=
s=3D""><br class=3D"">
</div>
<div style=3D"margin: 0px; font-stretch: normal; line-height: normal;" clas=
s=3D""><span style=3D"font-variant-ligatures: no-common-ligatures" class=3D=
"">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; struct grub_iso9660_susp_ce *ce;</spa=
n></div>
<div style=3D"margin: 0px; font-stretch: normal; line-height: normal;" clas=
s=3D""><span style=3D"font-variant-ligatures: no-common-ligatures" class=3D=
"">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; grub_disk_addr_t ce_block;</span></di=
v>
<p style=3D"margin: 0px; font-stretch: normal; line-height: normal; min-hei=
ght: 18px;" class=3D"">
<span style=3D"font-variant-ligatures: no-common-ligatures" class=3D"">&nbs=
p;</span><br class=3D"webkit-block-placeholder">
</p>
<div style=3D"margin: 0px; font-stretch: normal; line-height: normal; color=
: rgb(47, 180, 29);" class=3D"">
<span style=3D"font-variant-ligatures: no-common-ligatures" class=3D"">+</s=
pan><span style=3D"font-variant-ligatures: no-common-ligatures; color: #000=
000" class=3D""> &nbsp; &nbsp; &nbsp;
</span><span style=3D"font-variant-ligatures: no-common-ligatures" class=3D=
"">&nbsp; if (++ce_counter &gt; GRUB_ISO9660_MAX_CE_HOPS)</span></div>
<div style=3D"margin: 0px; font-stretch: normal; line-height: normal;" clas=
s=3D""><span style=3D"font-variant-ligatures: no-common-ligatures; color: #=
2fb41d" class=3D"">+</span><span style=3D"font-variant-ligatures: no-common=
-ligatures" class=3D""> &nbsp; &nbsp; &nbsp;
</span><span style=3D"font-variant-ligatures: no-common-ligatures; color: #=
2fb41d" class=3D"">&nbsp; &nbsp; {</span></div>
<div style=3D"margin: 0px; font-stretch: normal; line-height: normal; color=
: rgb(47, 180, 29);" class=3D"">
<span style=3D"font-variant-ligatures: no-common-ligatures" class=3D"">+</s=
pan><span style=3D"font-variant-ligatures: no-common-ligatures; color: #000=
000" class=3D""> &nbsp; &nbsp; &nbsp;
</span><span style=3D"font-variant-ligatures: no-common-ligatures" class=3D=
"">&nbsp; &nbsp; &nbsp; grub_free (sua);</span></div>
<div style=3D"margin: 0px; font-stretch: normal; line-height: normal; color=
: rgb(47, 180, 29);" class=3D"">
<span style=3D"font-variant-ligatures: no-common-ligatures" class=3D"">+</s=
pan><span style=3D"font-variant-ligatures: no-common-ligatures; color: #000=
000" class=3D""> &nbsp; &nbsp; &nbsp;
</span><span style=3D"font-variant-ligatures: no-common-ligatures" class=3D=
"">&nbsp; &nbsp; &nbsp; return grub_error (GRUB_ERR_BAD_FS,</span></div>
<div style=3D"margin: 0px; font-stretch: normal; line-height: normal; color=
: rgb(47, 180, 29);" class=3D"">
<span style=3D"font-variant-ligatures: no-common-ligatures" class=3D"">+</s=
pan><span style=3D"font-variant-ligatures: no-common-ligatures; color: #000=
000" class=3D"">&nbsp; &nbsp; &nbsp; &nbsp;</span><span style=3D"font-varia=
nt-ligatures: no-common-ligatures" class=3D""> &nbsp; &nbsp; &nbsp; &nbsp; =
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
 &nbsp; &nbsp; &nbsp; &quot;suspecting endless CE loop&quot;);</span></div>
<div style=3D"margin: 0px; font-stretch: normal; line-height: normal;" clas=
s=3D""><span style=3D"font-variant-ligatures: no-common-ligatures; color: #=
2fb41d" class=3D"">+</span><span style=3D"font-variant-ligatures: no-common=
-ligatures" class=3D""> &nbsp; &nbsp; &nbsp;
</span><span style=3D"font-variant-ligatures: no-common-ligatures; color: #=
2fb41d" class=3D"">&nbsp; &nbsp; }</span></div>
<div style=3D"margin: 0px; font-stretch: normal; line-height: normal; color=
: rgb(47, 180, 29);" class=3D"">
<span style=3D"font-variant-ligatures: no-common-ligatures" class=3D"">+</s=
pan></div>
<div style=3D"margin: 0px; font-stretch: normal; line-height: normal;" clas=
s=3D""><span style=3D"font-variant-ligatures: no-common-ligatures" class=3D=
"">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; ce =3D (struct grub_iso9660_susp_ce *=
) entry;</span></div>
<div style=3D"margin: 0px; font-stretch: normal; line-height: normal;" clas=
s=3D""><br class=3D"">
</div>
<div style=3D"margin: 0px; font-stretch: normal; line-height: normal;" clas=
s=3D""><span style=3D"font-variant-ligatures: no-common-ligatures" class=3D=
"">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; entry =3D (struct grub_iso9660_susp_e=
ntry *) sua;</span></div>
<div style=3D"margin: 0px; font-stretch: normal; line-height: normal;" clas=
s=3D""><span style=3D"font-variant-ligatures: no-common-ligatures; color: #=
2fb41d" class=3D"">+</span><span style=3D"font-variant-ligatures: no-common=
-ligatures" class=3D""> &nbsp; &nbsp; &nbsp;
</span><span style=3D"font-variant-ligatures: no-common-ligatures; color: #=
2fb41d" class=3D"">&nbsp; /*</span></div>
<div style=3D"margin: 0px; font-stretch: normal; line-height: normal; color=
: rgb(47, 180, 29);" class=3D"">
<span style=3D"font-variant-ligatures: no-common-ligatures" class=3D"">+</s=
pan><span style=3D"font-variant-ligatures: no-common-ligatures; color: #000=
000" class=3D"">&nbsp; &nbsp; &nbsp; &nbsp;</span><span style=3D"font-varia=
nt-ligatures: no-common-ligatures" class=3D""> &nbsp; * The hook function
 will not process CE or ST.</span></div>
<div style=3D"margin: 0px; font-stretch: normal; line-height: normal; color=
: rgb(47, 180, 29);" class=3D"">
<span style=3D"font-variant-ligatures: no-common-ligatures" class=3D"">+</s=
pan><span style=3D"font-variant-ligatures: no-common-ligatures; color: #000=
000" class=3D"">&nbsp; &nbsp; &nbsp; &nbsp;</span><span style=3D"font-varia=
nt-ligatures: no-common-ligatures" class=3D""> &nbsp; * Advancing to
 the next entry would skip them.</span></div>
<div style=3D"margin: 0px; font-stretch: normal; line-height: normal;" clas=
s=3D""><span style=3D"font-variant-ligatures: no-common-ligatures; color: #=
2fb41d" class=3D"">+</span><span style=3D"font-variant-ligatures: no-common=
-ligatures" class=3D"">&nbsp; &nbsp; &nbsp; &nbsp;</span><span style=3D"fon=
t-variant-ligatures: no-common-ligatures; color: #2fb41d" class=3D"">
 &nbsp; */</span></div>
<div style=3D"margin: 0px; font-stretch: normal; line-height: normal; color=
: rgb(47, 180, 29);" class=3D"">
<span style=3D"font-variant-ligatures: no-common-ligatures" class=3D"">+</s=
pan><span style=3D"font-variant-ligatures: no-common-ligatures; color: #000=
000" class=3D""> &nbsp; &nbsp; &nbsp;
</span><span style=3D"font-variant-ligatures: no-common-ligatures" class=3D=
"">&nbsp; if (grub_strncmp ((char *) entry-&gt;sig, &quot;CE&quot;, 2) =3D=
=3D 0</span></div>
<div style=3D"margin: 0px; font-stretch: normal; line-height: normal; color=
: rgb(47, 180, 29);" class=3D"">
<span style=3D"font-variant-ligatures: no-common-ligatures" class=3D"">+</s=
pan><span style=3D"font-variant-ligatures: no-common-ligatures; color: #000=
000" class=3D""> &nbsp; &nbsp; &nbsp;
</span><span style=3D"font-variant-ligatures: no-common-ligatures" class=3D=
"">&nbsp; &nbsp; &nbsp; || grub_strncmp ((char *) entry-&gt;sig, &quot;ST&q=
uot;, 2) =3D=3D 0)</span></div>
<div style=3D"margin: 0px; font-stretch: normal; line-height: normal; color=
: rgb(47, 180, 29);" class=3D"">
<span style=3D"font-variant-ligatures: no-common-ligatures" class=3D"">+</s=
pan><span style=3D"font-variant-ligatures: no-common-ligatures; color: #000=
000" class=3D""> &nbsp; &nbsp; &nbsp;
</span><span style=3D"font-variant-ligatures: no-common-ligatures" class=3D=
"">&nbsp; &nbsp; continue;</span></div>
<div style=3D"margin: 0px; font-stretch: normal; line-height: normal;" clas=
s=3D""><span style=3D"font-variant-ligatures: no-common-ligatures" class=3D=
"">&nbsp; &nbsp; &nbsp; &nbsp; }</span></div>
<p style=3D"margin: 0px; font-stretch: normal; line-height: normal; min-hei=
ght: 18px;" class=3D"">
<span style=3D"font-variant-ligatures: no-common-ligatures" class=3D"">&nbs=
p;</span><br class=3D"webkit-block-placeholder">
</p>
<div style=3D"margin: 0px; font-stretch: normal; line-height: normal;" clas=
s=3D""><span style=3D"font-variant-ligatures: no-common-ligatures" class=3D=
"">&nbsp;&nbsp; &nbsp; &nbsp; if (hook (entry, hook_arg))</span></div>
<div style=3D"margin: 0px; font-stretch: normal; line-height: normal;" clas=
s=3D""><span style=3D"font-variant-ligatures: no-common-ligatures" class=3D=
""><br class=3D"">
</span></div>
<div style=3D"margin: 0px; font-stretch: normal; line-height: normal;" clas=
s=3D""><span style=3D"font-variant-ligatures: no-common-ligatures" class=3D=
"">Thanks,</span></div>
<div style=3D"margin: 0px; font-stretch: normal; line-height: normal;" clas=
s=3D""><span style=3D"font-variant-ligatures: no-common-ligatures" class=3D=
"">Lidong</span></div>
<div style=3D"margin: 0px; font-stretch: normal; line-height: normal;" clas=
s=3D""><span style=3D"font-variant-ligatures: no-common-ligatures" class=3D=
""><br class=3D"">
</span></div>
<div class=3D""><span style=3D"font-variant-ligatures: no-common-ligatures"=
 class=3D""><br class=3D"">
</span></div>
<blockquote type=3D"cite" class=3D"">
<div class=3D"">
<div class=3D""><br class=3D"">
(I can meanwhile provide ISOs which have 32+ CE hops without loop, i.e.<br =
class=3D"">
righteously storing 64+ KiB of data in the chain of SUSP entries of a<br cl=
ass=3D"">
file. But that's mainly interesting for testing Linux, not for GRUB.)<br cl=
ass=3D"">
<br class=3D"">
<br class=3D"">
Have a nice day :)<br class=3D"">
<br class=3D"">
Thomas<br class=3D"">
<br class=3D"">
</div>
</div>
</blockquote>
</div>
<br class=3D"">
</body>
</html>

--_000_EF18BFAA2C7047D49FBBB8E093E0AA21ORACLECOM_--

