Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NMqVI-0004wn-UI
	for mharc-grub-devel@gnu.org; Mon, 21 Dec 2009 17:13:24 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NMqVH-0004wa-EU
	for grub-devel@gnu.org; Mon, 21 Dec 2009 17:13:23 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NMqVD-0004sQ-TV
	for grub-devel@gnu.org; Mon, 21 Dec 2009 17:13:23 -0500
Received: from [199.232.76.173] (port=41109 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NMqVD-0004s8-OY
	for grub-devel@gnu.org; Mon, 21 Dec 2009 17:13:19 -0500
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:52476
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1NMqVD-0005iZ-AV
	for grub-devel@gnu.org; Mon, 21 Dec 2009 17:13:19 -0500
Received: from pinux (82-45-164-87.cable.ubr06.hari.blueyonder.co.uk
	[82.45.164.87])
	by mail.pina.cat (Postfix) with ESMTP id DBA262890654F
	for <grub-devel@gnu.org>; Mon, 21 Dec 2009 23:13:17 +0100 (CET)
Received: by pinux (Postfix, from userid 1000)
	id BDA27CB573; Mon, 21 Dec 2009 22:13:37 +0000 (GMT)
Date: Mon, 21 Dec 2009 22:13:37 +0000
From: Carles Pina i Estany <carles@pina.cat>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091221221337.GA26409@pina.cat>
References: <20091206182228.GA15091@pina.cat> <4B1D8E54.5010702@gmail.com>
	<20091221002140.GA8691@pina.cat> <4B2F6704.50107@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4B2F6704.50107@gmail.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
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
X-List-Received-Date: Mon, 21 Dec 2009 22:13:23 -0000


I've committed the patch. Notes:

On Dec/21/2009, Vladimir '??-coder/phcoder' Serbinenko wrote:
> === modified file 'commands/blocklist.c'
> --- commands/blocklist.c	2009-06-10 21:04:23 +0000
> +++ commands/blocklist.c	2009-12-21 00:09:02 +0000
> @@ -87,7 +87,7 @@ grub_cmd_blocklist (grub_command_t cmd _
>  
>    if (! file->device->disk)
>      return grub_error (GRUB_ERR_BAD_DEVICE,
> -		       "this command is available only for disk devices.");
> +		       "this command is available only for disk devices"); 
> Capitalisation and full stop

I'll talk about this in a new thread.

>    cmd = grub_register_command ("halt", grub_cmd_halt,
> -			       0, "halts the computer.  This command does not"
> +			       0, "Halts the computer.  This command does not"
>  			       " work on all firmware.");
> I would rather say "On *every* firmware."

I followed Watson suggestion


>  static const struct grub_arg_option options[] =
>    {
> -    {"file", 'f', 0, "specify filename", 0, ARG_TYPE_PATHNAME},
> +    {"file", 'f', 0, "Specify filename.", 0, ARG_TYPE_PATHNAME},
> Filename for what?

I'll add a comment when I will gettextizze it.

-- 
Carles Pina i Estany
	http://pinux.info


