Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OGb1X-00029h-Nv
	for mharc-grub-devel@gnu.org; Mon, 24 May 2010 13:01:07 -0400
Received: from [140.186.70.92] (port=56223 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OGb1R-00021C-7N
	for grub-devel@gnu.org; Mon, 24 May 2010 13:01:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <bruce.edge@gmail.com>) id 1OGb1K-00070n-Ey
	for grub-devel@gnu.org; Mon, 24 May 2010 13:01:00 -0400
Received: from mail-pv0-f169.google.com ([74.125.83.169]:36907)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <bruce.edge@gmail.com>) id 1OGb1H-000703-SO
	for grub-devel@gnu.org; Mon, 24 May 2010 13:00:54 -0400
Received: by pvf33 with SMTP id 33so2600799pvf.0
	for <grub-devel@gnu.org>; Mon, 24 May 2010 10:00:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type;
	bh=/MnUnXq/cCI0TdOyf/pScw6HaoQWh1z98JlmXDOdZMM=;
	b=ll8SvrPWTEujTTGALq58V0Is8/SckPvFXJ9GsM/CTn2ueC5hz88ayAFQ/MKh6kQ/5W
	I1BJMAd5JdZhxWXuL+4VyalJz5eHgM6ovOUsh94dgnpPMiH0ezzsi+gvrNQiSu37vrdc
	N1oXcavpr7lJO4gCQYwJGExRwQ9+MAL+BlR3A=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=d4Vmx6ogacdaaATIAJcF1MZgYx5c4G/pKL/1COlEoxP4U2lMin4fJDq8uEa/5xQfg3
	9zYoo+oUp9BNmZ6CIBoO3vOLWYlL66bOqmRDjEohtxgYc9DkIZdzNir7WUL4E/cho3K0
	jKI4WvFKkqZHY6Toqw/XaS9JWAOdYrQSBsho8=
MIME-Version: 1.0
Received: by 10.141.188.5 with SMTP id q5mr4311020rvp.82.1274720449332; Mon, 
	24 May 2010 10:00:49 -0700 (PDT)
Received: by 10.140.178.12 with HTTP; Mon, 24 May 2010 10:00:48 -0700 (PDT)
In-Reply-To: <4BFAAD24.2090102@isaac.cedarswampstudios.org>
References: <AANLkTinJBFqnIcHO7YKOMm-bWu0XoTxHlbIIp53AnAaK@mail.gmail.com>
	<4BF5CB75.20101@gmail.com>
	<AANLkTinAUJcvAdvzZQNpvRAVDUkEf_PMyZe3EGFVqeyH@mail.gmail.com>
	<4BF5D564.6090701@gmail.com>
	<cone.1274676537.299695.12334.1000@toolshiner.phx1.kidfixit.com>
	<4BFAAD24.2090102@isaac.cedarswampstudios.org>
Date: Mon, 24 May 2010 10:00:48 -0700
Message-ID: <AANLkTinsToI-X_xqST59poKMU_rT25eM1wMWSycJnCN6@mail.gmail.com>
From: Bruce Edge <bruce.edge@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=000e0cd17ec0920645048759fbdd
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
X-List-Received-Date: Mon, 24 May 2010 17:01:06 -0000

--000e0cd17ec0920645048759fbdd
Content-Type: text/plain; charset=ISO-8859-1

-Bruce


On Mon, May 24, 2010 at 9:45 AM, Isaac Dupree <
ml@isaac.cedarswampstudios.org> wrote:

> On 05/24/10 00:48, Joey Korkames wrote:
>
>>  This is aready worked on but the problem is that it generates too much
>>>> entries. If you have 5 different versions of hypervisor and 10
>>>> different
>>>> kernels you have 100 entries.
>>>>
>>>>
>>>> What if I add a max_entries option. Say, don't generate more than 4
>>>> stanzas total. Although I suppose then I need to go through and pick
>>>> the most recent kernel and hypervisor versions.
>>>>
>>>>  It feels like a kludgy solution
>>>
>>
> It seems like the non-kludgy setup (while avoiding quadratic menu sizes)
> would be one in which, in one menu you pick which Xen hypervisor, and in the
> next menu you pick which Xen kernel. Is that feasible to implement? useful?
>
> -Isaac
>
>
The script below contains the fixes mentioned in the thread so far.
It only generates menu entries using the one xen.gz hypervisor to eliminate
the geometric entry number problem. The most recently installed hypervisor
overwrites this symlink with one pointing to itself. The result is that you
will only have entries for one hypervisor * the number of dom0 capable
kernels.

