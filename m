Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p7Bjn-0004Pm-B7
	for mharc-grub-devel@gnu.org; Mon, 19 Dec 2022 03:43:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1p7Bje-0004NB-Hz
 for grub-devel@gnu.org; Mon, 19 Dec 2022 03:42:59 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1p7Bjc-0007D7-Gd
 for grub-devel@gnu.org; Mon, 19 Dec 2022 03:42:58 -0500
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 2BJ8RDqi024046; Mon, 19 Dec 2022 08:42:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : references : in-reply-to : content-type :
 content-id : content-transfer-encoding : mime-version; s=corp-2022-7-12;
 bh=ifeRA3cB0vxOZT9bYT3h5LA02a9lcj/oOk1NsVy/Sgk=;
 b=Gq+Rfi3REFy34tYqED6riPnrF7Y6JRIiaWnT/GQDC+G9bLTpVyuNDLnUrESqUU6fPL8J
 IBAM3s/LngN2W3Vvq3idUC2LV7JmYJuT63+tNBWUn01I7DU7b6C5cnYLPO2rw6mXL+5Q
 u6cDrXjfuJsdy1qmcgU7fceKXJ0oWR5xjORjk/4zvzHDmpSK8RKmIrUZz5lWskiOZJFs
 cWOd68U7MTq1kzlDzVkEY+wc5e8xyulmgOo0MTNrl1zRHmv/0wq4fAmcJoPIsCod4B6q
 pEpOr2tlko698IU/UARzRYOEIw/Zfhf2i6OUvXPedO9/0R9PkGUjKOaiu/Ee+qk/3+LK sQ== 
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3mh6tp2b3e-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 19 Dec 2022 08:42:51 +0000
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 2BJ7kGro006496; Mon, 19 Dec 2022 08:42:50 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2100.outbound.protection.outlook.com [104.47.55.100])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3mh473fe7n-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 19 Dec 2022 08:42:50 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=YAzY5YS69oqrGngDbXOEH6MmV+5C/UtlrAZl3Echqcs2FHm2ImQQa6DLjsfRRB7h8jXPUZ0kBqmVCNK+LelLFLWp3ADpsF23ooL6oDd1hVHuO23VUkE6j/cyWj5qnCFmR1KwGkXMgk7jz0YhyjFDBOhdTxKjKAqSY1CxndwumdFBI8+dFkDv39hbioGNtNZLWK2wI3xhDulaTK32hEnEJjf75nM7zsMzbTbxiko/xtn1C4UV/RH8MNr1d06lbfx8+lE+w89BtcG6decSYw2lHSXQiSLkx8T1R6+QfNLRbG+cYpCR/zF2cOcsVuZV8c0PvCMnoDNPm6l226qUmXi4dQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ifeRA3cB0vxOZT9bYT3h5LA02a9lcj/oOk1NsVy/Sgk=;
 b=fm2NFuw/AqfgZXVvBwF1p5oktnbaDww/csFnaLEF7SxIDNSgsUWwuV0G0P6I608T9i5mpcNBUtScDnVtIuEraoQjdqSEctd3eEbqJ9U0HU+m5/VdHE8lw9xmLvnQ5nhtapoA5rAHSSESE1pnTCw60Mqx7b43YWfWib8KnFNnV2BKQo6Imm9MrRMmhkRkwTyegEQ6wN61LLZp4pa0evdJROa7Q0EDNV8z51yNFRF/yv0n5sjjd7bi9qyWNcEzwyVymLwxpvxU+6oUFT9am3QTFIQaDMY3Bqln/m2Nu0ZSeO2Z9idiPEEMMlrOJ0oKFNUSDi9WCulWyNK2IcFdvROC9w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ifeRA3cB0vxOZT9bYT3h5LA02a9lcj/oOk1NsVy/Sgk=;
 b=sa8RCTZ8+2YAWdegvQME5oBJSMarcmiFvJ/bLTpRu5TvPPfYKeFyZlbWEAW7YSMDdbqbbuzqsC49N0iyIqJD0tk0gnE3TWZGvbDRUvuRum8bcze5q+PhK5RN1xIx5uxieAH0tvWAWo3kMj9N5JQm0pN6TYYBcBBiKudKH2pRKOQ=
