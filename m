Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CaXJK-0003wX-5g
	for mharc-grub-devel@gnu.org; Sat, 04 Dec 2004 05:38:42 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CaXJH-0003uJ-2v
	for grub-devel@gnu.org; Sat, 04 Dec 2004 05:38:39 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CaXJE-0003t8-Fp
	for grub-devel@gnu.org; Sat, 04 Dec 2004 05:38:36 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CaXJD-0003sm-CY
	for grub-devel@gnu.org; Sat, 04 Dec 2004 05:38:35 -0500
Received: from [194.106.33.237] (helo=outmail.freedom2surf.net)
	by monty-python.gnu.org with esmtp (TLSv1:DES-CBC3-SHA:168)
	(Exim 4.34) id 1CaX97-0006w1-Dl
	for grub-devel@gnu.org; Sat, 04 Dec 2004 05:28:09 -0500
Received: from bfg.majoroak.f2s.com (i-195-137-1-136.freedom2surf.net
	[195.137.1.136])
	by outmail.freedom2surf.net (8.12.10/8.12.10) with ESMTP id
	iB4AS6nG020095
	(version=TLSv1/SSLv3 cipher=RC4-SHA bits=128 verify=NO)
	for <grub-devel@gnu.org>; Sat, 4 Dec 2004 10:28:07 GMT
Received: from tim by bfg.majoroak.f2s.com with local (Exim 4.34)
	id 1CaX92-0001fg-2R
	for grub-devel@gnu.org; Sat, 04 Dec 2004 10:28:04 +0000
Received: by bfg.majoroak.f2s.com (tmda-sendmail, from uid 8897);
	Sat, 04 Dec 2004 10:28:03 +0000 (GMT)
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sat, 4 Dec 2004 10:27:58 +0000
User-Agent: KMail/1.7.1
References: <200411231701.07309.T.E.Baldwin99@members.leeds.ac.uk>
	<200411270136.33598.T.E.Baldwin99@members.leeds.ac.uk>
	<87is7jlf04.fsf@marco.marco-g.com>
In-Reply-To: <87is7jlf04.fsf@marco.marco-g.com>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200412041027.59074.T.E.Baldwin99@members.leeds.ac.uk>
From: Timothy Baldwin <tim.lists@majoroak.f2s.com>
X-Delivery-Agent: TMDA/1.0.3 (Seattle Slew)
Sender: Timothy Baldwin <tim@majoroak.f2s.com>
Subject: Re: RISC OS port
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
X-List-Received-Date: Sat, 04 Dec 2004 10:38:39 -0000

On Friday 03 Dec 2004 12:53, Marco Gerards wrote:
> Timothy Baldwin <tim.lists@majoroak.f2s.com> writes:
> 
> > Instead part of functionality of the stubs is included in 
> > kern/arm/RISC_OS/startup.S, as such we are free to choose which names we use 
> > for them. For clairity I suggest we use the standard names, as opposed to 
> > prefixing the names with grub_RISC_OS_ or simular.
> 
> Better use a prefix, right?  I don't see how it will get clearer by
> not using the prefix.

Using a prefix would suggest that the function was defined in
GRUB. Without the prefix the function is instantly recognisable
as a system C library function.

For example: What does grub_risc_os_system do?

Using standard names for externally defined functions is established
practise in GRUB, but previousally we have not had the choice.

> And the coding style used in GRUB says to use 
> prefixes, so we can better do that unless it really is not possible.

It isn't set in stone.
-- 
Member AFFS, WYLUG, SWP (UK), ANL, RESPECT, Leeds SA, Leeds Anti-war coalition
No to software patents!    Victory to the iraqi resistance!


