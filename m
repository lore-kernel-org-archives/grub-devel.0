Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pIJg2-0003dU-65
	for mharc-grub-devel@gnu.org; Wed, 18 Jan 2023 20:25:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1pIJg0-0003dJ-Eb
 for grub-devel@gnu.org; Wed, 18 Jan 2023 20:25:12 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1pIJfy-0001c5-7z
 for grub-devel@gnu.org; Wed, 18 Jan 2023 20:25:12 -0500
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 30ILnJOo005136; Thu, 19 Jan 2023 01:25:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : references : in-reply-to : content-type :
 content-id : content-transfer-encoding : mime-version; s=corp-2022-7-12;
 bh=1W8sRhVifl87yoxLQDOAXjWSHBCdd6byJQul+lKVFXA=;
 b=JhCu5OD9j5AovWFJoiBT9aWxa48dsob4XgQnxzhUisvN0BvsE/vNkD3on2oTDI4ZAqaX
 jMxZkb0lqONY/cwBedw19yPzrMCNdmAxe2UnxhSm7Qa/jA+xDN63j8Gy5i2O1FWpQvqJ
 njlTlqCj9vsZ+YNnwM1Db9wN+1Fs8v8Bu3uUcVZ8RS1ovtfQs/T3DzRKlYkqxa+JUEAH
 AsprDt96GN0rxkSpetFJsF5HMLtLoRRMk1fFdFJL4yFR/M4qQdwQGn3/egw51wwxU9v1
 bGWGabRn1D2rzcXAU+QReDZLPVuoxrJ3H9nXulXKSplMx1zuBYnLeLrjC04ybRzJpUqK jA== 
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3n3k0114dn-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 19 Jan 2023 01:25:03 +0000
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 30J0Lmkb028895; Thu, 19 Jan 2023 01:25:01 GMT
Received: from nam10-bn7-obe.outbound.protection.outlook.com
 (mail-bn7nam10lp2108.outbound.protection.outlook.com [104.47.70.108])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3n6qug0crh-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 19 Jan 2023 01:25:01 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=NyH9uX1HCoPctYziZUcsZmilyuL8fDB9XCghcGjrEPF3bnWBycA2moqtQ0MgPW8cDo96+XRAfPGi+ipsYntHiNq0w7L3RVOuRAZ06nF9qR8DOGiy5CekGbopv3OKW3kxSxVYFUpzcKHnsRPglaXFOM0O2E2z6RLqjA98dA1rpu6FZ4NC6Zlt5uZtaBYkX+CZpfxUj9g2PQ2L1RTDtex/EQH7fDBkeoZtqhNnV7yreDvYiLmVqGRfKFCEkYxVRA3LdqBkhD8qXTJgIXQWdwV/mNYM4n3ScM4QeV8L5zXjmLkn8ilMCXtVihThYTa6EUHD6Zt+k6dT4STHZ859x9BjGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1W8sRhVifl87yoxLQDOAXjWSHBCdd6byJQul+lKVFXA=;
 b=KAuEFW+4wVqvpX4vjDFEAmNAP/ix6RKi8DPXH1Fpc7/qMlblMHzc52LYw9Q1Rbmz774YD5z/MykBGyVAyDW+bG+u/sgdGdTFS919b1lhUSgDUa+bMZxOoXB2mAERX+wuD8if5Y/oO1U9wEevTXDkQpehMnZGv66ClN/TZaBKznGtMDTYcyNPPPAzF7WWmM1+qHBZDF9L8brwyZLpA0Pz7D3S9wrkMu+dAQUWXyOc+inA76w3FAEWQ8CH2LPpOv7En43lG/pNe9E1iXDm17R37JqB5gpiMkLd5mv5ty+KCwxbXCPpc/jjMMKz7wUWDobGfeAH9kP8p9TM9YNB+A62Gw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1W8sRhVifl87yoxLQDOAXjWSHBCdd6byJQul+lKVFXA=;
 b=Cq+OyVfyVJaLKHad8P9VJsntgax5rZ2Zyk0qkvuPiamZh3QRjLNjIbbpP0ubx1h9n2TLi5E9xZP6x6viC6HtpHvWIe07uT6Fxeo6QnXCmHHwNaeYs8O2Kxj7F2Q6/hbQTPEPBcVWGZRol4exI7z/HLYmwXf3+qZFWjPAKMwtUO8=
