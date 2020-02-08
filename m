Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j0UmA-0004U7-Q9
	for mharc-grub-devel@gnu.org; Sat, 08 Feb 2020 13:24:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:41470)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <Profi_GMan@outlook.com>) id 1j0Um7-0004RV-2m
 for grub-devel@gnu.org; Sat, 08 Feb 2020 13:24:15 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <Profi_GMan@outlook.com>) id 1j0Um5-000540-5s
 for grub-devel@gnu.org; Sat, 08 Feb 2020 13:24:14 -0500
Received: from mail-oln040092254103.outbound.protection.outlook.com
 ([40.92.254.103]:60469 helo=APC01-PU1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <Profi_GMan@outlook.com>)
 id 1j0Um3-0004mf-Cj
 for grub-devel@gnu.org; Sat, 08 Feb 2020 13:24:13 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=KdgCXMPaWmHUr7cx5FQDDsNyInGzWL6YmC3k1jOncPlz0ax33BTLMpze/4nvkL5+M8EDE94FgVQTnCyyqQCBiAOKAO7xUOEVdvbpWBuDw774NefXTOlHilrV1YVHscFuyDNyyc/KuD8lu4t4wFfYBrvxyOAzTNKfQhSK3enoYGSa6HsGtdkL/8RXKrcqbICu6/0/xcBQ4df1bzyhA25vH2+Lz72Ye9bX8nGSM1fQLMuTA9WwNJ9IZNN9flddCfR4dw23eV/Gdv77HQpUP2ZR7ONeZCYDpK+uxtYa/urqxa0YmSlrkFl3LmiMmnIV1Z7/3E8/y63EKOx+l1WI5hnbHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=e69DdYb1OD4lPL5MveglbXLXUjGvJ1beF56nrCpPfNY=;
 b=Swni9KXqH3KgZOyEXH3wUJOHvZKRUMqUORWK7zr7DfWpVfTb61XCpan2MDfuIf3cTylAVQsS/GwQV/Mou69AAieAPIsybGq3i2GplfVOzbW+2Ldc+jhZ0k1e5rO0gegitRSoNxmGuJTWXjaNPO80Sf+iajW8GHDiEcYtTpA/PW26fW1lXOAq7tMUxBdP/2OJL53smI+pCsgaVhCOAqgRNvKukXn4FN+Bb0OUdfIoU6QEyKmsvu5I4/w+SvotmkCZZEx3YxAYLMVOfXg+c1mEsdLOm18dCP+lLHC8+Z300HEji4LrD25TlTTdOdaBqOzn9x4FH3TnQBDS5uIrkr1McA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=e69DdYb1OD4lPL5MveglbXLXUjGvJ1beF56nrCpPfNY=;
 b=endlgCayCoADmefqmrBZ6oH37QqTh+NqIoys7Bw6NLJxSv1bWNJyhH9iDN24mXfxx6UzXHWldCnIyWVZnTUu02T4/PSISDvYpBVzJsgiqoSYy3DSQh0WUGpdsGJen6F9hMihA89obDNrQcUkdH+AGr6ER3h8GIadEZhMQ7uH+bKG2ULXfv25tqIfC343wDTT2yyIvFniZrrDjMk5bIZsC0jHiheby5MIkZgAqdLfEzB0Sb8LzQNYnWwyAeWAo2WGi7CtRzJMCpYzkB8+Qhul1jcD+3DFkLF7UW/xeDoTznpHMDlYVxG4a1pfYadCuh3xc6XHt79gPh4KEfNunpFxlA==
Received: from SG2APC01FT028.eop-APC01.prod.protection.outlook.com
 (2a01:111:e400:7ebd::3b) by
 SG2APC01HT098.eop-APC01.prod.protection.outlook.com (2a01:111:e400:7ebd::480)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.2707.21; Sat, 8 Feb
 2020 18:24:03 +0000
Received: from SL2PR04MB3451.apcprd04.prod.outlook.com (10.152.250.54) by
 SG2APC01FT028.mail.protection.outlook.com (10.152.250.196) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.2707.21 via Frontend Transport; Sat, 8 Feb 2020 18:24:03 +0000
Received: from SL2PR04MB3451.apcprd04.prod.outlook.com
 ([fe80::306e:f4f8:30b5:61a4]) by SL2PR04MB3451.apcprd04.prod.outlook.com
 ([fe80::306e:f4f8:30b5:61a4%4]) with mapi id 15.20.2707.028; Sat, 8 Feb 2020
 18:24:03 +0000
