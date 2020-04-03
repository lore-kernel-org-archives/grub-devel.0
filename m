Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jKRdh-0000mo-BR
	for mharc-grub-devel@gnu.org; Fri, 03 Apr 2020 15:06:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54036)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dimitri.ledkov@surgut.co.uk>) id 1jKRdc-0000mi-P9
 for grub-devel@gnu.org; Fri, 03 Apr 2020 15:05:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dimitri.ledkov@surgut.co.uk>) id 1jKRdb-0006xQ-1o
 for grub-devel@gnu.org; Fri, 03 Apr 2020 15:05:56 -0400
Received: from mail-ot1-f52.google.com ([209.85.210.52]:43234)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <dimitri.ledkov@surgut.co.uk>)
 id 1jKRda-0006wD-Sr
 for grub-devel@gnu.org; Fri, 03 Apr 2020 15:05:55 -0400
Received: by mail-ot1-f52.google.com with SMTP id a6so8395395otb.10
 for <grub-devel@gnu.org>; Fri, 03 Apr 2020 12:05:54 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=2vr8MLNGikOA+HOp67CAa0AVYDfd02jr+xQr3IBeHrc=;
 b=ubp0ZZ4BYViju/AMRjCESscJ4ajzQumO24lXQNaDUXOQ+RTKNit5wP8o1AI2/jIYOd
 cBR0rl1ALAFcY426+2DxYep1hT+Ib1LcwPKf4IczaWkVaAznT3JYLl4R5tI+lwBwrucS
 2kZ44tINUZvinu03oZHOA2Bb2kOHcVy7oPU6WL/4PmeGe+L+raTeI9oHX9lbfeN12uRE
 BR+V/OvSyavTiHj7SsaeNChenoJMiPJGzO1Ec+8Z8ORGoSLKi0LZK3zeeOKEPwgmE5Px
 6d+nsUGyx8bswKiifyrfqvNWcnmkZ92V53qmXipeiDe8ev0fK6wn68vO58C1cc6z6HU0
 E+tg==
X-Gm-Message-State: AGi0PuYklmgon285/mjcZL7t9mMDHId+eUhZ5rShZATttu6vKYAs/W1a
 UJSRMiLEK7C8Gvb3ZCPneXlvgQQTf8IeKHwNFrEfot5YaB0=
X-Google-Smtp-Source: APiQypK1CHpNQZxZAKDaM+jGW+2oWu9nFG6UzhSVNVi2lLXejELOnvO4qEJthnC/0Ko83izFWwqL78RB+RwSwiusqOA=
X-Received: by 2002:a05:6830:2314:: with SMTP id
 u20mr7644172ote.166.1585940753145; 
 Fri, 03 Apr 2020 12:05:53 -0700 (PDT)
MIME-Version: 1.0
References: <20200313191553.828329-1-javierm@redhat.com>
In-Reply-To: <20200313191553.828329-1-javierm@redhat.com>
From: Dimitri John Ledkov <xnox@ubuntu.com>
Date: Fri, 3 Apr 2020 20:05:43 +0100
Message-ID: <CANBHLUg_5Smrowz1ROOYkcNEeF_tHFawqCUjuLUNXeppcp_6yg@mail.gmail.com>
Subject: Re: [PATCH 08/10] templates: Output a menu entry for firmware setup
 on UEFI FastBoot systems
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, Hans de Goede <hdegoede@redhat.com>,
 Steve Langasek <steve.langasek@ubuntu.com>,
 Javier Martinez Canillas <javierm@redhat.com>
Content-Type: multipart/alternative; boundary="0000000000003a176e05a2679b38"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 209.85.210.52
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 03 Apr 2020 19:05:59 -0000

--0000000000003a176e05a2679b38
Content-Type: text/plain; charset="UTF-8"

There should be a slightly more recent version of the patch which changes
the label to "UEFI Firmware Settings" which more consistent with vendor
Bios documentation, GUI tools, systemctl, and Windows 10. We are currently
trying to have that label consistently everywhere in Ubuntu.

I was thinking to upstream this patch too. So +1 from me.

