Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UNQMy-00041J-PU
	for mharc-grub-devel@gnu.org; Wed, 03 Apr 2013 12:17:04 -0400
Received: from eggs.gnu.org ([208.118.235.92]:55712)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1UNQMs-0003t4-Ir
	for grub-devel@gnu.org; Wed, 03 Apr 2013 12:17:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1UNQMo-0004XZ-Hq
	for grub-devel@gnu.org; Wed, 03 Apr 2013 12:16:58 -0400
Received: from mail-we0-x22e.google.com ([2a00:1450:400c:c03::22e]:41689)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1UNQMo-0004Wk-8o
	for grub-devel@gnu.org; Wed, 03 Apr 2013 12:16:54 -0400
Received: by mail-we0-f174.google.com with SMTP id u12so1291194wey.33
	for <grub-devel@gnu.org>; Wed, 03 Apr 2013 09:16:53 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=google.com; s=20120113;
	h=x-received:date:from:to:cc:subject:message-id:references
	:mime-version:content-type:content-disposition:in-reply-to
	:user-agent:x-gm-message-state;
	bh=mKsX0FwntQjyXEiSGa6dS34cKmBPP7whlDiez2zP8kU=;
	b=Ypk7HztcI17XNVLwil//NDMi0nHSs0pU1BO+XKxz40JjJtS1UEhPH4TK80jhbYD6FN
	8UI9LCbZbN4JJLxMjf5nUDK3YjrSq6PJ8ZUmb8CWb8xRxgnJhkuCgAsLBByHV62g1tbv
	yN5JZuXVOpXg5LQSt2f8XHM7xy/Vx/BVNSKX2WMWPDZsmfLU1hYxlkDJ9e874L6VCPyO
	FxNHND9ih3pbG+/9+Dht6IyaZw88+3K3n0kojs5s/LaW3rPL8ZwnDEO4BYHGl9syLMjF
	JNx/7eCeRvY7hfQPT/crqTl4anG1UQC+zuPfNSddlk0Uy2UyCm1b92MYQ++5t7jJDNOe
	Bf5A==
X-Received: by 10.180.91.106 with SMTP id cd10mr3816127wib.6.1365005813214;
	Wed, 03 Apr 2013 09:16:53 -0700 (PDT)
Received: from rocoto.smurfnet.nu ([2001:4b98:dc0:41:216:3eff:fea7:75f3])
	by mx.google.com with ESMTPS id bq19sm10140799wib.7.2013.04.03.09.16.51
	(version=TLSv1 cipher=RC4-SHA bits=128/128);
	Wed, 03 Apr 2013 09:16:52 -0700 (PDT)
Date: Wed, 3 Apr 2013 16:17:22 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 3/7] Initial support for U-Boot platforms
Message-ID: <20130403161722.GJ23069@rocoto.smurfnet.nu>
References: <CAF7UmSxMHnoT6fy7bMoAMxJVta=es2Ona_CfYOghncONg_dA4g@mail.gmail.com>
	<5158EC3B.8050504@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5158EC3B.8050504@gmail.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-Gm-Message-State: ALoCoQmlRQYCpyFqvSRQCqSeNpsoTFOMOyj1pliJqpUgNlJUlNvD7IOap9eOZTtIGGcjsHeni+yo
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c03::22e
Cc: phcoder@gmail.com
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 03 Apr 2013 16:17:02 -0000

On Mon, Apr 01, 2013 at 04:08:59AM +0200, Vladimir '??-coder/phcoder' Serbinenko wrote:
> On 24.03.2013 18:01, Leif Lindholm wrote:
> About memory map:
> It would make sense to put modules right before heap as module space is
> reused later as heap if this is enabled.
 
So, move stack to after heap? Sure.

