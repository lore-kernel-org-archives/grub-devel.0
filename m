Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IkCq6-0006zi-3f
	for mharc-grub-devel@gnu.org; Tue, 23 Oct 2007 02:02:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IkCq4-0006z6-9G
	for grub-devel@gnu.org; Tue, 23 Oct 2007 02:02:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IkCq3-0006ym-FN
	for grub-devel@gnu.org; Tue, 23 Oct 2007 02:02:03 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IkCq3-0006yf-AZ
	for grub-devel@gnu.org; Tue, 23 Oct 2007 02:02:03 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1IkCq2-0006gD-Sv
	for grub-devel@gnu.org; Tue, 23 Oct 2007 02:02:03 -0400
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1IkCKD-0004pR-0g
	for grub-devel@gnu.org; Tue, 23 Oct 2007 07:29:09 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1IkCK7-000505-J6
	for grub-devel@gnu.org; Tue, 23 Oct 2007 07:29:03 +0200
Date: Tue, 23 Oct 2007 07:29:03 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20071023052903.GA19186@thorin>
References: <8a2a06bb0710100815g5facd8eeyf836034b8b450447@mail.gmail.com>
	<20071010192711.GB26777@thorin>
	<8a2a06bb0710101435vc0da37o3600611bf223906c@mail.gmail.com>
	<20071022200919.GA11800@thorin>
	<8a2a06bb0710221433r4b023fd6ud79226770c8234b7@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <8a2a06bb0710221433r4b023fd6ud79226770c8234b7@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Workaround for grub_ofdisk_read()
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
X-List-Received-Date: Tue, 23 Oct 2007 06:02:04 -0000

On Mon, Oct 22, 2007 at 10:33:11PM +0100, Marcin Kurek wrote:
> Hell[o]
> 
> > What do we need to do with this one?  Perhaps you could investigate and
> > report?
> 
> If I remember correctly I alreay send a patch for this one ... or I
> forgot ?

You sent a patch, but the patch didn't fix the problem.  The code we have is
obviously buggy, but we don't know exactly what should it do.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