Received: from DM6PR10MB2860.namprd10.prod.outlook.com (2603:10b6:5:66::32) by
 CH3PR10MB6809.namprd10.prod.outlook.com (2603:10b6:610:141::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5924.16; Mon, 19 Dec
 2022 08:42:48 +0000
Received: from DM6PR10MB2860.namprd10.prod.outlook.com
 ([fe80::7a47:7bf2:e578:dce8]) by DM6PR10MB2860.namprd10.prod.outlook.com
 ([fe80::7a47:7bf2:e578:dce8%5]) with mapi id 15.20.5924.015; Mon, 19 Dec 2022
 08:42:48 +0000
From: Lidong Chen <lidong.chen@oracle.com>
To: Thomas Schmitt <scdbackup@gmx.net>
CC: "grub-devel@gnu.org" <grub-devel@gnu.org>, "fengtao40@huawei.com"
 <fengtao40@huawei.com>, "yanan@huawei.com" <yanan@huawei.com>, Daniel Kiper
 <daniel.kiper@oracle.com>,
 "lichenca2005@gmail.com" <lichenca2005@gmail.com>
Subject: Re: [PATCH 3/4] fs/iso9660: Avoid reading past the entry boundary
Thread-Topic: [PATCH 3/4] fs/iso9660: Avoid reading past the entry boundary
Thread-Index: AQHZD+0sygnkYJ9wRUqY3gUYfRHQVq5vQJiAgAWrSoA=
Date: Mon, 19 Dec 2022 08:42:48 +0000
Message-ID: <711EC1A3-941F-4D41-97F2-397ADCAAB380@ORACLE.COM>
References: <82e1f5cce08c6257d79533c1ce6076dd95cdc0ca.1671042887.git.lidong.chen@oracle.com>
 <13657389958053582751@scdbackup.webframe.org>
In-Reply-To: <13657389958053582751@scdbackup.webframe.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-mailer: Apple Mail (2.3696.120.41.1.1)
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM6PR10MB2860:EE_|CH3PR10MB6809:EE_
x-ms-office365-filtering-correlation-id: e7478db1-db62-4a96-0321-08dae19d01b0
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: eo4Xe7LwfDnW5cym6rxW+ILqRYLkIH4yCqZUlyV0uthkaKx2sO3N3biBL2ipXc08e/KfVH/vefoBEXiSLvN0o66sXrGwS0rbnq5aT7SYqPLdlWdbNFszlCUBfZnve4oW36ykOHVkgHZJWZamkdObkUOBjbVkrnBBAE7R8wlgv2MeHS53dmAuwvFMQu7Ax/8DWdlL0U59mXcpIwcgx4HrYwHp6i2NhLt8lWIX/7eIOBYQR5SEMDG/vlJJdG78EeIziHIRXtdIsmOcJYcf6f0v7D3YjWmmNuTyXeOMU8UtdUA+eBNvOdcFdcGI6LglFCbAd3FaLoGEH12fZvlycq7MrsQFwi26WgZ+on/CeRf3ZcnyoGsgb4C+lBYnR3D09fMLckvRXdEaAaQAULUTeXMufXzmfiBz8BWG/sbn5qFaOoN0/BwtGgTPBdcHYcyMTQtDXs6AGQ8L/X0OzMnU0uF3I6VNlTEBqZDchOcYnLU6Ony3fyf2X/Do9Eovf7YHAtIYvzrx8YcMvUUk8q/hQtfeqNuy1J2o4J9Hoc6OhTSKLWdQaVfXHn//EHMNOJu9OPtcmGHgSW3NU5GUp/koh7vz3VpIlbq6uj9qvxlrp5GEV4TEPLpwhrj21UE7NFW6TurTKmmdRiKnXrmEjnUqDqcXlPi65Aurs3zMO29NWiuP9dmFM6sY6bksLH1kInm2qKL33SyGF7v3FCloGCt6/JJl2e4j/zxKehkbYSiCHcy0flQ=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB2860.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230022)(376002)(136003)(346002)(39860400002)(366004)(396003)(451199015)(2906002)(86362001)(76116006)(66446008)(8676002)(66476007)(64756008)(66946007)(91956017)(6512007)(4326008)(186003)(26005)(478600001)(41300700001)(33656002)(71200400001)(2616005)(53546011)(6916009)(6506007)(54906003)(316002)(122000001)(38070700005)(38100700002)(8936002)(5660300002)(6486002)(44832011)(66556008)(83380400001)(36756003)(45980500001);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?SFpMZEJXWTlBUnJlWnpWM0RlTm92azJGVlVGT2pRbThNRlNWaVZtVExGNndN?=
 =?utf-8?B?dXpiaERkME1EbWxFcEIvLzh0TDZhTkl1eW83K3p4UVZMWEZMc3BSSlZtUnFn?=
 =?utf-8?B?bStvVHA3TVlLQnZtN1k1WW1kVTVKN3hCUXBXZk1ZTlJZdTlIMXQ5NVhrVG9y?=
 =?utf-8?B?R01mK1VJZFFIRXJyY3I4YmR2ZE9wMDJkZEdyWFNYNmdidmRFYVRFZE9pd3N6?=
 =?utf-8?B?ekxCUThBeEMzKzd0YWZJMGpkblowaU9CMll2alRZOUFzM2dENGtsTGJ0ZnhX?=
 =?utf-8?B?RUJqbEQyZVUzdnFpRVJGeW9oK3RLajBqSjB3a3NKVUwwUWtNY01pbEZNR1dO?=
 =?utf-8?B?T1JudkpRT0JhU29pZHM2bkdiMVFHdGVDRkVmekZVTWlBQmhJWXhNSFlnL3hU?=
 =?utf-8?B?bjNzTGZ5eDF6RGRmcG5DSmlKU2FnSGZkL2p2dUJ2enJyb0NDM3o4SEtHZnNa?=
 =?utf-8?B?RDhLWkhJclEyU0pQSWNBNTdNT1E1MkFrTkc5eXZYeWRaMGtsemhaYlNPQVUx?=
 =?utf-8?B?VnNFNm5SZkp3SllVcXlSUjEvMVNWcWRMZGFhY0hWVFRnajZzTWJBTlRXRm1n?=
 =?utf-8?B?VHY2SnpXNWtxYWdQNHM5aHV3b2NzTTQ2eUt4ejlEb3JEQjdIZG10bXE5cldN?=
 =?utf-8?B?MDRuaDhCMEhGZ2hkSjJZellGVjFKTDNvdmRPOVZJNDVxM21YOGs1Rm5RM2Rp?=
 =?utf-8?B?emdYWDloSVUxaUQ1NlB0MVNaTGxNY0xrY3BRenYzSldTWVZTSTIzUEhXZThQ?=
 =?utf-8?B?NzA0Z2d4UTFuR2JraUVzV0NDRTU2N3hZYW1nZW56SFJob2h3RDN6RE5ud3hO?=
 =?utf-8?B?NWFKVGIyL3BRZmt4UU0rcFNFeWlYSkdianV0WkN0SFpXM2Y2aUZ6K0M1VVU1?=
 =?utf-8?B?Zk1xMGM2dmlNVDlNQytwRkw5dDhOUFhuYWM5UnRPUFhYREw1dnFNWTJtNklJ?=
 =?utf-8?B?Mm5zK3pPWGJEWlZkWFA3Q1VrckdFS3dHMnVQcU9wWHBXYzBuYU9UejQzbjc4?=
 =?utf-8?B?Q2d2N2VFUENNNXFPdWJGWXdqZ3I4bEFvNzkzUk9UeUZlWDV4eG1zazc2MU9x?=
 =?utf-8?B?THpNOGg2cDJ5NlU3NDJNREUrdEJ0NGljZmpOa1hqemF6Ly9DYlhYNEtSbHdl?=
 =?utf-8?B?L1d1M1BIQ3l4M3JuWUFRTm5jYzQwYU55dzgyeHljazlGdDAzNkl6R0oybUJ3?=
 =?utf-8?B?ZkVDL3FHcUU2eE01a25MQWMwd2xDcnI0YktlRjVKYldvVXR5Z0VzNnVBUW9I?=
 =?utf-8?B?d1RNZXl4WmhsZWZkUHlYWEdrNFMxbVA5M0R3Ti9HK3gwclFtVXhzemEvZHJH?=
 =?utf-8?B?T0sxZXF6Z2t4YU00MUJTRUI5RjJGOVpLL1RPU3ZiV3V1WW5iL0VSRW9JQmlp?=
 =?utf-8?B?ZllUTkVjbUxMWVJRbUkyYkcvZjNwSDFjVTkyMjd0SE1ncTJRUHVma285Yk9F?=
 =?utf-8?B?N1QxK3hoeFExTkpIbHRTRmNrMmlieVFibHdlWCtpSnJzVStwT2RaSTBqc0pL?=
 =?utf-8?B?NGpyazRsUkIyUm83Z2JiVnNKYnVkekpWYUxwV1dYdWdSY3BISHRVdzFPUXdL?=
 =?utf-8?B?YjJXb0dNOFhnU2draG9lektHMGEvcCtwNFU3R0tTVi9NREFGR2ZDOUd1ZFB2?=
 =?utf-8?B?WXBaNUJlRnR3YzA3N21wcEFMeElqQ0F4MEtvVVgrZHlxdUhOeitqQnZKVVh2?=
 =?utf-8?B?TW1lR3l5T0NKOXVSOWVYVmVMSjBHOUh4eTFlcU9ySENKa0dPSitUTS9Bemlm?=
 =?utf-8?B?V0IvSkNOcERGWkJjdnArSjgxM1ZaZEVUeHA2L2M0NklOWi8zTlJQeE9oNkVC?=
 =?utf-8?B?VWNDNDNkZEJ0Z3V1QXk0eFh0YU5wNGUyT21GZkZrZGR5SndIZlVDYld6a1pK?=
 =?utf-8?B?a01VYk01ZDh3R3JQeExGOFcrZ1JCZldLRy9MdGtMZk5PRDZnamIrMjNNeWlM?=
 =?utf-8?B?QUdlUzJjV0pGYlIwQnBNZFdxd0pmeUlVbk1JYmpVN2dqaFYvU1ljNXZ4OXpW?=
 =?utf-8?B?UGVNeGt0YVRCZFZnVTIzKzVzSzZSRjMrZmZlZE1GdFU2My9ZMTJES1pobGdm?=
 =?utf-8?B?RlRVajNTS2U5WWwzbWIzb0FOY3N0enB2eW00ekw3SEZjVFl1WmlETTBWbW5M?=
 =?utf-8?B?UUVoQlpDTWRYbER1RmhYL0JsUC9IYzdJZ25QcDZLbjhNL2ZaclNEUi8vWUxl?=
 =?utf-8?B?RkE9PQ==?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <834418A3CF97274EAA8AA0E17AABF1B7@namprd10.prod.outlook.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB2860.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e7478db1-db62-4a96-0321-08dae19d01b0
X-MS-Exchange-CrossTenant-originalarrivaltime: 19 Dec 2022 08:42:48.0305 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: yQag4PDa5kDQvjfo4yeqoV9bdXTKw0UIfKE2zesrBDUEV5BJ4A60sQZcAm8ZGwd75BM34XaFGy7JdiZcm+QbCQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR10MB6809
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.205,Aquarius:18.0.923,Hydra:6.0.545,FMLib:17.11.122.1
 definitions=2022-12-18_13,2022-12-15_02,2022-06-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 bulkscore=0 mlxscore=0
 adultscore=0 phishscore=0 suspectscore=0 spamscore=0 mlxlogscore=999
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2212070000
 definitions=main-2212190076
X-Proofpoint-GUID: Cefp15AUlL18FWRSPok1KWH0BjYePwLY
X-Proofpoint-ORIG-GUID: Cefp15AUlL18FWRSPok1KWH0BjYePwLY
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=lidong.chen@oracle.com; helo=mx0a-00069f02.pphosted.com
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
X-List-Received-Date: Mon, 19 Dec 2022 08:43:01 -0000

DQoNCj4gT24gRGVjIDE1LCAyMDIyLCBhdCAxMDowOCBBTSwgVGhvbWFzIFNjaG1pdHQgPHNjZGJh
Y2t1cEBnbXgubmV0PiB3cm90ZToNCj4gDQo+IEhpLA0KPiANCj4gT24gV2VkLCAxNCBEZWMgMjAy
MiAxODo1NTowNCArMDAwMCBMaWRvbmcgQ2hlbiA8bGlkb25nLmNoZW5Ab3JhY2xlLmNvbT4gd3Jv
dGU6DQo+PiBBZGRlZCBhIGNoZWNrIGZvciB0aGUgU1AgZW50cnkgZGF0YSBib3VuZGFyeSBiZWZv
cmUgcmVhZGluZyBpdC4NCj4+IA0KPj4gU2lnbmVkLW9mZi1ieTogTGlkb25nIENoZW4gPGxpZG9u
Zy5jaGVuQG9yYWNsZS5jb20+DQo+PiAtLS0NCj4+IGdydWItY29yZS9mcy9pc285NjYwLmMgfCAx
NiArKysrKysrKysrKysrKy0tDQo+PiAxIGZpbGUgY2hhbmdlZCwgMTQgaW5zZXJ0aW9ucygrKSwg
MiBkZWxldGlvbnMoLSkNCj4+IA0KPj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9mcy9pc285NjYw
LmMgYi9ncnViLWNvcmUvZnMvaXNvOTY2MC5jDQo+PiBpbmRleCA5MTcwZmE4MjAuLjY3YWE4NDUx
YyAxMDA2NDQNCj4+IC0tLSBhL2dydWItY29yZS9mcy9pc285NjYwLmMNCj4+ICsrKyBiL2dydWIt
Y29yZS9mcy9pc285NjYwLmMNCj4+IEBAIC00MDgsNiArNDA4LDkgQEAgc2V0X3JvY2tyaWRnZSAo
c3RydWN0IGdydWJfaXNvOTY2MF9kYXRhICpkYXRhKQ0KPj4gICBpZiAoIXN1YV9zaXplKQ0KPj4g
ICAgIHJldHVybiBHUlVCX0VSUl9OT05FOw0KPj4gDQo+PiArICBpZiAoc3VhX3NpemUgPCBHUlVC
X0lTTzk2NjBfU1VTUF9IRUFERVJfU1opDQo+IA0KPiBBcyBtZW50aW9uZWQgaW4gbXkgcmV2aWV3
IG9mIHBhdGNoIFsyLzRdLCBHUlVCX0lTTzk2NjBfU1VTUF9IRUFERVJfU1ogc2hvdWxkDQo+IGJl
IGRlZmluZWQgYXMgNCwgcmF0aGVyIHRoYW4gYXMgNS4gRWxzZSBlbnRyeSBSRSBjb3VsZCB0cmln
Z2VyIHRoaXMgZXJyb3I6DQo+IA0KPj4gKyAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJf
QkFEX0ZTLCAiaW52YWxpZCByb2NrIHJpZGdlIGVudHJ5IHNpemUiKTsNCj4+ICsNCj4+ICAgc3Vh
ID0gZ3J1Yl9tYWxsb2MgKHN1YV9zaXplKTsNCj4+ICAgaWYgKCEgc3VhKQ0KPj4gICAgIHJldHVy
biBncnViX2Vycm5vOw0KPj4gQEAgLTQzNCw4ICs0MzcsMTcgQEAgc2V0X3JvY2tyaWRnZSAoc3Ry
dWN0IGdydWJfaXNvOTY2MF9kYXRhICpkYXRhKQ0KPj4gICAgICAgcm9vdG5vZGUuaGF2ZV9zeW1s
aW5rID0gMDsNCj4+ICAgICAgIHJvb3Rub2RlLmRpcmVudHNbMF0gPSBkYXRhLT52b2xkZXNjLnJv
b3RkaXI7DQo+PiANCj4+IC0gICAgICAvKiBUaGUgMm5kIGRhdGEgYnl0ZSBzdG9yZWQgaG93IG1h
bnkgYnl0ZXMgYXJlIHNraXBwZWQgZXZlcnkgdGltZQ0KPj4gLQkgdG8gZ2V0IHRvIHRoZSBTVUEg
KFN5c3RlbSBVc2FnZSBBcmVhKS4gICovDQo+PiArICAgICAgLyoNCj4+ICsgICAgICAgKiBUaGUg
Mm5kIGRhdGEgYnl0ZSBzdG9yZWQgaG93IG1hbnkgYnl0ZXMgYXJlIHNraXBwZWQgZXZlcnkgdGlt
ZQ0KPj4gKyAgICAgICAqIHRvIGdldCB0byB0aGUgU1VBIChTeXN0ZW0gVXNhZ2UgQXJlYSkuDQo+
PiArICAgICAgICovDQo+PiArICAgICAgaWYgKHN1YV9zaXplIDwgR1JVQl9JU085NjYwX1NVU1Bf
SEVBREVSX1NaICsgMiB8fA0KPj4gKwkgIGVudHJ5LT5sZW4gPCBHUlVCX0lTTzk2NjBfU1VTUF9I
RUFERVJfU1ogKyAyKQ0KPiANCj4gVGhpcyBpbnRlcnByZXRzIGFuIFNQIGVudHJ5LCB3aGljaCBp
cyBzcGVjaWZpZWQgdG8gaGF2ZSA3IGJ5dGVzLg0KPiBTbyBpZiBHUlVCX0lTTzk2NjBfU1VTUF9I
RUFERVJfU1ogZ2V0cyBjb3JyZWN0ZWQgdG8gNCwgdGhlbiB0aGUgc2l6ZSBkZW1hbmQNCj4gd2ls
bCBoYXZlIHRvIGJlIChHUlVCX0lTTzk2NjBfU1VTUF9IRUFERVJfU1ogKyAzKS4NCj4gDQo+IExp
a2Ugd2l0aCB0aGUgTk0gaW50ZXJwcmV0YXRpb24gaSB3b3VsZCByYXRoZXIgcHJlZmVyIGEgcGxh
aW4gIjciLCBtYXliZSB3aXRoDQo+IGEgY29tbWVudCB3aGljaCBzYXlzIHRoYXQgdGhpcyBpcyB0
aGUgZml4ZWQgc2l6ZSBvZiBTUCAodmVyc2lvbiAxKS4NCj4gDQo+IA0KPj4gKwl7DQo+PiArCSAg
Z3J1Yl9mcmVlIChzdWEpOw0KPj4gKwkgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9CQURf
RlMsICJjb3JydXB0ZWQgcm9jayByaWRnZSBlbnRyeSIpOw0KPj4gKwl9DQo+PiArDQo+PiAgICAg
ICBkYXRhLT5zdXNwX3NraXAgPSBlbnRyeS0+ZGF0YVsyXTsNCj4+ICAgICAgIGVudHJ5ID0gKHN0
cnVjdCBncnViX2lzbzk2NjBfc3VzcF9lbnRyeSAqKSAoKGNoYXIgKikgZW50cnkgKyBlbnRyeS0+
bGVuKTsNCj4+IA0KPj4gLS0NCj4+IDIuMzUuMQ0KPj4gDQo+IA0KPiBSZXZpZXdlZC1ieTogVGhv
bWFzIFNjaG1pdHQgPHNjZGJhY2t1cEBnbXgubmV0Pg0KPiANCj4gQnV0IHRoZSBleHByZXNzaW9u
IChHUlVCX0lTTzk2NjBfU1VTUF9IRUFERVJfU1ogKyAyKSB3aWxsIG5lZWQgY29ycmVjdGlvbiBp
Zg0KPiBteSB3aXNoIGZvcg0KPiAgI2RlZmluZSBHUlVCX0lTTzk2NjBfU1VTUF9IRUFERVJfU1og
NA0KPiBnZXRzIGZ1bGZpbGxlZC4gQXMgc2FpZCwgaSdkIHByZWZlciBhIHBsYWluICI3Ii4NCj4g
DQoNCk9rLCBJIHdpbGwgY2hhbmdlIGl0IHRvIGEgcGxhaW4g4oCYN+KAmSBhbmQgYWRkIGEgY29t
bWVudCBmb3IgaXQuDQoNClRoYW5rcywNCkxpZG9uZw0KDQo+IA0KPiBIYXZlIGEgbmljZSBkYXkg
OikNCj4gDQo+IFRob21hcw0KPiANCg0K