Received: from DM6PR10MB2860.namprd10.prod.outlook.com (2603:10b6:5:66::32) by
 SJ0PR10MB4816.namprd10.prod.outlook.com (2603:10b6:a03:2d3::9) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.6002.24; Thu, 19 Jan 2023 01:25:00 +0000
Received: from DM6PR10MB2860.namprd10.prod.outlook.com
 ([fe80::7a47:7bf2:e578:dce8]) by DM6PR10MB2860.namprd10.prod.outlook.com
 ([fe80::7a47:7bf2:e578:dce8%5]) with mapi id 15.20.6002.013; Thu, 19 Jan 2023
 01:25:00 +0000
From: Lidong Chen <lidong.chen@oracle.com>
To: Thomas Schmitt <scdbackup@gmx.net>
CC: "grub-devel@gnu.org" <grub-devel@gnu.org>, "fengtao40@huawei.com"
 <fengtao40@huawei.com>, "yanan@huawei.com" <yanan@huawei.com>, Daniel Kiper
 <daniel.kiper@oracle.com>,
 "lichenca2005@gmail.com" <lichenca2005@gmail.com>
Subject: Re: [PATCH v2 5/5] fs/iso9660: Prevent skipping CE or ST at start of
 continuation area
Thread-Topic: [PATCH v2 5/5] fs/iso9660: Prevent skipping CE or ST at start of
 continuation area
Thread-Index: AQHZK1kS37oqmUl/a0qAJ0Lf4zfF/q6k8v6A
Date: Thu, 19 Jan 2023 01:25:00 +0000
Message-ID: <C5C4F1F0-2939-4226-9F22-166A2C3A898D@ORACLE.COM>
References: <03d12347bcd3308d03a65e1792d12a3a874727ce.1673991546.git.lidong.chen@oracle.com>
 <12579393033542124165@scdbackup.webframe.org>
