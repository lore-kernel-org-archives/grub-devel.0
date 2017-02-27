Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ci9IS-0001of-B2
	for mharc-grub-devel@gnu.org; Sun, 26 Feb 2017 19:36:12 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50689)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ci9IP-0001nU-IR
	for grub-devel@gnu.org; Sun, 26 Feb 2017 19:36:11 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ci9IN-0003nC-OS
	for grub-devel@gnu.org; Sun, 26 Feb 2017 19:36:09 -0500
Received: from mail-ua0-x243.google.com ([2607:f8b0:400c:c08::243]:35560)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1ci9IN-0003n7-Ii
	for grub-devel@gnu.org; Sun, 26 Feb 2017 19:36:07 -0500
Received: by mail-ua0-x243.google.com with SMTP id 40so5688328uau.2
	for <grub-devel@gnu.org>; Sun, 26 Feb 2017 16:36:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=nb2TsxsPrmkS5mq3ga/4N5jAJWvy91M8lAEfiCkTBSk=;
	b=jQlX1dQWV5GHTcuMg9M5nityORrmHwaYk/feGiaQFWNr6XgmzxthTCzYbNkkGbzXLR
	nTC6kjH2dqtcJ/HKp15lIyzvOiuKoDGkaDqx+EsXjr4w8Q6oAGgH2rZiUdvzpq8WYU3i
	eu3IChFTEscMKN0iu6eXPNEdTvWxJVAzDpOaftGNkvruh5pykpiZPXp1/g69Rja9gkza
	6US+gqH5WvnLLfpTnuD9Xgw99x/6hKYmRnNScDILF0nE+Z1jxg3PTWl6l+K+UNSx4Q14
	eSRlwj5gvKC9uRtoJJnJh4Qzoa3w7o5i5UmRkJFvrMp0bm40pksEEQsA8+tiMXdRxFru
	7lOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=nb2TsxsPrmkS5mq3ga/4N5jAJWvy91M8lAEfiCkTBSk=;
	b=MIWnzSDlaHGaeRCBPJq5zB63VkuiGK43bOIWTL1tIEVu84eTd4wF4lE6P2Jx3l/MWP
	KKzCSmZERxm6DRZ6KbiX55b1gTQhEyXXG7diRXIWjU7teLspAFThoaXFxRo8rcU4yDCh
	hF5ITD6OthX8hnlqQ6CHHqhgClcUvWovkMusAXyfjs76nt3UuHaMbwYyHttgc3tJDOxa
	sdrb2CUXJRSzvjMa5SdxchG2XSTnzE5O+CnxQshe1NAH/rpq+P6s8WAcqOMEd0xL/U0O
	hseOLH1uLDbz0cM+3eNSAlRRfo/s6iGS1uPNdg8ko62hL/tCmVShajvcvLSaBzz1yuv4
	881Q==
X-Gm-Message-State: AMke39l6IOcMLIcmRjFPSBveo0J/ln+cMFCerHMCYj+lOMFp14gOYWdlRQtqQFcA3WwB6gkAsWxpUDMCVD8xJA==
X-Received: by 10.176.22.150 with SMTP id e22mr6165456uaf.170.1488155766688;
	Sun, 26 Feb 2017 16:36:06 -0800 (PST)
MIME-Version: 1.0
References: <20170227002055.5829-1-nvinson234@gmail.com>
	<20170227002055.5829-5-nvinson234@gmail.com>
In-Reply-To: <20170227002055.5829-5-nvinson234@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 27 Feb 2017 00:35:56 +0000
Message-ID: <CAEaD8JPByPuNDNRaW-YMGGQF9_W0upCE4Uda-MeMj2GCe5wi+w@mail.gmail.com>
Subject: Re: [GRUB PARTUUID PATCH V3 4/5] Support both EFI and NT Disk
	Signature for passing to kernel as root=PARTUUID=$val
To: The development of GNU GRUB <grub-devel@gnu.org>, skenton@ou.edu
Content-Type: multipart/alternative; boundary=f403045f8492d8112e05497843cd
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c08::243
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
X-List-Received-Date: Mon, 27 Feb 2017 00:36:11 -0000

--f403045f8492d8112e05497843cd
Content-Type: text/plain; charset=UTF-8

On Sun, Feb 26, 2017, 16:22 Nicholas Vinson <nvinson234@gmail.com> wrote:

