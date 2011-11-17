Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RQr6f-0004Xc-4z
	for mharc-grub-devel@gnu.org; Wed, 16 Nov 2011 20:49:37 -0500
Received: from eggs.gnu.org ([140.186.70.92]:53437)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RQr6b-0004XU-Ml
	for grub-devel@gnu.org; Wed, 16 Nov 2011 20:49:34 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RQr6a-0000Kz-KM
	for grub-devel@gnu.org; Wed, 16 Nov 2011 20:49:33 -0500
Received: from mail-bw0-f41.google.com ([209.85.214.41]:58067)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RQr6a-0000Kv-DK
	for grub-devel@gnu.org; Wed, 16 Nov 2011 20:49:32 -0500
Received: by bke17 with SMTP id 17so1616391bke.0
	for <grub-devel@gnu.org>; Wed, 16 Nov 2011 17:49:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=EaGYkk7dUDSvuBxf4oama4Xs76Lon277XS8o0CV5ksE=;
	b=cUODNtCOoPMHn5nNMxFO2GKkRtmb1xZyhsce8gkP80MPpmCEPs2W/ZqD5GnMx3sKGT
	+/WyvVw0zlTBpKVXAEQgWnwa36nJFMJ41iicm26ImWqL23sysZ/Fn/EAdcPLPeqqjGPs
	ojJLMBbRsxfGV2g34qPAaU80kwdX9IkL+XDwk=
Received: by 10.205.132.16 with SMTP id hs16mr31127401bkc.7.1321494571444;
	Wed, 16 Nov 2011 17:49:31 -0800 (PST)
Received: from debian.x201.phnet (115-232.197-178.cust.bluewin.ch.
	[178.197.232.115])
	by mx.google.com with ESMTPS id e20sm512480fab.2.2011.11.16.17.49.29
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 16 Nov 2011 17:49:30 -0800 (PST)
Message-ID: <4EC4681E.1070104@gmail.com>
Date: Thu, 17 Nov 2011 02:49:18 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.23) Gecko/20111010 Iceowl/1.0b2 Icedove/3.1.15
MIME-Version: 1.0
To: Samuel Thibault <samuel.thibault@ens-lyon.org>, 
	The development of GRUB 2 <grub-devel@gnu.org>,
	xen-devel@lists.xensource.com
Subject: Re: [Grub2] Xen branches
References: <4EC45B57.80602@gmail.com>
	<20111117005949.GR4275@type.famille.thibault.fr>
In-Reply-To: <20111117005949.GR4275@type.famille.thibault.fr>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigC421A44E4F79C88FBD7A0766"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.214.41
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
X-List-Received-Date: Thu, 17 Nov 2011 01:49:35 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigC421A44E4F79C88FBD7A0766
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 17.11.2011 01:59, Samuel Thibault wrote:
> Nice!
Thanks.
> Vladimir '=CF=86-coder/phcoder' Serbinenko, le Thu 17 Nov 2011 01:54:47=
 +0100, a =C3=A9crit :
>> -network
>> -disks
> It can be useful to just re-use the drivers from Mini-OS, but you may
> want to reimplement them.
>
They don't seem to be difficult to implement judging from the spec. On
the other hand making MiniOS building system work nicely with ours
sounds like hell.
>> -loaders
> I strongly recommend to re-use libxc's code, and use my kexec code to
> actually switch from within the PV domain.
>
I'm not that far yet. But I've seen kexec call and I suppose it can be
used pretty straighforwardely.
> Samuel
>


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigC421A44E4F79C88FBD7A0766
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk7EaCcACgkQNak7dOguQglVKgD+P7ZezLKFW0oLnD5zU0aNugo9
IQNCbt5WI49dqWCE14gA/jL6Eu0jrz5yhs1MtxhDb2SUSqiAxdMdgcBWDsJGBNS9
=wes5
-----END PGP SIGNATURE-----

--------------enigC421A44E4F79C88FBD7A0766--

