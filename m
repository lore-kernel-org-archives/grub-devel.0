Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 187C4C3600B
	for <grub-devel@archiver.kernel.org>; Thu, 27 Mar 2025 20:44:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1txu5T-0007RO-BX; Thu, 27 Mar 2025 16:44:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1txu5R-0007R6-AK
 for grub-devel@gnu.org; Thu, 27 Mar 2025 16:44:25 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1txu5P-0005Z1-0y
 for grub-devel@gnu.org; Thu, 27 Mar 2025 16:44:25 -0400
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 52RJtt9g031921;
 Thu, 27 Mar 2025 20:43:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 corp-2023-11-20; bh=pj3TCKQpf60T6VjZcfzZY+Fh3CV4RDm1WuoYVTDVkv8=; b=
 kPlzypY9KCkiLo3qQjEqswkEXfEPji//i8cNhKZd3jIeq8zIzIwgyKcz33Yb+VD1
 ZGCzw2Exmm9M/VHNUOn4zcTlJlFqc7h1kDc8Bh44W0Jc835VMCYLRnkmT8E0JfaP
 CUjGW+vZLkEDDoRVr8SF8E1jJt/oUhOXBvd8/QRU/f3IYnLwxSHPzbk22HmRlq09
 oDI7dBQlWitYJEv+KIMpmUZG6bhYXSu4WhD3R/z7wNpxPrsmekk0J6loP9N6sFuJ
 Mh3jra20FCWQjTNaHabWCJ0Qk4OywC+0qTbC5MsCnoTCsZNLZACyx9XAydftHEft
 yJ8o9P1wawvsB5nBplwFeQ==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 45hn8bdv2f-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 27 Mar 2025 20:43:40 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 52RJXNgt008185; Thu, 27 Mar 2025 20:43:39 GMT
Received: from nam11-co1-obe.outbound.protection.outlook.com
 (mail-co1nam11lp2177.outbound.protection.outlook.com [104.47.56.177])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 45jj6xjtqs-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 27 Mar 2025 20:43:38 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nx+NBs6fvjYlUxtKzq+zLhKYCIKKlgvhXckTFUyftawntNL6KgmK0K0NRPO53G2w8Olk4YL8fstmVwOe2RMUv+5ig6KRq855iRNKy/jrdkPJcDUtjq92cUrIIUBmQdHi69B7J9kCVanpN1u8GUnjR4eL3f1y88nbWTMU14w5cXJvqsk02Sd/MKKqxRY1UddI4TKlfmACj7CqjsiwxMADMcMY8FoHzYyP2wjKPrgSWjhKEKNUeGR762GtCt11nC4QzBBdxcVk7CGkqFkoAlZ2JpqkN/iPzGTjz1Mkz6DLVJMvci3+qvSz1hXKroXiIbQEMG3cr/W2qLs7jUSjvggAuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pj3TCKQpf60T6VjZcfzZY+Fh3CV4RDm1WuoYVTDVkv8=;
 b=xw0rWrjpLejhSwxCJ1ndn/nBCiGZ+s/6F9G2bUatQ3dlBVbiDIgJfJnDmxnP72u8QK4IINOMITKcKoInfIAX5aG9SQEzQlcpP/K5KoPibdZ1NeDx8iZdo7oHTUCtCsaPCY/y4p0o7iqafRfT9MDGrU9VqpvsmKWGQytYfp/EHNguwxFmc+TdJ2azReVnGyeyg55bWfUhusG6un127a9tNXS9xf8bcC5+6Ow5QmaEmQVpfNaxXOwLsomIUVQehZS6zsgv3qRAzEGtqCT1zsrKqe3WODNwALbHhr917AKmbq+cDHqzS0j4s4ZuZDLmxMlbxf+CLBK1thY8rFGvDzvMNQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pj3TCKQpf60T6VjZcfzZY+Fh3CV4RDm1WuoYVTDVkv8=;
 b=XVRweu8FCdMshJrF4QHDCgsOmgrXLwWw3z49G6ZrGGAZqqHc/lFi3lfkG5hTQcN0JQQ5KEudI3C40enGwupgx1VB4RX1IQ2KHiZt+S5pijTwZDldbQC1HvwCd2GDqFGvlESJb//Vtr/dCzaUqiFdQb0G/aveReSYSCr6DeYIsls=