> From: Steve Kenton <address@hidden>
>
Please avoid resubmitting patches made by someone else in most cases. It
obscures proper attribution. We can review his patch in his thread

>
> ---
>  grub-core/commands/probe.c | 59
> ++++++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 59 insertions(+)
>
> diff --git a/grub-core/commands/probe.c b/grub-core/commands/probe.c
> index cf2793e1d..5dd1a6bc5 100644
> --- a/grub-core/commands/probe.c
> +++ b/grub-core/commands/probe.c
> @@ -16,6 +16,7 @@
>   *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
>   */
>
> +#include <stddef.h>
>  #include <grub/types.h>
>  #include <grub/misc.h>
>  #include <grub/mm.h>
> @@ -24,6 +25,8 @@
>  #include <grub/device.h>
>  #include <grub/disk.h>
>  #include <grub/partition.h>
> +#include <grub/gpt_partition.h>
> +#include <grub/i386/pc/boot.h>
>  #include <grub/net.h>
>  #include <grub/fs.h>
>  #include <grub/file.h>
> @@ -45,6 +48,7 @@ static const struct grub_arg_option options[] =
>      {"fs",             'f', 0, N_("Determine filesystem type."), 0, 0},
>      {"fs-uuid",                'u', 0, N_("Determine filesystem UUID."),
> 0, 0},
>      {"label",          'l', 0, N_("Determine filesystem label."), 0, 0},
> +    {"partuuid",       'g', 0, N_("Determine partition GUID/UUID."), 0,
> 0}, /* GUID but Linux kernel calls it "PARTUUID" */
>      {0, 0, 0, 0, 0, 0}
>    };
>
> @@ -154,6 +158,61 @@ grub_cmd_probe (grub_extcmd_context_t ctxt, int argc,
> char **args)
>        grub_device_close (dev);
>        return GRUB_ERR_NONE;
>      }
> +  if (state[6].set)
> +    {
> +      char *partuuid = NULL; /* NULL to silence a spurious GCC warning */
> +      /* Nested partitions are not supported for now. */
> +      /* Non-nested partitions must have dev->disk->partition->parent ==
> NULL */
> +      if (dev->disk && dev->disk->partition &&
> dev->disk->partition->parent == NULL)
> +       {
> +        grub_partition_t p = dev->disk->partition;
> +        if (grub_strcmp (p->partmap->name, "msdos") == 0)
> +          {
> +             /* little-endian 4-byte NT disk id "GUID" in the MBR */
> +             grub_uint8_t diskid[4];
> +            dev->disk->partition = p->parent;
> +            grub_uint32_t nt_disk_sig;
> +            err = grub_disk_read (dev->disk, 0,
> GRUB_BOOT_MACHINE_WINDOWS_NT_MAGIC, sizeof(diskid), diskid);
> +            dev->disk->partition = p;
> +            if (err)
> +              return grub_errno;
> +            /* partition numbers are one-based */
> +            partuuid = grub_xasprintf ("%02x%02x%02x%02x-%02x",
> +                                       diskid[3], diskid[2], diskid[1],
> disk[0],
> +                                       p->number + 1);
> +          }
> +        else if (grub_strcmp (p->partmap->name, "gpt") == 0)
> +          {
> +            struct grub_gpt_partentry e;
> +            dev->disk->partition = p->parent;
> +            err = grub_disk_read (dev->disk, p->offset, p->index, sizeof
> e, &e);
> +            dev->disk->partition = p;
> +            if (err)
> +              return grub_errno;
> +
> +            partuuid = grub_xasprintf
> ("%02x%02x%02x%02x-%02x%02x-%02x%02x-%02x%02x-%02x%02x%02x%02x%02x%02x",
> +                                       e.guid[3], e.guid[2], e.guid[1],
> e.guid[0],
> +                                       e.guid[5], e.guid[4],
> +                                       e.guid[7], e.guid[6],
> +                                       e.guid[8], e.guid[9],
> +                                       e.guid[10], e.guid[11],
> e.guid[12], e.guid[13], e.guid[14], e.guid[15]);
> +          }
> +        else
> +          return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET,
> +                             N_("partition map %s does not support
> partition UUIDs"),
> +                             dev->disk->partition->partmap->name);
> +       }
> +      else
> +       partuuid = grub_strdup (""); /* a freeable empty string */
> +
> +      if (state[0].set)
> +       grub_env_set (state[0].arg, partuuid);
> +      else
> +       grub_printf ("%s", partuuid);
> +      grub_free (partuuid);
> +      grub_device_close (dev);
> +      return GRUB_ERR_NONE;
> +    }
>    grub_device_close (dev);
>    return grub_error (GRUB_ERR_BAD_ARGUMENT, "unrecognised target");
>  }
> --
> 2.12.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--f403045f8492d8112e05497843cd
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Sun, Feb 26, 2017, 1=
6:22 Nicholas Vinson &lt;<a href=3D"mailto:nvinson234@gmail.com">nvinson234=
@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">From: St=
eve Kenton &lt;address@hidden&gt;<br class=3D"gmail_msg"></blockquote></div=
><div>Please avoid resubmitting patches made by someone else in most cases.=
 It obscures proper attribution. We can review his patch in his thread</div=
