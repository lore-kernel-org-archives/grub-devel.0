Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Oeoaf-0007j2-DA
	for mharc-grub-devel@gnu.org; Fri, 30 Jul 2010 08:21:29 -0400
Received: from [140.186.70.92] (port=51069 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Oeoac-0007iq-0p
	for grub-devel@gnu.org; Fri, 30 Jul 2010 08:21:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <samuel.thibault@ens-lyon.org>) id 1OeoaY-0001B1-Sz
	for grub-devel@gnu.org; Fri, 30 Jul 2010 08:21:25 -0400
Received: from mail3-relais-sop.national.inria.fr ([192.134.164.104]:63352)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <samuel.thibault@ens-lyon.org>) id 1OeoaY-00018e-OH
	for grub-devel@gnu.org; Fri, 30 Jul 2010 08:21:22 -0400
X-IronPort-AV: E=Sophos;i="4.55,287,1278280800"; d="scan'208";a="54940690"
Received: from unknown (HELO const.ipv6) ([193.50.110.76])
	by mail3-relais-sop.national.inria.fr with ESMTP/TLS/AES256-SHA;
	30 Jul 2010 14:21:09 +0200
Received: from samy by const.ipv6 with local (Exim 4.72)
	(envelope-from <samuel.thibault@ens-lyon.org>)
	id 1OeoaL-0004cL-B1; Fri, 30 Jul 2010 14:21:09 +0200
Date: Fri, 30 Jul 2010 14:21:09 +0200
From: Samuel Thibault <samuel.thibault@ens-lyon.org>
To: "Informal discussion between users and developers of BRLTTY."
	<brltty@mielke.cc>, 
	Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>, The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20100730122109.GC6307@const.bordeaux.inria.fr>
Mail-Followup-To: "Informal discussion between users and developers of
	BRLTTY." <brltty@mielke.cc>, 
	Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>, 
	The development of GRUB 2 <grub-devel@gnu.org>
References: <4C4774BF.9060009@gmail.com> <87iq3zqqkl.fsf@x4.delysid.org>
	<20100728205820.GC5863@const.famille.thibault.fr>
	<20100728221206.GI5863@const.famille.thibault.fr>
	<20100728231942.GO5863@const.famille.thibault.fr>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20100728231942.GO5863@const.famille.thibault.fr>
User-Agent: Mutt/1.5.12-2006-07-14
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
Cc: 
Subject: Re: [RFC] GRUB2 and braille support
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 30 Jul 2010 12:21:27 -0000

Samuel Thibault, le Thu 29 Jul 2010 01:19:42 +0200, a écrit :
> Another option of course is to just embed the whole brltty code, and
> just adding a grub screen driver.

> some refactoring of the brltty main loop to make it live along the grub
> main loop.

Ok, Dave made the biggest part of it already :)

Samuel

