Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UOmw4-0007Xb-T7
	for mharc-grub-devel@gnu.org; Sun, 07 Apr 2013 06:34:56 -0400
Received: from eggs.gnu.org ([208.118.235.92]:60481)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UOmvx-0007XA-Eh
	for grub-devel@gnu.org; Sun, 07 Apr 2013 06:34:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UOmvr-00088L-UX
	for grub-devel@gnu.org; Sun, 07 Apr 2013 06:34:49 -0400
Received: from mail-lb0-f171.google.com ([209.85.217.171]:48392)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UOmvr-000880-JR
	for grub-devel@gnu.org; Sun, 07 Apr 2013 06:34:43 -0400
Received: by mail-lb0-f171.google.com with SMTP id v10so4865633lbd.2
	for <grub-devel@gnu.org>; Sun, 07 Apr 2013 03:34:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:date:from:to:subject:message-id:in-reply-to:references
	:x-mailer:mime-version:content-type;
	bh=Vh4X2BlgwnNznA1DFWZL/P/9EpZ+TgsjZAwE2k6Qssc=;
	b=NnKuXWRzTEeIMAWXWdSzRKNgpFOGo1WxGmES0xab8pYUG0wkmElyaYqCAbwabZoHkH
	Sh8J9YjIg16y+lP3JXeZzwnkyoGVypzquWRrDbHdYmxIL6A4m6BmpKHeTVSG9CwcNtz+
	VVn8mWxt9X6CbhAn/+aIK1LG2ANMFILT7518C2JYBuTCeb2hHbxWDsogXGfdZErD8SMr
	LoghBMT3wKREQaY7TiIdoUQ4BR2dkAwY8SIY91Z1VaJK348ZJntrKT+3NRdNPUmPZ7Y/
	SHLo036SQL5TDrS1vcjC2rMkBQyXBgZ2NyMo8lY2MYVbgd+ABLv6o8KmoMRPcKm1lr4+
	QvOA==
X-Received: by 10.152.6.229 with SMTP id e5mr5329145laa.6.1365330882615;
	Sun, 07 Apr 2013 03:34:42 -0700 (PDT)
Received: from opensuse.site ([94.29.72.160])
	by mx.google.com with ESMTPS id t6sm925567lae.3.2013.04.07.03.34.41
	(version=SSLv3 cipher=RC4-SHA bits=128/128);
	Sun, 07 Apr 2013 03:34:42 -0700 (PDT)
Date: Sun, 7 Apr 2013 14:34:39 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: Re: [PATCH] reimplement grub-reboot to nor depend on
	GRUB_DEFAULT=saved
Message-ID: <20130407143439.6675fd5a@opensuse.site>
In-Reply-To: <51607CEF.2030408@gmail.com>
References: <1359536919-25986-1-git-send-email-arvidjaar@gmail.com>
	<51607CEF.2030408@gmail.com>
X-Mailer: Claws Mail 3.9.0 (GTK+ 2.24.14; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=PGP-SHA1;
	boundary="Sig_/uS.hRDGtW+jMU2ytuySG48M";
	protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.217.171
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
X-List-Received-Date: Sun, 07 Apr 2013 10:34:54 -0000

--Sig_/uS.hRDGtW+jMU2ytuySG48M
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

=D0=92 Sat, 06 Apr 2013 21:52:15 +0200
Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=D0=B8=
=D1=88=D0=B5=D1=82:

> On 30.01.2013 10:08, Andrey Borzenkov wrote:
>=20
> > +   savenev next_entry
> > +   savenev next_entry
>=20
> Have you actually tested this patch? This is not a correct comand name.
>=20

Not really; it was more a question "would this even be considered".

Here is updated patch which I actually did test :)

From: Andrey Borzenkov <arvidjaar@gmail.com>
Subject: [PATCH] reimplement grub-reboot to nor depend on GRUB_DEFAULT=3Dsa=
ved
To: grub-devel@gnu.org

Use separate environment variable next_entry to indicate one time
boot entry. CMOS button still takes precedent. It makes grub-reboot
usable also when GRUB_DEFAULT is set to explicit value.

It retains support for prev_saved_entry for compatibility. Also
grub-reboot will restore saved_entry from prev_saved_entry first time
it is called.

As a side effect it also fixes a problem that saved_entry is lost
after two consequitive grub-reboot calls.

Signed-off-by: Andrey Borzenkov <arvidjaar@gmail.com>

---
 ChangeLog                |  5 +++++
 util/grub-reboot.in      | 17 ++++++-----------
 util/grub-set-default.in |  1 +
 util/grub.d/00_header.in | 14 +++++++++++++-
 4 files changed, 25 insertions(+), 12 deletions(-)

diff --git a/ChangeLog b/ChangeLog
index 9163911..df12f4b 100644
--- a/ChangeLog
+++ b/ChangeLog
@@ -1,3 +1,8 @@
+2013-04-07  Andrey Borzenkov <arvidjaar@gmail.com>
+
+	Reimplement grub-reboot to not depend on saved_entry. Use next_entry
+	variabe for one time boot menu entry.
+
 2013-04-06  Andrey Borzenkov <arvidjaar@gmail.com>
