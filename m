Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 37ADAC677C4
	for <grub-devel@archiver.kernel.org>; Tue, 10 Jun 2025 18:15:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uP3Uy-0000b7-AF; Tue, 10 Jun 2025 14:15:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1uP3Uv-0000ab-EO
 for grub-devel@gnu.org; Tue, 10 Jun 2025 14:14:57 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1uP3Us-0003oV-Mg
 for grub-devel@gnu.org; Tue, 10 Jun 2025 14:14:56 -0400
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 55AGMrOD006152
 for <grub-devel@gnu.org>; Tue, 10 Jun 2025 18:14:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 corp-2025-04-25; bh=0DSb6QYYvvuNJswtTuvOq97D1mF5A+21bzFS0zYox8s=; b=
 MblVtzBN+MI42qXtk1BDzREQ/ib6F5rNkgKlsIJTho7Rp78hrA9jjLkXalILgCJm
 /9H7sIlLkRySFmdPOVJ6Tg3tz/JEimZ/WI3wYidEfxeZpuYNTedqiKF8/7NDij+o
 uc4ewvCd1ZUwaxMSMTXnFg9XQtsgA8RnXl96JanCenT1Ej3FdTuiWAArUzmt+ieb
 LtI9uPBeZcFpsDi5WHCFfM5+NFINF6o23to2ZJ3yXBjTPxcUQ3NLfi1wAjHo6KNR
 xSJ/43z5CjP4+WpfN2pMwxs+VWPPx4W78KYPdS4kZH8qh0eZWwBfms+c6tnLblxf
 TxiwrJhEuHsydDSo2bWmPA==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4752xjv708-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 10 Jun 2025 18:14:50 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 55AI3noO003992
 for <grub-devel@gnu.org>; Tue, 10 Jun 2025 18:14:49 GMT
Received: from byapr05cu005.outbound.protection.outlook.com
 (mail-westusazon11010044.outbound.protection.outlook.com [52.101.85.44])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 474bv938u1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 10 Jun 2025 18:14:46 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iqYZ2hyLV8by5TpEGsd6oGH/PBYITQoENj15G4fUvwNCKSuYsMaAqCnALehqF5DgHo/x9XGKlhR/weSOhikyXrsw0/0/QvuXJldPFttfHyokQPSCW2xBhHvUSkmcBp6wK7Uamp3s6kKSykUWU1xcWMMNR4ZypMB3PBMCQ+Mm8xeINCkkWsctVaNU938a7i6/Z5ATprpr9chDiiVJ22KO936VWTbnU/wqD5iR3pswL82C+GeyDS6OMOcmmqJ4us8OD5+jAwwb66lgojbSVyLhQl1TtNLLeL+VadwbPVlwCx7cHTug9W820mWIFwpIjl1H+e7DnFTGXx1XmS1w8KoN0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0DSb6QYYvvuNJswtTuvOq97D1mF5A+21bzFS0zYox8s=;
 b=OC2wgVCHM5MN33QaUw5wH9BqYVHQ+T3hrv22GLHAugB8GU7k3hpF3LtDVldO3UIW/fisJW7JA3OagkToM5lAkeC0RzuNIkCbutzMzJWdEoIa0dRjeak7wq45F1kb8TQFriimvBpMQtgF2m0nDDgENshHMk9aBuumtoYcMT5f7Q1d5LrNd7FZxLWG3Bb+pYwoMByIrz6GbgCkQc4P1/Xi7OxQY0N+quETzcGZTCww1GQGR4gB3kxZ0wtSN7Lt8fSCK2M8RguNtjTcs8IZtB8oNq0e5nu+ncxGs0176LAagy2BbqbsVEtltUaYxwsc0brDcrTpIA3ggDw1HkxR4pf2Pw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0DSb6QYYvvuNJswtTuvOq97D1mF5A+21bzFS0zYox8s=;
 b=OblaJz4wsRSsLPwJ0j7B7UxZ3N75NRXFo+UocaRcVqGND7380dY04W97GjVRGFeSqzI0k+exFrUcfrzOtTlhm6HsDIl13Gf96XJ986URP+ebxYRaH7A9uZ5yxBRzvFbjcgtqOWrBvRNcM/oNq98NnQI5m7kVjNt08e+E/vNafC8=
