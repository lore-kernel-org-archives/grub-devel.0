Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mg57D-0005Td-AK
	for mharc-grub-devel@gnu.org; Tue, 25 Aug 2009 19:07:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mg57B-0005TG-JV
	for grub-devel@gnu.org; Tue, 25 Aug 2009 19:07:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mg577-0005Qq-9K
	for grub-devel@gnu.org; Tue, 25 Aug 2009 19:07:45 -0400
Received: from [199.232.76.173] (port=41568 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mg576-0005Qa-LD
	for grub-devel@gnu.org; Tue, 25 Aug 2009 19:07:40 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:57038 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Mg575-0002bO-Sh
	for grub-devel@gnu.org; Tue, 25 Aug 2009 19:07:40 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Mg573-0000Y7-S7
	for grub-devel@gnu.org; Wed, 26 Aug 2009 01:07:38 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Mg573-0006OC-00
	for grub-devel@gnu.org; Wed, 26 Aug 2009 01:07:37 +0200
Date: Wed, 26 Aug 2009 01:07:36 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090825230736.GA24477@thorin>
References: <d7ead6de0908021509v52a5aae7s34c55f25bbea6b35@mail.gmail.com>
	<20090802222505.GI15139@thorin>
	<d7ead6de0908021544n7f11494aud56ff65b07d2d43e@mail.gmail.com>
	<20090804201512.GA15811@thorin>
	<d7ead6de0908170600p418e4badu885a8245f2c33ce1@mail.gmail.com>
	<20090817140657.GP32551@thorin>
	<d7ead6de0908170734w5d0bd66dqc01fd427bb76c4a@mail.gmail.com>
	<d7ead6de0908231557k4d41cd6dh3aecb6167d4747ba@mail.gmail.com>
	<d7ead6de0908240639we4c66eeuf6084153f53c7d94@mail.gmail.com>
	<d7ead6de0908251314g2dbeb8eds7dcdceb4c06ddf6e@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d7ead6de0908251314g2dbeb8eds7dcdceb4c06ddf6e@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] nested partitions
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
X-List-Received-Date: Tue, 25 Aug 2009 23:07:46 -0000

On Tue, Aug 25, 2009 at 10:14:45PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> On Robert's request I write about the usage cases I'm aware. It's by
> no means complete
> 
> 1) bsdlabel on PC-style. By most *BSD flavours
> 2) sunpc on PC-style. By Solaris
> 3) Some kind on PC-style on PC-style by Minix. (not sure about this
> one -it was a long time ago)
> I vaguely heard of (I may be completely wrong):
> 4) amiga on PC-style by AROS
> 5) sun on apple. Polaris (?)

Can someone confirm the third one?  It's the only one that breaks the
"contained label inside container label" pattern.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


