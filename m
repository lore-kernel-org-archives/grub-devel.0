Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1i36MZ-0000by-0L
	for mharc-grub-devel@gnu.org; Wed, 28 Aug 2019 18:24:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42841)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <mica.perso@gmail.com>) id 1i36MT-0000br-2e
 for grub-devel@gnu.org; Wed, 28 Aug 2019 18:24:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <mica.perso@gmail.com>) id 1i36MR-0002JZ-Cs
 for grub-devel@gnu.org; Wed, 28 Aug 2019 18:24:16 -0400
Received: from relay11.mail.gandi.net ([217.70.178.231]:55591)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <mica.perso@gmail.com>)
 id 1i36MR-0002Gm-1u
 for grub-devel@gnu.org; Wed, 28 Aug 2019 18:24:15 -0400
Received: from [10.154.80.172] (unknown [80.215.221.12])
 (Authenticated sender: perso@michaelbideau.net)
 by relay11.mail.gandi.net (Postfix) with ESMTPSA id 121D5100002;
 Wed, 28 Aug 2019 22:24:11 +0000 (UTC)
Date: Thu, 29 Aug 2019 00:24:08 +0200
In-Reply-To: <81599555-612e-fb2d-84d6-708f5c38c6fa@molgen.mpg.de>
References: <9AF3595C-1B98-4368-82AE-29EC48B4030B@gmail.com>
 <81599555-612e-fb2d-84d6-708f5c38c6fa@molgen.mpg.de>
MIME-Version: 1.0
Content-Type: multipart/alternative;
 boundary="----0NBD127K8WC58NKE8U95KU4ERFB2D5"
Content-Transfer-Encoding: 7bit
Subject: Re: Patch that fixes an 'at_keyboard' module issue (unreliable key
 presses)
Reply-to: mica.perso@gmail.com
To: Paul Menzel <pmenzel@molgen.mpg.de>,Michael Bideau <mica.perso@gmail.com>
CC: The development of GNU GRUB <grub-devel@gnu.org>
From: Michael Bideau <mica.perso@gmail.com>
Message-ID: <918AA3F4-727E-4715-A06A-74C864249F82@gmail.com>
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 217.70.178.231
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
X-List-Received-Date: Wed, 28 Aug 2019 22:24:22 -0000

------0NBD127K8WC58NKE8U95KU4ERFB2D5
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Paul,

Thank you very much for your feedback=2E

My answer is inline, below=2E

Le mardi 27 ao=C3=BBt 2019 =C3=A0 11:57 +0200, Paul Menzel a =C3=A9crit :
> Dear Michael,
>=20
>=20
> On 8/24/19 9:09 PM, Michael Bideau wrote:
>=20
> > This patch fixes an issue that prevented the 'at_keyboard' module
> > to
> > work (for me)=2E
> >=20
> > The cause is a bad/wrong return value in the function
> > 'grub_at_keyboard_getkey()' in file=20
> > 'grub-core/term/at_keyboard=2Ec' at line 234=2E
> >=20
> >=20
> > ///////// patch /////////
> > diff --git a/grub-core/term/at_keyboard=2Ec b/grub-
> > core/term/at_keyboard=2Ec
> > index f0a986eb1=2E=2E597111077 100644
> > --- a/grub-core/term/at_keyboard=2Ec
> > +++ b/grub-core/term/at_keyboard=2Ec
> > @@ -234,7 +234,7 @@ grub_at_keyboard_getkey (struct grub_term_input
> > *term __attribute__ ((unused)))
> >      return GRUB_TERM_NO_KEY;
> > =20
> >    if (! KEYBOARD_ISREADY (grub_inb (KEYBOARD_REG_STATUS)))
> > -    return -1;
> > +    return GRUB_TERM_NO_KEY;
> >    at_key =3D grub_inb (KEYBOARD_REG_DATA);
> >    old_led =3D ps2_state=2Eled_status;
> > ///////// end of patch /////////
> >=20
> >=20
> > My symptoms were to have an unresponsive keyboard: keys needed to
> > be
> > pressed 10x and more to
> > effectively be printed, sometimes generating multiple key presses
> > (after 1 or 2 sec of no printing)=2E
> > Very problematic for typing passphrase in early stage (with
> > GRUB_ENABLE_CRYPTODISK)=2E
> > When switching to 'console' terminal input, keyboard works
> > perfectly=2E
> > It also worked great with grub 2=2E02 packaged by Debian (2=2E02+dfsg1=
-
> > 20)=2E
> > It was not an output issue, but an input one=2E
>=20
> [=E2=80=A6]
>=20
> Welcome, and thank you very much for your contribution=2E
>=20
> I think I had a similar issue and tried to fix it in commit d3a3543a
> (normal/menu: Do not treat error values as key presses) [1], present
> in
> GRUB 2=2E04=2E Do you have that commit in your tree?

