Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OFFcs-0007Et-Q6
	for mharc-grub-devel@gnu.org; Thu, 20 May 2010 19:58:06 -0400
Received: from [140.186.70.92] (port=58089 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OFFcp-0007El-6u
	for grub-devel@gnu.org; Thu, 20 May 2010 19:58:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <bruce.edge@gmail.com>) id 1OFFcm-0005Ai-8H
	for grub-devel@gnu.org; Thu, 20 May 2010 19:58:03 -0400
Received: from mail-pz0-f176.google.com ([209.85.222.176]:48349)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <bruce.edge@gmail.com>) id 1OFFcl-0005Ae-SE
	for grub-devel@gnu.org; Thu, 20 May 2010 19:58:00 -0400
Received: by pzk6 with SMTP id 6so175135pzk.1
	for <grub-devel@gnu.org>; Thu, 20 May 2010 16:57:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type;
	bh=sEiwY+rCGDCEzdJc3Luet330edkN0AhJaEAkoQk7Knk=;
	b=ioejkHtDUT++2K9Tt48SMCVI+oFNNCulZqdhyXV+xDeZplg0MCI/GThiWPQyKYWcbM
	Dnba3XnZZ4fnai4Jk2zj6IlIdoIT2zQ5ZI4rY+1Kr05qc64/G13jEvNchYVAzff4Kevt
	LQeZbYy/a4XwzQtySnmJN34Om8kQBMDyd4Unw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=BfZ3iUFAwpuzRECV//4sw96xhnFNo6cAcu1WjaPhfZNtraB7X21Mb1vYASW0+trPNK
	Wh+ehE8kOez4MBA1v7+bAumdK7dFNHuEzjKETutEvBHAx7af2ubbbo1QQewHXHtgBvER
	TB4J8/XB3SZJn1/ua/la6eFdxpmvAnO/3Tbmw=
MIME-Version: 1.0
Received: by 10.141.213.22 with SMTP id p22mr587118rvq.131.1274399878773; Thu, 
	20 May 2010 16:57:58 -0700 (PDT)
Received: by 10.140.178.12 with HTTP; Thu, 20 May 2010 16:57:58 -0700 (PDT)
In-Reply-To: <4BF5CB75.20101@gmail.com>
References: <AANLkTinJBFqnIcHO7YKOMm-bWu0XoTxHlbIIp53AnAaK@mail.gmail.com>
	<4BF5CB75.20101@gmail.com>
Date: Thu, 20 May 2010 16:57:58 -0700
Message-ID: <AANLkTinAUJcvAdvzZQNpvRAVDUkEf_PMyZe3EGFVqeyH@mail.gmail.com>
From: Bruce Edge <bruce.edge@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=000e0cd1b5d4137af904870f5890
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: update-grub & Xen boot stanza generation
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 20 May 2010 23:58:05 -0000

--000e0cd1b5d4137af904870f5890
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

2010/5/20 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>

> Bruce Edge wrote:
> > Hi
> > Apologies in advance if this is already in the works.
> >
> > I wanted to provide an etc/grub.d rule for generating boot stanzas for
> > Xen based systems such that it would end up in the upstream grub releas=
e.
> > If this conforms to the appropriate conventions, could someone
> > possibly add it ?
> >
> > It's basically a copy of etc/grub.d/10_linux and adds checks for dom0
> > capable kernels. I picked "09_" as I assumed that one would want to
> > default to the Xen boot entry, but that may be a matter of some debate.
> >
> This is aready worked on but the problem is that it generates too much
> entries. If you have 5 different versions of hypervisor and 10 different
> kernels you have 100 entries.
>

What if I add a max_entries option. Say, don't generate more than 4 stanzas
total. Although I suppose then I need to go through and pick the most recen=
t
kernel and hypervisor versions.

Actually the hypervisor version isn't an issue, Xen installs a symlink for
the most recent hypervisor in /boot, so one only needs to generate entries
for one hypervisor.

Where can I get a copy of the current implementation of this mechanism?

Thanks

-Bruce



