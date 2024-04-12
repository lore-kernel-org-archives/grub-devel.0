Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 757B7C4345F
	for <grub-devel@archiver.kernel.org>; Fri, 12 Apr 2024 23:12:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rvQ4K-0006Y8-4d; Fri, 12 Apr 2024 19:12:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <patrick.colp@oracle.com>)
 id 1rvQ4A-0006XW-Vn
 for grub-devel@gnu.org; Fri, 12 Apr 2024 19:12:22 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <patrick.colp@oracle.com>)
 id 1rvQ48-0004ym-CD
 for grub-devel@gnu.org; Fri, 12 Apr 2024 19:12:18 -0400
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 43CMTZuT005127; Fri, 12 Apr 2024 23:12:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=message-id : date :
 subject : to : cc : references : from : in-reply-to : content-type :
 content-transfer-encoding : mime-version; s=corp-2023-11-20;
 bh=+xbdAKMz+RoWedXfFSEXWye81mGL8no4HFxVhbF04GA=;
 b=e5CECf20gL2lDAhCTxD3NMB7iXGUoCf1wFGlvMg2mwCgEovIGW0blmOt49LJC/sWfvsW
 xzd3faBCMDimODhNunSD1wN6B5Z8ehlLLQ32ozhmcwo2HqCQ/4qGI2R6EhdNZjdfXNeE
 p/41rz/8LElzu33WYPsV/Oz5BdcEqLCWPBR7refrYkOSUPDZUzsxygXfagDgJsmuGAKj
 Ty8UDQfMfHRzA0qI3UgPdoKVTGkLcuySM2hYwKOwCN9OPHPVWa3QVfKwurOVVm6yDb8S
 wQvk1VWw8ZFcLsjw5noF9PO183ynioEMZlCd3YAsFc5OAsRDt6ef068llvVBNY6ipvVO 1A== 
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3xaw02d08y-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 12 Apr 2024 23:12:08 +0000
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 43CKcJVC010486; Fri, 12 Apr 2024 23:12:08 GMT
Received: from nam12-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam12lp2168.outbound.protection.outlook.com [104.47.59.168])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3xavubkk1t-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 12 Apr 2024 23:12:08 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=DlNSJu2vRk9f82t7KPg2/F8WGN/6bFRsMMxiHXmwtXANTnh1oV9a/3/tTxGjCN/7nNMRieBk6t6qfiB/b7HCMnIFvghBh3i6Nu9yhf1vML251C6I6QK9mlto9ZKX4tzV7LvAa5S5JIpjkZ2DheLb+19QN5LEVq/y/gHsgWe/+0qkWlEMfYkFzT725/liVzAVo33TnwfhF1678uvNZOnekWUzidMCjx51Rdhl5BcEftxy/FHy0HJCJiThBIKySE2VEqwzoLZc5smmTM/RURkfs92CorbHz6fOc0HDTCTuoAveLRbnoWIMsOTe3bSYFiUq9CER+3AKgThWV96dWaChmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+xbdAKMz+RoWedXfFSEXWye81mGL8no4HFxVhbF04GA=;
 b=obGN/0Fz95suZAhtDYUkbxU4bUiMkVKIHGnDjtmowa2KQzS0Pj/4nIVX0WAj+RCotR00N6sfoV7/GHCw8lfjl5R91ayxGZEeT44CalKCysiakg8f3B1knYZJR7ROMEvEc4ZBu9ZmItpGMWX/a4TF/7DKq4nLEaEsa5DZlmzJYc7sK2B8pTbyVrE0yknraTk+VXWRW1i6nA7/bfQdeDBDAMFQ1FJ85nx6L3zR5zyTkBvxEq8uuGPNsJa1o975GHu+mr+5EaVuPTu7xWOJG6hFSoYhW0XYNpRS2+rtDDcMlRcdfVrHne//g5FxZdLGaaW3Ctkh3JBNbcewGVKFaK/big==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+xbdAKMz+RoWedXfFSEXWye81mGL8no4HFxVhbF04GA=;
 b=ygx8U0mCIO5JHs1QRD2qwlvl60pN9n7R/ltzqiXq18qhtM23u2j414SkTdQ9HhXpYNVwNkUSoJ5lHEUbklP7FP0pgSKNOIQB5SQCbojyy5vuCjVm++Zz7runNpcLgVmwtvuTUrZWCxvh6t8VJjWPcstV0K9iAFfShGh60vOQDP0=
