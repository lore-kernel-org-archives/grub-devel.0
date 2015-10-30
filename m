Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZsHq2-0000J7-Tx
	for mharc-grub-devel@gnu.org; Fri, 30 Oct 2015 18:07:58 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38199)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZsHpz-0000Dc-0r
	for grub-devel@gnu.org; Fri, 30 Oct 2015 18:07:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZsHpy-0008VU-4S
	for grub-devel@gnu.org; Fri, 30 Oct 2015 18:07:54 -0400
Received: from mail-wm0-x22f.google.com ([2a00:1450:400c:c09::22f]:35426)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZsHpx-0008VQ-UK
	for grub-devel@gnu.org; Fri, 30 Oct 2015 18:07:54 -0400
Received: by wmll128 with SMTP id l128so22220773wml.0
	for <grub-devel@gnu.org>; Fri, 30 Oct 2015 15:07:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=c15FodKc3C97XN5s8xHf5Y42eQh285TAfW12RVAPcwM=;
	b=RCBHshI6GJIEpfwgYrKaZDzM/zdJm0xFAbFoxmq+wDDDD4jfEdDl3qhYZ/wzzv0DLA
	+UXMMA38DsyGQTkwwUCCeEiK7TVXCxTTPZKt7V9LjvOHwPtXMXZ0rfEav1UAuZINX4a/
	8SunR3GjBFcCnLiw8xtVf5ev/Vmq+ADYkGLS/d2G1pxTwtTxHwASX9ZKYzjDw8BcSLxs
	y2vyYv3BQUC1gpifiJAl7o5NIwew3QJ9LT53ZhBfPthV1CoEacHZCHJblIxn0xvVzPOV
	zuhW0yIvaL3g/kKbxHfE11l1BLB3ux0Qh2/jOn7JXyg55HWjEnEa0N5de7QIMvfyTra2
	u51Q==
MIME-Version: 1.0
X-Received: by 10.28.91.72 with SMTP id p69mr472518wmb.49.1446242873326; Fri,
	30 Oct 2015 15:07:53 -0700 (PDT)
Received: by 10.27.75.146 with HTTP; Fri, 30 Oct 2015 15:07:52 -0700 (PDT)
Received: by 10.27.75.146 with HTTP; Fri, 30 Oct 2015 15:07:52 -0700 (PDT)
In-Reply-To: <5633CDCD.10004@gmail.com>
References: <56337DF8.5050802@gmail.com>
	<5633CDCD.10004@gmail.com>
Date: Fri, 30 Oct 2015 23:07:52 +0100
Message-ID: <CAEaD8JMXpvg8OW7bjG6dg9YFQ4SwtwrJKPhUZzGoXA_T-RiKvw@mail.gmail.com>
Subject: Re: Anonymous commit (empty Author and Committer)
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a114435b0b9417f052359a846
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c09::22f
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
X-List-Received-Date: Fri, 30 Oct 2015 22:07:56 -0000

--001a114435b0b9417f052359a846
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 30 Oct 2015 9:06 pm, "Vladimir '=CF=86-coder/phcoder' Serbinenko" <
phcoder@gmail.com> wrote:
>
> On 30.10.2015 15:26, Andrei Borzenkov wrote:
> > See
> >
http://git.savannah.gnu.org/cgit/grub.git/commit/?id=3D206676601eb853fc319d=
f14cd3398fbdfde665ac
> >
> >
> > I was not even aware that this is possible. Is there anything on server
> > side that can prevent it?
> >
> > Would be good if commit were amended and force pushed to fix it.
> >
> It is a bug in SGit. I'll investigate how it happened
Turns out I didn't fill out my name and email after sgit reinstall and it
happily made a commit with no name rather than bailing out like normal git
does. I'll make a patch for sgit
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> > .
> >
>
>

--001a114435b0b9417f052359a846
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr"><br>
On 30 Oct 2015 9:06 pm, &quot;Vladimir &#39;=CF=86-coder/phcoder&#39; Serbi=
nenko&quot; &lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&=
gt; wrote:<br>
&gt;<br>
&gt; On 30.10.2015 15:26, Andrei Borzenkov wrote:<br>
&gt; &gt; See<br>
&gt; &gt; <a href=3D"http://git.savannah.gnu.org/cgit/grub.git/commit/?id=
=3D206676601eb853fc319df14cd3398fbdfde665ac">http://git.savannah.gnu.org/cg=
it/grub.git/commit/?id=3D206676601eb853fc319df14cd3398fbdfde665ac</a><br>
&gt; &gt;<br>
&gt; &gt;<br>
&gt; &gt; I was not even aware that this is possible. Is there anything on =
server<br>
&gt; &gt; side that can prevent it?<br>
&gt; &gt;<br>
&gt; &gt; Would be good if commit were amended and force pushed to fix it.<=
br>
&gt; &gt;<br>
&gt; It is a bug in SGit. I&#39;ll investigate how it happened<br>
Turns out I didn&#39;t fill out my name and email after sgit reinstall and =
it happily made a commit with no name rather than bailing out like normal g=
it does. I&#39;ll make a patch for sgit<br>
&gt; &gt; _______________________________________________<br>
&gt; &gt; Grub-devel mailing list<br>
&gt; &gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; &gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">htt=
ps://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt; &gt; .<br>
&gt; &gt;<br>
&gt;<br>
&gt;<br>
</p>

--001a114435b0b9417f052359a846--

