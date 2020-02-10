Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j15C6-0003te-CP
	for mharc-grub-devel@gnu.org; Mon, 10 Feb 2020 04:17:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:43006)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <Profi_GMan@outlook.com>) id 1j15C3-0003ov-8z
 for grub-devel@gnu.org; Mon, 10 Feb 2020 04:17:28 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <Profi_GMan@outlook.com>) id 1j15C0-0007mF-Rw
 for grub-devel@gnu.org; Mon, 10 Feb 2020 04:17:25 -0500
Received: from mail-oln040092255068.outbound.protection.outlook.com
 ([40.92.255.68]:33872 helo=APC01-HK2-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <Profi_GMan@outlook.com>)
 id 1j15C0-0007hG-07
 for grub-devel@gnu.org; Mon, 10 Feb 2020 04:17:24 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Vi2C7RESIfP5o/f36B/iq/VnvQrUcxXevpPqaNW6R4QhiV2AIAlsgn5eipk+3HyeAyvSPBia5iaCWHgmzaYxo23XExkKHhk+zB1l88rDl9rMXhbvPWPBUpxJlHg4zKJHRzWPKOmL6he7WVVw12M4rr1RckJZBoR9NEPBvSNgLtUQusqmRfcJKpod4wp63i3fJQotPxw4lidcetL0MLg0QRAH4j9oKuC61tjdvWfstLppZsB4D4mrnZr+2R1aujr0LsXhGzub0VhTpELoqp+Zz7bPUlKlWYqKblwnzAa7AvV31H8sDjRY8xuqRO6U2erJuPJCk9nwldwUYwCiNRFwkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ht313SYnGZOhDpVw3mCHtRZZaWMUcqgLf0NIatAxqZQ=;
 b=YL6xCwed4MiNWSjxAUGyiDwH+G6s2uvKC5l0xrU9/RTpdLFnX7Cm0M4lInVjxbYDR165BHJfDCRuTCf/JG51CpvI9Q4bfn5WFZCNSAtMuVPlSmPeapUt2s49ZywOMn2M4aOWNIPKrcqQ+83CGJGDDjJJZ7lashia4cCPUKhg71CoP89Rq3Gsv1dgocGSOVLRWlX+0fi1F+5kQoY//qmHiw1jUr1z9gwe5G8RD67X7csHGHV8QLLbycwiKKcY3w3dDessogDNfppnodIGDxMIt5GmLK2GrlUK/Bu0FwpNSl4p+A/TOuZ6BENru27Izd+jkWexxBEkePGlo+OZVWMMqg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ht313SYnGZOhDpVw3mCHtRZZaWMUcqgLf0NIatAxqZQ=;
 b=aqzhWGClqBg6stF2X3osEVa3/MFH0LUiACfcKFggvNu4sK6f+DiFFPKSbhmih5h7ydK+pzMIAjq7fAjvROzJLeIcnQBfeYyO525KQziHITA8fmU8FxXTSfe2zA3yHjTO7TGaw8CSzVQmU48cP0+L9zipb0ATlEy1gxfglgvA/VPsMMUiDtAqN1/i2pxhcrxCtmTehZ1N0gqznaPqezL8UBTOYKbYVRPh6Lp5JfFUXNpL7PbyDM/5ZOZI/f+Gf/SBACvkNTTuPoPAc4usyVn+i2YtLsO48hzemPvc/125NWtlepty6f3/LhWflk+EnfOcldQUTs1h8xgbbRtkbQkrVw==
Received: from SG2APC01FT048.eop-APC01.prod.protection.outlook.com
 (2a01:111:e400:7ebd::34) by
 SG2APC01HT055.eop-APC01.prod.protection.outlook.com (2a01:111:e400:7ebd::459)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.2707.21; Mon, 10 Feb
 2020 09:17:18 +0000
Received: from SL2PR04MB3451.apcprd04.prod.outlook.com (10.152.250.53) by
 SG2APC01FT048.mail.protection.outlook.com (10.152.251.160) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.2707.21 via Frontend Transport; Mon, 10 Feb 2020 09:17:18 +0000
Received: from SL2PR04MB3451.apcprd04.prod.outlook.com
 ([fe80::306e:f4f8:30b5:61a4]) by SL2PR04MB3451.apcprd04.prod.outlook.com
 ([fe80::306e:f4f8:30b5:61a4%4]) with mapi id 15.20.2707.028; Mon, 10 Feb 2020
 09:17:18 +0000
