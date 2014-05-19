Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WmQ0V-0007kd-SP
	for mharc-grub-devel@gnu.org; Mon, 19 May 2014 12:01:43 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41185)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <42656e@gmail.com>) id 1WmPS2-00014F-9t
	for grub-devel@gnu.org; Mon, 19 May 2014 11:26:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <42656e@gmail.com>) id 1WmPS0-0003Br-Ur
	for grub-devel@gnu.org; Mon, 19 May 2014 11:26:06 -0400
Received: from mail-ve0-x230.google.com ([2607:f8b0:400c:c01::230]:33640)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <42656e@gmail.com>) id 1WmPS0-0003Bk-QI
	for grub-devel@gnu.org; Mon, 19 May 2014 11:26:04 -0400
Received: by mail-ve0-f176.google.com with SMTP id jz11so6556196veb.21
	for <grub-devel@gnu.org>; Mon, 19 May 2014 08:26:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=du/wpMTAgSjhoZwn2hYR/KZlL6WYyVePCaYdrKH+AFQ=;
	b=qCR5SEZjF/mXlTXMpze40Xqvxy296kERXoZvnd9r/2R5lzZtM7DD77XS0QdxgFAUHi
	JEpQ3vmwbu72SdoxoA1MBM7xGhF3eycCZ90LjB0fgH1TGel1nBvk/ClJVAS7xdhMSN0F
	k535PbgnlaOrVRrSErr3qaUdGHGZf9lD+sDBkcrJbcgmPO9ltpyS84d9KYjQYhSRb5nR
	ka7BSp3nsAiscXOlQYJNwoeKqO2Hz28HNKf35ILBrAV6DXGtAvGXE/Wt0Hk6bd9/E20g
	5Xhy0Pjvg7hKMOa+Dz96q/hmUwMOyw2/X/GaOiSUbvPym2T8tffjc84yOsvf5BjgDkHY
	CoxQ==
MIME-Version: 1.0
X-Received: by 10.52.103.74 with SMTP id fu10mr7183426vdb.7.1400513163997;
	Mon, 19 May 2014 08:26:03 -0700 (PDT)
Received: by 10.220.102.148 with HTTP; Mon, 19 May 2014 08:26:03 -0700 (PDT)
In-Reply-To: <5379D105.7070904@gmail.com>
References: <20140519013715.1e36d215@crass-Ideapad-Z570>
	<5379D105.7070904@gmail.com>
Date: Mon, 19 May 2014 09:26:03 -0600
Message-ID: <CAKcyEGrWn3GqgA-==V6ajMzUreDTF0bBfa8PEyf6ot4ctUEt3Q@mail.gmail.com>
Subject: Re: [PATCH] Allow user-defined functions to override builtins.
From: Ben Hildred <42656e@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7bacb832a4bb1704f9c26169
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c01::230
X-Mailman-Approved-At: Mon, 19 May 2014 12:01:42 -0400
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
X-List-Received-Date: Mon, 19 May 2014 15:26:07 -0000

--047d7bacb832a4bb1704f9c26169
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Mon, May 19, 2014 at 3:38 AM, Michel Hermier <michel.hermier@gmail.com>w=
rote:

> Le 19/05/2014 08:37, Glenn Washburn a =C3=A9crit :
>
>  Currently, builtin commands take precedence over user-defined
>> functions.  This patch reverses that precedence, so that users can
>> "override" builtin commands.  Builtin commands may be accessed by
>> issuing the command prefixed by an '@' character.
>>
> If you want to go this way, I would have preferred a 'builtin' command
> like other shell do, instead of reinventing the wheel and invent a new
> syntax.
> But this only my opinion as a user, wait for developers opinion.
>
> Seconded, particularly  as the @ syntax is used elsewhere as echo
suppression. there is no need to confuse people.

