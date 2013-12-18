Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VtKOL-00027T-NJ
	for mharc-grub-devel@gnu.org; Wed, 18 Dec 2013 11:54:37 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53608)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VtKOE-00022c-24
	for grub-devel@gnu.org; Wed, 18 Dec 2013 11:54:36 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VtKO7-0006ny-Pe
	for grub-devel@gnu.org; Wed, 18 Dec 2013 11:54:29 -0500
Received: from mail-qa0-f53.google.com ([209.85.216.53]:54462)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VtKO7-0006ns-Jo
	for grub-devel@gnu.org; Wed, 18 Dec 2013 11:54:23 -0500
Received: by mail-qa0-f53.google.com with SMTP id j5so600699qaq.12
	for <grub-devel@gnu.org>; Wed, 18 Dec 2013 08:54:23 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:subject:message-id:references
	:mime-version:content-type:content-disposition
	:content-transfer-encoding:in-reply-to:user-agent;
	bh=NcTK0iTfXASJLzIOxKWmoYCcYCmHrHNCQq11hsm4rXw=;
	b=TZ3r5HTbdzywPnZ2y/Zvs2Q0ljFZp9TskjPieDrmrLepX9SBp+V+QqgiGRFL5H/VqX
	7NbUr9GBJR2Wm9iDqOxRb0RYcBqiaHoUT14xSjRF6JshNV/2HfbID6XF8QjU5Ps0sD6v
	77jI+PUZo0mMwRDtIAm1RAIsoM4yU1JEXZi8onpRJrox+EDM4NRj2COw5Zpuuf3TkMUb
	IiuaO6/sr7qwNNh0gqijrCbngW31O1sIi9FXTx7rB6QmJO8vH10hER5hG3yWXuwqqnuU
	6x/jd85nzo12xnwrnwkSQofBAQ4+8ozxQaM06FXU0/ls6+UQ9RGpovpDDdg+TO/W1WXB
	010Q==
X-Gm-Message-State: ALoCoQkXReFwRzLlpyvTX40KuCPu2k2b/X6uGSRRFj3UN3xeQuMxLsWnWQW4cdtHOC/09r+4oMMS
X-Received: by 10.224.11.68 with SMTP id s4mr55851795qas.88.1387385663155;
	Wed, 18 Dec 2013 08:54:23 -0800 (PST)
Received: from rocoto.smurfnet.nu ([2001:4b98:dc0:41:216:3eff:fea7:75f3])
	by mx.google.com with ESMTPSA id d1sm1555658qai.7.2013.12.18.08.54.20
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Wed, 18 Dec 2013 08:54:21 -0800 (PST)
Date: Wed, 18 Dec 2013 17:54:39 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] add arm64 UEFI Linux loader
Message-ID: <20131218165439.GD22356@rocoto.smurfnet.nu>
References: <20131216135551.GV22356@rocoto.smurfnet.nu>
	<20131216201301.24356028@opensuse.site>
	<20131216162403.GW22356@rocoto.smurfnet.nu>
	<52AF71FB.1080700@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <52AF71FB.1080700@gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.216.53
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
X-List-Received-Date: Wed, 18 Dec 2013 16:54:36 -0000

