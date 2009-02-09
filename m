Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LWLDu-0006iP-C1
	for mharc-grub-devel@gnu.org; Sun, 08 Feb 2009 20:46:10 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LWLDr-0006hn-Ho
	for grub-devel@gnu.org; Sun, 08 Feb 2009 20:46:07 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LWLDo-0006hV-Uu
	for grub-devel@gnu.org; Sun, 08 Feb 2009 20:46:06 -0500
Received: from [199.232.76.173] (port=39735 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LWLDo-0006hS-OK
	for grub-devel@gnu.org; Sun, 08 Feb 2009 20:46:04 -0500
Received: from fg-out-1718.google.com ([72.14.220.153]:56183)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <florian.idelberger@gmail.com>) id 1LWLDn-00012I-Ud
	for grub-devel@gnu.org; Sun, 08 Feb 2009 20:46:04 -0500
Received: by fg-out-1718.google.com with SMTP id l27so1069439fgb.30
	for <grub-devel@gnu.org>; Sun, 08 Feb 2009 17:46:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type; bh=9xeeTsO+AaKt0nOxjTVbIRxxj6taAjltOj+3l72hGvw=;
	b=vPUiCKrl97Tw4dxQ0A2prUPdVVaEzHmnss25riuHn9mkZbWbZYFytRajZ0TL/aNGW9
	kf5GiVAnGOndqShZyrnhhVkNISy7NHiU7pi7l5JQ/GM4K6z2aRIrt32GLQn/vTsq+fea
	pDsjgj1LtcCiiKWmdEmxFzdCa1u7mQ7GzS7qA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	b=xWAb7csAq/zXTwlRN/BHcxf7gmrse9VbXLstMPgHHuQWw2I79oCPRZxv5qKaZqSpvF
	SoFe0hy5aTrbLjTS1N+qt14pneeFE+EpDbxFfxaumeGo+tG1YRRwCMcW72ouzm9HoBP2
	79XaN8xwX+BONt7HAJRr1z7RBm/ec0akP2ktg=
MIME-Version: 1.0
Sender: florian.idelberger@gmail.com
Received: by 10.86.82.16 with SMTP id f16mr1122581fgb.26.1234143961615; Sun, 
	08 Feb 2009 17:46:01 -0800 (PST)
In-Reply-To: <20090208195556.GA3579@thorin>
References: <4988B758.5060408@gmail.com> <1233698760.17258.5.camel@dv>
	<49894A2C.7040509@gmail.com> <20090207223437.GP6343@thorin>
	<acc911d90902080902p572ed0d5vfd416a99cc3a9141@mail.gmail.com>
	<20090208180059.GA22127@thorin>
	<acc911d90902081052k5ebd28d5wa2c334f27bff96cb@mail.gmail.com>
	<20090208195556.GA3579@thorin>
Date: Mon, 9 Feb 2009 02:46:01 +0100
X-Google-Sender-Auth: e35fb0a697f7bd6b
Message-ID: <acc911d90902081746y3473176do598cf0b8fef42677@mail.gmail.com>
From: step21 <flo@terrorpop.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=000e0cd2454e6f0dad0462728832
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [Bugfix] Hang on new mac laptops
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 09 Feb 2009 01:46:08 -0000

--000e0cd2454e6f0dad0462728832
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Ok, confirmed that keyboard is attached with usb. lsusb wans't very helpful
cause apart from wireless and bluetooth it only mentioned "apple devices"
and "linux foundation devices" however os x has a similiar command line tool
ioreg which with -p IOUSB can be restricted to usb. Output
http://pastebin.com/m4d3e9c83
I then updated to the usb patch with rev 1985, and compiled etc. debug still
seemed to do nothing and as previously terminal_input at_keyboard forces to
manually swithc the machine off.


On Sun, Feb 8, 2009 at 8:55 PM, Robert Millan <rmh@aybabtu.com> wrote:

> On Sun, Feb 08, 2009 at 07:52:39PM +0100, step21 wrote:
> > ok makes sense. I did set debug=at_keyboard (before insmod I think)
> > but not output at all.
>
> Sorry, it should have been debug=atkeyb.
>
> Also, you need a #define DEBUG_AT_KEYBOARD line as mentioned on IRC.
>
> --
> Robert Millan
>
>  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
>  how) you may access your data; but nobody's threatening your freedom: we
>  still allow you to remove your data and not access it at all."
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

--000e0cd2454e6f0dad0462728832
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Ok, confirmed that keyboard is attached with usb. lsusb wans&#39;t very hel=
pful cause apart from wireless and bluetooth it only mentioned &quot;apple =
devices&quot; and &quot;linux foundation devices&quot; however os x has a s=
imiliar command line tool ioreg which with -p IOUSB can be restricted to us=
b. Output <a href=3D"http://pastebin.com/m4d3e9c83">http://pastebin.com/m4d=
3e9c83</a><br>
I then updated to the usb patch with rev 1985, and compiled etc. debug stil=
l seemed to do nothing and as previously terminal_input at_keyboard forces =
to manually swithc the machine off.<br>
<br><br><div class=3D"gmail_quote">On Sun, Feb 8, 2009 at 8:55 PM, Robert M=
illan <span dir=3D"ltr">&lt;<a href=3D"mailto:rmh@aybabtu.com">rmh@aybabtu.=
com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"bor=
der-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-=
left: 1ex;">
<div class=3D"Ih2E3d">On Sun, Feb 08, 2009 at 07:52:39PM +0100, step21 wrot=
e:<br>
&gt; ok makes sense. I did set debug=3Dat_keyboard (before insmod I think)<=
br>
&gt; but not output at all.<br>
<br>
</div>Sorry, it should have been debug=3Datkeyb.<br>
<br>
Also, you need a #define DEBUG_AT_KEYBOARD line as mentioned on IRC.<br>
<font color=3D"#888888"><br>
--<br>
</font><div><div></div><div class=3D"Wj3C7c">Robert Millan<br>
<br>
 =A0The DRM opt-in fallacy: &quot;Your data belongs to us. We will decide w=
hen (and<br>
 =A0how) you may access your data; but nobody&#39;s threatening your freedo=
m: we<br>
 =A0still allow you to remove your data and not access it at all.&quot;<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br>

--000e0cd2454e6f0dad0462728832--


