Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p7BBP-0005ev-7H
	for mharc-grub-devel@gnu.org; Mon, 19 Dec 2022 03:07:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1p7BBK-0005e5-TT
 for grub-devel@gnu.org; Mon, 19 Dec 2022 03:07:31 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1p7BBI-0001BC-AV
 for grub-devel@gnu.org; Mon, 19 Dec 2022 03:07:30 -0500
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 2BIMvZ8d006103; Mon, 19 Dec 2022 08:07:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : references : in-reply-to : content-type :
 content-id : content-transfer-encoding : mime-version; s=corp-2022-7-12;
 bh=hk1BAXkd6qs4MtKDeyyLMnTECfSK+VaBO/WzmCdU1FI=;
 b=XEFqRnKhcj6UeANmxAu0uJCXlFvj5pHjYgvMmfwsQ/yA+fwwap0u4d9siaN2E0gojabA
 YiS2Uhlo3ZzDnMkKXxYpvNol9Jx1LPkVXrlg2om+74eg/NL25UfTW6RFUzskm/K6NnBE
 vZBeg5TxVbfTmHjGDWolari44bgP8dl/UlPRTl1NzOqalh28yP2SIfUPq5YFEZ7paxl7
 f82FoP5LV+DYDeJtj+ISUwBa6vMxDHgzEb9ziHFE3+8TZ6GGZpkxrEHkriMHuB5p7KhA
 yLsY1SdUw2Wy+vYnzgUXERfmUyazvDW4jbonoASfixKOLI9ne8mNiqV6AZA3xD/UoXaX mA== 
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3mh6tqt99b-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 19 Dec 2022 08:07:19 +0000
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 2BJ5Z8FY006832; Mon, 19 Dec 2022 08:07:17 GMT
Received: from nam12-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam12lp2169.outbound.protection.outlook.com [104.47.59.169])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3mh479fs0q-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 19 Dec 2022 08:07:17 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=GsfihCDDWu2/jNImauyhauXe9jbf2eqEatGLeaOqNaR0b4u1gfh7uPN4g4XZiqI7dXL/ZtJtk77u+8gygBfqD09WWvdp8VD8j3Fe7roJCe4POkQ8lSqbKfKd2i778vTqcenU3+TvVtaYCBQ9i4nh1NIBkXMBCs4PXH9pnLOC1UVw8Sj2IxOpn8oY6N/GQUqpTSY0HJUzrvbfRUs4/T6gKhljDe9Z8JPEjuZ6PSDPBb37Fnq513DO2XJucc+EJVdQ3BwsY1i0CWQjTM7K0hhugmXr5ePcMbyub4WAXsBdQK76KJjR4EeFY+lo1eYUi2tDmUSsaLA9RPfJ0NBP0wClPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hk1BAXkd6qs4MtKDeyyLMnTECfSK+VaBO/WzmCdU1FI=;
 b=E58jWNCMPrZjHmmwkpcHiz1meM0B9WLL6rld3Bmz5u3nlF3i39gI1X3r3mfUVab94qffm8uXPajR/v54s8BhGiT8Pp7Z9Og2paEQWSvlpypuL97RZBtnXKasci67J2bKWm/zdFlxVj9hbfYo/TqezNN2sQdBtnMWYaPB1oKnHAtFE8V3kv6ihknjtvNK6NBDsG8ivvDasi0R+MMER4vtDD6owJceFNTq2tktQJIp8WkV/OFNP0JHdA23SBiDT+DkcDl+2EN9VqAU2lHwPf0CLkKLDQ8r4panJdQqaap8D+DIDkRTVr5HM7IL6Uf11HsN3RCIYNcV96taYQlWmoij/Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hk1BAXkd6qs4MtKDeyyLMnTECfSK+VaBO/WzmCdU1FI=;
 b=pwbxHdCmu7jydEclJWX/W+l+9FK8iV5Fh8iaX+Z9wYLYi3VgaJ4TXSNA7QR1DpmABxK96mA7pJexVa4QevXoo0oVrGEOl4st2TZRtG02Inayl7+NZyiJE1mh2wijZLL2otRukyGZrK21+KK3NRnNY/iq5FP43VKfv9Px6HORQns=
