Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q6hg4-0007XN-5e
	for mharc-grub-devel@gnu.org; Tue, 06 Jun 2023 21:09:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1q6hg2-0007XC-9n
 for grub-devel@gnu.org; Tue, 06 Jun 2023 21:09:30 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1q6hfz-0000kx-Nj
 for grub-devel@gnu.org; Tue, 06 Jun 2023 21:09:30 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 356IZ4Hi002215 for <grub-devel@gnu.org>; Wed, 7 Jun 2023 01:09:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : references : in-reply-to : content-type :
 mime-version; s=corp-2023-03-30;
 bh=Wz/pOtAF/NuZj0ljKi8D2Bj37p/81M4R/ziJ4tamsvs=;
 b=ZZtuhgaC+2+p0FkwYXjGXQoppaUeHobi3H+1IE9h/A4WnhQQrTXZdMaS/rxW+ed3g56I
 L3691dgp6PnJN4uKdA0+ioLSGLU84JC5CXZtlrHAQDr+p2jflscbP98aqhJqyT/dbEd6
 nj4ogRVF8Pg4m+Z2YfJTJ5nq/gQi8HlFeJ4VEFO2yljkBy1Z5JAeCVUhrSdJLXAviuhS
 oZfeWKqDTpmskL9fM60r5pRVhbAOHd67O5PAZodukTi7mM0p3UXv3CQOA6GZraWUXJZ/
 0gyFPUjWWg/NnkaJKkmWB/JcnhK88DnW1o5MPpK4+UWec9ZTegJ0zgbTup4I6xeaVdZh hQ== 
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3r2a6u8n9v-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Wed, 07 Jun 2023 01:09:24 +0000
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 356N9Wg1003133
 for <grub-devel@gnu.org>; Wed, 7 Jun 2023 01:09:23 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2105.outbound.protection.outlook.com [104.47.58.105])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3r2a6jk6xa-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Wed, 07 Jun 2023 01:09:23 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=NeNijwCwcPv/jN0gMdHk48ndRadkm9sa9Wt6uHqQ0TXvC1iozuGgKUq87iDJZKi3IQBSpOQ2GEhDcvcfRxYq/6ScssS+xLF2YqZ/WBw8fLkfe0mP66oO3mGbwC7vLBVd1D/7PGmjDqAkDQe9aQnmhK18FdFF2HgKDNyxujB9us5aQyWPWjwDbQbei6QFrjzxc49loZ5khLB7pu538Q9UGtgtoDDjMKz9BdpCNbsSl7hlQ21QUDrvUVrJB8bdUMW3tbmYPYVGvQXd64D6qGWmMYYwaNx/5DteZeyshYfkbQEw0BaotZzLFiWuROO8+eY1z0GEc97cwU90Bxzd45Cwmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Wz/pOtAF/NuZj0ljKi8D2Bj37p/81M4R/ziJ4tamsvs=;
 b=M0I0n16XIfgqlamS3loXvCWHvSXEASacrKGfBoEx1IQAJvLS0s+VM7Z+FbQx8DKTqJ9limfOoJDNu/lXDhqtp6r68E3eawV/0RGB9VnqvFm1B0x4+yXHiavpUkAVgd89dE6u/+Uo/kccxGoH/hfteRJcT2Mn+SldMwbYaH2dXgWgeyxarjFACwhcl3WAceNn4FRHjbPyLENnTWe8ScnFGx0ai0RvyHNsoBPSiZ0YL8HezhYen67UEVjR1Mo68fH0Fu2kEtrtfzt/EWaHAOe+Fqtp0mP8FoZBIxaHp/EHoTHamKwOViqad0DuEHlq6pckrLqLKhQZ2dOnxPVSE70VDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Wz/pOtAF/NuZj0ljKi8D2Bj37p/81M4R/ziJ4tamsvs=;
 b=lXkClrKLCZXUmfbrTdnxyyTRAiDUTOfXBfJ4tmNW5PVFQ0xNW6xynAU4/FydPor8ayw75c7ZMH2hUoDCJEGPqEqUOdurUJwQFoc8cJEcxuxMeLbdRIjG3WgCE6bAe3SV6JGyKRd3YWooakI/8qXF4GkTcOW3nHpTJ2Lk+TZeVlw=
Received: from DM6PR10MB2860.namprd10.prod.outlook.com (2603:10b6:5:66::32) by
 CH0PR10MB5178.namprd10.prod.outlook.com (2603:10b6:610:dd::23) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.6455.33; Wed, 7 Jun 2023 01:09:21 +0000
Received: from DM6PR10MB2860.namprd10.prod.outlook.com
 ([fe80::d289:8a80:83d0:8978]) by DM6PR10MB2860.namprd10.prod.outlook.com
 ([fe80::d289:8a80:83d0:8978%7]) with mapi id 15.20.6455.030; Wed, 7 Jun 2023
 01:09:21 +0000
From: Lidong Chen <lidong.chen@oracle.com>
To: Darren Kenny <darren.kenny@oracle.com>
CC: The development of GNU GRUB <grub-devel@gnu.org>, Daniel Kiper
 <daniel.kiper@oracle.com>
Subject: Re: [PATCH 1/1] fs/udf: Fix out of bounds access
Thread-Topic: [PATCH 1/1] fs/udf: Fix out of bounds access
Thread-Index: AQHZlLmtwyAvdSYGU0izJBRJYEXg3a93Q9UAgAdMCoA=
Date: Wed, 7 Jun 2023 01:09:20 +0000
Message-ID: <4D64A27E-E666-4525-B6FB-70A8AF1BB17F@ORACLE.COM>
References: <97ee94e6423f8128ee81c1d29dd38cb6caabe3c6.1685643940.git.lidong.chen@oracle.com>
 <m2v8g6mc7l.fsf@oracle.com>
