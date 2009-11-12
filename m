Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N8YXf-0007an-Cp
	for mharc-grub-devel@gnu.org; Thu, 12 Nov 2009 07:12:47 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N8YXb-0007Yq-Pg
	for grub-devel@gnu.org; Thu, 12 Nov 2009 07:12:43 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N8YXW-0007WE-F9
	for grub-devel@gnu.org; Thu, 12 Nov 2009 07:12:42 -0500
Received: from [199.232.76.173] (port=55037 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N8YXW-0007Vi-6F
	for grub-devel@gnu.org; Thu, 12 Nov 2009 07:12:38 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:60649 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1N8YXV-0001u8-Qz
	for grub-devel@gnu.org; Thu, 12 Nov 2009 07:12:38 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N8YXS-0000Uv-Sa
	for grub-devel@gnu.org; Thu, 12 Nov 2009 13:12:35 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N8YXS-0007Me-87
	for grub-devel@gnu.org; Thu, 12 Nov 2009 13:12:34 +0100
Date: Thu, 12 Nov 2009 13:12:34 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091112121234.GA28300@thorin>
References: <20091111215002.GA17025@thorin> <1257976838.2864.73.camel@fz.local>
	<20091112104247.GB27359@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20091112104247.GB27359@thorin>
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
X-List-Received-Date: Thu, 12 Nov 2009 12:12:44 -0000

On Thu, Nov 12, 2009 at 11:42:47AM +0100, Robert Millan wrote:
> > and support for floppy
> > images.
> 
> I didn't consider this critical, but I'm fine with adding it back if
> someone finds a way to do it cleanly.

Sorry, I confused this with something else.  It's actually trivial;  I will
do this before commit.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