On Mon, Dec 16, 2013 at 10:34:51PM +0100, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> > +static void
> > +get_fdt (void)
> > +{
> > +  grub_efi_configuration_table_t *tables;
> > +  unsigned int i;
> > +  int fdt_loaded;
> > +  int size;
> > +
> > +  if (!orig_fdt)
> > +    {
> > +      fdt_loaded = 0;
> > +      /* Look for FDT in UEFI config tables. */
> > +      tables = grub_efi_system_table->configuration_table;
> > +
> > +      for (i = 0; i < grub_efi_system_table->num_table_entries; i++)
> > +	if (grub_memcmp (&tables[i].vendor_guid, &fdt_guid, sizeof (fdt_guid))
> > +	    == 0)
> > +	  {
> > +	    orig_fdt = tables[i].vendor_table;
> > +	    grub_dprintf ("linux", "found registered FDT @ 0x%p\n", orig_fdt);
> > +	    break;
> > +	  }
> > +    }
> > +  else
> > +    fdt_loaded = 1;
> > +
> > +  size =
> > +    orig_fdt ? grub_fdt_get_totalsize (orig_fdt) : GRUB_FDT_EMPTY_TREE_SZ;
> > +  size += grub_strlen (linux_args) + 0x400;
> > +
> > +  grub_dprintf ("linux", "allocating %d bytes for fdt\n", size);
> > +  fdt = grub_efi_allocate_pages (0, BYTES_TO_PAGES (size));
> > +  if (!fdt)
> > +    return;
> > +
> > +  if (orig_fdt)
> > +    {
> > +      grub_memmove (fdt, orig_fdt, size);
> > +      grub_fdt_set_totalsize (fdt, size);
> > +      if (fdt_loaded)
> > +	grub_free (orig_fdt);
>
> There is a problem with this: in case of failure orig_fdt isn't
> available for next try anymore.

Right. I need to also NULL orig_fdt, will do.

> > +static grub_err_t
> > +check_kernel (struct linux_kernel_header *lh)
> > +{
> > +  if (lh->magic != GRUB_LINUX_MAGIC)
> > +    return GRUB_ERR_BAD_OS;
>
> You need grub_error here

Yes.

> > +  if ((lh->code0 & 0xffff) != 0x5A4D)
> > +    {
>
> Need a comment that it's MZ/exe header

Yes.

> > +      grub_error (GRUB_ERR_BAD_OS,
>
> Sounds like NOT_IMPLEMENTED_YET

Yes.

> > +		  N_
> > +		  ("Plain Image kernel not supported - rebuild with CONFIG_UEFI_STUB enabled.\n"));
> 
> > +      return GRUB_ERR_BAD_OS;
> You can return grub_error (....);

Yes.

> > +  dtb = grub_file_open (filename);
> > +  if (!dtb)
> > +    {
> > +      grub_error (GRUB_ERR_FILE_NOT_FOUND, N_("failed to open file"));
>
> grub_file_open already does that.

OK.

> > +  size = grub_file_size (dtb);
> > +  if (size == 0)
> > +    goto out;
> > +
>
> You propbably need some error

Actually, I'll delete that test - it's a bit arbitrary anyway.

> > +  tmp_fdt = grub_malloc (size);
> > +  if (!tmp_fdt)
> > +    goto out;
> > +
> > +  if (grub_file_read (dtb, tmp_fdt, size) != size)
> > +    {
> > +      grub_free (tmp_fdt);
>
> Where is file closed?

Added.

> > +      return NULL;
> > +    }
> > +
> > +  if (grub_fdt_check_header (tmp_fdt, size) != 0)
> > +    {
> > +      grub_free (tmp_fdt);
> ditto

Ditto.

> > +static grub_err_t
> > +grub_linux_boot (void)
> > +{
> > +  grub_efi_loaded_image_t *image;
> > +  struct linux_kernel_header *lh = kernel_mem;
> > +  struct grub_pe32_optional_header *oh;
> pe32? Not pe64?

Mmm, that's a bit unpretty.
The fields that matter for the loader do not differ, but clearly
should be pe64. Changed.

> > +  kernel_stub entry;
> > +  grub_err_t retval;
> > +
> > +  retval = finalize_params ();
> > +  if (retval != GRUB_ERR_NONE)
> > +    return retval;
> > +
> > +  /*
> > +   * Terminate command line of usurped image, to inform
> > +   * stub loader to get command line out of DT.
> > +   */
> > +  image = grub_efi_get_loaded_image (grub_efi_image_handle);
> > +  image->load_options = NULL;
> > +  image->load_options_size = 0;
> > +
> > +  oh = (void *) ((grub_addr_t) kernel_mem + sizeof ("PE\0") + lh->hdr_offset
> > +		 + sizeof (struct grub_pe32_coff_header));
> > +
> > +  entry = (void *) ((grub_addr_t) kernel_mem + oh->entry_addr);
> > +  grub_dprintf ("linux", "Entry point: %p\n", (void *) entry);
> > +  entry (grub_efi_image_handle, grub_efi_system_table);
> > +
> > +  /* When successful, not reached */
> > +  return GRUB_ERR_NONE;
> Sounds like return grub_errno; then

OK.

> > +}
> > +
> > +static grub_err_t
> > +grub_linux_unload (void)
> > +{
> > +  grub_dl_unref (my_mod);
> > +  loaded = 0;
> > +  if (initrd_mem)
> > +    grub_efi_free_pages ((grub_efi_physical_address_t) initrd_mem,
> > +			 BYTES_TO_PAGES (initrd_size));
> > +  if (kernel_mem)
> > +    grub_efi_free_pages ((grub_efi_physical_address_t) kernel_mem,
> > +			 BYTES_TO_PAGES (kernel_size));
> > +  if (fdt)
> > +    grub_efi_free_pages ((grub_efi_physical_address_t) fdt,
> > +			 BYTES_TO_PAGES (grub_fdt_get_totalsize (fdt)));
> is fdt allocate with malloc or allocate_pages?

grub_efi_allocate_pages().
Fixed in finalize_params(), thanks.

> > +  if (!loaded)
> > +    {
> > +      grub_error (GRUB_ERR_BAD_ARGUMENT,
> > +		  N_("you need to load the kernel first"));
> > +      goto fail;
> > +    }
> > +
> > +  files = grub_zalloc (argc * sizeof (files[0]));
> > +  if (!files)
> > +    goto fail;
> > +
> > +  for (i = 0; i < argc; i++)
> > +    {
> > +      grub_file_filter_disable_compression ();
> > +      files[i] = grub_file_open (argv[i]);
> > +      if (!files[i])
> > +	goto fail;
> > +      nfiles++;
> > +      size += ALIGN_UP (grub_file_size (files[i]), 4);
> > +    }
> > +
> Why don't you use methods from loader/linux.c ?

Umm, this entire function is quite embarassing - it is left around from
when I included Matthew Garrett's "linuxefi" code for understanding the
process better..
Updated set contains the much simpler one which I meant to include.
ARM* do not even support multiple initrds.

> > +  if (grub_file_read (file, kernel_mem, kernel_size)
> > +      != (grub_int64_t) kernel_size)
> > +    {
> > +      grub_error (GRUB_ERR_FILE_READ_ERROR, N_("Can't read kernel %s"),
> > +		  argv[0]);
> Please look at similar place in other architectures.

i386 looks near-identical, apart from the fact that their bzImage has
a size field which the ARM64 image does not. If you want me to change
something here, I'm afraid you will have to rub my nose in it.

/
    Leif

