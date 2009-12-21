Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NMhWE-0005eJ-EI
	for mharc-grub-devel@gnu.org; Mon, 21 Dec 2009 07:37:46 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NMhWA-0005Zn-K1
	for grub-devel@gnu.org; Mon, 21 Dec 2009 07:37:42 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NMhW5-0005OY-3U
	for grub-devel@gnu.org; Mon, 21 Dec 2009 07:37:41 -0500
Received: from [199.232.76.173] (port=47876 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NMhW4-0005OO-TY
	for grub-devel@gnu.org; Mon, 21 Dec 2009 07:37:36 -0500
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:50073)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjwatson@ubuntu.com>) id 1NMhW4-0002VS-HM
	for grub-devel@gnu.org; Mon, 21 Dec 2009 07:37:36 -0500
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1NMhW3-0008EJ-A8
	for grub-devel@gnu.org; Mon, 21 Dec 2009 12:37:35 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1NMhW2-0006YV-00; Mon, 21 Dec 2009 12:37:34 +0000
Date: Mon, 21 Dec 2009 12:37:34 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20091221123734.GE5847@riva.ucam.org>
References: <20091206182228.GA15091@pina.cat> <4B1D8E54.5010702@gmail.com>
	<20091221002140.GA8691@pina.cat> <4B2F6704.50107@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4B2F6704.50107@gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost03-IP: [82.69.40.219]
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: gettext: commands/*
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
X-List-Received-Date: Mon, 21 Dec 2009 12:37:42 -0000

On Mon, Dec 21, 2009 at 01:16:04PM +0100, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> === modified file 'commands/halt.c'
> --- commands/halt.c	2009-12-03 23:07:29 +0000
> +++ commands/halt.c	2009-12-21 00:10:33 +0000
> @@ -35,7 +35,7 @@ static grub_command_t cmd;
>  GRUB_MOD_INIT(halt)
>  {
>    cmd = grub_register_command ("halt", grub_cmd_halt,
> -			       0, "halts the computer.  This command does not"
> +			       0, "Halts the computer.  This command does not"
>  			       " work on all firmware.");
> I would rather say "On *every* firmware."

That doesn't sound grammatical to this native speaker, because you use
"every" with singular count nouns and "firmware" isn't pluralisable -
I'm not sure of its exact grammatical category but it feels like a mass
noun to me. Besides, "does not work on all" feels more idiomatically
correct than "does not work on every".

"All firmware" is definitely better, but you could use "all firmware
implementations" if you wanted to be crystal-clear.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


