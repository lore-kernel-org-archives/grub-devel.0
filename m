Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Geddw-0002o2-E2
	for mharc-grub-devel@gnu.org; Mon, 30 Oct 2006 15:22:00 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Geddv-0002no-5K
	for grub-devel@gnu.org; Mon, 30 Oct 2006 15:21:59 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Geddq-0002nQ-Cr
	for grub-devel@gnu.org; Mon, 30 Oct 2006 15:21:58 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Geddq-0002nM-9H
	for grub-devel@gnu.org; Mon, 30 Oct 2006 15:21:54 -0500
Received: from [212.27.42.28] (helo=smtp2-g19.free.fr)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1Geddq-0003b0-2q
	for grub-devel@gnu.org; Mon, 30 Oct 2006 15:21:54 -0500
Received: from saphi (boi78-1-82-232-198-173.fbx.proxad.net [82.232.198.173])
	by smtp2-g19.free.fr (Postfix) with ESMTP id A331F761DE
	for <grub-devel@gnu.org>; Mon, 30 Oct 2006 21:21:52 +0100 (CET)
Received: from gingold by saphi with local (Exim 3.36 #1 (Debian))
	id 1GedgD-0000em-00
	for <grub-devel@gnu.org>; Mon, 30 Oct 2006 21:24:21 +0100
Date: Mon, 30 Oct 2006 21:24:21 +0100
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20061030202421.GA2518@saphi>
References: <1161892715.17811.33.camel@basalt.austin.ibm.com>
	<1161927455.10997.2.camel@diesel> <20061029163823.GA2484@saphi>
	<200610302020.55320.okuji@enbug.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200610302020.55320.okuji@enbug.org>
User-Agent: Mutt/1.5.6+20040907i
From: Tristan Gingold <tgingold@free.fr>
Subject: Re: some multiboot2 comments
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
X-List-Received-Date: Mon, 30 Oct 2006 20:21:59 -0000

On Mon, Oct 30, 2006 at 09:20:55PM +0200, Yoshinori K. Okuji wrote:
> On Sunday 29 October 2006 17:38, Tristan Gingold wrote:
> > grub should be aware of the main module types.  For these TYPE is a keyword
> > such as ramdisk, kernel, xen-acm...
> > For not yet known types, TYPE can be an UUID.
> > UUID doesn't require a central administration.  I think this is a real
> > advantage.
> 
> I do not agree. If you want a parameter which may not be interpreted by a boot 
> loader, you can simply pass it as an argument to a module. I see no reason 
> that this should be part of the spec.
The best raison is to have a unified method to identify a module.  IMHO the
argument line is to be interpreted only by the module.

You know all the parameters can be put into the command line...

Tristan.


