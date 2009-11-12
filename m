Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N8X8p-0005LV-Tr
	for mharc-grub-devel@gnu.org; Thu, 12 Nov 2009 05:43:03 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N8X8o-0005KK-7I
	for grub-devel@gnu.org; Thu, 12 Nov 2009 05:43:02 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N8X8j-0005Hl-KN
	for grub-devel@gnu.org; Thu, 12 Nov 2009 05:43:01 -0500
Received: from [199.232.76.173] (port=49107 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N8X8j-0005He-Gm
	for grub-devel@gnu.org; Thu, 12 Nov 2009 05:42:57 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:58909 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1N8X8j-0004AN-55
	for grub-devel@gnu.org; Thu, 12 Nov 2009 05:42:57 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N8X8e-0000KZ-Pl
	for grub-devel@gnu.org; Thu, 12 Nov 2009 11:42:54 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N8X8Z-0007Eu-LH
	for grub-devel@gnu.org; Thu, 12 Nov 2009 11:42:47 +0100
Date: Thu, 12 Nov 2009 11:42:47 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091112104247.GB27359@thorin>
References: <20091111215002.GA17025@thorin> <1257976838.2864.73.camel@fz.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1257976838.2864.73.camel@fz.local>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Unification of grub-mkrescue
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
X-List-Received-Date: Thu, 12 Nov 2009 10:43:02 -0000

On Wed, Nov 11, 2009 at 11:00:38PM +0100, Felix Zielcke wrote:
> 
> Does that meant the old i386-pc script gets completely dropped?

Yes.

> I don't like it that it doestn't have --overlay

Actually, it's just been renamed.  Instead of:

  grub-mkrescue --overlay=foo bar

you have:

  grub-mkrescue --output=bar foo

which is more consistent with e.g. grub-mkimage.

> and support for floppy
> images.

I didn't consider this critical, but I'm fine with adding it back if
someone finds a way to do it cleanly.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


