Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p7NFT-0007dw-S0
	for mharc-grub-devel@gnu.org; Mon, 19 Dec 2022 16:00:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1p7NFR-0007dl-Cq
 for grub-devel@gnu.org; Mon, 19 Dec 2022 16:00:33 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1p7NFO-0000lq-El
 for grub-devel@gnu.org; Mon, 19 Dec 2022 16:00:33 -0500
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 2BJIwmGR008006; Mon, 19 Dec 2022 21:00:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : references : in-reply-to : content-type :
 content-id : content-transfer-encoding : mime-version; s=corp-2022-7-12;
 bh=8bDlYfmLRSJVRBwvoazMxq9X/aAfNsa/YaaRW4w/w0w=;
 b=ypUY5L2pxc8C3SlQqK0oHT5wWhfqE3cUcHc/QeHbMGN/ALQfNfVxafE8B11hx5ZR5M8P
 6AMLKLmi8ZcgpBT4k6Ga40NRRaDVx8mNDhu6HwL5ycJPwOzzB8cETxhXOj+hcUgXs5hO
 +M0xKvzxF5IQbtMnmk9gO5ODVpyqO6J+mU+RYHjjuG5QhfOyencEGfvfSRjawecJOOin
 Z++tbF/vwc64PVIoVMxmaNYJVjjjPcQuSWlNChuuXU6zhePyjmbHL1DFTIvVma0JxaDq
 4HAnCU6jgzCR6i5RnGLKC4l4xeBet1jxtWugzx28t8SRMv2coDd8m6QB9rHwv97+AlvS bA== 
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3mh6tn3vrj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 19 Dec 2022 21:00:26 +0000
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 2BJJjRqS009647; Mon, 19 Dec 2022 21:00:26 GMT
Received: from nam10-bn7-obe.outbound.protection.outlook.com
 (mail-bn7nam10lp2109.outbound.protection.outlook.com [104.47.70.109])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3mh47ad4vv-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 19 Dec 2022 21:00:25 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=AVCMjGEqba8lH+WaI9EH1bRygNYQuhfezHDHPhuQTjb99VyfQIkMqde+pAHn6aEdaBaO2ghQ6WvS8w0a2tDEJ2CKJwa+3QsaAsyBXK6vS124DsstfrW3uINvuNDAisZw+D/yDJIPp2FZnJgaMz3t2lmGRubUTxYIZGRAIWfJnoNseIav5dTjgOa8PiAAnzQi6SX+/mTnW0btedo6wNd4Bj+4ku3FLOhstSkvTvFTUP7yaXt95qFWgs20P4ce9gAzGqgLlE6QOnZch1dlg6zhFyy0pSzT0wtWdW2cVe0eQrOhlobsea6QB3z8sawGXttNvrSXrc80ra7VQI/HsS+rww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8bDlYfmLRSJVRBwvoazMxq9X/aAfNsa/YaaRW4w/w0w=;
 b=YN7usBp3uHaLyxAyjbyj4UmP6vKUZqtEdy8Q9SLY3yoxt5ycOvXtsMILQ/SBc7nzXY0ziYj5AmnJyk/EZ9FK/+uFKQX2gVT/9VJOnj75xJnau59NokJxprQfsu+r3rk1f40ehswxRkAufnI8/yO4arnMhHSBYNK1LRYMZ7PVFBzrgE5Jnc2c2XnulBRLm56hA/IISFdAaZWVEgXRlX8jxWjKJqVFhmqdFu7bDZoU+s2MwRPEhFWThWDRKENMN9FeXm3PhafWVjD4oYF34+pbQ4XJSfHFNHBJ+qteoMqDleMF7ISMY1lXAvCGqfEPsKx0A4oVHCIT2o/9KhRP6HO1JQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8bDlYfmLRSJVRBwvoazMxq9X/aAfNsa/YaaRW4w/w0w=;
 b=NvfGiYUkpsxxLpdhzlIoACulmoXQFjD50+YInzhO+wAsr4OM31laqNKZe4feqWDodFj6zETzsvPNW29J/9JknzkIa0gSqfhz8A5IkTYcCdMId68pnBTVi/UqXQHdbb9aGfd+F3nuU3eL0pMOgLoyzzKXY0exL2CMDQDgdOj00Mw=
