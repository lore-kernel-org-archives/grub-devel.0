Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KjwQE-0003g5-Ay
	for mharc-grub-devel@gnu.org; Sun, 28 Sep 2008 09:34:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KjwQB-0003fH-Vx
	for grub-devel@gnu.org; Sun, 28 Sep 2008 09:34:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KjwQB-0003eW-8C
	for grub-devel@gnu.org; Sun, 28 Sep 2008 09:34:47 -0400
Received: from [199.232.76.173] (port=44669 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KjwQB-0003eF-2k
	for grub-devel@gnu.org; Sun, 28 Sep 2008 09:34:47 -0400
Received: from aybabtu.com ([69.60.117.155]:49804)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KjwQA-0000Ki-Lu
	for grub-devel@gnu.org; Sun, 28 Sep 2008 09:34:46 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KjwDK-0007ZI-1p
	for grub-devel@gnu.org; Sun, 28 Sep 2008 15:21:32 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KjwO7-0006GN-Rm
	for grub-devel@gnu.org; Sun, 28 Sep 2008 15:32:39 +0200
Date: Sun, 28 Sep 2008 15:32:39 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080928133239.GB23805@thorin>
References: <1222355826.4395.7.camel@fz.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1222355826.4395.7.camel@fz.local>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] treat multiple slashes like one for JFS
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
X-List-Received-Date: Sun, 28 Sep 2008 13:34:48 -0000

On Thu, Sep 25, 2008 at 05:17:06PM +0200, Felix Zielcke wrote:
> Here's a patch to handle things like //boot/// for JFS which doestn't do
> it currently but Linux does it.
> 
> This was already brought up 2004 but I wonder why this isn't included
> http://lists.gnu.org/archive/html/grub-devel/2004-08/msg00043.html
> 
> Probable this can be right now commited but as always I just want to be
> on the safe side.

Assuming you tested it works, I don't see anything wrong in the code.

> +      while (*next == '/')
> +	{
> +	  next[0] = '\0';
> +	  next++;
> +	}

This seems to incorporate a one-liner of code from Tomas Ebenlendr, I'd
recommend to mention that in the changelog.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


