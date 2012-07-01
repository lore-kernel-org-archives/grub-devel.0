Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SlMeZ-0000ZY-SW
	for mharc-grub-devel@gnu.org; Sun, 01 Jul 2012 12:05:39 -0400
Received: from eggs.gnu.org ([208.118.235.92]:48515)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <brmj.page@gmail.com>) id 1SlMeX-0000ZD-7I
	for grub-devel@gnu.org; Sun, 01 Jul 2012 12:05:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <brmj.page@gmail.com>) id 1SlMeV-0000M2-Ej
	for grub-devel@gnu.org; Sun, 01 Jul 2012 12:05:36 -0400
Received: from mail-pb0-f41.google.com ([209.85.160.41]:39298)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <brmj.page@gmail.com>) id 1SlMeV-0000LA-39
	for grub-devel@gnu.org; Sun, 01 Jul 2012 12:05:35 -0400
Received: by pbbrp2 with SMTP id rp2so7277772pbb.0
	for <grub-devel@gnu.org>; Sun, 01 Jul 2012 09:05:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:from:date:message-id:subject:to:content-type;
	bh=ANqnn2Er8uNHLZcHHlT88diZKCRp+qcr19lzxCvi8+A=;
	b=NNTuuEotd4yy1BdxrT3oxvSYnvsUohdz0JW0iQcTc1vf8HFYK20imoCLvF0ckzxHS1
	e3miMNx2bfs+WnL+vbfwapVH4b/VFlPqD9P3rKW9iH5xcw1S46DBAq27rFtgMEDBR7eU
	g+RDKZsumYg+DPvPMg/FKt+RRhCyZOrG8q4l0Epp2T/B5Ex+ROJxzL5+m1kHlKA7YG6s
	K+vOa97fd80kcFuyKiJxlVPZd9e/6p3dA1wOGvPoQvFuj8SOoZfQMjC/wgQ0NybWKNtg
	wy9+0zD6vUeDOnWK3wCBU6PkMw+Qsjtw8ozbfYzVhf4FuQA4SaLBrpGj25oc2T8Bwbki
	HZ5w==
Received: by 10.68.138.195 with SMTP id qs3mr23236235pbb.15.1341158731868;
	Sun, 01 Jul 2012 09:05:31 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.143.66.18 with HTTP; Sun, 1 Jul 2012 09:05:10 -0700 (PDT)
From: John Page <brmj.page@gmail.com>
Date: Sun, 1 Jul 2012 18:05:10 +0200
Message-ID: <CAFSmZZW5MuMUZeBL5jfAR2jEEP1Z6TiYqAQRx1Y_KLC3QMdCNA@mail.gmail.com>
Subject: Re: Managing multiple linux installations on one box
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=047d7b15a58bcce83904c3c6d9a8
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.160.41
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
X-List-Received-Date: Sun, 01 Jul 2012 16:05:38 -0000

--047d7b15a58bcce83904c3c6d9a8
Content-Type: text/plain; charset=ISO-8859-1

I have always found the grub2 policy of listing all the installed kernels
of other linux installations to be messy and rather impolite.
Why should I have to boot into Debian to update the grub menu every time I
upgrade the kernel in Ubuntu? That's just a waste of time.

So I editied /etc/grub.d/30_os-prober like this:
    linux)
      LINUXPROBED="`linux-boot-prober ${DEVICE} 2> /dev/null | tr ' ' '^' |