>
>> My motivation for this change is to hook insmod in loaded configfiles
>> which set $prefix to a different location than desired.  If there are
>> any changes needed to help get this functionality included, please let
>> me know.
>>
>> Glenn
>>
>> ---
>>   grub-core/script/execute.c | 17 +++++++++--------
>>   1 file changed, 9 insertions(+), 8 deletions(-)
>>
>> diff --git a/grub-core/script/execute.c b/grub-core/script/execute.c
>> index afd5513..0769151 100644
>> --- a/grub-core/script/execute.c
>> +++ b/grub-core/script/execute.c
>> @@ -941,14 +941,15 @@ grub_script_execute_cmdline (struct
>> grub_script_cmd *cmd) args =3D argv.args + 2;
>>         cmdname =3D argv.args[1];
>>       }
>> -  grubcmd =3D grub_command_find (cmdname);
>> -  if (! grubcmd)
>> +  /* Allow user functions to override built in commands. */
>> +  func =3D grub_script_function_find (cmdname);
>> +  if (! func)
>>       {
>>         grub_errno =3D GRUB_ERR_NONE;
>>   -      /* It's not a GRUB command, try all functions.  */
>> -      func =3D grub_script_function_find (cmdname);
>> -      if (! func)
>> +      /* It's not a function, check if GRUB command.  */
>> +      grubcmd =3D grub_command_find ((cmdname[0] =3D=3D
>> '@')?(cmdname+1):cmdname);
>> +      if (! grubcmd)
>>         {
>>           /* As a last resort, try if it is an assignment.  */
>>           char *assign =3D grub_strdup (cmdname);
>> @@ -977,7 +978,9 @@ grub_script_execute_cmdline (struct grub_script_cmd
>> *cmd) }
>>       /* Execute the GRUB command or function.  */
>> -  if (grubcmd)
>> +  if (func)
>> +    ret =3D grub_script_function_call (func, argc, args);
>> +  else
>>       {
>>         if (grub_extractor_level && !(grubcmd->flags
>>                                     & GRUB_COMMAND_FLAG_EXTRACTOR))
>> @@ -990,8 +993,6 @@ grub_script_execute_cmdline (struct grub_script_cmd
>> *cmd) else
>>         ret =3D (grubcmd->func) (grubcmd, argc, args);
>>       }
>> -  else
>> -    ret =3D grub_script_function_call (func, argc, args);
>>       if (invert)
>>       {
>>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
--
Ben Hildred
Automation Support Services
303 815 6721

--047d7bacb832a4bb1704f9c26169
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><br><div class=3D"gmail_extra"><br><br><div class=3D"gmail=
_quote">On Mon, May 19, 2014 at 3:38 AM, Michel Hermier <span dir=3D"ltr">&=
lt;<a href=3D"mailto:michel.hermier@gmail.com" target=3D"_blank">michel.her=
mier@gmail.com</a>&gt;</span> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">Le 19/05/2014 08:37, Glenn Washburn a =C3=A9=
crit :<div class=3D""><br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
Currently, builtin commands take precedence over user-defined<br>
functions. =C2=A0This patch reverses that precedence, so that users can<br>
&quot;override&quot; builtin commands. =C2=A0Builtin commands may be access=
ed by<br>
issuing the command prefixed by an &#39;@&#39; character.<br>
</blockquote></div>
If you want to go this way, I would have preferred a &#39;builtin&#39; comm=
and like other shell do, instead of reinventing the wheel and invent a new =
syntax.<br>
But this only my opinion as a user, wait for developers opinion.<div class=
=3D"HOEnZb"><div class=3D"h5"><br></div></div></blockquote><div>Seconded, p=
articularly =C2=A0as the @ syntax is used elsewhere as echo suppression. th=
ere is no need to confuse people.</div>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex"><div class=3D"HOEnZb"><div class=3D"h5">
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
<br>
My motivation for this change is to hook insmod in loaded configfiles<br>
which set $prefix to a different location than desired. =C2=A0If there are<=
br>
any changes needed to help get this functionality included, please let<br>
me know.<br>
<br>
Glenn<br>
<br>
---<br>
=C2=A0 grub-core/script/execute.c | 17 +++++++++--------<br>
=C2=A0 1 file changed, 9 insertions(+), 8 deletions(-)<br>
<br>
diff --git a/grub-core/script/execute.c b/grub-core/script/execute.c<br>
index afd5513..0769151 100644<br>
--- a/grub-core/script/execute.c<br>
+++ b/grub-core/script/execute.c<br>
@@ -941,14 +941,15 @@ grub_script_execute_cmdline (struct<br>
grub_script_cmd *cmd) args =3D argv.args + 2;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 cmdname =3D argv.args[1];<br>
=C2=A0 =C2=A0 =C2=A0 }<br>
- =C2=A0grubcmd =3D grub_command_find (cmdname);<br>
- =C2=A0if (! grubcmd)<br>
+ =C2=A0/* Allow user functions to override built in commands. */<br>
+ =C2=A0func =3D grub_script_function_find (cmdname);<br>
+ =C2=A0if (! func)<br>
=C2=A0 =C2=A0 =C2=A0 {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_errno =3D GRUB_ERR_NONE;<br>
=C2=A0 - =C2=A0 =C2=A0 =C2=A0/* It&#39;s not a GRUB command, try all functi=
ons. =C2=A0*/<br>
- =C2=A0 =C2=A0 =C2=A0func =3D grub_script_function_find (cmdname);<br>
- =C2=A0 =C2=A0 =C2=A0if (! func)<br>
+ =C2=A0 =C2=A0 =C2=A0/* It&#39;s not a function, check if GRUB command. =
=C2=A0*/<br>
+ =C2=A0 =C2=A0 =C2=A0grubcmd =3D grub_command_find ((cmdname[0] =3D=3D<br>
&#39;@&#39;)?(cmdname+1):cmdname);<br>
+ =C2=A0 =C2=A0 =C2=A0if (! grubcmd)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* As a last resort, try if it is an ass=
ignment. =C2=A0*/<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 char *assign =3D grub_strdup (cmdname);<=
br>
@@ -977,7 +978,9 @@ grub_script_execute_cmdline (struct grub_script_cmd<br>
*cmd) }<br>
=C2=A0 =C2=A0 =C2=A0 /* Execute the GRUB command or function. =C2=A0*/<br>
- =C2=A0if (grubcmd)<br>
+ =C2=A0if (func)<br>
+ =C2=A0 =C2=A0ret =3D grub_script_function_call (func, argc, args);<br>
+ =C2=A0else<br>
=C2=A0 =C2=A0 =C2=A0 {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (grub_extractor_level &amp;&amp; !(grubcmd-&=
gt;flags<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &amp; GRUB_COMMAND_FLA=
G_EXTRACTOR))<br>
@@ -990,8 +993,6 @@ grub_script_execute_cmdline (struct grub_script_cmd<br>
*cmd) else<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 ret =3D (grubcmd-&gt;func) (grubcmd, argc, args=
);<br>
=C2=A0 =C2=A0 =C2=A0 }<br>
- =C2=A0else<br>
- =C2=A0 =C2=A0ret =3D grub_script_function_call (func, argc, args);<br>
=C2=A0 =C2=A0 =C2=A0 if (invert)<br>
=C2=A0 =C2=A0 =C2=A0 {<br>
</blockquote>
<br>
<br></div></div><div class=3D"HOEnZb"><div class=3D"h5">
______________________________<u></u>_________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/<u></u>listinfo/grub-devel</a><br>
</div></div></blockquote></div><br><br clear=3D"all"><div><br></div>-- <br>=
<div>--</div><div><div>Ben Hildred</div><div>Automation Support Services</d=
iv></div><div>303 815 6721</div>
</div></div>

--047d7bacb832a4bb1704f9c26169--

