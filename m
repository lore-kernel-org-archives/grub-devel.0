Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Sja7j-0002g6-0f
	for mharc-grub-devel@gnu.org; Tue, 26 Jun 2012 14:04:23 -0400
Received: from eggs.gnu.org ([208.118.235.92]:40919)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <blusseau@zetam.org>) id 1Sja7f-0002fk-TS
	for grub-devel@gnu.org; Tue, 26 Jun 2012 14:04:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <blusseau@zetam.org>) id 1Sja7e-0003px-9a
	for grub-devel@gnu.org; Tue, 26 Jun 2012 14:04:19 -0400
Received: from smtp4-g21.free.fr ([212.27.42.4]:41443)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <blusseau@zetam.org>) id 1Sja7d-0003oo-MA
	for grub-devel@gnu.org; Tue, 26 Jun 2012 14:04:18 -0400
Received: from mac-de-yves.private.network (unknown [88.175.100.234])
	by smtp4-g21.free.fr (Postfix) with ESMTP id 648634C816C
	for <grub-devel@gnu.org>; Tue, 26 Jun 2012 20:04:11 +0200 (CEST)
From: Yves Blusseau <blusseau@zetam.org>
Content-Type: multipart/signed;
	boundary="Apple-Mail=_9BBEF642-944D-45EA-A0D0-440A0ACB6E49";
	protocol="application/pkcs7-signature"; micalg=sha1
Subject: [PATCH] Fix print messages
Date: Tue, 26 Jun 2012 20:04:07 +0200
Message-Id: <EA1CD4FA-6DC5-4D6D-B27C-DFC2AF5E1791@zetam.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Mime-Version: 1.0 (Apple Message framework v1257)
X-Mailer: Apple Mail (2.1257)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 212.27.42.4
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
X-List-Received-Date: Tue, 26 Jun 2012 18:04:21 -0000


--Apple-Mail=_9BBEF642-944D-45EA-A0D0-440A0ACB6E49
Content-Type: multipart/mixed;
	boundary="Apple-Mail=_D3180977-7706-46CB-A53B-052794DBC7AE"


--Apple-Mail=_D3180977-7706-46CB-A53B-052794DBC7AE
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=us-ascii

Hi,

The attached patch fixes the printing of help messages on platform that =
have a shell that don't support the -n option in the built-in echo =
command.

Yves.

--Apple-Mail=_D3180977-7706-46CB-A53B-052794DBC7AE
Content-Disposition: attachment;
	filename=fix-print-messages.patch
Content-Type: application/octet-stream;
	name="fix-print-messages.patch"
Content-Transfer-Encoding: quoted-printable

=46rom=20d6a7b168c9c247c126ebd6debf80e41b903624c0=20Mon=20Sep=2017=20=
00:00:00=202001=0AFrom:=20Yves=20Blusseau=20<blusseau@zetam.org>=0ADate:=20=
Tue,=2026=20Jun=202012=2019:51:55=20+0200=0ASubject:=20[PATCH]=20=20=20=20=
=20*=20util/grub-mkconfig_lib.in:=20fix=20print=20messages=0A=20=
replacing=20builtin=20=20=20=20=20echo=20shell=20command=20by=20printf=20=
command.=0A=0A---=0A=20ChangeLog=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20|=20=20=20=205=20+++++=0A=20util/grub-mkconfig_lib.in=20|=20=20=20=
=206=20+++---=0A=202=20files=20changed,=208=20insertions(+),=203=20=
deletions(-)=0A=0Adiff=20--git=20a/ChangeLog=20b/ChangeLog=0Aindex=20=
e908136..31e29a3=20100644=0A---=20a/ChangeLog=0A+++=20b/ChangeLog=0A@@=20=
-1,3=20+1,8=20@@=0A+2012-06-26=20=20Yves=20Blusseau=20=
<blusseau@zetam.org>=0A+=0A+=09*=20util/grub-mkconfig_lib.in:=20fix=20=
print=20messages=20replacing=20builtin=0A+=09echo=20shell=20command=20by=20=
printf=20command.=0A+=0A=202012-06-26=20=20Vladimir=20Serbinenko=20=20=
<phcoder@gmail.com>=0A=20=0A=20=09Apple=20fixes.=0Adiff=20--git=20=
a/util/grub-mkconfig_lib.in=20b/util/grub-mkconfig_lib.in=0Aindex=20=
2b887b1..8f602e9=20100644=0A---=20a/util/grub-mkconfig_lib.in=0A+++=20=
b/util/grub-mkconfig_lib.in=0A@@=20-35,7=20+35,7=20@@=20if=20which=20=
gettext=20>/dev/null=202>/dev/null;=20then=0A=20=20=20:=0A=20else=0A=20=20=
=20gettext=20()=20{=0A-=20=20=20=20=20echo=20-n=20"$@"=0A+=20=20=20=20=20=
printf=20"%s"=20"$@"=0A=20=20=20}=0A=20fi=0A=20=0A@@=20-308,14=20+308,14=20=
@@=20print_option_help=20()=20{=0A=20=20=20print_option_help_lead=3D"=20=20=
$1"=0A=20=20=20print_option_help_lspace=3D"$(echo=20=
"$print_option_help_lead"=20|=20wc=20$print_option_help_wc)"=0A=20=20=20=
print_option_help_fill=3D"$((26=20-=20print_option_help_lspace))"=0A-=20=20=
echo=20-n=20"$print_option_help_lead"=0A+=20=20printf=20"%s"=20=
"$print_option_help_lead"=0A=20=20=20if=20test=20$print_option_help_fill=20=
-le=200;=20then=0A=20=20=20=20=20=20=20print_option_help_nl=3Dy=0A=20=20=20=
=20=20=20=20echo=0A=20=20=20else=0A=20=20=20=20=20=20=20=
print_option_help_i=3D0;=0A=20=20=20=20=20=20=20while=20test=20=
$print_option_help_i=20-lt=20$print_option_help_fill;=20do=0A-=09=20=20=
echo=20-n=20"=20"=0A+=20=20=20=20=20=20printf=20"%s"=20"=20"=0A=20=09=20=20=
print_option_help_i=3D$((print_option_help_i+1))=0A=20=20=20=20=20=20=20=
done=0A=20=20=20=20=20=20=20print_option_help_nl=3Dn=0A--=20=0A1.7.10.2=0A=
=0A=

--Apple-Mail=_D3180977-7706-46CB-A53B-052794DBC7AE--

--Apple-Mail=_9BBEF642-944D-45EA-A0D0-440A0ACB6E49
Content-Disposition: attachment;
	filename=smime.p7s
Content-Type: application/pkcs7-signature;
	name=smime.p7s
Content-Transfer-Encoding: base64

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

--Apple-Mail=_9BBEF642-944D-45EA-A0D0-440A0ACB6E49--