Received: from CO6PR10MB5412.namprd10.prod.outlook.com (2603:10b6:303:13c::19)
 by SN4PR10MB5640.namprd10.prod.outlook.com (2603:10b6:806:20b::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7409.55; Fri, 12 Apr
 2024 23:12:06 +0000
Received: from CO6PR10MB5412.namprd10.prod.outlook.com
 ([fe80::b376:14fc:af24:ec88]) by CO6PR10MB5412.namprd10.prod.outlook.com
 ([fe80::b376:14fc:af24:ec88%2]) with mapi id 15.20.7409.042; Fri, 12 Apr 2024
 23:12:05 +0000
Message-ID: <b1da3aca-720c-44ca-8e5f-de09b63959bf@oracle.com>
Date: Fri, 12 Apr 2024 16:12:03 -0700
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 16/20] cryptodisk: Fallback to passphrase
To: Stefan Berger <stefanb@linux.ibm.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
References: <20240412084000.4864-1-glin@suse.com>
 <20240412084000.4864-17-glin@suse.com>
 <222d9b40-3eb3-4a38-89d4-0f0f5f10a734@linux.ibm.com>
Content-Language: en-US
Autocrypt: addr=patrick.colp@oracle.com; keydata=
 xsBNBGIFePoBCADC255NxQBMlqG6c9kP+nYBTD5y2XR18+VQmJjp0/ceXTGBJj40RDmCgtOF
 MGIJyJOtU7MAb+DLf5DUl4qf94okrUIoZCakRCrf0vYP/0j3lf5lsveb7wT/Z7Z5PC6BlqTp
 NEEYgOPYzhMyW3cz6mfTqJMBcs+9sUUNwjBxcCdRuCDUBrMWCjWqrIlIwxlFe62mstlwoO5C
 MzaIlN7kqdKi3FmJQcrn4IhIrTTWFlh7uk4/kqIuslOUwQ7/s5mcsD9qrXdE1H0MK1TpW01c
 vhPr2H3tU/SF9AHZVPbKIGzQ30D5OAADtCTXLU+z8S9rtprejF8Obpt3Aa3Z9HjKaRlHABEB
 AAHNJlBhdHJpY2sgQ29scCA8cGF0cmljay5jb2xwQG9yYWNsZS5jb20+wsCSBBMBCAA8FiEE
 KrzvRSqR8vbDraE+8mxz04fkjVkFAmIFePoCGwMFCwkIBwIDIgIBBhUKCQgLAgQWAgMBAh4H
 AheAAAoJEPJsc9OH5I1Zzw8H/RemowxSnpHP8ZeYT7gHWqTjbw/iTObGsgEpalB2nCTzn122
 gTAZezs320vmpf4pJ1wKP6zYeKlytZrK9xHT++XT/Iu9zAwXIEDagis6kWC/E/pcDKkjPjPD
 8z9hyEqFyJSVFWH/KxSpuFA8xCndF7HpLGGwup5AUMByJeJgqd+Ne1VRmB6S7wLLLURd0Wz3
 HgA+b+IenqYCPSNeeWYqWPOuGHeBXOR67Mvt7Ipisaxg16OWkRv5nMvmQBVSeoBJzJ7tlhzR
 jWC42lHOX4SvGIprVxL2Fo6wHlzmW9L5w3ZDHJiF3HwXxUh3AadX6lslUpezbQ945aNz/ZXW
 95VWBYrOwE0EYgV4+gEIANR+8LxndvDQNo4YzruOLPmDNWcsd/MEFXyttw2sGo1nBAo9OKH7
 oeZe2VaMlpwTKxBpjgMn2+N/MOLKakPCBJ8Nr1wgiBP7soeOwf93SvbudzOYdvhEkNuFFv3P
 5XhD7kNIY2W97uHs/p/TMXtn51xn2T2I2KRspURRXWMrWPmEtk7Mq53xpEiPxv4ITpzmBzVq
 eXCy3If+vhWdVxYyjPE8KMCy1yAgMTrMGp2Uh2az3uK2PM5HLx2pJwId9DB31HHaBRyd+KJn
 L23Sq68cyUpo8F2/znepM6AgqDkXh0O2iqO207TLBLtLy+OaFeOKQShHPb5ak/pNuO2fPRpq
 2d8AEQEAAcLAdgQYAQgAIBYhBCq870UqkfL2w62hPvJsc9OH5I1ZBQJiBXj6AhsMAAoJEPJs
 c9OH5I1ZG8QIALydE58txrtA/Cg3BNX6G9dUyMYLRb7XNazDq57kBkt6gHm/37ieQy4gtiYt
 ulnMf3Ks85+tLMt8FOtxuEaML9K4xz09/3Auy1MKRAbk2wKwyxJn57uQ8+YDgz6WlgNT2Rhj
 /bmppoT0LLSI2Hlb4poc+xEZCA+PwHymS9r/OdQ5mQ1USXcy7yWQ10R2No2gdhDNaaQ3PlXo
 awqyTaApLkrLFaBMNhDqD1M42ECWJ7YG/ZM70MSgKndRgDT9yh7f74KnxOxCPVhB6hpmlZ7P
 3CuJEAwY0cX4186t6EqrnXTv2ZUYQTMNB4sLIsobwIHsgimGlDZd00w5dQs75nrpAsU=
