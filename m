Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ciEGo-0003zr-1J
	for mharc-grub-devel@gnu.org; Mon, 27 Feb 2017 00:54:50 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41594)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ciEGk-0003yG-LI
	for grub-devel@gnu.org; Mon, 27 Feb 2017 00:54:48 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ciEGh-0007Mw-IN
	for grub-devel@gnu.org; Mon, 27 Feb 2017 00:54:46 -0500
Received: from mail-lf0-x244.google.com ([2a00:1450:4010:c07::244]:34707)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1ciEGh-0007Mq-5x
	for grub-devel@gnu.org; Mon, 27 Feb 2017 00:54:43 -0500
Received: by mail-lf0-x244.google.com with SMTP id a198so2736051lfb.1
	for <grub-devel@gnu.org>; Sun, 26 Feb 2017 21:54:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:subject:from:in-reply-to:date:cc
	:content-transfer-encoding:message-id:references:to;
	bh=9PQ0BBgTxDUAIMVl1mRwyKZw6Aqug2vqp7uFLUO1eYs=;
	b=ncvoMy5twPHWjI8CCIWfUJBgcbikHIXHzGdXWWREqrUvbkbirjZNQN0szQRY32u9SU
	OKFpHYPssYiGbYG/bpoAnljJXNfk2svc8AEpk+O+vPrrvDJ2WXvRkAmSqZNaFtL2aq3K
	f73gWuPypumO6rn5JBDacZ3aMuB6OLhR+xfxByabs8//ZN8PyEc6jHK1FRs2JuaYMkGG
	1nXhnefuz3XeEpAUhj/cduH60EvutRPT6tln0d2JbvTTyS5XoxqlYQlvxxtLz6msmlrt
	632iAlIXOU/Am9ZN7DuJFrFoIAE0oERyTAXvfRt+5j4Wesjwvf8oT+7cA0VSl7xgqZO0
	kB4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:subject:from:in-reply-to:date:cc
	:content-transfer-encoding:message-id:references:to;
	bh=9PQ0BBgTxDUAIMVl1mRwyKZw6Aqug2vqp7uFLUO1eYs=;
	b=IuKTldnhCS4U7d7G+KwiC9iGwY21w3sFD68EtW1R38eZsd948DwRdasuXoahi5wCcA
	Nc1ywj/UsHF/YhE8kRja2oisPjN1tkwnOrOb7w19SvA3LBx2jKkrIrynQH5B5MrkPHYV
	zNmJK+39VQ5w75BSyjUC5Eo7CjG/LB7NVt2pHxnxI8kvClMa0DTYFWlhKCpuyMazNPKD
	seeGcjF1B8huutZzaU/d8cpeJ99mSl4C+mcDIDIN0oSnEpi6bA4mRYjmSckWBKf7poUR
	SIBitN4A0uR0LrwAGuEOBWpXGPmwQXz4US2DNh61gQeZH3qdBmKCSgbg33x/bkpru4aC
	OQAQ==
X-Gm-Message-State: AMke39mcumbuHd3sCFZyz5ibhTwTRmTGEuSW3bn8BiUQFZ5OWyYoZHFfcwGnrHtwXooQ3A==
X-Received: by 10.46.77.29 with SMTP id a29mr3236561ljb.2.1488174881450;
	Sun, 26 Feb 2017 21:54:41 -0800 (PST)
Received: from [10.33.154.190] ([185.79.100.67])
	by smtp.gmail.com with ESMTPSA id
	b72sm3651360lfb.24.2017.02.26.21.54.40
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sun, 26 Feb 2017 21:54:40 -0800 (PST)
Content-Type: multipart/alternative;
	boundary=Apple-Mail-A0FF682B-6518-4ECD-8044-76C6BE08A3A8
Mime-Version: 1.0 (1.0)
Subject: Re: [GRUB PARTUUID PATCH V3 4/5] Support both EFI and NT Disk
	Signature for passing to kernel as root=PARTUUID=$val
