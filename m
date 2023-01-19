Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pIJpM-0006Td-Tl
	for mharc-grub-devel@gnu.org; Wed, 18 Jan 2023 20:34:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1pIJpK-0006TO-L3
 for grub-devel@gnu.org; Wed, 18 Jan 2023 20:34:50 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1pIJpI-0002nL-I0
 for grub-devel@gnu.org; Wed, 18 Jan 2023 20:34:50 -0500
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 30ILmotQ020517; Thu, 19 Jan 2023 01:34:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : references : in-reply-to : content-type :
 content-id : content-transfer-encoding : mime-version; s=corp-2022-7-12;
 bh=Tv0EwYZb6g33OzHeCKtfpiUSYIv00ju2j/Gr5tT91RY=;
 b=e9Fji0mGjKG/Grd+RpktLo/6oClnoC5cM6C4Nc7HRfWs6cwqMfEVy4BPksIjYmcgbLNa
 zjn/t8KU0537w9oOs15UzNwvfkptG3M5al3iCakpNJteGOHT1OtH0PF7riw71um+LmSI
 P9Kn7bjUceU2RYLG0qNTxNjLzqhNUb0Yc1WvA/6x7i4pjkBNL0jeadb4f5Aziioz6FKc
 BxEZuWQh3Zwv1QOUjJfIfephTBGvYxaepZAl7YFxHwT9x8t7lgv0i6G1Ed1ZJ56BXNWl
 +5dzG9NgB52+KKpbocMaApCBpsQb3qv8JZnCpF79a6z5tih8ccP1nQhyjufPF1N7Op84 1A== 
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3n3jtus0ug-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 19 Jan 2023 01:34:43 +0000
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 30J0SNnm009512; Thu, 19 Jan 2023 01:34:42 GMT
Received: from nam12-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam12lp2171.outbound.protection.outlook.com [104.47.59.171])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3n6qmd19nd-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 19 Jan 2023 01:34:42 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=K/rGWeLYkNubOvQnwNzq11ohDQIY9yKRi8GVByfkt/+7lHAzFzi+MNQZWAysbON+BR8NhIbhGUfIvPsa6pzUpKAg9Ryl+cqS7bAxeXs/2rcMCb5Y/nV8y48htMo4sm6rFPj27utq3ZXguV8f04MzU4tJL6HIE6j0p8iyz92g4O6e6dao0fQXbMen+9B/xG/SX+RtcU0MCzIkryl4i2HlraPWGXj2b9OMvFcT76DW3Ej2DKee8ebVHVa0PFTneKk1yI57hMVh3rrTcEyd26jTH1gWyNj8XGnp9dlyCkK8rZOTDdpRFOzYcA+wrTcf6SeOzB7TbngyMiJbU4+RrfYsKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Tv0EwYZb6g33OzHeCKtfpiUSYIv00ju2j/Gr5tT91RY=;
 b=YGbBdrNibkShF0iaS9Y8K7AEwkGdhi/oOdCxbmM5gcrqCv6K/ulggbGC+SRMK5ySbi6Teg6eCksrx3nNuSOmAac8lqvH4o93g2DtAWSgdoOCHHXtxdod8v+TChpzCkjFW62gwFsodmBrjV960Ndg+E1QqSy64oraTw/YtawWzwgPa+OzRVxstoJ/e43qwvzqddRPVke77jqBi9RuVZZlVfsdKqLrG3BGnt4H/bjSZs9ZV3YGcQaCXthedSO2z4xKDoRIDPVn4OAkcxzpCk3nFTghtSNytpiKc6dbABhxgCpjW6IhzuYW8DGBHTUKDdVG5gc+ZzPIbIM22GhrFVhJCA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Tv0EwYZb6g33OzHeCKtfpiUSYIv00ju2j/Gr5tT91RY=;
 b=V2piDDCMNjyufPcLv8KzYNvcMKozUhsZMnfXFksgnwBcQQFFEOqQHNdhraww5E8tV1Iyb0/sFgfK2KWQIceeEk6s15Ir34P6FlLodXQZFbQMQfynKFB/e42OBLC/ncDflegPwrSmfKqULQvb6lb1Hq/xUtn/LatcOiWIsPdxfHg=
Received: from DM6PR10MB2860.namprd10.prod.outlook.com (2603:10b6:5:66::32) by
 BLAPR10MB4931.namprd10.prod.outlook.com (2603:10b6:208:331::6) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.6043.5; Thu, 19 Jan 2023 01:34:40 +0000
