Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OFHVR-0007mG-Ag
	for mharc-grub-devel@gnu.org; Thu, 20 May 2010 21:58:33 -0400
Received: from [140.186.70.92] (port=60856 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OFHVN-0007ly-Jk
	for grub-devel@gnu.org; Thu, 20 May 2010 21:58:31 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <bruce.edge@gmail.com>) id 1OFHVL-0003OO-6n
	for grub-devel@gnu.org; Thu, 20 May 2010 21:58:29 -0400
Received: from mail-pz0-f176.google.com ([209.85.222.176]:54324)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <bruce.edge@gmail.com>) id 1OFHVH-0003O7-1k
	for grub-devel@gnu.org; Thu, 20 May 2010 21:58:27 -0400
Received: by pzk6 with SMTP id 6so212865pzk.1
	for <grub-devel@gnu.org>; Thu, 20 May 2010 18:58:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type;
	bh=pMkdfuNGmzgeNAJ4PakVnI9Pzlj0ZBGlpapZbpG1cxU=;
	b=bMx/ideWcmwJI5AVivyuiUsZ1uh/bhQp0rsabIj46M8+zaGioJNsv+b1AzrSvqZmAB
	m9ptkw/AqhGaf2O6iQqxOrMAtTXrHMnFw3VicynFQw8NGusUeInBfLIkRremAdXXP2vP
	RKh8/fmr9+0ek1Cy3XpCNA7vblLKW2ZkyoBzw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=rnwugsItF8/cqrXJFjfXdQqbqXgUoE8VDa/w5Oc80/meLBsMRx4knRSlbIoCPNLaCB
	6BvotTCw+o5GGyBPQb9Ha/a5d2BfooEw5B8zzcu0KTIWOiPMB7LD7Iezoz0e9bmL4TfC
	9fjONqokuBhAX2Gu2iM/wf1gzzOpHxY8WuLyk=
MIME-Version: 1.0
Received: by 10.140.247.5 with SMTP id u5mr682478rvh.62.1274407101744; Thu, 20 
	May 2010 18:58:21 -0700 (PDT)
Received: by 10.140.178.12 with HTTP; Thu, 20 May 2010 18:58:21 -0700 (PDT)
In-Reply-To: <alpine.GSO.2.00.1005201658470.102552@oretfbsg.ybpny>
References: <AANLkTinJBFqnIcHO7YKOMm-bWu0XoTxHlbIIp53AnAaK@mail.gmail.com>
	<alpine.GSO.2.00.1005201644430.102552@oretfbsg.ybpny>
	<AANLkTiltZllVpbQgBY281M0Jwuabl3EFbm23ycASIs5q@mail.gmail.com>
	<alpine.GSO.2.00.1005201658470.102552@oretfbsg.ybpny>
Date: Thu, 20 May 2010 18:58:21 -0700
Message-ID: <AANLkTil6-beDJLfR3nAQKM216vMZkaZiH9NjzAt2UEo0@mail.gmail.com>
From: Bruce Edge <bruce.edge@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=000e0cd106949944cd0487110611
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
X-List-Received-Date: Fri, 21 May 2010 01:58:31 -0000

--000e0cd106949944cd0487110611
Content-Type: text/plain; charset=ISO-8859-1

I actually had the kernel arg=val repeated twice originally, but the
xen-devel guys said to use dummy=dummy.
I thought the repeated kernel was less likely to break things.


-Bruce


On Thu, May 20, 2010 at 4:59 PM, Seth Goldberg <seth.goldberg@oracle.com>wrote:

>
>  But isn't the argument after "multiboot" the multiboot kernel file?
>  Wouldn't GRUB try to load the file called "dummy=dummy"?
>
>
>  --S
>
> Quoting Bruce Edge, who wrote the following on Thu, 20 May 2010:
>
>  There's a bug in certain hypervisor versions where it drops the first
>> parameter. This is the accepted workaround, pass a dummy param as the
>> first
>> entry.
>>
>> -Bruce
>>
>>
>> On Thu, May 20, 2010 at 4:45 PM, Seth Goldberg <seth.goldberg@oracle.com
>> >wrote:
>>
>>
>>>  What is this 'dummy=dummy' on the multiboot line?
>>>
>>>  --S
>>>
>>>
>>> Quoting Bruce Edge, who wrote the following on Thu, 20 May 2010:
>>>
>>>  Hi
>>>
>>>> Apologies in advance if this is already in the works.
>>>>
>>>> I wanted to provide an etc/grub.d rule for generating boot stanzas for
>>>> Xen
>>>> based systems such that it would end up in the upstream grub release.
>>>> If this conforms to the appropriate conventions, could someone possibly
>>>> add
>>>> it ?
>>>>
>>>> It's basically a copy of etc/grub.d/10_linux and adds checks for dom0
>>>> capable kernels. I picked "09_" as I assumed that one would want to
>>>> default
>>>> to the Xen boot entry, but that may be a matter of some debate.
>>>>
>>>> Thanks
>>>>
>>>> -Bruce
>>>>
>>>>
>>>> #!/bin/bash -e
>>>>
>>>>
>>>> #===============================================================================
>>>> #
>>>> #          FILE:  09_xen
>>>> #
>>>> #         USAGE:  update-grub ... with this in /etc/grub.d
>>>> #
>>>> #   DESCRIPTION: Generate grub2 boot stanza for Xen systems
>>>> #                               Xen boot entries are automatically added
>>>> to
>>>> grub.cfg
>>>> #                               The 09-... name prefix puts the Xen boot
>>>> entries before
>>>> #                               the linux kernel entries
>>>> #
>>>> #       OPTIONS:  ---
>>>> #  REQUIREMENTS:  --- grub2, Xen hypervisor
>>>> #          BUGS:  --- probably
>>>> #         NOTES:  --- Copied from 10_linux with a few hacks to make ir
>>>> work
>>>> for Xen.
>>>> #                                       Incorporated suggestions to only
>>>> do
>>>> this for valid dom0 kernels
>>>> #        AUTHOR:  Bruce Edge (BRE), bruce.edge@lsi.com
>>>> #       COMPANY:  LSI
>>>> #       VERSION:  1.0
>>>> #       CREATED:  05/19/2010 02:32:34 PM PDT
>>>> #      REVISION:  ---
>>>>
>>>>
>>>> #===============================================================================
>>>>
>>>> prefix=/usr
>>>> exec_prefix=${prefix}
>>>> libdir=${exec_prefix}/lib
>>>> . ${libdir}/grub/update-grub_lib
>>>>
>>>> if [ "x${GRUB_DISTRIBUTOR}" = "x" ] ; then
>>>>  OS=GNU/Linux
>>>> else
>>>>  OS="${GRUB_DISTRIBUTOR}"
>>>> fi
>>>>
>>>> # Source grub defaults
>>>> . /etc/default/grub
>>>>
>>>> # loop-AES arranges things so that /dev/loop/X can be our root device,
>>>> but
>>>> # the initrds that Linux uses don't like that.
>>>> case ${GRUB_DEVICE} in
>>>>  /dev/loop/*|/dev/loop[0-9])
>>>>  GRUB_DEVICE=`losetup ${GRUB_DEVICE} | sed -e
>>>> "s/^[^(]*(\([^)]\+\)).*/\1/"`
>>>>  ;;
>>>> esac
>>>>
>>>> if [ "x${GRUB_DEVICE_UUID}" = "x" ] || [ "x${GRUB_DISABLE_LINUX_UUID}" =
>>>> "xtrue" ] \
>>>>  || ! test -e "/dev/disk/by-uuid/${GRUB_DEVICE_UUID}" ; then
>>>>  LINUX_ROOT_DEVICE=${GRUB_DEVICE}
>>>> else
>>>>  LINUX_ROOT_DEVICE=UUID=${GRUB_DEVICE_UUID}
>>>> fi
>>>>
>>>> test_gt ()
>>>> {
>>>>  local a=`echo $1 | sed -e
>>>> "s,.*/vmlinu[zx]-,,g;s/[._-]\(pre\|rc\|test\|git\|old\)/~\1/g"`
>>>>  local b=`echo $2 | sed -e
>>>> "s,.*/vmlinu[zx]-,,g;s/[._-]\(pre\|rc\|test\|git\|old\)/~\1/g"`
>>>>  if [ "x$b" = "x" ] ; then
>>>>  return 0
>>>>  fi
>>>>  dpkg --compare-versions "$a" gt "$b"
>>>>  return $?
>>>> }
>>>>
>>>> find_latest ()
>>>> {
>>>>  local a=""
>>>>  for i in $@ ; do
>>>>  if test_gt "$i" "$a" ; then
>>>>    a="$i"
>>>>  fi
>>>>  done
>>>>  echo "$a"
>>>> }
>>>>
>>>> list=`for i in /boot/vmlinu[xz]-* /vmlinu[xz]-* ; do
>>>>      if grub_file_is_not_garbage "$i" && grep -q 'DOM0=y'
>>>> ${i/vmlinu[xz]/config} ; then echo -n "$i " ; fi
>>>>    done`
>>>>
>>>> while [ "x$list" != "x" ] ; do
>>>>  linux=`find_latest $list`
>>>>  echo "Found linux image: $linux" >&2
>>>>  basename=`basename $linux`
>>>>  dirname=`dirname $linux`
>>>>  rel_dirname=`make_system_path_relative_to_its_root $dirname`
>>>>  version=`echo $basename | sed -e "s,^[^0-9]*-,,g"`
>>>>  alt_version=`echo $version | sed -e "s,\.old$,,g"`
>>>>  linux_root_device_thisversion="${LINUX_ROOT_DEVICE}"
>>>>
>>>>  initrd=
>>>>  for i in "initrd.img-${version}" "initrd-${version}.img" \
>>>>         "initrd.img-${alt_version}" "initrd-${alt_version}.img"; do
>>>>  if test -e "${dirname}/${i}" ; then
>>>>    initrd="$i"
>>>>    break
>>>>  fi
>>>>  done
>>>>  if test -n "${initrd}" ; then
>>>>  echo "Found initrd image: ${dirname}/${initrd}" >&2
>>>>  else
>>>>  # "UUID=" magic is parsed by initrds.  Since there's no initrd, it
>>>> can't
>>>> work here.
>>>>  linux_root_device_thisversion=${GRUB_DEVICE}
>>>>  fi
>>>>
>>>>  cat << EOF
>>>>  insmod lvm
>>>>  set root=(system-dom0_0)
>>>> menuentry "Xen ${OS}, linux ${version}" {
>>>>      multiboot dummy=dummy /boot/xen.gz $GRUB_CMDLINE_XEN_DEFAULT
>>>>      module ${rel_dirname}/${basename}
>>>> root=${linux_root_device_thisversion} $GRUB_CMDLINE_LINUX_DEFAULT
>>>> EOF
>>>>  if test -n "${initrd}" ; then
>>>>  cat << EOF
>>>>      module ${rel_dirname}/${initrd} ${rel_dirname}/${initrd}
>>>> EOF
>>>>  fi
>>>>  cat << EOF
>>>> }
>>>> EOF
>>>>
>>>>  list=`echo $list | tr ' ' '\n' | grep -vx $linux | tr '\n' ' '`
>>>> done
>>>>
>>>>
>>>>  _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>>
>>>
>>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

