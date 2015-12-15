Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1a8s3t-0004gF-KW
	for mharc-grub-devel@gnu.org; Tue, 15 Dec 2015 11:02:49 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34501)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1a8s3p-0004be-Vu
	for grub-devel@gnu.org; Tue, 15 Dec 2015 11:02:47 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1a8s3o-0006tP-7b
	for grub-devel@gnu.org; Tue, 15 Dec 2015 11:02:45 -0500
Received: from mail-wm0-x229.google.com ([2a00:1450:400c:c09::229]:35180)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1a8s3n-0006t5-TW
	for grub-devel@gnu.org; Tue, 15 Dec 2015 11:02:44 -0500
Received: by mail-wm0-x229.google.com with SMTP id l126so401186wml.0
	for <grub-devel@gnu.org>; Tue, 15 Dec 2015 08:02:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=wyxCKVGxdpMUfjoPbwdMf721LCKCA3rdmhNSxVRQgO8=;
	b=m3xjj3KhIhkc6HkQGFF94b4LoHMoIERwTpCm2akDwSHY54quoE20EubKnfW67TRV3g
	dKk28XvcwFwHfqCCHx7sOS5R/DLOc9VSCbbTDv4TO+dfsBJ/1K+w4ZOPTjsXfSJ770SV
	0qXpPG06+ZhguHFwYPdGNHEKI7OMEdIKUtugH+4aLVjRamF33lGE9RHi4jSf4NH7Uv8c
	j/snknEplNZXnhG3Mh/41humT/ELwoE6bBBNnQ7byn2UrNzphmJnJnot7gig0ckOqU5p
	1hFRvCI6GHqx6lgRwzd4xyJNv54MtDU4gVyvLjz0lh+lYZrQ1wvxoSaqKeIV2S0aw61G
	QkXQ==
MIME-Version: 1.0
X-Received: by 10.28.8.15 with SMTP id 15mr6020554wmi.50.1450195356503; Tue,
	15 Dec 2015 08:02:36 -0800 (PST)
Received: by 10.27.30.129 with HTTP; Tue, 15 Dec 2015 08:02:36 -0800 (PST)
Received: by 10.27.30.129 with HTTP; Tue, 15 Dec 2015 08:02:36 -0800 (PST)
In-Reply-To: <567035BB.7050204@gmail.com>
References: <1449253942-29510-1-git-send-email-lynxis@fe80.eu>
	<1449253942-29510-3-git-send-email-lynxis@fe80.eu>
	<566EDEB8.6050003@gmail.com> <567035BB.7050204@gmail.com>
Date: Tue, 15 Dec 2015 17:02:36 +0100
Message-ID: <CAEaD8JODJsn-7gOzyMj9R2GAsCCA+hemFSOzYtJCoW-nO-y5-Q@mail.gmail.com>
Subject: Re: [PATCH v3 2/3] mkrescue: add argument --fixed-time to get
	reproducible uuids
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11443ee01454f90526f1eb75
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::229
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
X-List-Received-Date: Tue, 15 Dec 2015 16:02:47 -0000

--001a11443ee01454f90526f1eb75
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le 15 d=C3=A9c. 2015 4:46 PM, "Andrei Borzenkov" <arvidjaar@gmail.com> a =
=C3=A9crit :

>

> 14.12.2015 18:22, Vladimir '=CF=86-coder/phcoder' Serbinenko =D0=BF=D0=B8=
=D1=88=D0=B5=D1=82:

> > On 04.12.2015 19:32, Alexander Couzens wrote:

> >> The uuid generation is based on the time.

> >> ---

> >>  util/grub-mkrescue.c | 16 +++++++++++++++-

> >>  1 file changed, 15 insertions(+), 1 deletion(-)

> >>

> > This breaks uniqueness assumptions for UUID and we use UUID to find the

> > right disk, as it's not possible to rely on passed boot disk on some

