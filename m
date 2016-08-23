Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bbztm-0006sm-4y
	for mharc-grub-devel@gnu.org; Mon, 22 Aug 2016 20:49:02 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53108)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fanghuangwei@gmail.com>) id 1bbztj-0006se-Hk
	for grub-devel@gnu.org; Mon, 22 Aug 2016 20:49:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fanghuangwei@gmail.com>) id 1bbzth-0000Ab-1t
	for grub-devel@gnu.org; Mon, 22 Aug 2016 20:48:58 -0400
Received: from mail-ua0-x22d.google.com ([2607:f8b0:400c:c08::22d]:33830)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fanghuangwei@gmail.com>) id 1bbztg-0000AW-Rh
	for grub-devel@gnu.org; Mon, 22 Aug 2016 20:48:56 -0400
Received: by mail-ua0-x22d.google.com with SMTP id k90so219499358uak.1
	for <grub-devel@gnu.org>; Mon, 22 Aug 2016 17:48:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to; 
	bh=5cvT8oTGdifGHtzY3spIngh+1tjpQNPxK3iOh5wZnfw=;
	b=L2EOH64sSAKkTy1ecQXw7Qux4krIMUcwnYW+SptSqvDgDXkpLJ5m7Uguhd2gEcYMmw
	U6vHDlVPLtQ2Ofxd4L2rt/+E67vef2o7HL2IHdyAYvr5EeJg6HGVpZ8QdWsPM+TWtVt7
	S19LsLZNCvub460kl9jcgT9bPOhCEoj7iQTl+VvNE+g801pNPqnl0lGcQz1abTvrFhPR
	dFLVS9bJkj1o/Oc1sHBUx5aN34O4DRRqK4Pwq+qzY9O/YZ4ALNG81IRKAKKERuLapkoY
	0vQ2SN2kh+vLOC4ixvzf8et6h+v4iR7WqwBY33TnxIletFKH5VmXC3DtzIIr6+nNSMcr
	8PeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to;
	bh=5cvT8oTGdifGHtzY3spIngh+1tjpQNPxK3iOh5wZnfw=;
	b=Cm2ewR51LCP+LEtdEajh3gIbRbaMvD7fsDDyYXHDdhbcTlR77eXrqesOYek/Hx1u0x
	QnvWVbZPwRvQO+rMQAw4fvQWbLVdQYFr9nXj9TEh7T6/GUSqbiVn6tdJZ4tajny+eJVN
	FHRePOf3fE/SgdDdFjWw1l3A0IvUz/NXYps8NCk0k97LMkDcar3X26wbW4kdESrHGxDC
	Kp9CYJWVh41ikP0k/5rh61atxrdpwe1ZhyoppfuaPN0EnGvsinUPopVGnzigpAafkGUx
	JaT4hXDa5b4rcuh59ZtMU70GBr7jysWacvVm3r/4zxHyYSJG6rdWobaRyuNLewurY7Pq
	SsKw==
X-Gm-Message-State: AEkoouu/3tgJFp3LX5gEin/S1vz30fq62yergUUpAw4lJhNyYxLMM9rBrI1qsgWkxTfz2CzTrNB2AZ0BG47A+g==
X-Received: by 10.31.1.67 with SMTP id 64mr13198774vkb.105.1471913336366; Mon,
	22 Aug 2016 17:48:56 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.176.3.85 with HTTP; Mon, 22 Aug 2016 17:48:36 -0700 (PDT)
In-Reply-To: <CAA0a8nUfkQNiP8fEhmivB3M5kNL3z9EqKn6mqiUTVb=5pw1=9g@mail.gmail.com>
References: <9689f631-a099-9284-1929-e64dae08c5d8@oracle.com>
	<CAA91j0U37BhuJ0p2684WoDn=pTTQt5E5eY7HR1cBqVfmnijQfg@mail.gmail.com>
	<CAEaD8JOQHJoh7juzLGAL3CjB55Qd4j6Cyf-M3gj7n77tzdy8Mw@mail.gmail.com>
	<CAA0a8nUfkQNiP8fEhmivB3M5kNL3z9EqKn6mqiUTVb=5pw1=9g@mail.gmail.com>
From: Huangwei Fang <fanghuangwei@gmail.com>
Date: Mon, 22 Aug 2016 17:48:36 -0700
Message-ID: <CAKv5G8h9N08326Yu6_pLysch0DypQ5VXmAYWE5ZhaLVRHY=B6w@mail.gmail.com>
Subject: Fwd: A black window pop out after I select a boot entry in grub2
To: Vladimir Serbinenko <phcoder@gmail.com>, grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=001a113da5c88dedf0053ab287df
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c08::22d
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
X-List-Received-Date: Tue, 23 Aug 2016 00:49:01 -0000

--001a113da5c88dedf0053ab287df
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hi Serbinenko,

