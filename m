Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S1Thc-0000dI-BU
	for mharc-grub-devel@gnu.org; Sat, 25 Feb 2012 21:19:08 -0500
Received: from eggs.gnu.org ([208.118.235.92]:55526)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <towheedm@yahoo.com>) id 1S1ThR-0000Xh-Pt
	for grub-devel@gnu.org; Sat, 25 Feb 2012 21:19:04 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <towheedm@yahoo.com>) id 1S1ThK-0002Ea-Gs
	for grub-devel@gnu.org; Sat, 25 Feb 2012 21:18:57 -0500
Received: from nm25-vm3.bullet.mail.ne1.yahoo.com ([98.138.91.155]:32216)
	by eggs.gnu.org with smtp (Exim 4.71)
	(envelope-from <towheedm@yahoo.com>) id 1S1ThK-0002Co-4u
	for grub-devel@gnu.org; Sat, 25 Feb 2012 21:18:50 -0500
Received: from [98.138.90.55] by nm25.bullet.mail.ne1.yahoo.com with NNFMP;
	26 Feb 2012 02:18:49 -0000
Received: from [98.138.87.10] by tm8.bullet.mail.ne1.yahoo.com with NNFMP;
	26 Feb 2012 02:18:48 -0000
Received: from [127.0.0.1] by omp1010.mail.ne1.yahoo.com with NNFMP;
	26 Feb 2012 02:18:48 -0000
X-Yahoo-Newman-Property: ymail-3
X-Yahoo-Newman-Id: 976597.41974.bm@omp1010.mail.ne1.yahoo.com
Received: (qmail 5961 invoked by uid 60001); 26 Feb 2012 02:18:48 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s1024;
	t=1330222728; bh=Ia4h5DNvw8X2Wl4IBWkjE8Ep2ycuD+IDJaPVAd1Ik48=;
	h=X-YMail-OSG:Received:X-Mailer:References:Message-ID:Date:From:Reply-To:Subject:To:In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	b=iodmcNvGc5LW6I3qeJtRs7mldUP8oiE2aFRuWx9xvGVmTlSSfHA6Pozd8MSBfZE3cnytFmocJlT+VgnnDk3ruwI0lnEfqBGBZ3FmdRNXJQz/hLOynzwT4EjBA3R6VvIdjF9dJIJHGxNhXWRCIfzi9ATA3mDPzgz4az8UtrrIBAA=
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=X-YMail-OSG:Received:X-Mailer:References:Message-ID:Date:From:Reply-To:Subject:To:In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	b=YcwPamk+TxFUDPfr13wZ0qrBB6LPd3Zi6ZL3Z/Gifu3IjccHwXgpk4RgI7s54/0cVMr5Rc5pmdJxmklfcOuo/JGdHAxmkFqWle70wqb0Qs2st0i88BDlqUkFS5RYCoVoAwanF7OGddfO9piAfZ/+NwI+TMcHAemH952qAE20StY=;
X-YMail-OSG: j4KTXPQVM1niqMuYzah3Rh_So2rMqXbEBrYA7ra_oCyxo11
	stEsqioiwiyVsJl5vEC_iirUb40gZfUI1mWJsgxL1WS27d569uc6nzmyxF.I
	TgK1es3UUiplL2EE5wF7JGP2.DWdk3nOFBAymv.Z53Cco_Ly.JmPETF_nneQ
	Wak6FNum1QXxlVs3W3HLQR7oOW2UeJMH32Di.ydfL5fZiB1v3VGqOX4o4GEo
	fAqCQyaDDwxyQ1YQtVeRj5YowCEqM3Y1MNuW.R8p_qs6EZ_xmybNa9Zw9zl.
	bIBWUoADh10rx4bWz3R_GXXnRKcdwD_KzRRlQ.aMTNlN3d2NEiaVgGw6mEzY
	1oLoQV4tRa5vMR1yQainbcmMaul3iFvxjqstszkmb8AVqYTsCC7jmvhV64Xz
	MFszgY_bN9eC8MTpQvyY0F5Yy05nHLWqRtZ4VStFevUym7hT0wQzT4GaHIWd 84Cye
Received: from [190.213.201.176] by web113509.mail.gq1.yahoo.com via HTTP;
	Sat, 25 Feb 2012 18:18:48 PST
X-Mailer: YahooMailWebService/0.8.116.338427
References: <1329961829.75149.YahooMailNeo@web113502.mail.gq1.yahoo.com>
	<4F45CD9F.7020408@gmail.com>
	<1330046651.95459.YahooMailNeo@web113503.mail.gq1.yahoo.com>
	<4F473FE2.7050301@gmail.com>
	<1330123849.11966.YahooMailNeo@web113501.mail.gq1.yahoo.com>
	<4F48174D.90800@gmail.com>
