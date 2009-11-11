Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N8LFI-0002iq-B7
	for mharc-grub-devel@gnu.org; Wed, 11 Nov 2009 17:00:56 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N8LFF-0002gg-KE
	for grub-devel@gnu.org; Wed, 11 Nov 2009 17:00:53 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N8LF9-0002ao-A5
	for grub-devel@gnu.org; Wed, 11 Nov 2009 17:00:52 -0500
Received: from [199.232.76.173] (port=43946 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N8LF9-0002aV-33
	for grub-devel@gnu.org; Wed, 11 Nov 2009 17:00:47 -0500
Received: from moutng.kundenserver.de ([212.227.17.10]:55428)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1N8LF6-0003tJ-Il
	for grub-devel@gnu.org; Wed, 11 Nov 2009 17:00:44 -0500
Received: from [85.180.61.117] (e180061117.adsl.alicedsl.de [85.180.61.117])
	by mrelayeu.kundenserver.de (node=mrbap0) with ESMTP (Nemesis)
	id 0Lxu5M-1M5b5H2Lye-015pLj; Wed, 11 Nov 2009 23:00:39 +0100
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <20091111215002.GA17025@thorin>
References: <20091111215002.GA17025@thorin>
Content-Type: text/plain; charset="UTF-8"
Date: Wed, 11 Nov 2009 23:00:38 +0100
Message-ID: <1257976838.2864.73.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.28.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1/+lxnEcGe4IUCd9r6kYCjdhREqJAUVR03mKKD
	ujpm0yKJelKtaTuoh76oCcz3oxKk3APutxwCxZGr3EYCyTJSkT
	tN77ZAvfERD5YTxrH6jsmRnSajqJsUm
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Unification of grub-mkrescue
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
X-List-Received-Date: Wed, 11 Nov 2009 22:00:54 -0000

Am Mittwoch, den 11.11.2009, 22:50 +0100 schrieb Robert Millan:
> Attached is a unified version of grub-mkrescue.  This grub-mkrescue not
> just provides both i386-pc and i386-coreboot support from the same source,
> but also from the same runtime.
> 
> Provided that both i386-pc and i386-coreboot ports are installed [1],
> grub-mkrescue will generate a CDROM image that is bootable on both
> platforms at the same time.
> 
> Please give it some review, I'll be committing this to util/grub-mkrescue.in
> shortly.
> 
> [1] Currently a bit problematic due to file conflicts;  this fixes one
>     of them (the other is grub-install).

Does that meant the old i386-pc script gets completely dropped?
I don't like it that it doestn't have --overlay and support for floppy
images.

-- 
Felix Zielcke
Proud Debian Maintainer and GNU GRUB developer