> > Thanks
> >
> > -Bruce
> >
> >
> > #!/bin/bash -e
> >
> #=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D
> > #
> > #          FILE:  09_xen
> > #
> > #         USAGE:  update-grub ... with this in /etc/grub.d
> > #
> > #   DESCRIPTION: Generate grub2 boot stanza for Xen systems
> > #                               Xen boot entries are automatically
> > added to grub.cfg
> > #                               The 09-... name prefix puts the Xen
> > boot entries before
> > #                               the linux kernel entries
> > #
> > #       OPTIONS:  ---
> > #  REQUIREMENTS:  --- grub2, Xen hypervisor
> > #          BUGS:  --- probably
> > #         NOTES:  --- Copied from 10_linux with a few hacks to make ir
> > work for Xen.
> > #                                       Incorporated suggestions to
> > only do this for valid dom0 kernels
> > #        AUTHOR:  Bruce Edge (BRE), bruce.edge@lsi.com
> > <mailto:bruce.edge@lsi.com>
> > #       COMPANY:  LSI
> > #       VERSION:  1.0
> > #       CREATED:  05/19/2010 02:32:34 PM PDT
> > #      REVISION:  ---
> >
> #=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D
> >
> > prefix=3D/usr
> > exec_prefix=3D${prefix}
> > libdir=3D${exec_prefix}/lib
> > . ${libdir}/grub/update-grub_lib
> >
> > if [ "x${GRUB_DISTRIBUTOR}" =3D "x" ] ; then
> >   OS=3DGNU/Linux
> > else
> >   OS=3D"${GRUB_DISTRIBUTOR}"
> > fi
> >
> > # Source grub defaults
> > . /etc/default/grub
> >
> > # loop-AES arranges things so that /dev/loop/X can be our root device,
> but
> > # the initrds that Linux uses don't like that.
> > case ${GRUB_DEVICE} in
> >   /dev/loop/*|/dev/loop[0-9])
> >     GRUB_DEVICE=3D`losetup ${GRUB_DEVICE} | sed -e
> > "s/^[^(]*(\([^)]\+\)).*/\1/"`
> >   ;;
> > esac
> >
> > if [ "x${GRUB_DEVICE_UUID}" =3D "x" ] || [ "x${GRUB_DISABLE_LINUX_UUID}=
"
> > =3D "xtrue" ] \
> >     || ! test -e "/dev/disk/by-uuid/${GRUB_DEVICE_UUID}" ; then
> >   LINUX_ROOT_DEVICE=3D${GRUB_DEVICE}
> > else
> >   LINUX_ROOT_DEVICE=3DUUID=3D${GRUB_DEVICE_UUID}
> > fi
> >
> > test_gt ()
> > {
> >   local a=3D`echo $1 | sed -e
> > "s,.*/vmlinu[zx]-,,g;s/[._-]\(pre\|rc\|test\|git\|old\)/~\1/g"`
> >   local b=3D`echo $2 | sed -e
> > "s,.*/vmlinu[zx]-,,g;s/[._-]\(pre\|rc\|test\|git\|old\)/~\1/g"`
> >   if [ "x$b" =3D "x" ] ; then
> >     return 0
> >   fi
> >   dpkg --compare-versions "$a" gt "$b"
> >   return $?
> > }
> >
> > find_latest ()
> > {
> >   local a=3D""
> >   for i in $@ ; do
> >     if test_gt "$i" "$a" ; then
> >       a=3D"$i"
> >     fi
> >   done
> >   echo "$a"
> > }
> >
> > list=3D`for i in /boot/vmlinu[xz]-* /vmlinu[xz]-* ; do
> >         if grub_file_is_not_garbage "$i" && grep -q 'DOM0=3Dy'
> > ${i/vmlinu[xz]/config} ; then echo -n "$i " ; fi
> >       done`
> >
> > while [ "x$list" !=3D "x" ] ; do
> >   linux=3D`find_latest $list`
> >   echo "Found linux image: $linux" >&2
> >   basename=3D`basename $linux`
> >   dirname=3D`dirname $linux`
> >   rel_dirname=3D`make_system_path_relative_to_its_root $dirname`
> >   version=3D`echo $basename | sed -e "s,^[^0-9]*-,,g"`
> >   alt_version=3D`echo $version | sed -e "s,\.old$,,g"`
> >   linux_root_device_thisversion=3D"${LINUX_ROOT_DEVICE}"
> >
> >   initrd=3D
> >   for i in "initrd.img-${version}" "initrd-${version}.img" \
> >            "initrd.img-${alt_version}" "initrd-${alt_version}.img"; do
> >     if test -e "${dirname}/${i}" ; then
> >       initrd=3D"$i"
> >       break
> >     fi
> >   done
> >   if test -n "${initrd}" ; then
> >     echo "Found initrd image: ${dirname}/${initrd}" >&2
> >   else
> >     # "UUID=3D" magic is parsed by initrds.  Since there's no initrd, i=
t
> > can't work here.
> >     linux_root_device_thisversion=3D${GRUB_DEVICE}
> >   fi
> >
> >   cat << EOF
> >   insmod lvm
> >   set root=3D(system-dom0_0)
> > menuentry "Xen ${OS}, linux ${version}" {
> >         multiboot dummy=3Ddummy /boot/xen.gz $GRUB_CMDLINE_XEN_DEFAULT
> >         module ${rel_dirname}/${basename}
> > root=3D${linux_root_device_thisversion} $GRUB_CMDLINE_LINUX_DEFAULT
> > EOF
> >   if test -n "${initrd}" ; then
> >     cat << EOF
> >         module ${rel_dirname}/${initrd} ${rel_dirname}/${initrd}
> > EOF
> >   fi
> >   cat << EOF
> > }
> > EOF
> >
> >   list=3D`echo $list | tr ' ' '\n' | grep -vx $linux | tr '\n' ' '`
> > done
> >
> > -----------------------------------------------------------------------=
-
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > http://lists.gnu.org/mailman/listinfo/grub-devel
> >
>
>
> --
> Regards
> Vladimir '=CF=86-coder/phcoder' Serbinenko
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--000e0cd1b5d4137af904870f5890
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div class=3D"gmail_quote">2010/5/20 Vladimir &#39;=CF=86-coder/phcoder&#39=
; Serbinenko <span dir=3D"ltr">&lt;<a href=3D"mailto:phcoder@gmail.com">phc=
oder@gmail.com</a>&gt;</span><br><blockquote class=3D"gmail_quote" style=3D=
"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex;">
<div class=3D"im">Bruce Edge wrote:<br>
&gt; Hi<br>
&gt; Apologies in advance if this is already in the works.<br>
&gt;<br>
&gt; I wanted to provide an etc/grub.d rule for generating boot stanzas for=
<br>
&gt; Xen based systems such that it would end up in the upstream grub relea=
se.<br>
&gt; If this conforms to the appropriate conventions, could someone<br>
&gt; possibly add it ?<br>
&gt;<br>
&gt; It&#39;s basically a copy of etc/grub.d/10_linux and adds checks for d=
om0<br>
&gt; capable kernels. I picked &quot;09_&quot; as I assumed that one would =
want to<br>
&gt; default to the Xen boot entry, but that may be a matter of some debate=
.<br>
&gt;<br>
</div>This is aready worked on but the problem is that it generates too muc=
h<br>
entries. If you have 5 different versions of hypervisor and 10 different<br=
>
kernels you have 100 entries.<br></blockquote><div><br></div><div>What if I=
 add a max_entries option. Say, don&#39;t generate more than 4 stanzas tota=