Received: from DM6PR10MB2860.namprd10.prod.outlook.com
 ([fe80::7a47:7bf2:e578:dce8]) by DM6PR10MB2860.namprd10.prod.outlook.com
 ([fe80::7a47:7bf2:e578:dce8%5]) with mapi id 15.20.6002.013; Thu, 19 Jan 2023
 01:34:40 +0000
From: Lidong Chen <lidong.chen@oracle.com>
To: Thomas Schmitt <scdbackup@gmx.net>
CC: "grub-devel@gnu.org" <grub-devel@gnu.org>, "fengtao40@huawei.com"
 <fengtao40@huawei.com>, "yanan@huawei.com" <yanan@huawei.com>, Daniel Kiper
 <daniel.kiper@oracle.com>,
 "lichenca2005@gmail.com" <lichenca2005@gmail.com>
Subject: Re: [PATCH v2 1/5] fs/iso9660: Add check to prevent infinite loop
Thread-Topic: [PATCH v2 1/5] fs/iso9660: Add check to prevent infinite loop
Thread-Index: AQHZK1cmzrdkFPpDpUSkMvtwDFsxpa6k9bWA
Date: Thu, 19 Jan 2023 01:34:40 +0000
Message-ID: <E39E2A78-DF26-4859-9CBE-39F3A03AC7B8@ORACLE.COM>
References: <81879d1fead0c199cbfaf12ff548e0f02784549a.1673991546.git.lidong.chen@oracle.com>
 <12420393032314805630@scdbackup.webframe.org>
