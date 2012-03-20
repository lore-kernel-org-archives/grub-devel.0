Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SA4Ua-0007Et-FF
	for mharc-grub-devel@gnu.org; Tue, 20 Mar 2012 15:13:12 -0400
Received: from eggs.gnu.org ([208.118.235.92]:44579)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1SA4UX-0007C3-Bq
	for grub-devel@gnu.org; Tue, 20 Mar 2012 15:13:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1SA4UR-0000qQ-7V
	for grub-devel@gnu.org; Tue, 20 Mar 2012 15:13:08 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:34895)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1SA4UR-0000qM-3O
	for grub-devel@gnu.org; Tue, 20 Mar 2012 15:13:03 -0400
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 246DC3E57; Tue, 20 Mar 2012 15:13:02 -0400 (EDT)
Date: Tue, 20 Mar 2012 15:13:02 -0400
To: Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>
Subject: Re: grub-probe seems to be having problems
Message-ID: <20120320191302.GH10301@caffeine.csclub.uwaterloo.ca>
References: <20120309154342.GY14853@caffeine.csclub.uwaterloo.ca>
	<4F5A2667.1000908@gmail.com>
	<20120309160538.GA14853@caffeine.csclub.uwaterloo.ca>
	<4F5A48CF.50607@gmail.com>
	<20120309183946.GB14853@caffeine.csclub.uwaterloo.ca>
	<20120309203757.GC14853@caffeine.csclub.uwaterloo.ca>
	<20120319212850.GE10301@caffeine.csclub.uwaterloo.ca>
	<4F685BC2.1030008@gmail.com>
	<20120320190235.GF10301@caffeine.csclub.uwaterloo.ca>
	<4F68D614.1090809@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <4F68D614.1090809@gmail.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 129.97.134.17
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
	Lennart Sorensen <lsorense@csclub.uwaterloo.ca>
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
X-List-Received-Date: Tue, 20 Mar 2012 19:13:10 -0000

On Tue, Mar 20, 2012 at 08:10:12PM +0100, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko wrote:
> The change in question isn't "non-powerpc", quite the opposite, it
> was to fix the install on powerpc Mac. Just different vendors use
> different boot methods.

Yeah I should have said ibm powerpc.

> Please try this:
> =3D=3D=3D modified file 'util/grub-install.in'
> --- util/grub-install.in    2012-03-10 11:33:52 +0000
> +++ util/grub-install.in    2012-03-20 19:08:57 +0000
> @@ -764,6 +764,12 @@
>          echo "  dd if=3D/dev/zero of=3D${install_device}"
>          exit 1
>              fi
> +        ofpath=3D"`$ofpathname "${install_device}"`" || {
> +        # TRANSLATORS: "device tree path" is the name of the device
> +            # for IEEE1275
> +        gettext_printf "Couldn't find IEEE1275 device tree path for
> %s.\nYou will have to set \`boot-device' variable manually.\n"
> "$dev" 1>&2
> +        exit 1
> +        }
>      fi
>=20
>      "$nvsetenv" boot-device "$boot_device" || {

That looks like it will work.

--=20
Len Sorensen

