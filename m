Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZF5RQ-0003f8-LL
	for mharc-grub-devel@gnu.org; Tue, 14 Jul 2015 15:00:32 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47815)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZF5RM-0003eX-61
	for grub-devel@gnu.org; Tue, 14 Jul 2015 15:00:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZF5RJ-0002E1-Sb
	for grub-devel@gnu.org; Tue, 14 Jul 2015 15:00:28 -0400
Received: from mail-wi0-x229.google.com ([2a00:1450:400c:c05::229]:35071)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZF5RJ-0002Bi-Eu
	for grub-devel@gnu.org; Tue, 14 Jul 2015 15:00:25 -0400
Received: by wiga1 with SMTP id a1so108107851wig.0
	for <grub-devel@gnu.org>; Tue, 14 Jul 2015 12:00:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=uEY79VCEWX3x0D+IMoITH3YDrt1znTYjq3iFsuAgct8=;
	b=UjjIqSZ+pW7heZRa/H8/VTknzTFaylXcd5+xZT+bdcv+7OZmIvnxSkAEt5YYy1Yh9E
	4SnRjd/Www4ErRnnBrJEZKFZ4+ER8Hja4eb3kQHePFkJYq8fAuV1rwGVej7h1Oma+K4y
	6xFrEvCgvmjT1Cf+jDkYbNyTSh/NTVNT2xRJhGpajyJCPeYMek60d5E8OaEwUTA60Lwn
	8gxwZtSoKL2xgyPojhWml+U8zILXpvDniKatKiHlW9b68oEYDgr5FcNSzSbTidoItMhe
	THK8Z2IOtmSKFg/eatg5G9M/fGVPw4uFXSq7yYQ6GqzdhjctsVkPgcEnIHFUcz+QaY8k
	QXWQ==
MIME-Version: 1.0
X-Received: by 10.194.78.14 with SMTP id x14mr261703wjw.48.1436900424067; Tue,
	14 Jul 2015 12:00:24 -0700 (PDT)
Received: by 10.27.175.106 with HTTP; Tue, 14 Jul 2015 12:00:23 -0700 (PDT)
Received: by 10.27.175.106 with HTTP; Tue, 14 Jul 2015 12:00:23 -0700 (PDT)
In-Reply-To: <CACLujjwcZWKm6jEz2t+_cJs-ApZDgK+SqvE=s2xwQ6+icQ0Csw@mail.gmail.com>
References: <1436639304-5365-1-git-send-email-luc.vanrompaey@gmail.com>
	<20150712130330.0ba74e02@opensuse.site>
	<CACLujjyMQ5ipSLYqFR4pt7KXWLrhoiEyY55phWPc8ooM_vGbVA@mail.gmail.com>
	<CACLujjwcZWKm6jEz2t+_cJs-ApZDgK+SqvE=s2xwQ6+icQ0Csw@mail.gmail.com>
Date: Tue, 14 Jul 2015 21:00:23 +0200
Message-ID: <CAEaD8JPbsCw-uy6tdd1gEJLEdwSgBVf9-Vsv1OVn60bZrt1mng@mail.gmail.com>
Subject: Re: [PATCH 0/4] Implement the 'setkey' command to allow changing the
	keyboard map
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7bfd05b45aaf1d051ada73d9
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::229
Cc: Andrey Borzenkov <arvidjaar@gmail.com>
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
X-List-Received-Date: Tue, 14 Jul 2015 19:00:30 -0000

