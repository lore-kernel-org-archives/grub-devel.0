Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZwIMW-0004iY-PO
	for mharc-grub-devel@gnu.org; Tue, 10 Nov 2015 18:30:04 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49292)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZwIMT-0004hH-5O
	for grub-devel@gnu.org; Tue, 10 Nov 2015 18:30:02 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZwIMR-0005Z7-L3
	for grub-devel@gnu.org; Tue, 10 Nov 2015 18:30:01 -0500
Received: from mail-wm0-x231.google.com ([2a00:1450:400c:c09::231]:34888)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZwIMR-0005Yn-CT
	for grub-devel@gnu.org; Tue, 10 Nov 2015 18:29:59 -0500
Received: by wmdw130 with SMTP id w130so92353978wmd.0
	for <grub-devel@gnu.org>; Tue, 10 Nov 2015 15:29:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=Zm9H3BIRWwVxxa43nCObhbHrwm8U8eHx+PWdFZeZh5o=;
	b=DpYy3bMypmJqaj1Ka4Zrz1ZcE0z8OAzcqktwMiPw5QKmNkHC4IliD+rClINQ/UGMTP
	Sk1qpXA+kQNGxP10YvkaHe2IxHBW3VJ6lMXWKcCoQm09l/CZQyK/iHYBKDrcDgBmR71h
	Jo0NNMv3uN8JBwJg8+me8abuH9XRQ4Sl8KwRiYPyFi77ywMYpesglYckgNz0Rf86Ftsp
	2/5bGxxNpb1b8249JimOAyk/B42wVT3BGe+dCUYq37u3/Wdl/kjr3y/nShAutxw1mNA4
	GZvBZ4FsPQQbPxY4c6WHYmHUwzE/cvvybRfr96tSthBfiuYsP59+7RlIAxMA/1j45P0c
	jDgw==
MIME-Version: 1.0
X-Received: by 10.194.22.40 with SMTP id a8mr6442475wjf.109.1447198198189;
	Tue, 10 Nov 2015 15:29:58 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Tue, 10 Nov 2015 15:29:57 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Tue, 10 Nov 2015 15:29:57 -0800 (PST)
In-Reply-To: <1447196951-7719-1-git-send-email-pfsmorigo@linux.vnet.ibm.com>
References: <1447196951-7719-1-git-send-email-pfsmorigo@linux.vnet.ibm.com>
Date: Wed, 11 Nov 2015 00:29:57 +0100
Message-ID: <CAEaD8JOcBDtf0kOvL6dBW_iaezmW2etWZHmDWt_AqWFfWLTxgg@mail.gmail.com>
Subject: Re: [PATCH v3] ofdisk: add sas disks to the device list
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7b5d57c085d2020524381659
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c09::231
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
X-List-Received-Date: Tue, 10 Nov 2015 23:30:02 -0000

