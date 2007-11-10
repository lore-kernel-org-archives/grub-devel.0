Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Iqwth-0005DR-Jw
	for mharc-grub-devel@gnu.org; Sat, 10 Nov 2007 15:25:41 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Iqwtf-000583-D8
	for grub-devel@gnu.org; Sat, 10 Nov 2007 15:25:39 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Iqwtb-0004yp-Gy
	for grub-devel@gnu.org; Sat, 10 Nov 2007 15:25:39 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Iqwtb-0004yX-D7
	for grub-devel@gnu.org; Sat, 10 Nov 2007 15:25:35 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Iqwta-00084D-KV
	for grub-devel@gnu.org; Sat, 10 Nov 2007 15:25:35 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1IqwtW-0004d0-SE
	for grub-devel@gnu.org; Sat, 10 Nov 2007 21:25:31 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1IqwtJ-0004HM-F4
	for grub-devel@gnu.org; Sat, 10 Nov 2007 21:25:17 +0100
Date: Sat, 10 Nov 2007 21:25:17 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20071110202517.GD15633@thorin>
References: <20071107205340.GA16687@thorin> <87640bl9ln.fsf@xs4all.nl>
	<20071109213401.GG23437@thorin> <87pryii0fw.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87pryii0fw.fsf@xs4all.nl>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] fix serial console on LinuxBIOS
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
X-List-Received-Date: Sat, 10 Nov 2007 20:25:39 -0000

On Sat, Nov 10, 2007 at 04:29:07PM +0100, Marco Gerards wrote:
> >> 
> >> No header ;)
> >
> > Uhm what header?
> 
> That's what I said ;-)
> 
> What I meant was something like:
> 
> 2007-10-31  Robert Millan  <rmh@aybabtu.com>

Ah, right.  I tend to skip this because the first part becomes
obsolete easily, the second part is the same for all commits (since
I don't change my name too often ;-)), and the last part too.

> What I meant was: what should and shouldn't be added to this .h?

I wouldn't add anything else.

> > autoconf already setups the cpu / machine symlinks.  Why ask it to tell the
> > same info twice?
> 
> Isn't that what you are doing now?  But I have no objections to this
> fix, please commit it :-)

Ok, done.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


