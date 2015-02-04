Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YIyq3-0000ma-PM
	for mharc-grub-devel@gnu.org; Wed, 04 Feb 2015 07:13:47 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41209)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <martin.wilck@ts.fujitsu.com>) id 1YIyq1-0000jJ-9D
	for grub-devel@gnu.org; Wed, 04 Feb 2015 07:13:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <martin.wilck@ts.fujitsu.com>) id 1YIypy-0003ck-0X
	for grub-devel@gnu.org; Wed, 04 Feb 2015 07:13:45 -0500
Received: from dgate20.ts.fujitsu.com ([80.70.172.51]:43637)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <martin.wilck@ts.fujitsu.com>) id 1YIypx-0003bA-Fg
	for grub-devel@gnu.org; Wed, 04 Feb 2015 07:13:41 -0500
DomainKey-Signature: s=s1536a; d=ts.fujitsu.com; c=nofws; q=dns;
	h=X-SBRSScore:X-IronPort-AV:Received:Received:From:To:Date:
	Subject:Thread-Topic:Thread-Index:Message-ID:References:
	In-Reply-To:Accept-Language:Content-Language:
	X-MS-Has-Attach:X-MS-TNEF-Correlator:acceptlanguage:
	Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=cFMK+xFqzIdl7cNPdC3aFGbnu0ijH+FRw1ymRTjFssh3w0Qrf2vTX0e4
	yOFxLc/JbQplb7/fPa1qQYAHXmPYjWe8w6mlzC9d2NFKHvLMm2hWNs8FY
	yDRoZijt5BBE2GU6JOrbz6FKIb7E4Yl0KDtPax5lFpkONOoapupeGB4/D
	a0ETW8tjSuLrgi1kcLaevetpVSV9Md8+0dNZSjmJLMbfZunLmXNAo8cKP
	kD9xTYPq53tLQFVXYOwAUlQ/CHbhp;
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
	d=ts.fujitsu.com; i=@ts.fujitsu.com; q=dns/txt;
	s=s1536b; t=1423052021; x=1454588021;
	h=from:to:date:subject:message-id:references:in-reply-to:
	content-transfer-encoding:mime-version;
	bh=RYwxb8k55BN9kufuTqk/x3fmdhP8PkBicwYHDLaoddk=;
	b=mJp5GtohUoGykoYCCmaSrmDDWACfu3xeMpGu9cnHfcDrM4jcaqlr9Joe
	Bz+uhtQOgz0Z4UQvunBzVJegQ8VEOM+RM/dWj+qdQAFwkOUMPfeBCNAk5
	Hvj/spjSHUSne6ouOTKB4c2ge7iyj+he746/uoiiC8t+TQ/2FB36V7ahh
	dgPezk+rJDRZNY+eyPtShsjbliLJvZi9jVO3PoRvMdTfD0mme5QGWraOK
	fB6xS7Q4aBHn5Zkj/6S1deuWgcHa7;
X-SBRSScore: None
X-IronPort-AV: E=Sophos;i="5.09,518,1418079600"; d="scan'208";a="192496750"
Received: from abgze76e.fsc.net ([172.25.138.142])
	by dgate20u.abg.fsc.net with ESMTP/TLS/RC4-MD5;
	04 Feb 2015 13:13:36 +0100
Received: from ABGEX71E.FSC.NET ([172.25.138.137]) by abgze76e.fsc.net
	([172.25.138.142]) with mapi; Wed, 4 Feb 2015 13:13:36 +0100
From: "Wilck, Martin" <martin.wilck@ts.fujitsu.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Date: Wed, 4 Feb 2015 13:13:35 +0100
Subject: Re: [PATCH] efinet: send_card_buffer: check for immediate TX
	completion
Thread-Topic: [PATCH] efinet: send_card_buffer: check for immediate TX
	completion
Thread-Index: AdBAdAA6eYB153GxRmCo8kYKUuKE6g==
Message-ID: <1423052015.2919.5.camel@pdbcooper.pdb.fsc.net>
References: <1423004298-13092-1-git-send-email-martin.wilck@ts.fujitsu.com>
In-Reply-To: <1423004298-13092-1-git-send-email-martin.wilck@ts.fujitsu.com>
Accept-Language: de-DE, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
acceptlanguage: de-DE, en-US
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 80.70.172.51
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 04 Feb 2015 12:13:46 -0000

SSByZXRyaWVkIHRoaXMgdGVzdCB0b2RheSB3aXRoIHRoZSBsYXRlc3QgcmVsZWFzZWQgQklPUyBh
bmQgZmlybXdhcmUgb24gDQp0aGUgYWZmZWN0ZWQgc3lzdGVtcywgYW5kIGNvdWxkbid0IHJlcHJv
ZHVjZSB0aGUgcHJvYmxlbSBhbnkgbW9yZS4NCg0KU28sIHRoaXMgcGF0Y2ggZG9lc24ndCBzZWVt
IHRvIGJlIG5lY2Vzc2FyeSBhdCB0aGlzIHRpbWUuIEl0IHdhcw0KbWVhbnQgYXMgYSB3b3JrYXJv
dW5kIGZvciBmaXJtd2FyZSBtYWxmdW5jdGlvbiBhbnl3YXkuIEhvcGVmdWxseSwgYXQNCmxlYXN0
LCBteSBhbmFseXNpcyBtYXkgYmUgaGVscGZ1bCBmb3Igc29tZW9uZSBlbHNlIGluIHRoZSBmdXR1
cmUuDQoNCk1hcnRpbg0KDQo=

