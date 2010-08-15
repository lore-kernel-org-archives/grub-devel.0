Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Okawq-0006O6-5D
	for mharc-grub-devel@gnu.org; Sun, 15 Aug 2010 07:00:16 -0400
Received: from [140.186.70.92] (port=60748 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Okawn-0006Nn-FP
	for Grub-devel@gnu.org; Sun, 15 Aug 2010 07:00:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <famcool@gmail.com>) id 1Okawm-0006Q8-6M
	for Grub-devel@gnu.org; Sun, 15 Aug 2010 07:00:13 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:37239)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <famcool@gmail.com>) id 1Okawm-0006Py-2B
	for Grub-devel@gnu.org; Sun, 15 Aug 2010 07:00:12 -0400
Received: by wyg36 with SMTP id 36so5035667wyg.0
	for <Grub-devel@gnu.org>; Sun, 15 Aug 2010 04:00:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:from:date
	:message-id:subject:to:content-type;
	bh=DNF3q5WQ3ZEvrhDEuSNHupNWWM1n2moN9cv8bTiU2bs=;
	b=aMULs606WralovWEnVPziFAiFuZ9mBLOXv2HrRf6M0nwCENOHdE1l+W3hNapNuQtAr
	WYySFXVQyAV81FQKBAQak1BVz1Gnoh3/jvCDjtyosXjY1OcV1OlPqsvbawECKJQ+ARJ1
	pjdDh0TiTAsVlCMvGCWxKIjhJ1oz+WGaCC1Pk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:from:date:message-id:subject:to:content-type;
	b=OKBE5thyodBc1a6TZe16EMfGGbrZ/227RNnCaRVhdgff1ENfs0C+cKhgATWeHPju5n
	ye0QW+baILvdyULm5tAhms9srVCeHzq2c1fBvCVSaF3BOLHgWsxWcEYc8ZJoxcm3GM0l
	AiXPhiywJ3MDZ8xKfZ8gElJKh8P9GbGmrHKTI=
Received: by 10.227.156.210 with SMTP id y18mr3349382wbw.63.1281870010128;
	Sun, 15 Aug 2010 04:00:10 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.227.69.13 with HTTP; Sun, 15 Aug 2010 03:59:50 -0700 (PDT)
From: Fam Zheng <famcool@gmail.com>
Date: Sun, 15 Aug 2010 18:59:50 +0800
Message-ID: <AANLkTikLycgyywVtu5Zu0jSbBqXuat6Z_D0u8xqn2OJ_@mail.gmail.com>
To: The development of GNU GRUB <Grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0016e65a01f69a183c048dda9ef8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: 
Subject: [PATCH] grub-mkconfig patch for MINIX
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
X-List-Received-Date: Sun, 15 Aug 2010 11:00:15 -0000

--0016e65a01f69a183c048dda9ef8
Content-Type: text/plain; charset=UTF-8

Hi,

`os-prober` was not able to detect recent MINIX installations, so we patched
for the new detection and sent the patch to Debian, it's found at:
http://lists.debian.org/debian-boot/2010/08/msg00282.html

<http://lists.debian.org/debian-boot/2010/08/msg00282.html>MINIX is now able
to be Multibooted besides chainloading, so it's necessary to handle the
result of os-prober accordingly. The patch for GRUB 2 is made then, to
generate a Multiboot menu entry when detected system type is "minix".

Patch content:

=== modified file 'util/grub.d/30_os-prober.in'
--- util/grub.d/30_os-prober.in 2010-07-04 22:45:14 +0000
+++ util/grub.d/30_os-prober.in 2010-08-13 11:31:07 +0000
@@ -197,6 +197,23 @@
 }
 EOF
     ;;
+    minix)
+      case ${LONGNAME} in
+ Minix*)
+  cat << EOF
+menuentry "${LONGNAME} (on ${DEVICE}, Multiboot)" {
+EOF
+          save_default_entry | sed -e "s/^/\t/"
+          prepare_grub_to_access_device ${DEVICE} | sed -e "s/^/\t/"
+      cat << EOF
+ multiboot /boot/image_latest
+}
+EOF
+      ;;
+        *)
+          echo "  ${LONGNAME}(multiboot) is not yet supported" >&2
+      esac
+    ;;
     *)
       echo "  ${LONGNAME} is not yet supported by grub-mkconfig." >&2
     ;;


