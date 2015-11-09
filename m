Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Zvl90-0007r4-21
	for mharc-grub-devel@gnu.org; Mon, 09 Nov 2015 07:01:54 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57582)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Zvl8s-0007cG-25
	for grub-devel@gnu.org; Mon, 09 Nov 2015 07:01:50 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Zvl8q-0007aK-61
	for grub-devel@gnu.org; Mon, 09 Nov 2015 07:01:45 -0500
Received: from mail-wm0-x233.google.com ([2a00:1450:400c:c09::233]:33884)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Zvl8p-0007ZS-TG
	for grub-devel@gnu.org; Mon, 09 Nov 2015 07:01:44 -0500
Received: by wmnn186 with SMTP id n186so99287407wmn.1
	for <grub-devel@gnu.org>; Mon, 09 Nov 2015 04:01:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=OaWgEcgGyQX5lN0z8wW2Nb0W7+KYaDStHBEo7NLYpco=;
	b=gTdrMQJhdpSpxEwd3W3uVn4wX2212nHPKGGcdUHY+R9M2ZWnEi4gFC86ZMZwUR1vjm
	cbPNUo0mwZ/JQBHQNwWq6EBi6lcjCdzgWWE5LYQ4WGR1XrE1sKXiQDAklxVyEB6K4idN
	wew+0iZda6C7ksl+a1lYqIoWqLlwg1UGk+0UoMlU9IrOP2xyxuhUsOuuy9ICkqZN2wAR
	j7Mi6/USmTiCjOwcvqkuM6Ku2mxnSEjc+OxKG4LLsl7IHw6VBJBVRVNQlBaJfIL9+3sp
	r4pLFMZ68RzhodDfiBqxL4c/VtvKj/sCOxLAnFWFOdf3XRiZem9n/mpXX/ArcCCu08GM
	dGOA==
MIME-Version: 1.0
X-Received: by 10.194.116.100 with SMTP id jv4mr28412890wjb.67.1447070503311; 
	Mon, 09 Nov 2015 04:01:43 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Mon, 9 Nov 2015 04:01:42 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Mon, 9 Nov 2015 04:01:42 -0800 (PST)
In-Reply-To: <1447032550-8854-1-git-send-email-pfsmorigo@linux.vnet.ibm.com>
References: <1447032550-8854-1-git-send-email-pfsmorigo@linux.vnet.ibm.com>
Date: Mon, 9 Nov 2015 13:01:42 +0100
Message-ID: <CAEaD8JPB6GRv=ByCQ_ePEnMzhE5WXYYDzkPxZ2ezmFgdx7K8jA@mail.gmail.com>
Subject: Re: [PATCH v2] ofdisk: add sas disks to the device list
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a1130d26a50a02905241a5b40
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c09::233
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
X-List-Received-Date: Mon, 09 Nov 2015 12:01:51 -0000

--001a1130d26a50a02905241a5b40
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le 9 nov. 2015 8:39 AM, "Paulo Flabiano Smorigo" <
pfsmorigo@linux.vnet.ibm.com> a =C3=A9crit :
>
> All SAS disks attached will be added to the device list. This is the
second
> version of a patch that I send a while ago [1].
>
> [1] https://lists.gnu.org/archive/html/grub-devel/2015-08/msg00000.html
>
> ---
>  grub-core/disk/ieee1275/ofdisk.c | 76
++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 76 insertions(+)
>
> diff --git a/grub-core/disk/ieee1275/ofdisk.c
b/grub-core/disk/ieee1275/ofdisk.c
> index 297f058..afec9ba 100644
> --- a/grub-core/disk/ieee1275/ofdisk.c
> +++ b/grub-core/disk/ieee1275/ofdisk.c
> @@ -260,6 +260,82 @@ dev_iterate (const struct grub_ieee1275_devalias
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
> +      grub_uint32_t table_size;
> +      grub_ieee1275_ihandle_t ihandle;
> +
> +      buf =3D grub_malloc (grub_strlen (alias->path)
> +                         + sizeof ("/disk@7766554433221100"));
> +      if (!buf)
> +        return;
> +
> +      /* 64 entries should be enough */
Why? Sounds like an arbitrary limit. What does OF call return when it's not
true? Does it set nentries to total or to how much it has really provided?
> +      table_size =3D sizeof (grub_uint64_t) * 64;
> +      table =3D grub_malloc (table_size);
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
Please double check that this field is in bytes.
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
> +          grub_snprintf (bufptr, 32, "/disk@%" PRIxGRUB_UINT64_T, *ptr);
This 32 doesn't match the above allocation.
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

--001a1130d26a50a02905241a5b40
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr"><br>
Le=C2=A09 nov. 2015 8:39 AM, &quot;Paulo Flabiano Smorigo&quot; &lt;<a href=
=3D"mailto:pfsmorigo@linux.vnet.ibm.com">pfsmorigo@linux.vnet.ibm.com</a>&g=
t; a =C3=A9crit=C2=A0:<br>
&gt;<br>
&gt; All SAS disks attached will be added to the device list. This is the s=
econd<br>
&gt; version of a patch that I send a while ago [1].<br>
&gt;<br>
&gt; [1] <a href=3D"https://lists.gnu.org/archive/html/grub-devel/2015-08/m=
sg00000.html">https://lists.gnu.org/archive/html/grub-devel/2015-08/msg0000=
0.html</a><br>
&gt;<br>
&gt; ---<br>
&gt; =C2=A0grub-core/disk/ieee1275/ofdisk.c | 76 ++++++++++++++++++++++++++=
++++++++++++++<br>
&gt; =C2=A01 file changed, 76 insertions(+)<br>
&gt;<br>
&gt; diff --git a/grub-core/disk/ieee1275/ofdisk.c b/grub-core/disk/ieee127=
5/ofdisk.c<br>
&gt; index 297f058..afec9ba 100644<br>
&gt; --- a/grub-core/disk/ieee1275/ofdisk.c<br>
&gt; +++ b/grub-core/disk/ieee1275/ofdisk.c<br>
&gt; @@ -260,6 +260,82 @@ dev_iterate (const struct grub_ieee1275_devalias =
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
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_uint32_t table_size;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_ieee1275_ihandle_t ihandle;<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 buf =3D grub_malloc (grub_strlen (alias-&gt;path=
)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0+ sizeof (&quot;/disk@7766554433221100&quot;));<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (!buf)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 return;<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 /* 64 entries should be enough */<br>
Why? Sounds like an arbitrary limit. What does OF call return when it&#39;s=
 not true? Does it set nentries to total or to how much it has really provi=
ded?<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 table_size =3D sizeof (grub_uint64_t) * 64;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 table =3D grub_malloc (table_size);<br>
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
Please double check that this field is in bytes.<br>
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
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_snprintf (bufptr, 32, &quot;/=
disk@%&quot; PRIxGRUB_UINT64_T, *ptr);<br>
This 32 doesn&#39;t match the above allocation.<br>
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

--001a1130d26a50a02905241a5b40--