Received: from IA1PR10MB6830.namprd10.prod.outlook.com (2603:10b6:208:426::13)
 by CH0PR10MB5164.namprd10.prod.outlook.com (2603:10b6:610:da::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8534.44; Thu, 27 Mar
 2025 20:43:25 +0000
Received: from IA1PR10MB6830.namprd10.prod.outlook.com
 ([fe80::434d:c2c8:9c63:41f9]) by IA1PR10MB6830.namprd10.prod.outlook.com
 ([fe80::434d:c2c8:9c63:41f9%4]) with mapi id 15.20.8534.043; Thu, 27 Mar 2025
 20:43:25 +0000
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Subject: RE: [PATCH v2 3/3] blsuki: Add uki command to load Unified Kernel
 Image entries
Thread-Topic: [PATCH v2 3/3] blsuki: Add uki command to load Unified Kernel
 Image entries
Thread-Index: AQHbnVW0f2PMFfvTpUSlL4Ry/SaQMbOFLFKAgAJJ8BA=
Date: Thu, 27 Mar 2025 20:43:25 +0000
Message-ID: <IA1PR10MB68301BE778ED45723089760FBCA12@IA1PR10MB6830.namprd10.prod.outlook.com>
References: <20250325071516.1239583-1-alec.r.brown@oracle.com>
 <20250325071516.1239583-4-alec.r.brown@oracle.com>
 <CAEaD8JN+RzUGxY3q_9kpUgmSNxCjsWC6q=fweRVKNNYAnduQYQ@mail.gmail.com>
In-Reply-To: <CAEaD8JN+RzUGxY3q_9kpUgmSNxCjsWC6q=fweRVKNNYAnduQYQ@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA1PR10MB6830:EE_|CH0PR10MB5164:EE_
x-ms-office365-filtering-correlation-id: 267d62af-fee5-46e4-48e1-08dd6d7005b4
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0; ARA:13230040|1800799024|376014|366016|38070700018;
x-microsoft-antispam-message-info: =?utf-8?B?WnM1Q05rRjFvblZxZU1BbUVLU2cxYjB1dXdKUnJUUEdHTGV6Z0phRDlGUVA3?=
 =?utf-8?B?YkhNTnpZK0wxeDEwdVVTcGRmamU3TXRGVWxKcWpqVXVuckxMTTN4eHIyY1Jp?=
 =?utf-8?B?NzAxSmhQMlhIL1dkU3U0WWU1dnJYRnhzbXVBaVJCMGk4RHBacWI4V0hmTFBY?=
 =?utf-8?B?by9ZU3RXdmdhcFpPanVURndhdnZRUEM2bTBWMUhvdjRUdGp4alhraFZqRmpD?=
 =?utf-8?B?ai93em44cWt0V0FlSk51Q1NPQURVbmExblVPanprVkJKR0t1Vzl3RVo5M25J?=
 =?utf-8?B?Y2d1R0VnRno5ZC8yeXZlbkRvMFNDb1Vndm82dHZ0anJLUjZKa3c0SkRicjZV?=
 =?utf-8?B?VDVadkJmTDZmZVJYM0Zic0lpWTlZVWdLbm9KbkxHUC9QazZFdklvZSthOStM?=
 =?utf-8?B?akF0ZzU4NHh3b3RmQlhseDFadWtKNU1FOUNjNEFoQjZueG9MRGpVcFpFOFdI?=
 =?utf-8?B?bUVNNldCdWQvclpTVCtkOWNaaTRyMFkxdDJOcWVVS2d3cDI4bTBJbWJ4c09q?=
 =?utf-8?B?NzR6MW45TTdSd292UVZuc1dGR0swdkZMbXhoazNkSllqQzFGN1JjQjVCNGJY?=
 =?utf-8?B?bUxpRTlHSTZZTGdQaU1tU0tCVHM0SFJRUzB6Z0dHUGRCVVMvRktTVjZvQUtG?=
 =?utf-8?B?Rm9UZGpFV1pkRkdYRENRTTBuczBsZXFDS2NFZWl3dC9ZY2EwYktaMkdVSEM1?=
 =?utf-8?B?VE1zVCsyNTcvMDZPUGhuTnBjUHJZYm83QUlrRDUxVm1lVEx4dUduMWVRMzZT?=
 =?utf-8?B?RFFOU2RGN2NZVzJEQzBmcTFCNTFlbzRYbXZxZXRQZm80RlZJQVBYV1ZoUUY0?=
 =?utf-8?B?TVZlM2JNM04ydmtwd3hSQ0kzTTcrL2hlZXg4bGNKTmRWUUNmMytWNDMyY0oz?=
 =?utf-8?B?YnZDUk9BRW9IQzh6UWZsb1pZcW5KemlzUnViSXpVZ1pPeXlvTHdlZDZYaVpm?=
 =?utf-8?B?ckdmTkplbzZJZlpDVnpWVjhSR0V3TXAraGtsbXEybkJDZ1d1WVRIR2VHdm5m?=
 =?utf-8?B?NVJ0L2hHVDFodGdVV3BjQmp5VkxNODFqbUpXdHY2TS8xY0VUdFU1WGxGUTJt?=
 =?utf-8?B?TUY3dCtlemRVaVRxU0twTkF6d0dieTgvaVRIb2pvdU1pNjdQUEgrQ0Y1cnl4?=
 =?utf-8?B?ZURtanY0UEhjS3NpQjVhdkVaM2tISGJIY0ZQVmltRFErd3VHWTdSNUdod1ly?=
 =?utf-8?B?a09mL0tndGxoWVFNb3JmdUlGUUhRVzRVV050UGxNWldmNFJUWncxN2hpSmN1?=
 =?utf-8?B?Z2sva2plOGxjczlIWUsvUnNnTTkvdXJkZ0VMcjlGNjFHbDYrNXd6clZBSGNK?=
 =?utf-8?B?cld6ZnhvR1ZoZVJ3QlRKQW5JY2wzZnJ6S0hDbDVsd3Brb01tSXpqVzIxTDhL?=
 =?utf-8?B?NzlGdXd4Sk1wOGxiOHJtYzVlbEx3MDI4eXhveEc5S3RPMkdsMFdRZVE4K3hV?=
 =?utf-8?B?WFYrb3JwYTM5TTVlQ0FNalB5RVJjQXNjTWRmWWtKTmFRUDAzckQzamNFdGpQ?=
 =?utf-8?B?RzhSVVhMeFNQZitHMXRVMHh3Q1h5MVYyTy9Od2JrZXhHZHl3RWZnVWNOQ3R4?=
 =?utf-8?B?M2U0ZW9qRys3TDZwcVM5b1FrOHNmUWdBeHlnY2sxdlZLUlFQemRTejRDbWtr?=
 =?utf-8?B?RjA5b0d0eVVaQ0Ztbk5TMTVmWkxEQ1hFNENHR1lnTXRnMysyY05aei9DNmU3?=
 =?utf-8?B?ZnJJQitHQ1hIeU9aQ2wvNm1NUVhlZGlHM09KQ3ZOTUY1UGtvQ1ZKV1c0ZUtG?=
 =?utf-8?B?NDFmcDI3bUpNazFkOE5oaDFLRmFZUi8wUCtDTmV4ZkxGcGY3TzhmbnhlTk5x?=
 =?utf-8?B?MEowQWZqeTdIQ2FMVm9La09IVytMekpFWGRnbHBJMzJpcE85VHJDZmpON0lW?=
 =?utf-8?B?UEtkMGQ4TWM2QVJTaEVxZTVua3lIZUNWazVZQnVPYmJSdklJbkRobjBqSDB2?=
 =?utf-8?Q?8ROWQ2yvcARpaG1zNWXtexLWj8BQ1/Bh?=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA1PR10MB6830.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(38070700018); DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?RXNObEZ3SjBzYlRpSmQ1ZVJUYTZaclpkckI0eGh5emFZRnBFZUh5TjRuTVJx?=
 =?utf-8?B?ditZYjRmYXZRKzdzZkNUTjJ1RXBlQWFPVnlJUVlFaW83OTJEQ0FVL01rUlpM?=
 =?utf-8?B?UTNzM09seGowWE1sOVlaemRsY1VXWXFLQTV0V3NrVTFsOWEyZ3QwQkJaL0Na?=
 =?utf-8?B?REpKdHBCWnNvK0l1VzRPb0pQZ0tKaWthSUc5TlZiREdnV3BmUnN0cU5ZZHp4?=
 =?utf-8?B?cktwNG56QzNXUzlvZ2NXdHVkTFMxbzNjMDBUa1JUWXdRTWNKSnNqd2M2eXkv?=
 =?utf-8?B?SWVVSHBjK2VKTklIdEhJMzZxSklFSXdMT3JyTlBPbXFiTUdiNWlxU0c2RUJw?=
 =?utf-8?B?NXd5Mnd2WDFodnBCZVV1M0ZQZVZlQTAralFXaHBLUUZxcE94Nkt4SlhnMStX?=
 =?utf-8?B?WENzUkkrUlF0ZHhhSVlUaFZxUnBiaFFrSHVPN3pKYXE2dlNRblpUT2NURnRn?=
 =?utf-8?B?OWZWaGNMa2VYdUk2R0N5WHJpZk5lK242VDNSa2VQazNZcUI5MEc4MHdpVGNG?=
 =?utf-8?B?WHhhMlZEMVNhbzNjQXZ1RjVTRnh6UmJxb1M3Z2l1bGxmOXF5Z052bDJ2MWRX?=
 =?utf-8?B?Tk55TU5CQlNMMkxOOTRSUng0QzYyVSthck5xb1l6ZGRVN1VqaHJ5ZlhTL01u?=
 =?utf-8?B?RE51UjdLbmVobG1xakFsYTVON0VDZFFEYVFFVm5kK29yanFvelFZckQ2aDNy?=
 =?utf-8?B?aXh3KzVtWXo4dGcvMjhhNXlnZDZIWGhHeUROQ1k4NlhXVW9sVHpvaUw5R3NW?=
 =?utf-8?B?dXZ5QlpOb0NhMmwrNTFLak9MYlZRTEtTWk5rYmFyUU95cVdoQk5TVy9odkNB?=
 =?utf-8?B?Z0s1WkpyK3dWQXc2MWxkOFd2dFhocUFEMGt5QkJ5bkZyT0oyWDRrVnZUOS9I?=
 =?utf-8?B?T3Y3RTRVZmFXZS9aZHI1UUN1b0pvbnNlaFFQakx6VU9RWDBZQUViRWFxTFBo?=
 =?utf-8?B?WDBWRHFLaFRyeEVpQ2J3Z0oyTXhxV2FUZ2NCZ0swc251YVZhSUhmWFZtTnlJ?=
 =?utf-8?B?ZXY3dldpSTU3dXQ1aVlMQm9wN1VYaHpWYVFXVWd2Q2IxcU95UmhPRXF6N3RI?=
 =?utf-8?B?eGVBYjF2ejI0aEpuMldmdklhckFIMnNISGdHOVh6RFVvQWYwOGpJczFxZUpy?=
 =?utf-8?B?Z2I4Q3V1ckcyN1krcUlYb1hmVUU4bEhSNmdtTkhKSitnZzE3YVFKWnhaQ0hv?=
 =?utf-8?B?QWY4UC9ObTFoK2pyK3kra3NHU2hqRmd2aXRZODU2ejVlTUxLSDM1MnF0Z1N0?=
 =?utf-8?B?UU1zUEpHZUNHeUE2bC9RZFdWdlNjbmZ1VFE3N3JqRlJPSzlOeFB1dE1Ec01k?=
 =?utf-8?B?SHA3L3d1elJlcWkyMDU3WFBJSWNtQ3lITXpMem1CT2FVY0cxZlF3MmQzeklU?=
 =?utf-8?B?NzA5WUFNM21xbnNHb21PSzVkcERndlNGWUo0OVJmRDZqeVZqTm1jQ0FpWndU?=
 =?utf-8?B?Wm9JVGhXUGhWeWNMWE8vdFVqTjZoVkZRRVNZVkRIRjJqNnRnWWdMYUk2cFJI?=
 =?utf-8?B?NXZKVXY0TTJEZWVtOUpkNFhSbnlpeGYzOHc2YlRpTmFodmZSVUM0UVhDSk12?=
 =?utf-8?B?cFMvK2MxeVp5dFlUL1N4WFVvTUxBYXVMcXFjdk96RWVIeHVKa0gwanNPSjVv?=
 =?utf-8?B?c3FkMWJiNjl6UlVWTFFIWmhZMnkxNnAyWWh3aHpMZjNhdjI5VkhXZnpWOW1v?=
 =?utf-8?B?bldQaE9jV2NtSE5mUXl4V0NpQWRiVFF4b1FHZGdQeUNOVU10WHpVS0ZzZzhu?=
 =?utf-8?B?UEMzTWZwRHd4R0lJbFdUcnhDSFZNOUl1UFJLZmx0V2VwbzVqTnROMSszZFpK?=
 =?utf-8?B?OHdMNWtsUDFNY3I2c0IyelRXU2RpeGdqL2ZsTlJqWDRHa0MyUm5qZkhXNmI3?=
 =?utf-8?B?Qm1hSjRoN0tMZ1JhVTlkU3pUeTd4enkzOEhBcmRKam9WV2hEamUxVUsxWm94?=
 =?utf-8?B?VDBmOWcwQTNTOUJuVG5nRjV5Z1h0NEdZN2QrT0g3QkVVdytacmVNS1FsMFN2?=
 =?utf-8?B?Vk1EQytYc3VNYWdpaS96MDdWRXhrcjlUWldUUkluKzdMSGZycHRYNDhSK29t?=
 =?utf-8?B?UUQ3NElaVWl0cFlBV2Y4Qi9Wcmx6VllxSHpubEtnaVpNUHNVSi9MU2RPTC8x?=
 =?utf-8?Q?NEEQCpBj3BSXcrxn2tFC3zGRx?=
MIME-Version: 1.0
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 1DD55311yHsPrlGo0+T3YRwgzyW5AHmQ37/ae/Yb0nGN+ftazo3VbMjs+7Q5kZ+dGIvd6FAwKuflXalW4Yw30CPklBaJ4SLKE5o+jVCxTctMU1hdft041QGvv2MdlIegw28d+7Wq4LjtCxsZQRCtlU8e9RTXqIhe7ThiWuRSlo+1PRIr7xb+2E428sN2WWcDwAZrHtpBGiXbcXHk2BZ+u84jZZJnBa2crPcg7ZzyWSw+LWB9lIVV2SZWgPzN4xEpu+dfd3upz9LxqIxugK2IUpzDMqAlasn0Cx1v+MzAXo9mdLkFiCOmvxqmTXfl/kG3lt60HGkTWH5dTGaezUaWzVw9D/Y0nr0SJ/imCUbkB3lmws77vzwiOYLccqviXUT6poRULlqJQ9I7hPyo0DXn0l6b0MMYXypppCXjGWt31tCJTVInbQYQnF5Mzm92RoRBH1mBcWbL2B/JPSXTLXx/BgEzH73SWNMWk8Nnfw7gASsOEtBY0CaMY9LsNW1d0HwotrYyLfZ1ex7/BAFUFi0oux4RopjMtSVQreXiP2rAKXWzCh9pprWasQH497eqfLkH94/EmzZXBIN4V0HhTg4+r4oN0rjnfOJ9PrWGMAtEw+I=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA1PR10MB6830.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 267d62af-fee5-46e4-48e1-08dd6d7005b4
X-MS-Exchange-CrossTenant-originalarrivaltime: 27 Mar 2025 20:43:25.5889 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Ib6iN23I5CSVCiH1pHJkdvPvkiTxL+Qif8GJhrhYMkvQ+XyUbjQ4WwzSV/sTZnW4HaEXyu3xXIs7CO3dKsRc1g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR10MB5164
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1095,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-03-27_04,2025-03-27_02,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 mlxlogscore=999 adultscore=0
 phishscore=0 suspectscore=0 malwarescore=0 spamscore=0 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2502280000
 definitions=main-2503270140
X-Proofpoint-GUID: 6nly95j2WuXYukhqJ5UZ3Z_HufOI8bew
X-Proofpoint-ORIG-GUID: 6nly95j2WuXYukhqJ5UZ3Z_HufOI8bew
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=alec.r.brown@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
From: Alec Brown via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Alec Brown <alec.r.brown@oracle.com>,
 The development of GRUB 2 <grub-devel@gnu.org>,
 "christopher.obbard@linaro.org" <christopher.obbard@linaro.org>,
 Daniel Kiper <daniel.kiper@oracle.com>,
 Jan Setje-Eilers <jan.setjeeilers@oracle.com>,
 Mate Kukri <mate.kukri@canonical.com>, Peter Jones <pjones@redhat.com>,
 Ross Philipson <ross.philipson@oracle.com>,
 "93sam@debian.org" <93sam@debian.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkLCBNYXIgMjYsIDIwMjUgYXQgNTo0MyBBTSwgVmxhZGltaXIgJ3BoY29kZXInIFNlcmJp
bmVua28gPHBoY29kZXJAZ21haWwuY29tPiB3cm90ZToNCj4+DQo+Pg0KPj4NCj4+ICsjaWZkZWYg
R1JVQl9NQUNISU5FX0VGSQ0KPj4gKyNpbmNsdWRlIDxncnViL2VmaS9lZmkuaD4NCj4+ICsjaW5j
bHVkZSA8Z3J1Yi9lZmkvZGlzay5oPg0KPj4gKyNpbmNsdWRlIDxncnViL2VmaS9wZTMyLmg+DQo+
PiArI2VuZGlmDQo+PiArDQo+Pg0KPiBDYW4gVUtJIHdvcmsgd2l0aG91dCBFRkk/IEkgdGhpbmsg
b2Ygc2NlbmFyaW8gb2YgcHV0dGluZyBlLmcuIEVGSSBkaXNrIGludG8NCj4gY29yZWJvb3Qgb3Ig
QklPUyBtYWNoaW5lLg0KDQpObyBVS0kgb25seSB3b3JrcyBFRkkgc3lzdGVtcy4NCg0KPg0KPj4g
IEdSVUJfTU9EX0xJQ0VOU0UgKCJHUEx2MysiKTsNCj4+DQo+PiAgI2RlZmluZSBHUlVCX0JMU19D
T05GSUdfUEFUSCAiL2xvYWRlci9lbnRyaWVzLyINCj4+ICsjZGVmaW5lIEdSVUJfVUtJX0NPTkZJ
R19QQVRIICIvRUZJL0xpbnV4Ig0KPj4gKw0KPj4gKyNkZWZpbmUgR1JVQl9CTFNfQ01EIDENCj4+
ICsjZGVmaW5lIEdSVUJfVUtJX0NNRCAyDQo+PiArDQo+PiArc3RhdGljIGludCBjbWRfdHlwZSA9
IDA7DQo+Pg0KPiBDYW4gd2UgbWFrZSB0aGlzIGludG8gYW4gZW51bT8NCg0KU3VyZSB0aGluZyEN
Cg0KPg0KPj4NCj4+DQo+Pg0KPj4gKyAgaWYgKHBlLT5vcHRpb25hbF9oZWFkZXIubWFnaWMgIT0g
R1JVQl9QRTMyX05BVElWRV9NQUdJQykNCj4+ICsgICAgew0KPj4gKyAgICAgIGVyciA9IGdydWJf
ZXJyb3IgKEdSVUJfRVJSX05PVF9JTVBMRU1FTlRFRF9ZRVQsICJub24tbmF0aXZlIGltYWdlDQo+
PiBub3Qgc3VwcG9ydGVkIik7DQo+Pg0KPiBNYXliZSBpdCdzIGEgYmFkIGtlcm5lbCBhbmQgbm90
IG5vdCBpbXBsZW1lbnRlZCB5ZXQ/IExhdGVyIGluZGljYXRlcyB0aGF0DQo+IHNpY2sgYSBjb25m
aWcgaXMgdmFsaWQsIGp1c3Qgbm90IHN1cHBvcnRlZCB5ZXQuIElzIGl0IHNvPw0KDQpBaC4gSSBj
b3BpZWQgdGhpcyBlcnJvciBmcm9tIGEgY29tcGFyaXNvbiB0aGF0IGNoZWNrcyB0aGUgc2FtZSBt
YWdpYyBudW1iZXIgaW4NCmdydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMuIEknbGwgYWRqdXN0
IHRoaXMgZXJyb3Igc3RhdGVtZW50Lg0KDQo+DQo+PiArDQo+PiArc3RhdGljIGNoYXIgKg0KPj4g
K3VraV9yZWFkX29zcmVsIChjaGFyICpjb250ZW50LCBncnViX29mZl90ICpwb3MsIGNoYXIgKipr
ZXlfcmV0LCBjaGFyDQo+PiAqKnZhbF9yZXQpDQo+PiArew0KPj4gKyAgY2hhciAqbGluZTsNCj4+
ICsgIGNoYXIgKnZhbHVlOw0KPj4gKyAgZ3J1Yl9zaXplX3QgbGluZWxlbjsNCj4+ICsNCj4+ICsg
c2tpcDoNCj4+ICsgIGxpbmUgPSBjb250ZW50ICsgKnBvczsNCj4+ICsgIGlmICgqbGluZSA9PSAn
XDAnKQ0KPj4gKyAgICByZXR1cm4gTlVMTDsNCj4+ICsNCj4+ICsgIGxpbmVsZW4gPSAwOw0KPj4g
KyAgd2hpbGUgKGxpbmVbbGluZWxlbl0gIT0gJ1wwJyAmJiAhZ3J1Yl9zdHJjaHIgKCJcblxyIiwg
bGluZVtsaW5lbGVuXSkpDQo+Pg0KPiBXaGlsZSBJIHJlY29nbml6ZSB0aGUgZWxlZ2FuY2Ugb2Yg
c3RyY2hyLCB3ZSBkb24ndCB1c2UgdGhpcyB0cmljayBpbiB0aGUNCj4gY29kZSBhbmQgaXQgbWFr
ZXMgaXQgbW9yZSBkaWZmaWN1bHQgdG8gcmVhZC4gQ2FuIHlvdSB1c2UgMiBjb21wYXJpc29ucw0K
PiBpbnN0ZWFkPw0KDQpTdXJlIEknbGwgZG8gdGhhdCBpbnN0ZWFkLg0KDQo+DQo+PiArICAgIGxp
bmVsZW4rKzsNCj4+ICsNCj4+ICsgIC8qIE1vdmUgcG9zIHRvIHRoZSBuZXh0IGxpbmUgKi8NCj4+
ICsgICpwb3MgKz0gbGluZWxlbjsNCj4+ICsgIGlmIChjb250ZW50Wypwb3NdICE9ICdcMCcpDQo+
PiArICAgICgqcG9zKSsrOw0KPj4gKw0KPj4gKyAgLyogU2tpcCBlbXB0eSBsaW5lICovDQo+PiAr
ICBpZiAobGluZWxlbiA9PSAwKQ0KPj4gKyAgICBnb3RvIHNraXA7DQo+PiArDQo+PiArICBsaW5l
W2xpbmVsZW5dID0gJ1wwJzsNCj4+ICsNCj4+ICsgIC8qIFJlbW92ZSBsZWFkaW5nIHdoaXRlIHNw
YWNlICovDQo+PiArICB3aGlsZSAoZ3J1Yl9zdHJjaHIgKCIgXHQiLCAqbGluZSkpDQo+Pg0KPiBE
aXR0bw0KPg0KPj4gKyAgICB7DQo+PiArICAgICAgbGluZSsrOw0KPj4gKyAgICAgIGxpbmVsZW4t
LTsNCj4+ICsgICAgfQ0KPj4gKw0KPj4gKyAgLyogUmVtb3ZlIHRyYWlsaW5nIHdoaXRlc3BhY2Ug
Ki8NCj4+ICsgIHdoaWxlIChsaW5lbGVuID4gMCAmJiBncnViX3N0cmNociAoIj0iLCBsaW5lW2xp
bmVsZW4gLSAxXSkpDQo+PiArICAgIGxpbmVsZW4tLTsNCj4+DQo+IENvbW1lbnQgZG9lc24ndCBt
YXRjaCB3aGF0IHJlYWxseSBoYXBwZW5zIGhlcmUuIEFsc28gc3RyY2hyIHdpdGggc2luZ2xlDQo+
IGNoYXJhY3RlciBzdHJpbmcgbWFrZXMgbm8gc2Vuc2UuDQo+DQo+PiArICBsaW5lW2xpbmVsZW5d
ID0gJ1wwJzsNCj4+ICsNCj4+ICsgIGlmICgqbGluZSA9PSAnIycpDQo+PiArICAgIGdvdG8gc2tp
cDsNCj4+ICsNCj4+ICsgIC8qIFNwbGl0IGtleS92YWx1ZSAqLw0KPj4gKyAgdmFsdWUgPSBsaW5l
Ow0KPj4gKyAgd2hpbGUgKCp2YWx1ZSAhPSAnXDAnICYmICFncnViX3N0cmNociAoIj0iLCAqdmFs
dWUpKQ0KPj4gKyAgICB2YWx1ZSsrOw0KPj4NCj4gRGl0dG8NCj4NCj4+ICsgIGlmICgqdmFsdWUg
PT0gJ1wwJykNCj4+ICsgICAgZ290byBza2lwOw0KPj4gKyAgKnZhbHVlID0gJ1wwJzsNCj4+ICsg
IHZhbHVlKys7DQo+PiArICB3aGlsZSAoKnZhbHVlICE9ICdcMCcgJiYgZ3J1Yl9zdHJjaHIgKCI9
IiwgKnZhbHVlKSkNCj4+ICsgICAgdmFsdWUrKzsNCj4+DQo+IERpdHRvDQo+DQo+Pg0KPj4gKyAg
aWYgKGdydWJfbXVsIChhcmdjICsgMSwgc2l6ZW9mIChjaGFyICopLCAmc2l6ZSkpDQo+PiArICAg
IHsNCj4+ICsgICAgICBncnViX2Vycm9yIChHUlVCX0VSUl9PVVRfT0ZfUkFOR0UsIE5fKCJvdmVy
ZmxvdyBkZXRlY3RlZCBjcmVhdGluZw0KPj4gYXJndiBsaXN0IikpOw0KPj4NCj4gTm90IHdvcnRo
IHRyYW5zbGF0aW5nLiBHZW5lcmFsbHkgdGhlIGNvZGUgd2hpY2ggaXMgb25seSB0byBndWFyZCBh
Z2FpbnN0DQo+IG1hbGljaW91cyBpbnB1dCBpcyBub3Qgd29ydGggdHJhbnNsYXRpbmcNCj4NCj4+
ICsgICAgICBnb3RvIGZpbmlzaDsNCj4+ICsgICAgfQ0KPj4gKyAgYXJndiA9IGdydWJfbWFsbG9j
IChzaXplKTsNCj4+ICsgIGlmIChhcmd2ID09IE5VTEwpDQo+PiArICAgIHsNCj4+ICsgICAgICBn
cnViX2Vycm9yIChHUlVCX0VSUl9PVVRfT0ZfTUVNT1JZLCAiZmFpbGVkIHRvIGFsbG9jYXRlIGFy
Z3YgbGlzdCIpOw0KPj4NCj4gR3J1Yl9tYWxsb2MgYWxyZWFkeSBzZXRzIGVyciBuby4NCj4NCj4+
ICsgICAgICBnb3RvIGZpbmlzaDsNCj4+ICsgICAgfQ0KPj4gKyAgYXJndlswXSA9IHRpdGxlOw0K
Pj4gKyAgYXJndlthcmdjXSA9IE5VTEw7DQo+PiArDQo+PiArICBzcmMgPSBncnViX3hhc3ByaW50
ZiAoImluc21vZCBjaGFpblxuIg0KPj4NCj4gV2h5IGRvIHlvdSBuZWVkIGluc21vZD8gRGlkbid0
IGF1dG9tYXRpYyBpbnNtb2Qgd29yaz8NCg0KSSBkaWRuJ3QgcmVhbGl6ZSB0aGVyZSB3YXMgYW4g
YXV0b21hdGljIGluc21vZC4gSSBqdXN0IHRlc3RlZCB0aGlzIHdpdGhvdXQgdGhlDQppbnNtb2Qg
Y2FsbCBhbmQgeW91IGFyZSBjb3JyZWN0IHRoYXQgSSBkb24ndCBuZWVkIHRoaXMuDQoNCj4NCj4+
ICsgICAgICAgICAgICAgICAgICAgICAgICJjaGFpbmxvYWRlciAoJXMpJXMvJXMlcyVzXG4iLA0K
Pj4gKyAgICAgICAgICAgICAgICAgICAgICAgZW50cnktPmRldmlkLCBlbnRyeS0+ZGlybmFtZSwN
Cj4+ICsgICAgICAgICAgICAgICAgICAgICAgIGVudHJ5LT5maWxlbmFtZSwgb3B0aW9ucyA/ICIg
IiA6ICIiLCBvcHRpb25zID8NCj4+IG9wdGlvbnMgOiAiIik7DQo+Pg0KPiBDYW4gd2UgaGF2ZSBh
IExpbnV4IHZhcmlhbnQgZm9yIG5vbi1FRkk/DQo+DQo+Pg0KPj4NCj4+ICAgIC8qDQo+PiAgICAg
KiBJZiB3ZSBhcmVuJ3QgYWJsZSB0byBmaW5kIEJMUyBlbnRyaWVzIGluIHRoZSBkaXJlY3Rvcnkg
Z2l2ZW4gYnkNCj4+IGluZm8tPmRpcm5hbWUsDQo+PiAgICAgKiB3ZSBjYW4gZmFsbGJhY2sgdG8g
dGhlIGRlZmF1bHQgbG9jYXRpb24gIi9ib290L2xvYWRlci9lbnRyaWVzLyIgYW5kDQo+PiBzZWUg
aWYgd2UNCj4+IC0gICAqIGNhbiBmaW5kIHRoZSBmaWxlcyB0aGVyZS4NCj4+ICsgICAqIGNhbiBm
aW5kIHRoZSBmaWxlcyB0aGVyZS4gSWYgd2UgY2FuJ3QgZmluZCBVS0kgZW50cmllcywgZmFsbGJh
Y2sgdG8NCj4+ICsgICAqICIvYm9vdC9lZmkvRUZJL0xpbnV4Ii4NCj4+ICAgICAqLw0KPj4NCj4g
V2hhdCdzIHRoZSBwdXJwb3NlIG9mIGZhbGxiYWNrPyBJdCdzIG5vdCB3aGF0IHVzZXIvc2NyaXB0
IGhhcyByZXF1ZXN0ZWQuIEl0DQo+IG5lZWRzIHRvIGJlIGF0IHZlcnkgbGVhc3QgZGlzYWJsZWFi
bGUNCg0KVGhlIGZhbGxiYWNrIGNvZGUgd2FzIGZyb20gc29tZSBvZiB0aGUgb2xkIGJsc2NmZyBj
b2RlIEkgd2FzIHdvcmtpbmcgd2l0aCBhbmQNCkkgYWRkZWQgdGhlIFVLSSBkZWZhdWx0IGRpcmVj
dG9yeS4gSSdsbCBhZGQgYW4gb3B0aW9uIGluIGNhc2UgdGhlIHVzZXIgd2FudHMNCnRoaXMgYmVo
YXZpb3IuDQoNCj4NCj4+DQo+Pg0KPj4gKyAgICAgICB9DQo+PiArICAgICAgZWxzZSBpZiAoY21k
X3R5cGUgPT0gR1JVQl9VS0lfQ01EKQ0KPj4gKyAgICAgICB7DQo+PiArI2lmZGVmIEdSVUJfTUFD
SElORV9FRkkNCj4+ICsgICAgICAgICBncnViX2VmaV9sb2FkZWRfaW1hZ2VfdCAqaW1hZ2U7DQo+
PiArICAgICAgICAgaW1hZ2UgPSBncnViX2VmaV9nZXRfbG9hZGVkX2ltYWdlIChncnViX2VmaV9p
bWFnZV9oYW5kbGUpOw0KPj4gKyAgICAgICAgIGRldmlkID0gZ3J1Yl9lZmlkaXNrX2dldF9kZXZp
Y2VfbmFtZSAoaW1hZ2UtPmRldmljZV9oYW5kbGUpOw0KPj4gKyNlbmRpZg0KPj4NCj4gVGhpcyB1
c2VzIGdydWIgaW1hZ2UgbG9jYXRpb24uIFdoYXQgYWJvdXQgYSBzY2VuYXJpbyB3aGVuIGJvb3Rl
ZCBmcm9tDQo+IGV4dGVybmFsIGRyaXZlIGFuZCBJIHdhbnQgdG8gYm9vdCBpbnRvIGluc3RhbGwg
b24gcHJpbWFyeSBkaXNrPw0KDQpNYXliZSBJIG1pZ2h0IG5vdCB1bmRlcnN0YW5kIHRoaXMgc2Nl
bmFyaW8gdmVyeSB3ZWxsLCBidXQgd291bGQgaXQgYmUgYmV0dGVyDQp0byBsb2FkIHRoZSBVS0kg
ZGlyZWN0b3J5IHVzaW5nIHRoZSAiLS1wYXRoIiBvcHRpb24/IFRoaXMgYml0IG9mIGNvZGUgaXMN
CnRyeWluZyB0byBsb2NhdGUgdGhlIEVGSSBzeXN0ZW0gcGFydGl0aW9uIG9mIHRoZSBkZWZhdWx0
IGRpcmVjdG9yeS4gSSdtIG5vdA0KZW50aXJlbHkgc3VyZSB0aGUgYmVzdCB3YXkgdG8gZmluZCB0
aGUgZGVmYXVsdCBkaXJlY3RvcnkgaWYgaXQgd2VyZSB0byBiZSBvbg0KYSBkaWZmZXJlbnQgZHJp
dmUuDQoNCj4NCj4+DQo+PiArc3RhdGljIGdydWJfZXJyX3QNCj4+ICtncnViX2NtZF9ibHNjZmcg
KGdydWJfZXh0Y21kX2NvbnRleHRfdCBjdHh0LCBpbnQgYXJnYyBfX2F0dHJpYnV0ZV9fDQo+PiAo
KHVudXNlZCkpLA0KPj4gKyAgICAgICAgICAgICAgICBjaGFyICoqYXJncyBfX2F0dHJpYnV0ZV9f
ICgodW51c2VkKSkpDQo+PiArew0KPj4gKyAgY21kX3R5cGUgPSBHUlVCX0JMU19DTUQ7DQo+PiAr
ICByZXR1cm4gYmxzdWtpX2NtZCAoY3R4dCk7DQo+Pg0KPiBEbyB3ZSByZWFsbHkgbmVlZCBhIHN0
YXRpYyB2YXJpYWJsZT8gTWF5YmUgYSBwYXJhbWV0ZXIgaXMgbW9yZSBhcHByb3ByaWF0ZT8NCg0K
U3VyZSBJIGNhbiB1c2UgYSBwYXJhbWV0ZXIgaWYgdGhhdCB3b3VsZCBiZSBiZXR0ZXIuDQpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
