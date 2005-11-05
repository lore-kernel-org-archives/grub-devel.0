Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EYWLy-0006WB-0K
	for mharc-grub-devel@gnu.org; Sat, 05 Nov 2005 17:17:38 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EYWLw-0006W5-LM
	for grub-devel@gnu.org; Sat, 05 Nov 2005 17:17:36 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EYWLw-0006Vt-3H
	for grub-devel@gnu.org; Sat, 05 Nov 2005 17:17:36 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EYWLw-0006Vq-1H
	for grub-devel@gnu.org; Sat, 05 Nov 2005 17:17:36 -0500
Received: from [209.86.89.67] (helo=smtpauth07.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EYWLv-00073c-U6
	for grub-devel@gnu.org; Sat, 05 Nov 2005 17:17:36 -0500
Received: from [63.246.184.80] (helo=[192.168.0.101])
	by smtpauth07.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1EYWLv-00072R-Eh
	for grub-devel@gnu.org; Sat, 05 Nov 2005 17:17:35 -0500
Mime-Version: 1.0 (Apple Message framework v623)
In-Reply-To: <436CBF00.1060304@yahoo.fr>
References: <436CBF00.1060304@yahoo.fr>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <f882b9bf75de880bc6e8e6c7897205c1@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Sat, 5 Nov 2005 16:17:33 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.623)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec795cdeac500fe187f1933407d2849548b0350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: Re: play.c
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
X-List-Received-Date: Sat, 05 Nov 2005 22:17:36 -0000

On Nov 5, 2005, at 8:17 AM, Vincent Pelletier wrote:
>
> Here is the play command, along with some songs.

Can you describe how the PIT is related to the speaker? I'm wondering 
if this code could mostly work on PPC platforms that have PC-like 
peripherals.

> --- /dev/null	1 Jan 1970 00:00:00 -0000
> +++ commands/i386/pc/play.c	5 Nov 2005 14:06:00 -0000
> @@ -0,0 +1,248 @@
...
> +/* Lots of this file is borowed from GNU/Hurd generic-speaker driver 
> */

"borrowed"

> +/* Read a byte from a port.  */
> +static inline unsigned char
> +inb (unsigned short port)
> +{
> +  unsigned char value;
> +
> +  asm volatile ("inb    %w1, %0" : "=a" (value) : "Nd" (port));
> +  asm volatile ("outb   %%al, $0x80" : : );
> +
> +  return value;
> +}

What is the purpose of outb to 0x80?

Please combine these into a single asm statement. The compiler can and 
will put code in between these statements...

> +/* Write a byte to a port.  */
> +static inline void
> +outb (unsigned short port, unsigned char value)
> +{
> +  asm volatile ("outb   %b0, %w1" : : "a" (value), "Nd" (port));
> +  asm volatile ("outb   %%al, $0x80" : : );
> +}

Again, combine the asm statements please.

If this code could be usable on other architectures, we will need to 
move inb/outb into architecture-specific code. That's probably not a 
bad idea anyways...

> +static void
> +beep_off (void)
> +{
> +  unsigned char status;
> +
> +  status = inb (SPEAKER) & ~(SPEAKER_TMR2 | SPEAKER_DATA);
> +  outb (SPEAKER, status);
> +}

A minor issue, but this code makes more sense to me:
	status = inb (SPEAKER);
	outb (SPEAKER, status & ~(SPEAKER_TMR2 | SPEAKER_DATA));

> +static grub_err_t
> +grub_cmd_play (struct grub_arg_list *state __attribute__ ((unused)),
> +	      int argc, char **args)
> +{
> +  grub_file_t file;
> +  struct note buf;
> +  int tempo;
> +  unsigned int to;
> +
> +  if (argc != 1)
> +    return grub_error (GRUB_ERR_BAD_ARGUMENT, "file name required");
> +
> +  file = grub_file_open (args[0]);
> +  if (! file)
> +    return 0;
> +
> +  if (grub_file_read (file, (void *) &tempo, sizeof(tempo)) != 
> sizeof(tempo))
> +    return 0;

Shouldn't these error conditions return non-0 error codes?

> +  grub_printf ("Now playing %s...\n", args[0]);

Probably not needed.

> +  grub_dprintf ("play","tempo = %d\n", tempo);
> +
> +  while (grub_file_read (file, (void *) &buf, sizeof(struct note)) == 
> sizeof(struct note) &&
> +         buf.pitch != T_FINE &&
> +         grub_checkkey () == -1)
> +    {
> +
> +      grub_dprintf ("play","pitch = %d, duration = %d\n", buf.pitch, 
> buf.duration);
> +
> +      switch (buf.pitch)
> +        {
> +          case T_REST:
> +            beep_off ();
> +            break;
> +
> +          default:
> +            beep_on (buf.pitch);
> +            break;
> +        }
> +
> +      to = grub_get_rtc () + 120*buf.duration/tempo;
> +      while ((unsigned int) grub_get_rtc () <= to && grub_checkkey () 
> == -1)

I would add some parentheses. Also, I would prefer "grub_checkkey () < 
0", because on i386 that is a BIOS call, and who knows if all BIOS 
return exactly -1...

> +    	;
> +    }
> +
> +  beep_off ();
> +
> +  grub_printf ("Done\n");

Again, a little too verbose.

> +  grub_file_close (file);
> +
> +  while (grub_checkkey () != -1)

Same comment as above.

> +    grub_getkey ();
> +
> +  return 0;
> +}

Also, did you have some tool for creating those song files?

I would expect it's not entirely legal to ship versions of copyrighted 
songs.

-Hollis