Received: from DS0PR10MB7224.namprd10.prod.outlook.com (2603:10b6:8:f5::14) by
 IA0PR10MB6721.namprd10.prod.outlook.com (2603:10b6:208:441::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8813.33; Tue, 10 Jun
 2025 18:14:00 +0000
Received: from DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8]) by DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8%5]) with mapi id 15.20.8813.024; Tue, 10 Jun 2025
 18:14:00 +0000
Message-ID: <bee9d5c0-5283-457c-afd0-47a4dcce0d49@oracle.com>
Date: Tue, 10 Jun 2025 11:13:58 -0700
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] lib/LzmaEnc: Validate 'len' before subtracting
To: Lidong Chen <lidong.chen@oracle.com>, grub-devel@gnu.org,
 daniel.kiper@oracle.com
References: <20250610174742.3320770-1-lidong.chen@oracle.com>
Content-Language: en-US
In-Reply-To: <20250610174742.3320770-1-lidong.chen@oracle.com>
X-ClientProxiedBy: PH7PR13CA0013.namprd13.prod.outlook.com
 (2603:10b6:510:174::11) To DS0PR10MB7224.namprd10.prod.outlook.com
 (2603:10b6:8:f5::14)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR10MB7224:EE_|IA0PR10MB6721:EE_