Message-ID: <1330222728.2745.YahooMailNeo@web113509.mail.gq1.yahoo.com>
Date: Sat, 25 Feb 2012 18:18:48 -0800 (PST)
From: Towheed Mohammed <towheedm@yahoo.com>
Subject: Re: The submenu command shows a text-based menu when using a GFX
	theme.
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <4F48174D.90800@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 98.138.91.155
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
X-List-Received-Date: Sun, 26 Feb 2012 02:19:04 -0000

Also consider this.=C2=A0 As in the case of the image component, it's file =
property allows for a fully qualified filename:=0A+ image {=0A=C2=A0 file =
=3D "/usr/share/grub/themes/demo/images/gnu.jpg"=0A=0AHowever, presently 00=
_header would not search the 'images' sub-directory for image files so as t=
o load the required modules.=C2=A0 Without another jpg image in the 'demo' =
directory, the jpeg module is not loaded and the theme fails during boot.=
=0A=0AThe bar_style and highlight_style of the progress_bar component also =
allows for the use of fully qualified filenames.=C2=A0 So does the center_b=
itmap and tick_bitmap properties of the circular_progress components.=0A=0A=
Please patch 00_header so that it searches for image files in sub-directori=
es of the theme's directory.=C2=A0 Something like:=0A=0Afound_jpeg=3Dfalse=
=0Afound_png=3Dfalse=0Afound_tga=3Dfalse=0Afor i in `find "$themedir` ; do=
=0A=C2=A0 if [ x"`echo "$i"/*.jpg`" !=3D x"$i/*.jpg" ] || [ x"`echo "$i"/*.=
jpeg`" !=3D x"$i/*.jpeg" ] \=0A=C2=A0=C2=A0=C2=A0 && ! $found_jpeg ; then=
=0A=C2=A0=C2=A0=C2=A0 found_jpeg=3Dtrue=0A=C2=A0=C2=A0=C2=A0 cat << EOF=0Ai=
nsmod jpeg=0AEOF=0A=C2=A0 fi=0A=C2=A0 if [ x"`echo "$i"/*.png`" !=3D x"$i/*=
.png" ] && ! $found_png ; then=0A=C2=A0=C2=A0=C2=A0 found_png=3Dtrue=0A=C2=
=A0=C2=A0=C2=A0 cat << EOF=0Ainsmod png=0AEOF=0A=C2=A0 fi=0A=C2=A0 if [ x"`=
echo "$i"/*.tga`" !=3D x"$i/*.tga" ] && ! $found_tga; then=0A=C2=A0=C2=A0=
=C2=A0 found_tga=3Dtrue=0A=C2=A0=C2=A0=C2=A0 cat << EOF=0Ainsmod tga=0AEOF=
=0A=C2=A0 fi=0Adone=0A=0A=0AThanks=0ATowheed Mohammed=0A=0A=0A=0A----- Orig=
inal Message -----=0AFrom: Vladimir '=CF=86-coder/phcoder' Serbinenko <phco=
der@gmail.com>=0ATo: The development of GNU GRUB <grub-devel@gnu.org>=0ACc:=
 =0ASent: Friday, February 24, 2012 7:03 PM=0ASubject: Re: The submenu comm=
and shows a text-based menu when using a GFX theme.=0A=0AOn 24.02.2012 23:5=
0, Towheed Mohammed wrote:=0A> submenu "xyz" {=0A>=C2=A0 =C2=A0 =C2=A0 them=
e=3D...=0A> }=0A>=0A> So we can say it's a feature.=C2=A0 Well then, could =
it be patched thus:=0A>=0A> 1. If the user specifies a new theme for the su=
bmenu, load the new theme. The flicker is then not apparent as the new them=
e is loaded.=0A>=0A> 2. If the user wishes to use the currently loaded them=
e for the submenu, then simply load the menuentry items of the submenu with=
out reloading the theme.=0A>=0A> This way, the screen flicker becomes non-e=
xistent/non-apparent.=0AWe already reuse the loaded menu if the theme file =
hasn't changed.=0A> In either case though, the terminal-window should never=
 be seen when descending into the submenu as it is now.=C2=A0 The terminal-=
window should only be shown when a menuentry item is selected or the user w=
ishes to edit the commands or drop to the command-line.=0Aterminal appears =
because of a message "Booting ...". Move it into some =0Akind of status mes=
sage is more long-term. Definitely post-2.0=0A> Thank you=0A> Towheed Moham=
med=0A>=0A> ----- Original Message -----=0A> From: Vladimir '=CF=86-coder/p=
hcoder' Serbinenko<phcoder@gmail.com>=0A> To: The development of GNU GRUB<g=
rub-devel@gnu.org>=0A> Cc:=0A> Sent: Friday, February 24, 2012 3:44 AM=0A> =
Subject: Re: The submenu command shows a text-based menu when using a GFX t=
heme.=0A>=0A> On 24.02.2012 02:24, Towheed Mohammed wrote:=0A>> While 'expo=
rt theme' fixes the issue more elegantly than what I had, it still results =
in the theme reloading when the submenu menuentry is selected.=C2=A0 Reload=
ing of the theme results in a screen flicker as the terminal window is show=
n before the theme reloads.=0A>>=0A>> I cannot code in C nor do I profess t=
o be anywhere close to scripting as you guys, but I think a better solution=
 to fixing the submenu issue would be from source code.=0A>>=0A>> Is it at =
all possible to simply load the menuentry items under the submenu command w=
ithout having to reload the entire theme?=C2=A0 If it can be done, wouldn't=
 it prevent the flicker seen as the theme reloads?=0A> Problem is that it's=
 possible to do something like:=0A> submenu "xyz" {=0A>=C2=A0 =C2=A0 =C2=A0=
 theme=3D...=0A> }=0A> And thus change the theme for submenu.=0A>> While at=
 it, could you also please fix the keyboard lag that results when a gfx the=
me is used.=C2=A0 This is an issue with many users of gfx themes .=0A>>=0A>=
> Thank you.=0A>>=0A>> Towheed Mohammed=0A>>=0A>> ----- Original Message --=
---=0A>> From: Vladimir '=CF=86-coder/phcoder' Serbinenko<phcoder@gmail.com=
>=0A>> To: grub-devel@gnu.org=0A>> Cc:=0A>> Sent: Thursday, February 23, 20=
12 1:24 AM=0A>> Subject: Re: The submenu command shows a text-based menu wh=
en using a GFX theme.=0A>>=0A>> On 23.02.2012 02:50, Towheed Mohammed wrote=
:=0A>>> If a gfx theme is being used and the submenu command is used to sho=
w a submenu, the submenu does not use the gfx theme.=C2=A0 Instead a text-b=
ased menu is shown.=C2=A0 The only way a regular user can workaround this a=
t the moment is to reload the theme after the submenu menuentry item is sel=
ected.=0A>>>=0A>>> In Ubuntu's (about the only distro that uses the submenu=
 command at this time) use of the submenu in 10_linux:=0A>>>=0A>>>=C2=A0 =
=C2=A0 =C2=A0 =C2=A0 if [ "$list" ]&&=C2=A0 =C2=A0 ! $in_submenu; then=0A>>=
>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 in_submenu=3D:=0A>>>=C2=A0 =C2=A0 =C2=
=A0 =C2=A0 fi=0A>>>=0A>>> A regular user must patch 10_linux thus:=0A>>>=0A=
>>>=C2=A0 =C2=A0 =C2=A0 =C2=A0 if [ "$list" ]&&=C2=A0 =C2=A0 ! $in_submenu;=
 then=0A>>>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 echo "submenu \"Previous Linu=
x versions\" --class submenu {"=0A>>>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 if [ "x$GRUB_THEME" !=3D x ]&&=C2=A0 =C2=A0 [ -f "$GRUB_THEME" ]=
 \=0A>>>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &&=
=C2=A0 =C2=A0 is_path_readable_by_grub "$GRUB_THEME"; then=0A>>>=C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 prepare_grub_to_access=
_device `${grub_probe} --target=3Ddevice "$GRUB_THEME"`=0A>>>=C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 cat<<=C2=A0 =C2=A0 EOF=0A>=
>> set theme=3D(\$root)`make_system_path_relative_to_its_root $GRUB_THEME`=
=0A>>> EOF=0A>>>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 fi=0A>>>=
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 in_submenu=3D:=0A>>>=C2=A0 =C2=A0 =C2=A0=
 =C2=A0 fi=0A>> What a perfect example of overengineering just to compensat=
e for missing=0A>> "export theme". I've fixed it in trunk=0A>>> to reload t=
he theme and have a themed submenu.=0A>>>=0A>>> Will this be fixed in the 2=
.00 release?=0A>>>=0A>>>=0A>>> ____________________________________________=
___=0A>>> Grub-devel mailing list=0A>>> Grub-devel@gnu.org=0A>>> https://li=
sts.gnu.org/mailman/listinfo/grub-devel=0A>>>=0A>=0A=0A=0A-- =0ARegards=0AV=
ladimir '=CF=86-coder/phcoder' Serbinenko=0A=0A=0A_________________________=
______________________=0AGrub-devel mailing list=0AGrub-devel@gnu.org=0Ahtt=
ps://lists.gnu.org/mailman/listinfo/grub-devel=0A