Received: from DM6PR10MB2860.namprd10.prod.outlook.com (2603:10b6:5:66::32) by
 PH8PR10MB6388.namprd10.prod.outlook.com (2603:10b6:510:1c3::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5924.16; Mon, 19 Dec
 2022 08:07:14 +0000
Received: from DM6PR10MB2860.namprd10.prod.outlook.com
 ([fe80::7a47:7bf2:e578:dce8]) by DM6PR10MB2860.namprd10.prod.outlook.com
 ([fe80::7a47:7bf2:e578:dce8%5]) with mapi id 15.20.5924.015; Mon, 19 Dec 2022
 08:07:14 +0000
From: Lidong Chen <lidong.chen@oracle.com>
To: Thomas Schmitt <scdbackup@gmx.net>
CC: "grub-devel@gnu.org" <grub-devel@gnu.org>, "fengtao40@huawei.com"
 <fengtao40@huawei.com>, "yanan@huawei.com" <yanan@huawei.com>, Daniel Kiper
 <daniel.kiper@oracle.com>,
 "lichenca2005@gmail.com" <lichenca2005@gmail.com>
Subject: Re: [PATCH 0/4] fs/iso9660: Fix out-of-bounds read
Thread-Topic: [PATCH 0/4] fs/iso9660: Fix out-of-bounds read
Thread-Index: AQHZD+0rbwemrrdZEEKfFXIa0I9sDK5t6jKAgAb3vwA=
Date: Mon, 19 Dec 2022 08:07:14 +0000
Message-ID: <FEC495BB-8104-4AFF-AFFF-42609B157EB8@ORACLE.COM>
References: <cover.1671042887.git.lidong.chen@oracle.com>
 <21224390031459650913@scdbackup.webframe.org>
In-Reply-To: <21224390031459650913@scdbackup.webframe.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-mailer: Apple Mail (2.3696.120.41.1.1)
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM6PR10MB2860:EE_|PH8PR10MB6388:EE_
x-ms-office365-filtering-correlation-id: 15dd9406-ef77-43fa-6541-08dae19809c8
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: APNcH4ZtLRu7Cm1U9x0imYL7JBcWEGMbwWHFw0g3QSTzdoIl/x9XuZGITDX429bo2KfEFa8QZ/IWZu7fj6Z9V/w5rveKj3QqL0lEqIj6Ma4pPu0S77jCJhIE1lga+dDj5w+C6/dT8bWagOzsYcvNY4Hc07p+hcZKetyPgdKFiXV/diKCVWY86uJlnykykmRWc1AkuPvD+i3ua/71IfDDF4QjSYowh4+wJHd7uwxq6n/tuXislDPVEeV2+bueW5bz6CuITqp/7fBRY7D2Hr9K9Utr3+wyHr3e2Q27lNK7dhT8tyRp2A8lT84SfdmqNP5paXohcj0O+ENZkrcVcSAstbjMEwjVIynEPxJKu5O6nNVa9J6hnSLvJGb755/N1lZCteQM1NEZBCMu1+Xw8dmWpCkv8JqfPWhQKclciDY6A/1EvxVRjj5JfzkUaRa+DRNkILPUTQu2U+uxbOOEG6+kBtTMYvttL4BB52HV9D2qmTp2cMUTrlhgWYQ9Z5XeyY+EGbuJnbmJvgddPrEfJvX5maVbBkfthlxpW5l4Kh2bqyg2UIqSkw55j5anruRP14fQ6kDWd2UY+KAtLZaWkDfwbXgbBYsbhw2QjM8mvWE0IZGWqH6F9Ti/ZGy/HMsw/06Vd/7jViUYRuLZW8UveYJueyt2eZnyNqFLEsV2aKeG1sEIjWzX/s2k/4yQ65odEepilCcFkyxsHInku7WVi9dPQtIejI3LaMGC9STvnxgmD7U=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB2860.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230022)(376002)(39860400002)(346002)(366004)(136003)(396003)(451199015)(8676002)(4326008)(41300700001)(122000001)(38070700005)(6486002)(36756003)(38100700002)(83380400001)(5660300002)(8936002)(44832011)(2906002)(6506007)(53546011)(478600001)(33656002)(316002)(54906003)(6916009)(91956017)(76116006)(66446008)(66946007)(66556008)(66476007)(64756008)(26005)(2616005)(86362001)(6512007)(186003)(71200400001)(45980500001);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?VjlKT0pSaXVzdUpKWGMyNkhaTEQva0Q4VEo3a2w2aDJWWU9oeEpwQSs4T3RU?=
 =?utf-8?B?RXZqTWxMcG5hTWZCSmxNUis0N2x5a3JDdnZKRndEdjVtODU2WVcrUU5WWFoz?=
 =?utf-8?B?RjNHamNnUDVNNkFnR09DaWU0UDdpVnhPa3lzemhTNzZUYWpudnNFRDZObGsv?=
 =?utf-8?B?d1l1aVJkNHVpcktzNUlzTytHYWtaOEtRU1N1eUIxSm9FRnRyT01IUm84ZlBE?=
 =?utf-8?B?WVNQN0xjd2h6dDZTek56b0I4bXV1bzlhdDYyWTJrZEhsYjg4bHlrb2w4Tncy?=
 =?utf-8?B?Wm9yKzQ0cEZFWE5XZ2pXN2FaZkR5TndQb2xPRmtWbWNzRHRaaUpiQ1NQMFFD?=
 =?utf-8?B?T1JKZ3NBTE1wc21kdWx0K3dZbzJmN2tadVA2YnRrdXMzUmEzRWdFZGdhNnNh?=
 =?utf-8?B?dmFUZ2FSU1dtUnV1Z0xtV3ZZOGpUNEZCOVFIWlRPYWFsa2JNNVNiNVFWQk1E?=
 =?utf-8?B?Ky9LQjVhVUVYdnFEelRtUE9xa282SHVBUExITFVzdGdWdXp0WlhsWllDSC9a?=
 =?utf-8?B?NW12RTZaYnAzRFlTSElLQityYWExQU92WVJiUnJORGRyczAwYnZZNnVMSk90?=
 =?utf-8?B?aldKNnZjR3RYN25BUjZCNmdiNE1hTUpPU2tWOWNSbkxNQmYrMXBXZWE3RVl3?=
 =?utf-8?B?YkNXcWVUbnp2VFpOQ2gxUHcyVGh0YmxHOEhGWFdMMmlPUVlxYzVueGZFdmdP?=
 =?utf-8?B?WWp5RDlza1hLZVhsM243b0JqaHNST3FBMVd4dTVkald4TlF1VUdXQ3c3a3RU?=
 =?utf-8?B?ajRvYlhZUVBiNC9DRUp1MjNvSVprQ3FwTEd3Z1E0T1E5c2E4azZ6c2R0YVNh?=
 =?utf-8?B?cEl5cHUxL0NxMTM3K0U3VkUvb0ZCZG5jK3Y0cXFXbS9BTU5ZN0U0VThVbnB4?=
 =?utf-8?B?NzU3c2hVL0p6M0dmM2lDTktNRENhWjJYVVFYVjBkUTloR0hNSTRtdGJSZWhQ?=
 =?utf-8?B?RWpRWmdjVFFWZStzb2k0TjV0REI3Qk5DcVlpZzAxSmJHMEx2RW1VSzVGL3ps?=
 =?utf-8?B?UVg2cEVnNUp3cnBReXZkODdZZ1ZTcU5kWXdTTVd1dUJBZnlBYzlISUhDY0Z3?=
 =?utf-8?B?TjJaZ1pSbG9EOElETDg2SnBUQnNhU2xqTkFtZDNEdVc3QzJRTmtaTWpjK2tp?=
 =?utf-8?B?VUl5NlFJSEpGMVJPQndyazNKLzJXZjY3cDcreFlzSUh5THBhcUZYWDc2QTNV?=
 =?utf-8?B?OHMvRmo1Q0U2aTNEVVZXT1JtMzI3SVgwaU5jeUtNWGs1eHJWY2l3SU5QREgz?=
 =?utf-8?B?c0VoajdndVhxcDZ6eis5OWhlVmJpNGJFYUdUTmpnd2FpQTlVeEc3SHBwc1pP?=
 =?utf-8?B?M0ExNHYvZENHNDlUaVdQaEZjbk9RN3p6dUVJWkRBZWZnT25aZnJoNHkvN203?=
 =?utf-8?B?dlpjY09tdHlra3laaVNlbU1vYXJSYjdRUDB1M25velI3d2NpMHppZGhQTWtX?=
 =?utf-8?B?SXY4UFNyNmNHNkRIbERBNTROZG1lbkg4OHBGZ09VajNueVk0TlZFQkszTlRL?=
 =?utf-8?B?VGJXdVZDUnIzWThqMzh3NnNsbDgzMFRpWnhNTlVqUmFDNkNOWEVWeXQrUEd3?=
 =?utf-8?B?czZMUHp3SEcxbEtCcXFycjZpbVZLK0RMZk4zRWl4OGRWR25WTHZuWXZHYXNs?=
 =?utf-8?B?aXpEdm9lVmUrMHE1Tk83YnZXZHNGbDBnczZ5MEt0QnZ3dUE3NVBTc1lhbDcv?=
 =?utf-8?B?K0YweVBoSVM5TjVwMzRZUEx0NEtkdERuRjd4Ymh3emhYd3RaTmVjb2l6TGVS?=
 =?utf-8?B?SDRQUkNRcE52cW1UNFd3dVB3V0tabnJOVThXbmFreWl4dlF2OTRBSW9MNm5P?=
 =?utf-8?B?WmhYRVo3aVJWd05lS0cvQ3RVNmRRazZUSmljQS9UTkVJZWxMSyt2U0ZXWC9m?=
 =?utf-8?B?bFlDSzVGZjJGbFROZDB1aUgxc1dQNlFoYkd3bGNBYWhtMmVwRUZBTTRnU2o5?=
 =?utf-8?B?dFkva2EreVUxY1VOOFBkMldrd1BLRU9oazU0WGoyWktCcVQzbjgydkt6bUlH?=
 =?utf-8?B?bG1jV3pvc1dHbUVvakFVOTh6NndxWFo2R3JJdk90YWdseloxSnhNVEFXSTQ3?=
 =?utf-8?B?eXZhTWJCTDREaGdMRFd6TFJybFBadG9EYnhvSlUrdkZnY3Q5SGFsUjByaTVt?=
 =?utf-8?B?YUVGeDhBZmNRNmhaZjFmbXk5WGw2VTBQRnBoMVVUSkVqNkQ4QU5ZRkEzcXBn?=
 =?utf-8?B?bkE9PQ==?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <521C911B57EF5C49930A28B9B6BED044@namprd10.prod.outlook.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB2860.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 15dd9406-ef77-43fa-6541-08dae19809c8