X-MS-Office365-Filtering-Correlation-Id: 65c2b79e-88ba-4eb1-5316-08dda84a92b3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?TDlHT2RlK01tNXBTYUI0eUJYcnFUWThHNUJKc3p2VFBjQzRyZ1Jmc1owREVt?=
 =?utf-8?B?WUlDQ3NLWldZQlJubVlrYXFmbWwwWk8rVHRPUWdBQUhEdmZwS1ZYVDllUkZJ?=
 =?utf-8?B?d2lMUHg3RVgxcWhYdEwxblFKZmhZOU5sUU1UeS96QjRPdW5KOFRMNUhJeTQw?=
 =?utf-8?B?NUZLTktReHRkMFpVKzFJYlYvQUhVTkFXb1FKTlkyRzY3QnhKV1BHR1JnSUFs?=
 =?utf-8?B?YlRBd2w3bDViZDE4WTdxYjh4b1I3UE1vWmxacXZwdWtoZFZHc25jejhjL1la?=
 =?utf-8?B?Q1haMGJSNWFiYXlyQ3VpSHFtQzY3S3dyc2N2d2pkY0x0NG5BcjZzK0h1MEVU?=
 =?utf-8?B?ME9aNmR3UlBCMWpvajd3U25jNGV1NkpENjlUazhzYkVBOXQxMmRFbE96SEEr?=
 =?utf-8?B?ZEZEUm5LRTkvYS9KQ2FyRURLakxDM0Z5VHoyT1BScDJzS0wwQThaNFFXZGVn?=
 =?utf-8?B?Vm5QOHJUM3JXRjZONE94QytmajllVURHb2xxb3BnZ1VqV2NQR2o4dFJIU1NI?=
 =?utf-8?B?QUhlWGowM2lIWkZUeEg1QmNsbDJSR01kVDl5RktrSzM5T0MvNzRoZDRVK09D?=
 =?utf-8?B?VnBlS0dZcTEwVGNFOXhsUk9ldUpleTJza0ZzZG5JVTBiWnJSWE01SzVrWU9C?=
 =?utf-8?B?MmtLcGlDSTQrZ1E1NVUrazJYbnpncStXMmZDaEZaWDRRR0ZWSC9QSHRqZW13?=
 =?utf-8?B?Z3l1WUhLVDU1VFNveklLSTNUMWZ1OXovVlpjenZsbHY3SEVuTTFOYnAzZjN1?=
 =?utf-8?B?eGtlWDd6ZXJkMW1GeERYRWgvM25oS3BlMGJ6U1FkVFRHcWt0bEQvdU5pM1d4?=
 =?utf-8?B?UG9wTGZHaHFJYisyQVBpMDZJRkZhRVFBdlBDaHJBalRFTjNFSHNEWGpxS3hB?=
 =?utf-8?B?ZzFjTE5MWkVzT3JobmlJeHNuazNSMnlhTVFrdTlZY2QrYnI1dnlLbEJwbzUv?=
 =?utf-8?B?RTV4MkdWVjZpbUt1UnZSK01tVHJITFp5NzUvc3M1UmM0WUROdVJBRmhHMi9Z?=
 =?utf-8?B?NkhYOXVWZGlFMWVNejRtdTdITXlYd0dvZXRhV0I5YnNhU0VsOEVCeUp6bUh3?=
 =?utf-8?B?Q1BCczllRVBuY1ZNanljNm5YSnFEOHp5WjZLOUFvVmZxOUlzcWxnZlROWFBn?=
 =?utf-8?B?QkVqUXlVQmN1RmxxUGszRXV5eThkL1ljYmRCR3F0TE80NDZhTXhnU1Jwcjgw?=
 =?utf-8?B?aFFjUElUeVdKcVhYcHpCZDZCSHBOanQrR1pVS3hFVVhpY2NjaGlZR1piSUIy?=
 =?utf-8?B?bkdsdytxZVphKytsNTJuTGFZZTVtSkVydEF5ZGdreFV5ams5MHRrTXI4TUpP?=
 =?utf-8?B?MlN5MVBIeVpld0hNaUlZemNOdW9Nd2pqY2I5NkxMR0s3QjgyWkR6M1NudlRh?=
 =?utf-8?B?cHRNNXRyWTc1OC9wckZCR2k0d1dDWXhsdWdIVHNZZTFJTmRJeFhsclZaeU1O?=
 =?utf-8?B?OFYram1vbGNvVS9OVFFweXFld0k1MzFkN0pPSEwwc2xMMVN0LzdlM05DaVY1?=
 =?utf-8?B?eWxpbVByYSs3ajdZcUNWT28weVB1bU5vZUpEMHNLZ3RXMTQ4UG5hZDAxVjVJ?=
 =?utf-8?B?S0xLVFNxRFJtRk1mY1pXSk1yQ0g3V1BhS3J2OG1TMzJIVnhCWHF1S2xKWFhw?=
 =?utf-8?B?UGsycGZtRzcxSEdReVhNcTFKOTJYais5UGdzQXkvVWI0Vjc1YkFWVld0WGZy?=
 =?utf-8?B?UXB6eXoxdnhibUMrV0ZBeUdDRnVlOFAzT0FmcUJIUmp6a0wrbWp1WDAvdm5i?=
 =?utf-8?B?MGZoaDNBNlJhUzRsRXd4clFsVDE2UzN3cEdoTFdOaUoweDdJKzV0N1V6VUJo?=
 =?utf-8?B?ZDVZOHFkcDZOK3lkNmwyRkpRSGZlWjZtQXY1ZUxBaWdCb0dpYUNuQTJ0U1Vp?=
 =?utf-8?B?c2UzcjgxRFJCZ1V1ZTU1WkNxY2x6d2IvZWxienkwdC9vM2kxWm41dFNzYjVR?=
 =?utf-8?Q?y3n5v6y7ENI=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR10MB7224.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZjAxZURjL09UQllTTFBqR3VtQkRuNjFUQVhzbVN4NEczYVJYVWVxU0FjUit3?=
 =?utf-8?B?RXVGTFdVa2YzczlpbnhQV28yK2xPeWdIMTBVMmgvZTZCYnJIRVZTUDkyYW9y?=
 =?utf-8?B?T1RhOE1RNXI5RVY0YkVWZFN3Y3BGdm1iNWsrV2tVRjd0dXNJZSszR1JFOTRy?=
 =?utf-8?B?WUdHVWxqZ3lxcTUycEtDZXkvNUhGeVFWc0twWFB2OWVQTHpPMjJkU09wRnQ3?=
 =?utf-8?B?TUpMWC9IMS9PbmI0TFNqc2xJTkE3NitEb2JUWmFqeURoQU54Z3RHOElyZDlG?=
 =?utf-8?B?WFdyUzc5dEVBUVUxbTcwMmJ1eDdKTmUwVzBKemhSaStuaVRNa2VaTHRvMGds?=
 =?utf-8?B?RTV3NDVLV0RoUFdtZnRGUzdDZXBUZGdDYStPci85YUsxSC9McEp1dVVGUnMw?=
 =?utf-8?B?WnlvaWJpSUFPTXU3WEdmc1gxbmJJK1J1ZjFoVU5wTEZ2YVptNFltbFZQa2h2?=
 =?utf-8?B?R2ViZE5qZUJUS2JsNUY3OUFCNUVyQmF4aWVNN0xhRlJhNFArYTRCcmd0R2dX?=
 =?utf-8?B?T2JVM3RpbFIzMmcvV1hCTFRIZ1pFVlpmdE9jazE1SFEydTcwdHdwZFZLQ2F2?=
 =?utf-8?B?VDR5RGlzQWEyZ1EwT1NteTNnb2N2K1RPcE9YNGE0YnRqaGIxMmtmY3c0TlFn?=
 =?utf-8?B?SnhEMkpUNVhud2dlay92cXhLL2QxYmE4UisvR2g4S2s1UjVMdzJDNFMrOWZq?=
 =?utf-8?B?MUlKYzJ3dTRBN1F1VjZ0NGd5NVdQWmRtZHpkOFFlWmY0NG42S0QwS1laYVVw?=
 =?utf-8?B?Z3lPczFvTTNmZ2U0dGNqejZWYVFudVdqS0xJdm5KTkVHWXhWQXNEcVpsOElL?=
 =?utf-8?B?aDZkRVZhcHZwMzIvZGtlOGtYa1h3N3puR00rZUxHL2k4czVPR1p3ZUZaQUkv?=
 =?utf-8?B?bS93TUhEa2N1eWhUWGN5dS9JZjcyUmVld25pRjhpNlFBUHBCL3daZ1VhdUcw?=
 =?utf-8?B?cFhYcWppYmVtZzUzU3pHRjRReUt5YnhYRU45cHVCNE91QnJvWlFmbHVncjZH?=
 =?utf-8?B?QW42eWt6NGZDekZQbXBpMTJ1d2JuWEZFTkpDamZhQ1U1eC9paUdVQnUxUi9T?=
 =?utf-8?B?bHNPblZrYkhSQitKR2c2TTBjQWE4M1ZUM2JSVFpxNW5TamNvSWREWXVYMnJq?=
 =?utf-8?B?RnhoTGIvbnhqSmk2YkFwd1ZvUEV2bWV0dHk3Y1BnOXE1RlZPb1hHZE9jYkw1?=
 =?utf-8?B?NVp4RUNvWlRPSGVrNnNIOGV4blNRVjlMVkxRaytNMy8xZzY5ZXg0eU1CSU9v?=
 =?utf-8?B?TjlPaDVabUlrcUt6MjlSdmM3TmRuQnZGK2lpMkhKMzFnNzhlVjdDZ1E1YkZu?=
 =?utf-8?B?VmtraTl1eFFLQ1NGbUpyM1ZzeFc3Tmdkck10c2VVZXpiK2tFaWk1N3hpZmQv?=
 =?utf-8?B?RVhsV0FKelAwSVFwT3BTOWdDQzRkalVTVVQ0WFNnOUZ2VThvblFHWmVOSEtW?=
 =?utf-8?B?U1RjdmNoSTlwL0Z4ZlNQU3M0bEpva0kzdFlFdU96YmYrQnloYlRpM2lkSlJ2?=
 =?utf-8?B?VEw4MUtKZmdzM25yQjhXWnpTQlBzWHpFUFdud3Rtd0g5bjRJRitQTnJ0U01v?=
 =?utf-8?B?Vm9sMmpSTzhMWXRpUVRPN1Q1NHJSd2daQ0dadUlZU0tET0dHaGh0c2xqQU5T?=
 =?utf-8?B?MHB4VE0yVU5tQVl0NTQ3Z1BDRnBVQktKeUFRc1VOKzR2eEZRSTZRalVySTJZ?=
 =?utf-8?B?cm9CdDljYVJ6UERCWk5WTUR1anZYVDFVTXJoWmV2aE81ZWY0UDlPaFhwU2tz?=
 =?utf-8?B?TTJBK3pMUzBTTzlyanQvUStHa2ZPNHJzQ21GQXFSOUZCcG44bzIwMlM4Nm40?=
 =?utf-8?B?R0wxWjBkWmNWcXg1TTlJT0tJTWJNaDlzbm84dm1PNTBKdm1ScjVnNzBYbk5h?=
 =?utf-8?B?bEtjN3FielN2NXVYTVdsdkhtSE9TYjRFd3kwV2NqUXpMOXNySndvVWpxZFhP?=
 =?utf-8?B?U3RCWGxmcFhneGlQdFBGUFQ0NmpvMVJCTStiYzhidUhiMndUNXl2U3FIL0lG?=
 =?utf-8?B?ZmRKYjBXTjBlaXlGeVF2RUdySmRHK3Z3RU5tYjZWZG4xbEdpUWtBU0ZqVERH?=
 =?utf-8?B?TkM0WmRqaHk1Z0RWb0VXOXBYM2pZTW9nSlowT2dBdFdDcWJIUlRkcmpXRWc4?=
 =?utf-8?B?L0pqVUhkc3g1dERiMUwxanczTW1vZXNPNUpLT2ZxUWc4UG12eW1GQUNEdlcr?=
 =?utf-8?B?R3c9PQ==?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: W27F621QvXiXdDirfxe9SPTSm9ce7XmUEt8YqETISA9wuROdV+6HA8VxjgfooThov77lphFlPogxhcOMZ09i4YWjQod2eeKe5YYpuOjtHWGyAjAWv5MKCsjn0xAczkqP4LtUIKFdnKfpzLXG2f5HeDtwKj8xQINAAQk5HJLfXgnVFFeXsTeDQ2rS8XHPgeR1rLwGkajjTD0EF2OSsxC2rYj2xBIwm+yN2bZWjx5u2b0pGCZvxor84Jw2rOMJpeVWJyOeDCXYADanusDkEC4XlFMt/M7si90UuJqZKeIeyGTUVq/iDYOygQrrb+b5LtazM7lBEksg85qZOajb5ty+VHvhMhjr8Ag+So6tkkDXSxqtjuX4jEDN5Z/OCDaunXCY/EfHWN+AZynlzTJtFcNP5Aqt5HEkqatgUANmhSuC1irD9jdqHFjHjrPa0tcUR1WzzXZ8WZSvGdfZBv6n3R+VIgMOdiLI9EqiuSmOvrOHYn34wwS4ci2Apf5iK1p7ew4n6uITgjw3bYbsI40zCzFY/fg8xMurez2yK4LKl0tyiMqFktFNkR3t3pvGyIYI97+hG52mHSiXRFOOxrU76bSkCcd3sx+TOFRsvFeQ8ilDLcI=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 65c2b79e-88ba-4eb1-5316-08dda84a92b3