On Fri, 13 Mar 2020, 19:16 Javier Martinez Canillas, <javierm@redhat.com>
wrote:

> From: Steve Langasek <steve.langasek@ubuntu.com>
>
> If fastboot is enabled in the BIOS then often it is not possible to
> enter the firmware setup menu, add a menu entry for this.
>
> hdegoede: Cherry picked the Ubuntu patch from:
>
> https://git.launchpad.net/~ubuntu-core-dev/grub/+git/ubuntu/tree/debian/patches/uefi_firmware_setup.patch
> Into the Fedora / RH grub version
>
> According to:
>
> https://git.launchpad.net/~ubuntu-core-dev/grub/+git/ubuntu/tree/debian/copyright
> The patch is licensed under GPL-3+
>
> Signed-off-by: Steve Langasek <steve.langasek@ubuntu.com>
> [hdegoede: fix use with /sys/firmware/efi/efivars]
> Signed-off-by: Hans de Goede <hdegoede@redhat.com>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
>
> ---
>
>  Makefile.util.def               |  6 +++++
>  util/grub.d/30_uefi-firmware.in | 46 +++++++++++++++++++++++++++++++++
>  2 files changed, 52 insertions(+)
>  create mode 100644 util/grub.d/30_uefi-firmware.in
>
> diff --git a/Makefile.util.def b/Makefile.util.def
> index 1e0799a68f9..d9e2bd84de8 100644
> --- a/Makefile.util.def
> +++ b/Makefile.util.def
> @@ -515,6 +515,12 @@ script = {
>    installdir = grubconf;
>  };
>
> +script = {
> +  name = '30_uefi-firmware';
> +  common = util/grub.d/30_uefi-firmware.in;
> +  installdir = grubconf;
> +};
> +
>  script = {
>    name = '40_custom';
>    common = util/grub.d/40_custom.in;
> diff --git a/util/grub.d/30_uefi-firmware.in b/util/grub.d/
> 30_uefi-firmware.in
> new file mode 100644
> index 00000000000..93ececffea7
> --- /dev/null
> +++ b/util/grub.d/30_uefi-firmware.in
> @@ -0,0 +1,46 @@
> +#! /bin/sh
> +set -e
> +
> +# grub-mkconfig helper script.
> +# Copyright (C) 2012  Free Software Foundation, Inc.
> +#
> +# GRUB is free software: you can redistribute it and/or modify
> +# it under the terms of the GNU General Public License as published by
> +# the Free Software Foundation, either version 3 of the License, or
> +# (at your option) any later version.
> +#
> +# GRUB is distributed in the hope that it will be useful,
> +# but WITHOUT ANY WARRANTY; without even the implied warranty of
> +# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> +# GNU General Public License for more details.
> +#
> +# You should have received a copy of the GNU General Public License
> +# along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> +
> +prefix="@prefix@"
> +exec_prefix="@exec_prefix@"
> +datarootdir="@datarootdir@"
> +
> +export TEXTDOMAIN=@PACKAGE@
> +export TEXTDOMAINDIR="@localedir@"
> +
> +. "@datadir@/@PACKAGE@/grub-mkconfig_lib"
> +
> +efi_vars_dir=/sys/firmware/efi/efivars
> +EFI_GLOBAL_VARIABLE=8be4df61-93ca-11d2-aa0d-00e098032b8c
> +OsIndications="$efi_vars_dir/OsIndicationsSupported-$EFI_GLOBAL_VARIABLE"
> +
> +if [ -e "$OsIndications" ] && \
> +   [ "$(( $(printf 0x%x \'"$(cat $OsIndications | cut -b5)") & 1 ))" = 1
> ]; then
> +  LABEL="System setup"
> +
> +  gettext_printf "Adding boot menu entry for EFI firmware
> configuration\n" >&2
> +
> +  onstr="$(gettext_printf "(on %s)" "${DEVICE}")"
> +
> +  cat << EOF
> +menuentry '$LABEL' \$menuentry_id_option 'uefi-firmware' {
> +       fwsetup
> +}
> +EOF
> +fi
> --
> 2.24.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000003a176e05a2679b38
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">There should be a slightly more recent version of the pat=
ch which changes the label to &quot;UEFI Firmware Settings&quot; which more=
 consistent with vendor Bios documentation, GUI tools, systemctl, and Windo=
ws 10. We are currently trying to have that label consistently everywhere i=
n Ubuntu.<div dir=3D"auto"><br></div><div dir=3D"auto">I was thinking to up=
stream this patch too. So +1 from me.</div></div><br><div class=3D"gmail_qu=
ote"><div dir=3D"ltr" class=3D"gmail_attr">On Fri, 13 Mar 2020, 19:16 Javie=
r Martinez Canillas, &lt;<a href=3D"mailto:javierm@redhat.com">javierm@redh=
at.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"m=
argin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">From: Steve L=
angasek &lt;<a href=3D"mailto:steve.langasek@ubuntu.com" target=3D"_blank" =
rel=3D"noreferrer">steve.langasek@ubuntu.com</a>&gt;<br>
<br>
If fastboot is enabled in the BIOS then often it is not possible to<br>
enter the firmware setup menu, add a menu entry for this.<br>
<br>
hdegoede: Cherry picked the Ubuntu patch from:<br>
<a href=3D"https://git.launchpad.net/~ubuntu-core-dev/grub/+git/ubuntu/tree=
/debian/patches/uefi_firmware_setup.patch" rel=3D"noreferrer noreferrer" ta=
rget=3D"_blank">https://git.launchpad.net/~ubuntu-core-dev/grub/+git/ubuntu=
/tree/debian/patches/uefi_firmware_setup.patch</a><br>
Into the Fedora / RH grub version<br>
<br>
According to:<br>
<a href=3D"https://git.launchpad.net/~ubuntu-core-dev/grub/+git/ubuntu/tree=
/debian/copyright" rel=3D"noreferrer noreferrer" target=3D"_blank">https://=
git.launchpad.net/~ubuntu-core-dev/grub/+git/ubuntu/tree/debian/copyright</=
a><br>
The patch is licensed under GPL-3+<br>
<br>
Signed-off-by: Steve Langasek &lt;<a href=3D"mailto:steve.langasek@ubuntu.c=
om" target=3D"_blank" rel=3D"noreferrer">steve.langasek@ubuntu.com</a>&gt;<=
br>
[hdegoede: fix use with /sys/firmware/efi/efivars]<br>
Signed-off-by: Hans de Goede &lt;<a href=3D"mailto:hdegoede@redhat.com" tar=
get=3D"_blank" rel=3D"noreferrer">hdegoede@redhat.com</a>&gt;<br>
Signed-off-by: Javier Martinez Canillas &lt;<a href=3D"mailto:javierm@redha=
t.com" target=3D"_blank" rel=3D"noreferrer">javierm@redhat.com</a>&gt;<br>
<br>
---<br>
<br>
=C2=A0Makefile.util.def=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0|=C2=A0 6 +++++<br>
=C2=A0util/grub.d/<a href=3D"http://30_uefi-firmware.in" rel=3D"noreferrer =
noreferrer" target=3D"_blank">30_uefi-firmware.in</a> | 46 ++++++++++++++++=
+++++++++++++++++<br>
=C2=A02 files changed, 52 insertions(+)<br>
=C2=A0create mode 100644 util/grub.d/<a href=3D"http://30_uefi-firmware.in"=
 rel=3D"noreferrer noreferrer" target=3D"_blank">30_uefi-firmware.in</a><br=
>
<br>
diff --git a/Makefile.util.def b/Makefile.util.def<br>
index 1e0799a68f9..d9e2bd84de8 100644<br>
--- a/Makefile.util.def<br>
+++ b/Makefile.util.def<br>
@@ -515,6 +515,12 @@ script =3D {<br>
=C2=A0 =C2=A0installdir =3D grubconf;<br>
=C2=A0};<br>
<br>
+script =3D {<br>
+=C2=A0 name =3D &#39;30_uefi-firmware&#39;;<br>
+=C2=A0 common =3D util/grub.d/<a href=3D"http://30_uefi-firmware.in" rel=
=3D"noreferrer noreferrer" target=3D"_blank">30_uefi-firmware.in</a>;<br>
+=C2=A0 installdir =3D grubconf;<br>
+};<br>
+<br>
=C2=A0script =3D {<br>
=C2=A0 =C2=A0name =3D &#39;40_custom&#39;;<br>
=C2=A0 =C2=A0common =3D util/grub.d/<a href=3D"http://40_custom.in" rel=3D"=
noreferrer noreferrer" target=3D"_blank">40_custom.in</a>;<br>
diff --git a/util/grub.d/<a href=3D"http://30_uefi-firmware.in" rel=3D"nore=
ferrer noreferrer" target=3D"_blank">30_uefi-firmware.in</a> b/util/grub.d/=
<a href=3D"http://30_uefi-firmware.in" rel=3D"noreferrer noreferrer" target=
=3D"_blank">30_uefi-firmware.in</a><br>
new file mode 100644<br>
index 00000000000..93ececffea7<br>
--- /dev/null<br>
+++ b/util/grub.d/<a href=3D"http://30_uefi-firmware.in" rel=3D"noreferrer =
noreferrer" target=3D"_blank">30_uefi-firmware.in</a><br>
@@ -0,0 +1,46 @@<br>
+#! /bin/sh<br>
+set -e<br>
+<br>
+# grub-mkconfig helper script.<br>
+# Copyright (C) 2012=C2=A0 Free Software Foundation, Inc.<br>
+#<br>
+# GRUB is free software: you can redistribute it and/or modify<br>
+# it under the terms of the GNU General Public License as published by<br>
+# the Free Software Foundation, either version 3 of the License, or<br>
+# (at your option) any later version.<br>
+#<br>
+# GRUB is distributed in the hope that it will be useful,<br>
+# but WITHOUT ANY WARRANTY; without even the implied warranty of<br>
+# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.=C2=A0 See the<br>
+# GNU General Public License for more details.<br>
+#<br>
+# You should have received a copy of the GNU General Public License<br>
+# along with GRUB.=C2=A0 If not, see &lt;<a href=3D"http://www.gnu.org/lic=
enses/" rel=3D"noreferrer noreferrer" target=3D"_blank">http://www.gnu.org/=
licenses/</a>&gt;.<br>
+<br>
+prefix=3D&quot;@prefix@&quot;<br>
+exec_prefix=3D&quot;@exec_prefix@&quot;<br>
+datarootdir=3D&quot;@datarootdir@&quot;<br>
+<br>
+export TEXTDOMAIN=3D@PACKAGE@<br>
+export TEXTDOMAINDIR=3D&quot;@localedir@&quot;<br>
+<br>
+. &quot;@datadir@/@PACKAGE@/grub-mkconfig_lib&quot;<br>
+<br>
+efi_vars_dir=3D/sys/firmware/efi/efivars<br>
+EFI_GLOBAL_VARIABLE=3D8be4df61-93ca-11d2-aa0d-00e098032b8c<br>
+OsIndications=3D&quot;$efi_vars_dir/OsIndicationsSupported-$EFI_GLOBAL_VAR=
IABLE&quot;<br>
+<br>
+if [ -e &quot;$OsIndications&quot; ] &amp;&amp; \<br>
+=C2=A0 =C2=A0[ &quot;$(( $(printf 0x%x \&#39;&quot;$(cat $OsIndications | =
cut -b5)&quot;) &amp; 1 ))&quot; =3D 1 ]; then<br>
+=C2=A0 LABEL=3D&quot;System setup&quot;<br>
+<br>
+=C2=A0 gettext_printf &quot;Adding boot menu entry for EFI firmware config=
uration\n&quot; &gt;&amp;2<br>
+<br>
+=C2=A0 onstr=3D&quot;$(gettext_printf &quot;(on %s)&quot; &quot;${DEVICE}&=
quot;)&quot;<br>
+<br>
+=C2=A0 cat &lt;&lt; EOF<br>
+menuentry &#39;$LABEL&#39; \$menuentry_id_option &#39;uefi-firmware&#39; {=
<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0fwsetup<br>
+}<br>
+EOF<br>
+fi<br>
-- <br>
2.24.1<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--0000000000003a176e05a2679b38--

