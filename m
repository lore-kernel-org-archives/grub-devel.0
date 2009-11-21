Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NBy0y-0001Zl-HS
	for mharc-grub-devel@gnu.org; Sat, 21 Nov 2009 17:01:08 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NBy0v-0001ZQ-Ej
	for grub-devel@gnu.org; Sat, 21 Nov 2009 17:01:05 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NBy0p-0001XM-Vo
	for grub-devel@gnu.org; Sat, 21 Nov 2009 17:01:04 -0500
Received: from [199.232.76.173] (port=56823 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NBy0p-0001XG-Tj
	for grub-devel@gnu.org; Sat, 21 Nov 2009 17:00:59 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:55319 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1NBy0p-0001bD-Ez
	for grub-devel@gnu.org; Sat, 21 Nov 2009 17:00:59 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1NBy0l-0002RH-Bl
	for grub-devel@gnu.org; Sat, 21 Nov 2009 23:00:55 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1NBy0k-0007dg-Ly
	for grub-devel@gnu.org; Sat, 21 Nov 2009 23:00:54 +0100
Date: Sat, 21 Nov 2009 23:00:54 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091121220054.GA29354@thorin>
References: <20091121212712.GA25254@pina.cat>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20091121212712.GA25254@pina.cat>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: merging of gettext branch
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
X-List-Received-Date: Sat, 21 Nov 2009 22:01:05 -0000

On Sat, Nov 21, 2009 at 09:27:12PM +0000, Carles Pina i Estany wrote:
> 
> Hello,
> 
> My gettext branch:
> bzr.savannah.gnu.org/srv/bzr/grub/people/cpina/gettext/
> 
> Is currently synchronized with Robert's changes and working.

Great.  Could you please attach it as a patch?  This makes it easier to
review.

> (mmm... locale_dir could be hard coded)

Better let the user specify it.  $prefix points to the module load dir and
may not always be what user expects (this happens e.g. with grub-mkrescue).

> Once merged I will gettize more string
> in the loader and other utilities.

Gettext support for utilities can be done already;  you're welcome to add it
to more of the stuff in util/, see:
http://lists.gnu.org/archive/html/grub-devel/2009-11/msg00273.html

For strings in GRUB itself, we need to be more selective.  There are a few
strings which we obviously want to translate, and some for which it isn't so
clear.  We can talk about this after the merge.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


