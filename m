Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MH5S7-0008OB-NH
	for mharc-grub-devel@gnu.org; Wed, 17 Jun 2009 20:26:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MH5S5-0008NE-E6
	for grub-devel@gnu.org; Wed, 17 Jun 2009 20:26:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MH5S0-0008K7-AI
	for grub-devel@gnu.org; Wed, 17 Jun 2009 20:26:00 -0400
Received: from [199.232.76.173] (port=32823 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MH5Rz-0008Jy-6k
	for grub-devel@gnu.org; Wed, 17 Jun 2009 20:25:55 -0400
Received: from mail-fx0-f224.google.com ([209.85.220.224]:38205)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MH5Ry-0001pH-GH
	for grub-devel@gnu.org; Wed, 17 Jun 2009 20:25:54 -0400
Received: by fxm24 with SMTP id 24so1087219fxm.42
	for <grub-devel@gnu.org>; Wed, 17 Jun 2009 17:25:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=QrKdN+yjwvXNFPyMl0La9dY6NSQgzxD/8p1qb3lNJG0=;
	b=PKdljLuT3eiEeAaOcPeXCUvqVz9KZ8GyC3n0Ex9fh4qoycDAHtlX6OYwl0UIFDkKh7
	CJCEWtCRbgJ7IJCffu1A6kAd8RsS4UdR6t3j2fBEuWcOTM6axAWg//jbbLtR833V44vj
	99Z52VOJ74u8e4au0I43SXPg0cYEEgJf+h75Y=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=a+eolk7MrlSMPum9WJBU3idH/6U/Bp0qQjiOhlUgi8Ra8coHwRDK+gNJe44+XV06xZ
	s+qKdWo6AwIoKBzIoc+smwyCCrb/gBjmfzs3ygeHCbTb/oVASE6ZPH2WGhl/HMfCF4yr
	2Rb9tPYQzgi/vKOrkQUkQ71xp6RdpgYvzFAF8=
MIME-Version: 1.0
Received: by 10.204.115.135 with SMTP id i7mr670892bkq.178.1245284752692; Wed, 
	17 Jun 2009 17:25:52 -0700 (PDT)
In-Reply-To: <1245275268.32616.62.camel@mj>
References: <1245275268.32616.62.camel@mj>
Date: Thu, 18 Jun 2009 02:25:52 +0200
Message-ID: <d7ead6de0906171725h19b47948w88c93c6665e1254c@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0016e6d6468854149b046c9473c8
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Warning free build achieved, coreboot documentation updated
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
X-List-Received-Date: Thu, 18 Jun 2009 00:26:01 -0000

--0016e6d6468854149b046c9473c8
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

On Wed, Jun 17, 2009 at 11:47 PM, Pavel Roskin <proski@gnu.org> wrote:

> Hello!
>
> I have fixed the remaining warnings in the coreboot build, so now GRUB
> builds without warnings for all 7 supported platforms in the default
> configuration.  Let's keep it this way.
>
There are still warnings if you compile under FreeBSD. Attached patch fixes
all of them except one
The remaining is
util/hostdisk.c:1061: comparison between signed and unsigned
The problem comes from the following declaration
# define GRUB_LONG_MIN -2147483648UL
As you see we declare a negative number with UL. This works correctly on
i386 but what about other architectures? Can this warning be just silenced
with a cast or do we have a real problem here?
Index: util/hostdisk.c
===================================================================
--- util/hostdisk.c    (revision 2340)
+++ util/hostdisk.c    (working copy)
@@ -344,7 +344,7 @@
 #else /* ! __linux__ */
 #if defined (__FreeBSD__) || defined(__FreeBSD_kernel__)
   int sysctl_flags, sysctl_oldflags;
-  const size_t sysctl_size = sizeof (sysctl_flags);
+  size_t sysctl_size = sizeof (sysctl_flags);

   if (sysctlbyname ("kern.geom.debugflags", &sysctl_oldflags, &sysctl_size,
NULL, 0))
     {
@@ -833,6 +833,7 @@
 #endif
 }

+#if defined(__linux__) || defined(__CYGWIN__)
 static int
 device_is_wholedisk (const char *os_dev)
 {
@@ -842,6 +843,7 @@
     return 1;
   return 0;
 }
+#endif

 static int
 find_system_device (const char *os_dev)
@@ -1045,7 +1047,7 @@

     if (strncmp ("/dev/", os_dev, 5) == 0)
       {
-        char *p, *q;
+        const char *p, *q;
         long int n;

         for (p = os_dev + 5; *p; ++p)
@@ -1055,7 +1057,7 @@
               if (p)
                 {
                   p++;
-                  n = strtol (p, &q, 10);
+                  n = strtol (p, (char **) &q, 10);
                   if (p != q && n != GRUB_LONG_MIN && n != GRUB_LONG_MAX)
                     {
                       dos_part = (int) n - 1;


-- 
Regards
Vladimir 'phcoder' Serbinenko

--0016e6d6468854149b046c9473c8
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">On Wed, Jun 17, 2009 at 11:47 PM, Pavel =
Roskin <span dir=3D"ltr">&lt;<a href=3D"mailto:proski@gnu.org">proski@gnu.o=
rg</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"bord=
er-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-l=
eft: 1ex;">
Hello!<br>
<br>
I have fixed the remaining warnings in the coreboot build, so now GRUB<br>
builds without warnings for all 7 supported platforms in the default<br>
configuration. =A0Let&#39;s keep it this way.<br>
</blockquote><div>There are still warnings if you compile under FreeBSD. At=
tached patch fixes all of them except one<br></div></div>The remaining is<b=
r>util/hostdisk.c:1061: comparison between signed and unsigned<br>The probl=
em comes from the following declaration<br>
# define GRUB_LONG_MIN -2147483648UL<br>As you see we declare a negative nu=
mber with UL. This works correctly on i386 but what about other architectur=
es? Can this warning be just silenced with a cast or do we have a real prob=
lem here?<br>
Index: util/hostdisk.c<br>=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D<br>--- util/hostdisk.c=A0=A0=A0 (revision 2340)<br>+++ util/hostdisk.c=
=A0=A0=A0 (working copy)<br>@@ -344,7 +344,7 @@<br>=A0#else /* ! __linux__ =
*/<br>
=A0#if defined (__FreeBSD__) || defined(__FreeBSD_kernel__)<br>=A0=A0 int s=
ysctl_flags, sysctl_oldflags;<br>-=A0 const size_t sysctl_size =3D sizeof (=
sysctl_flags);<br>+=A0 size_t sysctl_size =3D sizeof (sysctl_flags);<br>=A0=
<br>=A0=A0 if (sysctlbyname (&quot;kern.geom.debugflags&quot;, &amp;sysctl_=
oldflags, &amp;sysctl_size, NULL, 0))<br>
=A0=A0=A0=A0 {<br>@@ -833,6 +833,7 @@<br>=A0#endif<br>=A0}<br>=A0<br>+#if d=
efined(__linux__) || defined(__CYGWIN__)<br>=A0static int<br>=A0device_is_w=
holedisk (const char *os_dev)<br>=A0{<br>@@ -842,6 +843,7 @@<br>=A0=A0=A0=
=A0 return 1;<br>=A0=A0 return 0;<br>
=A0}<br>+#endif<br>=A0<br>=A0static int<br>=A0find_system_device (const cha=
r *os_dev)<br>@@ -1045,7 +1047,7 @@<br>=A0<br>=A0=A0=A0=A0 if (strncmp (&qu=
ot;/dev/&quot;, os_dev, 5) =3D=3D 0)<br>=A0=A0=A0=A0=A0=A0 {<br>-=A0=A0=A0=
=A0=A0=A0=A0 char *p, *q;<br>+=A0=A0=A0=A0=A0=A0=A0 const char *p, *q;<br>
=A0=A0=A0=A0=A0=A0=A0=A0 long int n;<br>=A0<br>=A0=A0=A0=A0=A0=A0=A0=A0 for=
 (p =3D os_dev + 5; *p; ++p)<br>@@ -1055,7 +1057,7 @@<br>=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0 if (p)<br>=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0 {<br>=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 p++;<=
br>-=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 n =3D strtol (p, &a=
mp;q, 10);<br>+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 n =3D st=
rtol (p, (char **) &amp;q, 10);<br>
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 if (p !=3D q &amp;&a=
mp; n !=3D GRUB_LONG_MIN &amp;&amp; n !=3D GRUB_LONG_MAX)<br>=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 {<br>=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 dos_part =3D (int) n - 1;<br>=
<br clear=3D"all"><br>-- <br>Regards<br>Vladimir &#39;phcoder&#39; Serbinen=
ko<br>


--0016e6d6468854149b046c9473c8--


