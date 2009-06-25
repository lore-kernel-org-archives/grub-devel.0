Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MJptt-00055U-Ek
	for mharc-grub-devel@gnu.org; Thu, 25 Jun 2009 10:26:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MJptr-00053s-W6
	for grub-devel@gnu.org; Thu, 25 Jun 2009 10:26:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MJptn-0004yd-Eg
	for grub-devel@gnu.org; Thu, 25 Jun 2009 10:26:03 -0400
Received: from [199.232.76.173] (port=59693 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MJptn-0004yP-2S
	for grub-devel@gnu.org; Thu, 25 Jun 2009 10:25:59 -0400
Received: from aybabtu.com ([69.60.117.155]:58904)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MJptm-0006q3-M6
	for grub-devel@gnu.org; Thu, 25 Jun 2009 10:25:58 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>)
	id 1MJoqV-0000Va-DD; Thu, 25 Jun 2009 15:18:31 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>)
	id 1MJptj-0000eT-HY; Thu, 25 Jun 2009 16:25:55 +0200
Date: Thu, 25 Jun 2009 16:25:55 +0200
From: Robert Millan <rmh@aybabtu.com>
To: Colin D Bennett <colin@gibibit.com>
Message-ID: <20090625142555.GB2457@thorin>
References: <ca0f59980906242107w87a858se27f5964547a70fd@mail.gmail.com>
	<20090625123659.GA6874@thorin>
	<200906250650.56025.colin@gibibit.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200906250650.56025.colin@gibibit.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 1)
Cc: grub-devel@gnu.org
Subject: Re: [RFC] New menu design based on MVC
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
X-List-Received-Date: Thu, 25 Jun 2009 14:26:04 -0000

On Thu, Jun 25, 2009 at 06:50:55AM -0700, Colin D Bennett wrote:
> > Isn't Colin already working on a redesign of the menu?
> 
> Yes, but I haven't drastically changed the design of the core menu system 

In general, I'm not happy with this kind of drastical changes specially at
this time.  We're supposed to be replacing GRUB Legacy with GRUB 2, *that*
is the reason we rewrote GRUB almost from scratch.

This gives us plenty of room for newer/fancier stuff.  For example GRUB 2 is
portable, and it's being ported to a number of platforms.  But we haven't
even finished exploiting the current design and we're already discussing
major changes to the GRUB core.  Isn't this something for GRUB 3 ?

Distributors want something which does the job and is first and foremost stable
and robust.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