Organization: Oracle
In-Reply-To: <222d9b40-3eb3-4a38-89d4-0f0f5f10a734@linux.ibm.com>
X-ClientProxiedBy: MW2PR2101CA0009.namprd21.prod.outlook.com
 (2603:10b6:302:1::22) To CO6PR10MB5412.namprd10.prod.outlook.com
 (2603:10b6:303:13c::19)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO6PR10MB5412:EE_|SN4PR10MB5640:EE_
X-MS-Office365-Filtering-Correlation-Id: bf2b1511-a4d4-496c-cdef-08dc5b45f803
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: o2RDo10oTvLQyb2QEksWQm1g8RXD3SvMeOWQla0qWdfQpIvFgX+rhi9ffvKAvHLGEqHmJRctXi9ILCklfRfNKnzXsXHHyttUHcZe0KUEZZtV9s0oibtE823Bda+Az50IrcQKA0yGqLTYlQKHuLzICW9OdEZ+WX5X8A3u/uF0NN3qnULRZNN+o7ufVtiaRvIwdlS4QZZ9iToY9ailGy6bfoiOkiZUKaX9QtuO+HjgzNAstll/8C9pdGWji9Im6kUZ81lkDXmPfHL/7XW3WVZYWfHMTOQsKnxTxR2oSvtgi/5FY0ohOoatRgfx6+2w5U/B0oZR10G9ymfKsm/Ou/DEvWsZr/Nf9yZEmmvUIdPY23TMoR/S5kbqVk144D9X1KyOnd0g5WlugP0LeaVAkOfvwgDMlpqsSq4+ox+mFROhEz5iOgh4YcAW8sxXANFhm0t2a5AePPG/5YNN/h4FHHuC7S562dQ0ZTjzNRUTLEWHQ+0wNgvblK02eQwZ4Jej/5Q5nBXdZW2rmEIY5BzDxMJFDmBUBybOV7dR3lSoxOSkcNYgNp9o3dHZf0ypx5VyUWuL8RQBWtMdokphx0VwNOFRU7yW1Wk1JR/EDsH4FDqUna8+Qw/hyDEmxvfUJ4ko+zlQ67RRXUkz/pN/QM4bryG1B0NSSkDs005kpW2F1hgq0+s=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO6PR10MB5412.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(366007)(7416005)(376005)(1800799015); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?STArczIrVjdMSFY0TU11N0h5T3p6Zi9CWmlaQzd3dFFQYis0UGdzM3NibUIz?=
 =?utf-8?B?cEhieG9CM3VkR3AyajdYaGh4dlEyaE9XR09KS3JncUNKQkMraVpKSFNONWFs?=
 =?utf-8?B?bHlleFc0WnZnckppb2d0eHlScVV1ZHMvT3F1MmcyVzd0UGFmNTJKb3o0NjFl?=
 =?utf-8?B?aHUvcUczRHRvdFQ1L1R4ZFZ6b1U1eS9BaXpQM2xrSFJ4VTFFNjlDTHB2WHBP?=
 =?utf-8?B?WUw5OUpWNEZ2b29XcXFYcC8wWUliVXoyNTBKNHljdFpCaEpjQStqYldYWEY0?=
 =?utf-8?B?WTNRc2Y3V1JSeG4zUkdlb3IrcjFlZXpjc3pOclJtenVGbFVMUTZhWVhudFdv?=
 =?utf-8?B?bkw4UEhWV2FaT1JFR29IbS93UjlzS0F0dk1VR080YjVjRnkwQzkxY0RUTU9I?=
 =?utf-8?B?RDhNNG1FQ0N6R3dJWHpnSjZBVWlBRWR3SVo3Vi9ncExObFg3ekFYUWF4ZXNv?=
 =?utf-8?B?OEtFTFdXZFlLODFzOGwzOVNDM2FvVU1oVUZ1NjU3SjRSeCtxa1FhVnJXMytH?=
 =?utf-8?B?bXB5elM0WFJFRVNPLzE4L3RWMk9mWkxaTjZ2WmFYb3d0dFN0L1lRRjFUdDkv?=
 =?utf-8?B?WXRUZG1sYlpSRitZYVB4RjZ2SnJwcGdhSGhBNGNyZEYvQUJqWDZxVGpqZml0?=
 =?utf-8?B?blRFbHVsanFEblhESytwQ0JncnZRaU1GQ240TUZQaWFDdzFyT1ZUQUVkUUtt?=
 =?utf-8?B?NGh2bzZqRDR3Q1pjVnBtRC9kZjB3a3Y0VkhlS3hsM1R0cExOMExWMFNrRlFv?=
 =?utf-8?B?SUFydDdNL3FCa2FvRmdMNzdxTUFnVVJEYjMyd256bGUzUVkwU0NzTlJhVkJS?=
 =?utf-8?B?M1pDRnROOTZmaklaWUplTlJtdkdXK3VKenNTMzduWHdtWXVLcGdKRTlKcGxE?=
 =?utf-8?B?eVJsWHlYaHc1M2FiMjlqUkF1eDNuNFhDU2h3a1lTY0ZvdmIxaFdXZ2w3ZHhr?=
 =?utf-8?B?ZEhWRFU3Yk54VWNMZVdTSnJlQXMxbXlZeXZXcGl3TWRubEVJWkI0KzFLNTgy?=
 =?utf-8?B?dE9ObXpsNzJ0NXBYdE1YTTBaekY5R3NYRjFPdXY3R3YzME5PUEpieHJWbHV5?=
 =?utf-8?B?c3NNNkdjZW1UMExzUWRwZ0NrUGJ6SytJVGxnZUpnUjE0NHNIK2huc0ZSL2hW?=
 =?utf-8?B?VG1wRmdZMzdhZGJjRGZWb3hESmJRaDJML3VHNml2MFpERjA4ZG00S2pOeVhF?=
 =?utf-8?B?WGlEN0owZmZwQlFuUnY0OFcwNVhzWmVwNWJSYmV6aXBjaFpsdzFtMkdCQTIy?=
 =?utf-8?B?OEZhdlpTZnZ5NjZlcHhXNThFZFpWVG9tTElSU21lblU4akFNNUNhSUxmZDFW?=
 =?utf-8?B?OHdEdGRrMWE1LzN1NTNwMXFDdCtiL2U3QjR0bG05SHBVVlZMbjJmdG1GRzBq?=
 =?utf-8?B?TXEvQ0xVS2hidS9BS1F0VTNvV0ZFZWlMRnpnWDlHeW9YUUVEQ0JuUzJLUkJp?=
 =?utf-8?B?ek1oWmd0NUFKSUgraWcvU1hsSXpqRFVEZTI1WUEzT0lSMk1oZmxGVEw0TVVa?=
 =?utf-8?B?VXBoN21xcVB1bE5jWVUrQ295Skd4NFovS2FyU2hCY3NJOXlrNG1mUmVtMnFk?=
 =?utf-8?B?aHRWVDRxUmNteXNHbm9CeXhHSkRYYjV4eWxFUEd4dnFKK2w2VDhYQ1FZdmZF?=
 =?utf-8?B?bWppQWNoTkhqeFBJTTJhYi9BSzNMSU1XMDRWNUVNUUhHejdjclhlQ2hHVVpS?=
 =?utf-8?B?b0ErTHZhS2VzT3FlUmh0VzVFa3E2WnNWVm4vR2RTdzk1U1Q4ZlZaRk95K0Fi?=
 =?utf-8?B?dVNQOUhNblFmTm1GNS9iZXIwOXFnM0wyUHc2bjJYZ29RSFBYYUkyOFJ0cFFB?=
 =?utf-8?B?UmlVNU04RHowTmFvV2RGOXFFOUp3L0Z1ektLR0k4QXV5TExCS2lkRjVuWXF6?=
 =?utf-8?B?blc2SnlGdXhNczU1bnRUSy9hTk5lNDFqbldkVkdyZU1najBUK0plTkJZcWxn?=
 =?utf-8?B?NXM3d0E3RVhIZ2tYdkVnNWRRVlZmY1BlUnVaZU41NFN4MGlOOGFxZm9tSTRy?=
 =?utf-8?B?VS9tOWJFaGFPb1ZaREl3RFpQbGJmRlkvd0NOSXVZQzZPeC85MVdRbkZUaUht?=
 =?utf-8?B?VFUxMnhxTUdBcFVzRFlleGh4Y2twekIrdnF3Q2ZtdkpxbTR4M09UZzBMQ2dF?=
 =?utf-8?Q?xMTIg6sggO6Xa3mx1VO5gtzlz?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: htknn0S2w+S+PiJDWw3ahU8BHccxt3B9qeAnRWw48HIf5feiF8NZGJ62No/k/h5CfJd1JasNtnm8uq+LQTfc78Bwx/L3gaNanAYShlMdRkGL1WUA8yyoWD/maws8UsZvDNnum7ghHAngYlKehgnXoz2+R4533lDbmozJwiTcz6rDywwA/Ak5d9UXENro+RFZQ1TiO0FF3j8tT98nI4dRKLiTvGyGkh19BVUdpJjv+2fUKxPBzMzUsfIL3yzgKo8wJMh/qN2cm0hUM4QMYzY2KtLVL8rr85pb41yaC/2tKa3S5GSN3HCZJJR5dMJ+v8PHqEdMsq40jqD4id6QYEcV+WJ6dObxvaE8emf/AX4L5kXPlDWF0vc2vCmiNcIsTTJjVfiaeaFbhizoIyI8njXEAWG9Q28zGvCw0v9cDCnso7eQ/e+iLoF9Vq1pWVNuDlGFGtrGCMm/vhk/72adxYYpld7/t8gPI9mP9VlS0/9RdcxhU+Yn2ILz+CH4Gbm801xlfVsf/ZCcEOVaTGZZyjzr17HhcYW3Jlo/oWFKxx8Yk/JyAw28n/b/qJPADcfrMFdss3jIBd880bCXRBsripRp8ey+bYQ8eo2SM+aiYjX4oyo=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bf2b1511-a4d4-496c-cdef-08dc5b45f803