l. Although I suppose then I need to go through and pick the most recent ke=
rnel and hypervisor versions.</div>
<div><br></div><div>Actually the hypervisor version isn&#39;t an issue, Xen=
 installs a symlink for the most recent hypervisor in /boot, so one only ne=
eds to generate entries for one hypervisor.</div><div><br></div><div>Where =
can I get a copy of the current implementation of this mechanism?</div>
<div><br></div><div>Thanks</div><div><br></div><div>-Bruce</div><div><br></=
div><div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 =
0 .8ex;border-left:1px #ccc solid;padding-left:1ex;">
<div class=3D"im">&gt; Thanks<br>
&gt;<br>
&gt; -Bruce<br>
&gt;<br>
&gt;<br>
&gt; #!/bin/bash -e<br>
&gt; #=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D<br>
&gt; #<br>
&gt; # =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0FILE: =C2=A009_xen<br>
&gt; #<br>
&gt; # =C2=A0 =C2=A0 =C2=A0 =C2=A0 USAGE: =C2=A0update-grub ... with this i=
n /etc/grub.d<br>
&gt; #<br>
&gt; # =C2=A0 DESCRIPTION: Generate grub2 boot stanza for Xen systems<br>
&gt; # =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 Xen boot entries are automatically<b=
r>
&gt; added to grub.cfg<br>
&gt; # =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 The 09-... name prefix puts the Xen<=
br>
&gt; boot entries before<br>
&gt; # =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 the linux kernel entries<br>
&gt; #<br>
&gt; # =C2=A0 =C2=A0 =C2=A0 OPTIONS: =C2=A0---<br>
&gt; # =C2=A0REQUIREMENTS: =C2=A0--- grub2, Xen hypervisor<br>
&gt; # =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0BUGS: =C2=A0--- probably<br>
&gt; # =C2=A0 =C2=A0 =C2=A0 =C2=A0 NOTES: =C2=A0--- Copied from 10_linux wi=
th a few hacks to make ir<br>
&gt; work for Xen.<br>
&gt; # =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 Incorpor=
ated suggestions to<br>
&gt; only do this for valid dom0 kernels<br>
&gt; # =C2=A0 =C2=A0 =C2=A0 =C2=A0AUTHOR: =C2=A0Bruce Edge (BRE), <a href=
=3D"mailto:bruce.edge@lsi.com">bruce.edge@lsi.com</a><br>
</div>&gt; &lt;mailto:<a href=3D"mailto:bruce.edge@lsi.com">bruce.edge@lsi.=
com</a>&gt;<br>
<div><div></div><div class=3D"h5">&gt; # =C2=A0 =C2=A0 =C2=A0 COMPANY: =C2=
=A0LSI<br>
&gt; # =C2=A0 =C2=A0 =C2=A0 VERSION: =C2=A01.0<br>
&gt; # =C2=A0 =C2=A0 =C2=A0 CREATED: =C2=A005/19/2010 02:32:34 PM PDT<br>
&gt; # =C2=A0 =C2=A0 =C2=A0REVISION: =C2=A0---<br>
&gt; #=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D<br>
&gt;<br>
&gt; prefix=3D/usr<br>
&gt; exec_prefix=3D${prefix}<br>
&gt; libdir=3D${exec_prefix}/lib<br>
&gt; . ${libdir}/grub/update-grub_lib<br>
&gt;<br>
&gt; if [ &quot;x${GRUB_DISTRIBUTOR}&quot; =3D &quot;x&quot; ] ; then<br>
&gt; =C2=A0 OS=3DGNU/Linux<br>
&gt; else<br>
&gt; =C2=A0 OS=3D&quot;${GRUB_DISTRIBUTOR}&quot;<br>
&gt; fi<br>
&gt;<br>
&gt; # Source grub defaults<br>
&gt; . /etc/default/grub<br>
&gt;<br>
&gt; # loop-AES arranges things so that /dev/loop/X can be our root device,=
 but<br>