From: Andrei Borzenkov <arvidjaar@gmail.com>
X-Mailer: iPhone Mail (14D27)
In-Reply-To: <CAEaD8JPByPuNDNRaW-YMGGQF9_W0upCE4Uda-MeMj2GCe5wi+w@mail.gmail.com>
Date: Mon, 27 Feb 2017 08:54:38 +0300
Cc: skenton@ou.edu
Content-Transfer-Encoding: 7bit
Message-Id: <6E5F97D5-FA10-425C-B947-689F284CA19B@gmail.com>
References: <20170227002055.5829-1-nvinson234@gmail.com>
	<20170227002055.5829-5-nvinson234@gmail.com>
	<CAEaD8JPByPuNDNRaW-YMGGQF9_W0upCE4Uda-MeMj2GCe5wi+w@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::244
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
X-List-Received-Date: Mon, 27 Feb 2017 05:54:48 -0000


--Apple-Mail-A0FF682B-6518-4ECD-8044-76C6BE08A3A8
Content-Type: text/plain;
	charset=koi8-r
Content-Transfer-Encoding: quoted-printable



=EF=D4=D0=D2=C1=D7=CC=C5=CE=CF =D3 iPhone

> 27 =C6=C5=D7=D2. 2017 =C7., =D7 3:35, Vladimir 'phcoder' Serbinenko <phcod=
er@gmail.com> =CE=C1=D0=C9=D3=C1=CC(=C1):
>=20
>=20
>=20
>> On Sun, Feb 26, 2017, 16:22 Nicholas Vinson <nvinson234@gmail.com> wrote:=

>> From: Steve Kenton <address@hidden>
>=20
> Please avoid resubmitting patches made by someone else in most cases. It o=
bscures proper attribution. We can review his patch in his thread


In defense, the idea of consolidated patch series was mine, so blame me if y=
ou think it was wrong.


>>=20
>> ---
>>  grub-core/commands/probe.c | 59 ++++++++++++++++++++++++++++++++++++++++=
++++++
>>  1 file changed, 59 insertions(+)
>>=20
>> diff --git a/grub-core/commands/probe.c b/grub-core/commands/probe.c
>> index cf2793e1d..5dd1a6bc5 100644
>> --- a/grub-core/commands/probe.c
>> +++ b/grub-core/commands/probe.c
>> @@ -16,6 +16,7 @@
>>   *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
>>   */
>>=20
>> +#include <stddef.h>
>>  #include <grub/types.h>
>>  #include <grub/misc.h>
>>  #include <grub/mm.h>
>> @@ -24,6 +25,8 @@
>>  #include <grub/device.h>
>>  #include <grub/disk.h>
>>  #include <grub/partition.h>
>> +#include <grub/gpt_partition.h>
>> +#include <grub/i386/pc/boot.h>
>>  #include <grub/net.h>
>>  #include <grub/fs.h>
>>  #include <grub/file.h>
>> @@ -45,6 +48,7 @@ static const struct grub_arg_option options[] =3D
>>      {"fs",             'f', 0, N_("Determine filesystem type."), 0, 0},
>>      {"fs-uuid",                'u', 0, N_("Determine filesystem UUID."),=
 0, 0},
>>      {"label",          'l', 0, N_("Determine filesystem label."), 0, 0},=