I made one more change such that if GRUB_CMDLINE_XEN_DEFAULT is not in
/etc/default/grub, then it will ignore xen completely and not generate any
additional boot entries. This should make it undetectable by anyone not
explicitly wanting Xen boot entries.

Feel free to strip the header, reformat, whatever.

-Bruce


#!/bin/bash -e
#===============================================================================
#
#          FILE:  09_xen
#
#         USAGE:  update-grub ... with this in /etc/grub.d
#
#   DESCRIPTION: Generate grub2 boot stanza for Xen systems
#                               Xen boot entries are automatically added to
grub.cfg
#                               The 09-... name prefix puts the Xen boot
entries before
#                               the linux kernel entries
#
#       OPTIONS:  ---
#  REQUIREMENTS:  --- grub2, Xen hypervisor
#          BUGS:  --- probably
#         NOTES:  --- Copied from 10_linux with a few hacks to make ir work
for Xen.
#                                       Incorporated suggestions to only do
this for valid dom0 kernels
#        AUTHOR:  Bruce Edge (BRE), bruce.edge@lsi.com
#       COMPANY:  LSI
#       VERSION:  1.0
#       CREATED:  05/19/2010 02:32:34 PM PDT
#      REVISION:  ---
#===============================================================================

prefix=/usr
exec_prefix=${prefix}
libdir=${exec_prefix}/lib
. ${libdir}/grub/update-grub_lib

if [ "x${GRUB_DISTRIBUTOR}" = "x" ] ; then
  OS=GNU/Linux
else
  OS="${GRUB_DISTRIBUTOR}"
fi

# Source grub defaults
. /etc/default/grub

# loop-AES arranges things so that /dev/loop/X can be our root device, but
# the initrds that Linux uses don't like that.
case ${GRUB_DEVICE} in
  /dev/loop/*|/dev/loop[0-9])
    GRUB_DEVICE=`losetup ${GRUB_DEVICE} | sed -e
"s/^[^(]*(\([^)]\+\)).*/\1/"`
  ;;
esac

if [ "x${GRUB_DEVICE_UUID}" = "x" ] || [ "x${GRUB_DISABLE_LINUX_UUID}" =
"xtrue" ] \
    || ! test -e "/dev/disk/by-uuid/${GRUB_DEVICE_UUID}" ; then
  LINUX_ROOT_DEVICE=${GRUB_DEVICE}
else
  LINUX_ROOT_DEVICE=UUID=${GRUB_DEVICE_UUID}
fi

test_gt ()
{
  local a=`echo $1 | sed -e
"s,.*/vmlinu[zx]-,,g;s/[._-]\(pre\|rc\|test\|git\|old\)/~\1/g"`
  local b=`echo $2 | sed -e
"s,.*/vmlinu[zx]-,,g;s/[._-]\(pre\|rc\|test\|git\|old\)/~\1/g"`
  if [ "x$b" = "x" ] ; then
    return 0
  fi
  dpkg --compare-versions "$a" gt "$b"
  return $?
}

find_latest ()
{
  local a=""
  for i in $@ ; do
    if test_gt "$i" "$a" ; then
      a="$i"
    fi
  done
  echo "$a"
}

list=`for i in /boot/vmlinu[xz]-* /vmlinu[xz]-* ; do
        if grub_file_is_not_garbage "$i" && grep -q 'DOM0=y'
${i/vmlinu[xz]/config} ; then echo -n "$i " ; fi
      done`

grub -q GRUB_CMDLINE_XEN_DEFAULT || list=""

while [ "x$list" != "x" ] ; do
  linux=`find_latest $list`
  echo "Found linux image: $linux" >&2
  basename=`basename $linux`
  dirname=`dirname $linux`
  rel_dirname=`make_system_path_relative_to_its_root $dirname`
  version=`echo $basename | sed -e "s,^[^0-9]*-,,g"`
  alt_version=`echo $version | sed -e "s,\.old$,,g"`
  linux_root_device_thisversion="${LINUX_ROOT_DEVICE}"

  initrd=
  for i in "initrd.img-${version}" "initrd-${version}.img" \
           "initrd.img-${alt_version}" "initrd-${alt_version}.img"; do
    if test -e "${dirname}/${i}" ; then
      initrd="$i"
      break
    fi
  done
  if test -n "${initrd}" ; then
    echo "Found initrd image: ${dirname}/${initrd}" >&2
  else
    # "UUID=" magic is parsed by initrds.  Since there's no initrd, it can't
