Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1D4FIf-0002fF-BT
	for mharc-grub-devel@gnu.org; Thu, 24 Feb 2005 04:28:51 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1D4FIb-0002eJ-N6
	for grub-devel@gnu.org; Thu, 24 Feb 2005 04:28:46 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1D4FIZ-0002di-2n
	for grub-devel@gnu.org; Thu, 24 Feb 2005 04:28:44 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1D4FI6-000262-SU
	for grub-devel@gnu.org; Thu, 24 Feb 2005 04:28:15 -0500
Received: from [193.65.45.232] (helo=youzen.ext.b2.fi)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1D4Egt-0002UN-4A
	for grub-devel@gnu.org; Thu, 24 Feb 2005 03:49:47 -0500
Received: from cmouse (helo=localhost)
	by youzen.ext.b2.fi with local-esmtp (Exim 3.35 #1 (Debian))
	id 1D4Egn-0007WT-00
	for <grub-devel@gnu.org>; Thu, 24 Feb 2005 10:49:41 +0200
Date: Thu, 24 Feb 2005 10:49:41 +0200 (EET)
From: Aki Tossavainen <cmouse@desteem.org>
X-X-Sender: cmouse@youzen.ext.b2.fi
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <421D89FF.9010508@yahoo.fr>
Message-ID: <Pine.LNX.4.58.0502241048240.24012@youzen.ext.b2.fi>
References: <421A4CEA.5030603@yahoo.fr>
	<4ecefea8af9852b4ed0a0b046d73e9ee@penguinppc.org>
	<421D89FF.9010508@yahoo.fr>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII
Sender: Aki Tossavainen <cmouse@youzen.ext.b2.fi>
Subject: Re: [PATCH] dprintf implementation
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
X-List-Received-Date: Thu, 24 Feb 2005 09:28:46 -0000

On Thu, 24 Feb 2005, Vincent Pelletier wrote:

> Hollis Blanchard wrote:
> > Your mailer did some bad stuff to this patch again...
>
> Argh. I wonder if it is because I sign my mails...
>
> > Weren't we going to have various flags to selectively enable debug
> > messages from particular components at runtime?
>
> Iirc there were differences of point of view on that matter.
> Okuji, what do you think about that idea ?
>
> What about something like :
> GRUB> DEBUG=D_PARTMAP|D_FS
> GRUB> DEBUG_OUTPUT=D_SCREEN
> GRUB> command_to_be_watched
> file.c,line (D_PARTMAP): Partmap of type 'foo' found.
> file2.c,line (D_FS): Superblock valid, fs 'bar'.
> [...]
>
> I see those points to be done :
> - define | operator
> - name-to-value conversion for constants (case-sensitive ?)
> - value-to-name conversion for constants
>
> What about modules ? It should be good to make them able to add new
> error constants (maybe only one per module ?) that would match their own
> dprintf.
>
> Here are some prototypes as I think of them:
> char *grub_debug_constants[sizeof(grub_debug_mask)*8];
> int grub_debug_constant_request (const char *name);
>    return value : -1 = no more available bit, -2 = duplicate name,
>    otherwise 1<<value would give the position of the bit in the mask.
>    That binary shift would be done by grub_dprintf. Checks for duplicate
>    name (again, case sensitive ?).
> void grub_dprintf (int value, char *format, ...);
>    "value" would be the one returned by grub_debug_constant_request.
> void grub_debug_constant_release (int value);
>
> Vincent Pelletier
>
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

Signing emails does damage to dashes. It's because consecutive dashes are
treated as signature boundary mark. It changes ---- to - ---.

Aki Tossavainen


