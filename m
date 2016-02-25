Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aZCrv-00038k-NC
	for mharc-grub-devel@gnu.org; Fri, 26 Feb 2016 02:31:19 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37869)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cardoe@cardoe.com>) id 1aZ4NL-0001a4-T8
	for grub-devel@gnu.org; Thu, 25 Feb 2016 17:27:12 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cardoe@cardoe.com>) id 1aZ4NJ-00046X-0J
	for grub-devel@gnu.org; Thu, 25 Feb 2016 17:27:11 -0500
Received: from mail-yw0-x243.google.com ([2607:f8b0:4002:c05::243]:35197)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cardoe@cardoe.com>) id 1aZ4NI-00044k-RN
	for grub-devel@gnu.org; Thu, 25 Feb 2016 17:27:08 -0500
Received: by mail-yw0-x243.google.com with SMTP id u200so3194357ywf.2
	for <grub-devel@gnu.org>; Thu, 25 Feb 2016 14:27:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cardoe.com; s=google;
	h=subject:to:references:cc:from:message-id:date:user-agent
	:mime-version:in-reply-to:content-type;
	bh=qgsR10hv2WUVv/JIGgzx4LPkqUrFKE7sc9qo7rI9OLM=;
	b=LQcNEkx273yNu9agAFQvqp9Up87FnrpYF4wOh9x6Ms/9jl4OePEW9lCtcDMisyWGHU
	Sd2ynx17EBClXi6uUsvbYrT+IpkXwN15ZxukNUqn7bUWLOGUFwNEhEyDe4krFi69/wz/
	EuNpGLEQN80v3aCb1Y07ZrfjgvCtD6UtSrXlI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:cc:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-type;
	bh=qgsR10hv2WUVv/JIGgzx4LPkqUrFKE7sc9qo7rI9OLM=;
	b=fuZw6KyGhkmQT4CGBeEUb51dtt4+K6q/aBU9ZTW5h/9a81A7JduaXNByRxagMDWfjf
	5m4QbdFJ8pRKnfWaYVU3ztvurQzgHoPOD10mCZKVdWqdS//e7Ppx/d2ICRadUEiQeTbr
	GzYGtUx5ik2EhcQPmYco+4/n6MnWcgI57xdpV9zx2w0Z8u1ves/SGfBSEbfiOAf/q60w
	ZSSp9qiz8lnxvToLDWcGoUC2gWTgbYyrBGKtGtucL/+wwYRLFQfV/Sk4nt+Dy89nHn9g
	T7wcavQ6T2D/ZrmMuOtvaiLGC3ToTYVV5+iFr1YA7FgQpv3rxWxG4gpLnd5yFFJjJSOi
	iIBA==
X-Gm-Message-State: AG10YOQDDagqyH/ygQlDD/KzJwcb3NPbR1e5lPoI3/clwHtutCSoplLNSUfEZXsFLtS/qA==
X-Received: by 10.129.73.207 with SMTP id w198mr26870195ywa.223.1456439228129; 
	Thu, 25 Feb 2016 14:27:08 -0800 (PST)
Received: from doug-macbook.lan (c-68-34-224-206.hsd1.al.comcast.net.
	[68.34.224.206]) by smtp.googlemail.com with ESMTPSA id
	a65sm7631165ywg.38.2016.02.25.14.27.04
	(version=TLSv1/SSLv3 cipher=OTHER);
	Thu, 25 Feb 2016 14:27:05 -0800 (PST)
Subject: Re: [Xen-devel] [PATCH v2 4/4] arm64: update the introduction of xen
	boot commands in docs/grub.texi
To: fu.wei@linaro.org, grub-devel@gnu.org, arvidjaar@gmail.com,
	phcoder@gmail.com
References: <1456382355-24614-2-git-send-email-fu.wei@linaro.org>
	<1456382355-24614-5-git-send-email-fu.wei@linaro.org>
From: Doug Goldstein <cardoe@cardoe.com>
Message-ID: <56CF7FB3.8000901@cardoe.com>
Date: Thu, 25 Feb 2016 16:26:59 -0600
User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10.11; rv:38.0)
	Gecko/20100101 Thunderbird/38.6.0
