Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NCXQS-0001DI-UK
	for mharc-grub-devel@gnu.org; Mon, 23 Nov 2009 06:49:49 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NCXQQ-0001Bz-Fi
	for grub-devel@gnu.org; Mon, 23 Nov 2009 06:49:46 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NCXQL-00019L-R7
	for grub-devel@gnu.org; Mon, 23 Nov 2009 06:49:45 -0500
Received: from [199.232.76.173] (port=40535 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NCXQL-00019G-KQ
	for grub-devel@gnu.org; Mon, 23 Nov 2009 06:49:41 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:41265 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1NCXQL-0007Tr-7z
	for grub-devel@gnu.org; Mon, 23 Nov 2009 06:49:41 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1NCXQI-00018R-5F
	for grub-devel@gnu.org; Mon, 23 Nov 2009 12:49:39 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1NCXQE-0006Y4-T1
	for grub-devel@gnu.org; Mon, 23 Nov 2009 12:49:34 +0100
Date: Mon, 23 Nov 2009 12:49:34 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091123114934.GA25009@thorin>
References: <20091122171919.GD11942@pina.cat> <20091122213240.GA13203@thorin>
	<20091122224203.GC5440@pina.cat> <20091122232414.GA19685@pina.cat>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20091122232414.GA19685@pina.cat>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: errno handling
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
X-List-Received-Date: Mon, 23 Nov 2009 11:49:47 -0000

On Sun, Nov 22, 2009 at 11:24:14PM +0000, Carles Pina i Estany wrote:
> 
> discussed in irc with phcoder: no changes here because would be a caller
> bug. Some day I will take a look on a possible callers that are not
> resetting grub_errno after functions that are setting up (so can lead to
> problems later)

Yes.  We really need more quality checks, but not at the expense of size
as Vladimir points out.

Another possibility would be something automated like the "fortity source"
feature of glibc + gcc, as recently enabled in some OSes.

Unit tests are also helpful (there was a patch sent recently, which implements
a "make check" command, but there were some issues and still got no response).

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