--047d7b5d57c085d2020524381659
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le 11 nov. 2015 12:09 AM, "Paulo Flabiano Smorigo" <
pfsmorigo@linux.vnet.ibm.com> a =C3=A9crit :
>
> Same patch with the fixes.
>
> ---
>  grub-core/disk/ieee1275/ofdisk.c | 77
++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 77 insertions(+)
>
> diff --git a/grub-core/disk/ieee1275/ofdisk.c
b/grub-core/disk/ieee1275/ofdisk.c
> index 297f058..8caca16 100644
> --- a/grub-core/disk/ieee1275/ofdisk.c
> +++ b/grub-core/disk/ieee1275/ofdisk.c
> @@ -260,6 +260,83 @@ dev_iterate (const struct grub_ieee1275_devalias
*alias)
>        grub_free (buf);
>        return;
>      }
> +  else if (grub_strcmp (alias->type, "sas_ioa") =3D=3D 0)
> +    {
> +      /* The method returns the number of disks and a table where
> +       * each ID is 64-bit long. Example of sas paths:
> +       *  /pci@80000002000001f/pci1014,034A@0/sas/disk@c05db70800
> +       *  /pci@80000002000001f/pci1014,034A@0/sas/disk@a05db70800
> +       *  /pci@80000002000001f/pci1014,034A@0/sas/disk@805db70800 */
> +
> +      struct sas_children
> +        {
> +          struct grub_ieee1275_common_hdr common;
> +          grub_ieee1275_cell_t method;
> +          grub_ieee1275_cell_t ihandle;
> +          grub_ieee1275_cell_t max;
> +          grub_ieee1275_cell_t table;
> +          grub_ieee1275_cell_t catch_result;
> +          grub_ieee1275_cell_t nentries;
> +        }
> +      args;
> +      char *buf, *bufptr, *table;
> +      unsigned i;
> +      grub_uint16_t table_size;
> +      grub_ieee1275_ihandle_t ihandle;
> +
> +      buf =3D grub_malloc (grub_strlen (alias->path)
> +                         + sizeof ("/disk@7766554433221100"));
> +      if (!buf)
> +        return;
> +
> +      /* Power machines documentation specify 672 as maximum SAS disks i=
n
> +         one system. Using a slightly larger value to be safe. */
> +      table_size =3D 768;
> +      table =3D grub_malloc (table_size * sizeof (grub_uint64_t));
> +
> +      if (!table)
> +        {
> +          grub_free (buf);
> +          return;
> +        }
> +
> +      bufptr =3D grub_stpcpy (buf, alias->path);
> +
> +      if (grub_ieee1275_open (alias->path, &ihandle))
> +        {
> +          grub_free (buf);
> +          grub_free (table);
> +          return;
> +        }
> +
> +      INIT_IEEE1275_COMMON (&args.common, "call-method", 4, 2);
> +      args.method =3D (grub_ieee1275_cell_t) "get-sas-children";
> +      args.ihandle =3D ihandle;
> +      args.max =3D table_size;
> +      args.table =3D (grub_ieee1275_cell_t) table;
> +      args.catch_result =3D 0;
> +      args.nentries =3D 0;
> +
> +      if (IEEE1275_CALL_ENTRY_FN (&args) =3D=3D -1)
> +        {
> +          grub_ieee1275_close (ihandle);
> +          grub_free (table);
> +          grub_free (buf);
> +          return;
> +        }
> +
> +      grub_uint64_t *ptr;
> +      for (i =3D 0; i < args.nentries; i++)
> +        {
> +          ptr =3D (grub_uint64_t *) (table + sizeof (grub_uint64_t) * i)=
;
> +          grub_snprintf (bufptr, 64, "/disk@%" PRIxGRUB_UINT64_T, *ptr);
64 still doesn't match hour many extra bytes you have allocated
> +          dev_iterate_real (buf, buf);
> +        }
> +
> +      grub_ieee1275_close (ihandle);
> +      grub_free (table);
> +      grub_free (buf);
> +    }
>
>    if (!grub_ieee1275_test_flag
(GRUB_IEEE1275_FLAG_NO_TREE_SCANNING_FOR_DISKS)
>        && grub_strcmp (alias->type, "block") =3D=3D 0)
> --
> 2.1.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--047d7b5d57c085d2020524381659
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr"><br>
Le=C2=A011 nov. 2015 12:09 AM, &quot;Paulo Flabiano Smorigo&quot; &lt;<a hr=
ef=3D"mailto:pfsmorigo@linux.vnet.ibm.com">pfsmorigo@linux.vnet.ibm.com</a>=
&gt; a =C3=A9crit=C2=A0:<br>
&gt;<br>
&gt; Same patch with the fixes.<br>
&gt;<br>
&gt; ---<br>
&gt; =C2=A0grub-core/disk/ieee1275/ofdisk.c | 77 ++++++++++++++++++++++++++=
++++++++++++++<br>
&gt; =C2=A01 file changed, 77 insertions(+)<br>
&gt;<br>
&gt; diff --git a/grub-core/disk/ieee1275/ofdisk.c b/grub-core/disk/ieee127=
5/ofdisk.c<br>
&gt; index 297f058..8caca16 100644<br>
&gt; --- a/grub-core/disk/ieee1275/ofdisk.c<br>
&gt; +++ b/grub-core/disk/ieee1275/ofdisk.c<br>
&gt; @@ -260,6 +260,83 @@ dev_iterate (const struct grub_ieee1275_devalias =
*alias)<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free (buf);<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0return;<br>
&gt; =C2=A0 =C2=A0 =C2=A0}<br>
&gt; +=C2=A0 else if (grub_strcmp (alias-&gt;type, &quot;sas_ioa&quot;) =3D=
=3D 0)<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 /* The method returns the number of disks and a =
table where<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0* each ID is 64-bit long. Example of sas p=
aths:<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0*=C2=A0 /pci@80000002000001f/pci1014,034A@=
0/sas/disk@c05db70800<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0*=C2=A0 /pci@80000002000001f/pci1014,034A@=
0/sas/disk@a05db70800<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0*=C2=A0 /pci@80000002000001f/pci1014,034A@=
0/sas/disk@805db70800 */<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 struct sas_children<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 struct grub_ieee1275_common_hdr co=
mmon;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_ieee1275_cell_t method;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_ieee1275_cell_t ihandle;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_ieee1275_cell_t max;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_ieee1275_cell_t table;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_ieee1275_cell_t catch_result;=
<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_ieee1275_cell_t nentries;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 args;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 char *buf, *bufptr, *table;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 unsigned i;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_uint16_t table_size;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_ieee1275_ihandle_t ihandle;<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 buf =3D grub_malloc (grub_strlen (alias-&gt;path=
)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0+ sizeof (&quot;/disk@7766554433221100&quot;));<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (!buf)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 return;<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 /* Power machines documentation specify 672 as m=
aximum SAS disks in<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0one system. Using a slightly larger=
 value to be safe. */<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 table_size =3D 768;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 table =3D grub_malloc (table_size * sizeof (grub=
_uint64_t));<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (!table)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_free (buf);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 bufptr =3D grub_stpcpy (buf, alias-&gt;path);<br=
>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (grub_ieee1275_open (alias-&gt;path, &amp;iha=
ndle))<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_free (buf);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_free (table);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 INIT_IEEE1275_COMMON (&amp;args.common, &quot;ca=
ll-method&quot;, 4, 2);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 args.method =3D (grub_ieee1275_cell_t) &quot;get=
-sas-children&quot;;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 args.ihandle =3D ihandle;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 args.max =3D table_size;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 args.table =3D (grub_ieee1275_cell_t) table;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 args.catch_result =3D 0;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 args.nentries =3D 0;<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (IEEE1275_CALL_ENTRY_FN (&amp;args) =3D=3D -1=
)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_ieee1275_close (ihandle);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_free (table);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_free (buf);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_uint64_t *ptr;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 for (i =3D 0; i &lt; args.nentries; i++)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ptr =3D (grub_uint64_t *) (table +=
 sizeof (grub_uint64_t) * i);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_snprintf (bufptr, 64, &quot;/=
disk@%&quot; PRIxGRUB_UINT64_T, *ptr);<br>
64 still doesn&#39;t match hour many extra bytes you have allocated<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 dev_iterate_real (buf, buf);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_ieee1275_close (ihandle);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_free (table);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_free (buf);<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt;<br>
&gt; =C2=A0 =C2=A0if (!grub_ieee1275_test_flag (GRUB_IEEE1275_FLAG_NO_TREE_=
SCANNING_FOR_DISKS)<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0&amp;&amp; grub_strcmp (alias-&gt;type, &qu=
ot;block&quot;) =3D=3D 0)<br>
&gt; --<br>
&gt; 2.1.0<br>
&gt;<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">https://=
lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</p>

--047d7b5d57c085d2020524381659--

