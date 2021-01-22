Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1l31gW-0007rJ-A7
	for mharc-grub-devel@gnu.org; Fri, 22 Jan 2021 14:01:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34278)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Mario.Limonciello@dell.com>)
 id 1l31N9-000498-PV
 for grub-devel@gnu.org; Fri, 22 Jan 2021 13:41:28 -0500
Received: from mx0a-00154904.pphosted.com ([148.163.133.20]:7128)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Mario.Limonciello@dell.com>)
 id 1l31N4-00080j-4o
 for grub-devel@gnu.org; Fri, 22 Jan 2021 13:41:27 -0500
Received: from pps.filterd (m0170390.ppops.net [127.0.0.1])
 by mx0a-00154904.pphosted.com (8.16.0.43/8.16.0.43) with SMTP id
 10MIQoqM030052; Fri, 22 Jan 2021 13:41:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dell.com;
 h=from : to : cc :
 subject : date : message-id : references : in-reply-to : content-type :
 content-transfer-encoding : mime-version; s=smtpout1;
 bh=PtAOOmNZEgLKat+mOfd6+b/8R5MO3ZRwXO095H3ugm4=;
 b=VQgm7Bh2ifYI1TpciKaUZ/trMm/dsHSSPabz4WeO/uecbT8gMYMVBotN6wHGVm3B5Bv/
 1i2LI9DQLj5fQn7yfYs7sWau/QTDqVHfa9N+8KQJ+3FB3y3GpU9SaNmEssn3w80pKQZC
 RSJ+33bPT3Ve9IpH+k8T87rUTwhurHTCU21QSgtO3BOAf6wlOLgTR9F20pJKPV02MQWq
 REiRX7gpjyhtGw0rX+XrklSQ6iKwUxd00PW3Ry2aFCbmHGbdIjWwMyj1JfVmmvSSbNns
 VAwOjemPM9K3NUgiYHAjmPagq67DDfJUSMH5pz+v5vuI4gb019pMUukSkrIbEvbFWrAF bw== 
Received: from mx0a-00154901.pphosted.com (mx0a-00154901.pphosted.com
 [67.231.149.39])
 by mx0a-00154904.pphosted.com with ESMTP id 367k1hwgky-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 22 Jan 2021 13:41:12 -0500
Received: from pps.filterd (m0142699.ppops.net [127.0.0.1])
 by mx0a-00154901.pphosted.com (8.16.0.43/8.16.0.43) with SMTP id
 10MIef5R166505; Fri, 22 Jan 2021 13:41:12 -0500
Received: from nam11-co1-obe.outbound.protection.outlook.com
 (mail-co1nam11lp2168.outbound.protection.outlook.com [104.47.56.168])
 by mx0a-00154901.pphosted.com with ESMTP id 36846sr06v-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 22 Jan 2021 13:41:12 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=GpqyuQMGhoVvAiTOIQT8Ov6LEqU7B9HYoUcwswxzanWLZtSjrSkVx7wjDkIR00gK6RZJeXgokXafhWzOOdiULrwjMQVjoSt4PAEt3GMactvf/UwKaNxIGXFfoFbMJIt+IHbOh46vP361M53c1hSi4V9CrGb8sN4SxNcCUIxk8PQh4dtoQIHBJqDsqxCKyUyXdGoGD3tlY13lIlyaR63/2TnOTie3YAmpE8CQwrvEz4VpPprgCBMoakieHvxWkLM0vtYx6viJeco4M9tjXEeTj3MoUTlpaMxMZTwtGxxCy+1OmqEJML541ZVnFOEAh6+fEG3z/5Te7M5fS9/16kUeHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PtAOOmNZEgLKat+mOfd6+b/8R5MO3ZRwXO095H3ugm4=;
 b=B9A5fgHzZUpvwbz4f2kfq/b1Wi0NeuCmT1dYpDqxz5Lwc9rbz9OTpBBXqCcpsx0E+Pt2jyEUb2gRRxZx0cqdI66XekMkQdZgjXlBrmrJeCNvPoC6F+1Jwf7p9b6KxZQwhalNdPOfVyYnb4uoiFXOi6Infjv3B2eS/eaiL9w05t3V4R/SLTWed7FYHGwLhlxhhO0WDhZsTIaguIu7wFGr8HYoXKCLpHpJlDnRJayl56s5YANCPFZ/Dmsti6ucz9ecCLzcbBLAxkzII+sqrcbpv7OItQKCashW1m90rJxzerJFs/sMallO4HoqRU0blvm39N+XIL563G47BFK835BpcQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=dell.com; dmarc=pass action=none header.from=dell.com;
 dkim=pass header.d=dell.com; arc=none
