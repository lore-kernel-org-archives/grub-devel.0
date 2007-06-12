Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Hy77o-0000C9-Bg
	for mharc-grub-devel@gnu.org; Tue, 12 Jun 2007 10:13:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Hy77m-0000Bx-Ic
	for grub-devel@gnu.org; Tue, 12 Jun 2007 10:13:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Hy77l-0000BW-Or
	for grub-devel@gnu.org; Tue, 12 Jun 2007 10:13:34 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Hy77l-0000BP-EL
	for grub-devel@gnu.org; Tue, 12 Jun 2007 10:13:33 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Hy77l-0000su-0v
	for grub-devel@gnu.org; Tue, 12 Jun 2007 10:13:33 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1Hy77j-0000LM-D2
	for grub-devel@gnu.org; Tue, 12 Jun 2007 16:13:31 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1Hy78Z-0000ce-5n
	for grub-devel@gnu.org; Tue, 12 Jun 2007 16:14:23 +0200
Date: Tue, 12 Jun 2007 16:14:23 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070612141423.GA1754@aragorn>
References: <20070611181307.GA31726@aragorn>
	<1181646873.7885.10.camel@localhost.localdomain>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1181646873.7885.10.camel@localhost.localdomain>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Genre and OS details not recognized.
Subject: Re: Some comments on grub2 on gutsy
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
X-List-Received-Date: Tue, 12 Jun 2007 14:13:34 -0000

On Tue, Jun 12, 2007 at 11:14:33PM +1200, Centurion Computer Technology (2005) Ltd wrote:
> On Mon, 2007-06-11 at 20:13 +0200, Robert Millan wrote:
> > > On the GRUB menu apart from the regular entries there is also a
> > > chainload to GRUB 2. When I enter that I get a menu similar to GRUB
> > > menu but without any entries. Dunno why it is there, can anybody
> > > explain ?
> > > 
> > > This is just a comment on how it looks on gutsy, nothing else, sorry
> > > if its out of line of context of the mailing list.
> > 
> > If you mean to use the Debian package, please get the official one from
> > debian sid (rebuilding if necessary).  This looks like an update-grub issue,
> > but I can't really tell since I don't know if the package has been modified
> > (or how).
> > 
> Apparently if grub2 is installed on a debian system which has
> grub-legacy installed as the default bootloader, if you do and update
> grub, it automagically adds the chainload to grub2. 

Yes, and update-grub is also run for grub2, generating a (hopefuly) sane
grub.cfg.  This is the normal behaviour and works for most users of the Debian
package.

As for the Ubuntu forked version, I don't really know. Sometimes they add their
own changes, but never tell me about them.  Occasionaly they pick a version of
the package that is broken and put that in release (IIRC this happened in edgy).

No offence intended but, overall, this is why I ask him to test the official
debian package first.

--
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