paste -s -d ' '`"
      prepare_boot_cache=

      OBOOT=
      for LINUX in ${LINUXPROBED} ; do
        LROOT="`echo ${LINUX} | cut -d ':' -f 1`"
        LBOOT="`echo ${LINUX} | cut -d ':' -f 2`"
        LLABEL="`echo ${LINUX} | cut -d ':' -f 3 | tr '^' ' '`"
        LKERNEL="`echo ${LINUX} | cut -d ':' -f 4`"
        LINITRD="`echo ${LINUX} | cut -d ':' -f 5`"
        LPARAMS="`echo ${LINUX} | cut -d ':' -f 6- | tr '^' ' '`"

        if [ "x${OBOOT}" = "x${LBOOT}" ]; then
          continue
        fi
        OBOOT="${LBOOT}"

        if [ -z "${LLABEL}" ] ; then
          LLABEL="${LONGNAME}"
        fi

    if [ "${LROOT}" != "${LBOOT}" ]; then
      LKERNEL="${LKERNEL#/boot}"
      LINITRD="${LINITRD#/boot}"
    fi

    if [ -z "${prepare_boot_cache}" ]; then
      prepare_boot_cache="$(prepare_grub_to_access_device ${LBOOT} | sed -e
"s/^/\t/")"
      [ "${prepare_boot_cache}" ] || continue
    fi
    found_other_os=1
        cat << EOF
menuentry "${LLABEL} (on ${DEVICE})" --class gnu-linux --class gnu --class
os {
EOF
    save_default_entry | sed -e "s/^/\t/"
    printf '%s\n' "${prepare_boot_cache}"

        cat << EOF
        if [ -f /boot/grub/grub.cfg ]; then
          configfile /boot/grub/grub.cfg
        elif [ -f /grub/grub.cfg ]; then
          configfile /grub/grub.cfg
        elif [ -f /boot/grub2/grub.cfg ]; then
          configfile /boot/grub2/grub.cfg
        elif [ -f /grub2/grub.cfg ]; then
          configfile /grub2/grub.cfg
        elif [ -f /boot/grub/menu.lst ]; then
          legacy_configfile /boot/grub/menu.lst
        elif [ -f /grub/menu.lst ]; then
          legacy_configfile /grub/menu.lst
        fi
EOF
#    cat <<  EOF
#    linux ${LKERNEL} ${LPARAMS}
#EOF
#        if [ -n "${LINITRD}" ] ; then
#          cat << EOF
#    initrd ${LINITRD}
#EOF
#        fi
        cat << EOF
}
EOF
      done
    ;;

--047d7b15a58bcce83904c3c6d9a8
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<span style=3D"font-family:arial,sans-serif;font-size:13px;background-color=
:rgb(255,255,255)">I have always found the grub2 policy of listing all the =
installed kernels of other linux installations to be messy and rather impol=
ite.</span><br style=3D"font-family:arial,sans-serif;font-size:13px;backgro=
und-color:rgb(255,255,255)">

<span style=3D"font-family:arial,sans-serif;font-size:13px;background-color=
:rgb(255,255,255)">Why should I have to boot into Debian to update the grub=
 menu every time I upgrade the kernel in Ubuntu? That&#39;s just a waste of=
 time.</span><div style=3D"font-family:arial,sans-serif;font-size:13px;back=
ground-color:rgb(255,255,255)">

<br></div><div style=3D"font-family:arial,sans-serif;font-size:13px;backgro=
und-color:rgb(255,255,255)">So I editied /etc/grub.d/30_os-prober like this=
:<br><span style=3D"font-family:&#39;courier new&#39;,monospace">=A0=A0=A0 =
linux)</span><br style=3D"font-family:&#39;courier new&#39;,monospace">

<span style=3D"font-family:&#39;courier new&#39;,monospace">=A0=A0=A0=A0=A0=
 LINUXPROBED=3D&quot;`linux-boot-prober ${DEVICE} 2&gt; /dev/null | tr &#39=
; &#39; &#39;^&#39; | paste -s -d &#39; &#39;`&quot;</span><br style=3D"fon=
t-family:&#39;courier new&#39;,monospace">

<span style=3D"font-family:&#39;courier new&#39;,monospace">=A0=A0=A0=A0=A0=
 prepare_boot_cache=3D</span><br style=3D"font-family:&#39;courier new&#39;=
,monospace"><br style=3D"font-family:&#39;courier new&#39;,monospace"><span=
 style=3D"background-color:rgb(153,255,153);font-family:&#39;courier new&#3=
9;,monospace">=A0=A0=A0=A0=A0 OBOOT=3D</span><br style=3D"font-family:&#39;=
courier new&#39;,monospace;background-color:rgb(255,0,0)">

<span style=3D"font-family:&#39;courier new&#39;,monospace">=A0=A0=A0=A0=A0=
 for LINUX in ${LINUXPROBED} ; do</span><br style=3D"font-family:&#39;couri=
