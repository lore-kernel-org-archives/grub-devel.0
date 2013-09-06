Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VI3IB-00051U-FP
	for mharc-grub-devel@gnu.org; Fri, 06 Sep 2013 17:10:11 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59304)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VI3I7-0004yI-6O
	for grub-devel@gnu.org; Fri, 06 Sep 2013 17:10:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VI3I2-0006tG-C9
	for grub-devel@gnu.org; Fri, 06 Sep 2013 17:10:07 -0400
Received: from mail-ie0-x230.google.com ([2607:f8b0:4001:c03::230]:54483)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VI3I2-0006rG-1z
	for grub-devel@gnu.org; Fri, 06 Sep 2013 17:10:02 -0400
Received: by mail-ie0-f176.google.com with SMTP id s9so7897631iec.21
	for <grub-devel@gnu.org>; Fri, 06 Sep 2013 14:10:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=4m4mUX74fuFGOBNCd+A8IVdOb9vq+zyMtx+VG08km2w=;
	b=h+AF0R95MjfrUyjogN4S7l4KWNvSPIi4pgfSq1pziE6vutVd7EivKSqvt1t4/i/fHP
	x8h4UllXZWuAUWbbClgiHPdOW4JMWHueSMdLjP/wqb2NdFrqF9Tcb15DzLTVMzBxlKPW
	0k2VUz+Dqorh/OsEcKxoHUa1wgIei9GIQt92B4EmyuDpqszEYr2N2m20vfnZOdCqBzfb
	avy7Nx9zVSaitdReKuoaPiGSfZ0dUBDXjUceqwIRxJGJwy6ledyzF7CU1IsCQMbuFLiz
	rZ0DxWMHGX4dIEkOjRR1q7G+/bBmACOUh8U1wEsW0cOW5VOGK8SvRfbishTHAJ7UaE+c
	LHYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type;
	bh=4m4mUX74fuFGOBNCd+A8IVdOb9vq+zyMtx+VG08km2w=;
	b=agFP7S10uk/L8OBW4PGTOnk2yRwdk9hJ6ZsOvFn4sHHciqhiyFThdyQc8YGyEESPK1
	QuVV96eW4Gu5sK+FD6Xy21Q23URtXtA6wa2mPRDb2dgpXSN5A29e5rCvKxhNHWQM4C3j
	AsRFniT81euMx727vOfNi2hGu50ug74AVCeqqe0lKxpmeXLWvTFnemAHNQXkhkOBOdkb
	CY4ItLEbped4cFECF63dsO5Nd+RrnVixljSWnpjooi/JKtjt8QRl0MO0iBLLcKbLtrTu
	sz67Du4QqYLGjnCfQHN46UXV3e4+EgN2fnqSP13ejEZlPnbX/wrWZ/+Mt6CTUluuhARP
	X1Iw==
X-Gm-Message-State: ALoCoQnVHh2xtGbUTqU5Mh3x/bazZ6JFEhXdteHZMtNpND/P3+84do2/otseTjq/zfx6NRlzcp4d5njZAPfRtg8xyOMCqucK91r/kAEjunKDBw/BeMyO+ByQk6iJG4ecqcWW6Cy7Kecoo8DcNsKGHo8lkxbP3wTq1fZUCOD3HSVrXOb0m2cKEwVrAgvwIlyxzI4LCil5NnSE
MIME-Version: 1.0
X-Received: by 10.42.72.135 with SMTP id o7mr2830458icj.42.1378501801366; Fri,
	06 Sep 2013 14:10:01 -0700 (PDT)
Received: by 10.64.232.9 with HTTP; Fri, 6 Sep 2013 14:10:01 -0700 (PDT)
In-Reply-To: <20130906234845.4eb45795@opensuse.site>
References: <1378484333-13577-1-git-send-email-jonmccune@google.com>
	<1378484333-13577-3-git-send-email-jonmccune@google.com>
	<20130906234845.4eb45795@opensuse.site>
Date: Fri, 6 Sep 2013 14:10:01 -0700
Message-ID: <CADtfRCW-6SaxdTnC9KBBikOao1Ngspir8q7iLf3SLyGG-ZhkHw@mail.gmail.com>
Subject: Re: [PATCH v2 2/5] load_env support for whitelisting which variables
	are read from an env file, even if check_signatures=enforce
From: Jonathan McCune <jonmccune@google.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=90e6ba6e87d031768c04e5bd76e9
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c03::230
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
X-List-Received-Date: Fri, 06 Sep 2013 21:10:09 -0000

--90e6ba6e87d031768c04e5bd76e9
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Thanks for the feedback, inline:

On Fri, Sep 6, 2013 at 12:48 PM, Andrey Borzenkov <arvidjaar@gmail.com>wrot=
e:

> =D0=92 Fri,  6 Sep 2013 09:18:50 -0700
> Jon McCune <jonmccune@google.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>
> > This works by adding an open_envblk_file_untrusted() method that bypass=
es
> > signature checking, but only if the invocation of load_env includes a
> > whitelist of one or more environment variables that are to be read from
> the
> > file.
>
> What is the use case? load_env is called exactly once at the beginning
> of configfile processing. At this point file still has valid signature
> assuming grub-editenv (or some other tool) computed one. When do you
> need to load environment more than once?
>

I agree that the default grub.cfg behaves such as you describe, but
consider a configuration where the signing key is not available during
every boot cycle.  E.g., it is password-protected by a password that I
know, but that other users of the machine do not know.  Let's assume it's a
server in a physically secure location so that, e.g., booting from a CD or
USB drive is not a viable attack.  Let us also assume that the attacker may
gain root privileges in the OS at some point after the bootloader
configuration is completed and the signing key is secured.

Now suppose I want to enable "savedefault" functionality, so that users can
control which of several installed OSes, kernels, kernel configurations,
... to boot.  I don't care which configuration boots, or which one is the
default, but I want to make sure the machine only boots known
configurations.

If I attempt such a configuration today, with check_signatures=3Denforce, i=
t
becomes impossible to save_env any kind of default (or next_entry, or
boot_once) variable.  I might try to cope with this by writing my (signed)
grub.cfg to temporarily disable check_signatures:

set check_signatures=3Dno
save_env next_entry boot_once prev_next_entry
set check_signatures=3Dyes

Unfortunately, the grubenv file has now changed.  If it was previously
signed, that signature is no longer valid.  Thus, in order to load in any
environment variables (on the next reboot), I again have to disable
check_signatures.

set check_signatures=3Dno
load_env
set check_signatures=3Dyes