work here.
    linux_root_device_thisversion=${GRUB_DEVICE}
  fi

  cat << EOF
  insmod lvm
  set root=(system-dom0_0)
menuentry "Xen ${OS}, linux ${version}" {
        multiboot /boot/xen.gz dummy=dummy $GRUB_CMDLINE_XEN_DEFAULT
        module ${rel_dirname}/${basename}
root=${linux_root_device_thisversion} $GRUB_CMDLINE_LINUX_DEFAULT
EOF
  if test -n "${initrd}" ; then
    cat << EOF
        module ${rel_dirname}/${initrd} ${rel_dirname}/${initrd}
EOF
  fi
  cat << EOF
}
EOF

  list=`echo $list | tr ' ' '\n' | grep -vx $linux | tr '\n' ' '`
done

--000e0cd17ec0920645048759fbdd
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br clear=3D"all">-Bruce<br>
<br><br><div class=3D"gmail_quote">On Mon, May 24, 2010 at 9:45 AM, Isaac D=
upree <span dir=3D"ltr">&lt;<a href=3D"mailto:ml@isaac.cedarswampstudios.or=
g">ml@isaac.cedarswampstudios.org</a>&gt;</span> wrote:<br><blockquote clas=
s=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;pad=
ding-left:1ex;">
<div class=3D"im">On 05/24/10 00:48, Joey Korkames wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex"><blockquote class=3D"gmail_quote" style=3D"m=
argin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><blockquote c=
lass=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;=
padding-left:1ex">

=A0This is aready worked on but the problem is that it generates too much<b=
r>
entries. If you have 5 different versions of hypervisor and 10<br>
different<br>
kernels you have 100 entries.<br>
<br>
<br>
What if I add a max_entries option. Say, don&#39;t generate more than 4<br>
stanzas total. Although I suppose then I need to go through and pick<br>
the most recent kernel and hypervisor versions.<br>
<br>
</blockquote>
It feels like a kludgy solution<br>
</blockquote></blockquote>
<br></div>
It seems like the non-kludgy setup (while avoiding quadratic menu sizes) wo=
uld be one in which, in one menu you pick which Xen hypervisor, and in the =
next menu you pick which Xen kernel. Is that feasible to implement? useful?=
<br>
<font color=3D"#888888">
<br>
-Isaac</font><div><div></div><div class=3D"h5"><br></div></div></blockquote=
><div><br></div><div>The script below contains the fixes mentioned in the t=
hread so far.</div><div>It only generates menu entries using the one xen.gz=
 hypervisor to eliminate the geometric entry number problem. The most recen=
tly installed hypervisor overwrites this symlink with one pointing to itsel=
f. The result is that you will only have entries for one hypervisor * the n=
umber of dom0 capable kernels.=A0</div>
<div><br></div><div>I made one more change such that if=A0GRUB_CMDLINE_XEN_=
DEFAULT is not in /etc/default/grub, then it will ignore xen completely and=
 not generate any additional boot entries. This should make it undetectable=
 by anyone not explicitly wanting Xen boot entries.</div>
<div><br></div><div>Feel free to strip the header, reformat, whatever.=A0</=
div><div><br></div><div>-Bruce</div><div><br></div><div><br></div><div><div=
>#!/bin/bash -e</div><div>#=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D</div>
<div>#</div><div># =A0 =A0 =A0 =A0 =A0FILE: =A009_xen</div><div>#=A0</div><=
div># =A0 =A0 =A0 =A0 USAGE: =A0update-grub ... with this in /etc/grub.d</d=
iv><div>#=A0</div><div># =A0 DESCRIPTION: Generate grub2 boot stanza for Xe=
n systems</div><div># =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 Xen boot entries are automatically added to grub.cfg</div>
<div># =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 The 09-.=
.. name prefix puts the Xen boot entries before=A0</div><div># =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 the linux kernel entries</d=
iv><div>#=A0</div><div># =A0 =A0 =A0 OPTIONS: =A0---</div><div># =A0REQUIRE=
MENTS: =A0--- grub2, Xen hypervisor</div>
<div># =A0 =A0 =A0 =A0 =A0BUGS: =A0--- probably</div><div># =A0 =A0 =A0 =A0=
 NOTES: =A0--- Copied from 10_linux with a few hacks to make ir work for Xe=
