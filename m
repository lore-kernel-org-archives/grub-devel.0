Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j9BHC-000534-AM
	for mharc-grub-devel@gnu.org; Tue, 03 Mar 2020 12:24:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:36998)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1j9BH9-0004yZ-Cb
 for grub-devel@gnu.org; Tue, 03 Mar 2020 12:24:12 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1j9BH4-0002nM-Le
 for grub-devel@gnu.org; Tue, 03 Mar 2020 12:24:07 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:44956)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1j9BH4-0002mm-BG
 for grub-devel@gnu.org; Tue, 03 Mar 2020 12:24:06 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:53364 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1944699AbgCCRYD (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 3 Mar 2020 18:24:03 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 3 Mar 2020 18:23:59 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Julian Andres Klode <julian.klode@canonical.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2] smbios: Add a --linux argument to apply linux
 modalias-like filtering
Message-ID: <20200303172359.l7d6pkdoqsfnljda@tomti.i.net-space.pl>
References: <20200303145406.852454-1-julian.klode@canonical.com>
 <20200303150633.942527-1-julian.klode@canonical.com>
 <20200303164454.pvbyz5qahdue5qv4@tomti.i.net-space.pl>
 <20200303165155.7soxaybubpd2l4d3@jak-t480s>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200303165155.7soxaybubpd2l4d3@jak-t480s>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 84.10.22.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 03 Mar 2020 17:24:12 -0000

On Tue, Mar 03, 2020 at 05:51:55PM +0100, Julian Andres Klode wrote:
> On Tue, Mar 03, 2020 at 05:44:54PM +0100, Daniel Kiper wrote:
> > On Tue, Mar 03, 2020 at 04:06:34PM +0100, Julian Andres Klode wrote:
> > > @@ -261,6 +279,7 @@ grub_cmd_smbios (grub_extcmd_context_t ctxt,
> > >
> > >    const grub_uint8_t *structure;
> > >    const char *value;
> > > +  char *modified_value = NULL;
> > >    grub_int32_t option;
> > >    grub_int8_t field_type = -1;
> > >    grub_uint8_t i;
> > > @@ -334,12 +353,17 @@ grub_cmd_smbios (grub_extcmd_context_t ctxt,
> > >      return grub_error (GRUB_ERR_IO,
> > >                         N_("failed to retrieve the structure field"));
> > >
> > > +  if (state[LINUX_OPT].set)
> > > +    value = modified_value = linux_string (value);
> > > +
> > >    /* Store or print the formatted value. */
> > >    if (state[SETTER_OPT].set)
> > >      grub_env_set (state[SETTER_OPT].arg, value);
> > >    else
> > >      grub_printf ("%s\n", value);
> > >
> > > +  grub_free(modified_value);
> >
> > I am not sure why we need modified_value if you free it immediately here...
>
> Because `value` is `const char *` that might point to static buffers or
> other buffers, so we need to store this dynamically allocated string
> somewhere else we can free later.

Ahhh... Right, then Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

