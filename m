Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qCiQz-00043c-H0
	for mharc-grub-devel@gnu.org; Fri, 23 Jun 2023 11:10:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fred.baksik@mrcy.com>)
 id 1qCiQy-00043J-6c
 for grub-devel@gnu.org; Fri, 23 Jun 2023 11:10:48 -0400
Received: from us-smtp-delivery-150.mimecast.com ([170.10.129.150])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fred.baksik@mrcy.com>)
 id 1qCiQv-00026m-OC
 for grub-devel@gnu.org; Fri, 23 Jun 2023 11:10:47 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mrcy.com;
 s=mimecast20201118; t=1687533043;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=Kkc7nt5FKUHtQ2jMg/YIw+eYE3lUOLaQCRbMn3uz6ls=;
 b=CbDBc65iZswEpT3aIiq4OfDrNg+qt1lvOO4x0bXSYD3Mf9pG7DMJQ14I4TGOzON307gjYG
 1hSvNydUtIS4Fh1ocDpJxOleAzZy4eOWoZsO4/TCU335mjfNXIfuEfVyngUxXyD9nWx6nU
 cX+H5/BUkMAy/4pmfbtpfW3yGoaStlg=
Received: from USG02-CY1-obe.outbound.protection.office365.us
 (mail-cy1usg02lp0177.outbound.protection.office365.us [23.103.199.177]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-539-jtPBftUrNo-b0ASEYqSwJg-1; Fri, 23 Jun 2023 11:10:39 -0400
X-MC-Unique: jtPBftUrNo-b0ASEYqSwJg-1
Received: from BN2P110MB1190.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:17f::20)
 by BN2P110MB1238.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:17f::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6521.26; Fri, 23 Jun
 2023 15:10:36 +0000
Received: from BN2P110MB1190.NAMP110.PROD.OUTLOOK.COM
 ([fe80::7193:dd3a:7c5b:aab3]) by BN2P110MB1190.NAMP110.PROD.OUTLOOK.COM
 ([fe80::7193:dd3a:7c5b:aab3%5]) with mapi id 15.20.6521.026; Fri, 23 Jun 2023
 15:10:36 +0000
From: "Baksik, Fred [USA]" <fred.baksik@mrcy.com>
To: Daniel Kiper <dkiper@net-space.pl>
CC: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: RE: [EXTERNAL] Re: grub-2.06 fails to load 64bit Multiboot2 ELF with
 regions above 4GiB
Thread-Topic: [EXTERNAL] Re: grub-2.06 fails to load 64bit Multiboot2 ELF with
 regions above 4GiB
Thread-Index: AdmOQW1fc+RY43CeSEmHyCjCnmedsQR/l8SwAWerW4AAAUAycA==
Date: Fri, 23 Jun 2023 15:10:36 +0000
Message-ID: <BN2P110MB1190A69D1D7B83307C15FCB89223A@BN2P110MB1190.NAMP110.PROD.OUTLOOK.COM>
References: <1d91e73944c94ae6b8f307127ee3b826@BN2P110MB1190.NAMP110.PROD.OUTLOOK.COM>
 <BN2P110MB1190647526DB7DF820B182F19258A@BN2P110MB1190.NAMP110.PROD.OUTLOOK.COM>
 <20230623142453.fpjil55o6nktmaqt@tomti.i.net-space.pl>
