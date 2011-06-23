Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QZk1X-00067p-3K
	for mharc-grub-devel@gnu.org; Thu, 23 Jun 2011 09:32:47 -0400
Received: from eggs.gnu.org ([140.186.70.92]:41023)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QZk1S-00066b-2p
	for grub-devel@gnu.org; Thu, 23 Jun 2011 09:32:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QZk1P-0002pG-Of
	for grub-devel@gnu.org; Thu, 23 Jun 2011 09:32:41 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:54506)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QZk1O-0002p5-M4
	for grub-devel@gnu.org; Thu, 23 Jun 2011 09:32:39 -0400
Received: by wyg36 with SMTP id 36so1583389wyg.0
	for <grub-devel@gnu.org>; Thu, 23 Jun 2011 06:32:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=pnwPeJKcJ1K/QG3EVCqU3a0Z2zrgfpgaggommsYTMt0=;
	b=ZoQyUZSgq103YSkHhhWJ9AnJdWtSPPiPZ+grjn5QtSukPfu4VpdUL5NvzalREz1u1b
	k+rigVSVkZy6lxlJldPs94DstJaDtj71seP1QtgE3h0J0CpoDmcSV6j13ivXF+BkxGXx
	0hwJm9ALP6CfgSDHSV7jO+Xv/Kt2SCKqp9nmI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=nR1CL1LwMfkxpFEvi1jC7nHuQASD4dRVv1q9bBVNf5KxeqoVil4fN0DORIn9x063Gl
	vGie+mAO5Kjvavqpi/P4/xCVOu13zjH3BY/NLXBbGOUmsQtdeFqvSOhykGVfN2h0Ra9U
	EV5FOZultvgsIXrWQaVNSvhhJSFETq+0Qd6Ys=
Received: by 10.216.235.33 with SMTP id t33mr1934585weq.6.1308835957121;
	Thu, 23 Jun 2011 06:32:37 -0700 (PDT)
Received: from debian.x201.phnet (183-81.62-81.cust.bluewin.ch [81.62.81.183])
	by mx.google.com with ESMTPS id l53sm864709weq.23.2011.06.23.06.32.35
	(version=TLSv1/SSLv3 cipher=OTHER);
	Thu, 23 Jun 2011 06:32:35 -0700 (PDT)
Message-ID: <4E034071.9040205@gmail.com>
Date: Thu, 23 Jun 2011 15:32:33 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.17) Gecko/20110606 Iceowl/1.0b2 Icedove/3.1.10
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Grub2 can not detect usb disk
References: <4E030EF9.4060907@163.com>
In-Reply-To: <4E030EF9.4060907@163.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigD6EEAE33C2A3628D569AF8F4"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.169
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
X-List-Received-Date: Thu, 23 Jun 2011 13:32:43 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigD6EEAE33C2A3628D569AF8F4
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 23.06.2011 12:01, Cui Lei wrote:
> Hi all,
> I had build a coreboot with grub-1.98 as payload and I can use it to
> boot ubuntu11.04. Now I want to use it to boot
> the ubuntu11.04 liveUSB, but it seems the usb device can not be detecte=
d
> or grub don't do that, because when I
> type "ls", just get "memdisk" and "ata0". I don't know which module I
> need to add in.
usbms and uhci or ohci depending on USB controller
>  In addition, where can I get
> the detail about those grub2' modules ?
>
> BRs,
>
> Rock.
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigD6EEAE33C2A3628D569AF8F4
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk4DQHEACgkQNak7dOguQgmBNAD/WrrF0j2jyajGvFCFazj6ieed
t9hOxFGSSgtNNBU36zgA/jv0Hum+VlKs5iq70LCUWOdsyyuNLjCQub8Wcockbato
=solz
-----END PGP SIGNATURE-----

--------------enigD6EEAE33C2A3628D569AF8F4--

