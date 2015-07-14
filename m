Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZF3xE-0008QI-52
	for mharc-grub-devel@gnu.org; Tue, 14 Jul 2015 13:25:16 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40572)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <luc.vanrompaey@gmail.com>) id 1ZF3x8-0008MA-8m
	for grub-devel@gnu.org; Tue, 14 Jul 2015 13:25:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <luc.vanrompaey@gmail.com>) id 1ZF3x2-0003b5-Hy
	for grub-devel@gnu.org; Tue, 14 Jul 2015 13:25:10 -0400
Received: from mail-lb0-x22a.google.com ([2a00:1450:4010:c04::22a]:34498)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <luc.vanrompaey@gmail.com>) id 1ZF3x2-0003W5-3a
	for grub-devel@gnu.org; Tue, 14 Jul 2015 13:25:04 -0400
Received: by lbbzr7 with SMTP id zr7so10326568lbb.1
	for <grub-devel@gnu.org>; Tue, 14 Jul 2015 10:25:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=/pmv167gDm8lyzZiBn96cqtx0S5hTFUneIUjcy8LsMY=;
	b=qNvHc7zFeb9ZBwiP3K1C6JBPYqV0ZlaKHUL6H/DpJh4ZcGLOiYBbD+UP0cDu2kjR3X
	dJQtNtEwodhrYSu1QTXLbDXs293V0bupK6WDgYKisn42j8/kSH6obuuuGF7GujpSWDjM
	aQiUZthXsnoX16jRvVViJwSoz+gxyaAs50kjwpI6hE/xVpc8GUuLZdOdRHDnQcAmHVoo
	v79AoD6KqLgq2VGb6PjVL8+pBe3KeuqPIhVnRDe68rN0Xmh9WG2Nvo1eXBO2/NUAgluy
	eIrCjC7iBquYNGxJl33BexcatUHr/CFWKbsyZoy4ifQ3CElPycrMcc9NsiB07FO3utcS
	8joQ==
MIME-Version: 1.0
X-Received: by 10.112.199.133 with SMTP id jk5mr39803165lbc.32.1436894702258; 
	Tue, 14 Jul 2015 10:25:02 -0700 (PDT)
Received: by 10.114.93.39 with HTTP; Tue, 14 Jul 2015 10:25:02 -0700 (PDT)
In-Reply-To: <CACLujjyMQ5ipSLYqFR4pt7KXWLrhoiEyY55phWPc8ooM_vGbVA@mail.gmail.com>
References: <1436639304-5365-1-git-send-email-luc.vanrompaey@gmail.com>
	<20150712130330.0ba74e02@opensuse.site>
	<CACLujjyMQ5ipSLYqFR4pt7KXWLrhoiEyY55phWPc8ooM_vGbVA@mail.gmail.com>
Date: Tue, 14 Jul 2015 19:25:02 +0200
Message-ID: <CACLujjwcZWKm6jEz2t+_cJs-ApZDgK+SqvE=s2xwQ6+icQ0Csw@mail.gmail.com>
Subject: Re: [PATCH 0/4] Implement the 'setkey' command to allow changing the
	keyboard map
From: Luc Van Rompaey <luc.vanrompaey@gmail.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Content-Type: multipart/alternative; boundary=001a11c264be4ed011051ad91e3a
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::22a
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Tue, 14 Jul 2015 17:25:15 -0000

--001a11c264be4ed011051ad91e3a
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Just a few quick notes:

   - I have just retried to integrate my 'setkey' and 'setnumpad' commands
   into my input terminal module, and it works.
   I have no idea what I did wrong when I tried it earlier on, but it
   obviously must have been something silly.
   - The INT16H/10H extended keyboard input call, used by my input terminal
   module, is not powerful enough to fully support a keymap.
   For instance, the Belgian keyboard layout uses quite a few <AltGr> (or
   <RightAlt>) key combinations for various characters, and the call doesn'=
t
   distinguish between <LeftAlt> and <RightAlt>.
   Furthermore, not all keys report their <Alt> combination. As a result,
   under the Belgian keyboard layout, there would be no way to input, for
   example, a backslash character.
   Of course, my 'setkey' command runs into similar problems, so that is
   not a perfect solution either.
   - Since it's a bit silly to replace one not entirely satisfying solution
   with another, I will not further pursue a solution that is based upon my
   input terminal modules; that really seems somewhat like a waste of time.
   Instead, I'll try and find out what is going wrong with 'at_keyboard', a=