In-Reply-To: <m2v8g6mc7l.fsf@oracle.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-mailer: Apple Mail (2.3731.500.231)
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM6PR10MB2860:EE_|CH0PR10MB5178:EE_
x-ms-office365-filtering-correlation-id: 8ebabfb5-778b-4635-9cab-08db66f3d33e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: ix+rnaRTzcIJyLhvrSex4st9iQH+AA7liDEyVctppAeOyUi2gfLl35VrJ8xJbghDd4sKLWCFv3l0F8/xkCzc4Cz2N5AEnqXxb+rHPwpWQgug8Rrl/UE2L0bMAFLqLCIvGqRn++tHjc+euadg66WXnrVFCC2fnpKdNtO2XV4IRhLN2GymHD69yQ7J29wZ4h3xfotU0wqoobmIV1F/Zg0q2ltsRwNBqCrbRRNVFtsRm+jpk9NyPHHGQCfqboY3JO0ciArLOc0vEdhaL2S3+2KNlEq2kltbkBWMPereP5uxQLIy4XP8COm4EZem4Dpx12Mv7xTmCWUCdy85ssUriggfiY84R3z07T7kqpj4Rbthhu78WMnRNEbSOtVVZ4czfksqEM3ZcJepsOFu5DRWtIl1ZR+4U7WL0MepuuiSrdZYBei7ZmYeJbkLWqDl0VrP3AsNfuM72IbzTROrNPbgY0mcY8I8MusW4YpUtHvB7CAtzTvzid5PZi1qWcJSATmWGG71gbZ/0/E6LpfdOeSObvrWv4VbIxiFfe9CgMHT3VuURpVFK+LNiHXSgrRioVzK1GokkB+RmJSLGDWbJaSTSfrbBKnUyI/VQirTIk5HJlx3Ft8sYxbHXRVs/Z3J9Tnttmqyoi5oJUNoe8aeHwOZHRz8Fw==
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB2860.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230028)(39860400002)(366004)(376002)(396003)(136003)(346002)(451199021)(166002)(478600001)(2906002)(6486002)(966005)(107886003)(71200400001)(33656002)(36756003)(83380400001)(2616005)(38070700005)(6506007)(86362001)(53546011)(186003)(26005)(122000001)(38100700002)(6512007)(5660300002)(316002)(8676002)(8936002)(91956017)(66946007)(76116006)(66556008)(66446008)(4326008)(66476007)(64756008)(6636002)(6862004)(44832011)(37006003)(54906003)(41300700001)(45980500001);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?WnFzCOw1x3QQsk8qtbAvtChbVqhgSzgCfMTuLmHXX2tXTQo+jqj/yj1FPlpi?=
 =?us-ascii?Q?iucT84vTTJxEHY5RMzzvmpXUYSpciakICw8IxfU0v2gDUMdhN2jPezylGvP9?=
 =?us-ascii?Q?sN9u/VRNrCUyZAXnv2g+RWoa4glG19oIu85UF6lula+O6HAysdwZBmjAm/xj?=
 =?us-ascii?Q?MDbvEVA10xARKz7zxatQA9aK9OIv8yZHb18Ir8j+4pvx0fKjxJez2G11wdcL?=
 =?us-ascii?Q?Cw1qVz6oPxUJN990YO7Ow1f+0BoJTbAMNhnm/6GA7uPAjVLknNFz6HelORdI?=
 =?us-ascii?Q?V4ByA1trNHIriffYME2djEON20+xwudGXHnRAQ9OToNTtL0Ubo2ORADs/Sr7?=
 =?us-ascii?Q?aHoxQxTQrOj12eUAo0LtWH66KyawjkEtyLk9uvtAKB3pIluKaJP5FDGmYk/4?=
 =?us-ascii?Q?4u9L66N4UOMfLoBTsFd7W3yBFDf/9ZzG7sU91L27xgELm06WywylJTSVBJjw?=
 =?us-ascii?Q?rB21zfCdPKWbbDWyZu+ksoyUSkBy67jU2Z4UuFYm79GGPmd4axY45wUzTS8y?=
 =?us-ascii?Q?PYg3MX8/mhX6h2JOGAFAEDGgTuOCnAa4RvXodcyIk/9mu6oRboTuN0PMI+6h?=
 =?us-ascii?Q?ZmLjn4CQw0VzIA/RLcICQVJcPaBJ+dFFCJxIDrentVIKwpu3xzHTAdwaUsLy?=
 =?us-ascii?Q?257N8RmmQvCtAfi0QCaHhxAdrhD17Dz9VQ4vE6Yqk3JHrh3RPaejn81kkSfg?=
 =?us-ascii?Q?m8RY9u0Leyhsa27Dhw0/IbEl5nKdFn/NShSuzNu8ZPqFPLOdtjg10BdyZ4uo?=
 =?us-ascii?Q?9pxfFI8FJh2ajfHIDYs9L21ch7a4cKpfHl9+gS1GZeYexnxfUyUKPx4u2C8v?=
 =?us-ascii?Q?1+NctI6miMIH2Uvn0RThnDzl++N9NqbwCXoaKLq32D7YO3MK/Kb0zo0bGwrj?=
 =?us-ascii?Q?0uI68WiqAS8yOf9NqU1PTeJXlXZCL8Yu40BhCl8tUsjAYwR4EMh5736hT65t?=
 =?us-ascii?Q?lq6jRwQ8XZaa3wx9vR1uFcpa3+50nmObA8cHe+RrszMbZkZCAjlzracBj572?=
 =?us-ascii?Q?NjcMvIxpyQlj7NuZYh+H8xyw86m75Q5eeEh9qC2xhqyIAJXzy5W1yWVfd/9k?=
 =?us-ascii?Q?2XYAixkEPKF00EFmWhraPQC9OG1vKdIu4U7gU35RffJMmR1MTrhM0VhUtvoA?=
 =?us-ascii?Q?JDmK/hClQaxLUzteGRnMCMilfiK+qS9SCxHqfch2Y0WszI6fW8yYbLq5CjYN?=
 =?us-ascii?Q?XVuwz3HOadLzIrPu5TBnggpt5pD0TZTotPMXdwW7ZZ9Fd6Jjw9z+/S+vqwIN?=
 =?us-ascii?Q?yJYGMqABx2OYwWtWAx/scvKFh3wPrZg3D0ZDTHD+IfgP+fkza4TlGkc63xPV?=
 =?us-ascii?Q?U6OzRGnFn4lgfzzJnHNcEZ6ZuPe/AKWK4c5oLAKBodBC1GGxEdhX+e1Y9b/Q?=
 =?us-ascii?Q?uVrqpWqNuYmv1uANiOL9Excaxw8y84q0fB+GVA1MUL+a61s6zQycJEIy54E6?=
 =?us-ascii?Q?ioKdgXEBDMVUrQgR/vGjyBnh6DhLyr8Q3ZQGdHakMqTb3IeHaTxp3xcth/hg?=
 =?us-ascii?Q?ufONfP1y1kNSXluwWit6PdxSN2FsKudUVf7D2cL81bmzJUQiZhn861gZJibH?=
 =?us-ascii?Q?hTl5/7CaC6pHtVTnwq7EGsh2t1bKIONk+D1ZWFXYRqrf+HonPDNpjqSWbi0G?=
 =?us-ascii?Q?8w=3D=3D?=
Content-Type: multipart/alternative;
 boundary="_000_4D64A27EE6664525B6FB70A8AF1BB17FORACLECOM_"