> > platforms (I've just documented it in grub.texi and pushed it). Also fo=
r

> > mkrescue we always use UUID. We need to find a way to reliably find boo=
t

> > disk without depending on current time.

>

> Well, UUID of isofs used by GRUB is not unique in any sense, so it is

> not really much worse than it was before.

>

> Having reliable way to identify boot device imply some unique property

> of boot device which automatically conflict with idea of identical images=
.

>

It's not mutually exclusive. We could e.g. feed all files with full names
in ISO into sha512sum, then stuff it into the ISO somehow

> But I am not sure we should stretch reproducible builds that far. ISO

> image created by grub-mkrescue is not binary. It even does not have well

> defined content, user is free to change modules list and other files

> that are part of ISO.

>

> >> diff --git a/util/grub-mkrescue.c b/util/grub-mkrescue.c

> >> index 4511826..1af1da2 100644

> >> --- a/util/grub-mkrescue.c

> >> +++ b/util/grub-mkrescue.c

> >> @@ -52,6 +52,7 @@ static int xorriso_arg_alloc;

> >>  static char **xorriso_argv;

> >>  static char *iso_uuid;

> >>  static char *iso9660_dir;

> >> +static time_t fixed_time;

> >>

> >>  static void

> >>  xorriso_push (const char *val)

> >> @@ -110,6 +111,7 @@ static struct argp_option options[] =3D {

> >>    {"product-version", OPTION_PRODUCT_VERSION, N_("STRING"), 0,
N_("use STRING as product version"), 2},

> >>    {"sparc-boot", OPTION_SPARC_BOOT, 0, 0, N_("enable sparc boot.
Disables HFS+, APM, ARCS and boot as disk image for i386-pc"), 2},

> >>    {"arcs-boot", OPTION_ARCS_BOOT, 0, 0, N_("enable ARCS (big-endian
mips machines, mostly SGI) boot. Disables HFS+, APM, sparc64 and boot as
disk image for i386-pc"), 2},

> >> +  {"fixed-time", 0, N_("TIMEEPOCH"), 0, N_("use a fixed timestamp for
uuid generation"), 2},

> >>    {0, 0, 0, 0, 0, 0}

> >>  };

> >>

> >> @@ -153,6 +155,8 @@ enum {

> >>  static error_t

> >>  argp_parser (int key, char *arg, struct argp_state *state)

> >>  {

> >> +  char *b;

> >> +

> >>    if (grub_install_parse (key, arg))

> >>      return 0;

> >>    switch (key)

> >> @@ -212,6 +216,15 @@ argp_parser (int key, char *arg, struct
argp_state *state)

> >>        xorriso =3D xstrdup (arg);

> >>        return 0;

> >>

> >> +    case 't':

> >> +      fixed_time =3D strtoll (arg, &b, 10);

> >> +      if (*b !=3D'\0') {

> >> +        printf (_("invalid fixed time number: %s\n"), arg);

> >> +        argp_usage (state);

> >> +        exit (1);

> >> +      }

> >> +      return 0;

> >> +

> >>      default:

> >>        return ARGP_ERR_UNKNOWN;

> >>      }

> >> @@ -431,6 +444,7 @@ main (int argc, char *argv[])

> >>

> >>    pkgdatadir =3D grub_util_get_pkgdatadir ();

> >>

> >> +  fixed_time =3D -1;

> >>    product_name =3D xstrdup (PACKAGE_NAME);

> >>    product_version =3D xstrdup (PACKAGE_VERSION);

> >>    xorriso =3D xstrdup ("xorriso");

> >> @@ -541,7 +555,7 @@ main (int argc, char *argv[])

> >>    {

> >>      time_t tim;

> >>      struct tm *tmm;

> >> -    tim =3D time (NULL);

> >> +    tim =3D fixed_time !=3D -1 ? fixed_time : time (NULL);

> >>      tmm =3D gmtime (&tim);

> >>      iso_uuid =3D xmalloc (55);

> >>      grub_snprintf (iso_uuid, 50,

> >>

> >

> >

> >

> >

> > _______________________________________________

> > Grub-devel mailing list

> > Grub-devel@gnu.org

> > https://lists.gnu.org/mailman/listinfo/grub-devel

> >

>

>

>

> _______________________________________________

> Grub-devel mailing list

> Grub-devel@gnu.org

> https://lists.gnu.org/mailman/listinfo/grub-devel

>

--001a11443ee01454f90526f1eb75
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p style=3D"margin-top:0;margin-bottom:0"><br></p><p style=3D"margin-top:0;=
margin-bottom:0">Le=C2=A015 d=C3=A9c. 2015 4:46 PM, &quot;Andrei Borzenkov&=
quot; &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt=
; a =C3=A9crit=C2=A0:</p><p style=3D"margin-top:0;margin-bottom:0">&gt;</p>=
<p style=3D"margin-top:0;margin-bottom:0">&gt; 14.12.2015 18:22, Vladimir &=
#39;=CF=86-coder/phcoder&#39; Serbinenko =D0=BF=D0=B8=D1=88=D0=B5=D1=82:</p=
><p style=3D"margin-top:0;margin-bottom:0">&gt; &gt; On 04.12.2015 19:32, A=
lexander Couzens wrote:</p><p style=3D"margin-top:0;margin-bottom:0">&gt; &=
gt;&gt; The uuid generation is based on the time.</p><p style=3D"margin-top=
:0;margin-bottom:0">&gt; &gt;&gt; ---</p><p style=3D"margin-top:0;margin-bo=
ttom:0">&gt; &gt;&gt;=C2=A0 util/grub-mkrescue.c | 16 +++++++++++++++-</p><=
p style=3D"margin-top:0;margin-bottom:0">&gt; &gt;&gt;=C2=A0 1 file changed=
, 15 insertions(+), 1 deletion(-)</p><p style=3D"margin-top:0;margin-bottom=
:0">&gt; &gt;&gt;</p><p style=3D"margin-top:0;margin-bottom:0">&gt; &gt; Th=
is breaks uniqueness assumptions for UUID and we use UUID to find the</p><p=
 style=3D"margin-top:0;margin-bottom:0">&gt; &gt; right disk, as it&#39;s n=
ot possible to rely on passed boot disk on some</p><p style=3D"margin-top:0=
;margin-bottom:0">&gt; &gt; platforms (I&#39;ve just documented it in grub.=
texi and pushed it). Also for</p><p style=3D"margin-top:0;margin-bottom:0">=
&gt; &gt; mkrescue we always use UUID. We need to find a way to reliably fi=
nd boot</p><p style=3D"margin-top:0;margin-bottom:0">&gt; &gt; disk without=
 depending on current time.</p><p style=3D"margin-top:0;margin-bottom:0">&g=
t;</p><p style=3D"margin-top:0;margin-bottom:0">&gt; Well, UUID of isofs us=
ed by GRUB is not unique in any sense, so it is</p><p style=3D"margin-top:0=
;margin-bottom:0">&gt; not really much worse than it was before.</p><p styl=
e=3D"margin-top:0;margin-bottom:0">&gt;</p><p style=3D"margin-top:0;margin-=
bottom:0">&gt; Having reliable way to identify boot device imply some uniqu=
e property</p><p style=3D"margin-top:0;margin-bottom:0">&gt; of boot device=
 which automatically conflict with idea of identical images.</p><p style=3D=
"margin-top:0;margin-bottom:0">&gt;</p><p style=3D"margin-top:0;margin-bott=
om:0">It&#39;s not mutually exclusive. We could e.g. feed all files with fu=
ll names in ISO into sha512sum, then stuff it into the ISO somehow</p><p st=
yle=3D"margin-top:0;margin-bottom:0">&gt; But I am not sure we should stret=
ch reproducible builds that far. ISO</p><p style=3D"margin-top:0;margin-bot=
tom:0">&gt; image created by grub-mkrescue is not binary. It even does not =
have well</p><p style=3D"margin-top:0;margin-bottom:0">&gt; defined content=
, user is free to change modules list and other files</p><p style=3D"margin=
-top:0;margin-bottom:0">&gt; that are part of ISO.</p><p style=3D"margin-to=
p:0;margin-bottom:0">&gt;</p><p style=3D"margin-top:0;margin-bottom:0">&gt;=
 &gt;&gt; diff --git a/util/grub-mkrescue.c b/util/grub-mkrescue.c</p><p st=
yle=3D"margin-top:0;margin-bottom:0">&gt; &gt;&gt; index 4511826..1af1da2 1=
00644</p><p style=3D"margin-top:0;margin-bottom:0">&gt; &gt;&gt; --- a/util=
/grub-mkrescue.c</p><p style=3D"margin-top:0;margin-bottom:0">&gt; &gt;&gt;=
 +++ b/util/grub-mkrescue.c</p><p style=3D"margin-top:0;margin-bottom:0">&g=
t; &gt;&gt; @@ -52,6 +52,7 @@ static int xorriso_arg_alloc;</p><p style=3D"=
margin-top:0;margin-bottom:0">&gt; &gt;&gt;=C2=A0 static char **xorriso_arg=
v;</p><p style=3D"margin-top:0;margin-bottom:0">&gt; &gt;&gt;=C2=A0 static =
char *iso_uuid;</p><p style=3D"margin-top:0;margin-bottom:0">&gt; &gt;&gt;=
=C2=A0 static char *iso9660_dir;</p><p style=3D"margin-top:0;margin-bottom:=
0">&gt; &gt;&gt; +static time_t fixed_time;</p><p style=3D"margin-top:0;mar=
gin-bottom:0">&gt; &gt;&gt;</p><p style=3D"margin-top:0;margin-bottom:0">&g=
t; &gt;&gt;=C2=A0 static void</p><p style=3D"margin-top:0;margin-bottom:0">=
&gt; &gt;&gt;=C2=A0 xorriso_push (const char *val)</p><p style=3D"margin-to=
p:0;margin-bottom:0">&gt; &gt;&gt; @@ -110,6 +111,7 @@ static struct argp_o=
ption options[] =3D {</p><p style=3D"margin-top:0;margin-bottom:0">&gt; &gt=
;&gt;=C2=A0 =C2=A0 {&quot;product-version&quot;, OPTION_PRODUCT_VERSION, N_=
(&quot;STRING&quot;), 0, N_(&quot;use STRING as product version&quot;), 2},=
</p><p style=3D"margin-top:0;margin-bottom:0">&gt; &gt;&gt;=C2=A0 =C2=A0 {&=
quot;sparc-boot&quot;, OPTION_SPARC_BOOT, 0, 0, N_(&quot;enable sparc boot.=
 Disables HFS+, APM, ARCS and boot as disk image for i386-pc&quot;), 2},</p=
><p style=3D"margin-top:0;margin-bottom:0">&gt; &gt;&gt;=C2=A0 =C2=A0 {&quo=
t;arcs-boot&quot;, OPTION_ARCS_BOOT, 0, 0, N_(&quot;enable ARCS (big-endian=
 mips machines, mostly SGI) boot. Disables HFS+, APM, sparc64 and boot as d=
isk image for i386-pc&quot;), 2},</p><p style=3D"margin-top:0;margin-bottom=
:0">&gt; &gt;&gt; +=C2=A0 {&quot;fixed-time&quot;, 0, N_(&quot;TIMEEPOCH&qu=
ot;), 0, N_(&quot;use a fixed timestamp for uuid generation&quot;), 2},</p>=
<p style=3D"margin-top:0;margin-bottom:0">&gt; &gt;&gt;=C2=A0 =C2=A0 {0, 0,=
 0, 0, 0, 0}</p><p style=3D"margin-top:0;margin-bottom:0">&gt; &gt;&gt;=C2=
=A0 };</p><p style=3D"margin-top:0;margin-bottom:0">&gt; &gt;&gt;</p><p sty=
le=3D"margin-top:0;margin-bottom:0">&gt; &gt;&gt; @@ -153,6 +155,8 @@ enum =
{</p><p style=3D"margin-top:0;margin-bottom:0">&gt; &gt;&gt;=C2=A0 static e=
rror_t</p><p style=3D"margin-top:0;margin-bottom:0">&gt; &gt;&gt;=C2=A0 arg=
p_parser (int key, char *arg, struct argp_state *state)</p><p style=3D"marg=
in-top:0;margin-bottom:0">&gt; &gt;&gt;=C2=A0 {</p><p style=3D"margin-top:0=
;margin-bottom:0">&gt; &gt;&gt; +=C2=A0 char *b;</p><p style=3D"margin-top:=
0;margin-bottom:0">&gt; &gt;&gt; +</p><p style=3D"margin-top:0;margin-botto=
m:0">&gt; &gt;&gt;=C2=A0 =C2=A0 if (grub_install_parse (key, arg))</p><p st=
yle=3D"margin-top:0;margin-bottom:0">&gt; &gt;&gt;=C2=A0 =C2=A0 =C2=A0 retu=
rn 0;</p><p style=3D"margin-top:0;margin-bottom:0">&gt; &gt;&gt;=C2=A0 =C2=
=A0 switch (key)</p><p style=3D"margin-top:0;margin-bottom:0">&gt; &gt;&gt;=
 @@ -212,6 +216,15 @@ argp_parser (int key, char *arg, struct argp_state *s=
tate)</p><p style=3D"margin-top:0;margin-bottom:0">&gt; &gt;&gt;=C2=A0 =C2=
=A0 =C2=A0 =C2=A0 xorriso =3D xstrdup (arg);</p><p style=3D"margin-top:0;ma=
rgin-bottom:0">&gt; &gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 return 0;</p><p sty=
le=3D"margin-top:0;margin-bottom:0">&gt; &gt;&gt;</p><p style=3D"margin-top=
:0;margin-bottom:0">&gt; &gt;&gt; +=C2=A0 =C2=A0 case &#39;t&#39;:</p><p st=
yle=3D"margin-top:0;margin-bottom:0">&gt; &gt;&gt; +=C2=A0 =C2=A0 =C2=A0 fi=
xed_time =3D strtoll (arg, &amp;b, 10);</p><p style=3D"margin-top:0;margin-=
bottom:0">&gt; &gt;&gt; +=C2=A0 =C2=A0 =C2=A0 if (*b !=3D&#39;\0&#39;) {</p=
><p style=3D"margin-top:0;margin-bottom:0">&gt; &gt;&gt; +=C2=A0 =C2=A0 =C2=
=A0 =C2=A0 printf (_(&quot;invalid fixed time number: %s\n&quot;), arg);</p=
><p style=3D"margin-top:0;margin-bottom:0">&gt; &gt;&gt; +=C2=A0 =C2=A0 =C2=
=A0 =C2=A0 argp_usage (state);</p><p style=3D"margin-top:0;margin-bottom:0"=
>&gt; &gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 exit (1);</p><p style=3D"margin=
-top:0;margin-bottom:0">&gt; &gt;&gt; +=C2=A0 =C2=A0 =C2=A0 }</p><p style=
=3D"margin-top:0;margin-bottom:0">&gt; &gt;&gt; +=C2=A0 =C2=A0 =C2=A0 retur=
n 0;</p><p style=3D"margin-top:0;margin-bottom:0">&gt; &gt;&gt; +</p><p sty=
le=3D"margin-top:0;margin-bottom:0">&gt; &gt;&gt;=C2=A0 =C2=A0 =C2=A0 defau=
lt:</p><p style=3D"margin-top:0;margin-bottom:0">&gt; &gt;&gt;=C2=A0 =C2=A0=
 =C2=A0 =C2=A0 return ARGP_ERR_UNKNOWN;</p><p style=3D"margin-top:0;margin-=
bottom:0">&gt; &gt;&gt;=C2=A0 =C2=A0 =C2=A0 }</p><p style=3D"margin-top:0;m=
argin-bottom:0">&gt; &gt;&gt; @@ -431,6 +444,7 @@ main (int argc, char *arg=
v[])</p><p style=3D"margin-top:0;margin-bottom:0">&gt; &gt;&gt;</p><p style=
=3D"margin-top:0;margin-bottom:0">&gt; &gt;&gt;=C2=A0 =C2=A0 pkgdatadir =3D=
 grub_util_get_pkgdatadir ();</p><p style=3D"margin-top:0;margin-bottom:0">=
&gt; &gt;&gt;</p><p style=3D"margin-top:0;margin-bottom:0">&gt; &gt;&gt; +=
=C2=A0 fixed_time =3D -1;</p><p style=3D"margin-top:0;margin-bottom:0">&gt;=
 &gt;&gt;=C2=A0 =C2=A0 product_name =3D xstrdup (PACKAGE_NAME);</p><p style=
=3D"margin-top:0;margin-bottom:0">&gt; &gt;&gt;=C2=A0 =C2=A0 product_versio=
n =3D xstrdup (PACKAGE_VERSION);</p><p style=3D"margin-top:0;margin-bottom:=
0">&gt; &gt;&gt;=C2=A0 =C2=A0 xorriso =3D xstrdup (&quot;xorriso&quot;);</p=
><p style=3D"margin-top:0;margin-bottom:0">&gt; &gt;&gt; @@ -541,7 +555,7 @=
@ main (int argc, char *argv[])</p><p style=3D"margin-top:0;margin-bottom:0=
">&gt; &gt;&gt;=C2=A0 =C2=A0 {</p><p style=3D"margin-top:0;margin-bottom:0"=
>&gt; &gt;&gt;=C2=A0 =C2=A0 =C2=A0 time_t tim;</p><p style=3D"margin-top:0;=
margin-bottom:0">&gt; &gt;&gt;=C2=A0 =C2=A0 =C2=A0 struct tm *tmm;</p><p st=
yle=3D"margin-top:0;margin-bottom:0">&gt; &gt;&gt; -=C2=A0 =C2=A0 tim =3D t=
ime (NULL);</p><p style=3D"margin-top:0;margin-bottom:0">&gt; &gt;&gt; +=C2=
=A0 =C2=A0 tim =3D fixed_time !=3D -1 ? fixed_time : time (NULL);</p><p sty=
le=3D"margin-top:0;margin-bottom:0">&gt; &gt;&gt;=C2=A0 =C2=A0 =C2=A0 tmm =
=3D gmtime (&amp;tim);</p><p style=3D"margin-top:0;margin-bottom:0">&gt; &g=
t;&gt;=C2=A0 =C2=A0 =C2=A0 iso_uuid =3D xmalloc (55);</p><p style=3D"margin=
-top:0;margin-bottom:0">&gt; &gt;&gt;=C2=A0 =C2=A0 =C2=A0 grub_snprintf (is=
o_uuid, 50,</p><p style=3D"margin-top:0;margin-bottom:0">&gt; &gt;&gt;</p><=
p style=3D"margin-top:0;margin-bottom:0">&gt; &gt;</p><p style=3D"margin-to=
p:0;margin-bottom:0">&gt; &gt;</p><p style=3D"margin-top:0;margin-bottom:0"=
>&gt; &gt;</p><p style=3D"margin-top:0;margin-bottom:0">&gt; &gt;</p><p sty=
le=3D"margin-top:0;margin-bottom:0">&gt; &gt; _____________________________=
__________________</p><p style=3D"margin-top:0;margin-bottom:0">&gt; &gt; G=
rub-devel mailing list</p><p style=3D"margin-top:0;margin-bottom:0">&gt; &g=
t; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a></p><p style=
=3D"margin-top:0;margin-bottom:0">&gt; &gt; <a href=3D"https://lists.gnu.or=
g/mailman/listinfo/grub-devel">https://lists.gnu.org/mailman/listinfo/grub-=
devel</a></p><p style=3D"margin-top:0;margin-bottom:0">&gt; &gt;</p><p styl=
e=3D"margin-top:0;margin-bottom:0">&gt;</p><p style=3D"margin-top:0;margin-=
bottom:0">&gt;</p><p style=3D"margin-top:0;margin-bottom:0">&gt;</p><p styl=
e=3D"margin-top:0;margin-bottom:0">&gt; ___________________________________=
____________</p><p style=3D"margin-top:0;margin-bottom:0">&gt; Grub-devel m=
ailing list</p><p style=3D"margin-top:0;margin-bottom:0">&gt; <a href=3D"ma=
ilto:Grub-devel@gnu.org">Grub-devel@gnu.org</a></p><p style=3D"margin-top:0=
;margin-bottom:0">&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/gr=
ub-devel">https://lists.gnu.org/mailman/listinfo/grub-devel</a></p><p style=
=3D"margin-top:0;margin-bottom:0">&gt;</p><p style=3D"margin-top:0;margin-b=
ottom:0"><br></p>

--001a11443ee01454f90526f1eb75--