-- 
Best Regards!
Fam Zheng

--0016e65a01f69a183c048dda9ef8
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hi,<div><br></div><div>`os-prober` was not able to detect recent MINIX inst=
allations, so we patched for the new detection and sent the patch to Debian=
, it&#39;s found at:</div><div><a href=3D"http://lists.debian.org/debian-bo=
ot/2010/08/msg00282.html">http://lists.debian.org/debian-boot/2010/08/msg00=
282.html</a></div>

<div><br></div><div><a href=3D"http://lists.debian.org/debian-boot/2010/08/=
msg00282.html"></a>MINIX is now able to be Multibooted besides chainloading=
, so it&#39;s necessary to handle the result of os-prober accordingly. The =
patch for GRUB 2 is made then, to generate a Multiboot menu entry when dete=
cted system type is &quot;minix&quot;.</div>

<div><br></div><div>Patch content:</div><div><br></div><div><div>=3D=3D=3D =
modified file &#39;util/grub.d/<a href=3D"http://30_os-prober.in">30_os-pro=
ber.in</a>&#39;</div><div>--- util/grub.d/<a href=3D"http://30_os-prober.in=
">30_os-prober.in</a><span class=3D"Apple-tab-span" style=3D"white-space:pr=
e">	</span>2010-07-04 22:45:14 +0000</div>

<div>+++ util/grub.d/<a href=3D"http://30_os-prober.in">30_os-prober.in</a>=
<span class=3D"Apple-tab-span" style=3D"white-space:pre">	</span>2010-08-13=
 11:31:07 +0000</div><div>@@ -197,6 +197,23 @@</div><div>=C2=A0}</div><div>=
=C2=A0EOF</div>

<div>=C2=A0=C2=A0 =C2=A0 ;;</div><div>+ =C2=A0 =C2=A0minix)</div><div>+ =C2=
=A0 =C2=A0 =C2=A0case ${LONGNAME} in</div><div>+<span class=3D"Apple-tab-sp=
an" style=3D"white-space:pre">		</span>Minix*)</div><div>+<span class=3D"Ap=
ple-tab-span" style=3D"white-space:pre">		</span> =C2=A0cat &lt;&lt; EOF</d=
iv>

<div>+menuentry &quot;${LONGNAME} (on ${DEVICE}, Multiboot)&quot; {</div><d=
iv>+EOF</div><div>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0save_default_entry | =
sed -e &quot;s/^/\t/&quot;</div><div>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0pr=
epare_grub_to_access_device ${DEVICE} | sed -e &quot;s/^/\t/&quot;</div>

<div>+<span class=3D"Apple-tab-span" style=3D"white-space:pre">	</span> =C2=
=A0 =C2=A0 =C2=A0cat &lt;&lt; EOF</div><div>+<span class=3D"Apple-tab-span"=
 style=3D"white-space:pre">	</span>multiboot /boot/image_latest</div><div>+=
}</div><div>+EOF</div>

<div>+ =C2=A0 =C2=A0 =C2=A0;;</div><div>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0*)</di=
v><div>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0echo &quot; =C2=A0${LONGNAME}(mu=
ltiboot) is not yet supported&quot; &gt;&amp;2</div><div>+ =C2=A0 =C2=A0 =
=C2=A0esac</div><div>+ =C2=A0 =C2=A0;;</div><div>=C2=A0=C2=A0 =C2=A0 *)</di=
v><div>=C2=A0=C2=A0 =C2=A0 =C2=A0 echo &quot; =C2=A0${LONGNAME} is not yet =
supported by grub-mkconfig.&quot; &gt;&amp;2</div>

<div>=C2=A0=C2=A0 =C2=A0 ;;</div><div><br></div><br>-- <br>Best Regards!<br=
>Fam Zheng<br>
</div>

--0016e65a01f69a183c048dda9ef8--

