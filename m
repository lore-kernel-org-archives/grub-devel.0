Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OFFIQ-0000W6-8X
	for mharc-grub-devel@gnu.org; Thu, 20 May 2010 19:36:58 -0400
Received: from [140.186.70.92] (port=59279 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OFFIM-0000Vl-CS
	for grub-devel@gnu.org; Thu, 20 May 2010 19:36:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <bruce.edge@gmail.com>) id 1OFFIK-0003Hn-2W
	for grub-devel@gnu.org; Thu, 20 May 2010 19:36:54 -0400
Received: from mail-px0-f169.google.com ([209.85.212.169]:46831)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <bruce.edge@gmail.com>) id 1OFFII-0003HS-Md
	for grub-devel@gnu.org; Thu, 20 May 2010 19:36:51 -0400
Received: by pxi12 with SMTP id 12so353645pxi.0
	for <grub-devel@gnu.org>; Thu, 20 May 2010 16:36:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:date:message-id
	:subject:from:to:content-type;
	bh=YUCfEf1q1S48YMVdxNVMiNSaqTpf3W/awLxrcpHk3kA=;
	b=keiA95CaZBVBWUx1dCK5JsZPSOyULe10PTmKZVJFLpWEieE1zUKSbFdrbPVTht2Ot2
	vVLAvS0UI31s0CIkqWhUb+8bKErjUx6pTfEepj1GsUtUWqAPV35CHG94R8IrzNwvMxao
	r5kAAmBUQZymq16Zzun1hXGIsQR9gbthJ8wr4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=LKcdtfL2vGHe0cw+MkRLXfF+WWl6FI3SRajmhxUfwtra3ZQWbukcqEbe+cZ8w2Bcji
	5ylaSUke4I3WsfKMECs69AF62hRfeiz7hesVJPrUdJbbRhGg3VTNn7GXwjx4EPrLz+Mi
	wIMHdSWKNMkBogWsqt9RwN1IRs30OBZIpz/yA=
MIME-Version: 1.0
Received: by 10.140.82.42 with SMTP id f42mr565429rvb.146.1274398608700; Thu, 
	20 May 2010 16:36:48 -0700 (PDT)
Received: by 10.140.178.12 with HTTP; Thu, 20 May 2010 16:36:48 -0700 (PDT)
Date: Thu, 20 May 2010 16:36:48 -0700
Message-ID: <AANLkTinJBFqnIcHO7YKOMm-bWu0XoTxHlbIIp53AnAaK@mail.gmail.com>
From: Bruce Edge <bruce.edge@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=000e0cd1549e5fb60804870f0c7f
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: update-grub & Xen boot stanza generation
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
X-List-Received-Date: Thu, 20 May 2010 23:36:56 -0000

--000e0cd1549e5fb60804870f0c7f
Content-Type: text/plain; charset=ISO-8859-1

Hi
Apologies in advance if this is already in the works.

I wanted to provide an etc/grub.d rule for generating boot stanzas for Xen
based systems such that it would end up in the upstream grub release.
If this conforms to the appropriate conventions, could someone possibly add
it ?

It's basically a copy of etc/grub.d/10_linux and adds checks for dom0
capable kernels. I picked "09_" as I assumed that one would want to default
to the Xen boot entry, but that may be a matter of some debate.

Thanks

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
        multiboot dummy=dummy /boot/xen.gz $GRUB_CMDLINE_XEN_DEFAULT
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