MIME-Version: 1.0
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: +85X1X+36gL7ie9QtqCUAC2D2m9Mkl5X2l6DgRo0aa8fjf0V58jBBT/UhPBm3GJXXKCQjQUrK/++KhVDr3lUeHxnIWt+nXrTbv4R1uzPWHqav1kHAb3Rh/ws3rjwYJ8VWVfIzRP8VLV+9OFznMcBCpkuYxzsL1RR4uRvv1D1H0agQECZEb82m3YaTw0l11N0T059y9ottq+vjJfVUPb+nhmg/nE8TfngAnEawr8JqLqzV4bKsIz35PIuWhdJzKPpTHqcwCEaXkmAX0kvKt/LoXObNEiTBMbRP4cVSPjba4bUD45bohvIJZhygvytuzD/LsS7Wc9n8xz1/T7W2Bwf8QtPdQyEKtFYTyQt75FIUIuSUgONqhGOtl1rgOg16QhJ+EpYx9jh3kqTfQmSGcAruV21jRis+Bv+BRLTpdY+zD0tDSNbBZRndNfuom0mv0mhD8OqZedUg6BaFKeFb4nopAJ2PGgOYrf0jb8kJR3Qezv+jzkZD6OdnSbIS3ceqYxS6y1aq0Yfsgi+y6ayXfoCyoaufeNm5CICLRWf2vSYEaRRQwpuFYK2zdblGzzR22YmZv4YtbiVcZDPhTjjrv/Odtj79e/FC8TyXBPAhw/p5iUYurCtc3e1hVuB/8DL/UrJOZJqqick+xX4etpo1gOajuoI3PIIxeZL6h5gDItwtfn0Lh4HJ3c6fjRTC9Az/DoZf8QkYPQY0QDB1L+i0ttd8wXxQBF1KqFefHr28FzJEZM=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB2860.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8ebabfb5-778b-4635-9cab-08db66f3d33e
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Jun 2023 01:09:21.0114 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 4LiHWiUI0eM3X37+hcR1leZo4CIqgksjZ+uUuETv8k42IqnrnyK8ezP6FORXr4sl7gtnBXuvL/Fd6LiOT71qBw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR10MB5178
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.254,Aquarius:18.0.957,Hydra:6.0.573,FMLib:17.11.176.26
 definitions=2023-06-06_18,2023-06-06_02,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 mlxlogscore=999 bulkscore=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 mlxscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2305260000
 definitions=main-2306070008
X-Proofpoint-GUID: yccWITJQpWaVNcQqoCMlHG06sdq7plbH
X-Proofpoint-ORIG-GUID: yccWITJQpWaVNcQqoCMlHG06sdq7plbH
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=lidong.chen@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, HTML_MESSAGE=0.001,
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
X-List-Received-Date: Wed, 07 Jun 2023 01:09:30 -0000

--_000_4D64A27EE6664525B6FB70A8AF1BB17FORACLECOM_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable


On Jun 2, 2023, at 2:43 AM, Darren Kenny <darren.kenny@oracle.com> wrote:

Hi Li,

In general looks good...

On Thursday, 2023-06-01 at 18:50:19 UTC, Lidong Chen wrote:
Implemented a boundary check before advancing the allocation
descriptors pointer.

Signed-off-by: Lidong Chen <lidong.chen@oracle.com>
---
grub-core/fs/udf.c | 36 ++++++++++++++++++++++++++++++++++++
1 file changed, 36 insertions(+)

diff --git a/grub-core/fs/udf.c b/grub-core/fs/udf.c
index 12e88ab62..2359222eb 100644
--- a/grub-core/fs/udf.c
+++ b/grub-core/fs/udf.c
@@ -458,6 +458,7 @@ grub_udf_read_block (grub_fshelp_node_t node, grub_disk=
_addr_t fileblock)
  char *ptr;
  grub_ssize_t len;
  grub_disk_addr_t filebytes;
+  char *end_ptr;

  switch (U16 (node->block.fe.tag.tag_ident))
    {
@@ -476,9 +477,17 @@ grub_udf_read_block (grub_fshelp_node_t node, grub_dis=
k_addr_t fileblock)
      return 0;
    }

+  end_ptr =3D (char *) node + get_fshelp_size (node->data);
+
  if ((U16 (node->block.fe.icbtag.flags) & GRUB_UDF_ICBTAG_FLAG_AD_MASK)
      =3D=3D GRUB_UDF_ICBTAG_FLAG_AD_SHORT)
    {
+      if ((end_ptr - ptr) < (grub_ssize_t) sizeof (struct grub_udf_short_a=
d))


Should this probably also be testing ptr < end_ptr?

I wonder if a local macro like this would be useful:

 #define GRUB_UDF_INVALID_STRUCT_PTR(_ptr, _struct) \
    ((char *) (_ptr) >=3D end_ptr ||
     ((grub_ssize_t)(end_ptr - (char*)(_ptr)) < (grub_ssize_t)sizeof(_struc=
t))
Hi Darren,

Thank you for the review! I updated the patch with the suggestion.


or the more positive and succinct version, and subsequent negated (!) test:

 #define GRUB_UDF_VALID_STRUCT_PTR(_ptr, _struct) \
    ((char *)(_ptr) <=3D (end_ptr - sizeof(_struct)))

+ {
+   grub_error (GRUB_ERR_BAD_FS, "corrupted UDF file system");
+   return 0;
+ }
+
      struct grub_udf_short_ad *ad =3D (struct grub_udf_short_ad *) ptr;

      filebytes =3D fileblock * U32 (node->data->lvd.bsize);
@@ -528,10 +537,23 @@ grub_udf_read_block (grub_fshelp_node_t node, grub_di=
sk_addr_t fileblock)
  filebytes -=3D adlen;
  ad++;
  len -=3D sizeof (struct grub_udf_short_ad);
+
+   if ((char *) ad >=3D end_ptr ||
+       (end_ptr - (char *) ad) < (grub_ssize_t) sizeof (struct grub_udf_sh=
ort_ad))
+     {
+       grub_error (GRUB_ERR_BAD_FS, "corrupted UDF file system");
+       return 0;
+     }
}
    }
  else
    {
+      if ((end_ptr - ptr) < (grub_ssize_t) sizeof (struct grub_udf_long_ad=
))
+ {
+   grub_error (GRUB_ERR_BAD_FS, "corrupted UDF file system");
+   return 0;
+ }
+
      struct grub_udf_long_ad *ad =3D (struct grub_udf_long_ad *) ptr;

      filebytes =3D fileblock * U32 (node->data->lvd.bsize);
@@ -583,6 +605,13 @@ grub_udf_read_block (grub_fshelp_node_t node, grub_dis=
k_addr_t fileblock)
  filebytes -=3D adlen;
  ad++;
  len -=3D sizeof (struct grub_udf_long_ad);
+
+   if ((char *) ad >=3D end_ptr ||
+       (end_ptr - (char *) ad) < (grub_ssize_t) sizeof (struct grub_udf_lo=
ng_ad))
+     {
+       grub_error (GRUB_ERR_BAD_FS, "corrupted UDF file system");
+       return 0;
+     }
}
    }

