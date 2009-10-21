Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N0PaK-0001w6-4q
	for mharc-grub-devel@gnu.org; Tue, 20 Oct 2009 21:01:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N0PaI-0001vk-A7
	for grub-devel@gnu.org; Tue, 20 Oct 2009 21:01:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N0PaD-0001uu-De
	for grub-devel@gnu.org; Tue, 20 Oct 2009 21:01:49 -0400
Received: from [199.232.76.173] (port=46803 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N0PaD-0001ur-8R
	for grub-devel@gnu.org; Tue, 20 Oct 2009 21:01:45 -0400
Received: from mail-vw0-f183.google.com ([209.85.212.183]:57829)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pxwpxw8@gmail.com>) id 1N0PaC-00062d-MB
	for grub-devel@gnu.org; Tue, 20 Oct 2009 21:01:44 -0400
Received: by vws13 with SMTP id 13so2725668vws.14
	for <grub-devel@gnu.org>; Tue, 20 Oct 2009 18:01:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=R7jKcTXxQieEwbfSF3bIpUaO+HOMYXxBLoPbWgrfV3w=;
	b=D5eUlzMot9c3amF63NX2HtWnQCxTkxBHEkzJ3Iy16msl9cJu4sR7PxVwlxnkKtl0hk
	l/YChUgc8rZ4CGtslSnsgYBdAF1zgZbnFB2Bpn9hvdUPFL45G2kp5teMdcY/XYHqgf+n
	IXMqk/Qd/ooLITCSOfplrcetMF5gdnswTgLrk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=FkQ4vemNr98/hGtVCg8drV2H1Rxyiwng9EhRGrd9uBeAUfC9RRZGQY6NOYYIVnQAt8
	NrHHag9ske0AJusE3VHeYdGQTXRX5fkt/YAUekYLp0UA1m9cb246jyjEhj/Dofwzq3SW
	mxjEw5SU8iowBi1VUkwRFoFTDfyiz7efVb65Q=
MIME-Version: 1.0
Received: by 10.220.126.155 with SMTP id c27mr1471497vcs.81.1256086902979; 
	Tue, 20 Oct 2009 18:01:42 -0700 (PDT)
In-Reply-To: <a5d587fb0910201231y1d0acb1od3f3f2946bd6b31f@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<ca0f59980910101221o79b203f8o792c2b4c31e63c5f@mail.gmail.com>
	<a5d587fb0910101554v4475265le2a45465b5b9fa5d@mail.gmail.com>
	<ca0f59980910102058q367db508vb4f7b0454d3b90a@mail.gmail.com>
	<a5d587fb0910110303h6852f332r4c80d0ce3d54948f@mail.gmail.com>
	<ca0f59980910161347s34dc14c7g7f66d118bf777844@mail.gmail.com>
	<ca0f59980910171301i59c1ae9cic26c6aa1fccec550@mail.gmail.com>
	<ca0f59980910181001m2bd8b87ck11117e8cec06b847@mail.gmail.com>
	<ca0f59980910200752l28783c82xdbedfdef530276ee@mail.gmail.com>
	<a5d587fb0910201231y1d0acb1od3f3f2946bd6b31f@mail.gmail.com>
Date: Wed, 21 Oct 2009 12:01:42 +1100
Message-ID: <48f46e890910201801r3998e459od1d93986085500ab@mail.gmail.com>
From: Peter Cros <pxwpxw8@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0016369209b2a8bd8404766785b8
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [GITGRUB] New menu interface (implementation)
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
X-List-Received-Date: Wed, 21 Oct 2009 01:01:50 -0000

--0016369209b2a8bd8404766785b8
Content-Type: text/plain; charset=ISO-8859-1

I find that the 2 terminal configuration with hotkey switch can be very
useful alternative in some situations (debugging ...) , particularly on
1920x1200 screen.  Single screen popup can be default for normal use.

On Wed, Oct 21, 2009 at 6:31 AM, Michal Suchanek <hramrach@centrum.cz>wrote:

> 2009/10/20 Bean <bean123ch@gmail.com>:
>
> > menu_prev_anchor, you can assign these to other keys. The demo adds
> > the two terminal example. Inside terminal, direction key and TAB are
> > all used, so you need to assign another hotkey to switch between the
> > two window. The demo uses f6:
> >
> > f6 = menu_next_anchor
>
> This is an interesting addition but I'm not sure where this would be used.
>
> Normally one terminal is enough so you can just open it fullscreen and
> close it when you want to do something else.
>
> Thanks
>
> Michal
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Cros (pxw)

--0016369209b2a8bd8404766785b8
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

I find that the 2 terminal configuration with hotkey switch can be very use=
ful alternative in some situations (debugging ...) , particularly on 1920x1=
200 screen.=A0 Single screen popup can be default for normal use.<br><br><d=
iv class=3D"gmail_quote">
On Wed, Oct 21, 2009 at 6:31 AM, Michal Suchanek <span dir=3D"ltr">&lt;<a h=
ref=3D"mailto:hramrach@centrum.cz">hramrach@centrum.cz</a>&gt;</span> wrote=
:<br><blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(=
204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
2009/10/20 Bean &lt;<a href=3D"mailto:bean123ch@gmail.com">bean123ch@gmail.=
com</a>&gt;:<br><br><div class=3D"im">&gt; menu_prev_anchor, you can assign=
 these to other keys. The demo adds<br>
&gt; the two terminal example. Inside terminal, direction key and TAB are<b=
r>
&gt; all used, so you need to assign another hotkey to switch between the<b=
r>
&gt; two window. The demo uses f6:<br>
&gt;<br>
&gt; f6 =3D menu_next_anchor<br>
<br>
</div>This is an interesting addition but I&#39;m not sure where this would=
 be used.<br>
<br>
Normally one terminal is enough so you can just open it fullscreen and<br>
close it when you want to do something else.<br>
<br>
Thanks<br>
<font color=3D"#888888"><br>
Michal<br>
</font><div><div></div><div class=3D"h5"><br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br><br clear=3D"all"><br>-- <br>Cros (pxw)<=
br><br><br>

--0016369209b2a8bd8404766785b8--


