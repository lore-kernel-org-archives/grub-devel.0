Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bbzqR-0005xr-1c
	for mharc-grub-devel@gnu.org; Mon, 22 Aug 2016 20:45:35 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52414)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fanghuangwei@gmail.com>) id 1bbzqO-0005xe-Er
	for grub-devel@gnu.org; Mon, 22 Aug 2016 20:45:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fanghuangwei@gmail.com>) id 1bbzqJ-00080W-14
	for grub-devel@gnu.org; Mon, 22 Aug 2016 20:45:31 -0400
Received: from mail-ua0-f182.google.com ([209.85.217.182]:36575)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fanghuangwei@gmail.com>) id 1bbzqI-00080A-S4
	for grub-devel@gnu.org; Mon, 22 Aug 2016 20:45:26 -0400
Received: by mail-ua0-f182.google.com with SMTP id 97so219146789uav.3
	for <grub-devel@gnu.org>; Mon, 22 Aug 2016 17:45:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to; 
	bh=Eeo9sQBVsSsqMet4tFlrUfKaNcWoRrog4ENMVIHIq0g=;
	b=IzTFs0NcxEVwVXQwxNgSTchUYWnZbm+9121sTTiFmOs35RZoWjmjXW4IFvssOIUI9p
	8VHWOZlmp3JOLbs9BbuPqxMSimhUbo3hl7SVK4rF6rTqNiafk9uLyg825Agakth+beke
	1u5jFHChVYeN0v0ZLACGGuX63Hhm1IQ3e4w4LCDeu6464ycPpnDfr5BGke4oEdCsipZ0
	DuC6k4xqsumKkhjgRMVohT18CGypHr3UzQZ3g2+3oJ9VWLNzkeUqUp1TE/ZB8p8HPMlf
	duh8ppY5Z/6jmQYS92UWG1afLsrZU+quf5zdqeWK7beuJdJ8lCFJM1uverlihU+Qr40+
	ScBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to;
	bh=Eeo9sQBVsSsqMet4tFlrUfKaNcWoRrog4ENMVIHIq0g=;
	b=N4x7sSWGjpZW6tiM67Roksbx64lQIyAT6bYaJpcogC+tX0Ll+QxVfi1TQgpgGrB5Tw
	tty1Tcu0rmZVWXWz6PASJmkYC+Al7vNeNj3lS+tmF9TXfXEFGQnJDy4TaIccpEZQlNzU
	aC9XBnNgOimhMVyr63RVF2HyGR7n4OxAcQ57C1HKBfINiW/d8XZsOCY6rxWWq0PvQ811
	yMYqk7RVqeXbq7UPxtnk54i2ptccTAoVyw2F1Rxa/oUvZgnVHKpqDkjXyT4OXdzcGjpP
	BoUtJIUVFy4ZDdaCfGVTVXV2qgLjaOInOxTJyaYcOpHOpAweT4cqCVh2860LQpWeij5X
	+TRA==
X-Gm-Message-State: AEkooutPVAOq3Z64SNNZ8ytyFUqGhJp3Op/pNEtVkjEQq1ONj3fkj1Nqc02WG1ZRdb0rK9fV5Kg2u1L361FD1w==
X-Received: by 10.176.82.219 with SMTP id w27mr13494494uaw.121.1471913063808; 
	Mon, 22 Aug 2016 17:44:23 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.176.3.85 with HTTP; Mon, 22 Aug 2016 17:44:03 -0700 (PDT)
In-Reply-To: <CAA0a8nUuWTYzkgrjNX-4Ai+VbVbBYb=at41B0Eq9LUxdMm7ZJg@mail.gmail.com>
References: <9689f631-a099-9284-1929-e64dae08c5d8@oracle.com>
	<CAA91j0U37BhuJ0p2684WoDn=pTTQt5E5eY7HR1cBqVfmnijQfg@mail.gmail.com>
	<CAA0a8nUuWTYzkgrjNX-4Ai+VbVbBYb=at41B0Eq9LUxdMm7ZJg@mail.gmail.com>
From: Huangwei Fang <fanghuangwei@gmail.com>
Date: Mon, 22 Aug 2016 17:44:03 -0700
Message-ID: <CAKv5G8hkbkf9iTmHsP65R00zAg2uKD721YvjgqvbCbkTVBGFZg@mail.gmail.com>
Subject: Fwd: A black window pop out after I select a boot entry in grub2
To: arvidjaar@gmail.com, grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=94eb2c1915ee4f0482053ab2776b
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.217.182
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
X-List-Received-Date: Tue, 23 Aug 2016 00:45:34 -0000

--94eb2c1915ee4f0482053ab2776b
Content-Type: text/plain; charset=UTF-8

Hi Andrei,

Thanks for your response for my question. I would like to ask where to find
patch that you mentioned in your reply. Also, I commented out all possible
outputs to terminal, but I still see an empty black window popping out.
Could you give me any idea about where to do not open terminal window in
source code? Thank you very much.

Thanks,
Henry Fang


---------- Forwarded message ----------
From: Mat Troi <mattroisang@gmail.com>
Date: Mon, Aug 22, 2016 at 5:37 PM
Subject: Fwd: A black window pop out after I select a boot entry in grub2
To: Fanghuangwei@gmail.com