From: Workaround Profi_GMan <Profi_GMan@outlook.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: Volume keys in grub2
Thread-Topic: Volume keys in grub2
Thread-Index: AQHV3/J10hAxUt4hmESIheYvPtXn/w==
Date: Mon, 10 Feb 2020 09:17:18 +0000
Message-ID: <SL2PR04MB3451F45F79FFFDF016DEEAAAE4190@SL2PR04MB3451.apcprd04.prod.outlook.com>
Accept-Language: ru-RU, en-US
Content-Language: ru-RU
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-incomingtopheadermarker: OriginalChecksum:4568A9A5D3F423B4FD3B959F6FC411EA226B377EF29C446309F2D0B21996D3B9;
 UpperCasedChecksum:CD9F159BC0077DB30516662C32B6A19503D1934B40EDAB5F5BAC18A6112CBEDF;
 SizeAsReceived:6643; Count:42
x-tmn: [KvRPSSddj0hV+kI0A44govLxZNkl4dUM]
x-ms-publictraffictype: Email
x-incomingheadercount: 42
x-eopattributedmessage: 0
x-ms-office365-filtering-correlation-id: f25e4fe8-1648-447e-5849-08d7ae0a0721
x-ms-traffictypediagnostic: SG2APC01HT055:
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: h8lrXO/D4bpGUr5/AMDvVKtJMzTsnHzDM7zMNRQQ8+Z4DXz77TgRZDCXxwYhF3NyNgzZZc8Gc+B3HU1oSSEtosL1ReJPd1oPmd/NRxfrNb7mGdAdggxzalKgHk+NDvjhz8EC5oGsA8hAoPWe7dQLuaZlebn7aJtwNGFY4JYvH7GCmTcHgDsjuiyMXgucNTKa
x-ms-exchange-antispam-messagedata: yKO/dICBO4F6viY80DtgYvGXcNhbCjcgDxnoOK63vC2zcA0iFNeX4TbTh8nDXjaaDOvCD9Gzaf6Ire8S4m91luSrAxeVt7rHs5GQgdV9semrWDukc8lRdN5FR0r08M6d3vJ0n8aDkHpq3Xrq36oRPg==
x-ms-exchange-transport-forked: True
Content-Type: multipart/alternative;
 boundary="_000_SL2PR04MB3451F45F79FFFDF016DEEAAAE4190SL2PR04MB3451apcp_"
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: f25e4fe8-1648-447e-5849-08d7ae0a0721
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Feb 2020 09:17:18.7768 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Internet
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SG2APC01HT055
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8 [fuzzy]
X-Received-From: 40.92.255.68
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
X-List-Received-Date: Mon, 10 Feb 2020 09:17:28 -0000

--_000_SL2PR04MB3451F45F79FFFDF016DEEAAAE4190SL2PR04MB3451apcp_
Content-Type: text/plain; charset="koi8-r"
Content-Transfer-Encoding: quoted-printable

Hello!
As far as I see, the volume keys are mapped to the normal "up" and "down" k=
eys and they function just as up and down keys. So my aim to make them reco=
gnized as different keys so I can adjust each of them separately (I want th=
e volume up key to function as the enter key, but I want the normal down ke=
y function as down key).
So how do I do it?
Thank you in advance!

--_000_SL2PR04MB3451F45F79FFFDF016DEEAAAE4190SL2PR04MB3451apcp_
Content-Type: text/html; charset="koi8-r"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dkoi8-r">
<style type=3D"text/css" style=3D"display:none;"> P {margin-top:0;margin-bo=
ttom:0;} </style>
</head>
<body dir=3D"ltr">
<div style=3D"font-family: Calibri, Helvetica, sans-serif; font-size: 12pt;=
 color: rgb(0, 0, 0);">
Hello!</div>
<div style=3D"font-family: Calibri, Helvetica, sans-serif; font-size: 12pt;=
 color: rgb(0, 0, 0);">
As far as I see, the volume keys are mapped to the normal &quot;up&quot; an=
d &quot;down&quot; keys and they function just as up and down keys. So my a=
im to make them recognized as different keys so I can adjust each of them s=
eparately (I want the volume up key to function as the
 enter key, but I want the normal down key function as down key).&nbsp;</di=
v>
<div style=3D"font-family: Calibri, Helvetica, sans-serif; font-size: 12pt;=
 color: rgb(0, 0, 0);">
So how do I do it?</div>
<div style=3D"font-family: Calibri, Helvetica, sans-serif; font-size: 12pt;=
 color: rgb(0, 0, 0);">
Thank you in advance!</div>
</body>
</html>

--_000_SL2PR04MB3451F45F79FFFDF016DEEAAAE4190SL2PR04MB3451apcp_--

