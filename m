Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NXNOG-0003mu-EE
	for mharc-grub-devel@gnu.org; Tue, 19 Jan 2010 18:21:40 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NXNOE-0003lq-GR
	for grub-devel@gnu.org; Tue, 19 Jan 2010 18:21:38 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NXNO9-0003lJ-Sc
	for grub-devel@gnu.org; Tue, 19 Jan 2010 18:21:38 -0500
Received: from [199.232.76.173] (port=53981 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NXNO9-0003lG-Mw
	for grub-devel@gnu.org; Tue, 19 Jan 2010 18:21:33 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:38969 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh-ml@aybabtu.com>) id 1NXNO9-00030n-7v
	for grub-devel@gnu.org; Tue, 19 Jan 2010 18:21:33 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NXNO7-0000G2-Lv
	for grub-devel@gnu.org; Wed, 20 Jan 2010 00:21:31 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NXNO6-0002Zs-GF
	for grub-devel@gnu.org; Wed, 20 Jan 2010 00:21:30 +0100
Date: Wed, 20 Jan 2010 00:21:30 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100119232130.GM8599@thorin>
References: <20100118001016.GA12122@pina.cat> <4B54600A.4050904@gmail.com>
	<20100118135335.GA28365@pinux.info>
	<4B547786.7050509@gmail.com> <20100118192537.GA14242@pina.cat>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20100118192537.GA14242@pina.cat>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: keyboard layout patches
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
X-List-Received-Date: Tue, 19 Jan 2010 23:21:38 -0000

On Mon, Jan 18, 2010 at 07:25:37PM +0000, Carles Pina i Estany wrote:
> > Also keyboard_layouts is pretty small. Perhaps we can just make
> > *_keyboard depend on it and put US keyboard into it as default and shave
> > some complexity this way
> 
> How it would work in rescue mode and at_keyboard? I mean, extreme cases
> that Grub for some reason could not reach the keyboard layout file.

What's the total size we're talking about?

-- 
Robert Millan

  "Be the change you want to see in the world" -- Gandhi