In-Reply-To: <20230623142453.fpjil55o6nktmaqt@tomti.i.net-space.pl>
Accept-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-dg-ref: =?us-ascii?Q?PG1ldGE+PGF0IG5tPSJib2R5Lmh0bWwiIHA9ImM6XHVzZXJzXGZiYWtzaWtc?=
 =?us-ascii?Q?YXBwZGF0YVxyb2FtaW5nXDA5ZDg0OWI2LTMyZDMtNGE0MC04NWVlLTZiODRi?=
 =?us-ascii?Q?YTI5ZTM1Ylxtc2dzXG1zZy0xOWNmN2Y1Zi0xMWQ4LTExZWUtODA1Yi03MGI1?=
 =?us-ascii?Q?ZTgwODU1ZDVcYW1lLXRlc3RcMTljZjdmNjEtMTFkOC0xMWVlLTgwNWItNzBi?=
 =?us-ascii?Q?NWU4MDg1NWQ1Ym9keS5odG1sIiBzej0iMTg1ODQiIHQ9IjEzMzMyMDA2NjM0?=
 =?us-ascii?Q?ODgzMTEwMCIgaD0iSmE4WGMvNlVobkJrWWRzaWtoMkZWWlZ4b0g4PSIgaWQ9?=
 =?us-ascii?Q?IiIgYmw9IjAiIGJvPSIxIiBjaT0iY0FBQUFFUkhVMVJTUlVGTkNnVUFBTlFG?=
 =?us-ascii?Q?QUFCOFVTZmM1S1haQWI3eXVZVmc1VGY4dnZLNWhXRGxOL3dJQUFBQUFBQUFB?=
 =?us-ascii?Q?QUFBQUFCd0FBQUFkQUFBQU9RQUFBRHdCQUFBQUFBQUFBQUFBQUFBQUFBQUFB?=
 =?us-ascii?Q?QUFBQUVCQVFBQkFBQUFmMElHdEFBQUFBQUFBQUFBQUFBQUFIUUFBQUFBQUFB?=
 =?us-ascii?Q?QUFBQUFBQUVBQUFBVUFBQUFTQUFBQUdjQVpRQnVBR1VBY2dCaEFIUUFid0J5?=
 =?us-ascii?Q?QUFBQWJRQnBBR01BY2dCdkFITUFid0JtQUhRQUlBQjNBRzhBY2dCa0FDQUFN?=
 =?us-ascii?Q?UUExQUNBQUtBQm1BR2tBYkFCMEFHVUFjZ0JsQUdRQUlBQnRBR1VBWkFCcEFI?=
 =?us-ascii?Q?VUFiUUFwQUFBQW5nQUFBR0VBWkFCa0FISUFaUUJ6QUhNQUFBQUFBQUFBQUFB?=
 =?us-ascii?Q?QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFB?=
 =?us-ascii?Q?QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFB?=
 =?us-ascii?Q?QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFB?=
 =?us-ascii?Q?QUFBQUFBQVFBQUFBQUFBQUFBQUFBQUFRQUFBQUFBQUFBQ0FBQUFBQUNlQUFB?=
 =?us-ascii?Q?QVl3QjFBSE1BZEFCdkFHMEFYd0J3QUdVQWNnQnpBRzhBYmdBQUFBQUFBQUFB?=
 =?us-ascii?Q?QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFB?=
 =?us-ascii?Q?QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFB?=
 =?us-ascii?Q?QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUJBQUFBQUFB?=
 =?us-ascii?Q?QUFBQUFBQUFCQUFBQUFBQUFBQUlBQUFBQUFKNEFBQUJqQUhVQWN3QjBBRzhB?=
 =?us-ascii?Q?YlFCZkFIQUFhQUJ2QUc0QVpRQnVBSFVBYlFCaUFHVUFjZ0FBQUFBQUFBQUFB?=
 =?us-ascii?Q?QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFB?=
 =?us-ascii?Q?QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFB?=
