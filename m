Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iPUCm-0007fg-EW
	for mharc-grub-devel@gnu.org; Tue, 29 Oct 2019 12:18:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:49890)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <phcoder@gmail.com>) id 1iPUCi-0007fU-K4
 for grub-devel@gnu.org; Tue, 29 Oct 2019 12:18:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <phcoder@gmail.com>) id 1iPUCf-0002MU-Vf
 for grub-devel@gnu.org; Tue, 29 Oct 2019 12:18:44 -0400
Received: from mail-ed1-x544.google.com ([2a00:1450:4864:20::544]:36516)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1iPUCf-0002Kw-JI
 for grub-devel@gnu.org; Tue, 29 Oct 2019 12:18:41 -0400
Received: by mail-ed1-x544.google.com with SMTP id bm15so11212317edb.3
 for <grub-devel@gnu.org>; Tue, 29 Oct 2019 09:18:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=60bxWB8ADtrIJ6ixhC34iUSYi4/SIGOdoczxTFop5KU=;
 b=uHgBAvMK+nFFU/mos17/paS1+G0lsqJkOiLazZgu7LAXl/2dSkj01KwJypL7QUSQjO
 QWDGYG0lL9wiosZwmM4SmJbNUsJ1JLJb4yFDGR2hMcZaahQuBYo7MIurzCivL23PoHlm
 Tito+QGrRaHmCWNFUKQv5lKwb636NGW6UR5iFwf4K3TZO7HfetMFZpycA83RdZCZZnvN
 PxEUpO6SfryIvAzpEYhZ6zpmsN6lvfK2MVzO5zHqaMIR1jyY7b7LbK3QhvqgLuVGrQrh
 VrwdwGJ9VMidNLL5iYPboFN9cgNfe6TakJeaWVz38j6uKQXXZq+oYDsqSOys6z4gEzPQ
 N9Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=60bxWB8ADtrIJ6ixhC34iUSYi4/SIGOdoczxTFop5KU=;
 b=bLjZaK6gVOJK8QAUOKdf5bgLuPXYEu1Ey3x4Uvhy/UkgHBjlgedQY+Qk1iqVmrHjv9
 27qy9kLUO44+9CsC72dTyjBEBYEyTOH8GmxNJv/bkHiTqJrw+lYMqIZLtmE2X0ofUtaB
 qybn9EOpGUDgGXH2YbFoezaYjhbhJI1lA4z5I6ORwWKuMKk5by2FUSMZqaxhVIYnS7qe
 Da/0JFhXnCspqNpeSLidd76LEdJBJOJ+V9U828JFD5K4v0nv5SWfCm4PendzXdfVX5Al
 87LKzfu6Bskci7R8SG3smZUxN7YZqjUjie/qS6d+EvhFbea36+Bg49gXMFKNpmUAnaCD
 tGxg==
X-Gm-Message-State: APjAAAUFwUoqeTc+pp0E0tcZoSLnHiynVR0CffzUTIv1y3OJnou/xiaM
 bNiJA1657jvqTq2t1F80YmraA0I+cepMR+Yb3MY=
X-Google-Smtp-Source: APXvYqzszYvF2IBbCKMsXd726/fYZyTIyK9+M+cNgfA5q/jhJJjw8yFzcfTBmluIZPfGNUBenW9AiQwZ/rnA81MNUEM=
X-Received: by 2002:a17:906:edd7:: with SMTP id
 sb23mr4145916ejb.168.1572365919888; 
 Tue, 29 Oct 2019 09:18:39 -0700 (PDT)
MIME-Version: 1.0
References: <20191029141612.29488-1-javierm@redhat.com>
 <20191029141612.29488-5-javierm@redhat.com>
In-Reply-To: <20191029141612.29488-5-javierm@redhat.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 29 Oct 2019 17:18:28 +0100
Message-ID: <CAEaD8JOJXWuV+bBqK+ROjyKW3q-Hdc_nGHzDEfoEjs5=pRDUNw@mail.gmail.com>
Subject: Re: [PATCH v5 4/5] normal/main: Search for specific config files for
 netboot
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>, 
 Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>
Content-Type: multipart/alternative; boundary="0000000000001ca9df05960ef848"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::544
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
X-List-Received-Date: Tue, 29 Oct 2019 16:18:47 -0000