--000e0cd106949944cd0487110611
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

I actually had the kernel arg=3Dval repeated twice originally, but the xen-=
devel guys said to use dummy=3Ddummy.<div>I thought the repeated kernel was=
 less likely to break things.<br><div><br></div><div><br clear=3D"all">-Bru=
ce<br>

<br><br><div class=3D"gmail_quote">On Thu, May 20, 2010 at 4:59 PM, Seth Go=
ldberg <span dir=3D"ltr">&lt;<a href=3D"mailto:seth.goldberg@oracle.com">se=
th.goldberg@oracle.com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_=
quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1=
ex;">
<br>
=A0But isn&#39;t the argument after &quot;multiboot&quot; the multiboot ker=
nel file? =A0Wouldn&#39;t GRUB try to load the file called &quot;dummy=3Ddu=
mmy&quot;?<div><div></div><div class=3D"h5"><br>
<br>
=A0--S<br>
<br>
Quoting Bruce Edge, who wrote the following on Thu, 20 May 2010:<br>
<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
There&#39;s a bug in certain hypervisor versions where it drops the first<b=
r>
parameter. This is the accepted workaround, pass a dummy param as the first=
<br>
entry.<br>
<br>
-Bruce<br>
<br>
<br>
On Thu, May 20, 2010 at 4:45 PM, Seth Goldberg &lt;<a href=3D"mailto:seth.g=
oldberg@oracle.com" target=3D"_blank">seth.goldberg@oracle.com</a>&gt;wrote=
:<br>
<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
<br>
=A0What is this &#39;dummy=3Ddummy&#39; on the multiboot line?<br>
<br>
=A0--S<br>
<br>
<br>
Quoting Bruce Edge, who wrote the following on Thu, 20 May 2010:<br>
<br>
=A0Hi<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
Apologies in advance if this is already in the works.<br>
<br>
I wanted to provide an etc/grub.d rule for generating boot stanzas for Xen<=
br>
based systems such that it would end up in the upstream grub release.<br>
If this conforms to the appropriate conventions, could someone possibly<br>
add<br>
it ?<br>
<br>
It&#39;s basically a copy of etc/grub.d/10_linux and adds checks for dom0<b=
r>
capable kernels. I picked &quot;09_&quot; as I assumed that one would want =
to<br>
default<br>
to the Xen boot entry, but that may be a matter of some debate.<br>
<br>
Thanks<br>
<br>
-Bruce<br>
<br>
<br>
#!/bin/bash -e<br>
<br>
#=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D<br>
#<br>
# =A0 =A0 =A0 =A0 =A0FILE: =A009_xen<br>
#<br>
# =A0 =A0 =A0 =A0 USAGE: =A0update-grub ... with this in /etc/grub.d<br>
#<br>
# =A0 DESCRIPTION: Generate grub2 boot stanza for Xen systems<br>
# =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 Xen boot entr=
ies are automatically added<br>
to<br>
grub.cfg<br>
# =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 The 09-... na=
me prefix puts the Xen boot<br>
entries before<br>
# =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 the linux ker=
nel entries<br>
#<br>
# =A0 =A0 =A0 OPTIONS: =A0---<br>
# =A0REQUIREMENTS: =A0--- grub2, Xen hypervisor<br>
# =A0 =A0 =A0 =A0 =A0BUGS: =A0--- probably<br>
# =A0 =A0 =A0 =A0 NOTES: =A0--- Copied from 10_linux with a few hacks to ma=
ke ir<br>
work<br>
for Xen.<br>
# =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 Incorporated suggestions to only<br>
do<br>
this for valid dom0 kernels<br>
# =A0 =A0 =A0 =A0AUTHOR: =A0Bruce Edge (BRE), <a href=3D"mailto:bruce.edge@=
lsi.com" target=3D"_blank">bruce.edge@lsi.com</a><br>
# =A0 =A0 =A0 COMPANY: =A0LSI<br>
# =A0 =A0 =A0 VERSION: =A01.0<br>
# =A0 =A0 =A0 CREATED: =A005/19/2010 02:32:34 PM PDT<br>
# =A0 =A0 =A0REVISION: =A0---<br>
<br>
#=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D<br>
<br>
prefix=3D/usr<br>
exec_prefix=3D${prefix}<br>
libdir=3D${exec_prefix}/lib<br>
. ${libdir}/grub/update-grub_lib<br>
<br>
if [ &quot;x${GRUB_DISTRIBUTOR}&quot; =3D &quot;x&quot; ] ; then<br>
=A0OS=3DGNU/Linux<br>
else<br>
=A0OS=3D&quot;${GRUB_DISTRIBUTOR}&quot;<br>
fi<br>
<br>
# Source grub defaults<br>
. /etc/default/grub<br>
<br>
# loop-AES arranges things so that /dev/loop/X can be our root device, but<=
br>
# the initrds that Linux uses don&#39;t like that.<br>
case ${GRUB_DEVICE} in<br>
=A0/dev/loop/*|/dev/loop[0-9])<br>
 =A0GRUB_DEVICE=3D`losetup ${GRUB_DEVICE} | sed -e<br>
&quot;s/^[^(]*(\([^)]\+\)).*/\1/&quot;`<br>
=A0;;<br>
esac<br>
<br>
if [ &quot;x${GRUB_DEVICE_UUID}&quot; =3D &quot;x&quot; ] || [ &quot;x${GRU=
B_DISABLE_LINUX_UUID}&quot; =3D<br>
&quot;xtrue&quot; ] \<br>
 =A0|| ! test -e &quot;/dev/disk/by-uuid/${GRUB_DEVICE_UUID}&quot; ; then<b=
r>
=A0LINUX_ROOT_DEVICE=3D${GRUB_DEVICE}<br>
else<br>
=A0LINUX_ROOT_DEVICE=3DUUID=3D${GRUB_DEVICE_UUID}<br>
fi<br>
<br>
test_gt ()<br>
{<br>
=A0local a=3D`echo $1 | sed -e<br>
&quot;s,.*/vmlinu[zx]-,,g;s/[._-]\(pre\|rc\|test\|git\|old\)/~\1/g&quot;`<b=
r>
=A0local b=3D`echo $2 | sed -e<br>
&quot;s,.*/vmlinu[zx]-,,g;s/[._-]\(pre\|rc\|test\|git\|old\)/~\1/g&quot;`<b=
r>
=A0if [ &quot;x$b&quot; =3D &quot;x&quot; ] ; then<br>
 =A0return 0<br>
=A0fi<br>
=A0dpkg --compare-versions &quot;$a&quot; gt &quot;$b&quot;<br>
=A0return $?<br>
}<br>
<br>
find_latest ()<br>
{<br>
=A0local a=3D&quot;&quot;<br>
=A0for i in $@ ; do<br>
 =A0if test_gt &quot;$i&quot; &quot;$a&quot; ; then<br>
 =A0 =A0a=3D&quot;$i&quot;<br>
 =A0fi<br>
=A0done<br>
=A0echo &quot;$a&quot;<br>
}<br>
<br>
list=3D`for i in /boot/vmlinu[xz]-* /vmlinu[xz]-* ; do<br>
 =A0 =A0 =A0if grub_file_is_not_garbage &quot;$i&quot; &amp;&amp; grep -q &=
