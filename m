Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NcJS2-00061j-E1
	for mharc-grub-devel@gnu.org; Tue, 02 Feb 2010 09:09:58 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NcJRz-00061a-HI
	for grub-devel@gnu.org; Tue, 02 Feb 2010 09:09:55 -0500
Received: from [199.232.76.173] (port=49948 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NcJRz-00061S-1D
	for grub-devel@gnu.org; Tue, 02 Feb 2010 09:09:55 -0500
Received: from Debian-exim by monty-python.gnu.org with spam-scanned (Exim
	4.60) (envelope-from <fzielcke@z-51.de>) id 1NcJRx-0001Eq-JH
	for grub-devel@gnu.org; Tue, 02 Feb 2010 09:09:54 -0500
Received: from moutng.kundenserver.de ([212.227.17.9]:61889)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1NcJRw-0001Dy-MB
	for grub-devel@gnu.org; Tue, 02 Feb 2010 09:09:53 -0500
Received: from [85.180.24.190] (e180024190.adsl.alicedsl.de [85.180.24.190])
	by mrelayeu.kundenserver.de (node=mrbap0) with ESMTP (Nemesis)
	id 0MVb0p-1NG4IL1puh-00YPnN; Tue, 02 Feb 2010 15:09:50 +0100
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <20100202130916.GH6401@const.bordeaux.inria.fr>
References: <20100202130916.GH6401@const.bordeaux.inria.fr>
Content-Type: text/plain; charset="UTF-8"
Date: Tue, 02 Feb 2010 15:09:47 +0100
Message-ID: <1265119787.2605.2.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.28.2 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX19l080vQEABUVhyjG1IJOerQU4GdSIrs1bLa2Q
	trMdNhAoIF9rER2ZhqqMhyLSyjnqgfGN0p15cDzyQK0bd2fdPE
	XFsfawmWhuZkwWZJAduq1L/EABT++Gk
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
X-List-Received-Date: Tue, 02 Feb 2010 14:09:56 -0000

Am Dienstag, den 02.02.2010, 14:09 +0100 schrieb Samuel Thibault:
> Hello,
> 
> Some blind people have asked me about beep support.  I think at some
> point there was somebody working on a module to get sound support, but
> there isn't such thing in the main grub2 source, only
> case '\a': /* FIXME */ break;
> ...
> 

There's play command in commands/i386/pc/play.c but I still don't know
what file format it actual plays.

-- 
Felix Zielcke
Proud Debian Maintainer and GNU GRUB developer



