Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MEvIt-0000lg-W9
	for mharc-grub-devel@gnu.org; Thu, 11 Jun 2009 21:11:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MEvIs-0000lb-Ib
	for grub-devel@gnu.org; Thu, 11 Jun 2009 21:11:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MEvIn-0000gf-4T
	for grub-devel@gnu.org; Thu, 11 Jun 2009 21:11:33 -0400
Received: from [199.232.76.173] (port=36332 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MEvIm-0000gI-Vj
	for grub-devel@gnu.org; Thu, 11 Jun 2009 21:11:29 -0400
Received: from c60.cesmail.net ([216.154.195.49]:44235)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MEvIm-0001cI-Aa
	for grub-devel@gnu.org; Thu, 11 Jun 2009 21:11:28 -0400
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 11 Jun 2009 21:11:26 -0400
Received: from c-69-141-194-35.hsd1.pa.comcast.net
	(c-69-141-194-35.hsd1.pa.comcast.net [69.141.194.35]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Thu, 11 Jun 2009
	21:11:26 -0400
Message-ID: <20090611211126.amcianuhmo4gkcck-cebfxv@webmail.spamcop.net>
Date: Thu, 11 Jun 2009 21:11:26 -0400
From: Pavel Roskin <proski@gnu.org>
To: grub-devel@gnu.org
References: <d7ead6de0905030342s1c4b2ca6q56ef130c8f4e48e9@mail.gmail.com>
	<1241369732.4472.27.camel@ct>
	<d7ead6de0906081350t6be2099lfe91e9910dcb4016@mail.gmail.com>
	<1244498513.25158.17.camel@mj>
	<d7ead6de0906100117o1be9472cx9e1d5832c3ae4793@mail.gmail.com>
In-Reply-To: <d7ead6de0906100117o1be9472cx9e1d5832c3ae4793@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=ISO-8859-1;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] hfs+ uuid
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 12 Jun 2009 01:11:34 -0000

Quoting Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>:

>> If the variable name is not specified, I think xnu_uuid should just
>> output the UUID without any explanations. =A0Explanations belong to the
>> help, not to the normal output.
> GRUB2 becomes increasingly more complex. We try to document it on
> grub.enbug.org but when user needs the info the most his only system
> is unbootable. Perhaps we should incorporate a more extensive help
> into grub2 itself. man format looks rather easy to parse

My point is that commands shouldn't be outputting any help text unless =20
the user requests it.

--=20
Regards,
Pavel Roskin


