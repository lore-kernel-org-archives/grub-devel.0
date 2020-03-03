Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j9AfL-00076H-8e
	for mharc-grub-devel@gnu.org; Tue, 03 Mar 2020 11:45:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:58451)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1j9AfH-0006yn-Sv
 for grub-devel@gnu.org; Tue, 03 Mar 2020 11:45:05 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1j9AfG-0007Bf-IZ
 for grub-devel@gnu.org; Tue, 03 Mar 2020 11:45:03 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:44813)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1j9AfG-0007Az-5t
 for grub-devel@gnu.org; Tue, 03 Mar 2020 11:45:02 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:53258 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1944656AbgCCQo6 (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 3 Mar 2020 17:44:58 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 3 Mar 2020 17:44:54 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Julian Andres Klode <julian.klode@canonical.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2] smbios: Add a --linux argument to apply linux
 modalias-like filtering
Message-ID: <20200303164454.pvbyz5qahdue5qv4@tomti.i.net-space.pl>
References: <20200303145406.852454-1-julian.klode@canonical.com>
 <20200303150633.942527-1-julian.klode@canonical.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200303150633.942527-1-julian.klode@canonical.com>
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
X-List-Received-Date: Tue, 03 Mar 2020 16:45:05 -0000

On Tue, Mar 03, 2020 at 04:06:34PM +0100, Julian Andres Klode wrote:
> Linux creates modalias strings by filtering out non-ASCII, space,
> and colon characters. Provide an option that does the same filtering
> so people can create a modalias string in grub, and then match their
> modalias patterns against it.
>
> Signed-off-by: Julian Andres Klode <julian.klode@canonical.com>
> ---
>  grub-core/commands/smbios.c | 24 ++++++++++++++++++++++++
>  1 file changed, 24 insertions(+)
>
> v2: Coding style, sorry about first one - got too excited about getting
> this working, I guess.

No problem, I know how it works...

> diff --git a/grub-core/commands/smbios.c b/grub-core/commands/smbios.c
> index 7a6a391fc..1a9086ddd 100644
> --- a/grub-core/commands/smbios.c
> +++ b/grub-core/commands/smbios.c
> @@ -64,6 +64,21 @@ grub_smbios_get_eps3 (void)
>    return eps;
>  }
>
> +static char *
> +linux_string (const char *value)
> +{
> +  char *out = grub_malloc( grub_strlen (value) + 1);
> +  const char *src = value;
> +  char *dst = out;
> +
> +  for (; *src; src++)
> +    if (*src > ' ' && *src < 127 && *src != ':')
> +      *dst++ = *src;
> +
> +  *dst = 0;
> +  return out;
> +}
> +
>  /*
>   * These functions convert values from the various SMBIOS structure field types
>   * into a string formatted to be returned to the user.  They expect that the
> @@ -176,6 +191,7 @@ static const struct {
>  /* List command options, with structure field getters ordered as above. */
>  #define FIRST_GETTER_OPT (3)
>  #define SETTER_OPT (FIRST_GETTER_OPT + ARRAY_SIZE(field_extractors))
> +#define LINUX_OPT (FIRST_GETTER_OPT + ARRAY_SIZE(field_extractors) + 1)
>
>  static const struct grub_arg_option options[] = {
>    {"type",       't', 0, N_("Match structures with the given type."),
> @@ -198,6 +214,8 @@ static const struct grub_arg_option options[] = {
>                           N_("offset"), ARG_TYPE_INT},
>    {"set",       '\0', 0, N_("Store the value in the given variable name."),
>                           N_("variable"), ARG_TYPE_STRING},
> +  {"linux",     '\0', 0, N_("Filter the result like linux does."),
> +                         N_("variable"), ARG_TYPE_NONE},
>    {0, 0, 0, 0, 0, 0}
>  };
>
> @@ -261,6 +279,7 @@ grub_cmd_smbios (grub_extcmd_context_t ctxt,
>
>    const grub_uint8_t *structure;
>    const char *value;
> +  char *modified_value = NULL;
>    grub_int32_t option;
>    grub_int8_t field_type = -1;
>    grub_uint8_t i;
> @@ -334,12 +353,17 @@ grub_cmd_smbios (grub_extcmd_context_t ctxt,
>      return grub_error (GRUB_ERR_IO,
>                         N_("failed to retrieve the structure field"));
>
> +  if (state[LINUX_OPT].set)
> +    value = modified_value = linux_string (value);
> +
>    /* Store or print the formatted value. */
>    if (state[SETTER_OPT].set)
>      grub_env_set (state[SETTER_OPT].arg, value);
>    else
>      grub_printf ("%s\n", value);
>
> +  grub_free(modified_value);

I am not sure why we need modified_value if you free it immediately here...

Daniel

