Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CBOiC-0001re-Ve
	for mharc-grub-devel@gnu.org; Sat, 25 Sep 2004 22:24:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CBOiC-0001rV-2c
	for grub-devel@gnu.org; Sat, 25 Sep 2004 22:24:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CBOiA-0001qI-Cn
	for grub-devel@gnu.org; Sat, 25 Sep 2004 22:24:27 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CBOiA-0001pG-5p
	for grub-devel@gnu.org; Sat, 25 Sep 2004 22:24:26 -0400
Received: from [207.217.120.228] (helo=mynah.mail.pas.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CBObQ-0006Xl-3C
	for grub-devel@gnu.org; Sat, 25 Sep 2004 22:17:28 -0400
Received: from bi01p1.co.us.ibm.com ([32.97.110.142] helo=[10.0.0.2])
	by mynah.mail.pas.earthlink.net with asmtp (Exim 4.34)
	id 1CBObO-00071H-5X
	for grub-devel@gnu.org; Sat, 25 Sep 2004 19:17:26 -0700
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <EC0C498B-0727-11D9-9BF3-000A95A0560C@penguinppc.org>
References: <EC0C498B-0727-11D9-9BF3-000A95A0560C@penguinppc.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <327A074D-0F62-11D9-B5E6-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Sat, 25 Sep 2004 21:17:21 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec791ed476a5906efe8bf3953de1c54e4c47350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 32.97.110.142
Subject: Re: [ppc patch] claim/release prototypes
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
X-List-Received-Date: Sun, 26 Sep 2004 02:24:28 -0000

Marco, do you have an objection to this patch?

On Sep 15, 2004, at 10:00 AM, Hollis Blanchard wrote:

> I noticed that all the callers of grub_ieee1275_claim/release had to 
> unnaturally cast arguments to void *. The arguments in fact are not 
> void *; they are addresses.
>
> 2004-09-15	Hollis Blanchard	<hollis@penguinppc.org>
>
> 	* boot/powerpc/ieee1275/ieee1275.c (grub_ieee1275_claim): change void 
> *
> 	arguments to grub_addr_t.
> 	All callers updated.
> 	Also make the `result' argument optional.
> 	(grub_ieee1275_release): change void * arguments to grub_addr_t.
> 	All callers updated.
>
> -Hollis
>
> Index: boot/powerpc/ieee1275/ieee1275.c
> ===================================================================
> RCS file: /cvsroot/grub/grub2/boot/powerpc/ieee1275/ieee1275.c,v
> retrieving revision 1.3
> diff -u -r1.3 ieee1275.c
> --- boot/powerpc/ieee1275/ieee1275.c    27 Jul 2004 17:47:37 -0000     
>  1.3
> +++ boot/powerpc/ieee1275/ieee1275.c    13 Sep 2004 02:54:59 -0000
> @@ -397,39 +412,42 @@
>  }
>
>  int
> -grub_ieee1275_claim (void *p, grub_size_t size,
> -                    unsigned int align, void **result)
> +grub_ieee1275_claim (grub_addr_t addr, grub_size_t size, unsigned int 
> align,
> +                    grub_addr_t *result)
>  {
>    struct claim_args {
>      struct grub_ieee1275_common_hdr common;
> -    void *p;
> +    grub_addr_t addr;
>      grub_size_t size;
>      unsigned int align;
> -    void *addr;
> +    grub_addr_t base;
>    } args;
>
>    INIT_IEEE1275_COMMON (&args.common, "claim", 3, 1);
> -  args.p = p;
> +  args.addr = addr;
>    args.size = size;
>    args.align = align;
>
>    if (IEEE1275_CALL_ENTRY_FN (&args) == -1)
>      return -1;
> -  *result = args.addr;
> +
> +  if (result)
> +    *result = args.base;
> +
>    return 0;
>  }
>
>  int
> -grub_ieee1275_release (void *p, grub_size_t size)
> +grub_ieee1275_release (grub_addr_t addr, grub_size_t size)
>  {
>   struct release_args {
>      struct grub_ieee1275_common_hdr common;
> -    void *p;
> +    grub_addr_t addr;
>      grub_size_t size;
>   } args;
>
>    INIT_IEEE1275_COMMON (&args.common, "release", 2, 0);
> -  args.p = p;
> +  args.addr = addr;
>    args.size = size;
>
>    if (IEEE1275_CALL_ENTRY_FN (&args) == -1)
> Index: loader/powerpc/ieee1275/linux.c
> ===================================================================
> RCS file: /cvsroot/grub/grub2/loader/powerpc/ieee1275/linux.c,v
> retrieving revision 1.2
> diff -u -r1.2 linux.c
> --- loader/powerpc/ieee1275/linux.c     2 Aug 2004 10:28:11 -0000      
>  1.2
> +++ loader/powerpc/ieee1275/linux.c     15 Sep 2004 14:42:51 -0000
> @@ -76,7 +76,7 @@
>    grub_free (linux_args);
>    linux_args = 0;
>
> -  if (linux_addr && grub_ieee1275_release ((void *) linux_addr, 
> linux_size))
> +  if (linux_addr && grub_ieee1275_release (linux_addr, linux_size))
>      return grub_error (GRUB_ERR_OUT_OF_MEMORY, "Can not release 
> memory");
>
>    linux_addr = 0;
> @@ -188,7 +188,7 @@
>    /* Reserve memory for the kernel.  */
>    linux_size += 0x100000;
>
> -  if (grub_ieee1275_claim ((void *) entry, linux_size, 0, (void *) 
> &linux_addr) == -1)
> +  if (grub_ieee1275_claim (entry, linux_size, 0, &linux_addr) == -1)
>      {
>        grub_error (GRUB_ERR_OUT_OF_MEMORY, "Can not claim memory");
>        goto fail;
> Index: kern/powerpc/ieee1275/init.c
> ===================================================================
> RCS file: /cvsroot/grub/grub2/kern/powerpc/ieee1275/init.c,v
> retrieving revision 1.5
> diff -u -r1.5 init.c
> --- kern/powerpc/ieee1275/init.c        14 Sep 2004 21:21:12 -0000     
>  1.5
> +++ kern/powerpc/ieee1275/init.c        15 Sep 2004 14:44:35 -0000
> @@ -49,9 +49,7 @@
>  void
>  grub_machine_init (void)
>  {
> -  void *mem;
> -
> -  if (grub_ieee1275_claim ((void *) 0x300000, 0x150000, 0, &mem) == 
> -1)
> +  if (grub_ieee1275_claim (0x300000, 0x150000, 0, 0) == -1)
>      abort (); /* Damn, we are in trouble!  */
>
>    /* The memory allocations were copied from yaboot.  */
> Index: include/grub/powerpc/ieee1275/ieee1275.h
> ===================================================================
> RCS file: 
> /cvsroot/grub/grub2/include/grub/powerpc/ieee1275/ieee1275.h,v
> retrieving revision 1.4
> diff -u -r1.4 ieee1275.h
> --- include/grub/powerpc/ieee1275/ieee1275.h    14 Sep 2004 08:56:51 
> -0000     1.4
> +++ include/grub/powerpc/ieee1275/ieee1275.h    15 Sep 2004 14:44:35 
> -0000
> @@ -83,9 +83,9 @@
>  int EXPORT_FUNC(grub_ieee1275_open) (char *node,
>                                      grub_ieee1275_ihandle_t *result);
>  int EXPORT_FUNC(grub_ieee1275_close) (grub_ieee1275_ihandle_t 
> ihandle);
> -int EXPORT_FUNC(grub_ieee1275_claim) (void *p, grub_size_t size, 
> unsigned int align,
> -                                     void **result);
> -int EXPORT_FUNC(grub_ieee1275_release) (void *p, grub_size_t size);
> +int EXPORT_FUNC(grub_ieee1275_claim) (grub_addr_t addr, grub_size_t 
> size,
> +                                     unsigned int align, grub_addr_t 
> *result);
> +int EXPORT_FUNC(grub_ieee1275_release) (grub_addr_t addr, grub_size_t 
> size);
>  int EXPORT_FUNC(grub_ieee1275_set_property) (grub_ieee1275_phandle_t 
> phandle,
>                                              const char *propname, 
> void *buf,
>                                              grub_size_t size,
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