nd
   see if I can fix it.
   - In any case, I can continue to use my input terminal for now, until I
   can work out a better option.


2015-07-12 14:25 GMT+02:00 Luc Van Rompaey <luc.vanrompaey@gmail.com>:

>
> 2015-07-12 12:03 GMT+02:00 Andrei Borzenkov <arvidjaar@gmail.com>:
>
>> =D0=92 Sat, 11 Jul 2015 20:28:20 +0200
>> Luc Van Rompaey <luc.vanrompaey@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=
=82:
>>
>> > Legacy GRUB had a 'setkey' command to remap the keyboard keys.
>> > GRUB2 no longer has this command.  Instead, it provides an 'at_keyboar=
d'
>> > input terminal module, which can load a GRUB keymap.
>> > Unfortunately, at least on the i386-pc platform, 'at_keyboard' is
>> problematic,
>> > in that it easily causes hangups.
>> >
>>
>> Do you have some more data? Fixing it would be preferable.
>>
>> For starters, the first keystroke after I activate 'at_keyboard', will
> not get processed, even though the countdown until automatic boot will ge=
t
> stopped.
> Further keystrokes are something of a hit-and-miss, until the system no
> longer responds to keyboard input.
> At that point, either some kind of crash will happen, after which the
> computer reboots, or I need to perform a hard reset (power cycle).
>
> If I do get to the point where I can chainload another GRUB copy (with a
> default config as automatically generated under, e.g., Debian or Ubuntu),
> then apparently, the keystrokes that didn't get processed earlier on,
> suddenly seem to be run, ... after which the system locks up, and a hard
> reset is, again, required.
>
> I would love to fix the 'at_keyboard' issue, and I will if I can. I canno=
t
> at this point promise anything, though. Plus, something less convoluted i=
s
> a great exercise to get a feel for the GRUB code.
>
> > For now, I'm unsure what needs to be done to fix 'at_keyboard', which i=
s
>> why
>> > I decided to look for a different solution.  Whether I can fix the
>> 'at_keyboard'
>> > input terminal, and in what time frame, remains to be seen.
>> >
>> > This patch set reintroduces a 'setkey' command, to support changing th=
e
>> keyboard
>> > map, similarly to what was possible under Legacy GRUB.
>> >
>>
>> GRUB2 already has framework for custom keyboard layouts. Why not reuse
>> grub_term_map_key() from keylayouts same as at_keyboard and
>> usb_keyboard do? Map scan code to GRUB_KEYBOARD_* and let
>> grub_term_map_key() to care about keyboard mapping. This has additional
>> advantage of supporting localized keyboard tables (your approach does
>> not, it only changes ASCII layouts).
>
>
> Hmm... good idea. I'll look into this. Thanks for the pointer.
>
>
>> > The first patch just makes a simple edit to a comment line in the
>> 'memory.h'
>> > header file.  It updates the URL for the 'bios_data_area.html' web
>> page, which
>> > contains helpful information about BIOS, and specifically, the keyboar=
d
>> > interface.
>> >
>>
>> You already sent this one, it hardly belongs to this patch series.
>>
>
> Sorry about that.
>
>>
>> > The second patch implements the 'nusetkey' module, which provides the
>> 'setkey'
>> > command. In addition, it provides a 'setnumpad' command, to change the
>> > behavior of the numeric keypad.
>> >
>>
>> Why NumLock is not sufficient?
>>
>
> NumLock is 'sufficient' in that it works.
> I implemented the 'always output numeric character' feature because I fin=
d
> it annoying that the numeric keypad doesn't produce numeric characters by
> default.
> The BIOS of my laptop doesn't offer me the option of automatically turnin=
g
> NumLock on, which is an added annoyance.
> And, last but not least, my laptop doesn't have a NumLock LED, so I canno=
t
> even visually verify if NumLock is on or off.
>
> I use the numeric keypad only ever to get numeric characters anyway (whic=
h
> is what it should be there for in the first place, in my not so humble
> opinion), and since the feature was pretty easy to implement, I decided t=
o
> go for it.
>
>>
>> > The third patch implements the 'nuconsole' input terminal, which works
>> in
>> > conjunction with the 'nusetkey' module to support keyboard map changes=
.
>> >
>>
>> Making them two different modules in your case is pointless; nuconsole
>> cannot work without nusetkey and nusetkey is used only by nuconsole.
>>
>
> I won't disagree that it seems pointless.
> In fact, I initially wanted to integrate all of my code in one module, bu=
t
> that didn't work.
> I got some kind of error about some out-of-memory or table-full condition=
,
> or some such (don't remember exactly; failed to take notes).
> It seemed to me that terminal input and/or output modules couldn't provid=
e
> their own commands.
> I may be wrong, though, in which case I must have done something awfully
> stupid.
>
>
>> Also, something like ext_keyboard would probably be more appropriate.
>>
>
> Agreed.. will go for the 'ext_keyboard' name.
>
>>
>> > Finally, the fourth patch provides updates to the GRUB manual.
>> > It documents the 'keymap' command (which loads a keyboard map for use =
by
>> > the 'at_keyboard' or 'usb_keyboard' input terminals), plus the 'setkey=
'
>> and
>> > 'setnumpad' commands implemented by the 'nusetkey' module.
>> >
>> > Luc Van Rompaey (4):
>> >   update URL to bios_data_area.html on comment line
>> >   implement the nusetkey module
>> >   implement the nuconsole input terminal
>> >   add documentation for keymap, setkey, and setnumpad commands
>> >
>> >  docs/grub.texi                        | 150 +++++++++
>> >  grub-core/Makefile.core.def           |  12 +
>> >  grub-core/commands/i386/pc/nusetkey.c | 583
>> ++++++++++++++++++++++++++++++++++
>> >  grub-core/term/i386/pc/nuconsole.c    | 111 +++++++
>> >  include/grub/i386/pc/memory.h         |   2 +-
>> >  include/grub/i386/pc/nusetkey.h       |  25 ++
>> >  6 files changed, 882 insertions(+), 1 deletion(-)
>> >  create mode 100644 grub-core/commands/i386/pc/nusetkey.c
>> >  create mode 100644 grub-core/term/i386/pc/nuconsole.c
>> >  create mode 100644 include/grub/i386/pc/nusetkey.h
>> >
>>
>>
>

--001a11c264be4ed011051ad91e3a
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Just a few quick notes:<br><ul><li>I have just retried to =
integrate my &#39;setkey&#39; and &#39;setnumpad&#39; commands into my inpu=
t terminal module, and it works.<br>I have no idea what I did wrong when I =
tried it earlier on, but it obviously must have been something silly.</li><=
li>The INT16H/10H extended keyboard input call, used by my input terminal m=
odule, is not powerful enough to fully support a keymap.<br>For instance, t=
he Belgian keyboard layout uses quite a few &lt;AltGr&gt; (or &lt;RightAlt&=
gt;) key combinations for various characters, and the call doesn&#39;t dist=
inguish between &lt;LeftAlt&gt; and &lt;RightAlt&gt;.<br>Furthermore, not a=
ll keys report their &lt;Alt&gt; combination. As a result, under the Belgia=
n keyboard layout, there would be no way to input, for example, a backslash=
 character.<br>Of course, my &#39;setkey&#39; command runs into similar pro=
blems, so that is not a perfect solution either.</li><li>Since it&#39;s a b=
it silly to replace one not entirely satisfying solution with another, I wi=
ll not further pursue a solution that is based upon my input terminal modul=
es; that really seems somewhat like a waste of time. Instead, I&#39;ll try =
and find out what is going wrong with &#39;at_keyboard&#39;, and see if I c=
an fix it.</li><li>In any case, I can continue to use my input terminal for=
 now, until I can work out a better option.<br></li></ul></div><div class=
=3D"gmail_extra"><br><div class=3D"gmail_quote">2015-07-12 14:25 GMT+02:00 =
Luc Van Rompaey <span dir=3D"ltr">&lt;<a href=3D"mailto:luc.vanrompaey@gmai=
l.com" target=3D"_blank">luc.vanrompaey@gmail.com</a>&gt;</span>:<br><block=
quote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc=
 solid;padding-left:1ex"><div dir=3D"ltr"><div class=3D"gmail_extra"><br><d=
iv class=3D"gmail_quote"><span class=3D"">2015-07-12 12:03 GMT+02:00 Andrei=
 Borzenkov <span dir=3D"ltr">&lt;<a href=3D"mailto:arvidjaar@gmail.com" tar=
get=3D"_blank">arvidjaar@gmail.com</a>&gt;</span>:<br><blockquote class=3D"=
gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(20=
4,204,204);padding-left:1ex">=D0=92 Sat, 11 Jul 2015 20:28:20 +0200<br>
Luc Van Rompaey &lt;<a href=3D"mailto:luc.vanrompaey@gmail.com" target=3D"_=
blank">luc.vanrompaey@gmail.com</a>&gt; =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
<span><br>
&gt; Legacy GRUB had a &#39;setkey&#39; command to remap the keyboard keys.=
<br>
&gt; GRUB2 no longer has this command.=C2=A0 Instead, it provides an &#39;a=
t_keyboard&#39;<br>
&gt; input terminal module, which can load a GRUB keymap.<br>
&gt; Unfortunately, at least on the i386-pc platform, &#39;at_keyboard&#39;=
 is problematic,<br>
&gt; in that it easily causes hangups.<br>
&gt;<br>
<br>
</span>Do you have some more data? Fixing it would be preferable.<br>
<span><br></span></blockquote></span><div>For starters, the first keystroke=
 after I activate &#39;at_keyboard&#39;, will not get processed, even thoug=
h the countdown until automatic boot will get stopped.<br></div><div>Furthe=
r keystrokes are something of a hit-and-miss, until the system no longer re=
sponds to keyboard input.<br></div><div>At that point, either some kind of =
crash will happen, after which the computer reboots, or I need to perform a=
 hard reset (power cycle).<br><br></div><div>If I do get to the point where=
 I can chainload another GRUB copy (with a default config as automatically =
generated under, e.g., Debian or Ubuntu), then apparently, the keystrokes t=
hat didn&#39;t get processed earlier on, suddenly seem to be run, ... after=
 which the system locks up, and a hard reset is, again, required.<br><br></=
div><div>I would love to fix the &#39;at_keyboard&#39; issue, and I will if=
 I can. I cannot at this point promise anything, though. Plus, something le=
ss convoluted is a great exercise to get a feel for the GRUB code.<br></div=
><span class=3D""><div><br></div><blockquote class=3D"gmail_quote" style=3D=
"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-le=
ft:1ex"><span>
&gt; For now, I&#39;m unsure what needs to be done to fix &#39;at_keyboard&=
#39;, which is why<br>
&gt; I decided to look for a different solution.=C2=A0 Whether I can fix th=
e &#39;at_keyboard&#39;<br>
&gt; input terminal, and in what time frame, remains to be seen.<br>
&gt;<br>
&gt; This patch set reintroduces a &#39;setkey&#39; command, to support cha=
nging the keyboard<br>
&gt; map, similarly to what was possible under Legacy GRUB.<br>
&gt;<br>
<br>
</span>GRUB2 already has framework for custom keyboard layouts. Why not reu=
se<br>
grub_term_map_key() from keylayouts same as at_keyboard and<br>
usb_keyboard do? Map scan code to GRUB_KEYBOARD_* and let<br>
grub_term_map_key() to care about keyboard mapping. This has additional<br>
advantage of supporting localized keyboard tables (your approach does<br>
not, it only changes ASCII layouts).=C2=A0</blockquote></span><div><br>Hmm.=
.. good idea. I&#39;ll look into this. Thanks for the pointer.<br>=C2=A0<br=
></div><span class=3D""><blockquote class=3D"gmail_quote" style=3D"margin:0=
px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex"><=
span>
&gt; The first patch just makes a simple edit to a comment line in the &#39=
;memory.h&#39;<br>
&gt; header file.=C2=A0 It updates the URL for the &#39;bios_data_area.html=
&#39; web page, which<br>
&gt; contains helpful information about BIOS, and specifically, the keyboar=
d<br>
&gt; interface.<br>
&gt;<br>
<br>
</span>You already sent this one, it hardly belongs to this patch series.<b=
r></blockquote><div><br></div></span><div>Sorry about that. <br></div><span=
 class=3D""><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0=
.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">
<span><br>
&gt; The second patch implements the &#39;nusetkey&#39; module, which provi=
des the &#39;setkey&#39;<br>
&gt; command. In addition, it provides a &#39;setnumpad&#39; command, to ch=
ange the<br>
&gt; behavior of the numeric keypad.<br>
&gt;<br>
<br>
</span>Why NumLock is not sufficient?<br></blockquote><div><br></div></span=
><div>NumLock is &#39;sufficient&#39; in that it works.<br></div><div>I imp=
lemented the &#39;always output numeric character&#39; feature because I fi=
nd it annoying that the numeric keypad doesn&#39;t produce numeric characte=
rs by default.<br></div><div>The BIOS of my laptop doesn&#39;t offer me the=
 option of automatically turning NumLock on, which is an added annoyance.<b=
r></div><div>And, last but not least, my laptop doesn&#39;t have a NumLock =
LED, so I cannot even visually verify if NumLock is on or off.<br><br></div=
><div>I use the numeric keypad only ever to get numeric characters anyway (=
which is what it should be there for in the first place, in my not so humbl=
e opinion), and since the feature was pretty easy to implement, I decided t=
o go for it.<br></div><span class=3D""><blockquote class=3D"gmail_quote" st=
yle=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padd=
ing-left:1ex">
<span><br>
&gt; The third patch implements the &#39;nuconsole&#39; input terminal, whi=
ch works in<br>
&gt; conjunction with the &#39;nusetkey&#39; module to support keyboard map=
 changes.<br>
&gt;<br>
<br>
</span>Making them two different modules in your case is pointless; nuconso=
le<br>
cannot work without nusetkey and nusetkey is used only by nuconsole.<br>
</blockquote></span><div><div><br></div><div>I won&#39;t disagree that it s=
eems pointless.<br></div><div>In fact, I initially wanted to integrate all =
of my code in one module, but that didn&#39;t work.<br></div><div>I
 got some kind of error about some out-of-memory or table-full=20
condition, or some such (don&#39;t remember exactly; failed to take notes).=
<br></div><div>It seemed to me that terminal input and/or output modules co=
uldn&#39;t provide their own commands.<br></div><div>I may be wrong, though=
, in which case I must have done something awfully stupid.<br></div>=C2=A0<=
/div><span class=3D""><blockquote class=3D"gmail_quote" style=3D"margin:0px=
 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">Als=
o, something like ext_keyboard would probably be more appropriate.<br></blo=
ckquote><br></span>Agreed.. will go for the &#39;ext_keyboard&#39; name.<sp=
an class=3D""><br><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px=
 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">
<div><div><br>
&gt; Finally, the fourth patch provides updates to the GRUB manual.<br>
&gt; It documents the &#39;keymap&#39; command (which loads a keyboard map =
for use by<br>
&gt; the &#39;at_keyboard&#39; or &#39;usb_keyboard&#39; input terminals), =
plus the &#39;setkey&#39; and<br>
&gt; &#39;setnumpad&#39; commands implemented by the &#39;nusetkey&#39; mod=
ule.<br>
&gt;<br>
&gt; Luc Van Rompaey (4):<br>
&gt;=C2=A0 =C2=A0update URL to bios_data_area.html on comment line<br>
&gt;=C2=A0 =C2=A0implement the nusetkey module<br>
&gt;=C2=A0 =C2=A0implement the nuconsole input terminal<br>
&gt;=C2=A0 =C2=A0add documentation for keymap, setkey, and setnumpad comman=
ds<br>
&gt;<br>
&gt;=C2=A0 docs/grub.texi=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 | 150 +++++++++<br>
&gt;=C2=A0 grub-core/Makefile.core.def=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0|=C2=A0 12 +<br>
&gt;=C2=A0 grub-core/commands/i386/pc/nusetkey.c | 583 ++++++++++++++++++++=
++++++++++++++<br>
&gt;=C2=A0 grub-core/term/i386/pc/nuconsole.c=C2=A0 =C2=A0 | 111 +++++++<br=
>
&gt;=C2=A0 include/grub/i386/pc/memory.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=
=C2=A0 =C2=A02 +-<br>
&gt;=C2=A0 include/grub/i386/pc/nusetkey.h=C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=
=A0 25 ++<br>
&gt;=C2=A0 6 files changed, 882 insertions(+), 1 deletion(-)<br>
&gt;=C2=A0 create mode 100644 grub-core/commands/i386/pc/nusetkey.c<br>
&gt;=C2=A0 create mode 100644 grub-core/term/i386/pc/nuconsole.c<br>
&gt;=C2=A0 create mode 100644 include/grub/i386/pc/nusetkey.h<br>
&gt;<br>
<br>
</div></div></blockquote></span></div><br></div></div>
</blockquote></div><br></div>

--001a11c264be4ed011051ad91e3a--