Received: from SA1PR19MB4926.namprd19.prod.outlook.com (2603:10b6:806:1a6::18)
 by SA1PR19MB4976.namprd19.prod.outlook.com (2603:10b6:806:184::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3784.15; Fri, 22 Jan
 2021 18:41:10 +0000
Received: from SA1PR19MB4926.namprd19.prod.outlook.com
 ([fe80::1c92:24d3:b11f:bc50]) by SA1PR19MB4926.namprd19.prod.outlook.com
 ([fe80::1c92:24d3:b11f:bc50%6]) with mapi id 15.20.3784.015; Fri, 22 Jan 2021
 18:41:10 +0000
From: "Limonciello, Mario" <Mario.Limonciello@dell.com>
To: "Guilherme G. Piccoli" <gpiccoli@canonical.com>, "Barabash, Alexander"
 <Alexander.Barabash@dell.com>, "Engel, Amit" <Amit.Engel@Dell.com>, "K,
 Narendra" <Narendra.K@dell.com>
CC: "Guilherme G. Piccoli" <kernel@gpiccoli.net>, "halves@canonical.com"
 <halves@canonical.com>, Jay Vosburgh <jay.vosburgh@canonical.com>, Dan
 Streetman <ddstreet@canonical.com>,
 Gavin Guo <gavin.guo@canonical.com>, "x86@kernel.org" <x86@kernel.org>,
 "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: RE: Dell BIOS issue reading Disk Extended data
Thread-Topic: Dell BIOS issue reading Disk Extended data
Thread-Index: AQHW8O12yCO+88QVlEmsgh1JncLid6oz+YoQ
Date: Fri, 22 Jan 2021 18:41:10 +0000
Message-ID: <SA1PR19MB4926F137272CF5AB3FB788A6FAA09@SA1PR19MB4926.namprd19.prod.outlook.com>
References: <aa4ab0c5-76b3-7b0d-ee61-f2df4e28b689@canonical.com>
In-Reply-To: <aa4ab0c5-76b3-7b0d-ee61-f2df4e28b689@canonical.com>
Accept-Language: en-US
Content-Language: en-US
X-Mentions: Narendra_K@Dell.com
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_17cb76b2-10b8-4fe1-93d4-2202842406cd_Enabled=True;
 MSIP_Label_17cb76b2-10b8-4fe1-93d4-2202842406cd_SiteId=945c199a-83a2-4e80-9f8c-5a91be5752dd;
 MSIP_Label_17cb76b2-10b8-4fe1-93d4-2202842406cd_Owner=Mario_Limonciello@Dell.com;
 MSIP_Label_17cb76b2-10b8-4fe1-93d4-2202842406cd_SetDate=2021-01-22T18:40:05.3111299Z;
 MSIP_Label_17cb76b2-10b8-4fe1-93d4-2202842406cd_Name=External Public;
 MSIP_Label_17cb76b2-10b8-4fe1-93d4-2202842406cd_Application=Microsoft Azure
 Information Protection;
 MSIP_Label_17cb76b2-10b8-4fe1-93d4-2202842406cd_ActionId=a92cc079-3611-4736-b7d8-addeef20db94;
 MSIP_Label_17cb76b2-10b8-4fe1-93d4-2202842406cd_Extended_MSFT_Method=Manual
authentication-results: canonical.com; dkim=none (message not signed)
 header.d=none;canonical.com; dmarc=none action=none header.from=Dell.com;
x-originating-ip: [76.251.167.31]
x-ms-publictraffictype: Email
x-ms-office365-filtering-correlation-id: e248b6f8-8840-4682-f7c0-08d8bf0549f2
x-ms-traffictypediagnostic: SA1PR19MB4976:
x-ms-exchange-transport-forked: True
x-microsoft-antispam-prvs: <SA1PR19MB4976B8A82158CF0A7198C064FAA09@SA1PR19MB4976.namprd19.prod.outlook.com>
x-exotenant: 2khUwGVqB6N9v58KS13ncyUmMJd8q4
x-ms-oob-tlc-oobclassifiers: OLM:10000;
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: 1qDTydKMI2tF577rdFO5J/tgD3C8bsYbIlheNKvohH8vuokTtPiRQaUmuGu1lik65ygoPRSddH2TvpRC0iWx5ILwumoaulC4fXQ/oiflkB9+CizncCEYXMVeXJUvgzIr/AYR4HVyYyvBAVNhFeYLASIva+yI2sOUsLUKtQAyj+z2RrBe27uie/A8I8PwFecyIm2id3GKUp/tJ5h22IWiCkVeLXS7KJDVrkK8WrOWEQiJ+gw3laTCdx+KDvdY2FoJCittPEPhyAyh0vDzdnoa+F/ulJ9bAVgR3vcbm0tnV2YrxlCBQPY7/IW9nQi9VthA7VjaHFtqjBlcOzN2NYrYIM6k1tO1LpzaPlswAn1EbTcwwlR3AtkZwitZ09pU1REPVC/5hBVGYX2HK9ouPuKEXdcdO8afSLLcx2skg8qZr4TbJQhutt9YCj9TLorL+iuXx60WYUMuxxJGIam8AZE0cicGWJx5zJcovcnkOAJ9hHr9QV9cHgP+av9UCPHQY9SM1egulQyfZ/rCOGCRc9OiFBeK70yYE8ibGIWw0TV8c4w1ptefr/6R0R4zDZumHH7Rkmi8QL63tV1HsvQrWZ56JCkpWJLG0Dza6ep25QCuFGI=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA1PR19MB4926.namprd19.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(4636009)(396003)(39860400002)(366004)(376002)(136003)(346002)(9686003)(316002)(786003)(33656002)(966005)(478600001)(83380400001)(86362001)(55016002)(6636002)(71200400001)(2906002)(7696005)(4326008)(54906003)(110136005)(66476007)(66946007)(66446008)(64756008)(66556008)(26005)(52536014)(76116006)(6506007)(8676002)(186003)(8936002)(5660300002);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata: =?utf-8?B?Y3Y4Z2oyekVMVGtXaFIyNkF3dzhIY05RcVRkekltTThFN1ByZkh1YVkrM3dE?=
 =?utf-8?B?ZmxnMEVKdFA0V0ZvOHJjSUpOUEhIV1JIV2JDaXRHODdZRmRRbjlxTXJKU0VB?=
 =?utf-8?B?c3lBUXd4RStBT1A0Y3dySThya1FCazVFNWtZM2FRazRtUWlJd09OSUNLYWxI?=
 =?utf-8?B?UnVwSkdmaS9KNUFneTUwVldZNVZyeUtDN09lRWd2M3NSSWY3RjVDR2ZIOUdx?=
 =?utf-8?B?QUx0MGNINEdjMXdQQ3kxdmpTQUg3WGdKZUxZNHA5VWc5bHNoNERFWE96OE9p?=
 =?utf-8?B?S1JVQ0ZiMEhzQUtjMWlwSkgvTXRaM3hWdzBoaDJQK1Jkb0hmcWFKRmxGdDhh?=
 =?utf-8?B?UjJRZGQrclRSMDlFM0gxRzVFTmFlT0FCQ3h1QXFMZGc2Wkk0dy9lUjA0UVI1?=
 =?utf-8?B?QzYrOVV6SDErNVFINEVudmMrRVNGdWdVM2IzUTZmS1N3NldmenY2eUM3RTVz?=
 =?utf-8?B?WWxvQVhrRkJTanIyNUU2OHVpMnFmdGRPMENLTDc2TkY0Z014bzVCMzViQnpS?=
 =?utf-8?B?NXpIcXAyTCtTWmdqSE5zai9od3RQSVhGQ0pZajR4TGlINVVUV2xJSEZoaUEv?=
 =?utf-8?B?S2lOQ3djNDg1a0dFRFRIYkJCYWhUYnN3QmlMUEcySlZ6SndvYmRCZ1FoN3Bs?=
 =?utf-8?B?SFNWNWs5dmhMTTRucWgwdDBZTXZvNnBsdy90bGRoYVk1clk5ekQzZ3BJUWNp?=
 =?utf-8?B?dzkzWnhPSnU1VjAxamU0b1FMa08zdzlFcTZHVzBOWlFmeXVWRWdrTTJBV2pX?=
 =?utf-8?B?aEcrR3VpSSt0N0RWZVBoQzdyK01LdS9BNTF6QVBiZ1d2NmEzQ0JIOXRSTXNk?=
 =?utf-8?B?MDlhaTUxbVhYbDNmK09VbXUyc21lbmNpSEVURGRCTlhXTWhBbnlkRnh4M1Rl?=
 =?utf-8?B?UlRuWEp0dWhDcW44Z1FQMXVSL3F3SmNDTXVobTF6OHYrbkpIRWJoS1h5UlFJ?=
 =?utf-8?B?anV4Mk9qUERDMGVWekFtOWtvbDdLdFU1ZitjMmVLNmlpK1JkVzJzdzQ1eUN5?=
 =?utf-8?B?MVUyc1ZVcGtkZDJ4OGJsZ3dpU2ZBaWo1WXhIWlNpeldaOW5QUTVnaWxIMTdR?=
 =?utf-8?B?bmhpN21mME1tUlJQYVhFdGRRSlJvYWYzenNxa2tkZ2VDeWVUSUFIemxLM1FX?=
 =?utf-8?B?amJ6M3V0N3JPQk5FSlQvdUdsVkVDZDVlZGpweHJhRzdPK2hLdlJ6K3R0TEly?=
 =?utf-8?B?MzB0V1F0Slh4MCtNYUszRU9qRG0vY0lHdWVXREtlNXpVZWdhOGFQYTlsZ2Np?=
 =?utf-8?B?d0ZnUkp2LzNCcEpERlVLOTQxZzllNzZYOGVRQnRIVUNpMUwxbmFvZkFuSGdC?=
 =?utf-8?Q?QjaD1WE1zqqy4=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-OriginatorOrg: Dell.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA1PR19MB4926.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e248b6f8-8840-4682-f7c0-08d8bf0549f2
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Jan 2021 18:41:10.7425 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 945c199a-83a2-4e80-9f8c-5a91be5752dd
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: VW9Fy/LScnhPvqUmyydjvrU5P3SFSGjZrX9tHWAyEIpueXpo3KOgXfkPVb1DmA2U4kXmDS4lIwG9QVdhn4jdFV55WH9cjGVF1QeDoXc7Gwc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR19MB4976
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.343, 18.0.737
 definitions=2021-01-22_13:2021-01-22,
 2021-01-22 signatures=0
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0
 phishscore=0 clxscore=1011 malwarescore=0 mlxscore=0 suspectscore=0
 spamscore=0 impostorscore=0 adultscore=0 priorityscore=1501
 mlxlogscore=999 bulkscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.12.0-2009150000 definitions=main-2101220095
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 phishscore=0 suspectscore=0
 malwarescore=0 mlxlogscore=999 mlxscore=0 adultscore=0 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2101220095
Received-SPF: pass client-ip=148.163.133.20;
 envelope-from=Mario.Limonciello@dell.com; helo=mx0a-00154904.pphosted.com
X-Spam_score_int: -29
X-Spam_score: -3.0
X-Spam_bar: ---
X-Spam_report: (-3.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.182,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 22 Jan 2021 14:01:26 -0500
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 22 Jan 2021 18:41:28 -0000

PiANCj4gSGVsbG8gRGVsbCBmb2xrcywgSSdtIEd1aWxoZXJtZSBQaWNjb2xpIGZyb20gQ2Fub25p
Y2FsIC0gZmlyc3Qgb2YgYWxsLA0KPiBhcG9sb2dpZXMgZm9yIHRoZSBvdXQtb2Ytbm93aGVyZSBj
b21tdW5pY2F0aW9uLiBXZSd2ZSBiZWVuIGludmVzdGlnYXRpbmcNCj4gYW4gaXNzdWUgdGhhdCBz
ZWVtcyB0byBkYXRlIGxvbmcgdGltZSBhZ28sIGFuZCBldmVudHVhbGx5IHdlIGNvdWxkDQo+IG5h
cnJvdyBpdCB0byB3aGF0IGFwcGVhcnMgdG8gYmUgYSBEZWxsIEJJT1MgYnVnLiBOb3RpY2UgSSdt
IGFsc28gbG9vcGluZw0KPiBhIGtlcm5lbCB4ODYgTUwgYW5kIGdydWItZGV2ZWwsIGp1c3QgZm9y
IHRoZSBwdXJwb3NlIG9mIGFyY2hpdmluZyBzdWNoDQo+IGRpc2N1c3Npb24gaW4gcHVibGljIGxp
c3RzLCB0byBoZWxwIG90aGVycyB0aGF0IG1heSBmaW5kIHN1Y2ggYW4gaXNzdWUNCj4gaW4gdGhl
IGZ1dHVyZS4NCj4gDQo+IFNpbmNlIEkgZG9uJ3QgaGF2ZSBjb250YWN0cyBvZiBEZWxsIHJlcHJl
c2VudGF0aXZlcywgSSd2ZSBqdXN0IHJhaXNlZCBhDQo+IGxpc3Qgb2YgcGVvcGxlIGZyb20gRGVs
bCBjb250cmlidXRpbmcgdG8ga2VybmVsIGluIHRoZSBsYXN0IDIgeWVhcnMgLQ0KPiBtYXliZSBv
bmUgb2YgeW91IGNvdWxkIHBvaW50IG1lIHRvd2FyZHMgdGhlIHBhdGggb2YgYSBwcm9wZXINCj4g
Y29udGFjdC9jaGFubmVsIHRvIGRpc2N1c3Mgc3VjaCBhbiBpc3N1ZS4gSWYgbm90LCBJJ20gc29y
cnkgZm9yIHRoZSBub2lzZS4NCj4gTGV0IG1lIGRldGFpbCB0aGUgcHJvYmxlbSB3ZSdyZSBvYnNl
cnZpbmcgLSBub3RpY2UgYWxsIG9mIHRoaXMgaXMgYWJvdXQNCj4gbGVnYWN5IEJJT1MgbW9kZSwg
bm90IFVFRkkuDQoNCk1vc3Qgb2YgdGhlIGd1eXMgeW91IENDJ2VkIGZyb20gRGVsbCB3b3JrIG9u
IGNsaWVudCByZWxhdGVkIHRoaW5ncywgbm90DQpzZXJ2ZXJzLiAgU28gSSdsbCBtb3ZlIHNvbWUg
b2YgdGhlIGNsaWVudCBndXlzIG9mZiBvZiB0aGlzIHRocmVhZCBpbnRvIEJDQy4NCkBLLCBOYXJl
bmRyYSBjYW4geW91IHBsZWFzZSByYWlzZSB0aGlzIHdpdGggdGhlIGFwcHJvcHJpYXRlIHRlYW0/
DQoNCj4gDQo+IEFmdGVyIGNyZWF0aW5nIGEgSFcgUkFJRCBvbiBhIERlbGwgUG93ZXJFZGdlIFI3
MzAgKFJBSUQ1LCB0b3RhbCBvZiA4VCksDQo+IEdSVUIgZmFpbHMgdG8gbG9hZCBpdHMgbW9kdWxl
cywgZHJvcHBpbmcgdG8gInJlc2N1ZSBtb2RlIi4gQWZ0ZXIgYSBsb3QNCj4gb2YgaW52ZXN0aWdh
dGlvbiwgd2UgbmFycm93ZWQgdGhlIGlzc3VlIHRvIGEgYmFkIHJldHVybiBmcm9tIEJJT1MgdG8N
Cj4gc2VydmljZSA0OGgsIGludCAxM2ggWzBdIC0gdGhpcyBpcyB0aGUgd2F5IEdSVUIgY29sbGVj
dHMgZGlzayBzaXplDQo+IGluZm9ybWF0aW9uLiBUbyBkb3VibGUtY2hlY2sgdGhhdCwgSSd2ZSBi
b290ZWQgTGludXggaW4gMTYtYml0IHJlYWxtb2RlDQo+IGFuZCB3aXRoIHRoYXQsIEkgY291bGQg
b2JzZXJ2ZSB0aGF0IEVERCBtb2R1bGUgWzFdIGdldHMgdGhlIHNhbWUgd3JvbmcNCj4gdmFsdWUg
YXMgdG90YWwgc2VjdG9ycyAtIGJvdGggR1JVQiBhbmQga2VybmVsIEVERCByZXR1cm5zIDB4RkZG
RkZGRkYuDQo+IFRoZSBjb3JyZWN0IHZhbHVlIHdvdWxkIGJlIDB4M0EzNjAwMDAwIGFjY29yZGlu
ZyB0byBTQ1NJIFJlYWQgQ2FwYWNpdHkNCj4gMTYgY29tbWFuZCAodGVzdGVkIHRocm91Z2ggdGhl
IHNnX3JlYWRjYXAgdG9vbCkuIEluIHRoZSBQLlMuIHNlc3Npb24NCj4gYmVsb3cgdGhlcmUgYXJl
IGRldGFpbHMgb2YgdGhlIG91dHB1dHMgY29sbGVjdGVkIGJ5IEdSVUINCj4gaW5zdHJ1bWVudGF0
aW9uLCBrZXJuZWwgRUREIGFuZCBzZ19yZWFkY2FwIHRvb2wuDQo+IA0KPiBUaGVyZSBhcmUgc29t
ZSB3b3JrYXJvdW5kcyB0byB0aGF0LCBsaWtlIGhhdmluZyBhIHNtYWxsZXIgcGFydGl0aW9uDQo+
IF9iZWZvcmVfIHRoZSByb290ZnMgaW4gdGhlIGRpc2sgdG9wb2xvZ3ksIHRvIGhvbGQgZ3J1YiBt
b2R1bGVzIGFuZA0KPiBsaW51eC9pbml0cmQgaW1hZ2VzIC0gaW4gdGhhdCBjYXNlIGl0IHNlZW1z
IHRoZSBCSU9TIHJlc3BvbmRzIHRoZSBpbnQNCj4gMTNoLzQ4aCBzZXJ2aWNlIHdpdGggcHJvcGVy
IHZhbHVlcywgYnV0IHRoaXMgaXNzdWUgZGF0ZXMgZnJvbSBhIHdoaWxlDQo+IGFnbyBbM11bNF0s
IHNvIEknbSBoZXJlYnkgc2Vla2luZyBhIHByb3BlciBkaXNjdXNzaW9uIHdpdGggRGVsbCBmaXJt
d2FyZQ0KPiBlbmdpbmVlcnMgdG8gdW5kZXJzdGFuZCBpZiB0aGF0IGNvdWxkIGJlIGZpeGVkIG9y
IGF0IGxlYXN0IHRvIHVuZGVyc3RhbmQNCj4gdGhlIHJvb3QgY2F1c2Ugb2Ygc3VjaCBsaW1pdGF0
aW9uLg0KPiBUaGFua3MgaW4gYWR2YW5jZSwNCj4gDQo+IA0KPiBHdWlsaGVybWUNCj4gDQo+IA0K
PiBbMF0NCj4gaHR0cHM6Ly9lbi53aWtpcGVkaWEub3JnL3dpa2kvSU5UXzEzSCNJTlRfMTNoX0FI
PTQ4aDpfRXh0ZW5kZWRfUmVhZF9Ecml2ZV9QYXJhDQo+IG1ldGVycw0KPiANCj4gWzFdDQo+IGh0
dHBzOi8vZ2l0Lmtlcm5lbC5vcmcvcHViL3NjbS9saW51eC9rZXJuZWwvZ2l0L3RvcnZhbGRzL2xp
bnV4LmdpdC90cmVlL2FyY2gveA0KPiA4Ni9ib290L2VkZC5jDQo+IA0KPiBbMl0gaHR0cHM6Ly9h
c2t1YnVudHUuY29tL3EvODY3MDQ3DQo+IA0KPiBbM10gaHR0cHM6Ly9hc2t1YnVudHUuY29tL3Ev
NDE2NDE4DQo+IA0KPiANCj4gUC5TLiBHUlVCIGRlYnVnIG91dHB1dCBbZHVtcCBvZiBzdHJ1Y3Qg
Z3J1Yl9iaW9zZGlza19kcnAgaW4NCj4gZ3J1Yl9iaW9zZGlza19nZXRfZGlza2luZm9fcmVhbCgp
IGZ1bmN0aW9uXToNCj4gDQo+IHNpemU9MWUsIGZsYWdzPTkNCj4gY3lsPTAsIGhlYWRzPTAsIHNl
Yz0wDQo+IGJ5dGVzcF9zPTIwMCwgdG90YWw9ZmZmZmZmZmYsDQo+IA0KPiANCj4ga2VybmVsIEVE
RCBvdXRwdXQ6DQo+IFsgICAgMC43NDEzNzhdIGVkZFswXS0+dG90YWxfc2Vjcz1mZmZmZmZmZg0K
PiANCj4gDQo+IHNnX3JlYWRjYXAgb3V0cHV0Og0KPiAkIHNnX3JlYWRjYXAgL2Rldi9zZGINCj4g
UkVBRCBDQVBBQ0lUWSAoMTApIGluZGljYXRlcyBkZXZpY2UgY2FwYWNpdHkgdG9vIGxhcmdlDQo+
ICAgbm93IHRyeWluZyAxNiBieXRlIGNkYiB2YXJpYW50DQo+IFJlYWQgQ2FwYWNpdHkgcmVzdWx0
czoNCj4gICAgUHJvdGVjdGlvbjogcHJvdF9lbj0wLCBwX3R5cGU9MCwgcF9pX2V4cG9uZW50PTAN
Cj4gICAgTG9naWNhbCBibG9jayBwcm92aXNpb25pbmc6IGxicG1lPTAsIGxicHJ6PTANCj4gICAg
TGFzdCBsb2dpY2FsIGJsb2NrIGFkZHJlc3M9MTU2MjU4Nzk1NTEgKDB4M2EzNWZmZmZmKSwgTnVt
YmVyIG9mDQo+IGxvZ2ljYWwgYmxvY2tzPTE1NjI1ODc5NTUyDQo+IFsuLi5dDQo=