X-MS-Exchange-CrossTenant-AuthSource: CO6PR10MB5412.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Apr 2024 23:12:05.2947 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YIQlWf5zbTqiqQaVTCqBlaH5mksYggk8IM5EZk6x1Or3tu/tdKvW68VAFM3M0xK6v5wTXA6QHPvWrEF6ra7jQw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN4PR10MB5640
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.1011,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2024-04-12_18,2024-04-09_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 malwarescore=0
 suspectscore=0 spamscore=0 mlxscore=0 bulkscore=0 adultscore=0
 phishscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2404010000 definitions=main-2404120168
X-Proofpoint-ORIG-GUID: llg1Ec2mz5tFwp7xdZdn2gU_XnbB2SS4
X-Proofpoint-GUID: llg1Ec2mz5tFwp7xdZdn2gU_XnbB2SS4
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=patrick.colp@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
From: Patrick Colp via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Patrick Colp <patrick.colp@oracle.com>, Gary Lin <glin@suse.com>,
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 Daniel Kiper <daniel.kiper@oracle.com>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, jaredz@redhat.com, development@efficientek.com,
 jejb@linux.ibm.com, mchang@suse.com
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gMjAyNC0wNC0xMiAxNDoxMywgU3RlZmFuIEJlcmdlciB3cm90ZToKPgo+Cj4gT24gNC8xMi8y
NCAwNDozOSwgR2FyeSBMaW4gdmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4+IEZyb206IFBhdHJpY2sg
Q29scCA8cGF0cmljay5jb2xwQG9yYWNsZS5jb20+Cj4+Cj4+IElmIGEgcHJvdGVjdG9yIGlzIHNw
ZWNpZmllZCwgYnV0IGl0IGZhaWxzIHRvIHVubG9jayB0aGUgZGlzaywgZmFsbCBiYWNrCj4+IHRv
IGFza2luZyBmb3IgdGhlIHBhc3NwaHJhc2UuIEhvd2V2ZXIsIGFuIGVycm9yIHdhcyBzZXQgaW5k
aWNhdGluZyB0aGF0Cj4+IHRoZSBwcm90ZWN0b3IocykgZmFpbGVkLiBMYXRlciBjb2RlIChlLmcu
LCBMVUtTIGNvZGUpIGZhaWxzIGFzCj4+IGBncnViX2Vycm5vYCBpcyBub3cgc2V0LiBQcmludCB0
aGUgZXhpc3RpbmcgZXJyb3JzIG91dCBmaXJzdCwgYmVmb3JlCj4KPiBUaG91Z2ggeW91IGFyZSBy
ZXNldHRpbmcgZ3J1Yl9lcnJubyBub3cgc28gdGhhdCBMVUtTIGNvZGUgdGhlbiBkb2VzIAo+IG5v
dCBmYWlsIHVubmVjZXNzYXJpbHk/IEl0J3Mgbm90IHF1aXRlIGNsZWFyIHdoYXQgdGhlIGFib3Zl
IHdhbnRzIHRvIAo+IGNvbnZleS4KPgoKWWVhaCwgdGhhdCdzIGl0LiBJZiB3ZSBkbyBub3RoaW5n
IHdpdGggYGdydWJfZXJybm9gIGhlcmUsIHRoZW4gY29kZSB3aWxsIApldmVudHVhbGx5IGV4ZWN1
dGUgdGhhdCBjaGVja3MgaWYgYGdydWJfZXJybm9gIGlzIHNldC4gSXQnbGwgc2VlIHRoYXQgaXQg
CmlzIGFuZCBmYWlsLCBldmVuIHRob3VnaCB0aGVyZSB3YXMgbm8gYWN0dWFsIGZhaWx1cmUsIGl0
IHdhcyBqdXN0IHNldCAKYmVmb3JlIGZyb20gd2hlbiB0aGUgcHJvdGVjdG9yIGZhaWxlZC4gSSBj
b3VsZCBjaGFuZ2UgaXQgdG8gcmVhZCAKc29tZXRoaW5nIGxpa2U6CgpJZiBgZ3J1Yl9lcnJub2Ag
d2FzIHByZXZpb3VzbHkgc2V0LCBwcmludCBvdXQgdGhlIGVycm9yIGFuZCBjbGVhciAKYGdydWJf
ZXJybm9gLgoKPj4gcHJvY2VlZGluZyB3aXRoIHRoZSBwYXNzcGhyYXNlLgo+Cj4KPj4KPj4gU2ln
bmVkLW9mZi1ieTogUGF0cmljayBDb2xwIDxwYXRyaWNrLmNvbHBAb3JhY2xlLmNvbT4KPj4gU2ln
bmVkLW9mZi1ieTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+Cj4+IC0tLQo+PiDCoCBncnViLWNv
cmUvZGlzay9jcnlwdG9kaXNrLmMgfCA3ICsrKysrKy0KPj4gwqAgMSBmaWxlIGNoYW5nZWQsIDYg
aW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQo+Pgo+PiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3Jl
L2Rpc2svY3J5cHRvZGlzay5jIGIvZ3J1Yi1jb3JlL2Rpc2svY3J5cHRvZGlzay5jCj4+IGluZGV4
IDBjYTFhNWM0ZC4uMGRiZjYwMWM0IDEwMDY0NAo+PiAtLS0gYS9ncnViLWNvcmUvZGlzay9jcnlw
dG9kaXNrLmMKPj4gKysrIGIvZ3J1Yi1jb3JlL2Rpc2svY3J5cHRvZGlzay5jCj4+IEBAIC0xMTkx
LDExICsxMTkxLDE2IEBAIGdydWJfY3J5cHRvZGlza19zY2FuX2RldmljZV9yZWFsIChjb25zdCBj
aGFyIAo+PiAqbmFtZSwKPj4gwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBzb3VyY2UtPm5hbWUsIHNv
dXJjZS0+cGFydGl0aW9uICE9IE5VTEwgPyAiLCIgOiAiIiwKPj4gwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoCBwYXJ0ICE9IE5VTEwgPyBwYXJ0IDogTl8oIlVOS05PV04iKSwgZGV2LT51dWlkKTsKPj4g
wqDCoMKgwqDCoMKgwqAgZ3J1Yl9mcmVlIChwYXJ0KTsKPj4gLcKgwqDCoMKgwqAgZ290byBlcnJv
cjsKPj4gwqDCoMKgwqDCoCB9Cj4+IMKgIMKgwqDCoCBpZiAoIWNhcmdzLT5rZXlfbGVuKQo+PiDC
oMKgwqDCoMKgIHsKPj4gK8KgwqDCoMKgwqAgaWYgKGdydWJfZXJybm8pCj4+ICvCoMKgwqAgewo+
PiArwqDCoMKgwqDCoCBncnViX3ByaW50X2Vycm9yICgpOwo+PiArwqDCoMKgwqDCoCBncnViX2Vy
cm5vID0gR1JVQl9FUlJfTk9ORTsKPj4gK8KgwqDCoCB9Cj4+ICsKPj4gwqDCoMKgwqDCoMKgwqAg
LyogR2V0IHRoZSBwYXNzcGhyYXNlIGZyb20gdGhlIHVzZXIsIGlmIG5vIGtleSBkYXRhLiAqLwo+
PiDCoMKgwqDCoMKgwqDCoCBhc2twYXNzID0gMTsKPj4gwqDCoMKgwqDCoMKgwqAgcGFydCA9IGdy
dWJfcGFydGl0aW9uX2dldF9uYW1lIChzb3VyY2UtPnBhcnRpdGlvbik7CgoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
