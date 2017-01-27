Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cXEky-0000VZ-Jd
	for mharc-grub-devel@gnu.org; Fri, 27 Jan 2017 17:12:32 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41789)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cXEkv-0000VN-RF
	for grub-devel@gnu.org; Fri, 27 Jan 2017 17:12:31 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cXEku-0004HK-DA
	for grub-devel@gnu.org; Fri, 27 Jan 2017 17:12:29 -0500
Received: from mail-ua0-x241.google.com ([2607:f8b0:400c:c08::241]:35467)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1cXEku-0004HE-70
	for grub-devel@gnu.org; Fri, 27 Jan 2017 17:12:28 -0500
Received: by mail-ua0-x241.google.com with SMTP id 96so25816768uaq.2
	for <grub-devel@gnu.org>; Fri, 27 Jan 2017 14:12:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=PWala9sRPLM0Ro2xCg0wokj1OWW3ycIjg90K3BVMDDg=;
	b=kYOeWnXVdzLhjNTg1IbGrb99KcwDeE+JaA6C8eOeuxpkrpwS0zMEyMcSo6I4JGA5yq
	W7Eb9ztDuuW6NAVbIIgI5q47+8ayVVl3zjjGHy/QoSWzfv0lWS9HHaRSfqq0BIJD1bkm
	pih4M6MElVtOBdHwTOvF6QFvv6XqfCmIpmrhJVqBMeJOnxCgf/bw0qL2nvre4KbssG1j
	JEq4s/FtVJ32zd/j7S4Gf3NFQAHExDqCFCSRYHSyUWarNix/qhAhKr1bOrQfOBnG5CqQ
	97//qscqnDIk5/2zYSqlIgc2nHnlrtI1iyOOi+C+/uiylCLtxs8ClS/TwSN5Ehn6GMLU
	CksA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=PWala9sRPLM0Ro2xCg0wokj1OWW3ycIjg90K3BVMDDg=;
	b=AA2wTfiHjwrC1sq3sYyhA1N+6cvTVvUvgVgRoPIg2XoAETACdb0Pa+KwtEIEihsV2f
	FE/f4nh7kE/I18ZA1w30aD054HOHYcxhCwRp17ERYilSeVWConQUOOl9dMxfQb98ECDG
	tjBrsSQyQ7pvu4Cg8jHGkqVX9VOu2Q8PR4A0Bo/AvjaecrT0P3Bhi1k2HjdSFVDb54XO
	HMZfA7crBzpYftVv+oNug8nk/FXaN3ibp+50HgwwlyejWyNrre78ZBUB4LyF33IZN5Ri
	f5gJC/61EqtxhRGPnvAw1vInZqW1Da9zEh5T4RSn5/CTwM4kBGezkB4uhJbOEepSxv8R
	vfHg==
X-Gm-Message-State: AIkVDXKCmCWMcSFJQ8JyijaRr5DD7W2KUVWwON4nSB5B1ZWxNLFNKO4s1hKjmTFfo2NVTk5VZrg0rM0BU3jfFg==
X-Received: by 10.159.37.71 with SMTP id 65mr4528544uaz.134.1485555147677;
	Fri, 27 Jan 2017 14:12:27 -0800 (PST)
MIME-Version: 1.0
References: <1472045782-11346-1-git-send-email-carlo@caione.org>
	<1472045782-11346-2-git-send-email-carlo@caione.org>
	<a57344b1-05e3-c7d0-f06d-1e1567bc7486@gmail.com>
	<CAL9uMOEJs3Ffvv62YdDgaDYCbbmdsyVTm4o4tGN1FpXEGym2WA@mail.gmail.com>
In-Reply-To: <CAL9uMOEJs3Ffvv62YdDgaDYCbbmdsyVTm4o4tGN1FpXEGym2WA@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 27 Jan 2017 22:12:17 +0000
Message-ID: <CAEaD8JMD6X1-+H=Gq5w0GgGx8hTfk1MDqr+X=0_HdMqsAMxiNw@mail.gmail.com>
Subject: Re: [PATCH] FAT/exFAT: Fix wrong size detection for files > 4GB
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: arvidjaar@gmail.com
Content-Type: multipart/alternative; boundary=94eb2c12308adf26e805471ac2d7
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c08::241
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
X-List-Received-Date: Fri, 27 Jan 2017 22:12:31 -0000

--94eb2c12308adf26e805471ac2d7
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Committed, thanks. Sorry for delay

On Thu, 25 Aug 2016, 13:52 Carlo Caione <carlo@endlessm.com> wrote:

> On Wed, Aug 24, 2016 at 9:37 PM, Andrei Borzenkov <arvidjaar@gmail.com>
> wrote:
> > 24.08.2016 16:36, Carlo Caione =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> >> From: Carlo Caione <carlo@endlessm.com>
> >>
> >> For exFAT the file size can be > 4GB. The 'grub_fat_data' is still
> >> marking the 'file_size' as grub_ssize_t that is always 32bit when
> >> compiling for i386-pc also when using exFAT.
> >>
> >> This is causing a problem when trying to open in loopback a > 4GB file
> >> from an exFAT partition.
> >>
> >> Fix this modifying the size of the 'file_size' according to the
> >> MODE_EXFAT define.
> >>
> >> Signed-off-by: Carlo Caione <carlo@endlessm.com>
> >> ---
> >>  grub-core/fs/fat.c | 6 +++++-
> >>  1 file changed, 5 insertions(+), 1 deletion(-)
> >>
> >> diff --git a/grub-core/fs/fat.c b/grub-core/fs/fat.c
> >> index 79fe864..d5212c2 100644
> >> --- a/grub-core/fs/fat.c
> >> +++ b/grub-core/fs/fat.c
> >> @@ -183,7 +183,11 @@ struct grub_fat_data
> >>    grub_uint32_t num_clusters;
> >>
> >>    grub_uint8_t attr;
> >> -  grub_ssize_t file_size;
> >> +#ifndef MODE_EXFAT
> >> +  grub_uint32_t file_size;
> >> +#else
> >> +  grub_uint64_t file_size;
> >> +#endif
> >>    grub_uint32_t file_cluster;
> >>    grub_uint32_t cur_cluster_num;
> >>    grub_uint32_t cur_cluster;
> >>
> >
> > Looks correct except I'd use conditon "ifdef MODE_EXFAT", negative
> > condition looks strange in such cases.
>
> This pattern is literally used 5 lines above and all over the place in
> fat.c
> It would look strange otherwise.
>
> --
> Carlo Caione  |  +39.340.80.30.096  |  Endless
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--94eb2c12308adf26e805471ac2d7
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Committed, thanks. Sorry for delay<br><br><div class=3D"gmail_quote"><div d=
ir=3D"ltr">On Thu, 25 Aug 2016, 13:52 Carlo Caione &lt;<a href=3D"mailto:ca=
rlo@endlessm.com">carlo@endlessm.com</a>&gt; wrote:<br></div><blockquote cl=
ass=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;p=
adding-left:1ex">On Wed, Aug 24, 2016 at 9:37 PM, Andrei Borzenkov &lt;<a h=
ref=3D"mailto:arvidjaar@gmail.com" class=3D"gmail_msg" target=3D"_blank">ar=
vidjaar@gmail.com</a>&gt; wrote:<br class=3D"gmail_msg">
&gt; 24.08.2016 16:36, Carlo Caione =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br clas=
s=3D"gmail_msg">
&gt;&gt; From: Carlo Caione &lt;<a href=3D"mailto:carlo@endlessm.com" class=
=3D"gmail_msg" target=3D"_blank">carlo@endlessm.com</a>&gt;<br class=3D"gma=
il_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; For exFAT the file size can be &gt; 4GB. The &#39;grub_fat_data&#3=
9; is still<br class=3D"gmail_msg">
&gt;&gt; marking the &#39;file_size&#39; as grub_ssize_t that is always 32b=
it when<br class=3D"gmail_msg">
&gt;&gt; compiling for i386-pc also when using exFAT.<br class=3D"gmail_msg=
">
&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; This is causing a problem when trying to open in loopback a &gt; 4=
GB file<br class=3D"gmail_msg">
&gt;&gt; from an exFAT partition.<br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; Fix this modifying the size of the &#39;file_size&#39; according t=
o the<br class=3D"gmail_msg">
&gt;&gt; MODE_EXFAT define.<br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; Signed-off-by: Carlo Caione &lt;<a href=3D"mailto:carlo@endlessm.c=
om" class=3D"gmail_msg" target=3D"_blank">carlo@endlessm.com</a>&gt;<br cla=
ss=3D"gmail_msg">
&gt;&gt; ---<br class=3D"gmail_msg">
&gt;&gt;=C2=A0 grub-core/fs/fat.c | 6 +++++-<br class=3D"gmail_msg">
&gt;&gt;=C2=A0 1 file changed, 5 insertions(+), 1 deletion(-)<br class=3D"g=
mail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; diff --git a/grub-core/fs/fat.c b/grub-core/fs/fat.c<br class=3D"g=
mail_msg">
&gt;&gt; index 79fe864..d5212c2 100644<br class=3D"gmail_msg">
&gt;&gt; --- a/grub-core/fs/fat.c<br class=3D"gmail_msg">
&gt;&gt; +++ b/grub-core/fs/fat.c<br class=3D"gmail_msg">
&gt;&gt; @@ -183,7 +183,11 @@ struct grub_fat_data<br class=3D"gmail_msg">
&gt;&gt;=C2=A0 =C2=A0 grub_uint32_t num_clusters;<br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;=C2=A0 =C2=A0 grub_uint8_t attr;<br class=3D"gmail_msg">
&gt;&gt; -=C2=A0 grub_ssize_t file_size;<br class=3D"gmail_msg">
&gt;&gt; +#ifndef MODE_EXFAT<br class=3D"gmail_msg">
&gt;&gt; +=C2=A0 grub_uint32_t file_size;<br class=3D"gmail_msg">
&gt;&gt; +#else<br class=3D"gmail_msg">
&gt;&gt; +=C2=A0 grub_uint64_t file_size;<br class=3D"gmail_msg">
&gt;&gt; +#endif<br class=3D"gmail_msg">
&gt;&gt;=C2=A0 =C2=A0 grub_uint32_t file_cluster;<br class=3D"gmail_msg">
&gt;&gt;=C2=A0 =C2=A0 grub_uint32_t cur_cluster_num;<br class=3D"gmail_msg"=
>
&gt;&gt;=C2=A0 =C2=A0 grub_uint32_t cur_cluster;<br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt; Looks correct except I&#39;d use conditon &quot;ifdef MODE_EXFAT&quot;=
, negative<br class=3D"gmail_msg">
&gt; condition looks strange in such cases.<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
This pattern is literally used 5 lines above and all over the place in fat.=
c<br class=3D"gmail_msg">
It would look strange otherwise.<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
--<br class=3D"gmail_msg">
Carlo Caione=C2=A0 |=C2=A0 +39.340.80.30.096=C2=A0 |=C2=A0 Endless<br class=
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

--94eb2c12308adf26e805471ac2d7--