Received: from DM6PR10MB2860.namprd10.prod.outlook.com (2603:10b6:5:66::32) by
 BN0PR10MB5272.namprd10.prod.outlook.com (2603:10b6:408:124::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5924.16; Mon, 19 Dec
 2022 21:00:23 +0000
Received: from DM6PR10MB2860.namprd10.prod.outlook.com
 ([fe80::7a47:7bf2:e578:dce8]) by DM6PR10MB2860.namprd10.prod.outlook.com
 ([fe80::7a47:7bf2:e578:dce8%5]) with mapi id 15.20.5924.015; Mon, 19 Dec 2022
 21:00:23 +0000
From: Lidong Chen <lidong.chen@oracle.com>
To: Thomas Schmitt <scdbackup@gmx.net>
CC: "grub-devel@gnu.org" <grub-devel@gnu.org>, "fengtao40@huawei.com"
 <fengtao40@huawei.com>, "yanan@huawei.com" <yanan@huawei.com>, Daniel Kiper
 <daniel.kiper@oracle.com>,
 "lichenca2005@gmail.com" <lichenca2005@gmail.com>
Subject: Re: [PATCH 4/4] fs/iso9660: Incorrect check for entry boudary
Thread-Topic: [PATCH 4/4] fs/iso9660: Incorrect check for entry boudary
Thread-Index: AQHZD+0seFGn9uEwA02VOeQseHKo+65vRA+AgAZ15wA=
Date: Mon, 19 Dec 2022 21:00:23 +0000
Message-ID: <B9578A3C-88D9-4BCE-85FE-C1F472A5DDB0@ORACLE.COM>
References: <e5fe682dae779975cfb764a3f6dfdbe46d1e4c61.1671042887.git.lidong.chen@oracle.com>
 <13890389959357580538@scdbackup.webframe.org>
In-Reply-To: <13890389959357580538@scdbackup.webframe.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-mailer: Apple Mail (2.3696.120.41.1.1)
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM6PR10MB2860:EE_|BN0PR10MB5272:EE_
x-ms-office365-filtering-correlation-id: 5cd9d58a-f957-46cd-b090-08dae2040c2b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: /GAC/EcKhM+A6kG23H9le9osbtJz70OZu6MJR1b1BsMg5z/vWpUNu4spez1tGwr9Xe9RoaAQ6NOV4QBqRjTTIBnoi04XB1AcEqMxfc6xGSc98cDnbumMOYXpF+ctmeu4U2NQ5AXgEfi5X9v2MtO8sSJSnlqXEHRszTkvI2EGP/c+64za6KK3zLjiFRWsURX7mxUCgF6lRpJHmR8DFzcHRvNhNpJxJZovXAkf6fJLWNOBNV1eP/TIEOo4ZkEoqaf5JapmHZir1GWph9506iF2LFISZBsd/990O1EamR9o0GzOLrJWvquF6PL2/Sy82mW2o3g93YSPTKnWY9ZOjRj7YgNRwkzrEz11UIHh+IDKbyUbPVRNcPAe+alUZ3hhR+h/rwj3CiIfq1QHiy/9sGqFW+W2GLK7cifEI1Bk4qxWDAj+9Nef/ULJPm0y3zXcGdyqSRo9Q3vjFou2r0JRj/uc1Mm06T6ZQ6hMIAlyWaN9RPzUQr51vvK3zz0gU5fGYKQfGT19kSYFANRcfSbX1H7cL7tnuqH/j+4Prbc+1DG90AxxTS03UtaIM2TIJO0DXzvMX5AkqJSHATEBqvVY98eaPx5ZLnRNTq5ra3T2qInyUuAkvG799mVaoEeps1P24iqmvx15/FyC5yoNRaaNbqyZce83p+sPAqYsdyYwl/jbwbaIN7JlMtAZJrTMtRri0+R0QXOA+isAIekS7aqnRm3tgcIlX0S5EJuSwu5Oj1xfLS8=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB2860.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230022)(39860400002)(396003)(376002)(136003)(366004)(346002)(451199015)(6916009)(54906003)(36756003)(2906002)(38070700005)(316002)(44832011)(83380400001)(6486002)(478600001)(53546011)(6506007)(86362001)(2616005)(6512007)(33656002)(71200400001)(186003)(26005)(8936002)(122000001)(38100700002)(41300700001)(76116006)(4326008)(66946007)(5660300002)(66476007)(64756008)(91956017)(66446008)(66556008)(8676002)(45980500001);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?cEk2K0g5Um5RaStReGdFbGR4K2dUalpNZklMRlU0Y1krbHpyZFZHZmZvNUtY?=
 =?utf-8?B?MUtrYWw5Sk05VGZ5SjVqWnB6V2VsMEoxd0V1ZWs1TitXTTNYdHJaSXR3SWdz?=
 =?utf-8?B?clVSR2loOS9rZkQ4OTJzQUNyUjdzRWVLVWN6bSs2MXV4Tll1WXF2NnVrdnlS?=
 =?utf-8?B?NlJaajg1OTU2NjNTYjc1S2xPMnVJWlZXekFybUtEM25YaHorbHlvdDBhSkdB?=
 =?utf-8?B?VE1FYTI5SDdXb2pSNFN1QmxsSEpWNmdMOC9vMUNnc2RqaE9qZ1FwengzemZ5?=
 =?utf-8?B?MWlobDNhNDR1T2RaSEc3SDVweGIzbWVmZDdyblFZeWlCdnRuVGgrRUxnQUxW?=
 =?utf-8?B?bHVrRmtHak85TFBRclNRNXBRVFRwS2pNY0NZQk9PYnhFci9OTW5GdXN1azZq?=
 =?utf-8?B?a0h2Q2NQTU1HTmxCSVFmSGIva2RUUEk3Q3pPK01ZdVVqWHJ0dGpkbjdrMTho?=
 =?utf-8?B?b254NHVlMDNiR0V2V1c3aU9xekllT2JHWkpSVlZyci92VmpNb0YrRE8vcW80?=
 =?utf-8?B?T3ZGUGlDdHNPVHBQWFh4OEJYVG84L0FsSG82RW8vWStvS2V6S3VkV1IvNGJD?=
 =?utf-8?B?VDQvMGd1dm9GYWxoMEdrV3Q1YXRhdENlYkhwOGJxdWFxOXd0TmZTcEwwZSt1?=
 =?utf-8?B?L0c0aXVVdUlCNjhMekdNZGtkS3lRUFJqV1lkU2FBUEQ3VktEaThRTFpqVzZr?=
 =?utf-8?B?N0d6U0w2eGlFcEJLWEY1NlBOY0JGUTBjYS83RlhGUjdvb3ZveWp5SFphRkMv?=
 =?utf-8?B?aGFtSkw5N2p1VDdxanBZUVFGenZ2ZTFlQ0Rzd091QUJCZmxkSkNIL2J5MUQx?=
 =?utf-8?B?VWwwdkdwcVI1ZXRpMmJDbjBUa29QSE95MXJxZ1d3V2NqL2lKaVhTS1F6U3Fq?=
 =?utf-8?B?dDBieFh1bHVnb0JBR2FKMWdGUkpBeDZmYW54dWJkOW5OQlltR3B3bktXNFN5?=
 =?utf-8?B?UEVyQnB5clNCOWI0OHpybWYxVXNPM0hLOE5kMWtZY29uRndORzNIY0dQT1A3?=
 =?utf-8?B?QTBwN3U1RTFIbUZ2STZTT1RFTFM1dTJHMHFiVTBnWXJGN2g5ZHBRcjVxRU9Z?=
 =?utf-8?B?ZnV2RS8vZnZJZCtLZFEyTkI5S1ljOVpxOHE3ajhZUlNJS3kvdTZXaEw5SVoy?=
 =?utf-8?B?dEtyYmxrUVRlZVN4UUF4MFdRaExOVE9FZ2hkNEFmcy8zYkMrUnpKUjlRQUJp?=
 =?utf-8?B?NU9DTEFrVC9JcWtTc0tXVXo0OEExM05JZ1ozaHg3QzZnMDdtWjk2djYvWjcx?=
 =?utf-8?B?OENlVDl0c0twSk9MME9rdDdkMUYveUpDV1hIUkZtT1dQVkdTV3o4OFY5S1VQ?=
 =?utf-8?B?cVJaZDhQZmxCdHc1Tmd3dmtTYUJ2MCs5ZytkVmhlTmhhNjRGZHNmd0dOTWo1?=
 =?utf-8?B?aGdwVzV6Sy9WbzRJcTkxcS9PcEsramFIMG8xSmpFYVNxa3dYRFNrbUJUNGxv?=
 =?utf-8?B?aVlsSWV2TTlTM052SUM2OTRKSHdUTDYrcFlHZ0NWdUJCWVhJQnpHWFFBTTVN?=
 =?utf-8?B?bFBFY25QN3NnMFZ2bXBWQ0lNY0VscW9NM0drdUJPN2o0cEwvRlNMdXRZdUF2?=
 =?utf-8?B?aVM2b29rTDJaNCt3eVZUQnNEV3ozVnpId3lubE5QSDZoVVVTMm54MDVGWlVT?=
 =?utf-8?B?bnk3MDA0ZjlqSzlBZFQ1cTlMenEwVUdMdUFadmtINHh1OHhVUXUvZVJudUw2?=
 =?utf-8?B?NmJ6YWl6c0xiTFFIVGY1S2FDUnBMRGVmZXRUdXZIeWhCSnhDeG93aEl3dDky?=
 =?utf-8?B?WXNkaTk2TEFEYkpxcmhsbHFkWU1RWjN6K25iazFLOEJDcVVnRFNnUmoxNTJR?=
 =?utf-8?B?azVNdmd0cEtGald3ZlNyZFZrRTcvWHJIaEM3WkdmdzRQSlE5Zi9nYnNNUlds?=
 =?utf-8?B?RERKaG1MazhHNWJtRDdLZjJCeTA5WjhUTWNuTGtveDlHZmFSblVSVkZmeWRi?=
 =?utf-8?B?clEyM3hKMjJEWitBYXBWOGhvb1N2Sy94QUhrQXlVbHNVZEo1M01qYWEvaUpo?=
 =?utf-8?B?SVFPOE1hY3FyR2RNelVUZE9TaUZ0b2Z6RVJEeWlKQzlFS0dXOW54RVZNdkZX?=
 =?utf-8?B?MG4xVkRkUWw4S2ZweVJnekI0NGdnaFh2YS9qc3NFWTNKcU1seStOeVJ5dWJr?=
 =?utf-8?B?OFo0Vk9JYTd3QjRSTC9zaENScnZDSjIvUmhvZFJOR1FseXl5NzNYTkdDRVpM?=
 =?utf-8?B?bHc9PQ==?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <981BA386717C7848B5053C7A732BC408@namprd10.prod.outlook.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB2860.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5cd9d58a-f957-46cd-b090-08dae2040c2b