><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"marg=
in:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br class=3D"gmail_msg">
---<br class=3D"gmail_msg">
=C2=A0grub-core/commands/probe.c | 59 +++++++++++++++++++++++++++++++++++++=
+++++++++<br class=3D"gmail_msg">
=C2=A01 file changed, 59 insertions(+)<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
diff --git a/grub-core/commands/probe.c b/grub-core/commands/probe.c<br cla=
ss=3D"gmail_msg">
index cf2793e1d..5dd1a6bc5 100644<br class=3D"gmail_msg">
--- a/grub-core/commands/probe.c<br class=3D"gmail_msg">
+++ b/grub-core/commands/probe.c<br class=3D"gmail_msg">
@@ -16,6 +16,7 @@<br class=3D"gmail_msg">
=C2=A0 *=C2=A0 along with GRUB.=C2=A0 If not, see &lt;<a href=3D"http://www=
.gnu.org/licenses/" rel=3D"noreferrer" class=3D"gmail_msg" target=3D"_blank=
">http://www.gnu.org/licenses/</a>&gt;.<br class=3D"gmail_msg">
=C2=A0 */<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
+#include &lt;stddef.h&gt;<br class=3D"gmail_msg">
=C2=A0#include &lt;grub/types.h&gt;<br class=3D"gmail_msg">
=C2=A0#include &lt;grub/misc.h&gt;<br class=3D"gmail_msg">
=C2=A0#include &lt;grub/mm.h&gt;<br class=3D"gmail_msg">
@@ -24,6 +25,8 @@<br class=3D"gmail_msg">
=C2=A0#include &lt;grub/device.h&gt;<br class=3D"gmail_msg">
=C2=A0#include &lt;grub/disk.h&gt;<br class=3D"gmail_msg">
=C2=A0#include &lt;grub/partition.h&gt;<br class=3D"gmail_msg">
+#include &lt;grub/gpt_partition.h&gt;<br class=3D"gmail_msg">
+#include &lt;grub/i386/pc/boot.h&gt;<br class=3D"gmail_msg">
=C2=A0#include &lt;grub/net.h&gt;<br class=3D"gmail_msg">
=C2=A0#include &lt;grub/fs.h&gt;<br class=3D"gmail_msg">
=C2=A0#include &lt;grub/file.h&gt;<br class=3D"gmail_msg">
@@ -45,6 +48,7 @@ static const struct grub_arg_option options[] =3D<br clas=
s=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0{&quot;fs&quot;,=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0&#39;f&#39;, 0, N_(&quot;Determine filesystem type.&quot;), 0, 0}=
,<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0{&quot;fs-uuid&quot;,=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 &#39;u&#39;, 0, N_(&quot;Determine filesystem UUID.&q=
uot;), 0, 0},<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0{&quot;label&quot;,=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &=
#39;l&#39;, 0, N_(&quot;Determine filesystem label.&quot;), 0, 0},<br class=
=3D"gmail_msg">
+=C2=A0 =C2=A0 {&quot;partuuid&quot;,=C2=A0 =C2=A0 =C2=A0 =C2=A0&#39;g&#39;=
, 0, N_(&quot;Determine partition GUID/UUID.&quot;), 0, 0}, /* GUID but Lin=
ux kernel calls it &quot;PARTUUID&quot; */<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0{0, 0, 0, 0, 0, 0}<br class=3D"gmail_msg">
=C2=A0 =C2=A0};<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
@@ -154,6 +158,61 @@ grub_cmd_probe (grub_extcmd_context_t ctxt, int argc, =
char **args)<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_device_close (dev);<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0return GRUB_ERR_NONE;<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0}<br class=3D"gmail_msg">
+=C2=A0 if (state[6].set)<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 {<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 char *partuuid =3D NULL; /* NULL to silence a spuriou=
s GCC warning */<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 /* Nested partitions are not supported for now. */<br=
 class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 /* Non-nested partitions must have dev-&gt;disk-&gt;p=
artition-&gt;parent =3D=3D NULL */<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 if (dev-&gt;disk &amp;&amp; dev-&gt;disk-&gt;partitio=
n &amp;&amp; dev-&gt;disk-&gt;partition-&gt;parent =3D=3D NULL)<br class=3D=
"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_partition_t p =3D dev-&gt;disk-&gt;partit=
ion;<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (grub_strcmp (p-&gt;partmap-&gt;name, &quot=
;msdos&quot;) =3D=3D 0)<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* little-endian 4-byte NT=
 disk id &quot;GUID&quot; in the MBR */<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint8_t diskid[4];<br=
 class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 dev-&gt;disk-&gt;partition =3D p=
-&gt;parent;<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_uint32_t nt_disk_sig;<br cl=
ass=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 err =3D grub_disk_read (dev-&gt;=
disk, 0, GRUB_BOOT_MACHINE_WINDOWS_NT_MAGIC, sizeof(diskid), diskid);<br cl=
ass=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 dev-&gt;disk-&gt;partition =3D p=
;<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (err)<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return grub_errno;<br cla=
ss=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* partition numbers are one-bas=
ed */<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 partuuid =3D grub_xasprintf (&qu=
ot;%02x%02x%02x%02x-%02x&quot;,<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0diskid[3]=
, diskid[2], diskid[1], disk[0],<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0p-&gt;num=
ber + 1);<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 else if (grub_strcmp (p-&gt;partmap-&gt;name, =
&quot;gpt&quot;) =3D=3D 0)<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 struct grub_gpt_partentry e;<br =
class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 dev-&gt;disk-&gt;partition =3D p=
-&gt;parent;<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 err =3D grub_disk_read (dev-&gt;=
disk, p-&gt;offset, p-&gt;index, sizeof e, &amp;e);<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 dev-&gt;disk-&gt;partition =3D p=
;<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (err)<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return grub_errno;<br cla=
ss=3D"gmail_msg">
+<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 partuuid =3D grub_xasprintf (&qu=
ot;%02x%02x%02x%02x-%02x%02x-%02x%02x-%02x%02x-%02x%02x%02x%02x%02x%02x&quo=
t;,<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0e.guid[3]=
, e.guid[2], e.guid[1], e.guid[0],<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0e.guid[5]=
, e.guid[4],<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0e.guid[7]=
, e.guid[6],<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0e.guid[8]=
, e.guid[9],<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0e.guid[10=
], e.guid[11], e.guid[12], e.guid[13], e.guid[14], e.guid[15]);<br class=3D=
"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 else<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return grub_error (GRUB_ERR_NOT_IMPLEME=
NTED_YET,<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0N_(&quot;partition map %s does not support p=
artition UUIDs&quot;),<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dev-&gt;disk-&gt;partition-&gt;partmap-&gt;n=
ame);<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 else<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0partuuid =3D grub_strdup (&quot;&quot;); /* a f=
reeable empty string */<br class=3D"gmail_msg">
+<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 if (state[0].set)<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_env_set (state[0].arg, partuuid);<br class=
=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 else<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_printf (&quot;%s&quot;, partuuid);<br clas=
s=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 grub_free (partuuid);<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 grub_device_close (dev);<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 return GRUB_ERR_NONE;<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 }<br class=3D"gmail_msg">
=C2=A0 =C2=A0grub_device_close (dev);<br class=3D"gmail_msg">
=C2=A0 =C2=A0return grub_error (GRUB_ERR_BAD_ARGUMENT, &quot;unrecognised t=
arget&quot;);<br class=3D"gmail_msg">
=C2=A0}<br class=3D"gmail_msg">
--<br class=3D"gmail_msg">
2.12.0<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
_______________________________________________<br class=3D"gmail_msg">
Grub-devel mailing list<br class=3D"gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_blank"=
>Grub-devel@gnu.org</a><br class=3D"gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/l=
istinfo/grub-devel</a><br class=3D"gmail_msg">
</blockquote></div>

--f403045f8492d8112e05497843cd--