In-Reply-To: <12420393032314805630@scdbackup.webframe.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-mailer: Apple Mail (2.3696.120.41.1.1)
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM6PR10MB2860:EE_|BLAPR10MB4931:EE_
x-ms-office365-filtering-correlation-id: d3b5b863-aed9-424d-2f50-08daf9bd556c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: tylQcrCi1ukPQUZp2tItoh+iHuYYgt8+FMBK9iFLVO20OKHcUt2ZIwQCFpEWkVpEIqAJ7a15Rjrk4ipXSlV5EygaRfqYva3VZ22QvroP1aUKpSwFek7X1mfwREii4hgnt3lhD83jjfBt+qK840kDbnKHCXCWXU/rHOPNu9s7IjT1wKl/2cXGnfCa04SoLXkXVGvn+3ru7bFNw/DE3tpH9gQS6RZIqtHIqaEpA2Uj5D4UsHSki4XPLHT2Q/N2hR/znAS6HsI8C7WsfPYpnQcCSwX6zWict/t2D83919n7zz+zIxAMfQNCnImkQ1AzSaptYuya8SdranFKmo1rrsK0oW7sJT9jbbku2+PJ5sjaDxCEgALev7WxDtqW1BbICMmRm7/tRQlnJp65EE7F80MQxj5xEQpYlfyxC32PV95HZY92ulwLl2PYXXI7IO9m8vMkCiv94H3BKoO12Aa5ID/Y4bi+deIPkgvku0IL3GwojNRefdfXEDpI2WPaG8Flbf+PrB5vSVDubF2xu+MZt4tIv748XIFiZUhYQqUre3M1caBsnY1f2tYQRP2mlPZ6sByv+4RRHscv9fHdcS6LOTqMOZKW5Ov17JjVqRrZHbCBvQ1dE+aeEo7ZhTxn4VSoeP/8UPfcxlK+Qh5Az/J23+6mHDq4r0jEIuSNI8H2unJuHvoZ+A3cZN/pA/CJI4QN3+vf7UKkWkizX0ZfAbRDHNW2zGSaNX3bw0mnbxKH8wsPYvo=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB2860.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230022)(346002)(396003)(376002)(39860400002)(136003)(366004)(451199015)(66946007)(76116006)(91956017)(8676002)(4326008)(64756008)(66446008)(66556008)(66476007)(6916009)(83380400001)(41300700001)(36756003)(86362001)(2616005)(54906003)(316002)(44832011)(2906002)(122000001)(33656002)(38100700002)(8936002)(5660300002)(38070700005)(71200400001)(478600001)(53546011)(6486002)(6506007)(186003)(6512007)(45980500001);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?dElPbnZjREtSOE5Nc00wMlFUQnVIM1Vodnk3VW82ODluUXZMb2pNWEZmMTVr?=
 =?utf-8?B?SlBvN2N1RTMxVW1WMzQvSWp3R0V6MC9tQjRrcEdOdHNnOGNLQ0dpY1V6dkFz?=
 =?utf-8?B?L3dkdys4S3VqL2FnY25tRzYza3VBYi9wbitIR0wzOFpIcmhYQlpUWmpKNWhK?=
 =?utf-8?B?MlJwc2FQTzBpQU9mSW9DZnlaam5LQlVxdVgrN0grSnZwdlVFWk1rV1V0YVVD?=
 =?utf-8?B?bUpnanBQZTI3UDd2M3dNWWxSV3ZGT0NpUElTeStkc2ZIZVpCWERQbjNOK1lr?=
 =?utf-8?B?NDZMZmFBdTRNeGxlUDY3NE1sQUFUTXZuZjdtZGtydVBQUlZVdHdvUkVpTVdW?=
 =?utf-8?B?Z3dHT0RneTh0bjJiMGhIdTBOak9pc2ZtcE1VVVJ5cHJZY2syNUNwRG9vOVJ5?=
 =?utf-8?B?ZEZDbFhtTEd2MThUQ2puZS9zWXJ6aUpFMC9nM3BzaENDa1VyYVBDODRmMGRD?=
 =?utf-8?B?ekM4U29yRWpsQlF0UmNuSjU4TmlLbUpHT0taUnJydlhiTWZnelhzNDc3WXB1?=
 =?utf-8?B?QTcwckY2L3lnK2JzWEFvRVc5cEM2OGl3QnllOFY2SXFEYTVzS1l3VWRKUVBP?=
 =?utf-8?B?UzR5SGlXcWZ6WlJmQ25ENERLbWRLM0kxRWgrTEJYY3ZkamhtekoxeVo4MUV1?=
 =?utf-8?B?ZGdFZ2E2Q1dtQ1dhR0Y4UEcxNU1EbHVHYUU0YXVockxFeU11V3g1Rm01bmJu?=
 =?utf-8?B?Ym1nR0ZiM0ovSkV5L1BVWnVGWDM2N1QzRHZuVStHTEkwaTF4dm1TTXBBek9D?=
 =?utf-8?B?bys4YXBrZ0F6M3orS0U0YVduaUgyelAyd3BYVml1UVhHWWpyNlUzalQ3MzYz?=
 =?utf-8?B?QXJvZ1dRZjEyVWJsL3dwSjQzajZyVWM1VDFKbWVWMDh5U1FsdmhvTU5qK2Vs?=
 =?utf-8?B?VFYrbmJ5T0dyT2xoSzlWUldyYlRqeFZjSDdEejU5LzlJTVFyNDhtMkRJVm5i?=
 =?utf-8?B?VzVzaHFLZlRwa3drKzdSdks3eXdxNXYvVG53Yzd6dW0rblhxUmJ2N3Z6aDcz?=
 =?utf-8?B?d0JTRjlzZSt1NHFjVmJQRnQwTkRLWWg3MGxZdStQTTFPQ1F0RmNDdGtaSFVy?=
 =?utf-8?B?NWdzQXNHeStIa0NGVkcyVjE0amQ1YUYyTnkzMXQxTDE1akZ0UFNlVk41NGwx?=
 =?utf-8?B?ZUZHUlBLb294U214UXIyRk12Z2M0VnVRK2Z2OUJwaXNvSlhMaWhqZjZ1OWls?=
 =?utf-8?B?c0IyZkRwU0pwK0dTQWtLenUvbm9BZVNjazBsK1VJK3F4cXZBK1pFZStHOGQ5?=
 =?utf-8?B?YU9lWkJUYXo1Tm5pZlBFUHlJSVU3YnFXc0FFc2RjUDZBYXV5L093QmNDSHhK?=
 =?utf-8?B?d1RVVVlNdndHRlVmQk1WZk0veHU1Y1YyaEgwVXJON3IySG9PTG5EQmhSRmZS?=
 =?utf-8?B?SU9TbnloZjZ6bUwwL1FXbzdxVFQzcEx1R2hvbTYzc2lLc2l2Q2VBNTZuWG81?=
 =?utf-8?B?K1NGRGhSZGdVWGxKM2p6VXVhWC8reW82cFRsa0JUNzY4ejQ4c2RNczJLSUVF?=
 =?utf-8?B?c1p1SlBkbkM2alJ6NjY4SlV2NEpacERYdXdoTC9FcksyL3JuVUhzellxclB4?=
 =?utf-8?B?eWFQQ05SaTNpdGJoMmVGbG9qYmxVOURvZ2ZtYi9xZVZtbjFYRFJDbmloNnUv?=
 =?utf-8?B?ZFFPaG1rbnVLYWVycnRLQTBGQ0VManRJR0VvaThxZ0x6WFhYSlQwb3dzUnEz?=
 =?utf-8?B?c1pneUpCTHcwWjJ6VXBhbksvNlZoSkVxVVVaVERJQVlUQ3BGSXNKK1R3U1Zl?=
 =?utf-8?B?YmVMMEZQQ3l6Y0xpOU5CZE1vdTBQTUhicFQ4TFZRbFpLemNqUjZuWmNPaTk2?=
 =?utf-8?B?NDU0c3NxZkVaY2V5dVlTMkFrNSs4dmxYdnZYcEFDbk1TeXFlaStuWnpXZXNh?=
 =?utf-8?B?aGdqR25QQ08zdi9TTWNpeVNVUHUvbExPc3BrMVV6UE9kbG5RZlJMdjE1T2Yy?=
 =?utf-8?B?NzlJbmN3aURUT25kTk1UbzZjK2EwOHlwWVRhaHdNanVhaU1NelI3Q2k5TDdC?=
 =?utf-8?B?Ujl2OTgzWDdxTFk1U1FMSW5vVEhxcnkvaHBQdTNPeU5SUEt0WE9mR0dsZGpN?=
 =?utf-8?B?bHdkdE00dEFxOFZzMWZ1RU1QNzdtQ21VNW5QV0x3bXZlL1h5TG5hTVB1QzVw?=
 =?utf-8?B?L1pwYlZjZ1F6U0kxOXJCeUI0Ukh3RVVUNWQxWmp5dElFWnR2Ykg1MWVHT3ll?=
 =?utf-8?B?NzFNdWR0bzArdnZuNHVXRXFGZGFlSzZqdFRHUzEzZFJ5UlB3L3JNQVhISkJD?=
 =?utf-8?B?aERtbU85SlhDekZIYXZYU1JDVUFBPT0=?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <0A677E56EF7F5E419868839FA5A23F5D@namprd10.prod.outlook.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: CO09YXz0kZCNpre1yRSgI/R5IlaXevn/Rok2iHP87e8/qUQDJhaMYwZEOwgMly4OJWnuf7hFIox/by4kWuPRb/xqfUVUZsmE2Ic0txH8iBlpUbEEcrnqKcoZxv2G78NKQTNtdYdAPfTw2I+6Pwmk0rPQKTWmficj6pkq2BDsa2F5mJDfaFCs6lYIG459PtFqtva6eunkbni1xplohhXqTB1NLrpb1F8qD0+E54zWkXUben48xun4UA0ptWEpirXC3kCGnIQtNXcgkodwAJ+j3UkGpR1cHUdDCg+3bIjaeCFGmsBF0oUTVoJmWRvF8plfF3jZywIjx9hD2F0AxblwjWH1CVzrYuxowqdOEsgLLwskKE4e8FEMumB9Yoq63dgCp5r4sqfWMYMlRWv1Jn/n6JPhxenAdpiDrhCNZAQOKsBZupaV9dDHD6bms0sDC2LnIN9yWO1JJj4+KpDJqPXQK4via2orWZzv7iaeO4zU0AfIPEX1EIsAejdlKbD+tjAdXu/vg9vnjxgIIeOj7qBM0LytXVGXdSt7dYECoD1VU54R4Gj8wn7oLTUlSRbMlnthPLRcZlYITMBFpigUtPGzdnbc/6HFKKGhiolgt6r55IIYZjtwLKSfOGfY/k5aPu9llJlYQEvWqIoa0nucl354KEkFoJsCvw3dJ+Pbs1nh3sxpoR17KIRfHrcOjtq+hTbXL45YBNBfKwZFRA+TFITvNyASzerl+EjAikXtsIb/sIifS4bhMbMWkaO9YLpGCfrbYqafUPWTnVE4in5i5U7ececdkkUWJ4bsVmlKl61JbfdF6UFbkqeIUmMv2wYKSWjX
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB2860.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d3b5b863-aed9-424d-2f50-08daf9bd556c
X-MS-Exchange-CrossTenant-originalarrivaltime: 19 Jan 2023 01:34:40.3478 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: vMKeWb1GRnSogVE2uZcF6I5ASAZTzgsgIktBJiZKun++nypOkfZYjobpp/vUGIOthunUDYjsuTWt6xmW6PSslQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BLAPR10MB4931
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.219,Aquarius:18.0.923,Hydra:6.0.562,FMLib:17.11.122.1
 definitions=2023-01-18_05,2023-01-18_01,2022-06-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 malwarescore=0
 phishscore=0 adultscore=0 mlxscore=0 mlxlogscore=999 spamscore=0
 bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2212070000 definitions=main-2301190008
