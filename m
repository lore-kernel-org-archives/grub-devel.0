Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KKJ5I-0003kk-VP
	for mharc-grub-devel@gnu.org; Sat, 19 Jul 2008 16:31:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KKJ5G-0003jA-AF
	for grub-devel@gnu.org; Sat, 19 Jul 2008 16:31:14 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KKJ5F-0003in-F2
	for grub-devel@gnu.org; Sat, 19 Jul 2008 16:31:14 -0400
Received: from [199.232.76.173] (port=53084 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KKJ5F-0003ic-9e
	for grub-devel@gnu.org; Sat, 19 Jul 2008 16:31:13 -0400
Received: from ns39764.ovh.net ([91.121.25.85]:38928 helo=nexedi.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1KKJ5E-0006Ie-Vb
	for grub-devel@gnu.org; Sat, 19 Jul 2008 16:31:13 -0400
Received: from [10.8.0.46] (unknown [10.8.0.46])
	by nexedi.com (Postfix) with ESMTP id 6287D3D991
	for <grub-devel@gnu.org>; Sat, 19 Jul 2008 22:37:06 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sat, 19 Jul 2008 22:31:09 +0200
User-Agent: KMail/1.9.9
References: <20080717212227.GA11725@pina.cat>
	<20080719103446.047a33e6@gibibit.com>
	<20080719195809.GB10533@thorin>
In-Reply-To: <20080719195809.GB10533@thorin>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200807192231.09515.okuji@enbug.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: menu loop (patch)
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
X-List-Received-Date: Sat, 19 Jul 2008 20:31:15 -0000

On Saturday 19 July 2008 21:58:09 Robert Millan wrote:
> On Sat, Jul 19, 2008 at 10:34:46AM -0700, Colin D Bennett wrote:
> > [...]  We could support a setting such as "set menuwrap=1" which
> > would enable this feature for users who care about it.
>
> Isn't this a bit overkill?  The time spent adding this config option vastly
> exceeds any time that could be saved by having or not having menu wrap.
>
> > Actually my graphical menu currently *does* wrap around, I guess it
> > seemed logical to me at the time I wrote the code!  8-)  As you can
> > tell, I am not firmly set on either wrapping or not wrapping.
>
> Same here..  my concern with taking arbitrary decisions is, when someone
> comes later and asks to have it reverted, do we accept the request, and
> otherwise what rationale do we give her? :-)

Personally, I prefer no wrapping, because it is easier for me to use only 
Up/Down arrow keys, yet locate entries easily. Since I am lazy, I don't want 
to look for Home or End (some keyboards really suck for them!), so when I 
just want to jump to somewhere near to the end, I only keep pushing Down, and 
wait for the cursor to stop. And, this is consistent with Dired mode in 
Emacs, Directory Listing in VIM, and, of course, with GRUB Legacy.

Regards,
Okuji


