Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cHZtA-0003R5-Md
	for mharc-grub-devel@gnu.org; Thu, 15 Dec 2016 12:32:16 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34758)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1cHZt7-0003Cm-Ur
	for grub-devel@gnu.org; Thu, 15 Dec 2016 12:32:15 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1cHZt3-0002EN-IQ
	for grub-devel@gnu.org; Thu, 15 Dec 2016 12:32:13 -0500
Received: from mail-qt0-f181.google.com ([209.85.216.181]:34480)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <ignat@cloudflare.com>)
	id 1cHZt3-0001ul-Bn
	for grub-devel@gnu.org; Thu, 15 Dec 2016 12:32:09 -0500
Received: by mail-qt0-f181.google.com with SMTP id n6so63674262qtd.1
	for <grub-devel@gnu.org>; Thu, 15 Dec 2016 09:31:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cloudflare.com; s=google;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=HnX0diPmXlS1ZNjoeNmDH4WQPEbUHdomWgKjY1tZB/8=;
	b=h4yjkkVGkSOAvAYsQH8yagybwo2Gu8kqJlf+g4/XYpceIlGcElkPhW6m+/VRgA0S+9
	zf0CKzpLMb17MC/lZIDaLmIkW8l/7R5Oep4J3mnyk3BRLmMYn94dehx2lKwGVDUCuBCj
	k0HARca9OmXrPmvwBrQRvRNnz1slu7KzRtSlg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=HnX0diPmXlS1ZNjoeNmDH4WQPEbUHdomWgKjY1tZB/8=;
	b=NSOaTOArAY6KcQ2wEtIqcYjvPoHk8xCxVwZPLRNT4+vzPMX9EZOvmZBy05w2DsdE3f
	9PcN/o1Ml7ont0LXSi7dYYX2dJmHQHHvWGpYV0OmmBbBUOcISGblxD9c+fKuvhDaAXAW
	H9+Zo1/Z/k4YTVK/46LbLYTxhfxlkdWLQg4TdDC0RH0vh5KV/fBBLMgHCPtTpEaoLNHh
	8/WaBoWwmqF2X8rlmvnkz+fidbHZdYV28J+jWFcPy9E/0a474p51/TgmJx5OSvPy5ihw
	/AFPqT58PRIfOjqVgCh5bOjn5cP3mSyFXwEVduMH/d84Fd7p92kKcpSaij53aPbTbFE2
	wB8w==
X-Gm-Message-State: AIkVDXJsAqxuRYKwi9+37DTCKpj5C/eDAcpDPANHzIoRORxQp3TCWDegFIWrBgYkBGsYa3GG4LApNZco4GCvcahg
X-Received: by 10.237.63.75 with SMTP id q11mr1948372qtf.189.1481823045956;
	Thu, 15 Dec 2016 09:30:45 -0800 (PST)
MIME-Version: 1.0
Received: by 10.237.37.242 with HTTP; Thu, 15 Dec 2016 09:30:45 -0800 (PST)
In-Reply-To: <20161212132021.GA6640@router-fw-old.local.net-space.pl>
References: <1480697919-23371-1-git-send-email-ignat@cloudflare.com>
	<e4b03c7f-2f8b-910c-54ac-949b4b759a88@gmail.com>
	<CALrw=nH=ajqpqmBW31Zh53WMkHpOPc3K-nBcr_thE8h=v_fHOA@mail.gmail.com>
	<20161212132021.GA6640@router-fw-old.local.net-space.pl>
From: Ignat Korchagin <ignat@cloudflare.com>
Date: Thu, 15 Dec 2016 17:30:45 +0000
Message-ID: <CALrw=nFyx97ErRy6xvvaTB_FpBYhmLcdUY5pMS9wkh6NNk-K0g@mail.gmail.com>
Subject: Re: [PATCH v2] verify: search keyid in hashed signature subpackets
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Andrei Borzenkov <arvidjaar@gmail.com>,
	The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a114077b246638a0543b5d0de
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.216.181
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
X-List-Received-Date: Thu, 15 Dec 2016 17:32:15 -0000

--001a114077b246638a0543b5d0de
Content-Type: text/plain; charset=UTF-8

Hi,

> please be patient
I'm not in a hurry. Like probably everyone else I have a fork repo where
all changes are present. Just wanted to rely more on upstream in the future

> Unfortunately it takes time especially if backlog is huge
That is my point: if environment is more friendly, probably you would get
more help in working through backlog

But, anyway, back to the patch: I recovered some of the context of my code,
so here are the details

> I think this loop is overcomplicated. In all other places we assume that
> short read from grub_file_read means error.
This loop validates incorrect (or even bogus) signature format.
The format should be (simplified) |total len|subpack1|subpack2|....
Each subpacket has its own length specified as well
This loop tries to verify that the overall processed packet length match.
Since we we process arbitrary length here, I do not see a better approach

As for other concerns I commented in my previous reply to the patch.

Thank you.

On Mon, Dec 12, 2016 at 1:20 PM, Daniel Kiper <dkiper@net-space.pl> wrote:

