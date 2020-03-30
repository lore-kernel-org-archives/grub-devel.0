Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jIwhx-00085I-7t
	for mharc-grub-devel@gnu.org; Mon, 30 Mar 2020 11:52:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42671)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <f.suligoi@asem.it>) id 1jIwhu-0007zs-HR
 for grub-devel@gnu.org; Mon, 30 Mar 2020 11:52:11 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <f.suligoi@asem.it>) id 1jIwhr-0003Ci-0m
 for grub-devel@gnu.org; Mon, 30 Mar 2020 11:52:10 -0400
Received: from smtp.asem.it ([151.1.184.197]:62146)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <f.suligoi@asem.it>) id 1jIwho-0002v4-LS
 for grub-devel@gnu.org; Mon, 30 Mar 2020 11:52:06 -0400
Received: from webmail.asem.it by asem.it (smtp.asem.it)
 (SecurityGateway 6.5.2) with ESMTP id SG000174721.MSG 
 for <grub-devel@gnu.org>; Mon, 30 Mar 2020 17:51:57 +0200S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; s=s1024; d=asem.it;
 h=from:to:cc:subject:date:message-id:in-reply-to:content-type:
 mime-version; bh=LsUyGP6Xec3Ot04DbaRjj9l06e7KeB06436oW0mgBfg=;
 b=XsoPdyKSZ1u+YIJ4RU3RcFYIk8bxkImdPMORBIk+LXBl0pSqBTISbxV6Pqe2kU
 ja1aO0JcMZ+S5A+dmXFsrqAwOTAkNJW2+MEtqSWIp6XplGRkIxJjZbEF/Uemvl
 97pmkmBlX7EDrxREuOVnZtkl3JsTjJiOOiLEyMmImTn15Zg=
Received: from ASAS044.asem.intra (172.16.16.44) by ASAS044.asem.intra
 (172.16.16.44) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA256_P256) id 15.1.1261.35; Mon, 30
 Mar 2020 17:51:55 +0200
Received: from ASAS044.asem.intra ([::1]) by ASAS044.asem.intra ([::1]) with
 mapi id 15.01.1261.035; Mon, 30 Mar 2020 17:51:55 +0200
From: Flavio Suligoi <f.suligoi@asem.it>
To: Paul Menzel <pmenzel@molgen.mpg.de>
CC: The development of GNU GRUB <grub-devel@gnu.org>
Subject: RE: [PATCH] version: add a module to get GRUB version
Thread-Topic: [PATCH] version: add a module to get GRUB version
Thread-Index: AQHWBqRI6ICrnMKmy0GcVjMpnlKPpKhhIQKAgAAmcnA=
Date: Mon, 30 Mar 2020 15:51:55 +0000
Message-ID: <1413228160054e94bb2fbf047679af00@asem.it>
References: <1585580558-5661-1-git-send-email-f.suligoi@asem.it>
 <6cd53201-0e0f-7981-12c4-787dd36dcd64@molgen.mpg.de>
In-Reply-To: <6cd53201-0e0f-7981-12c4-787dd36dcd64@molgen.mpg.de>
Accept-Language: it-IT, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [172.16.17.208]
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-SGHeloLookup-Result: pass smtp.helo=webmail.asem.it (ip=172.16.16.44)
X-SGSPF-Result: none (smtp.asem.it)
X-SGOP-RefID: str=0001.0A090207.5E82159C.0040, ss=1, re=0.000, recu=0.000,
 reip=0.000, cl=1, cld=1, fgs=0 (_st=1 _vt=0 _iwf=0)
X-detected-operating-system: by eggs.gnu.org: Windows NT kernel [generic]
 [fuzzy]
X-Received-From: 151.1.184.197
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
X-List-Received-Date: Mon, 30 Mar 2020 15:52:11 -0000

SGkgUGF1bCwNCg0KPiANCj4gVGhhbmtzIGEgbG90IGZvciB0aGUgcGF0Y2guDQoNClRoYW5rcyBm
b3IgeW91ciBzdWdnZXN0aW9ucyENCg0KLi4uDQoNCg0KPiANCj4gT3V0IG9mIGN1cmlvc2l0eSwg
YXJlIHlvdSB1c2luZyBjb3JlYm9vdCBiYXNlZCBmaXJtd2FyZT8NCg0KTm8sIEknbSBub3QsIEkn
bSB1c2luZyBhIGN1c3RvbSBQaG9lbml4IEJJT1MgKGN1c3RvbWl6ZWQNCmZvciBvdXIgb25lIG9m
IG91ciBib2FyZHMpDQoNCi4uLg0KDQoNCj4gDQo+IA0KPiBLaW5kIHJlZ2FyZHMsDQo+IA0KPiBQ
YXVsDQoNCkJlc3QgcmVnYXJkcywNCg0KRmxhdmlvDQo=