&gt; # the initrds that Linux uses don&#39;t like that.<br>
&gt; case ${GRUB_DEVICE} in<br>
&gt; =C2=A0 /dev/loop/*|/dev/loop[0-9])<br>
&gt; =C2=A0 =C2=A0 GRUB_DEVICE=3D`losetup ${GRUB_DEVICE} | sed -e<br>
&gt; &quot;s/^[^(]*(\([^)]\+\)).*/\1/&quot;`<br>
&gt; =C2=A0 ;;<br>
&gt; esac<br>
&gt;<br>
&gt; if [ &quot;x${GRUB_DEVICE_UUID}&quot; =3D &quot;x&quot; ] || [ &quot;x=
${GRUB_DISABLE_LINUX_UUID}&quot;<br>
&gt; =3D &quot;xtrue&quot; ] \<br>
&gt; =C2=A0 =C2=A0 || ! test -e &quot;/dev/disk/by-uuid/${GRUB_DEVICE_UUID}=
&quot; ; then<br>
&gt; =C2=A0 LINUX_ROOT_DEVICE=3D${GRUB_DEVICE}<br>
&gt; else<br>
&gt; =C2=A0 LINUX_ROOT_DEVICE=3DUUID=3D${GRUB_DEVICE_UUID}<br>
&gt; fi<br>
&gt;<br>
&gt; test_gt ()<br>
&gt; {<br>
&gt; =C2=A0 local a=3D`echo $1 | sed -e<br>
&gt; &quot;s,.*/vmlinu[zx]-,,g;s/[._-]\(pre\|rc\|test\|git\|old\)/~\1/g&quo=
t;`<br>
&gt; =C2=A0 local b=3D`echo $2 | sed -e<br>
&gt; &quot;s,.*/vmlinu[zx]-,,g;s/[._-]\(pre\|rc\|test\|git\|old\)/~\1/g&quo=
t;`<br>
&gt; =C2=A0 if [ &quot;x$b&quot; =3D &quot;x&quot; ] ; then<br>
&gt; =C2=A0 =C2=A0 return 0<br>
&gt; =C2=A0 fi<br>
&gt; =C2=A0 dpkg --compare-versions &quot;$a&quot; gt &quot;$b&quot;<br>
&gt; =C2=A0 return $?<br>
&gt; }<br>
&gt;<br>
&gt; find_latest ()<br>
&gt; {<br>
&gt; =C2=A0 local a=3D&quot;&quot;<br>
&gt; =C2=A0 for i in $@ ; do<br>
&gt; =C2=A0 =C2=A0 if test_gt &quot;$i&quot; &quot;$a&quot; ; then<br>
&gt; =C2=A0 =C2=A0 =C2=A0 a=3D&quot;$i&quot;<br>
&gt; =C2=A0 =C2=A0 fi<br>
&gt; =C2=A0 done<br>
&gt; =C2=A0 echo &quot;$a&quot;<br>
&gt; }<br>
&gt;<br>
&gt; list=3D`for i in /boot/vmlinu[xz]-* /vmlinu[xz]-* ; do<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 if grub_file_is_not_garbage &quot;$i&quot;=
 &amp;&amp; grep -q &#39;DOM0=3Dy&#39;<br>
