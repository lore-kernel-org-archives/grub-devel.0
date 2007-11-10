Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Iqx0e-0005Lo-Vt
	for mharc-grub-devel@gnu.org; Sat, 10 Nov 2007 15:32:53 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Iqx0d-0005Kn-Es
	for grub-devel@gnu.org; Sat, 10 Nov 2007 15:32:51 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Iqx0c-0005J1-3t
	for grub-devel@gnu.org; Sat, 10 Nov 2007 15:32:51 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Iqx0b-0005Iu-VB
	for grub-devel@gnu.org; Sat, 10 Nov 2007 15:32:49 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Iqx0b-0002md-5Q
	for grub-devel@gnu.org; Sat, 10 Nov 2007 15:32:49 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1Iqx0Z-0004dT-Hq
	for grub-devel@gnu.org; Sat, 10 Nov 2007 21:32:48 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1Iqx0M-0004Lw-8w
	for grub-devel@gnu.org; Sat, 10 Nov 2007 21:32:34 +0100
Date: Sat, 10 Nov 2007 21:32:34 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20071110203234.GE15633@thorin>
References: <473230F2.6040305@t-online.de> <87ejezla2g.fsf@xs4all.nl>
	<47359EDE.2000102@t-online.de> <87tznui0in.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87tznui0in.fsf@xs4all.nl>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Avoid crash on empty menu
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
X-List-Received-Date: Sat, 10 Nov 2007 20:32:51 -0000

On Sat, Nov 10, 2007 at 04:27:28PM +0100, Marco Gerards wrote:
> >
> > 2007-11-10  Christian Franke  <franke@computer.org>
> >
> > 	* normal/menu.c (run_menu): Check for empty menu to avoid crash.
> > 	(grub_menu_run): Likewise.
> 
> This looks ok to me.  We can apply this now, it's just a few line.

Committed.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