From: Workaround Profi_GMan <Profi_GMan@outlook.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: How to change the keyboard control?
Thread-Topic: How to change the keyboard control?
Thread-Index: AQHV3qsvNiFRcpalXkis8cPNJJ31hQ==
Date: Sat, 8 Feb 2020 18:24:03 +0000
Message-ID: <SL2PR04MB3451737B59502B09D3248DD1E41F0@SL2PR04MB3451.apcprd04.prod.outlook.com>
Accept-Language: ru-RU, en-US
Content-Language: ru-RU
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-incomingtopheadermarker: OriginalChecksum:03903EF2B9A5460AD2EEB1174603E591B26791C0135D32D01C9068F1F582A159;
 UpperCasedChecksum:B87F626C31B3DEC3BA199A7720FBB0BB6F2DB67DED8AB653A0535B6882161719;
 SizeAsReceived:6682; Count:42
x-tmn: [YCRB6FPApUR1QfRFy7oSjC2gvv/ckGbi]
x-ms-publictraffictype: Email
x-incomingheadercount: 42
x-eopattributedmessage: 0
x-ms-office365-filtering-correlation-id: c2165a3d-9bcb-406f-8db5-08d7acc4137a
x-ms-traffictypediagnostic: SG2APC01HT098:
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: MhGxtT++Cu6A42ugckcEkr6wpYjvXy75UWVo4yILQk6ndAMlgSgeib1zfdZJQZFc2ayMc1OjAx4ZEXMe1Q5a0+iAmaZpy9uEKqiqovnuZT8Zsez3fpmY9jxqea5GcSDwrLmO8K7yLEbxnNQtS6Y1xSY9/oXa/PbiVR+/eKBo4T/XL+NE8APKTbTrX/Oir4aW
x-ms-exchange-antispam-messagedata: JaJjfC+KcNNriAqVM5p/ayI7jjHLMRzrXzdRGgNPHyqoHXnCRYXsxWEnYouFy9xDx0KA3OJWvuTg6cqCUarVY+pFK++gnn026ErT4HleGOHee7wwYaDIKetCRPsS5cCzV8zyjupWb4eMLaJv31NqrQ==
x-ms-exchange-transport-forked: True
Content-Type: multipart/alternative;
 boundary="_000_SL2PR04MB3451737B59502B09D3248DD1E41F0SL2PR04MB3451apcp_"
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: c2165a3d-9bcb-406f-8db5-08d7acc4137a
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Feb 2020 18:24:03.5941 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Internet
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SG2APC01HT098
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8 [fuzzy]
X-Received-From: 40.92.254.103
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
X-List-Received-Date: Sat, 08 Feb 2020 18:24:16 -0000

--_000_SL2PR04MB3451737B59502B09D3248DD1E41F0SL2PR04MB3451apcp_
Content-Type: text/plain; charset="koi8-r"
Content-Transfer-Encoding: quoted-printable

Hello!
Grub is impossible to use on tablets so I've decided to change a little bit=
 so it can be controlled on a tablet. The problem is there is no enter key =
on tablets that's why it is impossible to boot a selected option. But there=
 are volume control keys which currently function as "up" and "down" keys. =
So my idea is to make the "volume up" key function as an "enter" key. So ho=
w to map the "volume up" key to "enter" key? Where in the code do I do that=
?
Thank you in advance!

--_000_SL2PR04MB3451737B59502B09D3248DD1E41F0SL2PR04MB3451apcp_
Content-Type: text/html; charset="koi8-r"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dkoi8-r">
<style type=3D"text/css" style=3D"display:none;"> P {margin-top:0;margin-bo=
ttom:0;} </style>
</head>
<body dir=3D"ltr">
<div style=3D"font-family:Calibri,Helvetica,sans-serif; font-size:12pt; col=
or:rgb(0,0,0)">
Hello!</div>
<div style=3D"font-family:Calibri,Helvetica,sans-serif; font-size:12pt; col=
or:rgb(0,0,0)">
Grub is impossible to use on tablets so I've decided to change a little bit=
 so it can be controlled on a tablet. The problem is there is no enter key =
on tablets that's why it is impossible to boot a selected option. But there=
 are volume control keys which currently
 function as &quot;up&quot; and &quot;down&quot; keys. So my idea is to mak=
e the &quot;volume up&quot; key function as an &quot;enter&quot; key. So ho=
w to map the &quot;volume up&quot; key to &quot;enter&quot; key? Where in t=
he code do I do that?<br>
</div>
<div style=3D"font-family:Calibri,Helvetica,sans-serif; font-size:12pt; col=
or:rgb(0,0,0)">
Thank you in advance!</div>
</body>
</html>

--_000_SL2PR04MB3451737B59502B09D3248DD1E41F0SL2PR04MB3451apcp_--