>> +    {"partuuid",       'g', 0, N_("Determine partition GUID/UUID."), 0, 0=
}, /* GUID but Linux kernel calls it "PARTUUID" */
>>      {0, 0, 0, 0, 0, 0}
>>    };
>>=20
>> @@ -154,6 +158,61 @@ grub_cmd_probe (grub_extcmd_context_t ctxt, int argc=
, char **args)
>>        grub_device_close (dev);
>>        return GRUB_ERR_NONE;
>>      }
>> +  if (state[6].set)
>> +    {
>> +      char *partuuid =3D NULL; /* NULL to silence a spurious GCC warning=
 */
>> +      /* Nested partitions are not supported for now. */
>> +      /* Non-nested partitions must have dev->disk->partition->parent =3D=
=3D NULL */
>> +      if (dev->disk && dev->disk->partition && dev->disk->partition->par=
ent =3D=3D NULL)
>> +       {
>> +        grub_partition_t p =3D dev->disk->partition;
>> +        if (grub_strcmp (p->partmap->name, "msdos") =3D=3D 0)
>> +          {
>> +             /* little-endian 4-byte NT disk id "GUID" in the MBR */
>> +             grub_uint8_t diskid[4];
>> +            dev->disk->partition =3D p->parent;
>> +            grub_uint32_t nt_disk_sig;
>> +            err =3D grub_disk_read (dev->disk, 0, GRUB_BOOT_MACHINE_WIND=
OWS_NT_MAGIC, sizeof(diskid), diskid);
>> +            dev->disk->partition =3D p;
>> +            if (err)
>> +              return grub_errno;
>> +            /* partition numbers are one-based */
>> +            partuuid =3D grub_xasprintf ("%02x%02x%02x%02x-%02x",
>> +                                       diskid[3], diskid[2], diskid[1], d=
isk[0],
>> +                                       p->number + 1);
>> +          }
>> +        else if (grub_strcmp (p->partmap->name, "gpt") =3D=3D 0)
>> +          {
>> +            struct grub_gpt_partentry e;
>> +            dev->disk->partition =3D p->parent;
>> +            err =3D grub_disk_read (dev->disk, p->offset, p->index, size=
of e, &e);
>> +            dev->disk->partition =3D p;
>> +            if (err)
>> +              return grub_errno;
>> +
>> +            partuuid =3D grub_xasprintf ("%02x%02x%02x%02x-%02x%02x-%02x=
%02x-%02x%02x-%02x%02x%02x%02x%02x%02x",
>> +                                       e.guid[3], e.guid[2], e.guid[1], e=
.guid[0],
>> +                                       e.guid[5], e.guid[4],
>> +                                       e.guid[7], e.guid[6],
>> +                                       e.guid[8], e.guid[9],
>> +                                       e.guid[10], e.guid[11], e.guid[12=
], e.guid[13], e.guid[14], e.guid[15]);
>> +          }
>> +        else
>> +          return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET,
>> +                             N_("partition map %s does not support parti=
tion UUIDs"),
>> +                             dev->disk->partition->partmap->name);
>> +       }
>> +      else
>> +       partuuid =3D grub_strdup (""); /* a freeable empty string */
>> +
>> +      if (state[0].set)
>> +       grub_env_set (state[0].arg, partuuid);
>> +      else
>> +       grub_printf ("%s", partuuid);
>> +      grub_free (partuuid);
>> +      grub_device_close (dev);
>> +      return GRUB_ERR_NONE;
>> +    }
>>    grub_device_close (dev);
>>    return grub_error (GRUB_ERR_BAD_ARGUMENT, "unrecognised target");
>>  }
>> --
>> 2.12.0
>>=20
>>=20
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--Apple-Mail-A0FF682B-6518-4ECD-8044-76C6BE08A3A8
Content-Type: text/html;
	charset=utf-8
Content-Transfer-Encoding: quoted-printable

<html><head><meta http-equiv=3D"content-type" content=3D"text/html; charset=3D=
utf-8"></head><body dir=3D"auto"><div><br><br>=D0=9E=D1=82=D0=BF=D1=80=D0=B0=
=D0=B2=D0=BB=D0=B5=D0=BD=D0=BE =D1=81 iPhone</div><div><br>27 =D1=84=D0=B5=D0=
=B2=D1=80. 2017 =D0=B3., =D0=B2 3:35, Vladimir 'phcoder' Serbinenko &lt;<a h=
ref=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt; =D0=BD=D0=B0=D0=BF=
=D0=B8=D1=81=D0=B0=D0=BB(=D0=B0):<br><br></div><blockquote type=3D"cite"><di=
v><br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Sun, Feb 26, 2017, 1=
6:22 Nicholas Vinson &lt;<a href=3D"mailto:nvinson234@gmail.com">nvinson234@=
gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D=
"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">From: Steve K=
enton &lt;address@hidden&gt;<br class=3D"gmail_msg"></blockquote></div><div>=
Please avoid resubmitting patches made by someone else in most cases. It obs=
cures proper attribution. We can review his patch in his thread</div></div><=
/blockquote><div><br></div><div><br></div><div>In defense, the idea of conso=
lidated patch series was mine, so blame me if you think it was wrong.</div><=
div><br></div><br><blockquote type=3D"cite"><div><div class=3D"gmail_quote">=
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px=
 #ccc solid;padding-left:1ex">