X-MS-Exchange-CrossTenant-AuthSource: DS0PR10MB7224.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Jun 2025 18:14:00.0194 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Y8y/kX/yxZQUuWYF15OlI/zGZl3hSGpYS/pOtNcFrLtdzeuJvf489nGDRFA9zefZCSzOJTyzWfUBAS5o7OHVxwTKTlP/5fbxondfCbDkC1o=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR10MB6721
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-06-10_08,2025-06-10_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 malwarescore=0 mlxscore=0
 mlxlogscore=999 phishscore=0 spamscore=0 suspectscore=0 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2505160000
 definitions=main-2506100148
X-Authority-Analysis: v=2.4 cv=K4AiHzWI c=1 sm=1 tr=0 ts=6848761a b=1 cx=c_pps
 a=e1sVV491RgrpLwSTMOnk8w==:117 a=e1sVV491RgrpLwSTMOnk8w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=wKuvFiaSGQ0qltdbU6+NXLB8nM8=:19
 a=Ol13hO9ccFRV9qXi2t6ftBPywas=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=6IFa9wvqVegA:10 a=GoEa3M9JfhUA:10 a=yPCof4ZbAAAA:8 a=5J45_YHVM_q3ACTkWFYA:9
 a=QEXdDO2ut3YA:10 cc=ntf awl=host:14714
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNjEwMDE0NyBTYWx0ZWRfX4Sgr4q5Adb2Y
 VZ+JH+qonpin9o9vR2aZGuvzZe44yfjTeJYreLtQb+uGnQce22xf3CzQkUKPs2wNS0CRAOKu1zo
 njHwAUHz1G0+mq9PWupR1mfPRSNFu1oRBbWaNfInTfcc1pbFfMeKIWQc7Q1An+JHDn9kA6YZl18
 kWLYUESxFxUc+0mUPJYPDILuIxFKd16Apm4/NoUTSMum2rpGdup3Thr5M10g5aYaT8qdY0pAXEL
 X8fQV3ZGpk9BzNIlQlHpuRnHjnQPKH79rTvkl/r6f88drpGJgNncQtd62NPXo1gLGSJ4OvEJOd4
 YL7IwjqiprNhCskmaE36e3Fai51Jk6+7zNQ01yZsD+0nUnrIUYR4XvPJPJVWnn2jW9eOEsLNKGU
 anUrnSbYOrsud+90PMwf1PlJhKCESvMw0Mq3HukgM5c59/mnX4CZL7m2oAXlApjmzIZD7CTc