=20
 	* conf/Makefile.extra-dist (EXTRA_DIST): Add
diff --git a/util/grub-reboot.in b/util/grub-reboot.in
index 1a91d36..d132e4f 100644
--- a/util/grub-reboot.in
+++ b/util/grub-reboot.in
@@ -46,8 +46,6 @@ export TEXTDOMAINDIR=3D"@localedir@"
 usage () {
     gettext_printf "Usage: %s [OPTION] MENU_ENTRY\n" "$self"
     gettext "Set the default boot menu entry for GRUB, for the next boot o=
nly."; echo
-    gettext_printf "This requires setting GRUB_DEFAULT=3Dsaved in %s/defau=
lt/grub.\n" "$sysconfdir"
-    echo
     print_option_help "-h, --help" "$(gettext "print this message and exit=
")"
     print_option_help "-v, --version" "$(gettext "print the version inform=
ation and exit")"
     dirmsg=3D"$(gettext_printf "expect GRUB images under the directory DIR=
/%s instead of the %s directory" "@grubdirname@" "$grubdir")"
@@ -129,17 +127,14 @@ fi
=20
 grubdir=3D`echo "${bootdir}/@grubdirname@" | sed 's,//*,/,g'`
=20
-prev_saved_entry=3D`$grub_editenv ${grubdir}/grubenv list | sed -n 's/^sav=
ed_entry=3D//p'`
+# Restore saved_entry if it was set by previous version
+prev_saved_entry=3D`$grub_editenv ${grubdir}/grubenv list | sed -n 's/^pre=
v_saved_entry=3D//p'`
 if [ "$prev_saved_entry" ]; then
-    $grub_editenv ${grubdir}/grubenv set prev_saved_entry=3D"$prev_saved_e=
ntry"
-else
-    # We need some non-empty value for prev_saved_entry so that GRUB will
-    # recognise that grub-reboot has been used and restore the previous
-    # saved entry. "0" is the same as an empty value, i.e. the first menu
-    # entry.
-    $grub_editenv ${grubdir}/grubenv set prev_saved_entry=3D0
+    $grub_editenv ${grubdir}/grubenv set saved_entry=3D"$prev_saved_entry"
+    $grub_editenv ${grubdir}/grubenv unset prev_saved_entry
 fi
-$grub_editenv ${grubdir}/grubenv set saved_entry=3D"$entry"
+
+$grub_editenv ${grubdir}/grubenv set next_entry=3D"$entry"
=20
 # Bye.
 exit 0
diff --git a/util/grub-set-default.in b/util/grub-set-default.in
index ea18da1..d607318 100644
--- a/util/grub-set-default.in
+++ b/util/grub-set-default.in
@@ -130,6 +130,7 @@ fi
 grubdir=3D`echo "${bootdir}/@grubdirname@" | sed 's,//*,/,g'`
=20
 $grub_editenv ${grubdir}/grubenv unset prev_saved_entry
+$grub_editenv ${grubdir}/grubenv unset next_entry
 $grub_editenv ${grubdir}/grubenv set saved_entry=3D"$entry"
=20
 # Bye.
diff --git a/util/grub.d/00_header.in b/util/grub.d/00_header.in
index 3da5d12..2c4bb0a 100644
--- a/util/grub.d/00_header.in
+++ b/util/grub.d/00_header.in
@@ -51,13 +51,25 @@ if [ "x$GRUB_BUTTON_CMOS_ADDRESS" !=3D "x" ]; then
     cat <<EOF
 if cmostest $GRUB_BUTTON_CMOS_ADDRESS ; then
    set default=3D"${GRUB_DEFAULT_BUTTON}"
+elif [ "\${next_entry}" ] ; then
+   set default=3D"\${next_entry}"
+   set next_entry=3D
+   save_env next_entry
+   set boot_once=3Dtrue
 else
    set default=3D"${GRUB_DEFAULT}"
 fi
 EOF
 else
     cat <<EOF
-set default=3D"${GRUB_DEFAULT}"
+if [ "\${next_entry}" ] ; then
+   set default=3D"\${next_entry}"
+   set next_entry=3D
+   save_env next_entry
+   set boot_once=3Dtrue
+else
+   set default=3D"${GRUB_DEFAULT}"
+fi
 EOF
 fi
 cat <<EOF
--=20
tg: (a636801..) u/boot-once (depends on: master)

--Sig_/uS.hRDGtW+jMU2ytuySG48M
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.19 (GNU/Linux)

iEYEARECAAYFAlFhS8AACgkQR6LMutpd94z8oACg0XngCf2JaMwgKQPgcKk42MU/
cswAn0IcVgLog7F5AaaC1g/RGFQKeC4/
=jt5i
-----END PGP SIGNATURE-----

--Sig_/uS.hRDGtW+jMU2ytuySG48M--

