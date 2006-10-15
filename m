Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GZ3zE-0007hH-Bg
	for mharc-grub-devel@gnu.org; Sun, 15 Oct 2006 07:16:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GZ3zD-0007fp-Bw
	for grub-devel@gnu.org; Sun, 15 Oct 2006 07:16:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GZ3zC-0007eV-MO
	for grub-devel@gnu.org; Sun, 15 Oct 2006 07:16:54 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GZ3zC-0007e8-E7
	for grub-devel@gnu.org; Sun, 15 Oct 2006 07:16:54 -0400
Received: from [69.60.117.155] (helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA:32)
	(Exim 4.52) id 1GZ484-0005Y0-Gy
	for grub-devel@gnu.org; Sun, 15 Oct 2006 07:26:05 -0400
Received: from [87.219.167.193] (helo=khazad.dyndns.org)
	by aybabtu.com with esmtpsa (TLS-1.0:RSA_AES_256_CBC_SHA:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>)
	id 1GZ3yw-0003A7-6P; Sun, 15 Oct 2006 13:16:39 +0200
Received: from rmh by khazad.dyndns.org with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1GZ3z7-0003Qg-3V; Sun, 15 Oct 2006 13:16:49 +0200
Date: Sun, 15 Oct 2006 13:16:49 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20061015111649.GA13075@khazad.dyndns.org>
References: <20061015101842.GC4265@khazad.dyndns.org>
	<645a60e40610150340l2b1a4699q36ee942f0228cdc4@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <645a60e40610150340l2b1a4699q36ee942f0228cdc4@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
Cc: jason@debian.org, otavio@debian.org, pkg-grub-devel@lists.alioth.debian.org
Subject: Re: update-grub2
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
X-List-Received-Date: Sun, 15 Oct 2006 11:16:55 -0000

On Sun, Oct 15, 2006 at 11:40:02AM +0100, Declan Naughton wrote:
> Maybe this isn't the right place, but..
> 
> I've been pissed off a couple of times by my grub config being
> overwritten after installing a new kernel on Ubuntu (presumably the
> same happens on Debian) - I don't get why it doesn't simply add the
> new kernel rather than regenerate the entire file?
> 
> If you think this is too off-topic then ignore if you will or email me
> privately :)

Yes, it is :)

I'm not the person (nor this is the place) to answer about that, but note that
my proposal for update-grub2 doesn't keep state from former config files.
That's a very awkward (and as you already found out, very error-prone) that I
wouldn't recommend having at all.

In my proposed framework, if you want to customise the configuration you have to
do it at the source (in /etc/update-grub.d or whatever it'll be called).

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended for
spam harvesters.  Writing to it will get you added to my black list.


