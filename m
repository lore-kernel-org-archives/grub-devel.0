Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SOZCP-0000uk-RE
	for mharc-grub-devel@gnu.org; Sun, 29 Apr 2012 14:50:21 -0400
Received: from eggs.gnu.org ([208.118.235.92]:53480)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SOZCN-0000u6-DO
	for grub-devel@gnu.org; Sun, 29 Apr 2012 14:50:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SOZCL-0006e8-TF
	for grub-devel@gnu.org; Sun, 29 Apr 2012 14:50:18 -0400
Received: from mail-qa0-f48.google.com ([209.85.216.48]:58322)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SOZCL-0006dy-Mc
	for grub-devel@gnu.org; Sun, 29 Apr 2012 14:50:17 -0400
Received: by qady23 with SMTP id y23so1338411qad.14
	for <grub-devel@gnu.org>; Sun, 29 Apr 2012 11:50:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=ihwm3Geb5SYA3Uj1UhTJPen4ILiZ/XqaJrgzf7Ce9iI=;
	b=NG/itDRHaklRHz95EDyGVtsi9+2Y9uAZPILwcH/v61HuPtZQF5I4UmV6I5zWUZstzE
	Pg+l7nkOi2YKhYDWxhovQB6rc79WNDwY/UOPPAARK53nkoiX9SC/RJ9wcpmqQ8pKQA8p
	Tm33u1Gdi4uTcCZKba4KSV3rGZ1H4GeOrd8sHekGeP/L3d/64AYgCgie8Dnb3yk8k87D
	ThkcSDCbSdYGaWzbj2fnOyxkdpHqFbsdAH+QAHN/07o6lFNTq5pgrCTUdDUOCnP4X/UD
	OEugksKIEh+CnpRbo5q/yoUe7iPPvz6ryZEc+k0CoLECG74RuWKaF+u6oNreLyhFaovo
	+F2g==
MIME-Version: 1.0
Received: by 10.229.111.66 with SMTP id r2mr4718952qcp.140.1335725415946; Sun,
	29 Apr 2012 11:50:15 -0700 (PDT)
Received: by 10.229.35.9 with HTTP; Sun, 29 Apr 2012 11:50:15 -0700 (PDT)
In-Reply-To: <4F9D8A01.2060809@gmail.com>
References: <CAF-6-Q1eTKB3+fVS2aLeCqTozmzib0m1siHqDzr_NBV7hy8Ssg@mail.gmail.com>
	<4F9D6D77.6090604@gmail.com>
	<CAF-6-Q10CVuCyw=5U=M2vfkCavifaTOR5_-jTfv8RNx2NMQogA@mail.gmail.com>
	<4F9D8A01.2060809@gmail.com>
Date: Mon, 30 Apr 2012 02:50:15 +0800
Message-ID: <CAF-6-Q1fTCb_rXotzdtvspA76=0kohLyOG17FH0n8PU-1k+Lhg@mail.gmail.com>
Subject: Re: [PATCH] bug fix for bootp
From: Bean <bean123ch@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.216.48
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
X-List-Received-Date: Sun, 29 Apr 2012 18:50:20 -0000

2012/4/30 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> On 29.04.2012 20:26, Bean wrote:
>> Hi,
>>
>> It should be ok, since it's inside =A0 =A0FOR_NET_NETWORK_LEVEL_INTERFAC=
ES
>> (inf) loop and compare inf->hwaddress.mac to the current dhcp response
>> packet.
> It's not. You return even if packet didn't match.

Hi,

Oh i see, i forget about the return a few lines beyond.

--=20
Best wishes
Bean

