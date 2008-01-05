Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JB7bs-0004wr-5q
	for mharc-grub-devel@gnu.org; Sat, 05 Jan 2008 06:54:40 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JB7bo-0004sN-U4
	for grub-devel@gnu.org; Sat, 05 Jan 2008 06:54:36 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JB7bn-0004pL-6x
	for grub-devel@gnu.org; Sat, 05 Jan 2008 06:54:36 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JB7bn-0004pD-35
	for grub-devel@gnu.org; Sat, 05 Jan 2008 06:54:35 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JB7bm-0007Gb-OY
	for grub-devel@gnu.org; Sat, 05 Jan 2008 06:54:34 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JB7bl-0002sR-Gn
	for grub-devel@gnu.org; Sat, 05 Jan 2008 12:54:33 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JB7aT-0005Dc-GZ
	for grub-devel@gnu.org; Sat, 05 Jan 2008 12:53:13 +0100
Date: Sat, 5 Jan 2008 12:53:13 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080105115313.GA20032@thorin>
References: <20080103135953.GA5490@thorin> <200801050224.20240.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200801050224.20240.okuji@enbug.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: multiboot.texi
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
X-List-Received-Date: Sat, 05 Jan 2008 11:54:37 -0000

On Sat, Jan 05, 2008 at 02:24:20AM +0100, Yoshinori K. Okuji wrote:
> On Thursday 03 January 2008 14:59, Robert Millan wrote:
> > I'd like to copy grub/docs/multiboot.texi into grub2 CVS, and start
> > providing it as part of the docs.
> >
> > The copyright holders are:
> >
> >   Copyright @copyright{} 1995,96 Bryan Ford <baford@@cs.utah.edu>
> >
> >   Copyright @copyright{} 1995,96 Erich Stefan Boleyn <erich@@uruk.org>
> >
> >   Copyright @copyright{} 1999,2000,2001,2002,2005,2006 Free Software
> > Foundation, Inc.
> >
> > Is that fine?
> >
> > After that, we might want to create multiboot2.texi as a draft based on
> > this one.
> 
> I am still wondering if it is a good idea to bundle the spec with GRUB. For 
> me, they are different projects, so I might prefer to make a separate 
> distribution.

Ok, in that case can we split it off GRUB Legacy ?  Like a separate CVS
module or so.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


