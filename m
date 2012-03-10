Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S6MY2-0006GB-EZ
	for mharc-grub-devel@gnu.org; Sat, 10 Mar 2012 08:41:26 -0500
Received: from eggs.gnu.org ([208.118.235.92]:46816)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1S6MY0-0006Fm-1v
	for grub-devel@gnu.org; Sat, 10 Mar 2012 08:41:25 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1S6MXy-0005Gb-96
	for grub-devel@gnu.org; Sat, 10 Mar 2012 08:41:23 -0500
Received: from mail-we0-f169.google.com ([74.125.82.169]:60319)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1S6MXy-0005GL-0G
	for grub-devel@gnu.org; Sat, 10 Mar 2012 08:41:22 -0500
Received: by werj55 with SMTP id j55so2343366wer.0
	for <grub-devel@gnu.org>; Sat, 10 Mar 2012 05:41:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=Ijr8OpoMXSK3tqulPn0w4oEZQreE2gS+S4epqewdxKY=;
	b=jVF808VditTpR/2/1db9+XxNcBd6cQue5G5ugYAM4GRkBuF7T2cthvEjrwY4VaswhT
	K5Z2iT0wVw3IEIYW3sVPet/iB4QQ+jmZ6uKmlzu8rj9I/BVSg36OT5wpJSr1KSzWL+Z9
	rWtZD2CQN01/qDdbqxCDrY67uIsh0gR3WABVf4kns+1LvWWtYxRsxhuETDidkMEUkhk1
	eYtsoeUFCdmtBK1zfSCzONtz9MTPJxK5N/bxbeBcuJiVcBT4coiXOdXt05kfY1/Ib63a
	wRr0pdeVV5Mrb/MA11jKRAzq8B7QsfVKC95N6KdPwTO8LMjrMJkLPnJsTMiQb3ypQzKx
	DHmw==
Received: by 10.216.134.19 with SMTP id r19mr3557605wei.66.1331386879933;
	Sat, 10 Mar 2012 05:41:19 -0800 (PST)
Received: from fedora.x201.phnet (60-68.203-62.cust.bluewin.ch. [62.203.68.60])
	by mx.google.com with ESMTPS id w14sm14489718wiv.11.2012.03.10.05.41.18
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sat, 10 Mar 2012 05:41:18 -0800 (PST)
Message-ID: <4F5B59FD.6070506@gmail.com>
Date: Sat, 10 Mar 2012 14:41:17 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0) Gecko/20120131 Thunderbird/10.0
MIME-Version: 1.0
To: Richard Laager <rlaager@wiktel.com>
Subject: Re: Remaining ZFS Changes for 2.00 (Was: Re: Freeze on 27 February)
References: <4F43C25C.2040106@gmail.com>
	<1329888906.16648.134.camel@watermelon.coderich.net>
	<4F45DDF0.2090908@gmail.com>
	<1330033617.3895.26.camel@watermelon.coderich.net>
	<4F4AC782.1090402@gmail.com>
	<1330322499.2901.5.camel@watermelon.coderich.net>
	<4F4BC95C.5040706@gmail.com>
	<1330371970.2901.34.camel@watermelon.coderich.net>
	<1331247110.6821.26.camel@watermelon.coderich.net>
In-Reply-To: <1331247110.6821.26.camel@watermelon.coderich.net>
X-Enigmail-Version: 1.3.5
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig5979BC4C270D3D030EEE0E7D"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 74.125.82.169
Cc: The development of GRUB 2 <grub-devel@gnu.org>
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
X-List-Received-Date: Sat, 10 Mar 2012 13:41:25 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig5979BC4C270D3D030EEE0E7D
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 08.03.2012 23:51, Richard Laager wrote:
> Index: grub/util/grub.d/10_linux.in
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> --- grub.orig/util/grub.d/10_linux.in	2012-03-08 14:06:00.641410243 -06=
00
> +++ grub/util/grub.d/10_linux.in	2012-03-08 15:30:53.557993000 -0600
> @@ -61,9 +61,9 @@ case x"$GRUBFS" in
>  	    GRUB_CMDLINE_LINUX=3D"rootflags=3Dsubvol=3D${rootsubvol} ${GRUB_C=
MDLINE_LINUX}"
>  	fi;;
>      xzfs)
> +	rpool=3D`${grub_probe} --device ${GRUB_DEVICE} --target=3Dfs_label 2>=
/dev/null || true`
>  	bootfs=3D"`make_system_path_relative_to_its_root / | sed -e "s,@$,,"`=
"
> -	LINUX_ROOT_DEVICE=3D"ZFS=3D${RPOOL}${bootfs}"
> -	GRUB_CMDLINE_LINUX=3D"boot=3Dzfs rpool=3D${RPOOL} bootfs=3D${RPOOL}${=
bootfs} ${cmdline} ${GRUB_CMDLINE_LINUX}";;
> +	LINUX_ROOT_DEVICE=3D"ZFS=3D${rpool}${bootfs}"
>  esac
> =20
>  title_correction_code=3D
And test your patches, please, in particular this one contains a syntax
error (missing ;;). It would take much more time for me to evaluate your
patches if I presuppose that you haven't even tested them as I can
conclude from this patch.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig5979BC4C270D3D030EEE0E7D
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk9bWf0ACgkQNak7dOguQgmaRAEAkC1AWqe99y3CqGn5rZxiSQJ7
3knK1wDIrWHiQ2zI43kBALH620FvADEOG+ARDpXG2CwbHqlDa12rsV2Iooehonec
=seJ8
-----END PGP SIGNATURE-----

--------------enig5979BC4C270D3D030EEE0E7D--