--047d7bfd05b45aaf1d051ada73d9
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le 14 juil. 2015 19:25, "Luc Van Rompaey" <luc.vanrompaey@gmail.com> a
=C3=A9crit :
>
> Just a few quick notes:
> I have just retried to integrate my 'setkey' and 'setnumpad' commands
into my input terminal module, and it works.
> I have no idea what I did wrong when I tried it earlier on, but it
obviously must have been something silly.
> The INT16H/10H extended keyboard input call, used by my input terminal
module, is not powerful enough to fully support a keymap.
> For instance, the Belgian keyboard layout uses quite a few <AltGr> (or
<RightAlt>) key combinations for various characters, and the call doesn't
distinguish between <LeftAlt> and <RightAlt>.
> Furthermore, not all keys report their <Alt> combination. As a result,
under the Belgian keyboard layout, there would be no way to input, for
example, a backslash character.
Yep. I've run into the same problem when I was investigating possibility of
keymap with BIOS. Only few keyboards end up functional under those
restrictions. You might have better luck of you read some of this data from
BDA directly.
I have few others comments as to code style but I skip them as I'm not even
sure it's a viable solution at all.
> Of course, my 'setkey' command runs into similar problems, so that is not
a perfect solution either.
> Since it's a bit silly to replace one not entirely satisfying solution
with another, I will not further pursue a solution that is based upon my
input terminal modules; that really seems somewhat like a waste of time.
Instead, I'll try and find out what is going wrong with 'at_keyboard', and
see if I can fix it.