er new&#39;,monospace"><span style=3D"font-family:&#39;courier new&#39;,mon=
ospace">=A0=A0=A0=A0=A0=A0=A0 LROOT=3D&quot;`echo ${LINUX} | cut -d &#39;:&=
#39; -f 1`&quot;</span><br style=3D"font-family:&#39;courier new&#39;,monos=
pace">

<span style=3D"font-family:&#39;courier new&#39;,monospace">=A0=A0=A0=A0=A0=
=A0=A0 LBOOT=3D&quot;`echo ${LINUX} | cut -d &#39;:&#39; -f 2`&quot;</span>=
<br style=3D"font-family:&#39;courier new&#39;,monospace"><span style=3D"fo=
nt-family:&#39;courier new&#39;,monospace">=A0=A0=A0=A0=A0=A0=A0 LLABEL=3D&=
quot;`echo ${LINUX} | cut -d &#39;:&#39; -f 3 | tr &#39;^&#39; &#39; &#39;`=
&quot;</span><br style=3D"font-family:&#39;courier new&#39;,monospace">

<span style=3D"font-family:&#39;courier new&#39;,monospace">=A0=A0=A0=A0=A0=
=A0=A0 LKERNEL=3D&quot;`echo ${LINUX} | cut -d &#39;:&#39; -f 4`&quot;</spa=
n><br style=3D"font-family:&#39;courier new&#39;,monospace"><span style=3D"=
font-family:&#39;courier new&#39;,monospace">=A0=A0=A0=A0=A0=A0=A0 LINITRD=
=3D&quot;`echo ${LINUX} | cut -d &#39;:&#39; -f 5`&quot;</span><br style=3D=
"font-family:&#39;courier new&#39;,monospace">

<span style=3D"font-family:&#39;courier new&#39;,monospace">=A0=A0=A0=A0=A0=
=A0=A0 LPARAMS=3D&quot;`echo ${LINUX} | cut -d &#39;:&#39; -f 6- | tr &#39;=
^&#39; &#39; &#39;`&quot;</span><br style=3D"font-family:&#39;courier new&#=
39;,monospace">
<br style=3D"font-family:&#39;courier new&#39;,monospace">
<span style=3D"font-family:&#39;courier new&#39;,monospace;background-color=
:rgb(153,255,153)">=A0=A0=A0=A0=A0=A0=A0 if [ &quot;x${OBOOT}&quot; =3D &qu=
ot;x${LBOOT}&quot; ]; then</span><br style=3D"font-family:&#39;courier new&=
#39;,monospace;background-color:rgb(153,255,153)">

<span style=3D"font-family:&#39;courier new&#39;,monospace;background-color=
:rgb(153,255,153)">=A0=A0=A0=A0=A0=A0=A0=A0=A0 continue</span><br style=3D"=
font-family:&#39;courier new&#39;,monospace;background-color:rgb(153,255,15=
3)"><span style=3D"font-family:&#39;courier new&#39;,monospace;background-c=
olor:rgb(153,255,153)">=A0=A0=A0=A0=A0=A0=A0 fi</span><br style=3D"font-fam=
ily:&#39;courier new&#39;,monospace;background-color:rgb(153,255,153)">

<span style=3D"font-family:&#39;courier new&#39;,monospace;background-color=
:rgb(153,255,153)">=A0=A0=A0=A0=A0=A0=A0 OBOOT=3D&quot;${LBOOT}&quot;</span=
><br style=3D"font-family:&#39;courier new&#39;,monospace;background-color:=
rgb(153,255,153)">

<br style=3D"font-family:&#39;courier new&#39;,monospace"><span style=3D"fo=
nt-family:&#39;courier new&#39;,monospace">=A0=A0=A0=A0=A0=A0=A0 if [ -z &q=
uot;${LLABEL}&quot; ] ; then</span><br style=3D"font-family:&#39;courier ne=
w&#39;,monospace">