> > +#define STOR_TYPE(x) ((x) & 0x0ff0)
> > +  switch (STOR_TYPE (newdev->type))
> > +    {
> > +    case DT_STOR_IDE:
> > +    case DT_STOR_SATA:
> > +      /* hd */
> > +      type = hd;
> > +      break;
> > +    case DT_STOR_MMC:
> > +    case DT_STOR_USB:
> > +      /* fd */
> > +      type = fd;
> > +      break;
> 
> Problem is that --no-floppy would skip all those devices. This is
> problem that uboot will be different from other platforms
 
Yes, sorry, I meant to get rid of that special case handling even after talking
to Colin back in November.

> > +  d = (struct ubootdisk_data *) grub_malloc (sizeof (struct ubootdisk_data));
> > +  if (!d)
> > +    return GRUB_ERR_OUT_OF_MEMORY;
> 
> Just "return grub_errno;"
> 
> > +/* Helper function for uboot_disk_open. */
> > +static struct ubootdisk_data *
> > +get_device (struct ubootdisk_data *devices, int num)
> > +{
> > +  struct ubootdisk_data *d;
> > +
> > +  for (d = devices; d && num; d = d->next, num--)
> > +    ;
> 
> Why not just use an array and either double iteration to fill it (first
> count, allocate, then fill) or double its size every time as needed
> (like x2realloc)
> 
> > +  /* Device has previously been enumerated, so this should never fail */
> > +  if ((devinfo = uboot_dev_get (d->handle)) == NULL)
> > +    goto fail;
> 
> Please put assignment before if.
> 
> > +  disk->total_sectors = GRUB_DISK_SIZE_UNKNOWN;
> 
> Is there any way to get size from uboot?

Not that I've found. As in, not that can be relied on.
 
> > +static grub_err_t
> > +uboot_disk_write (struct grub_disk *disk __attribute__ ((unused)),
> > +		  grub_disk_addr_t sector __attribute__ ((unused)),
> > +		  grub_size_t size __attribute__ ((unused)),
> > +		  const char *buf __attribute__ ((unused)))
> > +{
> > +  grub_dprintf ("ubootdisk", "attempt to write\n");
> > +  return GRUB_ERR_NOT_IMPLEMENTED_YET;
> > +}
> 
> Could you make it use grub_error ?> +grub_uint32_t
> 
> > +uboot_get_machine_type (void)
> > +{
> > +  return uboot_machine_type;
> > +}
> > +
> 
> Please use grub_ prefix for all global functions.

Will do.
 
> > +/*
> > + * grub_machine_get_bootlocation():
> > + *   Called from kern/main.c, which expects a device name (minus parentheses)
> > + *   and a filesystem path back, if any are known.
> > + *   Any returned values must be pointers to dynamically allocated strings.
> > + */
> > +void
> > +grub_machine_get_bootlocation (char **device, char **path)
> > +{
> > +  char *tmp;
> > +
> > +  tmp = uboot_env_get ("grub_bootdev");
> > +  if (tmp)
> > +    {
> > +      *device = grub_malloc (grub_strlen (tmp) + 1);
> > +      if (*device == NULL)
> > +	return;
> > +      grub_strncpy (*device, tmp, grub_strlen (tmp) + 1);
> > +    }
> > +  else
> > +    *device = NULL;
> > +
> > +  tmp = uboot_env_get ("grub_bootpath");
> > +  if (tmp)
> > +    {
> > +      *path = grub_malloc (grub_strlen (tmp) + 1);
> > +      if (*path == NULL)
> > +	return;
> > +      grub_strncpy (*path, tmp, grub_strlen (tmp) + 1);
> > +    }
> > +  else
> > +    *path = NULL;
> > +}
> 
> Why special variables for GRUB? Doesn't uboot tell where .elf was loaded
> from.
 
No, it's just an image loaded from memory as far as U-Boot is concerned.
That it might previously have been loaded from a filesystem is not kept
around anywhere. Anyway - this would only end up being used if the
embedded config failed.

> > +extern int (*uboot_syscall_ptr) (int, int *, ...);
> > +extern int uboot_syscall (int, int *, ...);
> > +extern grub_addr_t uboot_search_hint;
> 
> Please grub_ prefix
> 
> > +/*
> > + * int API_puts(const char *s)
> > + */
> > +void
> > +uboot_puts (const char *s)
> > +{
> > +  uboot_syscall (API_PUTS, NULL, s);
> > +}
> 
> Why do you need puts rather than use xputs?
 
To be honest, I don't end up calling it anywhere except for a very
early error message before the console is initialised. And that call
would likely fail.

It's provided by the API, so I implemeted the wrapper. Can drop?

> > +  grub_memset (&uboot_sys_info, 0, sizeof (uboot_sys_info));
> > +  grub_memset (&uboot_mem_info, 0, sizeof (uboot_mem_info));
> > +  uboot_sys_info.mr = uboot_mem_info;
> > +  uboot_sys_info.mr_no = sizeof (uboot_mem_info) / sizeof (struct mem_region);
> 
> How is the size of this table chosen? Shouldn't you retry the call with
> more entries if it fails?

A bit lazily ...
The API_GET_SYS_INFO call returns the number of DRAM banks in the
system into this array. I can make it dynamic, but it is always
going to be a fairly low number (not like EFI).

> > + * int API_dev_enum(struct device_info *)
> 
> > + *
> > + */
> > +int
> > +uboot_dev_enum (void)
> > +{
> > +  int max;
> > +
> > +  grub_memset (&uboot_devices, 0, sizeof (uboot_devices));
> > +  max = sizeof (uboot_devices) / sizeof (struct device_info);
> > +
> 
> Please avoid arbitrary limits. In this case it's better to export
> iterator as-is and allow all users to store the results it uses.
> Or use realloc in x2realloc algorithm
 
OK.

> > +struct device_info *
> > +uboot_dev_get (int handle)
> > +{
> > +  if (VALID_DEV (handle))
> > +    return &uboot_devices[handle];
> > +
> > +  return NULL;
> > +}
> > +
> 
> Why have handles and not just pass the structure through?
 
Originally to permit range checking. Superflouos?

> > +/* No simple platform-independent RTC access exists in U-Boot. */
> > +
> > +grub_err_t
> > +grub_get_datetime (struct grub_datetime *datetime __attribute__ ((unused)))
> > +{
> > +  return grub_error (GRUB_ERR_INVALID_COMMAND,
> > +		     "can\'t get datetime using U-Boot");
> 
> GRUB_ERR_IO, not GRUB_ERR_INVALID_COMMAND. Perhaps it would be a good
> thing to skip compiling all datetime users on uboot by defining a group
> "datetime"
 
That's certainly an option. Should I do that?

> > +void
> > +grub_halt (void)
> > +{
> > +  grub_machine_fini ();
> > +
> > +  /* Just stop here */
> > +
> 
> Doesn't uboot have a way to shutdown a machine?
 
No. It has reset, but I couldn't convince myself that was more right than
just looping..

> > +static void
> > +uboot_console_setcursor (struct grub_term_output *term
> > +			 __attribute__ ((unused)), int on
> > +			 __attribute__ ((unused)))
> > +{
> > +  grub_terminfo_setcursor (term, on);
> > +}
> 
> Just use grub_terminfo_setcursor directly
> 
> > +
> > +static grub_err_t
> > +uboot_console_init_input (struct grub_term_input *term)
> > +{
> > +  return grub_terminfo_input_init (term);
> > +}
> 
> Likewise
> 
> > +static void
> > +uboot_console_dimensions (void)
> > +{
> > +  /* Use a small console by default.  */
> > +  if (!uboot_console_terminfo_output.width)
> > +    uboot_console_terminfo_output.width = 80;
> > +  if (!uboot_console_terminfo_output.height)
> > +    uboot_console_terminfo_output.height = 24;
> > +}
> 
> 
> Does uboot interpret this consoel to the screen? You don't need to set
> 80x24 since it's already statically set to this value.
 
Yeah, I might have been cargo culting ieee1275 around this region.
All changed as suggested.

> > + */
> > +void
> > +grub_console_init_lately (void)
> > +{
> > +  const char *type;
> > +
> > +  /* See if explicitly set by U-Boot environment */
> > +  type = uboot_env_get ("grub_term");
> > +  if (!type)
> > +    type = "vt100";
> 
> Why do you go for a variable rather than adding terminfo in configfile
> if needed?
> Does uboot interpret this console or is it relayed by serial? In former
> case we probably need more appropriate console type
 
No strong reason, I suppose.
Was useful during development.
Could drop.

/
    Leif