In the default commodity grub.cfg, where load_env is called exactly once at
the top, I agree that this is not an especially serious limitation
(although changing, e.g., root or prefix could lead to availability
problems, but an attacker who can modify grubenv (i.e., they're root) can
already cause availability problems).

However, this opens up an attack for any more complex configurations:  I
have no idea what variables an attacker may have written into the grubenv
file during the previous boot.  Thus, after an untrusted load_env, I must
write the remainder of my grub.cfg not to depend on any pre-existing
variables that may now be attacker-controlled.  An untrusted load_env is
essentially a barrier across which any already-set environment variables
have to be discarded.  There's no way to securely save and restore them
across the untrusted load_env (as an attacker might guess the "saved_foo"
name or simply read it out of the .cfg file).

This "barrier" unnecessarily constrains the author of grub.cfg, and
negatively impacts more complex configurations.  Consider, e.g., using
multiple different signing keys to cover different configuration files that
are sourced by a primary configuration file, each of which may have their
own associated grubenv file.  Such a configuration cannot be created
securely with today's load_env and save_env.  My patch is intended to
remedy situations such as this.

Perhaps it is desirable to eliminate the changes to load_env and save_env
that control whether the PUBKEY filter is active, and simply add the
ability to specify that only certain variables will be set based on the
arguments to a load_env command?  This corresponds to the existing
functionality of save_env.  This would require an idiom in grub.cfg that
calls to save_env and load_env (if a previous save_env could have possibly
modified the relevant grubenv file) are wrapped in explicit disabling of
signature checking:

check_signatures=3Dno
save_env foo bar baz
check_signatures=3Denforce

...

set check_signatures=3Dno
load_env foo bar baz
set check_signatures=3Denforce

However, without my modifications (or something else offering equivalent
functionality) to load_env, I don't see a way for it to be possible to
securely load only selected configuration settings from more than one
untrusted environment file.

I hope this is clear, and I'm certainly open to alternatives if there's a
simpler approach available.

Thanks,
-Jon

--90e6ba6e87d031768c04e5bd76e9
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Thanks for the feedback, inline:</div><div><br></div>=
On Fri, Sep 6, 2013 at 12:48 PM, Andrey Borzenkov <span dir=3D"ltr">&lt;<a =
href=3D"mailto:arvidjaar@gmail.com" target=3D"_blank">arvidjaar@gmail.com</=
a>&gt;</span> wrote:<br>


<div class=3D"gmail_extra"><div class=3D"gmail_quote"><blockquote class=3D"=
gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left-width:1px;border=
-left-color:rgb(204,204,204);border-left-style:solid;padding-left:1ex">=D0=
=92 Fri, =C2=A06 Sep 2013 09:18:50 -0700<br>



Jon McCune &lt;<a href=3D"mailto:jonmccune@google.com" target=3D"_blank">jo=
nmccune@google.com</a>&gt; =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
<div><br>
&gt; This works by adding an open_envblk_file_untrusted() method that bypas=
ses<br>
&gt; signature checking, but only if the invocation of load_env includes a<=
br>
&gt; whitelist of one or more environment variables that are to be read fro=
m the<br>
&gt; file.<br>
<br>
</div>What is the use case? load_env is called exactly once at the beginnin=
g<br>
of configfile processing. At this point file still has valid signature<br>
assuming grub-editenv (or some other tool) computed one. When do you<br>
need to load environment more than once?<br></blockquote><div><br></div><di=
v>I agree that the default grub.cfg behaves such as you describe, but consi=
der a configuration where the signing key is not available during every boo=
t cycle. =C2=A0E.g., it is password-protected by a password that I know, bu=
t that other users of the machine do not know. =C2=A0Let&#39;s assume it&#3=
9;s a server in a physically secure location so that, e.g., booting from a =
CD or USB drive is not a viable attack. =C2=A0Let us also assume that the a=
ttacker may gain root privileges in the OS at some point after the bootload=
er configuration is completed and the signing key is secured.</div>


<div><br></div><div>Now suppose I want to enable &quot;savedefault&quot; fu=
nctionality, so that users can control which of several installed OSes, ker=
nels, kernel configurations, ... to boot. =C2=A0I don&#39;t care which conf=
iguration boots, or which one is the default, but I want to make sure the m=
achine only boots known configurations.</div>


<div><br></div><div>If I attempt such a configuration today, with check_sig=
natures=3Denforce, it becomes impossible to save_env any kind of default (o=
r next_entry, or boot_once) variable. =C2=A0I might try to cope with this b=
y writing my (signed) grub.cfg to temporarily disable check_signatures:</di=
v>
<div><br></div><div>set check_signatures=3Dno</div><div>save_env next_entry=
 boot_once prev_next_entry</div><div>set check_signatures=3Dyes<br></div><d=
iv><br></div><div>Unfortunately, the grubenv file has now changed. =C2=A0If=
 it was previously signed, that signature is no longer valid. =C2=A0Thus, i=
n order to load in any environment variables (on the next reboot), I again =
have to disable check_signatures.</div>
<div><br></div><div>set check_signatures=3Dno</div><div>load_env</div><div>=
set check_signatures=3Dyes</div><div><br></div><div><div>In the default com=
modity grub.cfg, where load_env is called exactly once at the top, I agree =
that this is not an especially serious limitation (although changing, e.g.,=
 root or prefix could lead to availability problems, but an attacker who ca=
n modify grubenv (i.e., they&#39;re root) can already cause availability pr=
oblems).</div>
</div><div><br></div><div>However, this opens up an attack for any more com=
plex configurations: =C2=A0I have no idea what variables an attacker may ha=
ve written into the grubenv file during the previous boot. =C2=A0Thus, afte=
r an untrusted load_env, I must write the remainder of my grub.cfg not to d=
epend on any pre-existing variables that may now be attacker-controlled. =
=C2=A0An untrusted load_env is essentially a barrier across which any alrea=
dy-set environment variables have to be discarded. =C2=A0There&#39;s no way=
 to securely save and restore them across the untrusted load_env (as an att=
acker might guess the &quot;saved_foo&quot; name or simply read it out of t=
he .cfg file).=C2=A0</div>
<div><br></div><div>This &quot;barrier&quot; unnecessarily constrains the a=
uthor of grub.cfg, and negatively impacts more complex configurations. =C2=
=A0Consider, e.g., using multiple different signing keys to cover different=
 configuration files that are sourced by a primary configuration file, each=
 of which may have their own associated grubenv file. =C2=A0Such a configur=
ation cannot be created securely with today&#39;s load_env and save_env. =
=C2=A0My patch is intended to remedy situations such as this.</div>
<div><br></div><div>Perhaps it is desirable to eliminate the changes to loa=
d_env and save_env that control whether the PUBKEY filter is active, and si=
mply add the ability to specify that only certain variables will be set bas=
ed on the arguments to a load_env command? =C2=A0This corresponds to the ex=
isting functionality of save_env. =C2=A0This would require an idiom in grub=
.cfg that calls to save_env and load_env (if a previous save_env could have=
 possibly modified the relevant grubenv file) are wrapped in explicit disab=
ling of signature checking:</div>
<div><br></div><div>check_signatures=3Dno</div><div>save_env foo bar baz</d=
iv><div>check_signatures=3Denforce</div><div><br></div><div>...</div><div><=
br></div><div>set check_signatures=3Dno</div><div>load_env foo bar baz</div=
><div>
set check_signatures=3Denforce</div><div><br></div><div>However, without my=
 modifications (or something else offering equivalent functionality) to loa=
d_env, I don&#39;t see a way for it to be possible to securely load only se=
lected configuration settings from more than one untrusted environment file=
.</div>
<div><br></div><div>I hope this is clear, and I&#39;m certainly open to alt=
ernatives if there&#39;s a simpler approach available.</div><div><br></div>=
<div>Thanks,<br></div><div>-Jon</div><div><br></div></div>

</div></div>

--90e6ba6e87d031768c04e5bd76e9--