X-Proofpoint-GUID: QbKPpnP2ZYBqBY8cbXDqZTS7WjoN4Pph
X-Proofpoint-ORIG-GUID: QbKPpnP2ZYBqBY8cbXDqZTS7WjoN4Pph
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=lidong.chen@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-List-Received-Date: Thu, 19 Jan 2023 01:34:50 -0000

DQoNCj4gT24gSmFuIDE4LCAyMDIzLCBhdCA4OjA3IEFNLCBUaG9tYXMgU2NobWl0dCA8c2NkYmFj
a3VwQGdteC5uZXQ+IHdyb3RlOg0KPiANCj4gSGksDQo+IA0KPiBPbiBXZWQsIDE4IEphbiAyMDIz
IDA4OjIzOjU0ICswMDAwIExpZG9uZyBDaGVuIDxsaWRvbmcuY2hlbkBvcmFjbGUuY29tPiB3cm90
ZToNCj4+IFRoZXJlIGlzIG5vIGNoZWNrIGZvciB0aGUgZW5kIG9mIGJsb2NrIHdoZW4gcmVhZGlu
Zw0KPj4gZGlyZWN0b3J5IGV4dGVudHMuIEl0IHJlc3VsdGVkIGluIHJlYWRfbm9kZSgpIGFsd2F5
cw0KPj4gcmVhZCBmcm9tIHRoZSBzYW1lIG9mZnNldCBpbiB0aGUgd2hpbGUgbG9vcCwgdGh1cw0K
Pj4gY2F1c2VkIGluZmluaXRlIGxvb3AuIFRoZSBmaXggYWRkZWQgYSBjaGVjayBmb3IgdGhlDQo+
PiBlbmQgb2YgdGhlIGJsb2NrIGFuZCBlbnN1cmUgdGhlIHJlYWQgaXMgd2l0aGluIGRpcmVjdG9y
eQ0KPj4gYm91bmRhcnkuDQo+PiANCj4+IFNpZ25lZC1vZmYtYnk6IExpZG9uZyBDaGVuIDxsaWRv
bmcuY2hlbkBvcmFjbGUuY29tPg0KPj4gUmV2aWV3ZWQtYnk6IFRob21hcyBTY2htaXR0IDxzY2Ri
YWNrdXBAZ214Lm5ldD4NCj4+IC0tLQ0KPj4gZ3J1Yi1jb3JlL2ZzL2lzbzk2NjAuYyB8IDIxICsr
KysrKysrKysrKysrKysrKysrKw0KPj4gMSBmaWxlIGNoYW5nZWQsIDIxIGluc2VydGlvbnMoKykN
Cj4+IA0KPj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9mcy9pc285NjYwLmMgYi9ncnViLWNvcmUv
ZnMvaXNvOTY2MC5jDQo+PiBpbmRleCA5MTgxN2VjMWYuLjRmNGNkNjE2NSAxMDA2NDQNCj4+IC0t
LSBhL2dydWItY29yZS9mcy9pc285NjYwLmMNCj4+ICsrKyBiL2dydWItY29yZS9mcy9pc285NjYw
LmMNCj4+IEBAIC03OTUsNiArNzk1LDE1IEBAIGdydWJfaXNvOTY2MF9pdGVyYXRlX2RpciAoZ3J1
Yl9mc2hlbHBfbm9kZV90IGRpciwNCj4+IAl3aGlsZSAoZGlyZW50LmZsYWdzICYgRkxBR19NT1JF
X0VYVEVOVFMpDQo+PiAJICB7DQo+PiAJICAgIG9mZnNldCArPSBkaXJlbnQubGVuOw0KPj4gKw0K
Pj4gKwkgICAgLyogb2Zmc2V0IHNob3VsZCB3aXRoaW4gdGhlIGRpcidzIGxlbi4gKi8NCj4+ICsJ
ICAgIGlmIChvZmZzZXQgPiBsZW4pDQo+PiArCSAgICAgIHsNCj4+ICsJCWlmIChjdHguZmlsZW5h
bWVfYWxsb2MpDQo+PiArCQkgIGdydWJfZnJlZSAoY3R4LmZpbGVuYW1lKTsNCj4+ICsJCXJldHVy
biAwOw0KPj4gKwkgICAgICB9DQo+PiArDQo+PiAJICAgIGlmIChyZWFkX25vZGUgKGRpciwgb2Zm
c2V0LCBzaXplb2YgKGRpcmVudCksIChjaGFyICopICZkaXJlbnQpKQ0KPj4gCSAgICAgIHsNCj4+
IAkJaWYgKGN0eC5maWxlbmFtZV9hbGxvYykNCj4+IEBAIC04MDIsNiArODExLDE4IEBAIGdydWJf
aXNvOTY2MF9pdGVyYXRlX2RpciAoZ3J1Yl9mc2hlbHBfbm9kZV90IGRpciwNCj4+IAkJZ3J1Yl9m
cmVlIChub2RlKTsNCj4+IAkJcmV0dXJuIDA7DQo+PiAJICAgICAgfQ0KPj4gKw0KPj4gKwkgICAg
LyoNCj4+ICsJICAgICAqIEl0IGlzIGVpdGhlciB0aGUgZW5kIG9mIGJsb2NrIG9yIHplcm8tcGFk
ZGVkIHNlY3RvciwNCj4+ICsJICAgICAqIHNraXAgdG8gdGhlIG5leHQgYmxvY2suDQo+PiArCSAg
ICAgKi8NCj4+ICsJICAgIGlmICghZGlyZW50LmxlbikNCj4+ICsJICAgICAgew0KPj4gKwkJb2Zm
c2V0ID0gKG9mZnNldCAvIEdSVUJfSVNPOTY2MF9CTEtTWiArIDEpICogR1JVQl9JU085NjYwX0JM
S1NaOw0KPj4gKwkJZGlyZW50LmZsYWdzIHw9IEZMQUdfTU9SRV9FWFRFTlRTOw0KPj4gKwkJY29u
dGludWU7DQo+PiArCSAgICAgIH0NCj4+ICsNCj4+IAkgICAgaWYgKG5vZGUtPmhhdmVfZGlyZW50
cyA+PSBub2RlLT5hbGxvY19kaXJlbnRzKQ0KPj4gCSAgICAgIHsNCj4+IAkJc3RydWN0IGdydWJf
ZnNoZWxwX25vZGUgKm5ld19ub2RlOw0KPj4gLS0NCj4+IDIuMzUuMQ0KPiANCj4gUmV2aWV3ZWQt
Ynk6IFRob21hcyBTY2htaXR0IDxzY2RiYWNrdXBAZ214Lm5ldD4NCj4gDQo+IChJJ20gbm90IHN1
cmUgd2hldGhlciBpcyBhcHByb3ByaWF0ZSB0byBhZGQgYW5vdGhlciBSZXZpZXdlZC1ieSBhZnRl
ciBpdA0KPiB3YXMgYWxyZWFkeSBnaXZlbiBhbmQgb25seSBhIG1pbm9yIGNvc21ldGljIGNoYW5n
ZSB3YXMgbWFkZSB0byB0aGUgcGF0Y2guDQo+IElmIHRoaXMgaXMgbm90IG9rLCB0aGVuIHBsZWFz
ZSBnaXZlIG1lIGEgbm90ZS4pDQo+IA0KPiANClRvIG1lLCBoYXZpbmcgYW5vdGhlciDigJhSZXZp
ZXdlZC1ieeKAmSBpcyBhIGNvbmZpcm1hdGlvbiB0aGF0IHRoZSB2MiBjaGFuZ2UgaXMgYWNjZXB0
ZWQuIA0KDQpUaGFua3MsDQpMaWRvbmcNCg0KPiBIYXZlIGEgbmljZSBkYXkgOikNCj4gDQo+IFRo
b21hcw0KPiANCg0K