MIME-Version: 1.0
In-Reply-To: <1456382355-24614-5-git-send-email-fu.wei@linaro.org>
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="3FR089UA16SmLHdNcU14QEGnbpBCpfCUI"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4002:c05::243
X-Mailman-Approved-At: Fri, 26 Feb 2016 02:31:17 -0500
Cc: xen-devel@lists.xensource.com, Ian.Campbell@citrix.com, jcm@redhat.com,
	julien.grall@linaro.org, leif.lindholm@linaro.org,
	linaro-uefi@lists.linaro.org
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
X-List-Received-Date: Thu, 25 Feb 2016 22:27:12 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--3FR089UA16SmLHdNcU14QEGnbpBCpfCUI
Content-Type: text/plain; charset=windows-1252
Content-Transfer-Encoding: quoted-printable

On 2/25/16 12:39 AM, fu.wei@linaro.org wrote:
> From: Fu Wei <fu.wei@linaro.org>
> -@deffn Command xen_linux file [arguments]
> -Load a dom0 kernel image for xen hypervisor at the booting process of =
xen.
> +@deffn Command xen_module [--nounzip] file [arguments]
> +Load a module for xen hypervisor at the booting process of xen.
>  The rest of the line is passed verbatim as the module command line.
> +Each module will be identified by the order in which the modules are a=
dded.
> +The 1st module: dom0 kernel image
> +The 2nd module: dom0 ramdisk
> +All subsequent modules: UNKNOW

Missing an 'N' at the end there. Probably worth mentioning that the
ramdisk is optional as well.

--=20
Doug Goldstein


--3FR089UA16SmLHdNcU14QEGnbpBCpfCUI
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG/MacGPG2 v2.0

iQJ8BAEBCgBmBQJWz3+1XxSAAAAAAC4AKGlzc3Vlci1mcHJAbm90YXRpb25zLm9w
ZW5wZ3AuZmlmdGhob3JzZW1hbi5uZXRBNTM5MEQ2RTNFMTkyNzlCNzVDMzIwOTVB
MkJDMDNEQzg3RUQxQkQ0AAoJEKK8A9yH7RvU9JgP/2ea0HhtDZiSgg+WZi/Gf3NR
zCtGTxvL9SVghOTwGkXEs3wmzxJRmCfPviagYSabDyQpG9bn902x1JxPHUMOeF0n
bnlaOPvLYLpVufiyIq3xSm2foGqrrHUSLCrrfYNcy5335Sgi5z5ZQSWMx4WzclVN
NVfFZDDJyjjcmSzIaijNspX2IehEt0gz5eoJO66MScwy++oM7GM8Ep/0/Bk2AoF4
6PYS9DbewASb9+sM+cA91BCL1TSNmniSnKh5Hn5R+W+6hDCILdud2u0kSk18DzA0
P4CgTjnEXrWJEZxhBaPbonIKjr6bgMcs0jrSIciar8+uj/MOMm3PeAvSj1ZFFhGw
XP3IByUYoemcvRPp3K0x37QITRdHgqS4oTs7OqZW8RYZibPkvtYTgXmeS3XcUdvz
1jHTyLOSIDXke9dfQUf+vgTRITTAhZnA+r50TkGht/yfC/lX+3n3uQUPb3rhocUg
iV46XJlRpMFosGQIC3eeo6iU/asMmkBgXSEIJAJnEDRZOV6ZHJ/aFDuY3OWtaCW5
G2bv2c4WshXOWyumQ4xPE/5hgtroURzPdaeyjAGu2PI6Puocx9C/iO8PBLZxzzfG
bl9PHTM1XqI4ElBbMCRIUSYPN1QAlDjhCL8ragXt31hCKh2KU/6EcZntAvvc/cR6
2j3EV+Tg5J2RCakC36Xj
=RILT
-----END PGP SIGNATURE-----

--3FR089UA16SmLHdNcU14QEGnbpBCpfCUI--

