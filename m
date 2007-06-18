Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1I0HJo-0004Do-Pm
	for mharc-grub-devel@gnu.org; Mon, 18 Jun 2007 09:30:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1I0HJm-0004DU-NL
	for grub-devel@gnu.org; Mon, 18 Jun 2007 09:30:54 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1I0HJi-0004DH-8k
	for grub-devel@gnu.org; Mon, 18 Jun 2007 09:30:53 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1I0HJi-0004DE-3i
	for grub-devel@gnu.org; Mon, 18 Jun 2007 09:30:50 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1I0HJh-000730-PM
	for grub-devel@gnu.org; Mon, 18 Jun 2007 09:30:49 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1I0HJe-0000rN-GR
	for grub-devel@gnu.org; Mon, 18 Jun 2007 15:30:47 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1I0HKu-00084A-M1
	for grub-devel@gnu.org; Mon, 18 Jun 2007 15:32:04 +0200
Date: Mon, 18 Jun 2007 15:32:04 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070618133204.GA30651@aragorn>
References: <46752D5B.1000001@nic.fi> <46765CF7.7040107@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <46765CF7.7040107@gmail.com>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Genre and OS details not recognized.
Subject: Re: status update for grub 2 developments?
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
X-List-Received-Date: Mon, 18 Jun 2007 13:30:54 -0000

On Mon, Jun 18, 2007 at 12:22:47PM +0200, adrian15 wrote:
>     * pause command

How about calling it "read" command, and giving it read-like syntax, to keep
the trend of maintaining some consistency with the GNU cli environment?

> # Short term development
>     * grub-disk scripts

Not sure what you mean with grub-disk scripts.  Do you mean scripts to
generate rescue disks?  If so, then this is already implemented.  Look
at grub-mkrescue in CVS.

(but of course, there's room for improving it)

> >Ideas are welcome where to store this information are also welcome :).
> >We would need to track requirements for features on component level.
> >More automated the better.
> 
> Can we use the bugs system maybe?
> A friend of mine uses trac ( http://trac.edgewall.org/ ) and he likes it 
> a lot. I do not know if it fits our needs.

We have a bug system in Savannah, but it's occupied by GRUB Legacy.  I guess
this is why we're not using it?

Oh btw, are we going to ditch GRUB Legacy anytime soon? :-P

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


