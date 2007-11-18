Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IteJT-0002YC-Kh
	for mharc-grub-devel@gnu.org; Sun, 18 Nov 2007 02:11:27 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IteJQ-0002X3-FH
	for grub-devel@gnu.org; Sun, 18 Nov 2007 02:11:24 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IteJO-0002Wr-Nr
	for grub-devel@gnu.org; Sun, 18 Nov 2007 02:11:23 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IteJO-0002Wo-HX
	for grub-devel@gnu.org; Sun, 18 Nov 2007 02:11:22 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1IteJO-0002j1-HA
	for grub-devel@gnu.org; Sun, 18 Nov 2007 02:11:22 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1IteJN-0005HR-6x
	for grub-devel@gnu.org; Sun, 18 Nov 2007 08:11:21 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1IteJ6-00011G-JL
	for grub-devel@gnu.org; Sun, 18 Nov 2007 08:11:04 +0100
Date: Sun, 18 Nov 2007 08:11:03 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20071118071103.GA3747@thorin>
References: <471D0F5B.20805@t-online.de> <87hcjvmsc7.fsf@xs4all.nl>
	<4734BB45.2030909@t-online.de> <874pfuhz7i.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <874pfuhz7i.fsf@xs4all.nl>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Fix packing issue of machine_mmap_entry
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
X-List-Received-Date: Sun, 18 Nov 2007 07:11:25 -0000

On Sat, Nov 10, 2007 at 04:55:45PM +0100, Marco Gerards wrote:
> >
> > 2007-11-09  Christian Franke  <franke@computer.org>
> >
> > 	* include/grub/i386/pc/init.h (struct grub_machine_mmap_entry):
> > 	Add attribute packed, gcc 3.4.4 on Cygwin aligns this
> > 	to 64 bit boundary by default.
> 
> This looks good :-)

Committed.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