--0000000000001ca9df05960ef848
Content-Type: text/plain; charset="UTF-8"

What is the problem with main grub.cfg just including the files based on
environment variables?

On Tue, 29 Oct 2019, 15:16 Javier Martinez Canillas, <javierm@redhat.com>
wrote:

> From: Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>
>
> This patch implements a search for a specific configuration when the config
> file is on a remoteserver. It uses the following order:
>    1) DHCP client UUID option.
>    2) MAC address (in lower case hexadecimal with dash separators);
>    3) IP (in upper case hexadecimal) or IPv6;
>    4) The original grub.cfg file.
>
> This procedure is similar to what is used by pxelinux and yaboot:
> http://www.syslinux.org/wiki/index.php/PXELINUX#config
>
> Fixes: https://bugzilla.redhat.com/show_bug.cgi?id=873406
>
> Signed-off-by: Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
>
> ---
>
> Changes in v5:
> - Don't mix varible declarations and code.
> - Don't use variable length arrays.
> - Fix coding style issues.
> - Fix function prototype.
> - Include missing <grub/net.h> header.
>
> Changes in v4: None
> Changes in v3:
> - Add Reviewed-by tag from Daniel Kiper.
>
> Changes in v2: None
>
>  grub-core/net/net.c     | 131 ++++++++++++++++++++++++++++++++++++++++
>  grub-core/normal/main.c |  19 ++++--
>  include/grub/net.h      |   2 +
>  3 files changed, 148 insertions(+), 4 deletions(-)
>
> diff --git grub-core/net/net.c grub-core/net/net.c
> index d5d726a315e..f82ac15b4ec 100644
> --- grub-core/net/net.c
> +++ grub-core/net/net.c
> @@ -1735,6 +1735,137 @@ grub_net_restore_hw (void)
>    return GRUB_ERR_NONE;
>  }
>
> +grub_err_t
> +grub_net_search_config_file (char *config)
> +{
> +  grub_size_t config_len;
> +  char *suffix;
> +
> +  auto int search_through (grub_size_t num_tries, grub_size_t slice_size);
> +  int search_through (grub_size_t num_tries, grub_size_t slice_size)
> +  {
> +    while (num_tries-- > 0)
> +      {
> +        grub_file_t file;
> +
> +        grub_dprintf ("net", "attempt to fetch config %s\n", config);
> +
> +        file = grub_file_open (config, GRUB_FILE_TYPE_CONFIG);
> +
> +        if (file)
> +          {
> +            grub_file_close (file);
> +            return 0;
> +          }
> +        else
> +          {
> +            if (grub_errno == GRUB_ERR_IO)
> +              grub_errno = GRUB_ERR_NONE;
> +          }
> +
> +        if (grub_strlen (suffix) < slice_size)
> +          break;
> +
> +        config[grub_strlen (config) - slice_size] = '\0';
> +      }
> +
> +    return 1;
> +  }
> +
> +  config_len = grub_strlen (config);
> +  config[config_len] = '-';
> +  suffix = config + config_len + 1;
> +
> +  struct grub_net_network_level_interface *inf;
> +  FOR_NET_NETWORK_LEVEL_INTERFACES (inf)
> +    {
> +      /* By the Client UUID. */
> +      char *ptr;
> +      int client_uuid_len;
> +      char *client_uuid_var;
> +      const char *client_uuid;
> +
> +      client_uuid_len = sizeof ("net_") + grub_strlen (inf->name) +
> +                        sizeof ("_clientuuid") + 1;
> +
> +      client_uuid_var = grub_zalloc (client_uuid_len);
> +      if (!client_uuid_var)
> +        return grub_errno;
> +
> +      grub_snprintf (client_uuid_var, client_uuid_len,
> +                     "net_%s_clientuuid", inf->name);
> +
> +      client_uuid = grub_env_get (client_uuid_var);
> +      grub_free (client_uuid_var);
> +
> +      if (client_uuid)
> +        {
> +          grub_strcpy (suffix, client_uuid);
> +          if (search_through (1, 0) == 0)
> +            return GRUB_ERR_NONE;
> +        }
> +
> +      /* By the MAC address. */
> +
> +      /* Add ethernet type */
> +      grub_strcpy (suffix, "01-");
> +
> +      grub_net_hwaddr_to_str (&inf->hwaddress, suffix + 3);
> +
> +      for (ptr = suffix; *ptr; ptr++)
> +        if (*ptr == ':')
> +          *ptr = '-';
> +
> +      if (search_through (1, 0) == 0)
> +        return GRUB_ERR_NONE;
> +
> +      /* By IP address */
> +
> +      switch ((&inf->address)->type)
> +        {
> +        case GRUB_NET_NETWORK_LEVEL_PROTOCOL_IPV4:
> +          {
> +            grub_uint32_t n = grub_be_to_cpu32 ((&inf->address)->ipv4);
> +
> +            grub_snprintf (suffix, GRUB_NET_MAX_STR_ADDR_LEN,
> "%02X%02X%02X%02X", \
> +                           ((n >> 24) & 0xff), ((n >> 16) & 0xff),      \
> +                           ((n >> 8) & 0xff), ((n >> 0) & 0xff));
> +
> +            if (search_through (8, 1) == 0)
> +              return GRUB_ERR_NONE;
> +            break;
> +          }
> +        case GRUB_NET_NETWORK_LEVEL_PROTOCOL_IPV6:
> +          {
> +            char buf[GRUB_NET_MAX_STR_ADDR_LEN];
> +            struct grub_net_network_level_address base;
> +            base.type = GRUB_NET_NETWORK_LEVEL_PROTOCOL_IPV6;
> +            grub_memcpy (&base.ipv6, ((&inf->address)->ipv6), 16);
> +            grub_net_addr_to_str (&base, buf);
> +
> +            for (ptr = buf; *ptr; ptr++)
> +              if (*ptr == ':')
> +                *ptr = '-';
> +
> +            grub_snprintf (suffix, GRUB_NET_MAX_STR_ADDR_LEN, "%s", buf);
> +            if (search_through (1, 0) == 0)
> +              return GRUB_ERR_NONE;
> +            break;
> +          }
> +        case GRUB_NET_NETWORK_LEVEL_PROTOCOL_DHCP_RECV:
> +          return grub_error (GRUB_ERR_BUG, "shouldn't reach here");
> +        default:
> +          return grub_error (GRUB_ERR_BUG,
> +                             "unsupported address type %d",
> (&inf->address)->type);
> +        }
> +    }
> +
> +  /* Remove the remaining minus sign at the end. */
> +  config[config_len] = '\0';
> +
> +  return GRUB_ERR_NONE;
> +}
> +
>  static struct grub_preboot *fini_hnd;
>
>  static grub_command_t cmd_addaddr, cmd_deladdr, cmd_addroute,
> cmd_delroute;
> diff --git grub-core/normal/main.c grub-core/normal/main.c
> index 1b03dfd57b9..ba579e75072 100644
> --- grub-core/normal/main.c
> +++ grub-core/normal/main.c
> @@ -18,6 +18,7 @@
>   */
>
>  #include <grub/kernel.h>
> +#include <grub/net.h>
>  #include <grub/normal.h>
>  #include <grub/dl.h>
>  #include <grub/misc.h>
> @@ -323,10 +324,20 @@ grub_cmd_normal (struct grub_command *cmd
> __attribute__ ((unused)),
>
>        prefix = grub_env_get ("prefix");
>        if (prefix)
> -       {
> -         config = grub_xasprintf ("%s/grub.cfg", prefix);
> -         if (! config)
> -           goto quit;
> +        {
> +          grub_size_t config_len;
> +
> +          config_len = grub_strlen (prefix) +
> +                       sizeof
> ("/grub.cfg-XXXXXXXX-XXXX-XXXX-XXXX-XXXXXXXXXXXX");
> +          config = grub_malloc (config_len);
> +
> +          if (!config)
> +            goto quit;
> +
> +          grub_snprintf (config, config_len, "%s/grub.cfg", prefix);
> +
> +          if (grub_strncmp (prefix + 1, "tftp", sizeof ("tftp") - 1) == 0)
> +            grub_net_search_config_file (config);
>
>           grub_enter_normal_mode (config);
>           grub_free (config);
> diff --git include/grub/net.h include/grub/net.h
> index c00b0ab117c..7ae4b6bd805 100644
> --- include/grub/net.h
> +++ include/grub/net.h
> @@ -569,6 +569,8 @@ grub_net_add_dns_server (const struct
> grub_net_network_level_address *s);
>  void
>  grub_net_remove_dns_server (const struct grub_net_network_level_address
> *s);
>
> +grub_err_t
> +grub_net_search_config_file (char *config);
>
>  extern char *grub_net_default_server;
>
> --
> 2.21.0
>
>

--0000000000001ca9df05960ef848
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">What is the problem with main grub.cfg just including the=
 files based on environment variables?</div><br><div class=3D"gmail_quote">=
<div dir=3D"ltr" class=3D"gmail_attr">On Tue, 29 Oct 2019, 15:16 Javier Mar=
tinez Canillas, &lt;<a href=3D"mailto:javierm@redhat.com">javierm@redhat.co=
m</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin=
:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">From: Paulo Flabia=
no Smorigo &lt;<a href=3D"mailto:pfsmorigo@br.ibm.com" target=3D"_blank" re=
l=3D"noreferrer">pfsmorigo@br.ibm.com</a>&gt;<br>
<br>
This patch implements a search for a specific configuration when the config=
<br>
file is on a remoteserver. It uses the following order:<br>
=C2=A0 =C2=A01) DHCP client UUID option.<br>
=C2=A0 =C2=A02) MAC address (in lower case hexadecimal with dash separators=
);<br>
=C2=A0 =C2=A03) IP (in upper case hexadecimal) or IPv6;<br>
=C2=A0 =C2=A04) The original grub.cfg file.<br>
<br>
This procedure is similar to what is used by pxelinux and yaboot:<br>
<a href=3D"http://www.syslinux.org/wiki/index.php/PXELINUX#config" rel=3D"n=
oreferrer noreferrer" target=3D"_blank">http://www.syslinux.org/wiki/index.=
php/PXELINUX#config</a><br>
<br>
Fixes: <a href=3D"https://bugzilla.redhat.com/show_bug.cgi?id=3D873406" rel=
=3D"noreferrer noreferrer" target=3D"_blank">https://bugzilla.redhat.com/sh=
ow_bug.cgi?id=3D873406</a><br>
<br>
Signed-off-by: Paulo Flabiano Smorigo &lt;<a href=3D"mailto:pfsmorigo@br.ib=
m.com" target=3D"_blank" rel=3D"noreferrer">pfsmorigo@br.ibm.com</a>&gt;<br=
>
Signed-off-by: Javier Martinez Canillas &lt;<a href=3D"mailto:javierm@redha=
t.com" target=3D"_blank" rel=3D"noreferrer">javierm@redhat.com</a>&gt;<br>
Reviewed-by: Daniel Kiper &lt;<a href=3D"mailto:daniel.kiper@oracle.com" ta=
rget=3D"_blank" rel=3D"noreferrer">daniel.kiper@oracle.com</a>&gt;<br>
<br>
---<br>
<br>
Changes in v5:<br>
- Don&#39;t mix varible declarations and code.<br>
- Don&#39;t use variable length arrays.<br>
- Fix coding style issues.<br>
- Fix function prototype.<br>
- Include missing &lt;grub/net.h&gt; header.<br>
<br>
Changes in v4: None<br>
Changes in v3:<br>
- Add Reviewed-by tag from Daniel Kiper.<br>
<br>
Changes in v2: None<br>
<br>
=C2=A0grub-core/net/net.c=C2=A0 =C2=A0 =C2=A0| 131 ++++++++++++++++++++++++=
++++++++++++++++<br>
=C2=A0grub-core/normal/main.c |=C2=A0 19 ++++--<br>
=C2=A0include/grub/net.h=C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A02 +<br>
=C2=A03 files changed, 148 insertions(+), 4 deletions(-)<br>
<br>
diff --git grub-core/net/net.c grub-core/net/net.c<br>
index d5d726a315e..f82ac15b4ec 100644<br>
--- grub-core/net/net.c<br>
+++ grub-core/net/net.c<br>
@@ -1735,6 +1735,137 @@ grub_net_restore_hw (void)<br>
=C2=A0 =C2=A0return GRUB_ERR_NONE;<br>
=C2=A0}<br>
<br>
+grub_err_t<br>
+grub_net_search_config_file (char *config)<br>
+{<br>
+=C2=A0 grub_size_t config_len;<br>
+=C2=A0 char *suffix;<br>
+<br>
+=C2=A0 auto int search_through (grub_size_t num_tries, grub_size_t slice_s=
ize);<br>
+=C2=A0 int search_through (grub_size_t num_tries, grub_size_t slice_size)<=
br>
+=C2=A0 {<br>
+=C2=A0 =C2=A0 while (num_tries-- &gt; 0)<br>
+=C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_file_t file;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_dprintf (&quot;net&quot;, &quot;attempt t=
o fetch config %s\n&quot;, config);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 file =3D grub_file_open (config, GRUB_FILE_TYP=
E_CONFIG);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (file)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_file_close (file);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return 0;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (grub_errno =3D=3D GRUB_ERR_I=
O)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_errno =3D GRUB_ERR_N=
ONE;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (grub_strlen (suffix) &lt; slice_size)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 config[grub_strlen (config) - slice_size] =3D =
&#39;\0&#39;;<br>
+=C2=A0 =C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 return 1;<br>
+=C2=A0 }<br>
+<br>
+=C2=A0 config_len =3D grub_strlen (config);<br>
+=C2=A0 config[config_len] =3D &#39;-&#39;;<br>
+=C2=A0 suffix =3D config + config_len + 1;<br>
+<br>
+=C2=A0 struct grub_net_network_level_interface *inf;<br>
+=C2=A0 FOR_NET_NETWORK_LEVEL_INTERFACES (inf)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 /* By the Client UUID. */<br>
+=C2=A0 =C2=A0 =C2=A0 char *ptr;<br>
+=C2=A0 =C2=A0 =C2=A0 int client_uuid_len;<br>
+=C2=A0 =C2=A0 =C2=A0 char *client_uuid_var;<br>
+=C2=A0 =C2=A0 =C2=A0 const char *client_uuid;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 client_uuid_len =3D sizeof (&quot;net_&quot;) + grub_=
strlen (inf-&gt;name) +<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 sizeof (&quot;_clientuuid&quot;) + 1;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 client_uuid_var =3D grub_zalloc (client_uuid_len);<br=
>
+=C2=A0 =C2=A0 =C2=A0 if (!client_uuid_var)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 return grub_errno;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 grub_snprintf (client_uuid_var, client_uuid_len,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0&quot;net_%s_clientuuid&quot;, inf-&gt;name);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 client_uuid =3D grub_env_get (client_uuid_var);<br>
+=C2=A0 =C2=A0 =C2=A0 grub_free (client_uuid_var);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 if (client_uuid)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_strcpy (suffix, client_uuid);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (search_through (1, 0) =3D=3D 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return GRUB_ERR_NONE;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 /* By the MAC address. */<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 /* Add ethernet type */<br>
+=C2=A0 =C2=A0 =C2=A0 grub_strcpy (suffix, &quot;01-&quot;);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 grub_net_hwaddr_to_str (&amp;inf-&gt;hwaddress, suffi=
x + 3);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 for (ptr =3D suffix; *ptr; ptr++)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (*ptr =3D=3D &#39;:&#39;)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 *ptr =3D &#39;-&#39;;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 if (search_through (1, 0) =3D=3D 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 return GRUB_ERR_NONE;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 /* By IP address */<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 switch ((&amp;inf-&gt;address)-&gt;type)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 case GRUB_NET_NETWORK_LEVEL_PROTOCOL_IPV4:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_uint32_t n =3D grub_be_to_c=
pu32 ((&amp;inf-&gt;address)-&gt;ipv4);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_snprintf (suffix, GRUB_NET_=
MAX_STR_ADDR_LEN, &quot;%02X%02X%02X%02X&quot;, \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0((n &gt;&gt; 24) &amp; 0xff), ((n &gt;&gt; 16) &amp=
; 0xff),=C2=A0 =C2=A0 =C2=A0 \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0((n &gt;&gt; 8) &amp; 0xff), ((n &gt;&gt; 0) &amp; =
0xff));<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (search_through (8, 1) =3D=3D=
 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return GRUB_ERR_NONE;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 case GRUB_NET_NETWORK_LEVEL_PROTOCOL_IPV6:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 char buf[GRUB_NET_MAX_STR_ADDR_L=
EN];<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 struct grub_net_network_level_ad=
dress base;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 base.type =3D GRUB_NET_NETWORK_L=
EVEL_PROTOCOL_IPV6;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_memcpy (&amp;base.ipv6, ((&=
amp;inf-&gt;address)-&gt;ipv6), 16);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_net_addr_to_str (&amp;base,=
 buf);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 for (ptr =3D buf; *ptr; ptr++)<b=
r>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (*ptr =3D=3D &#39;:&#3=
9;)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 *ptr =3D &#39;-&#3=
9;;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_snprintf (suffix, GRUB_NET_=
MAX_STR_ADDR_LEN, &quot;%s&quot;, buf);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (search_through (1, 0) =3D=3D=
 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return GRUB_ERR_NONE;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 case GRUB_NET_NETWORK_LEVEL_PROTOCOL_DHCP_RECV=
:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return grub_error (GRUB_ERR_BUG, &quot;=
shouldn&#39;t reach here&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 default:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return grub_error (GRUB_ERR_BUG,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;unsupported address type %d&quot;, (&a=
mp;inf-&gt;address)-&gt;type);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 /* Remove the remaining minus sign at the end. */<br>
+=C2=A0 config[config_len] =3D &#39;\0&#39;;<br>
+<br>
+=C2=A0 return GRUB_ERR_NONE;<br>
+}<br>
+<br>
=C2=A0static struct grub_preboot *fini_hnd;<br>
<br>
=C2=A0static grub_command_t cmd_addaddr, cmd_deladdr, cmd_addroute, cmd_del=
route;<br>
diff --git grub-core/normal/main.c grub-core/normal/main.c<br>
index 1b03dfd57b9..ba579e75072 100644<br>
--- grub-core/normal/main.c<br>
+++ grub-core/normal/main.c<br>
@@ -18,6 +18,7 @@<br>
=C2=A0 */<br>
<br>
=C2=A0#include &lt;grub/kernel.h&gt;<br>
+#include &lt;grub/net.h&gt;<br>
=C2=A0#include &lt;grub/normal.h&gt;<br>
=C2=A0#include &lt;grub/dl.h&gt;<br>
=C2=A0#include &lt;grub/misc.h&gt;<br>
@@ -323,10 +324,20 @@ grub_cmd_normal (struct grub_command *cmd __attribute=
__ ((unused)),<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0prefix =3D grub_env_get (&quot;prefix&quot;);<br=
>
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (prefix)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0config =3D grub_xasprintf (&quot;%s/grub=
.cfg&quot;, prefix);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (! config)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0goto quit;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_size_t config_len;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 config_len =3D grub_strlen (prefix) +<b=
r>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0sizeof (&quot;/grub.cfg-XXXXXXXX-XXXX-XXXX-XXXX-XXXXXXXXXXXX&quot=
;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 config =3D grub_malloc (config_len);<br=
>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!config)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 goto quit;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_snprintf (config, config_len, &quo=
t;%s/grub.cfg&quot;, prefix);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (grub_strncmp (prefix + 1, &quot;tft=
p&quot;, sizeof (&quot;tftp&quot;) - 1) =3D=3D 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_net_search_config_file (con=
fig);<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_enter_normal_mode (config);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_free (config);<br>
diff --git include/grub/net.h include/grub/net.h<br>
index c00b0ab117c..7ae4b6bd805 100644<br>
--- include/grub/net.h<br>
+++ include/grub/net.h<br>
@@ -569,6 +569,8 @@ grub_net_add_dns_server (const struct grub_net_network_=
level_address *s);<br>
=C2=A0void<br>
=C2=A0grub_net_remove_dns_server (const struct grub_net_network_level_addre=
ss *s);<br>
<br>
+grub_err_t<br>
+grub_net_search_config_file (char *config);<br>
<br>
=C2=A0extern char *grub_net_default_server;<br>
<br>
-- <br>
2.21.0<br>
<br>
</blockquote></div>

--0000000000001ca9df05960ef848--