Thanks for your answer to my question. I did delete all outputs to the
terminal window. However, I still see an empty black window popping out.
Could you give me any idea about it? Thanks.

Thanks,
Henry Fang


---------- Forwarded message ----------
From: Mat Troi <mattroisang@gmail.com>
Date: Mon, Aug 22, 2016 at 5:38 PM
Subject: Fwd: A black window pop out after I select a boot entry in grub2
To: Fanghuangwei@gmail.com




---------- Forwarded message ----------
From: *Vladimir 'phcoder' Serbinenko* <phcoder@gmail.com>
Date: Wednesday, August 10, 2016
Subject: A black window pop out after I select a boot entry in grub2
To: The development of GNU GRUB <grub-devel@gnu.org>


If no command outputs anything, terminal does not appear, so check that no
output guess to terminal.

Le mer. 10 ao=C3=BBt 2016 16:23, Andrei Borzenkov <arvidjaar@gmail.com> a =
=C3=A9crit :

> On Tue, Aug 9, 2016 at 12:29 AM, Huangwei Fang <henry.fang@oracle.com>
> wrote:
> > Hi everyone,
> >
> > When I boot a system, system takes me to the grub screen to select a bo=
ot
> > entry. After I choose a boot entry, a black window pops out within the
> > colorful grub screen. In that window, it prints out the "Loading" boot
> > archive message and the progress. That black window gives the bad visua=
l
> > part of booting a system. I was wondering how can I disable this black
> > window pop out. Does anyone know how to do it or can provide any help?
>
> This is terminal window (same you get when entering CLI) where
> messages from commands are displayed (do not forget that menu entry is
> simply list of commands, so you *are* entering CLI in a sense). There
> is no way to disable it. Several years ago openSUSE tried to make it
> transparent, effectively hiding it; patch was dropped although I'm
> still not sure if this was some fundamental grub problem or simply
> unfortunate theme design.
>
> If you are interested you could try it if it works for you.
>
> While completely removing it may be technically possible (do not open
> terminal window and add dummy output that does nothing) I'm not sure
> it is good idea. You want to see errors if booting fails. Actually you
> want to see where you are stuck as well - so I'd rather add more
> output (like marking end of initrd loading).
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a113da5c88dedf0053ab287df
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi Serbinenko,<div><br></div><div>Thanks for your answer t=
o my question. I did delete all outputs to the terminal window. However, I =
still see an empty black window popping out. Could you give me any idea abo=
ut it? Thanks.<br clear=3D"all"><div><div class=3D"gmail_signature" data-sm=
artmail=3D"gmail_signature"><div dir=3D"ltr"><div style=3D"text-align:left"=
><br></div><div style=3D"text-align:left">Thanks,<br></div><div style=3D"te=
xt-align:left">Henry Fang</div><div style=3D"text-align:left"><br></div></d=
iv></div></div>
<br><div class=3D"gmail_quote">---------- Forwarded message ----------<br>F=
rom: <b class=3D"gmail_sendername">Mat Troi</b> <span dir=3D"ltr">&lt;<a hr=
ef=3D"mailto:mattroisang@gmail.com">mattroisang@gmail.com</a>&gt;</span><br=
>Date: Mon, Aug 22, 2016 at 5:38 PM<br>Subject: Fwd: A black window pop out=
 after I select a boot entry in grub2<br>To: <a href=3D"mailto:Fanghuangwei=
@gmail.com">Fanghuangwei@gmail.com</a><br><br><br><span class=3D""><br><br>=
---------- Forwarded message ----------<br>From: <b>Vladimir &#39;phcoder&#=
39; Serbinenko</b> &lt;<a href=3D"mailto:phcoder@gmail.com" target=3D"_blan=
k">phcoder@gmail.com</a>&gt;<br>Date: Wednesday, August 10, 2016<br>Subject=
: A black window pop out after I select a boot entry in grub2<br>To: The de=
velopment of GNU GRUB &lt;<a href=3D"mailto:grub-devel@gnu.org" target=3D"_=
blank">grub-devel@gnu.org</a>&gt;<br><br><br></span><p dir=3D"ltr">If no co=
mmand outputs anything, terminal does not appear, so check that no output g=
uess to terminal.</p><div class=3D""><div class=3D"h5">
<br><div class=3D"gmail_quote"><div dir=3D"ltr">Le mer. 10 ao=C3=BBt 2016 1=
6:23, Andrei Borzenkov &lt;<a>arvidjaar@gmail.com</a>&gt; a =C3=A9crit=C2=
=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px=
 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">On Tue, Aug=
 9, 2016 at 12:29 AM, Huangwei Fang &lt;<a>henry.fang@oracle.com</a>&gt; wr=
ote:<br>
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
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/<wbr>listinfo/grub-de=
vel</a><br>
</blockquote></div>
<br>
</div></div></div><br></div></div>

--001a113da5c88dedf0053ab287df--

