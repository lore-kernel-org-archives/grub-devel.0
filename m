Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NcLFr-0000Fk-Ky
	for mharc-grub-devel@gnu.org; Tue, 02 Feb 2010 11:05:31 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NcLFp-0000FP-Ix
	for grub-devel@gnu.org; Tue, 02 Feb 2010 11:05:29 -0500
Received: from [199.232.76.173] (port=32843 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NcLFo-0000FH-Gr
	for grub-devel@gnu.org; Tue, 02 Feb 2010 11:05:28 -0500
Received: from Debian-exim by monty-python.gnu.org with spam-scanned (Exim
	4.60) (envelope-from <samuel.thibault@labri.fr>) id 1NcLFm-000317-5y
	for grub-devel@gnu.org; Tue, 02 Feb 2010 11:05:28 -0500
Received: from mail2-relais-roc.national.inria.fr ([192.134.164.83]:47550)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <samuel.thibault@labri.fr>)
	id 1NcLFj-0002wU-SB
	for grub-devel@gnu.org; Tue, 02 Feb 2010 11:05:26 -0500
X-IronPort-AV: E=Sophos;i="4.49,391,1262559600"; d="scan'208";a="42705134"
Received: from unknown (HELO const.ipv6) ([193.50.110.76])
	by mail2-relais-roc.national.inria.fr with ESMTP/TLS/AES256-SHA;
	02 Feb 2010 17:04:48 +0100
Received: from samy by const.ipv6 with local (Exim 4.71)
	(envelope-from <samuel.thibault@labri.fr>) id 1NcLFA-0001pM-Po
	for grub-devel@gnu.org; Tue, 02 Feb 2010 17:04:48 +0100
Date: Tue, 2 Feb 2010 17:04:48 +0100
From: Samuel Thibault <samuel.thibault@ens-lyon.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100202160448.GJ6401@const.bordeaux.inria.fr>
References: <20100202130916.GH6401@const.bordeaux.inria.fr>
	<1265119787.2605.2.camel@fz.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1265119787.2605.2.camel@fz.local>
User-Agent: Mutt/1.5.12-2006-07-14
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: beep support?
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
X-List-Received-Date: Tue, 02 Feb 2010 16:05:29 -0000

Felix Zielcke, le Tue 02 Feb 2010 15:09:47 +0100, a écrit :
> Am Dienstag, den 02.02.2010, 14:09 +0100 schrieb Samuel Thibault:
> > Some blind people have asked me about beep support.  I think at some
> > point there was somebody working on a module to get sound support, but
> > there isn't such thing in the main grub2 source, only
> > case '\a': /* FIXME */ break;
> > ...
> 
> There's play command in commands/i386/pc/play.c but I still don't know
> what file format it actual plays.

Ah, that's it. Shouldn't the FIXME mentioned above use play?

Samuel


