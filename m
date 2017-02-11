Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ccety-0000QU-Kw
	for mharc-grub-devel@gnu.org; Sat, 11 Feb 2017 16:08:14 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60616)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ccetu-0000Pn-S5
	for grub-devel@gnu.org; Sat, 11 Feb 2017 16:08:12 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ccett-0002U4-A0
	for grub-devel@gnu.org; Sat, 11 Feb 2017 16:08:10 -0500
Received: from mail-ua0-x230.google.com ([2607:f8b0:400c:c08::230]:36426)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1ccett-0002TH-3i
	for grub-devel@gnu.org; Sat, 11 Feb 2017 16:08:09 -0500
Received: by mail-ua0-x230.google.com with SMTP id 96so48114456uaq.3
	for <grub-devel@gnu.org>; Sat, 11 Feb 2017 13:08:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=oyFYXtrH9DyS9MuhBmfU/ZbVTBq2mgQfElLwLFyZSrc=;
	b=q3GHkpkAPG46PlcX0Pt+9ZNdVk08FJF1ZJuBr1Py4NEzXXbs/9sWy2nkKj9xCF2Fky
	+trsDXts9vvZASK0TKdBZYhZyiKvca83O3Zfik6veiWB66G6uM+t1LsKFR+jRyuUH0b1
	3Y7z6JG19TYdPi6ahZdKgZCf8YK3oMlGPpsF6oOW1paJzQGG198Q29KI1WNJpooBLf/J
	sfPKMxscNMfiiTXBvPxolsX4LYP0YOJugtsfxvV3PezvScU3nLQJeBwxPxVVPYsJ7w9b
	k88TJGmlXyGQc+eJz0g3DkLX/bDWu1lGLGDX273Fk/bIsQoVvzjAMQvUnBopL7IgTmYm
	lbzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=oyFYXtrH9DyS9MuhBmfU/ZbVTBq2mgQfElLwLFyZSrc=;
	b=BeiW7gbMnsKfGxK9OAWEdTdj6PP8ebwwSInG2OYcgqlQi7MsD21NbADccZtkucB4n3
	YBBG4JvrpSLUqzQ6I4S+13xNzCTtPBuUJBAZJqJwrXiPZLJEnj546CWHwFOQRB6aQJac
	lU75s9Dksl/M/feK2VXSoCMmtLnvg3gdf45e/cezTtVRwZoP2N2pO2GQgDGSlTkbh5hr
	S7x9VGugCU0yu6+CnUGTpGMUpzQpQFLBeXbLsIP7zRGmScB6+uOZvfzljA68J3hHzzpz
	RQ5fgMRAixNF7afTTfh5Sm49o2nIVkWtQ7XEOYNfrn6MEP4iPxGd5O5Z3eY/ms5NcPOI
	nuCA==
X-Gm-Message-State: AMke39kAcNgHgFUxbPS4j/jwcKzkmax/t1xL7DAHamCPvwn6RKMWJADY1ME7mPiIcqqAFizNLr+9qjI5MwjxQQ==
X-Received: by 10.176.1.79 with SMTP id 73mr7887943uak.170.1486847286781; Sat,
	11 Feb 2017 13:08:06 -0800 (PST)
MIME-Version: 1.0
References: <20170211135314.GY21587@bitfolk.com>
	<ea0a82ac-4879-df9c-8f00-64901dd4dbd6@gmail.com>
	<20170211152643.GH1804@bitfolk.com> <20170211171934.GJ1804@bitfolk.com>
	<c2aac08e-3249-c97f-ea41-be13c8c63991@gmail.com>
In-Reply-To: <c2aac08e-3249-c97f-ea41-be13c8c63991@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 11 Feb 2017 21:07:55 +0000
Message-ID: <CAEaD8JPFfFvRk8Vk9vYCqWd_aRYFS_BxwvVVbFi4oWGYGOYB1A@mail.gmail.com>
Subject: Re: pvgrub2 legacy_configfile issues: /sbin/init exec error -8
To: The development of GNU GRUB <grub-devel@gnu.org>,
	Andy Smith <andy@strugglers.net>