<br class=3D"gmail_msg">
---<br class=3D"gmail_msg">
&nbsp;grub-core/commands/probe.c | 59 ++++++++++++++++++++++++++++++++++++++=
++++++++<br class=3D"gmail_msg">
&nbsp;1 file changed, 59 insertions(+)<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
diff --git a/grub-core/commands/probe.c b/grub-core/commands/probe.c<br clas=
s=3D"gmail_msg">
index cf2793e1d..5dd1a6bc5 100644<br class=3D"gmail_msg">
--- a/grub-core/commands/probe.c<br class=3D"gmail_msg">
+++ b/grub-core/commands/probe.c<br class=3D"gmail_msg">
@@ -16,6 +16,7 @@<br class=3D"gmail_msg">
&nbsp; *&nbsp; along with GRUB.&nbsp; If not, see &lt;<a href=3D"http://www.=
gnu.org/licenses/" rel=3D"noreferrer" class=3D"gmail_msg" target=3D"_blank">=
http://www.gnu.org/licenses/</a>&gt;.<br class=3D"gmail_msg">
&nbsp; */<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
+#include &lt;stddef.h&gt;<br class=3D"gmail_msg">
&nbsp;#include &lt;grub/types.h&gt;<br class=3D"gmail_msg">
&nbsp;#include &lt;grub/misc.h&gt;<br class=3D"gmail_msg">
&nbsp;#include &lt;grub/mm.h&gt;<br class=3D"gmail_msg">
@@ -24,6 +25,8 @@<br class=3D"gmail_msg">
&nbsp;#include &lt;grub/device.h&gt;<br class=3D"gmail_msg">
&nbsp;#include &lt;grub/disk.h&gt;<br class=3D"gmail_msg">
&nbsp;#include &lt;grub/partition.h&gt;<br class=3D"gmail_msg">
+#include &lt;grub/gpt_partition.h&gt;<br class=3D"gmail_msg">
+#include &lt;grub/i386/pc/boot.h&gt;<br class=3D"gmail_msg">
&nbsp;#include &lt;grub/net.h&gt;<br class=3D"gmail_msg">
&nbsp;#include &lt;grub/fs.h&gt;<br class=3D"gmail_msg">
&nbsp;#include &lt;grub/file.h&gt;<br class=3D"gmail_msg">
@@ -45,6 +48,7 @@ static const struct grub_arg_option options[] =3D<br class=
=3D"gmail_msg">
&nbsp; &nbsp; &nbsp;{"fs",&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;'f=
', 0, N_("Determine filesystem type."), 0, 0},<br class=3D"gmail_msg">
&nbsp; &nbsp; &nbsp;{"fs-uuid",&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nb=
sp; &nbsp; 'u', 0, N_("Determine filesystem UUID."), 0, 0},<br class=3D"gmai=
l_msg">
&nbsp; &nbsp; &nbsp;{"label",&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; 'l', 0, N_("=
Determine filesystem label."), 0, 0},<br class=3D"gmail_msg">
+&nbsp; &nbsp; {"partuuid",&nbsp; &nbsp; &nbsp; &nbsp;'g', 0, N_("Determine p=
artition GUID/UUID."), 0, 0}, /* GUID but Linux kernel calls it "PARTUUID" *=
/<br class=3D"gmail_msg">
&nbsp; &nbsp; &nbsp;{0, 0, 0, 0, 0, 0}<br class=3D"gmail_msg">
&nbsp; &nbsp;};<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
@@ -154,6 +158,61 @@ grub_cmd_probe (grub_extcmd_context_t ctxt, int argc, c=
har **args)<br class=3D"gmail_msg">
&nbsp; &nbsp; &nbsp; &nbsp;grub_device_close (dev);<br class=3D"gmail_msg">
&nbsp; &nbsp; &nbsp; &nbsp;return GRUB_ERR_NONE;<br class=3D"gmail_msg">
&nbsp; &nbsp; &nbsp;}<br class=3D"gmail_msg">
+&nbsp; if (state[6].set)<br class=3D"gmail_msg">
+&nbsp; &nbsp; {<br class=3D"gmail_msg">
+&nbsp; &nbsp; &nbsp; char *partuuid =3D NULL; /* NULL to silence a spurious=
 GCC warning */<br class=3D"gmail_msg">
+&nbsp; &nbsp; &nbsp; /* Nested partitions are not supported for now. */<br c=
lass=3D"gmail_msg">
+&nbsp; &nbsp; &nbsp; /* Non-nested partitions must have dev-&gt;disk-&gt;pa=
rtition-&gt;parent =3D=3D NULL */<br class=3D"gmail_msg">
+&nbsp; &nbsp; &nbsp; if (dev-&gt;disk &amp;&amp; dev-&gt;disk-&gt;partition=
 &amp;&amp; dev-&gt;disk-&gt;partition-&gt;parent =3D=3D NULL)<br class=3D"g=
mail_msg">
+&nbsp; &nbsp; &nbsp; &nbsp;{<br class=3D"gmail_msg">
+&nbsp; &nbsp; &nbsp; &nbsp; grub_partition_t p =3D dev-&gt;disk-&gt;partiti=
on;<br class=3D"gmail_msg">
+&nbsp; &nbsp; &nbsp; &nbsp; if (grub_strcmp (p-&gt;partmap-&gt;name, "msdos=
") =3D=3D 0)<br class=3D"gmail_msg">
+&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; {<br class=3D"gmail_msg">
+&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;/* little-endian 4-byte NT d=
isk id "GUID" in the MBR */<br class=3D"gmail_msg">
+&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;grub_uint8_t diskid[4];<br c=
lass=3D"gmail_msg">
+&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; dev-&gt;disk-&gt;partition =3D p-=
&gt;parent;<br class=3D"gmail_msg">
+&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; grub_uint32_t nt_disk_sig;<br cla=
ss=3D"gmail_msg">
+&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; err =3D grub_disk_read (dev-&gt;d=
isk, 0, GRUB_BOOT_MACHINE_WINDOWS_NT_MAGIC, sizeof(diskid), diskid);<br clas=
s=3D"gmail_msg">
+&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; dev-&gt;disk-&gt;partition =3D p;=
<br class=3D"gmail_msg">
+&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; if (err)<br class=3D"gmail_msg">
+&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; return grub_errno;<br clas=
s=3D"gmail_msg">
+&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; /* partition numbers are one-base=
d */<br class=3D"gmail_msg">
+&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; partuuid =3D grub_xasprintf ("%02=
x%02x%02x%02x-%02x",<br class=3D"gmail_msg">
+&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp=
; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;diskid[3], d=
iskid[2], diskid[1], disk[0],<br class=3D"gmail_msg">
+&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp=
; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;p-&gt;number=
 + 1);<br class=3D"gmail_msg">
+&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; }<br class=3D"gmail_msg">
+&nbsp; &nbsp; &nbsp; &nbsp; else if (grub_strcmp (p-&gt;partmap-&gt;name, "=
gpt") =3D=3D 0)<br class=3D"gmail_msg">
+&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; {<br class=3D"gmail_msg">
+&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; struct grub_gpt_partentry e;<br c=
lass=3D"gmail_msg">
+&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; dev-&gt;disk-&gt;partition =3D p-=
&gt;parent;<br class=3D"gmail_msg">
+&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; err =3D grub_disk_read (dev-&gt;d=
isk, p-&gt;offset, p-&gt;index, sizeof e, &amp;e);<br class=3D"gmail_msg">
+&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; dev-&gt;disk-&gt;partition =3D p;=
<br class=3D"gmail_msg">
+&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; if (err)<br class=3D"gmail_msg">
+&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; return grub_errno;<br clas=
s=3D"gmail_msg">
+<br class=3D"gmail_msg">
+&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; partuuid =3D grub_xasprintf ("%02=
x%02x%02x%02x-%02x%02x-%02x%02x-%02x%02x-%02x%02x%02x%02x%02x%02x",<br class=
=3D"gmail_msg">
+&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp=
; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;e.guid[3], e=
.guid[2], e.guid[1], e.guid[0],<br class=3D"gmail_msg">
+&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp=
; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;e.guid[5], e=
.guid[4],<br class=3D"gmail_msg">
+&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp=
; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;e.guid[7], e=
.guid[6],<br class=3D"gmail_msg">
+&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp=
; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;e.guid[8], e=
.guid[9],<br class=3D"gmail_msg">
+&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp=
; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;e.guid[10], e=
.guid[11], e.guid[12], e.guid[13], e.guid[14], e.guid[15]);<br class=3D"gmai=
l_msg">
+&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; }<br class=3D"gmail_msg">
+&nbsp; &nbsp; &nbsp; &nbsp; else<br class=3D"gmail_msg">
+&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; return grub_error (GRUB_ERR_NOT_IMPLEMEN=
TED_YET,<br class=3D"gmail_msg">
+&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp=
; &nbsp; &nbsp; &nbsp; &nbsp;N_("partition map %s does not support partition=
 UUIDs"),<br class=3D"gmail_msg">
+&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp=
; &nbsp; &nbsp; &nbsp; &nbsp;dev-&gt;disk-&gt;partition-&gt;partmap-&gt;name=
);<br class=3D"gmail_msg">
+&nbsp; &nbsp; &nbsp; &nbsp;}<br class=3D"gmail_msg">
+&nbsp; &nbsp; &nbsp; else<br class=3D"gmail_msg">
+&nbsp; &nbsp; &nbsp; &nbsp;partuuid =3D grub_strdup (""); /* a freeable emp=
ty string */<br class=3D"gmail_msg">
+<br class=3D"gmail_msg">
+&nbsp; &nbsp; &nbsp; if (state[0].set)<br class=3D"gmail_msg">
+&nbsp; &nbsp; &nbsp; &nbsp;grub_env_set (state[0].arg, partuuid);<br class=3D=
"gmail_msg">
+&nbsp; &nbsp; &nbsp; else<br class=3D"gmail_msg">
+&nbsp; &nbsp; &nbsp; &nbsp;grub_printf ("%s", partuuid);<br class=3D"gmail_=
msg">
+&nbsp; &nbsp; &nbsp; grub_free (partuuid);<br class=3D"gmail_msg">
+&nbsp; &nbsp; &nbsp; grub_device_close (dev);<br class=3D"gmail_msg">
+&nbsp; &nbsp; &nbsp; return GRUB_ERR_NONE;<br class=3D"gmail_msg">
+&nbsp; &nbsp; }<br class=3D"gmail_msg">
&nbsp; &nbsp;grub_device_close (dev);<br class=3D"gmail_msg">
&nbsp; &nbsp;return grub_error (GRUB_ERR_BAD_ARGUMENT, "unrecognised target"=
);<br class=3D"gmail_msg">
&nbsp;}<br class=3D"gmail_msg">
--<br class=3D"gmail_msg">
2.12.0<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
_______________________________________________<br class=3D"gmail_msg">
Grub-devel mailing list<br class=3D"gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_blank">=
Grub-devel@gnu.org</a><br class=3D"gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefer=
rer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/lis=
tinfo/grub-devel</a><br class=3D"gmail_msg">
</blockquote></div>
</div></blockquote><blockquote type=3D"cite"><div><span>____________________=
___________________________</span><br><span>Grub-devel mailing list</span><b=
r><span><a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a></span><=
br><span><a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">https=
://lists.gnu.org/mailman/listinfo/grub-devel</a></span><br></div></blockquot=
e></body></html>=

--Apple-Mail-A0FF682B-6518-4ECD-8044-76C6BE08A3A8--