&gt; ${i/vmlinu[xz]/config} ; then echo -n &quot;$i &quot; ; fi<br>
&gt; =C2=A0 =C2=A0 =C2=A0 done`<br>
&gt;<br>
&gt; while [ &quot;x$list&quot; !=3D &quot;x&quot; ] ; do<br>
&gt; =C2=A0 linux=3D`find_latest $list`<br>
&gt; =C2=A0 echo &quot;Found linux image: $linux&quot; &gt;&amp;2<br>
&gt; =C2=A0 basename=3D`basename $linux`<br>
&gt; =C2=A0 dirname=3D`dirname $linux`<br>
&gt; =C2=A0 rel_dirname=3D`make_system_path_relative_to_its_root $dirname`<=
br>
&gt; =C2=A0 version=3D`echo $basename | sed -e &quot;s,^[^0-9]*-,,g&quot;`<=
br>
&gt; =C2=A0 alt_version=3D`echo $version | sed -e &quot;s,\.old$,,g&quot;`<=
br>
&gt; =C2=A0 linux_root_device_thisversion=3D&quot;${LINUX_ROOT_DEVICE}&quot=
;<br>
&gt;<br>
&gt; =C2=A0 initrd=3D<br>
&gt; =C2=A0 for i in &quot;initrd.img-${version}&quot; &quot;initrd-${versi=
on}.img&quot; \<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;initrd.img-${alt_versio=
n}&quot; &quot;initrd-${alt_version}.img&quot;; do<br>
&gt; =C2=A0 =C2=A0 if test -e &quot;${dirname}/${i}&quot; ; then<br>
&gt; =C2=A0 =C2=A0 =C2=A0 initrd=3D&quot;$i&quot;<br>
&gt; =C2=A0 =C2=A0 =C2=A0 break<br>
&gt; =C2=A0 =C2=A0 fi<br>
&gt; =C2=A0 done<br>
&gt; =C2=A0 if test -n &quot;${initrd}&quot; ; then<br>
&gt; =C2=A0 =C2=A0 echo &quot;Found initrd image: ${dirname}/${initrd}&quot=
; &gt;&amp;2<br>
&gt; =C2=A0 else<br>
&gt; =C2=A0 =C2=A0 # &quot;UUID=3D&quot; magic is parsed by initrds. =C2=A0=
Since there&#39;s no initrd, it<br>
&gt; can&#39;t work here.<br>
&gt; =C2=A0 =C2=A0 linux_root_device_thisversion=3D${GRUB_DEVICE}<br>
&gt; =C2=A0 fi<br>
&gt;<br>
&gt; =C2=A0 cat &lt;&lt; EOF<br>
&gt; =C2=A0 insmod lvm<br>
&gt; =C2=A0 set root=3D(system-dom0_0)<br>
&gt; menuentry &quot;Xen ${OS}, linux ${version}&quot; {<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 multiboot dummy=3Ddummy /boot/xen.gz $GRUB=
_CMDLINE_XEN_DEFAULT<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 module ${rel_dirname}/${basename}<br>
&gt; root=3D${linux_root_device_thisversion} $GRUB_CMDLINE_LINUX_DEFAULT<br=
>
&gt; EOF<br>
&gt; =C2=A0 if test -n &quot;${initrd}&quot; ; then<br>
&gt; =C2=A0 =C2=A0 cat &lt;&lt; EOF<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 module ${rel_dirname}/${initrd} ${rel_dirn=
ame}/${initrd}<br>
&gt; EOF<br>
&gt; =C2=A0 fi<br>
&gt; =C2=A0 cat &lt;&lt; EOF<br>
&gt; }<br>
&gt; EOF<br>
&gt;<br>
&gt; =C2=A0 list=3D`echo $list | tr &#39; &#39; &#39;\n&#39; | grep -vx $li=
nux | tr &#39;\n&#39; &#39; &#39;`<br>
&gt; done<br>
&gt;<br>
</div></div>&gt; ----------------------------------------------------------=
--------------<br>
<div class=3D"im">&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D=
"_blank">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt;<br>
<br>
<br>
</div>--<br>
Regards<br>
<font color=3D"#888888">Vladimir &#39;=CF=86-coder/phcoder&#39; Serbinenko<=
br>
<br>
<br>
</font><br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br>

--000e0cd1b5d4137af904870f5890--