x-titus-metadata-40: eyJDYXRlZ29yeUxhYmVscyI6IiIsIk1ldGFkYXRhIjp7Im5zIjoiaHR0cDpcL1wvd3d3LnRpdHVzLmNvbVwvbnNcL01lcmN1cnkgU3lzdGVtcyIsImlkIjoiOGM2NWZjNGEtZWU1OC00ZGI4LWEzOTUtZjcxMTRkZjM5NzhkIiwicHJvcHMiOlt7Im4iOiJtcmN5UHJvcHJpZXRhcnkiLCJ2YWxzIjpbeyJ2YWx1ZSI6Ik1lcmN1cnkifV19LHsibiI6Im1yY3lUZWNoRGF0YSIsInZhbHMiOlt7InZhbHVlIjoiTm8ifV19LHsibiI6Im1yY3lDb3VudHJ5Q29udHJvbCIsInZhbHMiOltdfSx7Im4iOiJtcmN5SnVyaXNkaWN0aW9uIiwidmFscyI6W119LHsibiI6Im1yY3lVU09yaWdpbiIsInZhbHMiOltdfSx7Im4iOiJtcmN5Q1VJIiwidmFscyI6W3sidmFsdWUiOiJObyJ9XX0seyJuIjoibXJjeUZPVU8iLCJ2YWxzIjpbeyJ2YWx1ZSI6Ik5vIn1dfSx7Im4iOiJtcmN5RkNJIiwidmFscyI6W3sidmFsdWUiOiJObyJ9XX0seyJuIjoibXJjeVBJSVBISSIsInZhbHMiOlt7InZhbHVlIjoiTm8ifV19LHsibiI6Im1yY3lWaXN1YWxNYXJraW5ncyIsInZhbHMiOlt7InZhbHVlIjoiWWVzIn1dfV19LCJTdWJqZWN0TGFiZWxzIjpbXSwiVE1DVmVyc2lvbiI6IjIwLjMuMjA0OC4xIiwiVHJ1c3RlZExhYmVsSGFzaCI6IjY2UitpVG9OTnZNWVF2d2oyZ20zYnlzMjE4dHRuUGZiZk1tQ2JaZmhVSVZXRGJMSkVlT29EN1hNOEZQVnVhMVUifQ==
x-dg-refone: =?us-ascii?Q?QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFJQUFB?=
 =?us-ascii?Q?QUFBQUFBQUFBQUFBRUFBQUFBQUFBQUFnQUFBQUFBbmdBQUFHTUFkUUJ6QUhR?=
 =?us-ascii?Q?QWJ3QnRBRjhBY3dCekFHNEFYd0JrQUdFQWN3Qm9BRjhBZGdBd0FESUFBQUFB?=
 =?us-ascii?Q?QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFB?=
 =?us-ascii?Q?QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFB?=
 =?us-ascii?Q?QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQVFB?=
 =?us-ascii?Q?QUFBQUFBQUFDQUFBQUFBQ2VBQUFBWXdCMUFITUFkQUJ2QUcwQVh3QnpBSE1B?=
 =?us-ascii?Q?YmdCZkFHc0FaUUI1QUhjQWJ3QnlBR1FBY3dBQUFBQUFBQUFBQUFBQUFBQUFB?=
 =?us-ascii?Q?QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFB?=
 =?us-ascii?Q?QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFB?=
 =?us-ascii?Q?QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUJBQUFBQUFBQUFBSUFBQUFB?=
 =?us-ascii?Q?QUo0QUFBQmpBSFVBY3dCMEFHOEFiUUJmQUhNQWN3QnVBRjhBYmdCdkFHUUFa?=
 =?us-ascii?Q?UUJzQUdrQWJRQnBBSFFBWlFCeUFGOEFkZ0F3QURJQUFBQUFBQUFBQUFBQUFB?=
 =?us-ascii?Q?QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFB?=
 =?us-ascii?Q?QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFB?=
 =?us-ascii?Q?QUFBQUFBQUFBQUFBQUFFQUFBQUFBQUFBQWdBQUFBQUFuZ0FBQUdNQWRRQnpB?=
 =?us-ascii?Q?SFFBYndCdEFGOEFjd0J6QUc0QVh3QnpBSEFBWVFCakFHVUFYd0IyQURBQU1n?=
 =?us-ascii?Q?QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFB?=
 =?us-ascii?Q?QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFB?=
 =?us-ascii?Q?QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFB?=
 =?us-ascii?Q?UUFBQUFBQUFBQUNBQUFBQUFDZUFBQUFaUUJ0QUdFQWFRQnNBRjhBWVFCa0FH?=
 =?us-ascii?Q?UUFjZ0JsQUhNQWN3QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFB?=
 =?us-ascii?Q?QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFB?=
 =?us-ascii?Q?QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFB?=
 =?us-ascii?Q?QUFBQUFBQUFBQUFBQUFHQUFBQUFBQUFBQUFBQUFBQkFBQUFBQUFBQUFJQUFB?=
 =?us-ascii?Q?QUFBQT09Ii8+PC9tZXRhPg=3D=3D?=
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN2P110MB1190:EE_|BN2P110MB1238:EE_
x-ms-office365-filtering-correlation-id: 745bdd5c-456c-45ce-9eca-08db73fbff7e
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam: BCL:0
x-microsoft-antispam-message-info: wKoS9f38lq3AP5ktrcCXtIB2B8H1fXsSIR2cul0yg1J7lNfa6r0ZPWHdl0i0ks/jGkhXiPR4FhSEquOdu+D/eIDYzV0Ygb+HRiJiFFyQryvC4c20QPh1//nAg3nmVCMfdZmy7feWAhM8GJSe5BbOsN6vIe/hbQq5nZtkg+wBpKOAfu7UZsKoKjPWMss9Fs+696mJ4VYP2dlrHBlNbD+eIRJp+EskLD7J54tkrSAGSP134OapMOsoC5BWahSq6pPQk1C2yWc0y1+lM1G5ty/aJlZxj1ROi7fwEmfSyaHPNcc4A/k/IMFG9LRbR7BzstYAAZHeFq8cdPlCiXgPW1hbfkYsDV8yEIE1eFchFCXCVF/KKFOeJF9v+imMG/8u3I5p0hGvVVLr0tFbPykwYV4/bKmlOD9UBgWqVLiZKycw2hVl+VsM5TFsQyK9lF1jXNeKTsHzOB87S1QayEn5yJkA7ffrCMJRL8LkbFERSwtp/DDGH00cNi3ObA3qWiBqJHZj13u2Jexz9EGPKeXel1p9bg+FIVcG3lbIu73QeKJpkIMnEkViic6rzaEretuFiT//
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN2P110MB1190.NAMP110.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230028)(4636009)(136003)(396003)(366004)(39830400003)(451199021)(41320700001)(122000001)(38070700005)(55016003)(38100700002)(166002)(83380400001)(71200400001)(66946007)(66556008)(66476007)(66446008)(8676002)(4326008)(64756008)(7696005)(41300700001)(966005)(8936002)(6916009)(508600001)(76116006)(2906002)(186003)(9686003)(53546011)(52536014)(5660300002)(6506007)(40140700001)(86362001)(33656002);
 DIR:OUT; SFP:1102
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: +qQMYTgUnWEoxXuuKQG3J26MpeyHsd/amgmdw7aBmgaO0iOfxpxdJf/Q/njgheJMeBykQLlixUEIAfAfrKH+04zEem0cHNDqoJarmTAONwE6wuskfOX/a3D06KtjVHPbtYsznUEsm1nyo843H69YE379YafVp5mb1HOvZkmH7UAPxCh28J5FQmcoct2rtJDuT5y5JT646j7rG2xEXdj1hjENaCUXCD2j0Vhdee62Vss+HW/PgBgtCD841hMEUen+HdxHfLRD9lTDpqHJpZUyrstlwsptS/Y09Uw5L3B97s7U+uLpdQPhB9rwAeuESV9RiclIxWBJP8AwL/XZz8+E4F4CcfG9vVcKB++zgnKnmH4sX3aGd3+U2iFNE60ZoySLMVO+CyPCgfeC4Q5Hm3kuMHD0I2a+g/iUG8R0Lg1hy4trH8DKgHyL+k4jLtq3vPjt1frgLkjMSzVPfaRLtnOI74Q1FTBWUyYC/dDmMszeFtc=
MIME-Version: 1.0
X-OriginatorOrg: mrcy.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BN2P110MB1190.NAMP110.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 745bdd5c-456c-45ce-9eca-08db73fbff7e
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Jun 2023 15:10:36.3450 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: ae022af9-8e07-4e09-958c-f7be7ce07d70
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN2P110MB1238
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: mrcy.com
Content-Language: en-US
Content-Type: multipart/alternative;
 boundary="_000_BN2P110MB1190A69D1D7B83307C15FCB89223ABN2P110MB1190NAMP_"