@@ -602,6 +631,7 @@ grub_udf_read_file (grub_fshelp_node_t node,
    case GRUB_UDF_ICBTAG_FLAG_AD_IN_ICB:
      {
char *ptr;
+ char *end_ptr =3D (char *) node + get_fshelp_size (node->data);

ptr =3D ((U16 (node->block.fe.tag.tag_ident) =3D=3D GRUB_UDF_TAG_IDENT_FE) =
?
       ((char *) &node->block.fe.ext_attr[0]
@@ -609,6 +639,12 @@ grub_udf_read_file (grub_fshelp_node_t node,
       ((char *) &node->block.efe.ext_attr[0]
                + U32 (node->block.efe.ext_attr_length)));

+ if (ptr > end_ptr || (ptr + pos) > end_ptr || (ptr + pos + len) > end_ptr=
)


Not sure there is a need for all of these, would the last one not
suffice? Might be worth testing that pos and len are > 0 if only using
that one.

Both pos and len are unsigned, so, I updated the patch with only the last c=
ondition check.

Thanks again,
Lidong


Thanks,

Darren.

+   {
+     grub_error (GRUB_ERR_BAD_FS, "corrupted UDF file system");
+     return 0;
+   }
+
grub_memcpy (buf, ptr + pos, len);

return len;
--
2.39.1


_______________________________________________
Grub-devel mailing list
Grub-devel@gnu.org<mailto:Grub-devel@gnu.org>
https://lists.gnu.org/mailman/listinfo/grub-devel


--_000_4D64A27EE6664525B6FB70A8AF1BB17FORACLECOM_
Content-Type: text/html; charset="us-ascii"
Content-ID: <DB3A1B9BF3A07A4EB41D3C57000BCF56@namprd10.prod.outlook.com>
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dus-ascii"=
>
</head>
<body style=3D"overflow-wrap: break-word; -webkit-nbsp-mode: space; line-br=
eak: after-white-space;">
<br>
<div>
<blockquote type=3D"cite">
<div>On Jun 2, 2023, at 2:43 AM, Darren Kenny &lt;darren.kenny@oracle.com&g=
t; wrote:</div>
<br class=3D"Apple-interchange-newline">
<div><span style=3D"caret-color: rgb(0, 0, 0); font-family: Helvetica; font=
-size: 12px; font-style: normal; font-variant-caps: normal; font-weight: 40=
0; letter-spacing: normal; text-align: start; text-indent: 0px; text-transf=
orm: none; white-space: normal; word-spacing: 0px; -webkit-text-stroke-widt=
h: 0px; text-decoration: none; float: none; display: inline !important;">Hi
 Li,</span><br style=3D"caret-color: rgb(0, 0, 0); font-family: Helvetica; =
font-size: 12px; font-style: normal; font-variant-caps: normal; font-weight=
: 400; letter-spacing: normal; text-align: start; text-indent: 0px; text-tr=
ansform: none; white-space: normal; word-spacing: 0px; -webkit-text-stroke-=
width: 0px; text-decoration: none;">
<br style=3D"caret-color: rgb(0, 0, 0); font-family: Helvetica; font-size: =
12px; font-style: normal; font-variant-caps: normal; font-weight: 400; lett=
er-spacing: normal; text-align: start; text-indent: 0px; text-transform: no=
ne; white-space: normal; word-spacing: 0px; -webkit-text-stroke-width: 0px;=
 text-decoration: none;">
<span style=3D"caret-color: rgb(0, 0, 0); font-family: Helvetica; font-size=
: 12px; font-style: normal; font-variant-caps: normal; font-weight: 400; le=
tter-spacing: normal; text-align: start; text-indent: 0px; text-transform: =
none; white-space: normal; word-spacing: 0px; -webkit-text-stroke-width: 0p=
x; text-decoration: none; float: none; display: inline !important;">In
 general looks good...</span><br style=3D"caret-color: rgb(0, 0, 0); font-f=
amily: Helvetica; font-size: 12px; font-style: normal; font-variant-caps: n=
ormal; font-weight: 400; letter-spacing: normal; text-align: start; text-in=
dent: 0px; text-transform: none; white-space: normal; word-spacing: 0px; -w=
ebkit-text-stroke-width: 0px; text-decoration: none;">
<br style=3D"caret-color: rgb(0, 0, 0); font-family: Helvetica; font-size: =
12px; font-style: normal; font-variant-caps: normal; font-weight: 400; lett=
er-spacing: normal; text-align: start; text-indent: 0px; text-transform: no=
ne; white-space: normal; word-spacing: 0px; -webkit-text-stroke-width: 0px;=
 text-decoration: none;">
<span style=3D"caret-color: rgb(0, 0, 0); font-family: Helvetica; font-size=
: 12px; font-style: normal; font-variant-caps: normal; font-weight: 400; le=
tter-spacing: normal; text-align: start; text-indent: 0px; text-transform: =
none; white-space: normal; word-spacing: 0px; -webkit-text-stroke-width: 0p=
x; text-decoration: none; float: none; display: inline !important;">On
 Thursday, 2023-06-01 at 18:50:19 UTC, Lidong Chen wrote:</span><br style=
=3D"caret-color: rgb(0, 0, 0); font-family: Helvetica; font-size: 12px; fon=
t-style: normal; font-variant-caps: normal; font-weight: 400; letter-spacin=
g: normal; text-align: start; text-indent: 0px; text-transform: none; white=
-space: normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; text-dec=
oration: none;">
<blockquote type=3D"cite" style=3D"font-family: Helvetica; font-size: 12px;=
 font-style: normal; font-variant-caps: normal; font-weight: 400; letter-sp=
acing: normal; orphans: auto; text-align: start; text-indent: 0px; text-tra=
nsform: none; white-space: normal; widows: auto; word-spacing: 0px; -webkit=
-text-stroke-width: 0px; text-decoration: none;">
Implemented a boundary check before advancing the allocation<br>
descriptors pointer.<br>
<br>
Signed-off-by: Lidong Chen &lt;lidong.chen@oracle.com&gt;<br>
---<br>
grub-core/fs/udf.c | 36 ++++++++++++++++++++++++++++++++++++<br>
1 file changed, 36 insertions(+)<br>
<br>
diff --git a/grub-core/fs/udf.c b/grub-core/fs/udf.c<br>
index 12e88ab62..2359222eb 100644<br>
--- a/grub-core/fs/udf.c<br>
+++ b/grub-core/fs/udf.c<br>
@@ -458,6 +458,7 @@ grub_udf_read_block (grub_fshelp_node_t node, grub_disk=
_addr_t fileblock)<br>
&nbsp;&nbsp;char *ptr;<br>
&nbsp;&nbsp;grub_ssize_t len;<br>
&nbsp;&nbsp;grub_disk_addr_t filebytes;<br>
+ &nbsp;char *end_ptr;<br>
<br>
&nbsp;&nbsp;switch (U16 (node-&gt;block.fe.tag.tag_ident))<br>
&nbsp;&nbsp;&nbsp;&nbsp;{<br>
@@ -476,9 +477,17 @@ grub_udf_read_block (grub_fshelp_node_t node, grub_dis=
k_addr_t fileblock)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;return 0;<br>
&nbsp;&nbsp;&nbsp;&nbsp;}<br>
<br>
+ &nbsp;end_ptr =3D (char *) node + get_fshelp_size (node-&gt;data);<br>
+<br>
&nbsp;&nbsp;if ((U16 (node-&gt;block.fe.icbtag.flags) &amp; GRUB_UDF_ICBTAG=
_FLAG_AD_MASK)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=3D=3D GRUB_UDF_ICBTAG_FLAG_AD_SHORT)<b=
r>
&nbsp;&nbsp;&nbsp;&nbsp;{<br>
+ &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;if ((end_ptr - ptr) &lt; (grub_ssize_t) siz=
eof (struct grub_udf_short_ad))<br>
<br>
</blockquote>
<br style=3D"caret-color: rgb(0, 0, 0); font-family: Helvetica; font-size: =
12px; font-style: normal; font-variant-caps: normal; font-weight: 400; lett=
er-spacing: normal; text-align: start; text-indent: 0px; text-transform: no=
ne; white-space: normal; word-spacing: 0px; -webkit-text-stroke-width: 0px;=
 text-decoration: none;">
<span style=3D"caret-color: rgb(0, 0, 0); font-family: Helvetica; font-size=
: 12px; font-style: normal; font-variant-caps: normal; font-weight: 400; le=
tter-spacing: normal; text-align: start; text-indent: 0px; text-transform: =
none; white-space: normal; word-spacing: 0px; -webkit-text-stroke-width: 0p=
x; text-decoration: none; float: none; display: inline !important;">Should
 this probably also be testing ptr &lt; end_ptr?</span><br style=3D"caret-c=
olor: rgb(0, 0, 0); font-family: Helvetica; font-size: 12px; font-style: no=
rmal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
text-align: start; text-indent: 0px; text-transform: none; white-space: nor=
mal; word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: no=
ne;">
<br style=3D"caret-color: rgb(0, 0, 0); font-family: Helvetica; font-size: =
12px; font-style: normal; font-variant-caps: normal; font-weight: 400; lett=
er-spacing: normal; text-align: start; text-indent: 0px; text-transform: no=
ne; white-space: normal; word-spacing: 0px; -webkit-text-stroke-width: 0px;=
 text-decoration: none;">
<span style=3D"caret-color: rgb(0, 0, 0); font-family: Helvetica; font-size=
: 12px; font-style: normal; font-variant-caps: normal; font-weight: 400; le=
tter-spacing: normal; text-align: start; text-indent: 0px; text-transform: =
none; white-space: normal; word-spacing: 0px; -webkit-text-stroke-width: 0p=
x; text-decoration: none; float: none; display: inline !important;">I
 wonder if a local macro like this would be useful:</span><br style=3D"care=
t-color: rgb(0, 0, 0); font-family: Helvetica; font-size: 12px; font-style:=
 normal; font-variant-caps: normal; font-weight: 400; letter-spacing: norma=
l; text-align: start; text-indent: 0px; text-transform: none; white-space: =
normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration:=
 none;">
<br style=3D"caret-color: rgb(0, 0, 0); font-family: Helvetica; font-size: =
12px; font-style: normal; font-variant-caps: normal; font-weight: 400; lett=
er-spacing: normal; text-align: start; text-indent: 0px; text-transform: no=
ne; white-space: normal; word-spacing: 0px; -webkit-text-stroke-width: 0px;=
 text-decoration: none;">
<span style=3D"caret-color: rgb(0, 0, 0); font-family: Helvetica; font-size=
: 12px; font-style: normal; font-variant-caps: normal; font-weight: 400; le=
tter-spacing: normal; text-align: start; text-indent: 0px; text-transform: =
none; white-space: normal; word-spacing: 0px; -webkit-text-stroke-width: 0p=
x; text-decoration: none; float: none; display: inline !important;">&nbsp;#=
define
 GRUB_UDF_INVALID_STRUCT_PTR(_ptr, _struct) \</span><br style=3D"caret-colo=
r: rgb(0, 0, 0); font-family: Helvetica; font-size: 12px; font-style: norma=
l; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; tex=
t-align: start; text-indent: 0px; text-transform: none; white-space: normal=
; word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: none;=
">
<span style=3D"caret-color: rgb(0, 0, 0); font-family: Helvetica; font-size=
: 12px; font-style: normal; font-variant-caps: normal; font-weight: 400; le=
tter-spacing: normal; text-align: start; text-indent: 0px; text-transform: =
none; white-space: normal; word-spacing: 0px; -webkit-text-stroke-width: 0p=
x; text-decoration: none; float: none; display: inline !important;">&nbsp;<=
/span><span class=3D"Apple-tab-span" style=3D"caret-color: rgb(0, 0, 0); fo=
nt-family: Helvetica; font-size: 12px; font-style: normal; font-variant-cap=
s: normal; font-weight: 400; letter-spacing: normal; text-align: start; tex=
t-indent: 0px; text-transform: none; white-space: pre; word-spacing: 0px; -=
webkit-text-stroke-width: 0px; text-decoration: none;">
</span><span style=3D"caret-color: rgb(0, 0, 0); font-family: Helvetica; fo=
nt-size: 12px; font-style: normal; font-variant-caps: normal; font-weight: =
400; letter-spacing: normal; text-align: start; text-indent: 0px; text-tran=
sform: none; white-space: normal; word-spacing: 0px; -webkit-text-stroke-wi=
dth: 0px; text-decoration: none; float: none; display: inline !important;">=
<span class=3D"Apple-converted-space">&nbsp;</span>&nbsp;((char
 *) (_ptr) &gt;=3D end_ptr ||</span><br style=3D"caret-color: rgb(0, 0, 0);=
 font-family: Helvetica; font-size: 12px; font-style: normal; font-variant-=
caps: normal; font-weight: 400; letter-spacing: normal; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; word-spacing: =
0px; -webkit-text-stroke-width: 0px; text-decoration: none;">
<span style=3D"caret-color: rgb(0, 0, 0); font-family: Helvetica; font-size=
: 12px; font-style: normal; font-variant-caps: normal; font-weight: 400; le=
tter-spacing: normal; text-align: start; text-indent: 0px; text-transform: =
none; white-space: normal; word-spacing: 0px; -webkit-text-stroke-width: 0p=
x; text-decoration: none; float: none; display: inline !important;">&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;((grub_ssize_t)(end_ptr
 - (char*)(_ptr)) &lt; (grub_ssize_t)sizeof(_struct))</span><br style=3D"ca=
ret-color: rgb(0, 0, 0); font-family: Helvetica; font-size: 12px; font-styl=
e: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: nor=
mal; text-align: start; text-indent: 0px; text-transform: none; white-space=
: normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoratio=
n: none;">
</div>
</blockquote>
<div>Hi Darren,</div>
<div><br>
</div>
<div>Thank you for the review! I updated the patch with the suggestion.&nbs=
p;</div>
<br>
<blockquote type=3D"cite">
<div><br style=3D"caret-color: rgb(0, 0, 0); font-family: Helvetica; font-s=
ize: 12px; font-style: normal; font-variant-caps: normal; font-weight: 400;=
 letter-spacing: normal; text-align: start; text-indent: 0px; text-transfor=
m: none; white-space: normal; word-spacing: 0px; -webkit-text-stroke-width:=
 0px; text-decoration: none;">
<span style=3D"caret-color: rgb(0, 0, 0); font-family: Helvetica; font-size=
: 12px; font-style: normal; font-variant-caps: normal; font-weight: 400; le=
tter-spacing: normal; text-align: start; text-indent: 0px; text-transform: =
none; white-space: normal; word-spacing: 0px; -webkit-text-stroke-width: 0p=
x; text-decoration: none; float: none; display: inline !important;">or
 the more positive and succinct version, and subsequent negated (!) test:</=
span><br style=3D"caret-color: rgb(0, 0, 0); font-family: Helvetica; font-s=
ize: 12px; font-style: normal; font-variant-caps: normal; font-weight: 400;=
 letter-spacing: normal; text-align: start; text-indent: 0px; text-transfor=
m: none; white-space: normal; word-spacing: 0px; -webkit-text-stroke-width:=
 0px; text-decoration: none;">
<br style=3D"caret-color: rgb(0, 0, 0); font-family: Helvetica; font-size: =
12px; font-style: normal; font-variant-caps: normal; font-weight: 400; lett=
er-spacing: normal; text-align: start; text-indent: 0px; text-transform: no=
ne; white-space: normal; word-spacing: 0px; -webkit-text-stroke-width: 0px;=
 text-decoration: none;">
<span style=3D"caret-color: rgb(0, 0, 0); font-family: Helvetica; font-size=
: 12px; font-style: normal; font-variant-caps: normal; font-weight: 400; le=
tter-spacing: normal; text-align: start; text-indent: 0px; text-transform: =
none; white-space: normal; word-spacing: 0px; -webkit-text-stroke-width: 0p=
x; text-decoration: none; float: none; display: inline !important;">&nbsp;#=
define
 GRUB_UDF_VALID_STRUCT_PTR(_ptr, _struct) \</span><br style=3D"caret-color:=
 rgb(0, 0, 0); font-family: Helvetica; font-size: 12px; font-style: normal;=
 font-variant-caps: normal; font-weight: 400; letter-spacing: normal; text-=
align: start; text-indent: 0px; text-transform: none; white-space: normal; =
word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: none;">
<span style=3D"caret-color: rgb(0, 0, 0); font-family: Helvetica; font-size=
: 12px; font-style: normal; font-variant-caps: normal; font-weight: 400; le=
tter-spacing: normal; text-align: start; text-indent: 0px; text-transform: =
none; white-space: normal; word-spacing: 0px; -webkit-text-stroke-width: 0p=
x; text-decoration: none; float: none; display: inline !important;">&nbsp;<=
/span><span class=3D"Apple-tab-span" style=3D"caret-color: rgb(0, 0, 0); fo=
nt-family: Helvetica; font-size: 12px; font-style: normal; font-variant-cap=
s: normal; font-weight: 400; letter-spacing: normal; text-align: start; tex=
t-indent: 0px; text-transform: none; white-space: pre; word-spacing: 0px; -=
webkit-text-stroke-width: 0px; text-decoration: none;">
</span><span style=3D"caret-color: rgb(0, 0, 0); font-family: Helvetica; fo=
nt-size: 12px; font-style: normal; font-variant-caps: normal; font-weight: =
400; letter-spacing: normal; text-align: start; text-indent: 0px; text-tran=
sform: none; white-space: normal; word-spacing: 0px; -webkit-text-stroke-wi=
dth: 0px; text-decoration: none; float: none; display: inline !important;">=
<span class=3D"Apple-converted-space">&nbsp;</span>&nbsp;((char
 *)(_ptr) &lt;=3D (end_ptr - sizeof(_struct)))</span><br style=3D"caret-col=
or: rgb(0, 0, 0); font-family: Helvetica; font-size: 12px; font-style: norm=
al; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; te=
xt-align: start; text-indent: 0px; text-transform: none; white-space: norma=
l; word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: none=
;">
<br style=3D"caret-color: rgb(0, 0, 0); font-family: Helvetica; font-size: =
12px; font-style: normal; font-variant-caps: normal; font-weight: 400; lett=
er-spacing: normal; text-align: start; text-indent: 0px; text-transform: no=
ne; white-space: normal; word-spacing: 0px; -webkit-text-stroke-width: 0px;=
 text-decoration: none;">
<blockquote type=3D"cite" style=3D"font-family: Helvetica; font-size: 12px;=
 font-style: normal; font-variant-caps: normal; font-weight: 400; letter-sp=
acing: normal; orphans: auto; text-align: start; text-indent: 0px; text-tra=
nsform: none; white-space: normal; widows: auto; word-spacing: 0px; -webkit=
-text-stroke-width: 0px; text-decoration: none;">
+<span class=3D"Apple-tab-span" style=3D"white-space: pre;"> </span>{<br>
+<span class=3D"Apple-tab-span" style=3D"white-space: pre;"> </span><span c=
lass=3D"Apple-converted-space">&nbsp;</span>&nbsp;grub_error (GRUB_ERR_BAD_=
FS, &quot;corrupted UDF file system&quot;);<br>
+<span class=3D"Apple-tab-span" style=3D"white-space: pre;"> </span><span c=
lass=3D"Apple-converted-space">&nbsp;</span>&nbsp;return 0;<br>
+<span class=3D"Apple-tab-span" style=3D"white-space: pre;"> </span>}<br>
+<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;struct grub_udf_short_ad *ad =3D (struc=
t grub_udf_short_ad *) ptr;<br>
<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;filebytes =3D fileblock * U32 (node-&gt=
;data-&gt;lvd.bsize);<br>
@@ -528,10 +537,23 @@ grub_udf_read_block (grub_fshelp_node_t node, grub_di=
sk_addr_t fileblock)<br>
<span class=3D"Apple-tab-span" style=3D"white-space: pre;"></span><span cla=
ss=3D"Apple-converted-space">&nbsp;</span>&nbsp;filebytes -=3D adlen;<br>
<span class=3D"Apple-tab-span" style=3D"white-space: pre;"></span><span cla=
ss=3D"Apple-converted-space">&nbsp;</span>&nbsp;ad++;<br>
<span class=3D"Apple-tab-span" style=3D"white-space: pre;"></span><span cla=
ss=3D"Apple-converted-space">&nbsp;</span>&nbsp;len -=3D sizeof (struct gru=
b_udf_short_ad);<br>
+<br>
+<span class=3D"Apple-tab-span" style=3D"white-space: pre;"> </span><span c=
lass=3D"Apple-converted-space">&nbsp;</span>&nbsp;if ((char *) ad &gt;=3D e=
nd_ptr ||<br>
+<span class=3D"Apple-tab-span" style=3D"white-space: pre;"> </span><span c=
lass=3D"Apple-converted-space">&nbsp;</span>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;(=
end_ptr - (char *) ad) &lt; (grub_ssize_t) sizeof (struct grub_udf_short_ad=
))<br>
+<span class=3D"Apple-tab-span" style=3D"white-space: pre;"> </span><span c=
lass=3D"Apple-converted-space">&nbsp;</span>&nbsp;&nbsp;&nbsp;{<br>
+<span class=3D"Apple-tab-span" style=3D"white-space: pre;"> </span><span c=
lass=3D"Apple-converted-space">&nbsp;</span>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;g=
rub_error (GRUB_ERR_BAD_FS, &quot;corrupted UDF file system&quot;);<br>
+<span class=3D"Apple-tab-span" style=3D"white-space: pre;"> </span><span c=
lass=3D"Apple-converted-space">&nbsp;</span>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;r=
eturn 0;<br>
+<span class=3D"Apple-tab-span" style=3D"white-space: pre;"> </span><span c=
lass=3D"Apple-converted-space">&nbsp;</span>&nbsp;&nbsp;&nbsp;}<br>
<span class=3D"Apple-tab-span" style=3D"white-space: pre;"></span>}<br>
&nbsp;&nbsp;&nbsp;&nbsp;}<br>
&nbsp;&nbsp;else<br>
&nbsp;&nbsp;&nbsp;&nbsp;{<br>
+ &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;if ((end_ptr - ptr) &lt; (grub_ssize_t) siz=
eof (struct grub_udf_long_ad))<br>
+<span class=3D"Apple-tab-span" style=3D"white-space: pre;"> </span>{<br>
+<span class=3D"Apple-tab-span" style=3D"white-space: pre;"> </span><span c=
lass=3D"Apple-converted-space">&nbsp;</span>&nbsp;grub_error (GRUB_ERR_BAD_=
FS, &quot;corrupted UDF file system&quot;);<br>
+<span class=3D"Apple-tab-span" style=3D"white-space: pre;"> </span><span c=
lass=3D"Apple-converted-space">&nbsp;</span>&nbsp;return 0;<br>
+<span class=3D"Apple-tab-span" style=3D"white-space: pre;"> </span>}<br>
+<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;struct grub_udf_long_ad *ad =3D (struct=
 grub_udf_long_ad *) ptr;<br>
<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;filebytes =3D fileblock * U32 (node-&gt=
;data-&gt;lvd.bsize);<br>
@@ -583,6 +605,13 @@ grub_udf_read_block (grub_fshelp_node_t node, grub_dis=
k_addr_t fileblock)<br>
<span class=3D"Apple-tab-span" style=3D"white-space: pre;"></span><span cla=
ss=3D"Apple-converted-space">&nbsp;</span>&nbsp;filebytes -=3D adlen;<br>
<span class=3D"Apple-tab-span" style=3D"white-space: pre;"></span><span cla=
ss=3D"Apple-converted-space">&nbsp;</span>&nbsp;ad++;<br>
<span class=3D"Apple-tab-span" style=3D"white-space: pre;"></span><span cla=
ss=3D"Apple-converted-space">&nbsp;</span>&nbsp;len -=3D sizeof (struct gru=
b_udf_long_ad);<br>
+<br>
+<span class=3D"Apple-tab-span" style=3D"white-space: pre;"> </span><span c=
lass=3D"Apple-converted-space">&nbsp;</span>&nbsp;if ((char *) ad &gt;=3D e=
nd_ptr ||<br>
+<span class=3D"Apple-tab-span" style=3D"white-space: pre;"> </span><span c=
lass=3D"Apple-converted-space">&nbsp;</span>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;(=
end_ptr - (char *) ad) &lt; (grub_ssize_t) sizeof (struct grub_udf_long_ad)=
)<br>
+<span class=3D"Apple-tab-span" style=3D"white-space: pre;"> </span><span c=
lass=3D"Apple-converted-space">&nbsp;</span>&nbsp;&nbsp;&nbsp;{<br>
+<span class=3D"Apple-tab-span" style=3D"white-space: pre;"> </span><span c=
lass=3D"Apple-converted-space">&nbsp;</span>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;g=
rub_error (GRUB_ERR_BAD_FS, &quot;corrupted UDF file system&quot;);<br>
+<span class=3D"Apple-tab-span" style=3D"white-space: pre;"> </span><span c=
lass=3D"Apple-converted-space">&nbsp;</span>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;r=
eturn 0;<br>
+<span class=3D"Apple-tab-span" style=3D"white-space: pre;"> </span><span c=
lass=3D"Apple-converted-space">&nbsp;</span>&nbsp;&nbsp;&nbsp;}<br>
<span class=3D"Apple-tab-span" style=3D"white-space: pre;"></span>}<br>
&nbsp;&nbsp;&nbsp;&nbsp;}<br>
<br>
@@ -602,6 +631,7 @@ grub_udf_read_file (grub_fshelp_node_t node,<br>
&nbsp;&nbsp;&nbsp;&nbsp;case GRUB_UDF_ICBTAG_FLAG_AD_IN_ICB:<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;{<br>
<span class=3D"Apple-tab-span" style=3D"white-space: pre;"></span>char *ptr=
;<br>
+<span class=3D"Apple-tab-span" style=3D"white-space: pre;"> </span>char *e=
nd_ptr =3D (char *) node + get_fshelp_size (node-&gt;data);<br>
<br>
<span class=3D"Apple-tab-span" style=3D"white-space: pre;"></span>ptr =3D (=
(U16 (node-&gt;block.fe.tag.tag_ident) =3D=3D GRUB_UDF_TAG_IDENT_FE) ?<br>
<span class=3D"Apple-tab-span" style=3D"white-space: pre;"></span><span cla=
ss=3D"Apple-converted-space">&nbsp;</span>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;((char *) &amp;node-&gt;block.fe.ext_attr[0]<br>
@@ -609,6 +639,12 @@ grub_udf_read_file (grub_fshelp_node_t node,<br>
<span class=3D"Apple-tab-span" style=3D"white-space: pre;"></span><span cla=
ss=3D"Apple-converted-space">&nbsp;</span>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;((char *) &amp;node-&gt;block.efe.ext_attr[0]<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;+ U32 (node-&gt;block.efe.ext_attr_length)));<br>
<br>
+<span class=3D"Apple-tab-span" style=3D"white-space: pre;"> </span>if (ptr=
 &gt; end_ptr || (ptr + pos) &gt; end_ptr || (ptr + pos + len) &gt; end_ptr=
)<br>
<br>
</blockquote>
<br style=3D"caret-color: rgb(0, 0, 0); font-family: Helvetica; font-size: =
12px; font-style: normal; font-variant-caps: normal; font-weight: 400; lett=
er-spacing: normal; text-align: start; text-indent: 0px; text-transform: no=
ne; white-space: normal; word-spacing: 0px; -webkit-text-stroke-width: 0px;=
 text-decoration: none;">
<span style=3D"caret-color: rgb(0, 0, 0); font-family: Helvetica; font-size=
: 12px; font-style: normal; font-variant-caps: normal; font-weight: 400; le=
tter-spacing: normal; text-align: start; text-indent: 0px; text-transform: =
none; white-space: normal; word-spacing: 0px; -webkit-text-stroke-width: 0p=
x; text-decoration: none; float: none; display: inline !important;">Not
 sure there is a need for all of these, would the last one not</span><br st=
yle=3D"caret-color: rgb(0, 0, 0); font-family: Helvetica; font-size: 12px; =
font-style: normal; font-variant-caps: normal; font-weight: 400; letter-spa=
cing: normal; text-align: start; text-indent: 0px; text-transform: none; wh=
ite-space: normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; text-=
decoration: none;">
<span style=3D"caret-color: rgb(0, 0, 0); font-family: Helvetica; font-size=
: 12px; font-style: normal; font-variant-caps: normal; font-weight: 400; le=
tter-spacing: normal; text-align: start; text-indent: 0px; text-transform: =
none; white-space: normal; word-spacing: 0px; -webkit-text-stroke-width: 0p=
x; text-decoration: none; float: none; display: inline !important;">suffice=
?
 Might be worth testing that pos and len are &gt; 0 if only using</span><br=
 style=3D"caret-color: rgb(0, 0, 0); font-family: Helvetica; font-size: 12p=
x; font-style: normal; font-variant-caps: normal; font-weight: 400; letter-=
spacing: normal; text-align: start; text-indent: 0px; text-transform: none;=
 white-space: normal; word-spacing: 0px; -webkit-text-stroke-width: 0px; te=
xt-decoration: none;">
<span style=3D"caret-color: rgb(0, 0, 0); font-family: Helvetica; font-size=
: 12px; font-style: normal; font-variant-caps: normal; font-weight: 400; le=
tter-spacing: normal; text-align: start; text-indent: 0px; text-transform: =
none; white-space: normal; word-spacing: 0px; -webkit-text-stroke-width: 0p=
x; text-decoration: none; float: none; display: inline !important;">that
 one.</span><br style=3D"caret-color: rgb(0, 0, 0); font-family: Helvetica;=
 font-size: 12px; font-style: normal; font-variant-caps: normal; font-weigh=
t: 400; letter-spacing: normal; text-align: start; text-indent: 0px; text-t=
ransform: none; white-space: normal; word-spacing: 0px; -webkit-text-stroke=
-width: 0px; text-decoration: none;">
</div>
</blockquote>
<div><br>
</div>
Both pos and len are unsigned, so, I updated the patch with only the last c=
ondition check.</div>
<div><br>
</div>
<div>Thanks again,</div>
<div>Lidong</div>
<div><br>
</div>
<div>
<blockquote type=3D"cite">
<div><br style=3D"caret-color: rgb(0, 0, 0); font-family: Helvetica; font-s=
ize: 12px; font-style: normal; font-variant-caps: normal; font-weight: 400;=
 letter-spacing: normal; text-align: start; text-indent: 0px; text-transfor=
m: none; white-space: normal; word-spacing: 0px; -webkit-text-stroke-width:=
 0px; text-decoration: none;">
<span style=3D"caret-color: rgb(0, 0, 0); font-family: Helvetica; font-size=
: 12px; font-style: normal; font-variant-caps: normal; font-weight: 400; le=
tter-spacing: normal; text-align: start; text-indent: 0px; text-transform: =
none; white-space: normal; word-spacing: 0px; -webkit-text-stroke-width: 0p=
x; text-decoration: none; float: none; display: inline !important;">Thanks,=
</span><br style=3D"caret-color: rgb(0, 0, 0); font-family: Helvetica; font=
-size: 12px; font-style: normal; font-variant-caps: normal; font-weight: 40=
0; letter-spacing: normal; text-align: start; text-indent: 0px; text-transf=
orm: none; white-space: normal; word-spacing: 0px; -webkit-text-stroke-widt=
h: 0px; text-decoration: none;">
<br style=3D"caret-color: rgb(0, 0, 0); font-family: Helvetica; font-size: =
12px; font-style: normal; font-variant-caps: normal; font-weight: 400; lett=
er-spacing: normal; text-align: start; text-indent: 0px; text-transform: no=
ne; white-space: normal; word-spacing: 0px; -webkit-text-stroke-width: 0px;=
 text-decoration: none;">
<span style=3D"caret-color: rgb(0, 0, 0); font-family: Helvetica; font-size=
: 12px; font-style: normal; font-variant-caps: normal; font-weight: 400; le=
tter-spacing: normal; text-align: start; text-indent: 0px; text-transform: =
none; white-space: normal; word-spacing: 0px; -webkit-text-stroke-width: 0p=
x; text-decoration: none; float: none; display: inline !important;">Darren.=
</span><br style=3D"caret-color: rgb(0, 0, 0); font-family: Helvetica; font=
-size: 12px; font-style: normal; font-variant-caps: normal; font-weight: 40=
0; letter-spacing: normal; text-align: start; text-indent: 0px; text-transf=
orm: none; white-space: normal; word-spacing: 0px; -webkit-text-stroke-widt=
h: 0px; text-decoration: none;">
<br style=3D"caret-color: rgb(0, 0, 0); font-family: Helvetica; font-size: =
12px; font-style: normal; font-variant-caps: normal; font-weight: 400; lett=
er-spacing: normal; text-align: start; text-indent: 0px; text-transform: no=
ne; white-space: normal; word-spacing: 0px; -webkit-text-stroke-width: 0px;=
 text-decoration: none;">
<blockquote type=3D"cite" style=3D"font-family: Helvetica; font-size: 12px;=
 font-style: normal; font-variant-caps: normal; font-weight: 400; letter-sp=
acing: normal; orphans: auto; text-align: start; text-indent: 0px; text-tra=
nsform: none; white-space: normal; widows: auto; word-spacing: 0px; -webkit=
-text-stroke-width: 0px; text-decoration: none;">
+<span class=3D"Apple-tab-span" style=3D"white-space: pre;"> </span><span c=
lass=3D"Apple-converted-space">&nbsp;</span>&nbsp;{<br>
+<span class=3D"Apple-tab-span" style=3D"white-space: pre;"> </span><span c=
lass=3D"Apple-converted-space">&nbsp;</span>&nbsp;&nbsp;&nbsp;grub_error (G=
RUB_ERR_BAD_FS, &quot;corrupted UDF file system&quot;);<br>
+<span class=3D"Apple-tab-span" style=3D"white-space: pre;"> </span><span c=
lass=3D"Apple-converted-space">&nbsp;</span>&nbsp;&nbsp;&nbsp;return 0;<br>
+<span class=3D"Apple-tab-span" style=3D"white-space: pre;"> </span><span c=
lass=3D"Apple-converted-space">&nbsp;</span>&nbsp;}<br>
+<br>
<span class=3D"Apple-tab-span" style=3D"white-space: pre;"></span>grub_memc=
py (buf, ptr + pos, len);<br>
<br>
<span class=3D"Apple-tab-span" style=3D"white-space: pre;"></span>return le=
n;<br>
--<span class=3D"Apple-converted-space">&nbsp;</span><br>
2.39.1<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">https://lists=
.gnu.org/mailman/listinfo/grub-devel</a></blockquote>
</div>
</blockquote>
</div>
<br>
</body>
</html>

--_000_4D64A27EE6664525B6FB70A8AF1BB17FORACLECOM_--