<span style=3D"font-family:&#39;courier new&#39;,monospace">=A0=A0=A0=A0=A0=
=A0=A0=A0=A0 LLABEL=3D&quot;${LONGNAME}&quot;</span><br style=3D"font-famil=
y:&#39;courier new&#39;,monospace"><span style=3D"font-family:&#39;courier =
new&#39;,monospace">=A0=A0=A0=A0=A0=A0=A0 fi</span><br style=3D"font-family=
:&#39;courier new&#39;,monospace">

<br style=3D"font-family:&#39;courier new&#39;,monospace"><span style=3D"fo=
nt-family:&#39;courier new&#39;,monospace">=A0=A0=A0 if [ &quot;${LROOT}&qu=
ot; !=3D &quot;${LBOOT}&quot; ]; then</span><br style=3D"font-family:&#39;c=
ourier new&#39;,monospace">

<span style=3D"font-family:&#39;courier new&#39;,monospace">=A0=A0=A0 =A0 L=
KERNEL=3D&quot;${LKERNEL#/boot}&quot;</span><br style=3D"font-family:&#39;c=
ourier new&#39;,monospace"><span style=3D"font-family:&#39;courier new&#39;=
,monospace">=A0=A0=A0 =A0 LINITRD=3D&quot;${LINITRD#/boot}&quot;</span><br =
style=3D"font-family:&#39;courier new&#39;,monospace">

<span style=3D"font-family:&#39;courier new&#39;,monospace">=A0=A0=A0 fi</s=
pan><br style=3D"font-family:&#39;courier new&#39;,monospace"><br style=3D"=
font-family:&#39;courier new&#39;,monospace"><span style=3D"font-family:&#3=
9;courier new&#39;,monospace">=A0=A0=A0 if [ -z &quot;${prepare_boot_cache}=
&quot; ]; then</span><br style=3D"font-family:&#39;courier new&#39;,monospa=
ce">

<span style=3D"font-family:&#39;courier new&#39;,monospace">=A0=A0=A0 =A0 p=
repare_boot_cache=3D&quot;$(prepare_grub_to_access_device ${LBOOT} | sed -e=
 &quot;s/^/\t/&quot;)&quot;</span><br style=3D"font-family:&#39;courier new=
&#39;,monospace">

<span style=3D"font-family:&#39;courier new&#39;,monospace">=A0=A0=A0 =A0 [=
 &quot;${prepare_boot_cache}&quot; ] || continue</span><br style=3D"font-fa=
mily:&#39;courier new&#39;,monospace"><span style=3D"font-family:&#39;couri=
er new&#39;,monospace">=A0=A0=A0 fi</span><br style=3D"font-family:&#39;cou=
rier new&#39;,monospace">

<span style=3D"font-family:&#39;courier new&#39;,monospace">=A0=A0=A0 found=
_other_os=3D1</span><br style=3D"font-family:&#39;courier new&#39;,monospac=
e"><span style=3D"font-family:&#39;courier new&#39;,monospace">=A0=A0=A0=A0=
=A0=A0=A0 cat &lt;&lt; EOF</span><br style=3D"font-family:&#39;courier new&=
#39;,monospace">

<span style=3D"font-family:&#39;courier new&#39;,monospace">menuentry &quot=
;${LLABEL} (on ${DEVICE})&quot; --class gnu-linux --class gnu --class os {<=
/span><br style=3D"font-family:&#39;courier new&#39;,monospace"><span style=
=3D"font-family:&#39;courier new&#39;,monospace">EOF</span><br style=3D"fon=
t-family:&#39;courier new&#39;,monospace">

<span style=3D"font-family:&#39;courier new&#39;,monospace">=A0=A0=A0 save_=
default_entry | sed -e &quot;s/^/\t/&quot;</span><br style=3D"font-family:&=
#39;courier new&#39;,monospace"><span style=3D"font-family:&#39;courier new=
&#39;,monospace">=A0=A0=A0 printf &#39;%s\n&#39; &quot;${prepare_boot_cache=
}&quot;</span><br style=3D"font-family:&#39;courier new&#39;,monospace">

<br style=3D"font-family:&#39;courier new&#39;,monospace"><span style=3D"fo=
nt-family:&#39;courier new&#39;,monospace;background-color:rgb(153,255,153)=
">=A0=A0=A0=A0=A0=A0=A0 cat &lt;&lt; EOF</span><br style=3D"font-family:&#3=
9;courier new&#39;,monospace;background-color:rgb(153,255,153)">