n.</div><div># =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 Incorporated suggestions to only do this for valid dom0 ker=
nels</div>
<div># =A0 =A0 =A0 =A0AUTHOR: =A0Bruce Edge (BRE), <a href=3D"mailto:bruce.=
edge@lsi.com">bruce.edge@lsi.com</a>=A0</div><div># =A0 =A0 =A0 COMPANY: =
=A0LSI</div><div># =A0 =A0 =A0 VERSION: =A01.0</div><div># =A0 =A0 =A0 CREA=
TED: =A005/19/2010 02:32:34 PM PDT</div>
<div># =A0 =A0 =A0REVISION: =A0---</div><div>#=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D</div><div><br>=
</div><div>prefix=3D/usr</div><div>exec_prefix=3D${prefix}</div><div>libdir=
=3D${exec_prefix}/lib</div>
<div>. ${libdir}/grub/update-grub_lib</div><div><br></div><div>if [ &quot;x=
${GRUB_DISTRIBUTOR}&quot; =3D &quot;x&quot; ] ; then</div><div>=A0=A0OS=3DG=
NU/Linux</div><div>else</div><div>=A0=A0OS=3D&quot;${GRUB_DISTRIBUTOR}&quot=
;</div><div>
fi</div><div><br></div><div># Source grub defaults</div><div>. /etc/default=
/grub</div><div><br></div><div># loop-AES arranges things so that /dev/loop=
/X can be our root device, but</div><div># the initrds that Linux uses don&=
#39;t like that.</div>
<div>case ${GRUB_DEVICE} in</div><div>=A0=A0/dev/loop/*|/dev/loop[0-9])</di=
v><div>=A0=A0 =A0GRUB_DEVICE=3D`losetup ${GRUB_DEVICE} | sed -e &quot;s/^[^=
(]*(\([^)]\+\)).*/\1/&quot;`</div><div>=A0=A0;;</div><div>esac</div><div><b=
r></div><div>
if [ &quot;x${GRUB_DEVICE_UUID}&quot; =3D &quot;x&quot; ] || [ &quot;x${GRU=
B_DISABLE_LINUX_UUID}&quot; =3D &quot;xtrue&quot; ] \</div><div>=A0=A0 =A0|=
| ! test -e &quot;/dev/disk/by-uuid/${GRUB_DEVICE_UUID}&quot; ; then</div><=
div>=A0=A0LINUX_ROOT_DEVICE=3D${GRUB_DEVICE}</div>
<div>else</div><div>=A0=A0LINUX_ROOT_DEVICE=3DUUID=3D${GRUB_DEVICE_UUID}</d=
iv><div>fi</div><div><br></div><div>test_gt ()</div><div>{</div><div>=A0=A0=
local a=3D`echo $1 | sed -e &quot;s,.*/vmlinu[zx]-,,g;s/[._-]\(pre\|rc\|tes=
t\|git\|old\)/~\1/g&quot;`</div>
<div>=A0=A0local b=3D`echo $2 | sed -e &quot;s,.*/vmlinu[zx]-,,g;s/[._-]\(p=
re\|rc\|test\|git\|old\)/~\1/g&quot;`</div><div>=A0=A0if [ &quot;x$b&quot; =
=3D &quot;x&quot; ] ; then</div><div>=A0=A0 =A0return 0</div><div>=A0=A0fi<=
/div><div>=A0=A0dpkg --compare-versions &quot;$a&quot; gt &quot;$b&quot;</d=
iv>
<div>=A0=A0return $?</div><div>}</div><div><br></div><div>find_latest ()</d=
iv><div>{</div><div>=A0=A0local a=3D&quot;&quot;</div><div>=A0=A0for i in $=
@ ; do</div><div>=A0=A0 =A0if test_gt &quot;$i&quot; &quot;$a&quot; ; then<=
/div><div>=A0=A0 =A0 =A0a=3D&quot;$i&quot;</div>
<div>=A0=A0 =A0fi</div><div>=A0=A0done</div><div>=A0=A0echo &quot;$a&quot;<=
/div><div>}</div><div><br></div><div>list=3D`for i in /boot/vmlinu[xz]-* /v=
mlinu[xz]-* ; do</div><div>=A0=A0 =A0 =A0 =A0if grub_file_is_not_garbage &q=
uot;$i&quot; &amp;&amp; grep -q &#39;DOM0=3Dy&#39; ${i/vmlinu[xz]/config} ;=
 then echo -n &quot;$i &quot; ; fi</div>
