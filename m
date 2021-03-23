Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lOWB1-0005bh-Ob
	for mharc-grub-devel@gnu.org; Mon, 22 Mar 2021 21:49:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:48250)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ionic@ionic.de>) id 1lOWB0-0005ba-Tu
 for grub-devel@gnu.org; Mon, 22 Mar 2021 21:49:46 -0400
Received: from ionic.de ([2001:41d0:a:588b:1::2]:40229 helo=mail.ionic.de)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <ionic@ionic.de>) id 1lOWAy-0002Rf-Kb
 for grub-devel@gnu.org; Mon, 22 Mar 2021 21:49:46 -0400
Authentication-Results: root24.eu; spf=softfail (domain owner 
 discourages use of this host) smtp.mailfrom=ionic.de 
 (client-ip=217.92.117.31; helo=home.ionic.de; 
 envelope-from=ionic@ionic.de; receiver=<UNKNOWN>)
Received: from [192.168.0.46] (home.ionic.de [217.92.117.31])
 by mail.ionic.de (Postfix) with ESMTPSA id 17F2C4F00451
 for <grub-devel@gnu.org>; Tue, 23 Mar 2021 01:49:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ionic.de; s=default;
 t=1616464182; bh=7E6RxwtQeYzbseZ8ALq456ahvr3bGzfwZ9PDBPrtSOs=;
 h=To:References:From:Subject:Date:In-Reply-To:From;
 b=eyBo0PIzq89pFi7sRDg5vMmjfsemOcUOetrBqJlSX4jPis+sbYuKspnjdAbwqCIbO
 Hc6UqbFPyLKgTsDRxg5RrRm3Fwxkn8/PTPdXM2iqFxoZnkHrZhzlNE+ZLubgXaZmrB
 Km5A7mhgOlyJFENcVl4xQQB4RO9MUV7YLiH05BBE=
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <fdfaa6c8-3090-44c9-9748-2d77f482e717@www.fastmail.com>
From: Mihai Moldovan <ionic@ionic.de>
Subject: Re: [PATCH] Fix user-facing typo with an incorrect use of "it's"
Message-ID: <854c14c1-66ed-8a00-18de-644afcb01dfb@ionic.de>
Date: Tue, 23 Mar 2021 02:49:41 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.6.0
MIME-Version: 1.0
In-Reply-To: <fdfaa6c8-3090-44c9-9748-2d77f482e717@www.fastmail.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="frxm5knLtQlRF8sVnpLoRrER3CBhnAtx8"
Received-SPF: pass client-ip=2001:41d0:a:588b:1::2;
 envelope-from=ionic@ionic.de; helo=mail.ionic.de
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, NICE_REPLY_A=-0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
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
X-List-Received-Date: Tue, 23 Mar 2021 01:49:47 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--frxm5knLtQlRF8sVnpLoRrER3CBhnAtx8
Content-Type: multipart/mixed; boundary="HBePmH7ORiYISbRtjXYDYbFSZ43SxMbsS";
 protected-headers="v1"
From: Mihai Moldovan <ionic@ionic.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <854c14c1-66ed-8a00-18de-644afcb01dfb@ionic.de>
Subject: Re: [PATCH] Fix user-facing typo with an incorrect use of "it's"
References: <fdfaa6c8-3090-44c9-9748-2d77f482e717@www.fastmail.com>
In-Reply-To: <fdfaa6c8-3090-44c9-9748-2d77f482e717@www.fastmail.com>

--HBePmH7ORiYISbRtjXYDYbFSZ43SxMbsS
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: quoted-printable

* On 3/23/21 2:30 AM, Aru Sahni wrote:
> This is my first attempted contribution to Grub. Please let me know if =
I need to
> make any revisions or updates.

SOB, git-patch format, correct list and the bug is still around on the ma=
ster
branch... everything looks good. :)



Mihai


--HBePmH7ORiYISbRtjXYDYbFSZ43SxMbsS--

--frxm5knLtQlRF8sVnpLoRrER3CBhnAtx8
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature"

-----BEGIN PGP SIGNATURE-----

wsF5BAABCAAjFiEEbhHQj3UzgcdE8cg8H9Yu2W4lOocFAmBZSTUFAwAAAAAACgkQH9Yu2W4lOofR
XA/8DwexzQPliQov3ODR4bWq2PUtHiTLNkLtyEaAyJlY6LFqH0qI+VWsgG5hHneo+7Qf1OoRe+8X
2ub5X1fxS0mV9CrY9dVwYP7P8zvaPqER5XbnB+JinoSIel+zB33e1sxlkJdZDR7qq/YvQbuzNpG+
UcTczeArHosPyKsACaVNKWV/34I5ExoNgZPaulku01zIuTaYLCjhvnT+JOZCl76F2NUwQrwrr53p
ZaI0NXN31iu8Vdsrnyb+HT+5M0HJAaR7WXqSphEhOXWZ6DVnQruT9yUj/mtH9H7650qknvHqbY9p
YXPu9oecLac/NhGiZBX0NzhN/WvuUe7XnWpWk4Wi0Yb8xWB4QBOda6KOeN5ItA6Z7SlLPvMFX2mZ
YKyWo15DS5LikQQ/Xdx2XOfR9ZmweyY3GBZkvVBz4EmnsEyJtz6EPTDW8WDpGK3RCp4yeywwMjga
fRYjmJnGmbYJjog6aRwe4iXH5k0xiJ2v5iRwt7PiWXqZR1OKxG07OQxK+N3gRpSzfj7hItYuiaM7
Gx1C2V0NwWduEIs+WS/B2Nqg+YUh59KM7SlESvvSnHYGhUOS0WmCE1Hagn51wOGvFZM52hQJE3vC
3zNBeSfGCzy1UsTdWdzRXCKP6XPB8JvvYWt5cVtIt2dSOyE5ywEBa5LdzMAc9ZxdQq6KXW86Q37u
ZN0=
=8HYj
-----END PGP SIGNATURE-----

--frxm5knLtQlRF8sVnpLoRrER3CBhnAtx8--