<span style=3D"font-family:&#39;courier new&#39;,monospace;background-color=
:rgb(153,255,153)">=A0=A0=A0=A0=A0=A0=A0 if [ -f /boot/grub/grub.cfg ]; the=
n</span><br style=3D"font-family:&#39;courier new&#39;,monospace;background=
-color:rgb(153,255,153)">

<span style=3D"font-family:&#39;courier new&#39;,monospace;background-color=
:rgb(153,255,153)">=A0=A0=A0=A0=A0=A0=A0=A0=A0 configfile /boot/grub/grub.c=
fg</span><br style=3D"font-family:&#39;courier new&#39;,monospace;backgroun=
d-color:rgb(153,255,153)">

<span style=3D"font-family:&#39;courier new&#39;,monospace;background-color=
:rgb(153,255,153)">=A0=A0=A0=A0=A0=A0=A0 elif [ -f /grub/grub.cfg ]; then</=
span><br style=3D"font-family:&#39;courier new&#39;,monospace;background-co=
lor:rgb(153,255,153)">

<span style=3D"font-family:&#39;courier new&#39;,monospace;background-color=
:rgb(153,255,153)">=A0=A0=A0=A0=A0=A0=A0=A0=A0 configfile /grub/grub.cfg</s=
pan><br style=3D"font-family:&#39;courier new&#39;,monospace;background-col=
or:rgb(153,255,153)">

<span style=3D"font-family:&#39;courier new&#39;,monospace;background-color=
:rgb(153,255,153)">=A0=A0=A0=A0=A0=A0=A0 elif [ -f /boot/grub2/grub.cfg ]; =
then</span><br style=3D"font-family:&#39;courier new&#39;,monospace;backgro=
und-color:rgb(153,255,153)">

<span style=3D"font-family:&#39;courier new&#39;,monospace;background-color=
:rgb(153,255,153)">=A0=A0=A0=A0=A0=A0=A0=A0=A0 configfile /boot/grub2/grub.=
cfg</span><br style=3D"font-family:&#39;courier new&#39;,monospace;backgrou=
nd-color:rgb(153,255,153)">

<span style=3D"font-family:&#39;courier new&#39;,monospace;background-color=
:rgb(153,255,153)">=A0=A0=A0=A0=A0=A0=A0 elif [ -f /grub2/grub.cfg ]; then<=
/span><br style=3D"font-family:&#39;courier new&#39;,monospace;background-c=
olor:rgb(153,255,153)">

<span style=3D"font-family:&#39;courier new&#39;,monospace;background-color=
:rgb(153,255,153)">=A0=A0=A0=A0=A0=A0=A0=A0=A0 configfile /grub2/grub.cfg</=
span><br style=3D"font-family:&#39;courier new&#39;,monospace;background-co=
lor:rgb(153,255,153)">

<span style=3D"font-family:&#39;courier new&#39;,monospace;background-color=
:rgb(153,255,153)">=A0=A0=A0=A0=A0=A0=A0 elif [ -f /boot/grub/menu.lst ]; t=
hen</span><br style=3D"font-family:&#39;courier new&#39;,monospace;backgrou=
nd-color:rgb(153,255,153)">

<span style=3D"font-family:&#39;courier new&#39;,monospace;background-color=
:rgb(153,255,153)">=A0=A0=A0=A0=A0=A0=A0=A0=A0 legacy_configfile /boot/grub=
/menu.lst</span><br style=3D"font-family:&#39;courier new&#39;,monospace;ba=
ckground-color:rgb(153,255,153)">

<span style=3D"font-family:&#39;courier new&#39;,monospace;background-color=
:rgb(153,255,153)">=A0=A0=A0=A0=A0=A0=A0 elif [ -f /grub/menu.lst ]; then</=
span><br style=3D"font-family:&#39;courier new&#39;,monospace;background-co=
lor:rgb(153,255,153)">