X-MS-Exchange-CrossTenant-originalarrivaltime: 19 Dec 2022 08:07:14.1440 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: BJzXcy2SkfNAVWrkATlAfyqRY3LMbsnk6hGtJWwv5otulAo2k4BwqmgATmALh3NxZUg7UA8pvFOnn3BM5owssg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR10MB6388
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.205,Aquarius:18.0.923,Hydra:6.0.545,FMLib:17.11.122.1
 definitions=2022-12-18_13,2022-12-15_02,2022-06-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 adultscore=0 phishscore=0
 mlxlogscore=533 bulkscore=0 malwarescore=0 suspectscore=0 mlxscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2212070000
 definitions=main-2212190070
X-Proofpoint-GUID: gUXmrh17U2Dlg0bMe5Lz9Y9zMTIUMCGT
X-Proofpoint-ORIG-GUID: gUXmrh17U2Dlg0bMe5Lz9Y9zMTIUMCGT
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
X-List-Received-Date: Mon, 19 Dec 2022 08:07:31 -0000

DQoNCj4gT24gRGVjIDE0LCAyMDIyLCBhdCAxOjQyIFBNLCBUaG9tYXMgU2NobWl0dCA8c2NkYmFj
a3VwQGdteC5uZXQ+IHdyb3RlOg0KPiANCj4gSGksDQo+IA0KPiBpIHdpbGwgcmV2aWV3IHRoZSBw
YXRjaGVzIGhvcGVmdWxseSB0b21vcnJvdy4NCj4gDQo+IEJ1dCBpbiBbUEFUQ0ggMi80XSBhbmQg
WzQvNF0gaSBzdHVtYmxlIG92ZXIgdGhlIHN0YXRlbWVudCB0aGF0IGEgU1VTUA0KPiBlbnRyeSBo
YXMgNSBieXRlcyBvZiBzaXplLiAgVGhpcyBpcyBub3QgdHJ1ZS4gVGhlIG1pbmltdW0gc2l6ZSBp
cyA0Lg0KPiBJbiBTVVNQIHRoZXJlIGFyZSAiUGFkZGluZyIgUEQgKGlmIGl0cyBieXRlIExFTl9Q
RCBpcyAwKSBhbmQgIlN0b3AiIFNULA0KPiB3aGljaCBoYXZlIDQgYnl0ZXMuIEluIFJSSVAgdGhl
cmUgaXMgIlJlbG9jYXRlZCIgUkUuDQo+IE90aGVyIFNVU1AtY29tcGxpYW50IHByb3RvY29scyBj
b3VsZCBkZWZpbmUgNC1ieXRlIGVudHJpZXMsIHRvby4NCg0KVGhhbmsgeW91IGZvciB0aGUgY2xh
cmlmaWNhdGlvbiBhYm91dCB0aGUgU1VTUCBlbnRyeSBzaXplLiBJIHdhcyBjb25mdXNlZCB3aXRo
IOKAmU5N4oCZIGVudHJ5Lg0KSSB3aWxsIGZpeCBpdC4NCg0KPiANCj4gSSB3aWxsIGhhdmUgdG8g
YW5hbHl6ZSB0aGUgcGF0Y2hlcyB3aGV0aGVyIHRoZSBhc3N1bXB0aW9uIG9mIDUgYnl0ZXMNCj4g
bWluaW11bSBjYW4gY2F1c2UgcmVhbCBoYXJtLg0KPiANCj4gQnV0IGkgc2VlIGF0IGxlYXN0IHR3
byBpbmFwcHJvcHJpYXRlIGFwcGxpY2F0aW9ucyBvZiB0aGUgbWluaW11bSBzaXplOg0KPiANCj4g
SW4gWzIvNF0gYSBSUklQIE5NIGVudHJ5IGlzIHByb2Nlc3NlZDoNCj4gIC0gICAgICAgICBjc2l6
ZSA9IGVudHJ5LT5sZW4gLSA1Ow0KPiAgKyAgICAgICAgIGNzaXplID0gZW50cnktPmxlbiAtIEdS
VUJfSVNPOTY2MF9TVVNQX0hFQURFUl9TWjsNCj4gVGhlIG51bWJlciA1IGlzIG1lYW50IHRvIHNr
aXAgb3ZlciB0aGUgNCBieXRlcyBvZiBTVVNQIGhlYWRlciBhbmQgdGhlIG9uZQ0KPiBieXRlIG9m
ICJGTEFHUyIgdG8gcmVhY2ggdG8gdGhlICJOQU1FIENPTlRFTlQiIGJ5dGVzLiBUaGlzIGlzIHNw
ZWNpZmljIHRvDQo+IE5NICh2ZXJzaW9uIDEsIHRvIGJlIGV4YWN0aW5nKSwgbm90IHRvIFNVU1Ag
aW4gZ2VuZXJhbC4NCj4gSSBwcm9wb3NlIHRvIGxlYXZlIHRoZSA1IGFzIGlzLg0KDQpJIHdpbGwg
cmV2ZXJ0IHRoaXMgY2hhbmdlIGFuZCByZXN0b3JlIHRoZSBwbGFpbiA1IGFzIGl0IGlzLg0KDQpU
aGFua3MsDQpMaWRvbmcNCg0KPiANCj4gSW4gWzQvNF0gYSBSUklQIFNMIGVudHJ5IGlzIHByb2Nl
c3NlZDoNCj4gLSAgICAgIC8qIFRoZSBzeW1saW5rIGlzIG5vdCBzdG9yZWQgYXMgYSBQT1NJWCBz
eW1saW5rLCB0cmFuc2xhdGUgaXQuICAqLw0KPiAtICAgICAgd2hpbGUgKHBvcyArIHNpemVvZiAo
KmVudHJ5KSA8IGVudHJ5LT5sZW4pDQo+ICsgICAgICAvKiBUaGUgc3ltbGluayBpcyBub3Qgc3Rv
cmVkIGFzIGEgUE9TSVggc3ltbGluaywgdHJhbnNsYXRlIGl0LiAqLw0KPiArICAgICAgd2hpbGUg
KChwb3MgKyBHUlVCX0lTTzk2NjBfU1VTUF9IRUFERVJfU1opIDwgZW50cnktPmxlbikNCj4gQXQg
bGVhc3QgaW4gYSBxdWljayB0ZXN0IGluIEdOVS9MaW51eCB1c2Vyc3BhY2UNCj4gIHN0cnVjdCBn
cnViX2lzbzk2NjBfc3VzcF9lbnRyeSB7DQo+ICAgIHVpbnQ4X3Qgc2lnWzJdOw0KPiAgICB1aW50
OF90IGxlbjsNCj4gICAgdWludDhfdCB2ZXJzaW9uOw0KPiAgICB1aW50OF90IGRhdGFbMF07DQo+
ICB9Ow0KPiBoYXMgc2l6ZW9mIDQsIG5vdCA1Lg0KPiBTbyBpIHNlZSB0aGUgcmlzayB0aGF0IHRo
aXMgY2hhbmdlIGFsdGVycyBwcm9ncmFtIGJlaGF2aW9yIGluIHNpdHVhdGlvbnMNCj4gd2hlcmUg
d2UgZG9uJ3QgcGVyY2VpdmUgYSBwcm9ibGVtIHlldC4NCj4gDQo+IEl0IGlzIHRvbyBsYXRlIGlu
IHRoZSBldmVuaW5nIHRvIGFuYWx5emUgd2hhdCBzaXplb2YoKmVudHJ5KSBoYXMgdG8gZG8NCj4g
d2l0aCByZWFkaW5nIHRoZSBjb21wb25lbnQgcmVjb3JkcyBvZiBTTC4gVGhlIGNvbXBvbmVudCBy
ZWNvcmRzIGFyZSB0aGUNCj4gY29tcG9uZW50cyBvZiB0aGUgbGluayB0YXJnZXQgcGF0aCB3aXRo
IDIgYnl0ZXMgaGVhZGVyIHBsdXMgdGhlIG5hbWUNCj4gYnl0ZXMuIFNvIGEgc2l6ZSBvZiAzIGlz
IHBsYXVzaWJsZSBsaWtlIGluIC4uLi9iLy4uLiBFdmVuIGEgc2l6ZSBvZiAyDQo+IGlzIG5vdCB0
b3RhbGx5IGlsbGVnYWwsIGFzIExpbnV4IGFsbG93cyBwYXRocyBsaWtlIC4uLi8vLi4uLg0KPiAN
Cj4gDQo+IEhhdmUgYSBuaWNlIGRheSA6KQ0KPiANCj4gVGhvbWFzDQo+IA0KDQo=