Most likely you just need to add code to disable keyboard inferior INT1
AFAIR
> In any case, I can continue to use my input terminal for now, until I can
work out a better option.
>
> 2015-07-12 14:25 GMT+02:00 Luc Van Rompaey <luc.vanrompaey@gmail.com>:
>>
>>
>> 2015-07-12 12:03 GMT+02:00 Andrei Borzenkov <arvidjaar@gmail.com>:
>>>
>>> =D0=92 Sat, 11 Jul 2015 20:28:20 +0200
>>> Luc Van Rompaey <luc.vanrompaey@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=
=82:
>>>
>>> > Legacy GRUB had a 'setkey' command to remap the keyboard keys.
>>> > GRUB2 no longer has this command.  Instead, it provides an
'at_keyboard'
>>> > input terminal module, which can load a GRUB keymap.
>>> > Unfortunately, at least on the i386-pc platform, 'at_keyboard' is
problematic,
>>> > in that it easily causes hangups.
>>> >
>>>
>>> Do you have some more data? Fixing it would be preferable.
>>>
>> For starters, the first keystroke after I activate 'at_keyboard', will
not get processed, even though the countdown until automatic boot will get
stopped.
>> Further keystrokes are something of a hit-and-miss, until the system no
longer responds to keyboard input.
>> At that point, either some kind of crash will happen, after which the
computer reboots, or I need to perform a hard reset (power cycle).
>>
>> If I do get to the point where I can chainload another GRUB copy (with a
default config as automatically generated under, e.g., Debian or Ubuntu),
then apparently, the keystrokes that didn't get processed earlier on,
suddenly seem to be run, ... after which the system locks up, and a hard
reset is, again, required.
>>
>> I would love to fix the 'at_keyboard' issue, and I will if I can. I
cannot at this point promise anything, though. Plus, something less
convoluted is a great exercise to get a feel for the GRUB code.
>>
>>> > For now, I'm unsure what needs to be done to fix 'at_keyboard', which
is why
>>> > I decided to look for a different solution.  Whether I can fix the
'at_keyboard'
>>> > input terminal, and in what time frame, remains to be seen.
>>> >
>>> > This patch set reintroduces a 'setkey' command, to support changing
the keyboard
>>> > map, similarly to what was possible under Legacy GRUB.
>>> >
>>>
>>> GRUB2 already has framework for custom keyboard layouts. Why not reuse
>>> grub_term_map_key() from keylayouts same as at_keyboard and
>>> usb_keyboard do? Map scan code to GRUB_KEYBOARD_* and let
>>> grub_term_map_key() to care about keyboard mapping. This has additional
>>> advantage of supporting localized keyboard tables (your approach does
>>> not, it only changes ASCII layouts).
>>
>>
>> Hmm... good idea. I'll look into this. Thanks for the pointer.
>>
>>>
>>> > The first patch just makes a simple edit to a comment line in the
'memory.h'
>>> > header file.  It updates the URL for the 'bios_data_area.html' web
page, which
>>> > contains helpful information about BIOS, and specifically, the
keyboard
>>> > interface.
>>> >
>>>
>>> You already sent this one, it hardly belongs to this patch series.
>>
>>
>> Sorry about that.
>>>
>>>
>>> > The second patch implements the 'nusetkey' module, which provides the
'setkey'
>>> > command. In addition, it provides a 'setnumpad' command, to change th=
e
>>> > behavior of the numeric keypad.
>>> >
>>>
>>> Why NumLock is not sufficient?
>>
>>
>> NumLock is 'sufficient' in that it works.
>> I implemented the 'always output numeric character' feature because I
find it annoying that the numeric keypad doesn't produce numeric characters
by default.
>> The BIOS of my laptop doesn't offer me the option of automatically
turning NumLock on, which is an added annoyance.
>> And, last but not least, my laptop doesn't have a NumLock LED, so I
cannot even visually verify if NumLock is on or off.
>>
>> I use the numeric keypad only ever to get numeric characters anyway
(which is what it should be there for in the first place, in my not so
humble opinion), and since the feature was pretty easy to implement, I
decided to go for it.
>>>
>>>
>>> > The third patch implements the 'nuconsole' input terminal, which
works in
>>> > conjunction with the 'nusetkey' module to support keyboard map
changes.
>>> >
>>>
>>> Making them two different modules in your case is pointless; nuconsole
>>> cannot work without nusetkey and nusetkey is used only by nuconsole.
>>
>>
>> I won't disagree that it seems pointless.
>> In fact, I initially wanted to integrate all of my code in one module,
but that didn't work.
>> I got some kind of error about some out-of-memory or table-full
condition, or some such (don't remember exactly; failed to take notes).
>> It seemed to me that terminal input and/or output modules couldn't
provide their own commands.
>> I may be wrong, though, in which case I must have done something awfully
stupid.
>>
>>>
>>> Also, something like ext_keyboard would probably be more appropriate.
>>
>>
>> Agreed.. will go for the 'ext_keyboard' name.
>>>
>>>
>>> > Finally, the fourth patch provides updates to the GRUB manual.
>>> > It documents the 'keymap' command (which loads a keyboard map for use
by
>>> > the 'at_keyboard' or 'usb_keyboard' input terminals), plus the
'setkey' and
>>> > 'setnumpad' commands implemented by the 'nusetkey' module.
>>> >
>>> > Luc Van Rompaey (4):
>>> >   update URL to bios_data_area.html on comment line
>>> >   implement the nusetkey module
>>> >   implement the nuconsole input terminal
>>> >   add documentation for keymap, setkey, and setnumpad commands
>>> >
>>> >  docs/grub.texi                        | 150 +++++++++
>>> >  grub-core/Makefile.core.def           |  12 +
>>> >  grub-core/commands/i386/pc/nusetkey.c | 583
++++++++++++++++++++++++++++++++++
>>> >  grub-core/term/i386/pc/nuconsole.c    | 111 +++++++
>>> >  include/grub/i386/pc/memory.h         |   2 +-
>>> >  include/grub/i386/pc/nusetkey.h       |  25 ++
>>> >  6 files changed, 882 insertions(+), 1 deletion(-)
>>> >  create mode 100644 grub-core/commands/i386/pc/nusetkey.c
>>> >  create mode 100644 grub-core/term/i386/pc/nuconsole.c
>>> >  create mode 100644 include/grub/i386/pc/nusetkey.h
>>> >
>>>
>>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--047d7bfd05b45aaf1d051ada73d9
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr"><br>
Le=C2=A014 juil. 2015 19:25, &quot;Luc Van Rompaey&quot; &lt;<a href=3D"mai=
lto:luc.vanrompaey@gmail.com">luc.vanrompaey@gmail.com</a>&gt; a =C3=A9crit=
=C2=A0:<br>
&gt;<br>
&gt; Just a few quick notes:<br>
&gt; I have just retried to integrate my &#39;setkey&#39; and &#39;setnumpa=
d&#39; commands into my input terminal module, and it works.<br>
&gt; I have no idea what I did wrong when I tried it earlier on, but it obv=
iously must have been something silly.<br>
&gt; The INT16H/10H extended keyboard input call, used by my input terminal=
 module, is not powerful enough to fully support a keymap.<br>
&gt; For instance, the Belgian keyboard layout uses quite a few &lt;AltGr&g=
t; (or &lt;RightAlt&gt;) key combinations for various characters, and the c=
all doesn&#39;t distinguish between &lt;LeftAlt&gt; and &lt;RightAlt&gt;.<b=
r>
&gt; Furthermore, not all keys report their &lt;Alt&gt; combination. As a r=
esult, under the Belgian keyboard layout, there would be no way to input, f=
or example, a backslash character.<br>
Yep. I&#39;ve run into the same problem when I was investigating possibilit=
y of keymap with BIOS. Only few keyboards end up functional under those res=
trictions. You might have better luck of you read some of this data from BD=
A directly.<br>
I have few others comments as to code style but I skip them as I&#39;m not =
even sure it&#39;s a viable solution at all.<br>
&gt; Of course, my &#39;setkey&#39; command runs into similar problems, so =
that is not a perfect solution either.<br>
&gt; Since it&#39;s a bit silly to replace one not entirely satisfying solu=
tion with another, I will not further pursue a solution that is based upon =
my input terminal modules; that really seems somewhat like a waste of time.=
 Instead, I&#39;ll try and find out what is going wrong with &#39;at_keyboa=
rd&#39;, and see if I can fix it.</p>
<p dir=3D"ltr">Most likely you just need to add code to disable keyboard in=
ferior INT1 AFAIR<br>
&gt; In any case, I can continue to use my input terminal for now, until I =
can work out a better option.<br>
&gt;<br>
&gt; 2015-07-12 14:25 GMT+02:00 Luc Van Rompaey &lt;<a href=3D"mailto:luc.v=
anrompaey@gmail.com">luc.vanrompaey@gmail.com</a>&gt;:<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt; 2015-07-12 12:03 GMT+02:00 Andrei Borzenkov &lt;<a href=3D"mailto:=
arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt;:<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; =D0=92 Sat, 11 Jul 2015 20:28:20 +0200<br>
&gt;&gt;&gt; Luc Van Rompaey &lt;<a href=3D"mailto:luc.vanrompaey@gmail.com=
">luc.vanrompaey@gmail.com</a>&gt; =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; &gt; Legacy GRUB had a &#39;setkey&#39; command to remap the k=
eyboard keys.<br>
&gt;&gt;&gt; &gt; GRUB2 no longer has this command.=C2=A0 Instead, it provi=
des an &#39;at_keyboard&#39;<br>
&gt;&gt;&gt; &gt; input terminal module, which can load a GRUB keymap.<br>
&gt;&gt;&gt; &gt; Unfortunately, at least on the i386-pc platform, &#39;at_=
keyboard&#39; is problematic,<br>
&gt;&gt;&gt; &gt; in that it easily causes hangups.<br>
&gt;&gt;&gt; &gt;<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; Do you have some more data? Fixing it would be preferable.<br>
&gt;&gt;&gt;<br>
&gt;&gt; For starters, the first keystroke after I activate &#39;at_keyboar=
d&#39;, will not get processed, even though the countdown until automatic b=
oot will get stopped.<br>
&gt;&gt; Further keystrokes are something of a hit-and-miss, until the syst=
em no longer responds to keyboard input.<br>
&gt;&gt; At that point, either some kind of crash will happen, after which =
the computer reboots, or I need to perform a hard reset (power cycle).<br>
&gt;&gt;<br>
&gt;&gt; If I do get to the point where I can chainload another GRUB copy (=
with a default config as automatically generated under, e.g., Debian or Ubu=
ntu), then apparently, the keystrokes that didn&#39;t get processed earlier=
 on, suddenly seem to be run, ... after which the system locks up, and a ha=
rd reset is, again, required.<br>
&gt;&gt;<br>
&gt;&gt; I would love to fix the &#39;at_keyboard&#39; issue, and I will if=
 I can. I cannot at this point promise anything, though. Plus, something le=
ss convoluted is a great exercise to get a feel for the GRUB code.<br>
&gt;&gt;<br>
&gt;&gt;&gt; &gt; For now, I&#39;m unsure what needs to be done to fix &#39=
;at_keyboard&#39;, which is why<br>
&gt;&gt;&gt; &gt; I decided to look for a different solution.=C2=A0 Whether=
 I can fix the &#39;at_keyboard&#39;<br>
&gt;&gt;&gt; &gt; input terminal, and in what time frame, remains to be see=
n.<br>
&gt;&gt;&gt; &gt;<br>
&gt;&gt;&gt; &gt; This patch set reintroduces a &#39;setkey&#39; command, t=
o support changing the keyboard<br>
&gt;&gt;&gt; &gt; map, similarly to what was possible under Legacy GRUB.<br=
>
&gt;&gt;&gt; &gt;<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; GRUB2 already has framework for custom keyboard layouts. Why n=
ot reuse<br>
&gt;&gt;&gt; grub_term_map_key() from keylayouts same as at_keyboard and<br=
>
&gt;&gt;&gt; usb_keyboard do? Map scan code to GRUB_KEYBOARD_* and let<br>
&gt;&gt;&gt; grub_term_map_key() to care about keyboard mapping. This has a=
dditional<br>
&gt;&gt;&gt; advantage of supporting localized keyboard tables (your approa=
ch does<br>
&gt;&gt;&gt; not, it only changes ASCII layouts).=C2=A0<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt; Hmm... good idea. I&#39;ll look into this. Thanks for the pointer.=
<br>
&gt;&gt; =C2=A0<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; &gt; The first patch just makes a simple edit to a comment lin=
e in the &#39;memory.h&#39;<br>
&gt;&gt;&gt; &gt; header file.=C2=A0 It updates the URL for the &#39;bios_d=
ata_area.html&#39; web page, which<br>
&gt;&gt;&gt; &gt; contains helpful information about BIOS, and specifically=
, the keyboard<br>
&gt;&gt;&gt; &gt; interface.<br>
&gt;&gt;&gt; &gt;<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; You already sent this one, it hardly belongs to this patch ser=
ies.<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt; Sorry about that. <br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; &gt; The second patch implements the &#39;nusetkey&#39; module=
, which provides the &#39;setkey&#39;<br>
&gt;&gt;&gt; &gt; command. In addition, it provides a &#39;setnumpad&#39; c=
ommand, to change the<br>
&gt;&gt;&gt; &gt; behavior of the numeric keypad.<br>
&gt;&gt;&gt; &gt;<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; Why NumLock is not sufficient?<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt; NumLock is &#39;sufficient&#39; in that it works.<br>
&gt;&gt; I implemented the &#39;always output numeric character&#39; featur=
e because I find it annoying that the numeric keypad doesn&#39;t produce nu=
meric characters by default.<br>
&gt;&gt; The BIOS of my laptop doesn&#39;t offer me the option of automatic=
ally turning NumLock on, which is an added annoyance.<br>
&gt;&gt; And, last but not least, my laptop doesn&#39;t have a NumLock LED,=
 so I cannot even visually verify if NumLock is on or off.<br>
&gt;&gt;<br>
&gt;&gt; I use the numeric keypad only ever to get numeric characters anywa=
y (which is what it should be there for in the first place, in my not so hu=
mble opinion), and since the feature was pretty easy to implement, I decide=
d to go for it.<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; &gt; The third patch implements the &#39;nuconsole&#39; input =
terminal, which works in<br>
&gt;&gt;&gt; &gt; conjunction with the &#39;nusetkey&#39; module to support=
 keyboard map changes.<br>
&gt;&gt;&gt; &gt;<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; Making them two different modules in your case is pointless; n=
uconsole<br>
&gt;&gt;&gt; cannot work without nusetkey and nusetkey is used only by nuco=
nsole.<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt; I won&#39;t disagree that it seems pointless.<br>
&gt;&gt; In fact, I initially wanted to integrate all of my code in one mod=
ule, but that didn&#39;t work.<br>
&gt;&gt; I got some kind of error about some out-of-memory or table-full co=
ndition, or some such (don&#39;t remember exactly; failed to take notes).<b=
r>
&gt;&gt; It seemed to me that terminal input and/or output modules couldn&#=
39;t provide their own commands.<br>
&gt;&gt; I may be wrong, though, in which case I must have done something a=
wfully stupid.<br>
&gt;&gt; =C2=A0<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; Also, something like ext_keyboard would probably be more appro=
priate.<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt; Agreed.. will go for the &#39;ext_keyboard&#39; name.<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; &gt; Finally, the fourth patch provides updates to the GRUB ma=
nual.<br>
&gt;&gt;&gt; &gt; It documents the &#39;keymap&#39; command (which loads a =
keyboard map for use by<br>
&gt;&gt;&gt; &gt; the &#39;at_keyboard&#39; or &#39;usb_keyboard&#39; input=
 terminals), plus the &#39;setkey&#39; and<br>
&gt;&gt;&gt; &gt; &#39;setnumpad&#39; commands implemented by the &#39;nuse=
tkey&#39; module.<br>
&gt;&gt;&gt; &gt;<br>
&gt;&gt;&gt; &gt; Luc Van Rompaey (4):<br>
&gt;&gt;&gt; &gt;=C2=A0 =C2=A0update URL to bios_data_area.html on comment =
line<br>
&gt;&gt;&gt; &gt;=C2=A0 =C2=A0implement the nusetkey module<br>
&gt;&gt;&gt; &gt;=C2=A0 =C2=A0implement the nuconsole input terminal<br>
&gt;&gt;&gt; &gt;=C2=A0 =C2=A0add documentation for keymap, setkey, and set=
numpad commands<br>
&gt;&gt;&gt; &gt;<br>
&gt;&gt;&gt; &gt;=C2=A0 docs/grub.texi=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 | 150 +++++++++<br>
&gt;&gt;&gt; &gt;=C2=A0 grub-core/Makefile.core.def=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0|=C2=A0 12 +<br>
&gt;&gt;&gt; &gt;=C2=A0 grub-core/commands/i386/pc/nusetkey.c | 583 +++++++=
+++++++++++++++++++++++++++<br>
&gt;&gt;&gt; &gt;=C2=A0 grub-core/term/i386/pc/nuconsole.c=C2=A0 =C2=A0 | 1=
11 +++++++<br>
&gt;&gt;&gt; &gt;=C2=A0 include/grub/i386/pc/memory.h=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0|=C2=A0 =C2=A02 +-<br>
&gt;&gt;&gt; &gt;=C2=A0 include/grub/i386/pc/nusetkey.h=C2=A0 =C2=A0 =C2=A0=
 =C2=A0|=C2=A0 25 ++<br>
&gt;&gt;&gt; &gt;=C2=A0 6 files changed, 882 insertions(+), 1 deletion(-)<b=
r>
&gt;&gt;&gt; &gt;=C2=A0 create mode 100644 grub-core/commands/i386/pc/nuset=
key.c<br>
&gt;&gt;&gt; &gt;=C2=A0 create mode 100644 grub-core/term/i386/pc/nuconsole=
.c<br>
&gt;&gt;&gt; &gt;=C2=A0 create mode 100644 include/grub/i386/pc/nusetkey.h<=
br>
&gt;&gt;&gt; &gt;<br>
&gt;&gt;&gt;<br>
&gt;&gt;<br>
&gt;<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">https://=
lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt;<br>
</p>

--047d7bfd05b45aaf1d051ada73d9--

