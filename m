Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GvRkW-0004Mo-N8
	for mharc-grub-devel@gnu.org; Sat, 16 Dec 2006 00:06:16 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GvRkT-0004Lc-QR
	for grub-devel@gnu.org; Sat, 16 Dec 2006 00:06:13 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GvRkS-0004L9-Be
	for grub-devel@gnu.org; Sat, 16 Dec 2006 00:06:13 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GvRkS-0004L6-8v
	for grub-devel@gnu.org; Sat, 16 Dec 2006 00:06:12 -0500
Received: from [212.27.42.36] (helo=smtp6-g19.free.fr)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GvRkR-0000Wq-TR
	for grub-devel@gnu.org; Sat, 16 Dec 2006 00:06:12 -0500
Received: from saphi (boi78-1-82-232-198-173.fbx.proxad.net [82.232.198.173])
	by smtp6-g19.free.fr (Postfix) with ESMTP id 66A6C4338A
	for <grub-devel@gnu.org>; Sat, 16 Dec 2006 06:06:11 +0100 (CET)
Received: from gingold by saphi with local (Exim 3.36 #1 (Debian))
	id 1GvRnX-0000ex-00
	for <grub-devel@gnu.org>; Sat, 16 Dec 2006 06:09:23 +0100
Date: Sat, 16 Dec 2006 06:09:23 +0100
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20061216050923.GE2482@saphi>
References: <1161892715.17811.33.camel@basalt.austin.ibm.com>
	<20061209053133.GA2526@saphi> <1165956970.28426.21.camel@basalt>
	<200612122354.41559.okuji@enbug.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200612122354.41559.okuji@enbug.org>
User-Agent: Mutt/1.5.9i
From: Tristan Gingold <tgingold@free.fr>
Subject: Re: identifying module types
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
X-List-Received-Date: Sat, 16 Dec 2006 05:06:14 -0000

On Tue, Dec 12, 2006 at 11:54:41PM +0100, Yoshinori K. Okuji wrote:
> On Tuesday 12 December 2006 21:56, Hollis Blanchard wrote:
> > On Sat, 2006-12-09 at 06:31 +0100, Tristan Gingold wrote:
> > > On Fri, Dec 08, 2006 at 06:02:31PM -0600, Hollis Blanchard wrote:
> > > > On Fri, 2006-10-27 at 06:09 +0200, Tristan Gingold wrote:
[...]
> I am for making "type"s arbitrary. If one wants to use a "type" as an UUID, 
> she can. If one wants to use a "type" as a symbolic name, she can. I think it 
> is the most flexible and simplest way to make the interpretation of "type"s 
> up to the user.
I am not against this proposal.  I just could object we'd better to have
a mechanism to avoid collision.  If the "type" is a string collisions would
appear really soon.

Tristan.


