Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IteSw-0003ea-CG
	for mharc-grub-devel@gnu.org; Sun, 18 Nov 2007 02:21:14 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IteSu-0003eG-8Q
	for grub-devel@gnu.org; Sun, 18 Nov 2007 02:21:12 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IteSs-0003e4-Cz
	for grub-devel@gnu.org; Sun, 18 Nov 2007 02:21:11 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IteSs-0003e1-9O
	for grub-devel@gnu.org; Sun, 18 Nov 2007 02:21:10 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1IteSr-0004V3-Mt
	for grub-devel@gnu.org; Sun, 18 Nov 2007 02:21:09 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1IteSp-0005LB-9O
	for grub-devel@gnu.org; Sun, 18 Nov 2007 08:21:08 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1IteSQ-000182-5s
	for grub-devel@gnu.org; Sun, 18 Nov 2007 08:20:42 +0100
Date: Sun, 18 Nov 2007 08:20:42 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20071118072042.GD3747@thorin>
References: <472B9CBF.9030702@t-online.de> <87ir4bla7w.fsf@xs4all.nl>
	<4735AD9B.5090401@t-online.de> <87y7d6i0l7.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87y7d6i0l7.fsf@xs4all.nl>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Fix grub-emu curses KEY_* mapping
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
X-List-Received-Date: Sun, 18 Nov 2007 07:21:12 -0000

On Sat, Nov 10, 2007 at 04:25:56PM +0100, Marco Gerards wrote:
> >
> > 2007-11-10  Christian Franke  <franke@computer.org>
> >
> > 	* util/console.c (grub_ncurses_getkey): Change curses KEY_* mapping,
> > 	now return control chars instead of GRUB_CONSOLE_KEY_* constants.
> > 	This fixes the problem that function keys did not work in grub-emu.
> 
> This looks fine to me.  Now we have to wait for the paperwork :-/

Committed.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