In-Reply-To: <12579393033542124165@scdbackup.webframe.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-mailer: Apple Mail (2.3696.120.41.1.1)
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM6PR10MB2860:EE_|SJ0PR10MB4816:EE_
x-ms-office365-filtering-correlation-id: d5cb265a-bdeb-4f81-a3b3-08daf9bbfb84
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: CY7F9KDr8lRSQdAKNWufR5Q1YJpe4noPDOw3GdBDxH8Vk0omIglcU2Q0lyFWPtuLdli2vwbo/MZ+/UiX1sjulkrDcRGjnqeMIFsK1paAdRZHcriOl8JjKbuuc59XOPm0kBryDPefRd/PjEgF8HO1eXCOPYdvXfm78prVgIwL7yfE1jJo8nyxMgEwjTei9IyD0nSI/Bn+hvDN+lyetJqWqB0sgpyNJdjkSnTZoApKHoCHuUvyp3xuXE7eUfUqNoAFn5jrUVE+F2rPcxG+iyZAvsE6Y47Wo/x1mjf3fXV7E8wAXtn0Stnckil0P0kpryOjVFzeCtMkdKjSUFjMfyJxN1KcxrQ0kkp/splA69nE1ZA+kTS0iTimn1sxlYhzoelWoxgKrfimxQS+t35Vuz/YoBBCLFXF/rMiL+OCwtvIZ2NHsV+eWdnFL1ztYtWFk2v42orBHp7QjnEj/I4nobr7/oKHG1ZE/h3m+Op52Ckeb/zf+JR3rUYh3ZdHXvV1bCa4ToARRPdS6hi3GayBTWDO9bkCbANOGUYrCnWqJCofPuKZ+GNaUz44z0N1ASJYc2I1XFDdUYQa0yN7lUxDmUiidIXcjrPgoO0yEDcPxQ0lLYpMmbXKpMZiPJRS0cGbzf9v334IkXfbzfZ2qsJQ77JwcCFOuqC2/QogFGIxr9yuTnzZ7x7eyHFb2bGHy29gM9hu1nFrwRFRd21WNHR2X64JPjCTVMf9uS2iLiJw0Hvs18eiQwFHhrC7yuSl73ulXrcKXJmfjga91JYlesYGcz8zjkBUDfH6zG66Pi9+HmQqpSI=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB2860.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230022)(396003)(136003)(376002)(346002)(39860400002)(366004)(451199015)(64756008)(316002)(38100700002)(122000001)(86362001)(33656002)(5660300002)(8936002)(2906002)(66476007)(44832011)(66946007)(4001150100001)(76116006)(91956017)(66556008)(4326008)(66446008)(41300700001)(8676002)(6916009)(2616005)(83380400001)(186003)(6512007)(53546011)(71200400001)(54906003)(6486002)(36756003)(478600001)(6506007)(38070700005)(45980500001);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?NVpWZDdtbmxWT3JxdEdkOUF5Uk8zcWpZVE1xYTZML0VCeG9xZ3RCeWd0NEJL?=
 =?utf-8?B?OEFxNDdBaStHNGtCd1N0b1h2QWVibFhqN0RlNVRBYk9sUDhtczIrTUVJaXlM?=
 =?utf-8?B?NTFuSnQvSEpYTm1ReU95bTRDc3Y4RU9ZM1RtMzUrNjJkaWtCSGtYNUloWk91?=
 =?utf-8?B?elRmSEhGQ0NYb2pacjQrQ29QZC9zdVZnZEpNREN2d1dvUWdLak1IRDhSWEVS?=
 =?utf-8?B?MGVMMlRtdHRzNFlUN003MjBVZVF2dDZnSVAzNnlLUkJaekphY0NnbEpJUWtF?=
 =?utf-8?B?U1BnWVY1bmtMUUJ3dWh0aHZBNHhITEFsU1V5SG81QTFWSmJhQW8vaVlzYW42?=
 =?utf-8?B?L3ZLcW1DOTEwbDB4Z3lMMFlJQXhsQWU2bVhadkdGQk9YRzlFWVhPMlJQeTNP?=
 =?utf-8?B?MkZJRXBDWWFGTCtkQ3ZtaDhCQ1p2c1pnY2xwaU9EN2g5bFdHd0dOQ1c2QUlG?=
 =?utf-8?B?aVVCUWxNMUtYWHIwdkl1YVQ2Mm9KTkU3S0JzZlhuYXFCSUptY0drNlBVRGo1?=
 =?utf-8?B?MWZ1SmxtU0NEdXBxUnJWMkd0aHdQWHl3K051aHUyS2V1U1kzdzFOVDZrWU0v?=
 =?utf-8?B?K1dEdGtSeGpxclFnT05OL09URHNMWS9UQnNWQXBDaGg4Rm9PeVY1U1BJQ216?=
 =?utf-8?B?b29HVEpWUFhsOTIzcGJVN3c3VUh6SVlOZGpnT2ZMT1FhcVRKL2ZRRmNOc3ND?=
 =?utf-8?B?VjRlS01FVUxxRkJiUGdOR1ZPVWZDWThvbXREQ0lLU2U2YkQ0d1dLZkJSUWVN?=
 =?utf-8?B?cDVlekJZV2JtWWFUZDRONzBUQVBCbkgrZ3dRZTB4eTFLWjJtMW1RV21ROVRv?=
 =?utf-8?B?MWhWR25OaVo3MXpnamx6WFJTRnNQdWxYOUxGMVF6d244Ujl2MzlOYlFnRE1w?=
 =?utf-8?B?VnZoSkhMZjYzVUVuQ0NCamgwUVBwV1ZGVlp2VytEMnk2YkpOTkVCUXEwb29z?=
 =?utf-8?B?dklFUGpxdmRHZThtSHpNdFF1WXNHV3RQQ1hjdGV3OVNiSjdrdDdWckRia3h0?=
 =?utf-8?B?VTY4anBtQnRVZFZuK2MraUhUQTJkbzFNUE5Yd0tHSEMzaVFieXVnNlNRckR1?=
 =?utf-8?B?Z25ySHpieklHU1IrMzNEa1l5cElHSU56dzVsSGpHUjNneEYxNnNseWRnQm1Q?=
 =?utf-8?B?dzh3YmtCK0hsUVRhc0RURmdNMStSWWk3cU9RT3lwVnhaRnFXY1VLWUhXZHNW?=
 =?utf-8?B?MVVqYXNpUkVUZDRCMWtSYWVtek1nY2pwWHZXdVZITEtYODNEbzJGNncwZlZa?=
 =?utf-8?B?VDVVbE1JdmJGc3RickRZNUFleGtsUHJuL1F5eHJGTk1FYnZtay9TdEd5RUMw?=
 =?utf-8?B?ZXRIVVA1MUd2V3MxWFM2bU4zajQ4M3NSMFpuT3pLM0tFdVp0bDJnYkV5cTVB?=
 =?utf-8?B?eno1Q3ZDOVhhbFpLYVJmajBhK0lTL0YwWlZXR24wbHB2RndXekdxb0UwKysr?=
 =?utf-8?B?bjRnRDRpSzFiQ242NzRKeG9zSG1TeUZnb044TUMyL1VLK2Zwd04xb1kvaWdo?=
 =?utf-8?B?bVNuYmx6bUxxYmZWUWQzTmowR1FsbUpsYWxNNnJUV0NYSmJOeHU4MlJybkx5?=
 =?utf-8?B?MmJ1dENhSi9URXVyRmFSRmJpTVZyUUlEdnRLQVlKaTJsYjZZazI5NVA4QkRZ?=
 =?utf-8?B?N0NPN1ZQNmJtTnJiUmJSalRad1MzNWhIYnU1dHZ2T2k1bTduMWpBM1hrWlA3?=
 =?utf-8?B?MGxZRDAzUW5rNWxLSzY1aXFPNTlPMStaRWpXbTkvWU55Q3UwdDJBNDJsYjR2?=
 =?utf-8?B?K0xNV2p6UldrUllCcHFGL1FHUXk1K1E3YUhHZDFJbzVhS01QVFZwRElmRDVI?=
 =?utf-8?B?YnNSR1F0cU8ybWJLTjJpUmhQOHVBaEVoM3RnTzV2RithQWQrYVY3ZGpNamM3?=
 =?utf-8?B?K2Z2dTVkMldOcDdUcnQxQlI4M2J6K3NGcmg2ZUJ6a0pPczFUNEcwcmdaL1Vu?=
 =?utf-8?B?QnFkRVhjRFNQdEF5d2lhVHlycVNwZnhJaUFpTXdmaU4ySm1EVU9xN05HZE9z?=
 =?utf-8?B?V3ZEakZ0YTdndEtJQkNOS3pmOTRRcWxGeUdxSjVxSXBrcHl3bW1TaDFCMUt6?=
 =?utf-8?B?ZVFxSy9PanQ4eVZLcjM2NVc5S1hReUZhMitpWEtEcGgyVTVWYmlBK2NQYXc5?=
 =?utf-8?B?bGdRWC9tM3JDcUFJWkFuZkhYek90YkxKM3F3VnU0cFNvdW1ZRlE4R1daVjlx?=
 =?utf-8?B?bGEwYzM2TTRnd1ZNNHkzd1BsQ3NuS0FEYXEya0VIM2VVOGxvVGJQSW9VbUcz?=
 =?utf-8?B?ek9mcTlLTXpBdGNaUzE3S1gzSTRRPT0=?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <CD0D122782C31B47BD02A640EEA1B087@namprd10.prod.outlook.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 8aKQum1PpECw7Fz1FK50/vjJzp2lLeMaRPMk6gAZIltt0G+1b0hUTnHe4NaX9z2baP04wpskVEhBy+4YjS75mcw9dtZ9sFp8ydJnqtxkNAtIkehaNwPeDXPvxLEuWigzyMxijQGIpnTQN5a74MMvpHe5eUXmZmm4y54wv1uCCy6Xlsoe6mkzBBY5ABI/GbVDbohfgKxjyuT7MkHSmxkl50spfitl/3Tr9SZs/J8p2Is9grv85VlaZyGBeJxNpPWNHTVEVFhmx6JfGu8GdaYrMODZQJskqmBWezRtYEB+Tu3hh5Afx0DqS/dLf7XtKpCaLggJPBFgw7fOt8iVxdm+lIm/1+2QeH5+1cP980Ewj92rsnOoKPhcXRdY9hgh/RqHvXTE9Ye8hu1cqKySOoa6mFeYlE8PjUhCj187Gn1IRNN3VdHGrMg8PWYICGel1PB57mJyR9aGn0qNQTv6dbdl6o8u1cg51I8EtJotZz9bRQ4aVtL7QTuymwCIt6eDV1RtUeELqRgyXaFN9bJ7DH91c8DTQ41N1IPkjHb00kHXAjx6owkOhjnLhfxYmp0fQ6zrwROLX34WPAjKfLBTaztjsIcgbke3P+NpUIiMV4mDinKnfIZROtzflR1Tm8rnQaul100AcLsdbuTXiMr5NeLr/jNus7Bks46h5z97SbcyRuYSeC7Sl0jSNag2L/rxmxYCfFq3btD9dYNdsisnhyQDocbj/FlgVUj3HCv0vVDo7e41QtYzfRWZFPNEggNMFoKCC84tGN+4vtZ+nbZSvQcVBx9ydO/aDCBRkY0UfhEJ66wetGam9yBE3/I+y5gWIciH
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB2860.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d5cb265a-bdeb-4f81-a3b3-08daf9bbfb84
X-MS-Exchange-CrossTenant-originalarrivaltime: 19 Jan 2023 01:25:00.0164 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: aNXpfiMijFEAOWfuUWovZ7hPeHR6Miy9MKJJVA4HbOOrrcLt+qpWg2bAAMzSoW++X4LUyeiuyFWIQcJLznfd6A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR10MB4816
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.219,Aquarius:18.0.923,Hydra:6.0.562,FMLib:17.11.122.1
 definitions=2023-01-18_05,2023-01-18_01,2022-06-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 phishscore=0
 malwarescore=0 spamscore=0 mlxlogscore=999 mlxscore=0 adultscore=0
 bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2212070000 definitions=main-2301190007