Yes I have this/your commit in my tree=2E

///////// your patch d3a3543a /////////
diff --git a/grub-core/normal/menu=2Ec b/grub-core/normal/menu=2Ec
index e7a83c2d6=2E=2Ed5e0c79a7 100644
--- a/grub-core/normal/menu=2Ec
+++ b/grub-core/normal/menu=2Ec
@@ -698,7 +698,8 @@ run_menu (grub_menu_t menu, int nested, int *auto_boot=
)
=20
       c =3D grub_getkey_noblock ();
=20
-      if (c !=3D GRUB_TERM_NO_KEY)
+      /* Negative values are returned on error=2E */
+      if ((c !=3D GRUB_TERM_NO_KEY) && (c > 0))
        {
          if (timeout >=3D 0)
            {
///////// end of your patch d3a3543a /////////

For what I understand, your patch seems to "only" address normal/menu
timeout issue (but I might be wrong, I'm still very new to grub2 code),
but mine fixes the keyboard (if input is 'at_keyboard') wherever it is
used in the normal/menu or in the grub terminal/shell or even with the
cryptomount utility (typing passphrase was my issue at the beginning)=2E

To be clear, with the last checkout (commit 4e75b2ae3), that includes
your commit d3a3543a, I have my keyboard not working reliably (as describe=
d
previously), and with my patch it works perfectly (meaning in the grub
terminal/shell I can type commands seamlessly and even use different
keyboard layouts)=2E

As I have described in my previous mail, I think it was just an
incomplete cut-paste, missing a small manual correction=2E So it might be
better to fix it anyway =E2=98=BA

PS: there is a typo in my introduction of my patch: it is at the line
237 and not 234 as mentioned=2E Do you think I should answer to my first
email to say it (so people not reading this sub-thread will know)?

>=20
> Kind regards,
>=20
> Paul
>=20
>=20
> [1]:=20
> https://git=2Esavannah=2Egnu=2Eorg/cgit/grub=2Egit/commit/?id=3Dd3a3543a=
5666c1dd180ae6027948ca753dcffc18


Thank you again for your time and your review of my contribution=2E

Best regards,

Michael Bideau [FR|France]
------0NBD127K8WC58NKE8U95KU4ERFB2D5
Content-Type: text/html;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Paul,<br><br>Thank you very much for your feedback=2E<br><br>My answer i=
s inline, below=2E<br><br>Le mardi 27 ao=C3=BBt 2019 =C3=A0 11:57 +0200, Pa=
ul Menzel a =C3=A9crit :<br>&gt; Dear Michael,<br>&gt; <br>&gt; <br>&gt; On=
 8/24/19 9:09 PM, Michael Bideau wrote:<br>&gt; <br>&gt; &gt; This patch fi=
xes an issue that prevented the 'at_keyboard' module<br>&gt; &gt; to<br>&gt=
; &gt; work (for me)=2E<br>&gt; &gt; <br>&gt; &gt; The cause is a bad/wrong=
 return value in the function<br>&gt; &gt; 'grub_at_keyboard_getkey()' in f=
ile <br>&gt; &gt; 'grub-core/term/at_keyboard=2Ec' at line 234=2E<br>&gt; &=
gt; <br>&gt; &gt; <br>&gt; &gt; ///////// patch /////////<br>&gt; &gt; diff=
 --git a/grub-core/term/at_keyboard=2Ec b/grub-<br>&gt; &gt; core/term/at_k=
eyboard=2Ec<br>&gt; &gt; index f0a986eb1=2E=2E597111077 100644<br>&gt; &gt;=
 --- a/grub-core/term/at_keyboard=2Ec<br>&gt; &gt; +++ b/grub-core/term/at_=
keyboard=2Ec<br>&gt; &gt; @@ -234,7 +234,7 @@ grub_at_keyboard_getkey (stru=
ct grub_term_input<br>&gt; &gt; *term __attribute__ ((unused)))<br>&gt; &gt=
;      return GRUB_TERM_NO_KEY;<br>&gt; &gt;  <br>&gt; &gt;    if (! KEYBOA=
RD_ISREADY (grub_inb (KEYBOARD_REG_STATUS)))<br>&gt; &gt; -    return -1;<b=
r>&gt; &gt; +    return GRUB_TERM_NO_KEY;<br>&gt; &gt;    at_key =3D grub_i=
nb (KEYBOARD_REG_DATA);<br>&gt; &gt;    old_led =3D ps2_state=2Eled_status;=
<br>&gt; &gt; ///////// end of patch /////////<br>&gt; &gt; <br>&gt; &gt; <=
br>&gt; &gt; My symptoms were to have an unresponsive keyboard: keys needed=
 to<br>&gt; &gt; be<br>&gt; &gt; pressed 10x and more to<br>&gt; &gt; effec=
tively be printed, sometimes generating multiple key presses<br>&gt; &gt; (=
after 1 or 2 sec of no printing)=2E<br>&gt; &gt; Very problematic for typin=
g passphrase in early stage (with<br>&gt; &gt; GRUB_ENABLE_CRYPTODISK)=2E<b=
r>&gt; &gt; When switching to 'console' terminal input, keyboard works<br>&=
gt; &gt; perfectly=2E<br>&gt; &gt; It also worked great with grub 2=2E02 pa=
ckaged by Debian (2=2E02+dfsg1-<br>&gt; &gt; 20)=2E<br>&gt; &gt; It was not=
 an output issue, but an input one=2E<br>&gt; <br>&gt; [=E2=80=A6]<br>&gt; =
<br>&gt; Welcome, and thank you very much for your contribution=2E<br>&gt; =
<br>&gt; I think I had a similar issue and tried to fix it in commit d3a354=
3a<br>&gt; (normal/menu: Do not treat error values as key presses) [1], pre=
sent<br>&gt; in<br>&gt; GRUB 2=2E04=2E Do you have that commit in your tree=
?<br><br>Yes I have this/your commit in my tree=2E<br><br>///////// your pa=
tch d3a3543a /////////<br>diff --git a/grub-core/normal/menu=2Ec b/grub-cor=
e/normal/menu=2Ec<br>index e7a83c2d6=2E=2Ed5e0c79a7 100644<br>--- a/grub-co=
re/normal/menu=2Ec<br>+++ b/grub-core/normal/menu=2Ec<br>@@ -698,7 +698,8 @=
@ run_menu (grub_menu_t menu, int nested, int *auto_boot)<br> <br>       c =
=3D grub_getkey_noblock ();<br> <br>-      if (c !=3D GRUB_TERM_NO_KEY)<br>=
+      /* Negative values are returned on error=2E */<br>+      if ((c !=3D=
 GRUB_TERM_NO_KEY) &amp;&amp; (c &gt; 0))<br>        {<br>          if (tim=
eout &gt;=3D 0)<br>            {<br>///////// end of your patch d3a3543a //=
///////<br><br>For what I understand, your patch seems to "only" address no=
rmal/menu<br>timeout issue (but I might be wrong, I'm still very new to gru=
b2 code),<br>but mine fixes the keyboard (if input is 'at_keyboard') wherev=
er it is<br>used in the normal/menu or in the grub terminal/shell or even w=
ith the<br>cryptomount utility (typing passphrase was my issue at the begin=
ning)=2E<br><br>To be clear, with the last checkout (commit 4e75b2ae3), tha=
t includes<br>your commit d3a3543a, I have my keyboard not working reliably=
 (as described<br>previously), and with my patch it works perfectly (meanin=
g in the grub<br>terminal/shell I can type commands seamlessly and even use=
 different<br>keyboard layouts)=2E<br><br>As I have described in my previou=
s mail, I think it was just an<br>incomplete cut-paste, missing a small man=
ual correction=2E So it might be<br>better to fix it anyway =E2=98=BA<br><b=
r>PS: there is a typo in my introduction of my patch: it is at the line<br>=
237 and not 234 as mentioned=2E Do you think I should answer to my first<br=
>email to say it (so people not reading this sub-thread will know)?<br><br>=
&gt; <br>&gt; Kind regards,<br>&gt; <br>&gt; Paul<br>&gt; <br>&gt; <br>&gt;=
 [1]: <br>&gt; <a href=3D"https://git=2Esavannah=2Egnu=2Eorg/cgit/grub=2Egi=
t/commit/?id=3Dd3a3543a5666c1dd180ae6027948ca753dcffc18">https://git=2Esava=
nnah=2Egnu=2Eorg/cgit/grub=2Egit/commit/?id=3Dd3a3543a5666c1dd180ae6027948c=
a753dcffc18</a><br><br><br>Thank you again for your time and your review of=
 my contribution=2E<br><br>Best regards,<br><br>Michael Bideau [FR|France]
------0NBD127K8WC58NKE8U95KU4ERFB2D5--