X-MS-Exchange-CrossTenant-originalarrivaltime: 19 Dec 2022 21:00:23.7657 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: BZg0cFlBZRVlZVRazFVyIGyVZzppzQodMe+5Cm4/mHRe+WqPDPiwUBDqjt5DM0gQEl+lDAkp2Dwq152tY1HRTQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB5272
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.205,Aquarius:18.0.923,Hydra:6.0.545,FMLib:17.11.122.1
 definitions=2022-12-19_01,2022-12-15_02,2022-06-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 adultscore=0 phishscore=0
 mlxlogscore=999 bulkscore=0 malwarescore=0 suspectscore=0 mlxscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2212070000
 definitions=main-2212190185
X-Proofpoint-ORIG-GUID: MkCohOfQsu0wFisGMlxCR8SVwMOaWe_s
X-Proofpoint-GUID: MkCohOfQsu0wFisGMlxCR8SVwMOaWe_s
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
X-List-Received-Date: Mon, 19 Dec 2022 21:00:33 -0000

DQoNCj4gT24gRGVjIDE1LCAyMDIyLCBhdCAxMDoyMCBBTSwgVGhvbWFzIFNjaG1pdHQgPHNjZGJh
Y2t1cEBnbXgubmV0PiB3cm90ZToNCj4gDQo+IEhpLA0KPiANCj4gT24gV2VkLCAxNCBEZWMgMjAy
MiAxODo1NTowNSArMDAwMCBMaWRvbmcgQ2hlbiA8bGlkb25nLmNoZW5Ab3JhY2xlLmNvbT4gd3Jv
dGU6DQo+PiBbUEFUQ0ggNC80XSBmcy9pc285NjYwOiBJbmNvcnJlY3QgY2hlY2sgZm9yIGVudHJ5
IGJvdWRhcnkNCj4gDQo+IHMvYm91ZGFyeS9ib3VuZGFyeS8NCj4gDQo+PiBBbiBlbnRyeSBjb25z
aXN0cyBvZiB0aGUgZW50cnkgaW5mbyBhbmQgdGhlIGNvbXBvbmVudCBhcmVhLg0KPiANCj4gQ29t
cG9uZW50IGFyZWEgaXMgc3BlY2lmaWMgdG8gdGhlIFJSSVAgU0wgZW50cnkuIFNvOg0KPiANCj4g
cy9BbiBlbnRyeS9BbiBTTCBlbnRyeS8NCj4gDQo+IA0KPj4gVGhlIGVudHJ5IGluZm8gc2hvdWxk
IHRha2UgdXAgNSBieXRlcyBpbnN0ZWFkIG9mIHNpemVvZiAoKmVudHJ5KS4NCj4+IFRoZSBhcmVh
IGFmdGVyIHRoZSBmaXJzdCA1IGJ5dGVzIGlzIHRoZSBjb21wb25lbnQgYXJlYS4gVGhlIGNvZGUN
Cj4+IHVzZXMgdGhlIHNpemVvZiAoKmVudHJ5KSB0byBjaGVjayB0aGUgYm91bmRhcnkgd2hpY2gg
aXMgaW5jb3JyZWN0Lg0KPj4gQWxzbywgYW4gZW50cnkgbWF5IG5vdCBoYXZlIGNvbXBvbmVudCBy
ZWNvcmQuIEFkZGVkIGEgY2hlY2sgZm9yDQo+PiBmb3IgdGhlIGNvbXBvbmVudCBsZW5ndGggYmVm
b3JlIHJlYWRpbmcgdGhlIGNvbXBvbmVudCByZWNvcmQuDQo+PiANCj4+IFNpZ25lZC1vZmYtYnk6
IExpZG9uZyBDaGVuIDxsaWRvbmcuY2hlbkBvcmFjbGUuY29tPg0KPj4gLS0tDQo+PiBncnViLWNv
cmUvZnMvaXNvOTY2MC5jIHwgMjMgKysrKysrKysrKysrKysrKysrKy0tLS0NCj4+IDEgZmlsZSBj
aGFuZ2VkLCAxOSBpbnNlcnRpb25zKCspLCA0IGRlbGV0aW9ucygtKQ0KPj4gDQo+PiBkaWZmIC0t
Z2l0IGEvZ3J1Yi1jb3JlL2ZzL2lzbzk2NjAuYyBiL2dydWItY29yZS9mcy9pc285NjYwLmMNCj4+
IGluZGV4IDY3YWE4NDUxYy4uYWY0MzJlZTgyIDEwMDY0NA0KPj4gLS0tIGEvZ3J1Yi1jb3JlL2Zz
L2lzbzk2NjAuYw0KPj4gKysrIGIvZ3J1Yi1jb3JlL2ZzL2lzbzk2NjAuYw0KPj4gQEAgLTY2Miwx
MCArNjYyLDIyIEBAIHN1c3BfaXRlcmF0ZV9kaXIgKHN0cnVjdCBncnViX2lzbzk2NjBfc3VzcF9l
bnRyeSAqZW50cnksDQo+PiAgIGVsc2UgaWYgKGdydWJfc3RybmNtcCAoIlNMIiwgKGNoYXIgKikg
ZW50cnktPnNpZywgMikgPT0gMCkNCj4+ICAgICB7DQo+PiAgICAgICB1bnNpZ25lZCBpbnQgcG9z
ID0gMTsNCj4+ICsgICAgICB1bnNpZ25lZCBpbnQgY3NpemU7DQo+PiANCj4+IC0gICAgICAvKiBU
aGUgc3ltbGluayBpcyBub3Qgc3RvcmVkIGFzIGEgUE9TSVggc3ltbGluaywgdHJhbnNsYXRlIGl0
LiAgKi8NCj4+IC0gICAgICB3aGlsZSAocG9zICsgc2l6ZW9mICgqZW50cnkpIDwgZW50cnktPmxl
bikNCj4+ICsgICAgICAvKiBUaGUgc3ltbGluayBpcyBub3Qgc3RvcmVkIGFzIGEgUE9TSVggc3lt
bGluaywgdHJhbnNsYXRlIGl0LiAqLw0KPj4gKyAgICAgIHdoaWxlICgocG9zICsgR1JVQl9JU085
NjYwX1NVU1BfSEVBREVSX1NaKSA8IGVudHJ5LT5sZW4pDQo+IA0KPiBUaGlzIGxvb3AgaXMgaXRl
cmF0aW5nIG92ZXIgY29tcG9uZW50IHJlY29yZHMsIG5vdCBTVVNQIGVudHJpZXMuDQo+IE1pbmlt
dW0gc2l6ZSBvZiBhIGNvbXBvbmVudCByZWNvcmQgaXMgMi4NCj4gDQo+IFNvIGkgdGhpbmsgdGhl
IGFwcHJvcHJpYXRlIGNvbmRpdGlvbiBpczoNCj4gDQo+ICAgICAgICAgd2hpbGUgKHBvcyArIDEg
PCBlbnRyeS0+bGVuKQ0KDQpNeSB1bmRlcnN0YW5kaW5nIGlzIHRoZSBlbnRyeS0+bGVuIGlzIHRo
ZSBzaXplIG9mIHRoZSBTeXN0ZW0gVXNlIEZpZWxkLiBJZiB0aGF0IGlzDQpjb3JyZWN0LCAgdGhl
IHdoaWxlLWxvb3AgY29uZGl0aW9uIGlzIHRvIG1ha2Ugc3VyZSB0aGUgY29tcG9uZW50IHJlY29y
ZHMgYXJlDQp3aXRoaW4gdGhlIFN5c3RlbSBVc2UgRmllbGQgYm91bmRhcnkuICDigJxQb3PigJ0g
d2FzIGluaXRpYWxseSBzZXQgdG8g4oCYMeKAmSBhbmQgaW5jcmVtZW50ZWQNCmJ5IHRoZSBzaXpl
IG9mIGVhY2ggY29tcG9uZW50IHJlY29yZC4gIFNvLCDigJxQb3PigJ0gaXMgcmVsYXRpdmUgdG8g
dGhlIENvbXBvbmVudCBBcmVhLCANCm5vdCB0aGUgU3lzdGVtIFVzZSBGaWVsZCBvZiDigJxTTOKA
nS4gIEkgdGhpbmsgdGhlIGZpeCBzaG91bGQgaW5jbHVkZSB0aGUgNSBieXRlczoNCg0KICAgIFdo
aWxlIChwb3MgKyA1IDwgZW50cnktPmxlbikNCg0KDQoNCj4gDQo+IENvbXBvbmVudCByZWNvcmRz
IGhhdmUgbm8gc3RydWN0IHJlcHJlc2VudGF0aW9uIGluIEdSVUIuIFNvIG5vIHNpemVvZiB3aWxs
DQo+IHRlbGwgdGhlIGNvcnJlY3QgdmFsdWUuDQo+IA0KPiBDLXdpc2UgZGVjaXNpdmUgaXMgdGhp
cyBsaW5lOg0KPiANCj4gICAgICAgICAgICAgICAgYWRkX3BhcnQgKGN0eCwgKGNoYXIgKikgJmVu
dHJ5LT5kYXRhW3BvcyArIDJdLA0KPiAgICAgICAgICAgICAgICAgICAgICAgICAgZW50cnktPmRh
dGFbcG9zICsgMV0pOw0KPiANCj4gd2hpY2ggbG93ZXIgaW4gdGhpcyBwYXRjaCBjaGFuZ2VzIHRv
DQo+IA0KPiAgIAkJaWYgKGVudHJ5LT5kYXRhW3BvcyArIDFdID4gMCkNCj4gICAJCSAgew0KPiAg
IAkJICAgIGFkZF9wYXJ0IChjdHgsIChjaGFyICopICZlbnRyeS0+ZGF0YVtwb3MgKyAyXSwNCj4g
ICAJCQkgICAgICBlbnRyeS0+ZGF0YVtwb3MgKyAxXSk7DQo+ICAgCQkgIH0NCj4gDQo+IFRoaXMg
Y2hhbmdlIHdpbGwgYWx0ZXIgdGhlIHByb2dyYW0gYmVoYXZpb3IgaW4gcmVzcGVjdCB0byBlbXB0
eSBsaW5rDQo+IHRhcmdldCBwYXRoIGNvbXBvbmVudHMuDQoNCk15IG1pc3Rha2UuIEkgd2lsbCBy
ZXN0b3JlIHRoZSBvcmlnaW5hbCBjb2RlLiANCj4gDQo+IFRoZSB2YWxpZGl0eSBvZiBlbnRyeS0+
ZGF0YVtwb3MgKyAxXSBpcyBndWFyYW50ZWVkIGJ5IG15IHRlc3QgcHJvcG9zYWwuDQo+IElmIGVu
dHJ5LT5kYXRhW3BvcyArIDFdIGlzIDAsIHRoZW4gJmVudHJ5LT5kYXRhW3BvcyArIDJdIGNhbiBi
ZSBhbiBpbGxlZ2FsDQo+IGFkZHJlc3MsIGJ1dCAwIGJ5dGVzIGZyb20gdGhhdCBhZGRyZXNzIHdp
bGwgYmUgcmVxdWVzdGVkIHRvIGJlIGFkZGVkLg0KPiAoQSAwLWJ5dGUgd2lsbCBiZSBhZGRlZCBi
eSBhZGRfcGFydCgpIGFzIHNlcGFyYXRvciBiZXR3ZWVuIGxpbmsgdGFyZ2V0IHBhdGgNCj4gY29t
cG9uZW50cy4pDQo+IA0KPiBJIGFtIHVuZGVjaWRlZCB3aGV0aGVyIGFkZF9wYXJ0KCkgc2hvdWxk
IGJlIHNraXBwZWQgaWYNCj4gIChwb3MgKyAyID09IGVudHJ5LT5sZW4pDQpEbyB5b3UgbWVhbiB0
aGlzIHdpdGhpbiB0aGUgd2hpbGUtbG9vcD86DQoNCiAgICBJZiAocG9zICsgMiA9PSBlbnRyeS0+
bGVuKQ0KICAgICAgIGNvbnRpbnVlDQoNCj4gd2hpY2ggaW5kaWNhdGVzIGFuIGVtcHR5IHBhdGgg
Y29tcG9uZW50Lg0KPiBJZiBhZGRfcGFydCgpIHNoYWxsIGJlIHBlcmZvcm1lZCB3aXRoIGxlbmd0
aCAwLCB0aGVuIHdlIHNob3VsZCBza2lwIGluIGl0DQo+IHRoZSBjYWxsIG9mDQo+ICBncnViX21l
bWNweSAoY3R4LT5zeW1saW5rICsgc2l6ZSwgcGFydCwgbGVuMik7DQo+IGluIGNhc2Ugb2YgKGxl
bjIgPT0gMCkuDQo+IA0KPiANCj4+IAl7DQo+PiArCSAgLyoNCj4+ICsJICAgKiBlbnRyeS0+bGVu
IGlzIEdSVUJfSVNPOTY2MF9TVVNQX0hFQURFUl9TWiBwbHVzIHRoZQ0KPj4gKwkgICAqIGxlbmd0
aCBvZiB0aGUgJ0NvbXBvbmVudCBSZWNvcmQnLiBUaGUgbGVuZ3RoIG9mIHRoZQ0KPiANCj4gV2l0
aCBHUlVCX0lTTzk2NjBfU1VTUF9IRUFERVJfU1ogPT0gNCBpdCB3aWxsIGJlDQo+IA0KPiAgR1JV
Ql9JU085NjYwX1NVU1BfSEVBREVSX1NaICsgMSArIGxlbmd0aCBvZiB0aGUgQ29tcG9uZW50IEFy
ZWEuDQo+IA0KPiBUaGUgIisgMSIgc3RhbmRzIGZvciB0aGUgIkZMQUdTIiBieXRlLiAoUlJJUC0x
LjEyLCA0LjEuMykNCj4gSXQgc2hvdWxkIGJlICdDb21wb25lbnQgQXJlYScgb3IgcGx1cmFsICdD
b21wb25lbnQgUmVjb3JkcycgYmVjYXVzZQ0KPiAnQ29tcG9uZW50IFJlY29yZCcgaXMgYSBzaW5n
bGUgcGF0aCBjb21wb25lbnQuDQo+IA0KPiANCj4+ICsJICAgKiByZWNvcmQgaXMgMiAocG9zIGFu
ZCBwb3MgKyAxKSBwbHVzIHRoZSBhY3R1YWwgcmVjb3JkDQo+PiArCSAgICogc3RhcnRpbmcgYXQg
cG9zICsgMi4gcG9zIHN0b3JlcyB0aGUgJ0NvbXBvbmVudCBGbGFncycsDQo+PiArCSAgICogcG9z
ICsgMSBzcGVjaWZpZXMgdGhlIGxlbmd0aCBvZiBhY3R1YWwgcmVjb3JkLg0KPj4gKwkgICAqLw0K
PiANCj4gVGhpcyBkZXNjcmliZXMgYSBzaW5nbGUgY29tcG9uZW50IHJlY29yZCwgb2Ygd2hpY2gg
dGhlcmUgYXJlIGFzIG1hbnkgYXMNCj4gbmVlZGVkIHRvIHJlcHJlc2VudCB0aGUgbGluayB0YXJn
ZXQgcGF0aC4NCj4gDQo+IGVudHJ5LT5kYXRhW3BvcyArIDFdIGdpdmVzIHRoZSBsZW5ndGggb2Yg
dGhlIGNvbXBvbmVudCwgbm90IG9mIHRoZSBjb21wb25lbnQNCj4gcmVjb3JkLCBvZiB3aGljaCB0
aGUgbGVuZ3RoIGlzIGVudHJ5LT5kYXRhW3BvcyArIDFdICsgMi4NCj4gDQo+IA0KPj4gKyAgICAg
ICAgICBjc2l6ZSA9IGVudHJ5LT5kYXRhW3BvcyArIDFdICsgMjsNCj4+ICsgICAgICAgICAgaWYg
KGNzaXplICsgR1JVQl9JU085NjYwX1NVU1BfSEVBREVSX1NaID4gZW50cnktPmxlbikNCj4gDQo+
IFdpdGggR1JVQl9JU085NjYwX1NVU1BfSEVBREVSX1NaID09IDQgaXQgd2lsbCBiZQ0KPiANCj4g
ICAgICAgICAgICAgaWYgKGNzaXplICsgR1JVQl9JU085NjYwX1NVU1BfSEVBREVSX1NaICsgMSA+
IGVudHJ5LT5sZW4pDQoNCkkgd2lsbCBhZGQgcGxhaW4g4oCYNeKAmSBhbmQgYWRkIHRoZSBjb21t
ZW50IGZvciBpdC4gDQo+IA0KPiANCj4+ICsgICAgICAgICAgICBicmVhazsNCj4+ICsNCj4+IAkg
IC8qIFRoZSBjdXJyZW50IHBvc2l0aW9uIGlzIHRoZSBgQ29tcG9uZW50IEZsYWcnLiAgKi8NCj4+
IAkgIHN3aXRjaCAoZW50cnktPmRhdGFbcG9zXSAmIDMwKQ0KPj4gCSAgICB7DQo+PiBAQCAtNjgx
LDggKzY5MywxMSBAQCBzdXNwX2l0ZXJhdGVfZGlyIChzdHJ1Y3QgZ3J1Yl9pc285NjYwX3N1c3Bf
ZW50cnkgKmVudHJ5LA0KPj4gCQkgICAgICByZXR1cm4gZ3J1Yl9lcnJubzsNCj4+IAkJICB9DQo+
PiANCj4+IC0JCWFkZF9wYXJ0IChjdHgsIChjaGFyICopICZlbnRyeS0+ZGF0YVtwb3MgKyAyXSwN
Cj4+IC0JCQkgIGVudHJ5LT5kYXRhW3BvcyArIDFdKTsNCj4+ICsJCWlmIChlbnRyeS0+ZGF0YVtw
b3MgKyAxXSA+IDApDQo+PiArCQkgIHsNCj4+ICsJCSAgICBhZGRfcGFydCAoY3R4LCAoY2hhciAq
KSAmZW50cnktPmRhdGFbcG9zICsgMl0sDQo+PiArCQkJICAgICAgZW50cnktPmRhdGFbcG9zICsg
MV0pOw0KPj4gKwkJICB9DQo+IA0KPiBBcyB3cml0dGVuIGFib3ZlLCB0aGlzIGNoYW5nZXMgcHJv
Z3JhbSBiZWhhdmlvciBpZiBhIGxpbmsgdGFyZ2V0IHBhdGgNCj4gY29udGFpbnMgYW4gZW1wdHkg
Y29tcG9uZW50Lg0KPiANCj4gDQo+PiAJCWN0eC0+d2FzX2NvbnRpbnVlID0gKGVudHJ5LT5kYXRh
W3Bvc10gJiAxKTsNCj4+IAkJYnJlYWs7DQo+PiAJICAgICAgfQ0KPj4gLS0NCj4+IDIuMzUuMQ0K
Pj4gDQo+IA0KPiBTbyBubyAiUmV2aWV3ZWQtYnk6IiB5ZXQuDQo+IA0KPiBPcGVuIGlzc3VlczoN
Cj4gDQo+IFRoZSBjb21taXQgbWVzc2FnZSBzaG91bGQgbWVudGlvbiB0aGF0IGl0IGlzIGFib3V0
IFNMIGFuZCBub3QgYWJvdXQgZ2VuZXJhbA0KPiBTVVNQIG9yIFJSSVAgZW50cmllcy4NCkkgd2ls
bCBmaXggaXQuDQoNCj4gDQo+IFRoZSB3aGlsZS1jb25kaXRpb24gb2YgdGhlIGNvbXBvbmVudCBs
b29wIHNob3VsZCBuZWl0aGVyIHVzZSBzaXplb2YgKCplbnRyeSkNCj4gbm9yIEdSVUJfSVNPOTY2
MF9TVVNQX0hFQURFUl9TWiwgYnV0IHBsYWluIDEsIGJlY2F1c2UgdGhhdCdzIHRoZSBtaW5pbXVt
DQo+IHNpemUgb2YgYW4gU0wgY29tcG9uZW50IHJlY29yZCBtaW51cyAxLg0KUGxlYXNlIHNlZSBt
eSByZXNwb25zZSBhYm92ZS4NCg0KPiBQcm9iYWJseSB0aGlzIHNob3VsZCBiZSBhIHNlcGFyYXRl
IGJ1Zy1maXggcGF0Y2ggdG8gYmUgYXBwbGllZCBiZWZvcmUgdGhpcw0KPiBwYXRjaCBbNC80XS4N
Cj4gDQoNCj4gUmVtYWluaW5nIG1lbnRpb25pbmcgb2YgR1JVQl9JU085NjYwX1NVU1BfSEVBREVS
X1NaIG5lZWRzIHRvIGJlY29tZQ0KPiAgR1JVQl9JU085NjYwX1NVU1BfSEVBREVSX1NaICsgMQ0K
PiB3aGVuL2lmIEdSVUJfSVNPOTY2MF9TVVNQX0hFQURFUl9TWiBnZXRzIGRlZmluZWQgdG8gNC4N
Cj4gDQo+IFRoZSBjaGFuZ2Ugb2YgcHJvZ3JhbSBiZWhhdmlvciBieSBpZ25vcmluZyBlbXB0eSBs
aW5rIHRhcmdldCBwYXRoIGNvbXBvbmVudHMNCj4gc2hvdWxkIGJlIG1lbnRpb25lZCBpbiB0aGUg
Y29tbWl0IG1lc3NhZ2UuDQo+IA0KPiAtLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tDQo+IA0KPiAuLi4gd2hldy4g
QWxsIGZvdXIgcmV2aWV3cyBkb25lLg0KPiBQcm9iYWJseSBpIG1hZGUgc29tZSBtaXN0YWtlcyBp
biB0aGVtLiBQbGVhc2UgY2hlY2sgYWxsIG15IHN0YXRlbWVudHMNCj4gYmVmb3JlIGJhc2luZyBj
b2RlIGNoYW5nZXMgb24gdGhlbS4gSW5mb3JtIG1lIGlmIHlvdSBmaW5kIHN1Y2ggbWlzdGFrZXMu
DQo+IA0KPiBOb3cgaSdtIGxvb2tpbmcgZm9yd2FyZCB0byB0aGUgbmV4dCByb3VuZCBvZiByZXZp
ZXcsIGRlY2lzaW9ucyBieSBEYW5pZWwNCj4gS2lwZXIsIGFuZCBjb21tZW50cyBmcm9tIGJ5c3Rh
bmRlcnMuDQo+IA0KVGhhbmsgeW91IGZvciB0YWtpbmcgdGhlIHRpbWUgdG8gZXhwbGFpbiBhbmQg
cmV2aWV3ISAgWW91ciBleHBsYW5hdGlvbiBhbmQgY29tbWVudHMNCiBhcmUgdmVyeSBoZWxwZnVs
LCBhcHByZWNpYXRlZCBpdC4gDQoNCkxpDQoNCj4gDQo+IEhhdmUgYSBuaWNlIGRheSA6KQ0KPiAN
Cj4gVGhvbWFzDQoNCj4gDQoNCg==