X-Proofpoint-GUID: ejZqXnAabMWYKQ9fXBuZm_aH_sW8sXW8
X-Proofpoint-ORIG-GUID: ejZqXnAabMWYKQ9fXBuZm_aH_sW8sXW8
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
X-List-Received-Date: Thu, 19 Jan 2023 01:25:12 -0000

DQoNCj4gT24gSmFuIDE4LCAyMDIzLCBhdCA4OjIxIEFNLCBUaG9tYXMgU2NobWl0dCA8c2NkYmFj
a3VwQGdteC5uZXQ+IHdyb3RlOg0KPiANCj4gSGksDQo+IA0KPiBPbiBXZWQsIDE4IEphbiAyMDIz
IDA4OjIzOjU4ICswMDAwIExpZG9uZyBDaGVuIDxsaWRvbmcuY2hlbkBvcmFjbGUuY29tPiB3cm90
ZToNCj4+IElmIHByb2Nlc3Npbmcgb2YgYSBTVVNQIENFIGVudHJ5IGxlYWRzIHRvIGEgY29udGlu
dWF0aW9uIGFyZWEgd2hpY2gNCj4+IGJlZ2lucyBieSBlbnRyeSBDRSBvciBTVCwgdGhlbiB0aGVz
ZSBlbnRyaWVzIHdlcmUgc2tpcHBlZCB3aXRob3V0DQo+PiBpbnRlcnByZXRhdGlvbi4gSW4gY2Fz
ZSBvZiBDRSB0aGlzIHdvdWxkIGxlYWQgdG8gcHJlbWF0dXJlIGVuZCBvZg0KPj4gcHJvY2Vzc2lu
ZyB0aGUgU1VTUCBlbnRyaWVzIG9mIHRoZSBmaWxlLiBJbiBjYXNlIG9mIFNUIHRoaXMgY291bGQN
Cj4+IGNhdXNlIGZvbGxvd2luZyBub24tU1VTUCBieXRlcyB0byBiZSBpbnRlcnByZXRlZCBhcyBT
VVNQIGVudHJpZXMuDQo+PiANCj4+IFNpZ25lZC1vZmYtYnk6IFRob21hcyBTY2htaXR0IHNjZGJh
Y2t1cEBnbXgubmV0DQo+PiAtLS0NCj4+IGdydWItY29yZS9mcy9pc285NjYwLmMgfCAxMiArKysr
KysrKysrKysNCj4+IDEgZmlsZSBjaGFuZ2VkLCAxMiBpbnNlcnRpb25zKCspDQo+PiANCj4+IGRp
ZmYgLS1naXQgYS9ncnViLWNvcmUvZnMvaXNvOTY2MC5jIGIvZ3J1Yi1jb3JlL2ZzL2lzbzk2NjAu
Yw0KPj4gaW5kZXggY2E0NWIzNDI0Li5jM2VkMTFmMDQgMTAwNjQ0DQo+PiAtLS0gYS9ncnViLWNv
cmUvZnMvaXNvOTY2MC5jDQo+PiArKysgYi9ncnViLWNvcmUvZnMvaXNvOTY2MC5jDQo+PiBAQCAt
MzMxLDYgKzMzMSwxOCBAQCBncnViX2lzbzk2NjBfc3VzcF9pdGVyYXRlIChncnViX2ZzaGVscF9u
b2RlX3Qgbm9kZSwgZ3J1Yl9vZmZfdCBvZmYsDQo+PiAJICAgIHJldHVybiBlcnI7DQo+PiANCj4+
IAkgIGVudHJ5ID0gKHN0cnVjdCBncnViX2lzbzk2NjBfc3VzcF9lbnRyeSAqKSBzdWE7DQo+PiAr
CSAgLyoNCj4+ICsJICAgKiBUaGUgaG9vayBmdW5jdGlvbiB3aWxsIG5vdCBwcm9jZXNzIENFIG9y
IFNULg0KPj4gKwkgICAqIEFkdmFuY2luZyB0byB0aGUgbmV4dCBlbnRyeSB3b3VsZCBza2lwIHRo
ZW0uDQo+PiArCSAgICovDQo+PiArCSAgY2UgPSAoc3RydWN0IGdydWJfaXNvOTY2MF9zdXNwX2Nl
ICopIGVudHJ5Ow0KPj4gKwkgIGlmIChjZV9ibG9jayAhPSBncnViX2xlX3RvX2NwdTMyIChjZS0+
YmxrKSA8PCBHUlVCX0lTTzk2NjBfTE9HMl9CTEtTWg0KPj4gKyAgICAgICAgICAgICAgfHwgb2Zm
ICE9IGdydWJfbGVfdG9fY3B1MzIgKGNlLT5vZmYpKQ0KPj4gKwkgICAgY29udGludWU7DQo+PiAr
CSAgLyoNCj4+ICsJICAgKiBFbmRpbmcgdXAgaGVyZSBpbmRpY2F0ZXMgYW4gZW5kbGVzcyBsb29w
IGJ5IHNlbGYgcmVmZXJlbmNlLg0KPj4gKwkgICAqIFNvIHNraXAgdGhpcyBiYWQgQ0UuDQo+PiAr
CSAgICovDQo+PiAJfQ0KPj4gDQo+PiAgICAgICBpZiAoaG9vayAoZW50cnksIGhvb2tfYXJnKSkN
Cj4+IC0tDQo+PiAyLjM1LjENCj4gDQo+IFRoaXMgbG9va3MgbGlrZSB0aGUgcGFydCBvZiBteSBy
ZXRyYWN0ZWQgdjIgcHJvcG9zYWwgd2hpY2ggd2FzIGludGVuZGVkIHRvDQo+IGJyZWFrIHRoZSBw
b3NzaWJsZSBlbmRsZXNzIGxvb3AgYnkgc2VsZi1yZWZlcnJpbmcgQ0UgZW50cmllczoNCj4gIERh
dGU6IEZyaSwgMTYgRGVjIDIwMjIgMTM6NTc6MDQgKzAxMDANCj4gIE1lc3NhZ2UtSWQ6IDwzMTk5
MjM4OTYyNzkzMjM0MzMwNkBzY2RiYWNrdXAud2ViZnJhbWUub3JnPg0KPiAgU3ViamVjdDogUHJv
cG9zYWwgdjI6IGZzL2lzbzk2NjA6IFByZXZlbnQgc2tpcHBpbmcgQ0Ugb3IgU1QgYXQgc3RhcnQg
b2YNCj4gICAgICAgICAgIGNvbnRpbnVhdGlvbiBhcmVhDQo+IA0KPiBCdXQgdGhlIHByb2JsZW0g
b2YgQ0UgYW5kIFNUIGF0IHRoZSBzdGFydCBvZiBhIGNvbnRpbnVhdGlvbiBhcmVhIGlzIG5vdA0K
PiBmaXhlZCBieSB0aGUgYWJvdmUuDQo+IFdoYXQgcmVtYWlucyBhZnRlciBwb3N0cG9uaW5nIHRo
ZSBsb29wIGJyZWFrZXIgaXMgKGhvcGVmdWxseSkgYWRkcmVzc2VkIGJ5DQo+IG15IHByb3Bvc2Fs
IHYxOg0KPiAgRGF0ZTogRnJpLCAxNiBEZWMgMjAyMiAxMDo0MjoxMyArMDEwMA0KPiAgTWVzc2Fn
ZS1JZDogPDE5MDIxMzg5NjE3MjI1MTA3NDM0QHNjZGJhY2t1cC53ZWJmcmFtZS5vcmc+DQo+ICBT
dWJqZWN0OiBQcm9wb3NhbDogZnMvaXNvOTY2MDogUHJldmVudCBza2lwcGluZyBDRSBvciBTVCBh
dCBzdGFydCBvZg0KPiAgICAgICAgICAgY29udGludWF0aW9uIGFyZWENCj4gDQo+IC0tLSBncnVi
LWNvcmUvZnMvaXNvOTY2MC5jLmxpZG9uZ19jaGVuX3BhdGNoXzIgIDIwMjItMTItMTUgMTE6NDY6
NTAuNjU0Mjk1OTI0ICswDQo+IDEwMA0KPiArKysgZ3J1Yi1jb3JlL2ZzL2lzbzk2NjAuYy5saWRv
bmdfY2hlbl9wYXRjaF8yX2NlX2ZpeCAgIDIwMjItMTItMTYgMTA6MDU6NTIuOTkwNQ0KPiA5OTI4
MyArMDEwMA0KPiBAQCAtMzM2LDYgKzMzNiwxMiBAQCBncnViX2lzbzk2NjBfc3VzcF9pdGVyYXRl
IChncnViX2ZzaGVscF9uDQo+ICAgICAgICAgICAgfQ0KPiANCj4gICAgICAgICAgZW50cnkgPSAo
c3RydWN0IGdydWJfaXNvOTY2MF9zdXNwX2VudHJ5ICopIHN1YTsNCj4gKw0KPiArICAgICAgICAg
aWYgKGdydWJfc3RybmNtcCAoKGNoYXIgKikgZW50cnktPnNpZywgIkNFIiwgMikgPT0gMA0KPiAr
ICAgICAgICAgICAgIHx8IGdydWJfc3RybmNtcCAoKGNoYXIgKikgZW50cnktPnNpZywgIlNUIiwg
MikgPT0gMCkNCj4gKyAgICAgICAgICAgICAvKiBUaGUgaG9vayBmdW5jdGlvbiB3aWxsIG5vdCBw
cm9jZXNzIENFIG9yIFNULg0KPiArICAgICAgICAgICAgICAgIEFkdmFuY2luZyB0byB0aGUgbmV4
dCBlbnRyeSB3b3VsZCBza2lwIHRoZW0uICovDQo+ICsgICAgICAgICAgICAgY29udGludWU7DQo+
ICAgICAgICB9DQo+IA0KPiAgICAgICBpZiAoaG9vayAoZW50cnksIGhvb2tfYXJnKSkNCj4g4oCU
4oCU4oCU4oCU4oCU4oCU4oCU4oCU4oCU4oCU4oCU4oCU4oCU4oCU4oCU4oCU4oCU4oCU4oCU4oCU
4oCU4oCU4oCU4oCU4oCU4oCU4oCU4oCU4oCU4oCU4oCU4oCU4oCU4oCU4oCU4oCU4oCUDQpTb3Jy
eSBhYm91dCB0aGF0LiBZb3UgYXJlIHJpZ2h0LCBJIHdpbGwgZml4IGl0Lg0KDQpUaGFua3MsDQpM
aWRvbmcNCg0KPiANCj4gDQo+IEJ5c3RhbmRlcnMgcGxlYXNlIG5vdGUgdGhhdCB0aGUgY29ycmVj
dG5lc3Mgb2YgbXkgImNvbnRpbnVlIiBkZXBlbmRzDQo+IG9uIExpZG9uZyBDaGVuJ3MgcGF0Y2gg
Miwgd2hpY2ggY2hhbmdlcyB0aGUgImZvciItbG9vcCB0byBhICJ3aGlsZSItbG9vcA0KPiB3aXRo
IGluY3JlbWVudGF0aW9uIGF0IHRoZSBsb29wJ3MgZW5kOg0KPiANCj4gLSAgZm9yIChlbnRyeSA9
IChzdHJ1Y3QgZ3J1Yl9pc285NjYwX3N1c3BfZW50cnkgKikgc3VhOyAoY2hhciAqKSBlbnRyeSA8
IChjaGFyICopIHN1YSArIHN1YV9zaXplIC0gMSAmJiBlbnRyeS0+bGVuID4gMDsNCj4gLSAgICAg
ICBlbnRyeSA9IChzdHJ1Y3QgZ3J1Yl9pc285NjYwX3N1c3BfZW50cnkgKikNCj4gLSAgICAgICAg
KChjaGFyICopIGVudHJ5ICsgZW50cnktPmxlbikpDQo+ICsgIGVudHJ5ID0gKHN0cnVjdCBncnVi
X2lzbzk2NjBfc3VzcF9lbnRyeSAqKSBzdWE7DQo+ICsNCj4gKyAgd2hpbGUgKGVudHJ5LT5sZW4g
PiAwKQ0KPiAgICAgew0KPiANCj4gLi4uIGxvb3AgY29udGVudCAuLi4NCj4gDQo+ICsgICAgICBl
bnRyeSA9IChzdHJ1Y3QgZ3J1Yl9pc285NjYwX3N1c3BfZW50cnkgKikgKChjaGFyICopIGVudHJ5
ICsgZW50cnktPmxlbik7DQo+ICsNCj4gKyAgICAgIGlmICgoKHN1YSArIHN1YV9zaXplKSAtIChj
aGFyICopIGVudHJ5KSA8IEdSVUJfSVNPOTY2MF9TVVNQX0hFQURFUl9TWikNCj4gKyAgICAgICAg
YnJlYWs7DQo+ICAgICB9DQo+IA0KPiBJbiBjdXJyZW50IGdydWItY29yZS9mcy9pc285NjYwLmMg
d2Ugd291bGQgaGF2ZSB0byBnb3RvIHRoZSBzdGFydCBvZg0KPiB0aGUgbG9vcCBjb250ZW50LCBj
aXJjdW12ZW50aW5nIHRoZSBpbmNyZW1lbnRhdGlvbiBzdGVwIG9mICJmb3IiLg0KPiANCj4gDQo+
IEhhdmUgYSBuaWNlIGRheSA6KQ0KPiANCj4gVGhvbWFzDQo+IA0KDQo=

