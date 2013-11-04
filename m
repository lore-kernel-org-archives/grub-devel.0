Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VdCq3-0008Md-WA
	for mharc-grub-devel@gnu.org; Mon, 04 Nov 2013 00:36:36 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38897)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <peter.lustig.7db@gmail.com>) id 1Vd9OK-0002oS-2B
	for grub-devel@gnu.org; Sun, 03 Nov 2013 20:55:46 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <peter.lustig.7db@gmail.com>) id 1Vd9OE-0002U3-Pe
	for grub-devel@gnu.org; Sun, 03 Nov 2013 20:55:43 -0500
Received: from mail-lb0-x22c.google.com ([2a00:1450:4010:c04::22c]:46784)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <peter.lustig.7db@gmail.com>) id 1Vd9OE-0002Tx-6U
	for grub-devel@gnu.org; Sun, 03 Nov 2013 20:55:38 -0500
Received: by mail-lb0-f172.google.com with SMTP id c11so5065054lbj.3
	for <grub-devel@gnu.org>; Sun, 03 Nov 2013 17:55:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=unwWuGBJAjnTr7koWjvs6Uf60s1VIlSA66IceK8DsFY=;
	b=Sct/gdRFmEHTAkXVdNsX98t6FLa8VpZDpJ9VucHAnziPJ3tn5MtSJHdrNlKjZ6ERVC
	YOsxg9KqjA4N62UIsk2NIUGq/hG55s7lWn33BrR1d2kgxJwIMZRscId4s7I5D/wJ2zzV
	BdelXbaXIe8tb851EemNpS5oLVlVLiDy8kgFVZB4Qc2S1Gvfvv7sS7ft+H4XF94fZh7l
	Yo7MGO+ma5tDSgfC8MNffFI2JNIB6//mQvjVQTAB/F5ej7PJR/Plb9REAb+y8iEFbTlF
	ptOCccW7NExHY5S0oh16EPJ/piWRmjN6JhrL9CpCR0RYpRmgsm1Q0bz+fVzI6bcGHyNk
	3wjQ==
MIME-Version: 1.0
X-Received: by 10.112.16.225 with SMTP id j1mr3574lbd.39.1383530136405; Sun,
	03 Nov 2013 17:55:36 -0800 (PST)
Received: by 10.114.182.80 with HTTP; Sun, 3 Nov 2013 17:55:36 -0800 (PST)
Date: Sun, 3 Nov 2013 20:55:36 -0500
Message-ID: <CANRF93m4uwd25YGty3wp3C1MGUWr9Z5yf2c6CJW_-0YkDNubSg@mail.gmail.com>
Subject: Re: New command to check NT's hibernation state
From: Peter Lustig <peter.lustig.7db@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=001a11c3cb62510b4504ea50369f
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::22c
X-Mailman-Approved-At: Mon, 04 Nov 2013 00:36:33 -0500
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
X-List-Received-Date: Mon, 04 Nov 2013 01:55:47 -0000

--001a11c3cb62510b4504ea50369f
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Thanks for the update.  I'm glad to hear it made the cut.


On Sun, Nov 3, 2013 at 7:49 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko =
<
phcoder@gmail.com> wrote:

>
>
>
> -------- Original Message --------
> Subject: Re: New command to check NT's hibernation state
> Date: Mon, 04 Nov 2013 01:48:51 +0100
> From: Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>
> To: grub-devel@gnu.org
>
> Going through e-mail archives found this one, looks like it got
> forgotten. Fixed problems with it and simplified greatly and committed.
> On 18.12.2011 04:16, Peter Lustig wrote:
> > On 17.12.2011 00:41, Vladimir 'phcoder' Serbinenko wrote:
> >
> >> /* nthibr.c - tests whether an MS Windows system partition is
> >> hibernated */
> >> /*
> >>    *  GRUB  --  GRand Unified Bootloader
> >>    *  Copyright (C) 2007,2008,2009,2011  Free Software Foundation, Inc=
.
> >>    *
> >>    *  GRUB is free software: you can redistribute it and/or modify
> >>    *  it under the terms of the GNU General Public License as
> >> published by
> >>    *  the Free Software Foundation, either version 3 of the License, o=
r
> >>    *  (at your option) any later version.
> >>    *
> >>    *  GRUB is distributed in the hope that it will be useful,
> >>    *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> >>    *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> >>    *  GNU General Public License for more details.
> >>    *
> >>    *  You should have received a copy of the GNU General Public Licens=
e
> >>    *  along with GRUB.  If not, see<http://www.gnu.org/licenses/>.
> >>    */
> >>
> >> #include<grub/types.h>
> >> #include<grub/mm.h>
> >> #include<grub/disk.h>
> >> #include<grub/file.h>
> >> #include<grub/misc.h>
> >> #include<grub/dl.h>
> >> #include<grub/extcmd.h>
> >> #include<grub/lib/arg.h>
> >> #include<grub/err.h>
> >> #include<grub/i18n.h>
> >>
> >> GRUB_MOD_LICENSE("GPLv3+");
> >>
> >> /* Define this 'empty' array to let the '-h' and '-u' switches be
> >> processed */
> >> static const struct grub_arg_option options[] =3D {
> >>     {0, 0, 0, 0, 0, 0}
> >> };
> >> Please remove this and use grub_command_t
> >> I understand now.  What threw me off was seeing the 'hello' module use
> >> 'extcmd.'
> >>>> static grub_err_t
> >>>> grub_cmd_nthibr (grub_extcmd_context_t ctxt __attribute__ ((unused))=
,
> >>>>                    int argc, char **args)
> >>>> {
> >>>>     char *partition_name =3D 0, *hibr_file_path =3D 0, hibr_file_mag=
ic[5];
> >>>>     grub_size_t name_length;
> >>>>     grub_ssize_t magic_size;
> >>>>     grub_disk_t partition;
> >>>>     grub_file_t hibr_file =3D 0;
> >>>>
> >>>>     /* Check argument count */
> >>>>     if (!argc)
> >>>>       return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("too few
> >>>> arguments"));
> >>>>     else if (argc>   1)
> >>>>       return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("too many
> >>>> arguments"));
> >>>>
> >>> Either ignore trailing argument or put both in one check !=3D 1
> >>>>     /* Make copy of partition specifier, so it can be modified (if
> >>>> needed) */
> >>>>     name_length =3D grub_strlen (args[0]);
> >>>>     partition_name =3D grub_zalloc (name_length + 3);
> >>>>     if (!partition_name)
> >>>>       goto exit;
> >>>>     grub_strcpy (partition_name, args[0]);
> >>>>
> >>>>     /* Ensure partition specifier start with a '(' */
> >>>>     if (partition_name[0] !=3D '(')
> >>>>       {
> >>>>         grub_memmove (partition_name + 1, partition_name,
> >>>> name_length++);
> >>>>         partition_name[0] =3D '(';
> >>>>       }
> >>>>
> >>>>     /* Ensure partition specifier ends with a ')' */
> >>>>     if (partition_name[name_length - 1] !=3D ')')
> >>>>       partition_name[(++name_length) - 1] =3D ')';
> >>>>
> >>>>     /* Check if partition actually exists */
> >>>>     partition_name[name_length - 1] =3D '\0';
> >>>>     partition =3D grub_disk_open (partition_name + 1);
> >>>>     if (!partition)
> >>>>       goto exit;
> >>>>     grub_disk_close (partition);
> >>>>     partition_name[name_length - 1] =3D ')';
> >>>>
> >>>>     /* Build path to 'hiberfil.sys' */
> >>>>     hibr_file_path =3D grub_malloc ((grub_strlen (partition_name)
> >>>>                                    + grub_strlen ("/hiberfil.sys") +
> >>>> 1));
> >>>>     if (!hibr_file_path)
> >>>>       goto exit;
> >>>>     grub_strcpy (hibr_file_path, partition_name);
> >>>>     grub_strcat (hibr_file_path, "/hiberfil.sys");
> >>>>
> >>> It would be more efficient if you just try to open file and see what
> >>> error you get. Actually you don't even need to distinguish between
> >>> error cases here since you return the error you encountered. This wil=
l
> >>> also save one useless alloc.
> >>>>     /* Try to open 'hiberfil.sys' */
> >>>>     hibr_file =3D grub_file_open (hibr_file_path);
> >>>>     if (!hibr_file)
> >>>>       {
> >>>>         if (grub_errno =3D=3D GRUB_ERR_FILE_NOT_FOUND)
> >>>>           grub_error (GRUB_ERR_FILE_NOT_FOUND, N_("'hiberfil.sys' no=
t
> >>>> found"));
> >>> This overriding is unnecessary. FS code already provides this message
> >> This was intentional:  the default message ('file not found') is not
> >> particularly helpful in this case since the
> >> command's description nowhere mentions what file it's looking for (let
> >> alone that any file is needed for it to
> >> function).  I've updated this section to pop the first error off the
> >> stack to eliminate the duplication (and added
> >> a descriptive comment).
> >>>>         goto exit;
> >>>>       }
> >>>>
> >>>>     /* Try to read magic number of 'hiberfil.sys' */
> >>>>     magic_size =3D sizeof (hibr_file_magic) - 1;
> >>>>     grub_memset (hibr_file_magic, 0, sizeof (hibr_file_magic));
> >>>>     if (grub_file_read (hibr_file, hibr_file_magic, magic_size)<
> >>>> magic_size)
> >>>>       {
> >>>>         if (!grub_errno)
> >>>>           grub_error (GRUB_ERR_BAD_FILE_TYPE, N_("'hiberfil.sys' too
> >>>> small"));
> >>>>         goto exit;
> >>>>       }
> >>>>
> >>>>     /* Return SUCCESS if magic indicates file is active; else return
> >>>> FAILURE */
> >>>>     if (!grub_strncasecmp ("hibr", hibr_file_magic, magic_size))
> >>>>       grub_error (GRUB_ERR_NONE, "true");
> >>>>     else
> >>>>       grub_error (GRUB_ERR_TEST_FAILURE, "false");
> >>>>
> >>>> exit:
> >>>>     /* Ensure unmanaged resources are cleaned up */
> >>>>     if (partition_name)
> >>>>       grub_free (partition_name);
> >>>>     if (hibr_file_path)
> >>>>       grub_free (hibr_file_path);
> >>> No need to check that argument to free is non-NULL.
> >>>>     if (hibr_file)
> >>>>       grub_file_close (hibr_file);
> >>>>
> >>>>     return grub_errno;
> >>>> }
> >>>>
> >>>> static grub_extcmd_t cmd;
> >>>>
> >>>> GRUB_MOD_INIT (nthibr)
> >>>> {
> >>>>     cmd =3D grub_register_extcmd ("nthibr", grub_cmd_nthibr, 0,
> >>>>                                 N_("DEVICE"),
> >>>>                                 N_("Test whether an NT system
> >>>> partition "
> >>>>                                    "is hibernated."),
> >>>>                                 options);
> >>>> }
> >>>>
> >>>> GRUB_MOD_FINI (nthibr)
> >>>> {
> >>>>     grub_unregister_extcmd (cmd);
> >>>> }
> >>>>
> >> ~Peter Lustig
> >> -------------- next part --------------
> >> An HTML attachment was scrubbed...
> >> URL:<
> http://lists.gnu.org/archive/html/grub-devel/attachments/20111217/71127c0=
0/attachment.html
> >
> >>
> >> -------------- next part --------------
> >> An embedded and charset-unspecified text was scrubbed...
> >> Name: nthibr.c
> >> URL:<
> http://lists.gnu.org/archive/html/grub-devel/attachments/20111217/71127c0=
0/attachment.c
> >
> >>
> >>
> >> ------------------------------
> >>
> >> Message: 2
> >> Date: Sat, 17 Dec 2011 12:39:41 +0100
> >> From: Vladimir '?-coder/phcoder' Serbinenko     <phcoder@gmail.com>
> >> To:grub-devel@gnu.org
> >> Subject: Re: New command to check NT's hibernation state
> >> Message-ID:<4EEC7F7D.2050900@gmail.com>
> >> Content-Type: text/plain; charset=3DUTF-8; format=3Dflowed
> >>
> >>
> >>>>>     /* Try to open 'hiberfil.sys' */
> >>>>>     hibr_file =3D grub_file_open (hibr_file_path);
> >>>>>     if (!hibr_file)
> >>>>>       {
> >>>>>         if (grub_errno =3D=3D GRUB_ERR_FILE_NOT_FOUND)
> >>>>>           grub_error (GRUB_ERR_FILE_NOT_FOUND, N_("'hiberfil.sys' n=
ot
> >>>>> found"));
> >>>> This overriding is unnecessary. FS code already provides this messag=
e
> >>> This was intentional:  the default message ('file not found') is not
> >>> particularly helpful in this case since the
> >>> command's description nowhere mentions what file it's looking for (le=
t
> >>> alone that any file is needed for it to
> >>> function).  I've updated this section to pop the first error off the
> >>> stack to eliminate the duplication (and added
> >>> a descriptive comment).
> >> This means that your copy of GRUB is old. Newer ones do have the
> >> descriptive message. And even if it wasn't the case it's something to =
be
> >> fixed in FS code, not by replacing error message here.
> > I've been using the latest release (1.99), so this fix must still be on
> > the development branch.  But I do appreciate
> > the idea of fixing something once at the source instead of at multiple
> > points of consumption.
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >
>
>
>
>
>
>
>

--001a11c3cb62510b4504ea50369f
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Thanks for the update.=C2=A0 I&#39;m glad to hear it made =
the cut.<br><div class=3D"gmail_extra"><br><br><div class=3D"gmail_quote">O=
n Sun, Nov 3, 2013 at 7:49 PM, Vladimir &#39;=CF=86-coder/phcoder&#39; Serb=
inenko <span dir=3D"ltr">&lt;<a href=3D"mailto:phcoder@gmail.com" target=3D=
"_blank">phcoder@gmail.com</a>&gt;</span> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex"><br>
<br>
<br>
-------- Original Message --------<br>
Subject: Re: New command to check NT&#39;s hibernation state<br>
Date: Mon, 04 Nov 2013 01:48:51 +0100<br>
From: Vladimir &#39;=CF=86-coder/phcoder&#39; Serbinenko &lt;<a href=3D"mai=
lto:phcoder@gmail.com">phcoder@gmail.com</a>&gt;<br>
To: <a href=3D"mailto:grub-devel@gnu.org">grub-devel@gnu.org</a><br>
<br>
Going through e-mail archives found this one, looks like it got<br>
forgotten. Fixed problems with it and simplified greatly and committed.<br>
On 18.12.2011 04:16, Peter Lustig wrote:<br>
&gt; On 17.12.2011 00:41, Vladimir &#39;phcoder&#39; Serbinenko wrote:<br>
&gt;<br>
&gt;&gt; /* nthibr.c - tests whether an MS Windows system partition is<br>
&gt;&gt; hibernated */<br>
&gt;&gt; /*<br>
&gt;&gt; =C2=A0 =C2=A0* =C2=A0GRUB =C2=A0-- =C2=A0GRand Unified Bootloader<=
br>
&gt;&gt; =C2=A0 =C2=A0* =C2=A0Copyright (C) 2007,2008,2009,2011 =C2=A0Free =
Software Foundation, Inc.<br>
&gt;&gt; =C2=A0 =C2=A0*<br>
&gt;&gt; =C2=A0 =C2=A0* =C2=A0GRUB is free software: you can redistribute i=
t and/or modify<br>
&gt;&gt; =C2=A0 =C2=A0* =C2=A0it under the terms of the GNU General Public =
License as<br>
&gt;&gt; published by<br>
&gt;&gt; =C2=A0 =C2=A0* =C2=A0the Free Software Foundation, either version =
3 of the License, or<br>
&gt;&gt; =C2=A0 =C2=A0* =C2=A0(at your option) any later version.<br>
&gt;&gt; =C2=A0 =C2=A0*<br>
&gt;&gt; =C2=A0 =C2=A0* =C2=A0GRUB is distributed in the hope that it will =
be useful,<br>
&gt;&gt; =C2=A0 =C2=A0* =C2=A0but WITHOUT ANY WARRANTY; without even the im=
plied warranty of<br>
&gt;&gt; =C2=A0 =C2=A0* =C2=A0MERCHANTABILITY or FITNESS FOR A PARTICULAR P=
URPOSE. =C2=A0See the<br>
&gt;&gt; =C2=A0 =C2=A0* =C2=A0GNU General Public License for more details.<=
br>
&gt;&gt; =C2=A0 =C2=A0*<br>
&gt;&gt; =C2=A0 =C2=A0* =C2=A0You should have received a copy of the GNU Ge=
neral Public License<br>
&gt;&gt; =C2=A0 =C2=A0* =C2=A0along with GRUB. =C2=A0If not, see&lt;<a href=
=3D"http://www.gnu.org/licenses/" target=3D"_blank">http://www.gnu.org/lice=
nses/</a>&gt;.<br>
&gt;&gt; =C2=A0 =C2=A0*/<br>
&gt;&gt;<br>
&gt;&gt; #include&lt;grub/types.h&gt;<br>
&gt;&gt; #include&lt;grub/mm.h&gt;<br>
&gt;&gt; #include&lt;grub/disk.h&gt;<br>
&gt;&gt; #include&lt;grub/file.h&gt;<br>
&gt;&gt; #include&lt;grub/misc.h&gt;<br>
&gt;&gt; #include&lt;grub/dl.h&gt;<br>
&gt;&gt; #include&lt;grub/extcmd.h&gt;<br>
&gt;&gt; #include&lt;grub/lib/arg.h&gt;<br>
&gt;&gt; #include&lt;grub/err.h&gt;<br>
&gt;&gt; #include&lt;grub/i18n.h&gt;<br>
&gt;&gt;<br>
&gt;&gt; GRUB_MOD_LICENSE(&quot;GPLv3+&quot;);<br>
&gt;&gt;<br>
&gt;&gt; /* Define this &#39;empty&#39; array to let the &#39;-h&#39; and &=
#39;-u&#39; switches be<br>
&gt;&gt; processed */<br>
&gt;&gt; static const struct grub_arg_option options[] =3D {<br>
&gt;&gt; =C2=A0 =C2=A0 {0, 0, 0, 0, 0, 0}<br>
&gt;&gt; };<br>
&gt;&gt; Please remove this and use grub_command_t<br>
&gt;&gt; I understand now. =C2=A0What threw me off was seeing the &#39;hell=
o&#39; module use<br>
&gt;&gt; &#39;extcmd.&#39;<br>
&gt;&gt;&gt;&gt; static grub_err_t<br>
&gt;&gt;&gt;&gt; grub_cmd_nthibr (grub_extcmd_context_t ctxt __attribute__ =
((unused)),<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0int argc, char **args)<br>
&gt;&gt;&gt;&gt; {<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 char *partition_name =3D 0, *hibr_file_path =
=3D 0, hibr_file_magic[5];<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 grub_size_t name_length;<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 grub_ssize_t magic_size;<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 grub_disk_t partition;<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 grub_file_t hibr_file =3D 0;<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 /* Check argument count */<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 if (!argc)<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 =C2=A0 return grub_error (GRUB_ERR_BAD_ARGUM=
ENT, N_(&quot;too few<br>
&gt;&gt;&gt;&gt; arguments&quot;));<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 else if (argc&gt; =C2=A0 1)<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 =C2=A0 return grub_error (GRUB_ERR_BAD_ARGUM=
ENT, N_(&quot;too many<br>
&gt;&gt;&gt;&gt; arguments&quot;));<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt; Either ignore trailing argument or put both in one check !=3D =
1<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 /* Make copy of partition specifier, so it c=
an be modified (if<br>
&gt;&gt;&gt;&gt; needed) */<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 name_length =3D grub_strlen (args[0]);<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 partition_name =3D grub_zalloc (name_length =
+ 3);<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 if (!partition_name)<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 =C2=A0 goto exit;<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 grub_strcpy (partition_name, args[0]);<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 /* Ensure partition specifier start with a &=
#39;(&#39; */<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 if (partition_name[0] !=3D &#39;(&#39;)<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 =C2=A0 {<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_memmove (partition_name +=
 1, partition_name,<br>
&gt;&gt;&gt;&gt; name_length++);<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 partition_name[0] =3D &#39;(&#=
39;;<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 =C2=A0 }<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 /* Ensure partition specifier ends with a &#=
39;)&#39; */<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 if (partition_name[name_length - 1] !=3D &#3=
9;)&#39;)<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 =C2=A0 partition_name[(++name_length) - 1] =
=3D &#39;)&#39;;<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 /* Check if partition actually exists */<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 partition_name[name_length - 1] =3D &#39;\0&=
#39;;<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 partition =3D grub_disk_open (partition_name=
 + 1);<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 if (!partition)<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 =C2=A0 goto exit;<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 grub_disk_close (partition);<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 partition_name[name_length - 1] =3D &#39;)&#=
39;;<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 /* Build path to &#39;hiberfil.sys&#39; */<b=
r>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 hibr_file_path =3D grub_malloc ((grub_strlen=
 (partition_name)<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0+ grub=
_strlen (&quot;/hiberfil.sys&quot;) +<br>
&gt;&gt;&gt;&gt; 1));<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 if (!hibr_file_path)<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 =C2=A0 goto exit;<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 grub_strcpy (hibr_file_path, partition_name)=
;<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 grub_strcat (hibr_file_path, &quot;/hiberfil=
.sys&quot;);<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt; It would be more efficient if you just try to open file and se=
e what<br>
&gt;&gt;&gt; error you get. Actually you don&#39;t even need to distinguish=
 between<br>
&gt;&gt;&gt; error cases here since you return the error you encountered. T=
his will<br>
&gt;&gt;&gt; also save one useless alloc.<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 /* Try to open &#39;hiberfil.sys&#39; */<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 hibr_file =3D grub_file_open (hibr_file_path=
);<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 if (!hibr_file)<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 =C2=A0 {<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (grub_errno =3D=3D GRUB_ERR=
_FILE_NOT_FOUND)<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_error (GRUB_ERR_FI=
LE_NOT_FOUND, N_(&quot;&#39;hiberfil.sys&#39; not<br>
&gt;&gt;&gt;&gt; found&quot;));<br>
&gt;&gt;&gt; This overriding is unnecessary. FS code already provides this =
message<br>
&gt;&gt; This was intentional: =C2=A0the default message (&#39;file not fou=
nd&#39;) is not<br>
&gt;&gt; particularly helpful in this case since the<br>
&gt;&gt; command&#39;s description nowhere mentions what file it&#39;s look=
ing for (let<br>
&gt;&gt; alone that any file is needed for it to<br>
&gt;&gt; function). =C2=A0I&#39;ve updated this section to pop the first er=
ror off the<br>
&gt;&gt; stack to eliminate the duplication (and added<br>
&gt;&gt; a descriptive comment).<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 goto exit;<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 =C2=A0 }<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 /* Try to read magic number of &#39;hiberfil=
.sys&#39; */<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 magic_size =3D sizeof (hibr_file_magic) - 1;=
<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 grub_memset (hibr_file_magic, 0, sizeof (hib=
r_file_magic));<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 if (grub_file_read (hibr_file, hibr_file_mag=
ic, magic_size)&lt;<br>
&gt;&gt;&gt;&gt; magic_size)<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 =C2=A0 {<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!grub_errno)<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_error (GRUB_ERR_BA=
D_FILE_TYPE, N_(&quot;&#39;hiberfil.sys&#39; too<br>
&gt;&gt;&gt;&gt; small&quot;));<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 goto exit;<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 =C2=A0 }<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 /* Return SUCCESS if magic indicates file is=
 active; else return<br>
&gt;&gt;&gt;&gt; FAILURE */<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 if (!grub_strncasecmp (&quot;hibr&quot;, hib=
r_file_magic, magic_size))<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 =C2=A0 grub_error (GRUB_ERR_NONE, &quot;true=
&quot;);<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 else<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 =C2=A0 grub_error (GRUB_ERR_TEST_FAILURE, &q=
uot;false&quot;);<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt; exit:<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 /* Ensure unmanaged resources are cleaned up=
 */<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 if (partition_name)<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 =C2=A0 grub_free (partition_name);<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 if (hibr_file_path)<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 =C2=A0 grub_free (hibr_file_path);<br>
&gt;&gt;&gt; No need to check that argument to free is non-NULL.<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 if (hibr_file)<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 =C2=A0 grub_file_close (hibr_file);<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 return grub_errno;<br>
&gt;&gt;&gt;&gt; }<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt; static grub_extcmd_t cmd;<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt; GRUB_MOD_INIT (nthibr)<br>
&gt;&gt;&gt;&gt; {<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 cmd =3D grub_register_extcmd (&quot;nthibr&q=
uot;, grub_cmd_nthibr, 0,<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 N_(&quot;DEVICE&quo=
t;),<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 N_(&quot;Test wheth=
er an NT system<br>
&gt;&gt;&gt;&gt; partition &quot;<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;=
is hibernated.&quot;),<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 options);<br>
&gt;&gt;&gt;&gt; }<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt; GRUB_MOD_FINI (nthibr)<br>
&gt;&gt;&gt;&gt; {<br>
&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 grub_unregister_extcmd (cmd);<br>
&gt;&gt;&gt;&gt; }<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt; ~Peter Lustig<br>
&gt;&gt; -------------- next part --------------<br>
&gt;&gt; An HTML attachment was scrubbed...<br>
&gt;&gt; URL:&lt;<a href=3D"http://lists.gnu.org/archive/html/grub-devel/at=
tachments/20111217/71127c00/attachment.html" target=3D"_blank">http://lists=
.gnu.org/archive/html/grub-devel/attachments/20111217/71127c00/attachment.h=
tml</a>&gt;<br>

&gt;&gt;<br>
&gt;&gt; -------------- next part --------------<br>
&gt;&gt; An embedded and charset-unspecified text was scrubbed...<br>
&gt;&gt; Name: nthibr.c<br>
&gt;&gt; URL:&lt;<a href=3D"http://lists.gnu.org/archive/html/grub-devel/at=
tachments/20111217/71127c00/attachment.c" target=3D"_blank">http://lists.gn=
u.org/archive/html/grub-devel/attachments/20111217/71127c00/attachment.c</a=
>&gt;<br>

&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt; ------------------------------<br>
&gt;&gt;<br>
&gt;&gt; Message: 2<br>
&gt;&gt; Date: Sat, 17 Dec 2011 12:39:41 +0100<br>
&gt;&gt; From: Vladimir &#39;?-coder/phcoder&#39; Serbinenko =C2=A0 =C2=A0 =
&lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt;<br>
&gt;&gt; <a href=3D"mailto:To%3Agrub-devel@gnu.org">To:grub-devel@gnu.org</=
a><br>
&gt;&gt; Subject: Re: New command to check NT&#39;s hibernation state<br>
&gt;&gt; Message-ID:&lt;<a href=3D"mailto:4EEC7F7D.2050900@gmail.com">4EEC7=
F7D.2050900@gmail.com</a>&gt;<br>
&gt;&gt; Content-Type: text/plain; charset=3DUTF-8; format=3Dflowed<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 /* Try to open &#39;hiberfil.sys&#39; */=
<br>
&gt;&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 hibr_file =3D grub_file_open (hibr_file_=
path);<br>
&gt;&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 if (!hibr_file)<br>
&gt;&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 =C2=A0 {<br>
&gt;&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (grub_errno =3D=3D GRUB=
_ERR_FILE_NOT_FOUND)<br>
&gt;&gt;&gt;&gt;&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_error (GRUB_ER=
R_FILE_NOT_FOUND, N_(&quot;&#39;hiberfil.sys&#39; not<br>
&gt;&gt;&gt;&gt;&gt; found&quot;));<br>
&gt;&gt;&gt;&gt; This overriding is unnecessary. FS code already provides t=
his message<br>
&gt;&gt;&gt; This was intentional: =C2=A0the default message (&#39;file not=
 found&#39;) is not<br>
&gt;&gt;&gt; particularly helpful in this case since the<br>
&gt;&gt;&gt; command&#39;s description nowhere mentions what file it&#39;s =
looking for (let<br>
&gt;&gt;&gt; alone that any file is needed for it to<br>
&gt;&gt;&gt; function). =C2=A0I&#39;ve updated this section to pop the firs=
t error off the<br>
&gt;&gt;&gt; stack to eliminate the duplication (and added<br>
&gt;&gt;&gt; a descriptive comment).<br>
&gt;&gt; This means that your copy of GRUB is old. Newer ones do have the<b=
r>
&gt;&gt; descriptive message. And even if it wasn&#39;t the case it&#39;s s=
omething to be<br>
&gt;&gt; fixed in FS code, not by replacing error message here.<br>
&gt; I&#39;ve been using the latest release (1.99), so this fix must still =
be on<br>
&gt; the development branch. =C2=A0But I do appreciate<br>
&gt; the idea of fixing something once at the source instead of at multiple=
<br>
&gt; points of consumption.<br>
&gt;<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=
=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt;<br>
<br>
<br>
<br>
<br>
<br>
<br>
</blockquote></div><br></div></div>

--001a11c3cb62510b4504ea50369f--