<span style=3D"font-family:&#39;courier new&#39;,monospace;background-color=
:rgb(153,255,153)">=A0=A0=A0=A0=A0=A0=A0=A0=A0 legacy_configfile /grub/menu=
.lst</span><br style=3D"font-family:&#39;courier new&#39;,monospace;backgro=
und-color:rgb(153,255,153)">

<span style=3D"font-family:&#39;courier new&#39;,monospace;background-color=
:rgb(153,255,153)">=A0=A0=A0=A0=A0=A0=A0 fi</span><br style=3D"font-family:=
&#39;courier new&#39;,monospace;background-color:rgb(153,255,153)"><span st=
yle=3D"font-family:&#39;courier new&#39;,monospace;background-color:rgb(153=
,255,153)">EOF</span><br style=3D"font-family:&#39;courier new&#39;,monospa=
ce;background-color:rgb(153,255,153)">

<span style=3D"font-family:&#39;courier new&#39;,monospace;background-color=
:rgb(255,102,102)">#=A0=A0=A0 cat &lt;&lt;=A0 EOF</span><br style=3D"font-f=
amily:&#39;courier new&#39;,monospace;background-color:rgb(255,102,102)"><s=
pan style=3D"font-family:&#39;courier new&#39;,monospace;background-color:r=
gb(255,102,102)">#=A0=A0=A0 linux ${LKERNEL} ${LPARAMS}</span><br style=3D"=
font-family:&#39;courier new&#39;,monospace;background-color:rgb(255,102,10=
2)">

<span style=3D"font-family:&#39;courier new&#39;,monospace;background-color=
:rgb(255,102,102)">#EOF</span><br style=3D"font-family:&#39;courier new&#39=
;,monospace;background-color:rgb(255,102,102)"><span style=3D"font-family:&=
#39;courier new&#39;,monospace;background-color:rgb(255,102,102)">#=A0=A0=
=A0=A0=A0=A0=A0 if [ -n &quot;${LINITRD}&quot; ] ; then</span><br style=3D"=
font-family:&#39;courier new&#39;,monospace;background-color:rgb(255,102,10=
2)">

<span style=3D"font-family:&#39;courier new&#39;,monospace;background-color=
:rgb(255,102,102)">#=A0=A0=A0=A0=A0=A0=A0=A0=A0 cat &lt;&lt; EOF</span><br =
style=3D"font-family:&#39;courier new&#39;,monospace;background-color:rgb(2=
55,102,102)"><span style=3D"font-family:&#39;courier new&#39;,monospace;bac=
kground-color:rgb(255,102,102)">#=A0=A0=A0 initrd ${LINITRD}</span><br styl=
e=3D"font-family:&#39;courier new&#39;,monospace;background-color:rgb(255,1=
02,102)">

<span style=3D"font-family:&#39;courier new&#39;,monospace;background-color=
:rgb(255,102,102)">#EOF</span><br style=3D"font-family:&#39;courier new&#39=
;,monospace;background-color:rgb(255,102,102)"><span style=3D"font-family:&=
#39;courier new&#39;,monospace;background-color:rgb(255,102,102)">#=A0=A0=
=A0=A0=A0=A0=A0 fi</span><br style=3D"font-family:&#39;courier new&#39;,mon=
ospace;background-color:rgb(255,102,102)">

<span style=3D"font-family:&#39;courier new&#39;,monospace">=A0=A0=A0=A0=A0=
=A0=A0 cat &lt;&lt; EOF</span><br style=3D"font-family:&#39;courier new&#39=
;,monospace"><span style=3D"font-family:&#39;courier new&#39;,monospace">}<=
/span><br style=3D"font-family:&#39;courier new&#39;,monospace">

<span style=3D"font-family:&#39;courier new&#39;,monospace">EOF</span><br s=
tyle=3D"font-family:&#39;courier new&#39;,monospace"><span style=3D"font-fa=
mily:&#39;courier new&#39;,monospace">=A0=A0=A0=A0=A0 done</span><br style=
=3D"font-family:&#39;courier new&#39;,monospace">

<span style=3D"font-family:&#39;courier new&#39;,monospace">=A0=A0=A0 ;;</s=
pan></div>

--047d7b15a58bcce83904c3c6d9a8--

