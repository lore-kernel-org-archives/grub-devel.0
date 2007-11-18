Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ItiDf-0003C9-2z
	for mharc-grub-devel@gnu.org; Sun, 18 Nov 2007 06:21:43 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ItiDd-000395-3h
	for grub-devel@gnu.org; Sun, 18 Nov 2007 06:21:41 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ItiDb-00035O-9o
	for grub-devel@gnu.org; Sun, 18 Nov 2007 06:21:40 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ItiDb-000358-2d
	for grub-devel@gnu.org; Sun, 18 Nov 2007 06:21:39 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1ItiDa-0001G2-Lm
	for grub-devel@gnu.org; Sun, 18 Nov 2007 06:21:38 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1ItiDZ-0005fr-Fg
	for grub-devel@gnu.org; Sun, 18 Nov 2007 12:21:37 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1ItiDJ-0004MJ-W3
	for grub-devel@gnu.org; Sun, 18 Nov 2007 12:21:21 +0100
Date: Sun, 18 Nov 2007 12:21:21 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20071118112121.GA16674@thorin>
References: <471E4628.9030706@t-online.de> <20071109205125.GA23437@thorin>
	<4734D6D3.9020307@t-online.de> <20071109225100.GA939@thorin>
	<87abpbstcq.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87abpbstcq.fsf@xs4all.nl>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Fix eisa_mmap evaluation, add memory existence check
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
X-List-Received-Date: Sun, 18 Nov 2007 11:21:41 -0000

On Sun, Nov 18, 2007 at 12:09:25PM +0100, Marco Gerards wrote:
> Robert Millan <rmh@aybabtu.com> writes:
> 
> > On Fri, Nov 09, 2007 at 10:53:23PM +0100, Christian Franke wrote:
> >> >Ah, and why 0xcf instead of 0xff ?
> >> >
> >> >  
> >> 
> >> ... or 0xaa or 0x55.
> >
> > 0xaa and 0x55 are typicaly used directly in memory because every bit is
> > negated, which is precisely what `^ 0xff' would do.
> 
> Robert, can you take care of this patch?  You have more expertise with
> this than I do :-)

Sure.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