#39;DOM0=3Dy&#39;<br>
${i/vmlinu[xz]/config} ; then echo -n &quot;$i &quot; ; fi<br>
 =A0 =A0done`<br>
<br>
while [ &quot;x$list&quot; !=3D &quot;x&quot; ] ; do<br>
=A0linux=3D`find_latest $list`<br>
=A0echo &quot;Found linux image: $linux&quot; &gt;&amp;2<br>
=A0basename=3D`basename $linux`<br>
=A0dirname=3D`dirname $linux`<br>
=A0rel_dirname=3D`make_system_path_relative_to_its_root $dirname`<br>
=A0version=3D`echo $basename | sed -e &quot;s,^[^0-9]*-,,g&quot;`<br>
=A0alt_version=3D`echo $version | sed -e &quot;s,\.old$,,g&quot;`<br>
=A0linux_root_device_thisversion=3D&quot;${LINUX_ROOT_DEVICE}&quot;<br>
<br>
=A0initrd=3D<br>
=A0for i in &quot;initrd.img-${version}&quot; &quot;initrd-${version}.img&q=
uot; \<br>
 =A0 =A0 =A0 =A0 &quot;initrd.img-${alt_version}&quot; &quot;initrd-${alt_v=
ersion}.img&quot;; do<br>
 =A0if test -e &quot;${dirname}/${i}&quot; ; then<br>
 =A0 =A0initrd=3D&quot;$i&quot;<br>
 =A0 =A0break<br>
 =A0fi<br>
=A0done<br>
=A0if test -n &quot;${initrd}&quot; ; then<br>
 =A0echo &quot;Found initrd image: ${dirname}/${initrd}&quot; &gt;&amp;2<br=
>
=A0else<br>
 =A0# &quot;UUID=3D&quot; magic is parsed by initrds. =A0Since there&#39;s =
no initrd, it can&#39;t<br>
work here.<br>
 =A0linux_root_device_thisversion=3D${GRUB_DEVICE}<br>
=A0fi<br>
<br>
=A0cat &lt;&lt; EOF<br>
=A0insmod lvm<br>
=A0set root=3D(system-dom0_0)<br>
menuentry &quot;Xen ${OS}, linux ${version}&quot; {<br>
 =A0 =A0 =A0multiboot dummy=3Ddummy /boot/xen.gz $GRUB_CMDLINE_XEN_DEFAULT<=
br>
 =A0 =A0 =A0module ${rel_dirname}/${basename}<br>
root=3D${linux_root_device_thisversion} $GRUB_CMDLINE_LINUX_DEFAULT<br>
EOF<br>
=A0if test -n &quot;${initrd}&quot; ; then<br>
 =A0cat &lt;&lt; EOF<br>
 =A0 =A0 =A0module ${rel_dirname}/${initrd} ${rel_dirname}/${initrd}<br>
EOF<br>
=A0fi<br>
=A0cat &lt;&lt; EOF<br>
}<br>
EOF<br>
<br>
=A0list=3D`echo $list | tr &#39; &#39; &#39;\n&#39; | grep -vx $linux | tr =
&#39;\n&#39; &#39; &#39;`<br>
done<br>
<br>
<br>
</blockquote>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br>
</blockquote>
<br>
</blockquote>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br></div></div>

--000e0cd106949944cd0487110611--