Content-Type: multipart/mixed; boundary=001a1141482c5d46320548479c53
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c08::230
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
X-List-Received-Date: Sat, 11 Feb 2017 21:08:13 -0000

--001a1141482c5d46320548479c53
Content-Type: multipart/alternative; boundary=001a1141482c5d46260548479c51

--001a1141482c5d46260548479c51
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Sat, 11 Feb 2017, 19:45 Andrei Borzenkov <arvidjaar@gmail.com> wrote:

> 11.02.2017 20:19, Andy Smith =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> > Hello,
> >
> > On Sat, Feb 11, 2017 at 03:26:43PM +0000, Andy Smith wrote:
> >> Here is what the config looks like if I interrupt the boot and go to
> >> edit it:
> >>
> >> set root=3D'(hd0,1)'; set legacy_hdbias=3D'0'
> >> legacy_kernel   '/boot/vmlinuz-3.16.0-4-amd64'
> '/boot/vmlinuz-3.16.0-4-amd64'
> 'root=3DUUID=3D38420e46-6123-477d-ba23-baeba8ac0d59' 'ro'
> >> legacy_initrd '/boot/initrd.img-3.16.0-4-amd64'
> '/boot/initrd.img-3.16.0-4-amd64'
> >
> > Over on the xen-users list, Sarah Newman pointed out that the
> > legacy_initrd line should not have a repeated argument:
> >
> >
> https://lists.xenproject.org/archives/html/xen-users/2017-02/msg00029.htm=
l
> >
> > If I edit away the repetition, so that the config line is:
> >
> > legacy_initrd '/boot/initrd.img-3.16.0-4-amd64'
> >
> > then this boots fine.
> >
>
> This was explicitly added in commit
> 9fb175ed9a48102543867f8006842628cc41217c. I do not understand the
> purpose of this (is there any requirement that multiboot kernel/module
> gets its name as the first parameter?)
>
> @Vladimir? Either we need to revert this, or add similar handling to
> legacy_initrd, but I miss why we need it in the first place.
>
For multiboot module old grub was passing module file name on module
command line, so legacy_configfile should replicate this behaviour. But in
Linux case it shouldn't have ended up loading twice. We need additional
code in legacy_initrd. Please try the attached patch