> Hi Ignat,
>
> On Sun, Dec 11, 2016 at 02:51:00PM +0000, Ignat Korchagin wrote:
> > General thoughts:
> > Just a reminder: this patch tries to fix a BUG in code, which was
> > present from the introduction of this functionality and acknowledged
> > for more than 9 month now. The goal of this patch is to fix it without
> > introducing too much change. We are spending too much time "improving"
> > things and forgetting that basic functionality is broken.
>
> [...]
>
> Thank you for your work. I understand your POV but I think that Andrei's
> questions
> are valid too. I know that this sounds stupid but please be patient. We
> are trying
> to rectify all GRUB2 maintenance issues. Unfortunately it takes time
> especially if
> backlog is huge. Personally I can promise that I will do my best to get
> your fixes
> into 2.02 release. However, we need your support and a bit of
> understanding too.
>
> Daniel
>

--001a114077b246638a0543b5d0de
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi,<div><br></div><div>&gt;=C2=A0<span style=3D"font-size:=
12.8px">please be patient</span></div><div><span style=3D"font-size:12.8px"=
>I&#39;m not in a hurry. Like probably everyone else I have a fork repo whe=
re all changes are present. Just wanted to rely more on upstream in the fut=
ure</span></div><div><br></div><div>&gt;=C2=A0<span style=3D"font-size:12.8=
px">Unfortunately it takes time especially if=C2=A0</span><span style=3D"fo=
nt-size:12.8px">backlog is huge</span></div><div><span style=3D"font-size:1=
2.8px">That is my point: if environment is more friendly, probably you woul=
d get more help in working through backlog</span></div><div><span style=3D"=
font-size:12.8px"><br></span></div><div><span style=3D"font-size:12.8px">Bu=
t, anyway, back to the patch: I recovered some of the context of my code, s=
o here are the details</span></div><div><span style=3D"font-size:12.8px"><b=
r></span></div><div><span style=3D"color:rgb(80,0,80);font-size:12.8px">&gt=
; I think this loop is overcomplicated. In all other places we assume that<=
/span><br style=3D"color:rgb(80,0,80);font-size:12.8px"><span style=3D"colo=
r:rgb(80,0,80);font-size:12.8px">&gt; short read from grub_file_read means =
error.</span></div><div><span style=3D"color:rgb(80,0,80);font-size:12.8px"=
>This loop validates incorrect (or even bogus) signature format.</span></di=
v><div><span style=3D"color:rgb(80,0,80);font-size:12.8px">The format shoul=
d be (simplified) |total len|subpack1|subpack2|....</span></div><div><font =
color=3D"#500050"><span style=3D"font-size:12.8px">Each subpacket has its o=
wn length specified as well</span></font></div><div><font color=3D"#500050"=
><span style=3D"font-size:12.8px">This loop tries to verify that the overal=
l processed packet length match.</span></font></div><div><font color=3D"#50=
0050"><span style=3D"font-size:12.8px">Since we we process arbitrary length=
 here, I do not see a better approach</span></font></div><div><font color=
=3D"#500050"><span style=3D"font-size:12.8px"><br></span></font></div><div>=
<font color=3D"#500050"><span style=3D"font-size:12.8px">As for other conce=
rns I commented in my previous reply to the patch.</span></font></div><div>=
<font color=3D"#500050"><span style=3D"font-size:12.8px"><br></span></font>=
</div><div><font color=3D"#500050"><span style=3D"font-size:12.8px">Thank y=
ou.</span></font></div><div class=3D"gmail_extra"><br><div class=3D"gmail_q=
uote">On Mon, Dec 12, 2016 at 1:20 PM, Daniel Kiper <span dir=3D"ltr">&lt;<=
a href=3D"mailto:dkiper@net-space.pl" target=3D"_blank">dkiper@net-space.pl=
</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"margin=
:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex"=
>Hi Ignat,<br>
<span class=3D"m_-3241768839966435030gmail-"><br>
On Sun, Dec 11, 2016 at 02:51:00PM +0000, Ignat Korchagin wrote:<br>
&gt; General thoughts:<br>
&gt; Just a reminder: this patch tries to fix a BUG in code, which was<br>
&gt; present from the introduction of this functionality and acknowledged<b=
r>
&gt; for more than 9 month now. The goal of this patch is to fix it without=
<br>
&gt; introducing too much change. We are spending too much time &quot;impro=
ving&quot;<br>
&gt; things and forgetting that basic functionality is broken.<br>
<br>
</span>[...]<br>
<br>
Thank you for your work. I understand your POV but I think that Andrei&#39;=
s questions<br>
are valid too. I know that this sounds stupid but please be patient. We are=
 trying<br>
to rectify all GRUB2 maintenance issues. Unfortunately it takes time especi=
ally if<br>
backlog is huge. Personally I can promise that I will do my best to get you=
r fixes<br>
into 2.02 release. However, we need your support and a bit of understanding=
 too.<br>
<span class=3D"m_-3241768839966435030gmail-HOEnZb"><font color=3D"#888888">=
<br>
Daniel<br>
</font></span></blockquote></div><br></div></div>

--001a114077b246638a0543b5d0de--

