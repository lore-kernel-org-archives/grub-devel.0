Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N8LuQ-0004FE-Kl
	for mharc-grub-devel@gnu.org; Wed, 11 Nov 2009 17:43:26 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N8LuP-0004Ew-1L
	for grub-devel@gnu.org; Wed, 11 Nov 2009 17:43:25 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N8LuK-0004E4-En
	for grub-devel@gnu.org; Wed, 11 Nov 2009 17:43:24 -0500
Received: from [199.232.76.173] (port=57347 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N8LuK-0004E1-BI
	for grub-devel@gnu.org; Wed, 11 Nov 2009 17:43:20 -0500
Received: from moutng.kundenserver.de ([212.227.126.187]:59634)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1N8LuJ-0001do-QZ
	for grub-devel@gnu.org; Wed, 11 Nov 2009 17:43:20 -0500
Received: from [85.180.61.117] (e180061117.adsl.alicedsl.de [85.180.61.117])
	by mrelayeu.kundenserver.de (node=mreu0) with ESMTP (Nemesis)
	id 0Me7bO-1MkjzE1XWY-00Q9wN; Wed, 11 Nov 2009 23:43:18 +0100
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1257089982.3407.1.camel@fz.local>
References: <1251463992.2547.24.camel@fz.local>
	<20090828162828.GB14976@thorin> <1251482319.2547.48.camel@fz.local>
	<20090828235514.GA17856@thorin>  <1251532275.2624.2.camel@fz.local>
	<1257089982.3407.1.camel@fz.local>
Content-Type: text/plain; charset="UTF-8"
Date: Wed, 11 Nov 2009 23:43:17 +0100
Message-ID: <1257979397.2864.75.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.28.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX18pt7Unft8iPfxU/8pVQdKHS8abLZexm5zLeAs
	kCGZMHov4IdWttBIVIlyJPShL68ORFBbn9ALPJwDzUg3UFI09l
	G5IPz0qU9NUYgkW3LI1tQ==
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATH] grub-mkrelpath
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 11 Nov 2009 22:43:25 -0000

Am Sonntag, den 01.11.2009, 16:39 +0100 schrieb Felix Zielcke:
> New version avaible at
> sftp://bzr.savannah.gnu.org/srv/bzr/grub/people/fzielcke/mkrelpath 

Ah Vladimir you aren't anymore on IRC.
So that I don't forget to ask you, I pushed this now:

2009-11-11  Felix Zielcke  <fzielcke@z-51.de>

        * util/grub-probe.c (probe): Abort with an error if file can't be
        opened via GRUB facilities.

2009-11-11  Felix Zielcke  <fzielcke@z-51.de>

        * util/i386/pc/grub-setup.c (setup): Make core.img path relative
        to its root.


-- 
Felix Zielcke
Proud Debian Maintainer and GNU GRUB developer