Received-SPF: pass client-ip=170.10.129.150; envelope-from=fred.baksik@mrcy.com;
 helo=us-smtp-delivery-150.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Fri, 23 Jun 2023 15:10:48 -0000

--_000_BN2P110MB1190A69D1D7B83307C15FCB89223ABN2P110MB1190NAMP_
Content-Type: text/plain; charset=WINDOWS-1252
Content-Transfer-Encoding: quoted-printable

That is only true when boot services is enabled.  Which is not always true.
The OS we are loading does not include the boot services tag.

Also it looks like the 4GiB limit was introduced with support of the 3.1.13=
 Relocatable header tag.
It appears that the extra restriction on non-relocatable images was interje=
cted as a side effect.  Refer to multiboot2: Add support for relocatable im=
ages * rhboot/grub2@a620876 * GitHub<https://github.com/rhboot/grub2/commit=
/a620876e3b32e4ea0c9a7b3541fcb9a4dd4fb9eb>

--
Fred Baksik
Senior Principal Software Engineer
Mercury Systems
Office: +1 (978) 967-3405
fred.baksik@mrcy.com<mailto:fred.baksik@us-mission.mrcy.com> | mrcy.com | I=
nnovation That Matters

From: Daniel Kiper <dkiper@net-space.pl>
Sent: Friday, June 23, 2023 10:25 AM
To: Baksik, Fred [USA] <fred.baksik@mrcy.com>
Cc: grub-devel@gnu.org
Subject: [EXTERNAL] Re: grub-2.06 fails to load 64bit Multiboot2 ELF with r=
egions above 4GiB