<div>=A0=A0 =A0 =A0done`</div><div><div><br></div><div>grub -q GRUB_CMDLINE=
_XEN_DEFAULT || list=3D&quot;&quot;</div></div><div><br></div><div>while [ =
&quot;x$list&quot; !=3D &quot;x&quot; ] ; do</div><div>=A0=A0linux=3D`find_=
latest $list`</div>
<div>=A0=A0echo &quot;Found linux image: $linux&quot; &gt;&amp;2</div><div>=
=A0=A0basename=3D`basename $linux`</div><div>=A0=A0dirname=3D`dirname $linu=
x`</div><div>=A0=A0rel_dirname=3D`make_system_path_relative_to_its_root $di=
rname`</div><div>=A0=A0version=3D`echo $basename | sed -e &quot;s,^[^0-9]*-=
,,g&quot;`</div>
<div>=A0=A0alt_version=3D`echo $version | sed -e &quot;s,\.old$,,g&quot;`</=
div><div>=A0=A0linux_root_device_thisversion=3D&quot;${LINUX_ROOT_DEVICE}&q=
uot;</div><div><br></div><div>=A0=A0initrd=3D</div><div>=A0=A0for i in &quo=
t;initrd.img-${version}&quot; &quot;initrd-${version}.img&quot; \</div>
<div>=A0=A0 =A0 =A0 =A0 =A0 &quot;initrd.img-${alt_version}&quot; &quot;ini=
trd-${alt_version}.img&quot;; do</div><div>=A0=A0 =A0if test -e &quot;${dir=
name}/${i}&quot; ; then</div><div>=A0=A0 =A0 =A0initrd=3D&quot;$i&quot;</di=
v><div>=A0=A0 =A0 =A0break</div>
<div>=A0=A0 =A0fi</div><div>=A0=A0done</div><div>=A0=A0if test -n &quot;${i=
nitrd}&quot; ; then</div><div>=A0=A0 =A0echo &quot;Found initrd image: ${di=
rname}/${initrd}&quot; &gt;&amp;2</div><div>=A0=A0else</div><div>=A0=A0 =A0=
# &quot;UUID=3D&quot; magic is parsed by initrds. =A0Since there&#39;s no i=
nitrd, it can&#39;t work here.</div>
<div>=A0=A0 =A0linux_root_device_thisversion=3D${GRUB_DEVICE}</div><div>=A0=
=A0fi</div><div><br></div><div>=A0=A0cat &lt;&lt; EOF</div><div>=A0=A0insmo=
d lvm</div><div>=A0=A0set root=3D(system-dom0_0)</div><div>menuentry &quot;=
Xen ${OS}, linux ${version}&quot; {</div>
<div>=A0=A0 =A0 =A0 =A0multiboot /boot/xen.gz dummy=3Ddummy $GRUB_CMDLINE_X=
EN_DEFAULT</div><div>=A0=A0 =A0 =A0 =A0module ${rel_dirname}/${basename} ro=
ot=3D${linux_root_device_thisversion} $GRUB_CMDLINE_LINUX_DEFAULT</div><div=
>EOF</div><div>=A0=A0if test -n &quot;${initrd}&quot; ; then</div>
<div>=A0=A0 =A0cat &lt;&lt; EOF</div><div>=A0=A0 =A0 =A0 =A0module ${rel_di=
rname}/${initrd} ${rel_dirname}/${initrd}</div><div>EOF</div><div>=A0=A0fi<=
/div><div>=A0=A0cat &lt;&lt; EOF</div><div>}</div><div>EOF</div><div><br></=
div><div>=A0=A0list=3D`echo $list | tr &#39; &#39; &#39;\n&#39; | grep -vx =
$linux | tr &#39;\n&#39; &#39; &#39;`</div>
<div>done</div></div><div><br></div></div>

--000e0cd17ec0920645048759fbdd--

