Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1I29bq-00082r-1P
	for mharc-grub-devel@gnu.org; Sat, 23 Jun 2007 13:41:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1I29bn-00082Q-Rb
	for grub-devel@gnu.org; Sat, 23 Jun 2007 13:41:15 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1I29bm-000822-C9
	for grub-devel@gnu.org; Sat, 23 Jun 2007 13:41:15 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1I29bm-00081z-8R
	for grub-devel@gnu.org; Sat, 23 Jun 2007 13:41:14 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1I29bl-0001IZ-UF
	for grub-devel@gnu.org; Sat, 23 Jun 2007 13:41:14 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1I29bk-0000o7-5d
	for grub-devel@gnu.org; Sat, 23 Jun 2007 19:41:12 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1I29dF-0002d1-P0
	for grub-devel@gnu.org; Sat, 23 Jun 2007 19:42:45 +0200
Date: Sat, 23 Jun 2007 19:42:45 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070623174245.GA10004@aragorn>
References: <20070623115827.GA27818@aragorn> <87ejk2onps.fsf@xs4all.nl>
	<20070623144640.GA32281@aragorn> <87wsxun1pc.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87wsxun1pc.fsf@xs4all.nl>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-Spam-Score: -1.4 (-)
X-detected-kernel: Genre and OS details not recognized.
Subject: Re: serial module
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
X-List-Received-Date: Sat, 23 Jun 2007 17:41:16 -0000

On Sat, Jun 23, 2007 at 05:13:35PM +0200, Marco Gerards wrote:
> Robert Millan <rmh@aybabtu.com> writes:
> 
> > On Sat, Jun 23, 2007 at 02:32:47PM +0200, Marco Gerards wrote:
> >> 
> >> You forgot a changelog entry :-/
> >
> > How about..
> >
> > 	* conf/i386-pc.rmk: (pkgdata_MODULES): Add serial.mod.
> 
> Good, except for the first ":".

Fixed.

> >> Please test if it still builds, when
> >> adding stuff.
> >
> > Sure (I even tested that it runs and sets up the serial console correctly).
> 
> I meant testing grub-emu.  It is disabled by default, so you might not
> notice breaking it, when you do.

I'll try to remember that.

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