CAUTION: This email originated from outside of the organization. Do not cli=
ck links or open attachments unless you recognize the sender and know the c=
ontent is safe.

Hi,

On Fri, Jun 16, 2023 at 10:50:14AM +0000, Baksik, Fred [USA] via Grub-devel=
 wrote:
>
> I tried report this issue to the bug-grub mailing list but didn't see the=
 Bug
> Tracker get updated.
> I'd like to get this reported so anyone else using multiboot2 to boot and
> embedded RTOS knows of this problem.
>
> I also supplied a patch that fixes the issue.
>
> Regards,
> Fred Baksik
> Sr Prin Software Engineer
> Systems | Mission
> Mercury Systems
> 6675 Shiloh Road East, Alpharetta, GA 30005
> +1_978.967.3405 office
>
> fred.baksik@mrcy.com<mailto:fred.baksik@mrcy.com> | mrcy.com
>
> From: Baksik, Fred [USA]
> Sent: Wednesday, May 24, 2023 9:14 AM
> To: bug-grub@gnu.org<mailto:bug-grub@gnu.org>
> Subject: grub-2.06 fails to load 64bit Multiboot2 ELF with regions above =
4GiB
>
> GRUB2 fails to load a Multiboot2 ELF with loadable regions above 4GiB.  T=
he
> error seen is "segment crosses 4 GiB border".
>
> The 4 GiB border check was added as part of "multiboot2: Add support for
> relocatable images" commit a620876e3b32e4ea0c9a7b3541fcb9a4dd4fb9eb.
> I believe this check should only apply when the multiboot2 image supports
> relocation via the MULTIBOOT_HEADER_TAG_RELOCATABLE tag.
>
> Subject: [PATCH] multiboot2: check 4GiB limit for relocatable images only
>
> ---
> grub-core/loader/multiboot_elfxx.c | 9 +++++----
> 1 file changed, 5 insertions(+), 4 deletions(-)
>
> diff --git a/grub-core/loader/multiboot_elfxx.c b/grub-core/loader/
> multiboot_elfxx.c
> index f2318e0..0ac11f0 100644
> --- a/grub-core/loader/multiboot_elfxx.c
> +++ b/grub-core/loader/multiboot_elfxx.c
> @@ -92,10 +92,6 @@ CONCAT(grub_multiboot_load_elf, XX) (mbi_load_data_t *=
mld)
>     highest_load =3D grub_max (highest_load, phdr(i)->p_paddr + phdr(i)-
> >p_memsz);
>        }
>
> -#ifdef MULTIBOOT_LOAD_ELF64
> -  if (highest_load >=3D 0x100000000)
> -    return grub_error (GRUB_ERR_BAD_OS, "segment crosses 4 GiB border");
> -#endif
>
>    if (mld->relocatable)
>      {
> @@ -106,6 +102,11 @@ CONCAT(grub_multiboot_load_elf, XX) (mbi_load_data_t=
 *mld)
>               (long) mld->align, mld->preference, load_size,
>               mld->avoid_efi_boot_services);
>
> +#ifdef MULTIBOOT_LOAD_ELF64
> +      if (highest_load >=3D 0x100000000)
> +        return grub_error (GRUB_ERR_BAD_OS, "segment crosses 4 GiB borde=
r");
> +#endif
> +
>        if (load_size > mld->max_addr || mld->min_addr > mld->max_addr -
> load_size)
>     return grub_error (GRUB_ERR_BAD_OS, "invalid min/max address and/or l=
oad
> size");

Unfortunately your fix is incorrect. Here [1] is the explanation why.
The paragraph gives also some hints how to properly add 64-bit support
to the Multiboot2 protocol. I hope that helps.

Daniel

[1] https://www.gnu.org/software/grub/manual/multiboot2/multiboot.html#EFI-=
amd64-machine-state-with-boot-services-enabled<https://www.gnu.org/software=
/grub/manual/multiboot2/multiboot.html#EFI-amd64-machine-state-with-boot-se=
rvices-enabled>

--_000_BN2P110MB1190A69D1D7B83307C15FCB89223ABN2P110MB1190NAMP_
Content-Type: text/html; charset=WINDOWS-1252
Content-Transfer-Encoding: quoted-printable

<html xmlns:v=3D"urn:schemas-microsoft-com:vml" xmlns:o=3D"urn:schemas-micr=
osoft-com:office:office" xmlns:w=3D"urn:schemas-microsoft-com:office:word" =
xmlns:m=3D"http://schemas.microsoft.com/office/2004/12/omml" xmlns=3D"http:=
//www.w3.org/TR/REC-html40">
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dus-ascii"=
>
<meta name=3D"Generator" content=3D"Microsoft Word 15 (filtered medium)">
<style><!--
/* Font Definitions */
@font-face
=09{font-family:"Cambria Math";
=09panose-1:2 4 5 3 5 4 6 3 2 4;}
@font-face
=09{font-family:Calibri;
=09panose-1:2 15 5 2 2 2 4 3 2 4;}
@font-face
=09{font-family:Tahoma;
=09panose-1:2 11 6 4 3 5 4 4 2 4;}
/* Style Definitions */
p.MsoNormal, li.MsoNormal, div.MsoNormal
=09{margin:0in;
=09font-size:12.0pt;
=09font-family:"Times New Roman",serif;}
a:link, span.MsoHyperlink
=09{mso-style-priority:99;
=09color:blue;
=09text-decoration:underline;}
span.EmailStyle18
=09{mso-style-type:personal-reply;
=09font-family:"Calibri",sans-serif;
=09color:#1F497D;}
.MsoChpDefault
=09{mso-style-type:export-only;
=09font-size:10.0pt;}
@page WordSection1
=09{size:8.5in 11.0in;
=09margin:1.0in 1.0in 1.0in 1.0in;}
div.WordSection1
=09{page:WordSection1;}
--></style><!--[if gte mso 9]><xml>
<o:shapedefaults v:ext=3D"edit" spidmax=3D"1026" />
</xml><![endif]--><!--[if gte mso 9]><xml>
<o:shapelayout v:ext=3D"edit">
<o:idmap v:ext=3D"edit" data=3D"1" />
</o:shapelayout></xml><![endif]-->
</head>
<body lang=3D"EN-US" link=3D"blue" vlink=3D"purple" style=3D"word-wrap:brea=
k-word">
<div class=3D"WordSection1">
<p class=3D"MsoNormal"><span style=3D"font-size:11.0pt;font-family:&quot;Ca=
libri&quot;,sans-serif;color:#1F497D">That is only true when boot services =
is enabled.&nbsp; Which is not always true.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:11.0pt;font-family:&quot;Ca=
libri&quot;,sans-serif;color:#1F497D">The OS we are loading does not includ=
e the boot services tag.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:11.0pt;font-family:&quot;Ca=
libri&quot;,sans-serif;color:#1F497D"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:11.0pt;font-family:&quot;Ca=
libri&quot;,sans-serif;color:#1F497D">Also it looks like the 4GiB limit was=
 introduced with support of the 3.1.13 Relocatable header tag.
<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:11.0pt;font-family:&quot;Ca=
libri&quot;,sans-serif;color:#1F497D">It appears that the extra restriction=
 on non-relocatable images was interjected as a side effect.&nbsp; Refer to
</span><a href=3D"https://github.com/rhboot/grub2/commit/a620876e3b32e4ea0c=
9a7b3541fcb9a4dd4fb9eb">multiboot2: Add support for relocatable images &mid=
dot; rhboot/grub2@a620876 &middot; GitHub</a><span style=3D"font-size:11.0p=
t;font-family:&quot;Calibri&quot;,sans-serif;color:#1F497D"><o:p></o:p></sp=
an></p>
<p class=3D"MsoNormal"><span style=3D"font-size:11.0pt;font-family:&quot;Ca=
libri&quot;,sans-serif;color:#1F497D"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:11.0pt;font-family:&quot;Ca=
libri&quot;,sans-serif;color:#1F497D">--<o:p></o:p></span></p>
<div>
<p class=3D"MsoNormal"><span style=3D"font-size:8.5pt;font-family:&quot;Tah=
oma&quot;,sans-serif;color:#002060">Fred Baksik</span><span style=3D"font-s=
ize:11.0pt;font-family:&quot;Calibri&quot;,sans-serif;color:black"><o:p></o=
:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:7.5pt;font-family:&quot;Ari=
al&quot;,sans-serif;color:#7F7F7F">Senior Principal Software Engineer</span=
><span style=3D"font-size:11.0pt;font-family:&quot;Calibri&quot;,sans-serif=
;color:black"><o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:7.5pt;font-family:&quot;Ari=
al&quot;,sans-serif;color:#7F7F7F">Mercury Systems</span><span style=3D"fon=
t-size:11.0pt;font-family:&quot;Calibri&quot;,sans-serif;color:black"><o:p>=
</o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:7.5pt;font-family:&quot;Ari=
al&quot;,sans-serif;color:#7F7F7F">Office: +1 (978) 967-3405</span><span st=
yle=3D"font-size:11.0pt;font-family:&quot;Calibri&quot;,sans-serif;color:bl=
ack"><o:p></o:p></span></p>
<p class=3D"MsoNormal"><a href=3D"mailto:fred.baksik@us-mission.mrcy.com"><=
span style=3D"font-size:7.5pt;font-family:&quot;Arial&quot;,sans-serif;colo=
r:#0563C1">fred.baksik@mrcy.com</span></a><span style=3D"font-size:7.5pt;fo=
nt-family:&quot;Arial&quot;,sans-serif;color:#AEAAAA">
</span><span style=3D"font-size:7.5pt;font-family:&quot;Arial&quot;,sans-se=
rif;color:#7F7F7F">| mrcy.com | Innovation That Matters</span><span style=
=3D"font-size:11.0pt;font-family:&quot;Calibri&quot;,sans-serif;color:black=
"><o:p></o:p></span></p>
</div>
<p class=3D"MsoNormal"><span style=3D"font-size:11.0pt;font-family:&quot;Ca=
libri&quot;,sans-serif;color:#1F497D"><o:p>&nbsp;</o:p></span></p>
<div>
<div style=3D"border:none;border-top:solid #E1E1E1 1.0pt;padding:3.0pt 0in =
0in 0in">
<p class=3D"MsoNormal"><a name=3D"_____replyseparator"></a><b><span style=
=3D"font-size:11.0pt;font-family:&quot;Calibri&quot;,sans-serif">From:</spa=
n></b><span style=3D"font-size:11.0pt;font-family:&quot;Calibri&quot;,sans-=
serif"> Daniel Kiper &lt;dkiper@net-space.pl&gt;
<br>
<b>Sent:</b> Friday, June 23, 2023 10:25 AM<br>
<b>To:</b> Baksik, Fred [USA] &lt;fred.baksik@mrcy.com&gt;<br>
<b>Cc:</b> grub-devel@gnu.org<br>
<b>Subject:</b> [EXTERNAL] Re: grub-2.06 fails to load 64bit Multiboot2 ELF=
 with regions above 4GiB<o:p></o:p></span></p>
</div>
</div>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">CAUTION: This email originated from outside of the o=
rganization. Do not click links or open attachments unless you recognize th=
e sender and know the content is safe.<br>
<br>
Hi,<br>
<br>
On Fri, Jun 16, 2023 at 10:50:14AM +0000, Baksik, Fred [USA] via Grub-devel=
 wrote:<br>
&gt;<br>
&gt; I tried report this issue to the bug-grub mailing list but didn&#8217;=
t see the Bug<br>
&gt; Tracker get updated.<br>
&gt; I&#8217;d like to get this reported so anyone else using multiboot2 to=
 boot and<br>
&gt; embedded RTOS knows of this problem.<br>
&gt; &nbsp;<br>
&gt; I also supplied a patch that fixes the issue.<br>
&gt; &nbsp;<br>
&gt; Regards,<br>
&gt; Fred Baksik<br>
&gt; Sr Prin Software Engineer<br>
&gt; Systems | Mission<br>
&gt; Mercury Systems<br>
&gt; 6675 Shiloh Road East, Alpharetta, GA 30005<br>
&gt; +1_978.967.3405&nbsp;office<br>
&gt;<br>
&gt; <a href=3D"mailto:fred.baksik@mrcy.com">fred.baksik@mrcy.com</a>&nbsp;=
|&nbsp;mrcy.com<br>
&gt; &nbsp;<br>
&gt; From: Baksik, Fred [USA]<br>
&gt; Sent: Wednesday, May 24, 2023 9:14 AM<br>
&gt; To: <a href=3D"mailto:bug-grub@gnu.org">bug-grub@gnu.org</a><br>
&gt; Subject: grub-2.06 fails to load 64bit Multiboot2 ELF with regions abo=
ve 4GiB<br>
&gt; &nbsp;<br>
&gt; GRUB2 fails to load a Multiboot2 ELF with loadable regions above 4GiB.=
&nbsp; The<br>
&gt; error seen is &#8220;segment crosses 4 GiB border&#8221;.<br>
&gt; &nbsp;<br>
&gt; The 4 GiB border check was added as part of &#8220;multiboot2: Add sup=
port for<br>
&gt; relocatable images&#8221; commit a620876e3b32e4ea0c9a7b3541fcb9a4dd4fb=
9eb.<br>
&gt; I believe this check should only apply when the multiboot2 image suppo=
rts<br>
&gt; relocation via the MULTIBOOT_HEADER_TAG_RELOCATABLE tag.<br>
&gt; &nbsp;<br>
&gt; Subject: [PATCH] multiboot2: check 4GiB limit for relocatable images o=
nly<br>
&gt; &nbsp;<br>
&gt; ---<br>
&gt; grub-core/loader/multiboot_elfxx.c | 9 +++++----<br>
&gt; 1 file changed, 5 insertions(+), 4 deletions(-)<br>
&gt; &nbsp;<br>
&gt; diff --git a/grub-core/loader/multiboot_elfxx.c b/grub-core/loader/<br=
>
&gt; multiboot_elfxx.c<br>
&gt; index f2318e0..0ac11f0 100644<br>
&gt; --- a/grub-core/loader/multiboot_elfxx.c<br>
&gt; +++ b/grub-core/loader/multiboot_elfxx.c<br>
&gt; @@ -92,10 +92,6 @@ CONCAT(grub_multiboot_load_elf, XX) (mbi_load_data_=
t *mld)<br>
&gt; &nbsp;&nbsp;&nbsp; highest_load =3D grub_max (highest_load, phdr(i)-&g=
t;p_paddr + phdr(i)-<br>
&gt; &gt;p_memsz);<br>
&gt; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<br>
&gt; &nbsp;<br>
&gt; -#ifdef MULTIBOOT_LOAD_ELF64<br>
&gt; -&nbsp; if (highest_load &gt;=3D 0x100000000)<br>
&gt; -&nbsp;&nbsp;&nbsp; return grub_error (GRUB_ERR_BAD_OS, &quot;segment =
crosses 4 GiB border&quot;);<br>
&gt; -#endif<br>
&gt; &nbsp;<br>
&gt; &nbsp;&nbsp;&nbsp;if (mld-&gt;relocatable)<br>
&gt; &nbsp;&nbsp;&nbsp;&nbsp; {<br>
&gt; @@ -106,6 +102,11 @@ CONCAT(grub_multiboot_load_elf, XX) (mbi_load_dat=
a_t *mld)<br>
&gt; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nb=
sp;&nbsp;(long) mld-&gt;align, mld-&gt;preference, load_size,<br>
&gt; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nb=
sp;&nbsp;mld-&gt;avoid_efi_boot_services);<br>
&gt; &nbsp;<br>
&gt; +#ifdef MULTIBOOT_LOAD_ELF64<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (highest_load &gt;=3D 0x100000000)<=
br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; return grub_error (GRUB_ER=
R_BAD_OS, &quot;segment crosses 4 GiB border&quot;);<br>
&gt; +#endif<br>
&gt; +<br>
&gt; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (load_size &gt; mld-&gt;max_ad=
dr || mld-&gt;min_addr &gt; mld-&gt;max_addr -<br>
&gt; load_size)<br>
&gt; &nbsp;&nbsp;&nbsp; return grub_error (GRUB_ERR_BAD_OS, &quot;invalid m=
in/max address and/or load<br>
&gt; size&quot;);<br>
<br>
Unfortunately your fix is incorrect. Here [1] is the explanation why.<br>
The paragraph gives also some hints how to properly add 64-bit support<br>
to the Multiboot2 protocol. I hope that helps.<br>
<br>
Daniel<br>
<br>
[1] <a href=3D"https://www.gnu.org/software/grub/manual/multiboot2/multiboo=
t.html#EFI-amd64-machine-state-with-boot-services-enabled">
https://www.gnu.org/software/grub/manual/multiboot2/multiboot.html#EFI-amd6=
4-machine-state-with-boot-services-enabled</a><o:p></o:p></p>
</div>
</body>
</html>

--_000_BN2P110MB1190A69D1D7B83307C15FCB89223ABN2P110MB1190NAMP_--


