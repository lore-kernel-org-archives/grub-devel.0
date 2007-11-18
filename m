Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ItePx-000240-Bb
	for mharc-grub-devel@gnu.org; Sun, 18 Nov 2007 02:18:09 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ItePv-00021R-JG
	for grub-devel@gnu.org; Sun, 18 Nov 2007 02:18:07 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ItePs-0001uH-0F
	for grub-devel@gnu.org; Sun, 18 Nov 2007 02:18:07 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ItePr-0001tz-No
	for grub-devel@gnu.org; Sun, 18 Nov 2007 02:18:03 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1ItePr-00040Q-5y
	for grub-devel@gnu.org; Sun, 18 Nov 2007 02:18:03 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1ItePn-0005Kw-W6
	for grub-devel@gnu.org; Sun, 18 Nov 2007 08:18:02 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1ItePN-000161-JT
	for grub-devel@gnu.org; Sun, 18 Nov 2007 08:17:33 +0100
Date: Sun, 18 Nov 2007 08:17:33 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20071118071733.GC3747@thorin>
References: <4720F3CA.7070804@t-online.de> <87zlxnlasz.fsf@xs4all.nl>
	<4735B2B9.8070809@t-online.de> <87r6iygk8m.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87r6iygk8m.fsf@xs4all.nl>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Add host open devicename check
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
X-List-Received-Date: Sun, 18 Nov 2007 07:18:07 -0000

On Sat, Nov 10, 2007 at 05:04:25PM +0100, Marco Gerards wrote:
> >
> > 2007-11-10  Christian Franke  <franke@computer.org>
> >
> > 	* disk/host.c (grub_host_open): Remove attribute unused from
> > 	name parameter. Add check for "host". This fixes the problem
> > 	that grub-emu does not find partitions.
> 
> Looks fine to me.

Committed.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


