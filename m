Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GgMec-0007mC-W6
	for mharc-grub-devel@gnu.org; Sat, 04 Nov 2006 09:37:51 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GgMea-0007lH-Ua
	for grub-devel@gnu.org; Sat, 04 Nov 2006 09:37:48 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GgMeY-0007kD-93
	for grub-devel@gnu.org; Sat, 04 Nov 2006 09:37:48 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GgMeY-0007k7-4J
	for grub-devel@gnu.org; Sat, 04 Nov 2006 09:37:46 -0500
Received: from [212.27.42.29] (helo=smtp3-g19.free.fr)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GgMeY-0002Mt-2w
	for grub-devel@gnu.org; Sat, 04 Nov 2006 09:37:46 -0500
Received: from saphi (boi78-1-82-232-198-173.fbx.proxad.net [82.232.198.173])
	by smtp3-g19.free.fr (Postfix) with ESMTP id B026947F35
	for <grub-devel@gnu.org>; Sat,  4 Nov 2006 15:37:44 +0100 (CET)
Received: from gingold by saphi with local (Exim 3.36 #1 (Debian))
	id 1GgMh4-0000fA-00
	for <grub-devel@gnu.org>; Sat, 04 Nov 2006 15:40:22 +0100
Date: Sat, 4 Nov 2006 15:40:22 +0100
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20061104144022.GB2513@saphi>
References: <1161892715.17811.33.camel@basalt.austin.ibm.com>
	<200610302020.55320.okuji@enbug.org> <20061030202421.GA2518@saphi>
	<200611022052.02951.okuji@enbug.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200611022052.02951.okuji@enbug.org>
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
X-List-Received-Date: Sat, 04 Nov 2006 14:37:49 -0000

On Thu, Nov 02, 2006 at 09:52:02PM +0200, Yoshinori K. Okuji wrote:
> On Monday 30 October 2006 21:24, Tristan Gingold wrote:
> > The best raison is to have a unified method to identify a module.  IMHO the
> > argument line is to be interpreted only by the module.
> >
> > You know all the parameters can be put into the command line...
> 
> So you don't want to mix up arguments to a module itself and arguments to a 
> kernel. This makes sense. Can you propose how to pass this information 
> exactly?
Using the multiboot draft, we may add new K/L/D fields within the module KLD.

> BTW, raison is French. ;)
I am not very sure...

Tristan.


