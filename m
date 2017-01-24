Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cW7Ax-0005gR-Mk
	for mharc-grub-devel@gnu.org; Tue, 24 Jan 2017 14:54:43 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57450)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1cW7Av-0005fm-RD
	for grub-devel@gnu.org; Tue, 24 Jan 2017 14:54:42 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1cW7Ar-0000KE-11
	for grub-devel@gnu.org; Tue, 24 Jan 2017 14:54:41 -0500
Received: from boksu.net-space.pl ([185.15.1.105]:58359)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1cW7Aq-0000JX-Im
	for grub-devel@gnu.org; Tue, 24 Jan 2017 14:54:36 -0500
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1741322AbdAXTtz (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 24 Jan 2017 20:49:55 +0100
Date: Tue, 24 Jan 2017 20:49:55 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Matthew Garrett <mjg59@coreos.com>
Subject: Re: [PATCH] Add fwconfig command
Message-ID: <20170124194955.GA2777@router-fw-old.local.net-space.pl>
References: <20170124003226.24445-1-mjg59@coreos.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20170124003226.24445-1-mjg59@coreos.com>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 185.15.1.105
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 24 Jan 2017 19:54:42 -0000

On Mon, Jan 23, 2017 at 04:32:26PM -0800, Matthew Garrett wrote:
> Add a command to read values from the qemu fwcfg store. This allows data
> to be passed from the qemu command line to grub.
>
> Example use:
>
> echo '(hd0,1)' >rootdev
> qemu -fw_cfg opt/rootdev,file=rootdev
>
> fwconfig opt/rootdev root

I think that this should be made clear that fwconfig command should be
executed in GRUB not in shell. At least I understand it in that way.

[...]

> +static grub_err_t
> +grub_cmd_fwconfig (grub_extcmd_context_t ctxt, int argc, char **argv)
> +{
> +  grub_uint32_t i, j, value = 0;
> +  struct grub_qemu_fwcfgfile file;
> +  char fwsig[4], signature[4] = { 'Q', 'E', 'M', 'U' };
> +
> +  if (argc != 2)
> +    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("two arguments expected"));
> +
> +  /* Verify that we have meaningful hardware here */
> +  grub_outw(SIGNATURE_INDEX, SELECTOR);
> +  for (i=0; i<sizeof(fwsig); i++)
> +      fwsig[i] = grub_inb(DATA);
> +
> +  if (grub_memcmp(fwsig, signature, sizeof(signature)) != 0)
> +    return grub_error (GRUB_ERR_BAD_DEVICE, N_("invalid fwconfig hardware signature: got 0x%x%x%x%x"), fwsig[0], fwsig[1], fwsig[2], fwsig[3]);

Too long line. Could you wrap it?

> +
> +  /* Find out how many file entries we have */
> +  grub_outw(DIRECTORY_INDEX, SELECTOR);
> +  value = grub_inb(DATA) | grub_inb(DATA) << 8 | grub_inb(DATA) << 16 | grub_inb(DATA) << 24;

Ditto.

> +  value = grub_be_to_cpu32(value);
> +  /* Read the file description for each file */
> +  for (i=0; i<value; i++)
> +    {
> +      for (j=0; j<sizeof(file); j++)
> +	{
> +	  ((char *)&file)[j] = grub_inb(DATA);
> +	}
> +      /* Check whether it matches what we're looking for, and if so read the file */

Ditto.

> +      if (grub_strncmp(file.name, argv[0], sizeof(file.name)) == 0)
> +	{
> +	  grub_uint32_t filesize = grub_be_to_cpu32(file.size);
> +	  grub_uint16_t location = grub_be_to_cpu16(file.select);
> +	  char *data = grub_malloc(filesize+1);
> +
> +	  if (!data)
> +	      return grub_error (GRUB_ERR_OUT_OF_MEMORY, N_("can't allocate buffer for data"));

Ditto.

> +
> +	  grub_outw(location, SELECTOR);
> +	  for (j=0; j<filesize; j++)
> +	    {
> +	      data[j] = grub_inb(DATA);
> +	    }
> +
> +	  data[filesize] = '\0';
> +
> +	  grub_env_set (argv[1], data);
> +
> +	  grub_free(data);
> +	  return 0;
> +	}
> +    }
> +
> +  return grub_error (GRUB_ERR_FILE_NOT_FOUND, N_("couldn't find entry %s"), argv[0]);

Ditto.

Additionally, could you be more in line with GRUB2 coding style?
I know that it is not strictly defined but if you look at a few
files you will catch what I mean.

Though in general LGTM but this is not 2.02 material.
I am adding this to my radar for next release.

Daniel