--000e0cd1549e5fb60804870f0c7f
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hi<div>Apologies in advance if this is already in the works.</div><div><br>=
</div><div>I wanted to provide an etc/grub.d rule for generating boot stanz=
as for Xen based systems such that it would end up in the upstream grub rel=
ease.</div>
<div>If this conforms to the appropriate conventions, could someone possibl=
y add it ?</div><div><br></div><div>It&#39;s basically a copy of etc/grub.d=
/10_linux and adds checks for dom0 capable kernels. I picked &quot;09_&quot=
; as I assumed that one would want to default to the Xen boot entry, but th=
at may be a matter of some debate.</div>
<div><br></div><div>Thanks</div><div><br clear=3D"all">-Bruce<br>
</div><div><br></div><div><br></div><div><div>#!/bin/bash -e</div><div>#=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D</div><div>#</div><div># =A0 =A0 =A0 =A0 =A0FILE: =A009_xen</div><=
div>#=A0</div><div>
# =A0 =A0 =A0 =A0 USAGE: =A0update-grub ... with this in /etc/grub.d</div><=
div>#=A0</div><div># =A0 DESCRIPTION: Generate grub2 boot stanza for Xen sy=
stems</div><div># =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 Xen boot entries are automatically added to grub.cfg</div>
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
<div>=A0=A0 =A0 =A0done`</div><div><br></div><div>while [ &quot;x$list&quot=
; !=3D &quot;x&quot; ] ; do</div><div>=A0=A0linux=3D`find_latest $list`</di=
v><div>=A0=A0echo &quot;Found linux image: $linux&quot; &gt;&amp;2</div><di=
v>=A0=A0basename=3D`basename $linux`</div>
<div>=A0=A0dirname=3D`dirname $linux`</div><div>=A0=A0rel_dirname=3D`make_s=
ystem_path_relative_to_its_root $dirname`</div><div>=A0=A0version=3D`echo $=
basename | sed -e &quot;s,^[^0-9]*-,,g&quot;`</div><div>=A0=A0alt_version=
=3D`echo $version | sed -e &quot;s,\.old$,,g&quot;`</div>
<div>=A0=A0linux_root_device_thisversion=3D&quot;${LINUX_ROOT_DEVICE}&quot;=
</div><div><br></div><div>=A0=A0initrd=3D</div><div>=A0=A0for i in &quot;in=
itrd.img-${version}&quot; &quot;initrd-${version}.img&quot; \</div><div>=A0=
=A0 =A0 =A0 =A0 =A0 &quot;initrd.img-${alt_version}&quot; &quot;initrd-${al=
t_version}.img&quot;; do</div>
<div>=A0=A0 =A0if test -e &quot;${dirname}/${i}&quot; ; then</div><div>=A0=
=A0 =A0 =A0initrd=3D&quot;$i&quot;</div><div>=A0=A0 =A0 =A0break</div><div>=
=A0=A0 =A0fi</div><div>=A0=A0done</div><div>=A0=A0if test -n &quot;${initrd=
}&quot; ; then</div><div>=A0=A0 =A0echo &quot;Found initrd image: ${dirname=
}/${initrd}&quot; &gt;&amp;2</div>
<div>=A0=A0else</div><div>=A0=A0 =A0# &quot;UUID=3D&quot; magic is parsed b=
y initrds. =A0Since there&#39;s no initrd, it can&#39;t work here.</div><di=
v>=A0=A0 =A0linux_root_device_thisversion=3D${GRUB_DEVICE}</div><div>=A0=A0=
fi</div><div><br></div>
<div>=A0=A0cat &lt;&lt; EOF</div><div>=A0=A0insmod lvm</div><div>=A0=A0set =
root=3D(system-dom0_0)</div><div>menuentry &quot;Xen ${OS}, linux ${version=
}&quot; {</div><div>=A0=A0 =A0 =A0 =A0multiboot dummy=3Ddummy /boot/xen.gz =
$GRUB_CMDLINE_XEN_DEFAULT</div>
<div>=A0=A0 =A0 =A0 =A0module ${rel_dirname}/${basename} root=3D${linux_roo=
t_device_thisversion} $GRUB_CMDLINE_LINUX_DEFAULT</div><div>EOF</div><div>=
=A0=A0if test -n &quot;${initrd}&quot; ; then</div><div>=A0=A0 =A0cat &lt;&=
lt; EOF</div><div>=A0=A0 =A0 =A0 =A0module ${rel_dirname}/${initrd} ${rel_d=
irname}/${initrd}</div>
<div>EOF</div><div>=A0=A0fi</div><div>=A0=A0cat &lt;&lt; EOF</div><div>}</d=
iv><div>EOF</div><div><br></div><div>=A0=A0list=3D`echo $list | tr &#39; &#=
39; &#39;\n&#39; | grep -vx $linux | tr &#39;\n&#39; &#39; &#39;`</div><div=
>done</div>
<div><br></div></div>

--000e0cd1549e5fb60804870f0c7f--