X-Proofpoint-ORIG-GUID: 7RxE9wOkpbHvZ03wPyBN2VnaYesJQzdP
X-Proofpoint-GUID: 7RxE9wOkpbHvZ03wPyBN2VnaYesJQzdP
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=ross.philipson@oracle.com; helo=mx0b-00069f02.pphosted.com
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
From: Ross Philipson via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: ross.philipson@oracle.com
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gNi8xMC8yNSAxMDo0NyBBTSwgTGlkb25nIENoZW4gd3JvdGU6Cj4gSW4gTHptYUVuY19Db2Rl
T25lQmxvY2soKSwgYm90aCBHZXRPcHRpbXVtRmFzdCgpIGFuZCBHZXRPcHRpbXVtKCkKPiByZXR1
cm5zIGEgdmFsdWUgb2YgZ3JlYXRlciBvciBlcXVhbCB0byAxLCB3aGljaCBpcyBhc3NpZ25lZCB0
bwo+ICdsZW4nLiBCdXQgc2luY2UgTFpNQV9NQVRDSF9MRU5fTUlOID09IDIsICdsZW4nIHNob3Vs
ZCBiZSB2YWxpZGF0ZWQKPiBiZWZvcmUgcGVyZm9ybWluZyAibGVuIC0gTFpNQV9NQVRDSF9MRU5f
TUlOIiB0byBhdm9pZCB1bmRlcmZsb3cKPiB3aGVuICdsZW4nIGVxdWFscyB0byAxLgoKSXQgc2Vl
bXMgb2RkIHRoYXQgdGhlc2UgaW50ZXJuYWwgY2FsbHMgd2lsbCBwcm9kdWNlIHZhbHVlcyBmb3Ig
bGVuIHRoYXQgCnRoZSBjYWxsaW5nIGNvZGUgY2FuJ3QgdXNlIGFuZCBpdCBlbmRzIGluIGFuIGVy
cm9yLiBEb2VzIHRoaXMgaGFwcGVuIAp3aGVuIHRoZSBpbnB1dCBkYXRhIGlzIGJhZC9tYWxmb3Jt
ZWQvZXRjPyBJcyBpdCBjb25zaWRlcmVkIGFuIGVycm9yIApjb25kaXRpb24gZG93biBpbiB0aG9z
ZSBmdW5jdGlvbnMgd2hlbiB0aGV5IHJlc3VsdCBpbiBsZW4gYmVpbmcgc2V0IHRvIDEgCm9yIDI/
CgpUaGFua3MKUm9zcwoKPiAKPiBGaXhlZDogQ0lEIDUxNTA4Cj4gCj4gU2lnbmVkLW9mZi1ieTog
TGlkb25nIENoZW4gPGxpZG9uZy5jaGVuQG9yYWNsZS5jb20+Cj4gLS0tCj4gICBncnViLWNvcmUv
bGliL0x6bWFFbmMuYyB8IDUgKysrKysKPiAgIDEgZmlsZSBjaGFuZ2VkLCA1IGluc2VydGlvbnMo
KykKPiAKPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi9Mem1hRW5jLmMgYi9ncnViLWNvcmUv
bGliL0x6bWFFbmMuYwo+IGluZGV4IDUyYjMzMTU1OC4uZDc0ZTk2MzAzIDEwMDY0NAo+IC0tLSBh
L2dydWItY29yZS9saWIvTHptYUVuYy5jCj4gKysrIGIvZ3J1Yi1jb3JlL2xpYi9Mem1hRW5jLmMK
PiBAQCAtMTg4MCw2ICsxODgwLDExIEBAIHN0YXRpYyBTUmVzIEx6bWFFbmNfQ29kZU9uZUJsb2Nr
KENMem1hRW5jICpwLCBCb29sIHVzZUxpbWl0cywgVUludDMyIG1heFBhY2tTaXplCj4gICAgICAg
ICAgIFVJbnQzMiBwb3NTbG90LCBsZW5Ub1Bvc1N0YXRlOwo+ICAgICAgICAgICBSYW5nZUVuY19F
bmNvZGVCaXQoJnAtPnJjLCAmcC0+aXNSZXBbcC0+c3RhdGVdLCAwKTsKPiAgICAgICAgICAgcC0+
c3RhdGUgPSBrTWF0Y2hOZXh0U3RhdGVzW3AtPnN0YXRlXTsKPiArCWlmIChsZW4gPCBMWk1BX01B
VENIX0xFTl9NSU4pCj4gKwkgIHsKPiArCSAgICBwLT5yZXN1bHQgPSBTWl9FUlJPUl9EQVRBOwo+
ICsJICAgIHJldHVybiBDaGVja0Vycm9ycyhwKTsKPiArCSAgfQo+ICAgICAgICAgICBMZW5FbmNf
RW5jb2RlMigmcC0+bGVuRW5jLCAmcC0+cmMsIGxlbiAtIExaTUFfTUFUQ0hfTEVOX01JTiwgcG9z
U3RhdGUsICFwLT5mYXN0TW9kZSwgcC0+UHJvYlByaWNlcyk7Cj4gICAgICAgICAgIHBvcyAtPSBM
Wk1BX05VTV9SRVBTOwo+ICAgICAgICAgICBHZXRQb3NTbG90KHBvcywgcG9zU2xvdCk7CgoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
