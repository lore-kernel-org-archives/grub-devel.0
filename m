Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1Cks9h-0003HL-NY
	for mharc-grub-devel@gnu.org; Sat, 01 Jan 2005 17:55:29 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1Cks9g-0003Go-0L
	for grub-devel@gnu.org; Sat, 01 Jan 2005 17:55:28 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1Cks9e-0003FM-Bj
	for grub-devel@gnu.org; Sat, 01 Jan 2005 17:55:27 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1Cks9e-0003Ei-0s
	for grub-devel@gnu.org; Sat, 01 Jan 2005 17:55:26 -0500
Received: from [209.86.89.61] (helo=smtpauth01.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Ckrwx-0003zZ-SK
	for grub-devel@gnu.org; Sat, 01 Jan 2005 17:42:20 -0500
Received: from [63.246.184.147] (helo=[192.168.0.3])
	by smtpauth01.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1Ckrwx-0006lp-Hf
	for grub-devel@gnu.org; Sat, 01 Jan 2005 17:42:19 -0500
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <20041203053646.GA22463@miracle>
References: <20041203053646.GA22463@miracle>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <6907960F-5C46-11D9-96F9-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Sat, 1 Jan 2005 16:42:26 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79887eaabc6bd897ed855616d7f21c937d350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.147
Subject: Re: [ppc patch] grub-mkimage and module loading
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
X-List-Received-Date: Sat, 01 Jan 2005 22:55:28 -0000

On Dec 2, 2004, at 11:36 PM, Hollis Blanchard wrote:
>
> I'm firmly convinced that grub_load_modules(), currently in 
> kern/main.c,
> will need to be changed to a more generic interface. For example, each
> arch could provide its own grub_module_start() and grub_module_end()
> functions. It is no longer a valid assumption that the modules begin
> immediately after grub_end_addr in memory. But for now I will leave 
> that
> to someone (Marco?) doing the real module loading; grub-mkimage just
> needs to get it into memory (which I've verified it does).

On PPC, it is difficult to inform runtime grub of its modules that were 
added post-compile. There are two pieces of module information we need 
at runtime: the address and the length of the modules.

x86 grub uses a binary format so grub_total_module_size can be placed 
at a known location at compile time, to be overwritten at install time. 
The address is known because the modules are appended directly after 
the executable.

PPC grub is an ELF executable. That makes it very difficult to 
overwrite a variable at install time, as the variable lives in a 
section at some offset inside the file. We can use a constant location 
for the module base address, but we still need to communicate the 
module size somehow. Here are some options:

1) create a very small special-purpose section (e.g. ".moduleinfo") to 
hold the address and size of the post-compile modules. Cons: would 
require more ELF header parsing in grub-mkimage; wouldn't work if we 
need to go XCOFF or binary on Old World Macintosh (we might need to, 
due to firmware limitations).
1.5) a variation of 1), embed the information inside a normal section 
like .text. That might be easier to work with when using non-ELF 
formats.
2) Store the number of modules in memory just before the first 
grub_module_header. This is very simple, and I have implemented a 
working example already:
3) Run the object through ld several times (used in Linux to get the 
ramdisk location). This would require running ld at install time 
though, and I believe we don't want to require users have a toolchain 
present.

#define MODULE_BASE 0x00300000 /* where grub-mkimage puts them */
void
grub_load_modules (void)
{
   struct grub_modules {
     int num_modules;
     struct grub_module_header first_header;
   } *module_base = (struct grub_modules *) MODULE_BASE;
   struct grub_module_header *header = &module_base->first_header;
   int i;

   for (i = 0; i < module_base->num_modules; i++)
     {
       if (! grub_dl_load_core ((char *) header + header->offset,
                                (header->size - header->offset)))
         grub_fatal ("%s", grub_errmsg);
       header = (struct grub_module_header *) ((char *) header + 
header->size);
     }
}

I am in favor of option 2. This approach could also be used for the 
i386 port, but I guess there are other reasons we need to overwrite 
fixed-location variables there, so maybe it wouldn't simplify much. 
(I'm looking at the VARIABLE() macros in kern/i386/pc/startup.S) So it 
would also be easy to move the existing grub_load_modules() into 
arch-specific code, and use something like the above function for the 
PPC port.

Comments?

-Hollis