>
> > Should I report this in grub's bugzilla?
> >
>
> Sure. Although I still wonder why it fails. I.e. kernel should simply
> extract the same initrd content twice, why it causes such effect?
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a1141482c5d46260548479c51
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Sat, 11 Feb 2017, 19=
:45 Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@g=
mail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D=
"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">11.02.2017 =
20:19, Andy Smith =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br class=3D"gmail_msg">
&gt; Hello,<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt; On Sat, Feb 11, 2017 at 03:26:43PM +0000, Andy Smith wrote:<br class=
=3D"gmail_msg">
&gt;&gt; Here is what the config looks like if I interrupt the boot and go =
to<br class=3D"gmail_msg">
&gt;&gt; edit it:<br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; set root=3D&#39;(hd0,1)&#39;; set legacy_hdbias=3D&#39;0&#39;<br c=
lass=3D"gmail_msg">
&gt;&gt; legacy_kernel=C2=A0 =C2=A0&#39;/boot/vmlinuz-3.16.0-4-amd64&#39; &=
#39;/boot/vmlinuz-3.16.0-4-amd64&#39; &#39;root=3DUUID=3D38420e46-6123-477d=
-ba23-baeba8ac0d59&#39; &#39;ro&#39;<br class=3D"gmail_msg">
&gt;&gt; legacy_initrd &#39;/boot/initrd.img-3.16.0-4-amd64&#39; &#39;/boot=
/initrd.img-3.16.0-4-amd64&#39;<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt; Over on the xen-users list, Sarah Newman pointed out that the<br class=
=3D"gmail_msg">
&gt; legacy_initrd line should not have a repeated argument:<br class=3D"gm=
ail_msg">
&gt;<br class=3D"gmail_msg">
&gt;=C2=A0 =C2=A0 =C2=A0<a href=3D"https://lists.xenproject.org/archives/ht=
ml/xen-users/2017-02/msg00029.html" rel=3D"noreferrer" class=3D"gmail_msg" =
target=3D"_blank">https://lists.xenproject.org/archives/html/xen-users/2017=
-02/msg00029.html</a><br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt; If I edit away the repetition, so that the config line is:<br class=3D=
"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt; legacy_initrd &#39;/boot/initrd.img-3.16.0-4-amd64&#39;<br class=3D"gm=
ail_msg">
&gt;<br class=3D"gmail_msg">
&gt; then this boots fine.<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
This was explicitly added in commit<br class=3D"gmail_msg">
9fb175ed9a48102543867f8006842628cc41217c. I do not understand the<br class=
=3D"gmail_msg">
purpose of this (is there any requirement that multiboot kernel/module<br c=
lass=3D"gmail_msg">
gets its name as the first parameter?)<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
@Vladimir? Either we need to revert this, or add similar handling to<br cla=
ss=3D"gmail_msg">
legacy_initrd, but I miss why we need it in the first place.<br class=3D"gm=
ail_msg"></blockquote></div><div>For multiboot module old grub was passing =
module file name on module command line, so legacy_configfile should replic=
ate this behaviour. But in Linux case it shouldn&#39;t have ended up loadin=
g twice. We need additional code in legacy_initrd. Please try the attached =
patch</div><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" sty=
le=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br class=3D"gmail_msg">
&gt; Should I report this in grub&#39;s bugzilla?<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
Sure. Although I still wonder why it fails. I.e. kernel should simply<br cl=
ass=3D"gmail_msg">
extract the same initrd content twice, why it causes such effect?<br class=
=3D"gmail_msg">
<br class=3D"gmail_msg">
_______________________________________________<br class=3D"gmail_msg">
Grub-devel mailing list<br class=3D"gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_blank"=
>Grub-devel@gnu.org</a><br class=3D"gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/l=
istinfo/grub-devel</a><br class=3D"gmail_msg">
</blockquote></div>

--001a1141482c5d46260548479c51--
--001a1141482c5d46320548479c53
Content-Type: text/plain; charset=US-ASCII; name="initrd.diff"
Content-Disposition: attachment; filename="initrd.diff"
Content-Transfer-Encoding: base64
Content-ID: <15a2f00ca6d27580f311>
X-Attachment-Id: 15a2f00ca6d27580f311

ZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy9sZWdhY3ljZmcuYyBiL2dydWItY29yZS9j
b21tYW5kcy9sZWdhY3ljZmcuYwppbmRleCBkZDlkOWYxLi4yNDU0NmJmIDEwMDY0NAotLS0gYS9n
cnViLWNvcmUvY29tbWFuZHMvbGVnYWN5Y2ZnLmMKKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2xl
Z2FjeWNmZy5jCkBAIC01MTcsNyArNTE3LDcgQEAgZ3J1Yl9jbWRfbGVnYWN5X2luaXRyZCAoc3Ry
dWN0IGdydWJfY29tbWFuZCAqbXljbWQgX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpLAogI2VuZGlm
CiAJCQkgICApOwogCi0gICAgICByZXR1cm4gY21kLT5mdW5jIChjbWQsIGFyZ2MsIGFyZ3MpOwor
ICAgICAgcmV0dXJuIGNtZC0+ZnVuYyAoY21kLCBhcmdjID8gYXJnYyAtIDEgOiAwLCBhcmdzICsg
MSk7CiAgICAgfQogICBpZiAoa2VybmVsX3R5cGUgPT0gTVVMVElCT09UKQogICAgIHsK
--001a1141482c5d46320548479c53--