---------- Forwarded message ----------
From: *Andrei Borzenkov* <arvidjaar@gmail.com>
Date: Wednesday, August 10, 2016
Subject: A black window pop out after I select a boot entry in grub2
To: The development of GNU GRUB <grub-devel@gnu.org>


On Tue, Aug 9, 2016 at 12:29 AM, Huangwei Fang <henry.fang@oracle.com>
wrote:
> Hi everyone,
>
> When I boot a system, system takes me to the grub screen to select a boot
> entry. After I choose a boot entry, a black window pops out within the
> colorful grub screen. In that window, it prints out the "Loading" boot
> archive message and the progress. That black window gives the bad visual
> part of booting a system. I was wondering how can I disable this black
> window pop out. Does anyone know how to do it or can provide any help?

This is terminal window (same you get when entering CLI) where
messages from commands are displayed (do not forget that menu entry is
simply list of commands, so you *are* entering CLI in a sense). There
is no way to disable it. Several years ago openSUSE tried to make it
transparent, effectively hiding it; patch was dropped although I'm
still not sure if this was some fundamental grub problem or simply
unfortunate theme design.

If you are interested you could try it if it works for you.

While completely removing it may be technically possible (do not open
terminal window and add dummy output that does nothing) I'm not sure
it is good idea. You want to see errors if booting fails. Actually you
want to see where you are stuck as well - so I'd rather add more
output (like marking end of initrd loading).

_______________________________________________
Grub-devel mailing list
Grub-devel@gnu.org
https://lists.gnu.org/mailman/listinfo/grub-devel

--94eb2c1915ee4f0482053ab2776b
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi Andrei,<br clear=3D"all"><div><div data-smartmail=3D"gm=
ail_signature"><div dir=3D"ltr"><div style=3D"text-align:left"><br></div><d=
iv style=3D"text-align:left">Thanks for your response for my question. I wo=
uld like to ask where to find patch that you mentioned in your reply. Also,=
 I commented out all possible outputs to terminal, but I still see an empty=
 black window popping out. Could you give me any idea about where to do not=
 open terminal window in source code? Thank you very much.</div><div style=
=3D"text-align:left"><br></div><div style=3D"text-align:left">Thanks,<br></=
div><div style=3D"text-align:left">Henry Fang</div><div style=3D"text-align=
:left"><br></div></div></div></div>
<br><div class=3D"gmail_quote">---------- Forwarded message ----------<br>F=
rom: <b class=3D"gmail_sendername">Mat Troi</b> <span dir=3D"ltr">&lt;<a hr=
ef=3D"mailto:mattroisang@gmail.com" target=3D"_blank">mattroisang@gmail.com=
</a>&gt;</span><br>Date: Mon, Aug 22, 2016 at 5:37 PM<br>Subject: Fwd: A bl=
ack window pop out after I select a boot entry in grub2<br>To: <a href=3D"m=
ailto:Fanghuangwei@gmail.com" target=3D"_blank">Fanghuangwei@gmail.com</a><=
br><br><br><br><br>---------- Forwarded message ----------<br>From: <b>Andr=
ei Borzenkov</b> &lt;<a href=3D"mailto:arvidjaar@gmail.com" target=3D"_blan=
k">arvidjaar@gmail.com</a>&gt;<br>Date: Wednesday, August 10, 2016<br>Subje=
ct: A black window pop out after I select a boot entry in grub2<br>To: The =
development of GNU GRUB &lt;<a href=3D"mailto:grub-devel@gnu.org" target=3D=
"_blank">grub-devel@gnu.org</a>&gt;<br><br><br>On Tue, Aug 9, 2016 at 12:29=
 AM, Huangwei Fang &lt;<a>henry.fang@oracle.com</a>&gt; wrote:<br>
&gt; Hi everyone,<br>
&gt;<br>
&gt; When I boot a system, system takes me to the grub screen to select a b=
oot<br>
&gt; entry. After I choose a boot entry, a black window pops out within the=
<br>
&gt; colorful grub screen. In that window, it prints out the &quot;Loading&=
quot; boot<br>
&gt; archive message and the progress. That black window gives the bad visu=
al<br>
&gt; part of booting a system. I was wondering how can I disable this black=
<br>
&gt; window pop out. Does anyone know how to do it or can provide any help?=
<br>
<br>
This is terminal window (same you get when entering CLI) where<br>
messages from commands are displayed (do not forget that menu entry is<br>
simply list of commands, so you *are* entering CLI in a sense). There<br>
is no way to disable it. Several years ago openSUSE tried to make it<br>
transparent, effectively hiding it; patch was dropped although I&#39;m<br>
still not sure if this was some fundamental grub problem or simply<br>
unfortunate theme design.<br>
<br>
If you are interested you could try it if it works for you.<br>
<br>
While completely removing it may be technically possible (do not open<br>
terminal window and add dummy output that does nothing) I&#39;m not sure<br=
>
it is good idea. You want to see errors if booting fails. Actually you<br>
want to see where you are stuck as well - so I&#39;d rather add more<br>
output (like marking end of initrd loading).<br>
<br>
______________________________<wbr>_________________<br>
Grub-devel mailing list<br>
<a>Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/<wbr>listinfo/grub-devel</a><br>
<br>
</div><br></div>

--94eb2c1915ee4f0482053ab2776b--

