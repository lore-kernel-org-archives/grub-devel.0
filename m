Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jP6CP-00086l-R6
	for mharc-grub-devel@gnu.org; Thu, 16 Apr 2020 11:13:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:48657)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <f.suligoi@asem.it>) id 1jP6CM-00085F-VZ
 for grub-devel@gnu.org; Thu, 16 Apr 2020 11:13:03 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <f.suligoi@asem.it>) id 1jP6CJ-00062Y-UA
 for grub-devel@gnu.org; Thu, 16 Apr 2020 11:13:02 -0400
Received: from smtp.asem.it ([151.1.184.197]:63979)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <f.suligoi@asem.it>) id 1jP6CH-0005vq-NG
 for grub-devel@gnu.org; Thu, 16 Apr 2020 11:12:59 -0400
Received: from webmail.asem.it by asem.it (smtp.asem.it)
 (SecurityGateway 6.5.2) with ESMTP id SG000204637.MSG 
 for <grub-devel@gnu.org>; Thu, 16 Apr 2020 17:12:44 +0200S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; s=s1024; d=asem.it;
 h=from:to:cc:subject:date:message-id:in-reply-to:content-type:
 mime-version; bh=Amf0WKLfnSekREVSF6aQhaFXyyaNvhYR1CGhDW7SLmE=;
 b=pOpXsMyzvz6so9Vy7yql8+/xBnfqz5V8YLm8rk96h2KOHd4FtAM511WxKJ0I4x
 tXQVE8Ic9f/0ejmupnw26NwwqRiMde4gBjUxxT/HjUjnXpFBCGgZDprHJXCEpp
 Yt3JCgc22jv5UAQrjq3ANi/OnzWmoCGyfnkZQs0xKmbLyUQ=
Received: from ASAS044.asem.intra (172.16.16.44) by ASAS044.asem.intra
 (172.16.16.44) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA256_P256) id 15.1.1261.35; Thu, 16
 Apr 2020 17:12:41 +0200
Received: from ASAS044.asem.intra ([::1]) by ASAS044.asem.intra ([::1]) with
 mapi id 15.01.1261.035; Thu, 16 Apr 2020 17:12:41 +0200
From: Flavio Suligoi <f.suligoi@asem.it>
To: Daniel Kiper <dkiper@net-space.pl>
CC: The development of GNU GRUB <grub-devel@gnu.org>, Paul Menzel
 <pmenzel@molgen.mpg.de>
Subject: RE: [PATCH v2] version: add a module to get GRUB version
Thread-Topic: [PATCH v2] version: add a module to get GRUB version
Thread-Index: AQHWEx4NCbYXAntlmUSjyN5cGF6l3qh7tceAgAAl3QA=
Date: Thu, 16 Apr 2020 15:12:41 +0000
Message-ID: <bb3622e6b20342bfbe660adaf7d87fc5@asem.it>
References: <1586952276-27366-1-git-send-email-f.suligoi@asem.it>
 <20200416145321.g3ncasucaiclfhvr@tomti.i.net-space.pl>
In-Reply-To: <20200416145321.g3ncasucaiclfhvr@tomti.i.net-space.pl>
Accept-Language: it-IT, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [172.16.17.208]
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-SGHeloLookup-Result: pass smtp.helo=webmail.asem.it (ip=172.16.16.44)
X-SGSPF-Result: none (smtp.asem.it)
X-SGOP-RefID: str=0001.0A09020B.5E9875EA.0036, ss=1, re=0.000, recu=0.000,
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
X-List-Received-Date: Thu, 16 Apr 2020 15:13:04 -0000

Hi Daniel,

> > grub> help version
> > Usage: version [OPTIONS]
> >
> > Print GRUB or GRUB+OEM version.
> > If --set is specified, the version is assigned to variable.
> >
> > -s, --set=3DVARNAME       Assign return value to variable VARNAME.
> > -o, --oem               Add OEM version.
> > -h, --help              Display this help and exit.
> > -u, --usage             Display the usage of this command and exit.
> > grub>
>=20
> Do we really need a module for that? I do not think so. I would prefer
> if the GRUB sets a number of variables immediately after load. Please
> take a look at grub_cpu or grub_platform variables currently available
> in the GRUB. They are good examples. Going that way we should have, e.g.
> grub_ver variable. Additionally, I would add for convenience grub_major,
> grub_minor, grub_commit and grub_oem. So, let's assume that we have 2.06
> version. Then grub_major should be "2" and grub_minor "06". grub_commit
> and grub_oem should not exists. If we have 2.06.d5a32255d then
> grub_major should be "2", grub_minor "06" and grub_commit "d5a32255d".
> grub_oem should not exists. If we have 2.06.d5a32255d_1.0.0, then ...
> and grub_oem should be "1.0.0". There should not be any requirement to
> have grub_commit nor grub_oem. So, e.g. 2.06_1.0.0 would be a valid
> version too.
>=20
> grub_commit and grub_oem should be enabled at ./configure call. By
> default grub_major and grub_minor should be set only. I think that
> AC_DEFINE() autoconf macro could be useful for you.
>=20
> Last but not, version displayed at the GRUB load have to be consistent
> with what is set in the variables.

Good idea, I like your suggestion!

Thank you!

Flavio

