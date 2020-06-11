Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jjWFz-0006a7-81
	for mharc-grub-devel@gnu.org; Thu, 11 Jun 2020 19:05:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:58672)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eschwartz@archlinux.org>)
 id 1jjWFw-0006Z6-Vb
 for grub-devel@gnu.org; Thu, 11 Jun 2020 19:05:08 -0400
Received: from orion.archlinux.org ([2a01:4f8:160:6087::1]:43056)
 by eggs.gnu.org with esmtps (TLS1.3:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eschwartz@archlinux.org>)
 id 1jjWFu-0002XW-8h
 for grub-devel@gnu.org; Thu, 11 Jun 2020 19:05:08 -0400
Received: from orion.archlinux.org (localhost [127.0.0.1])
 by orion.archlinux.org (Postfix) with ESMTP id E55011CC12FEDF
 for <grub-devel@gnu.org>; Thu, 11 Jun 2020 22:58:56 +0000 (UTC)
X-Spam-BL-Results: 
Received: from [IPv6:2600:1700:57f0:ca20:763a:c795:fcf6:91ea] (unknown
 [IPv6:2600:1700:57f0:ca20:763a:c795:fcf6:91ea])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits))
 (No client certificate requested) (Authenticated sender: eschwartz)
 by orion.archlinux.org (Postfix) with ESMTPSA id 945571CC12FEDE
 for <grub-devel@gnu.org>; Thu, 11 Jun 2020 22:58:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=archlinux.org;
 s=orion; t=1591916336;
 bh=+fKjJI9X6yo3Y9HZ9G1+apK/tNo9hVlHEnRHhHh1hTI=;
 h=Subject:To:References:From:Date:In-Reply-To;
 b=SdtNw1pTohbETXYqPk9Pjrl7NGTwxbnLJDGno6pqrPiyqtHBZbJmyHvF9XpWHzU4T
 toPIh9/kLq7k80PAlPIArymJULxgPOO4KFMA6svnAPOweup/4uh3ZRBIl1P58Zhq9L
 2p4ThGCjAQWn7e9GA2K/F3ukSQwlcstQHnpB7+QgqJMFRkT8XIYCTa/u7rb92MXpe5
 Gw/AJD6lYlEQRqsv4kEulAWGnC0m9snUBYuRWvyJOFRcuJSdWpcVqIYl2P+ypi0Q3e
 erYvChQFcg0Tb9mwFnnq5TOX7xriJ0uNEfs2Fw/8NJDGolh6tBZ+wVslxHLiVO7DLd
 rrL/eVZN9N2/LkgpwgPFnvYB8AyVQAocqVv9EEB3pKKEPpQpBRBwSP5bZrH5MQeGpD
 e1cW3x6m4+h5cemCcRO6IAuOd9YgZ76XvRSZhM+kOjByYziiNcWD8lzcIrfHRdozK5
 l4PTJrfvXBiH0RA3loTIiZUxEFW0LThkV+wWkJAHRrBOA/2AL/gQilpFlCuQzYh1sr
 DxcQwopdqL036/RWittDmjwVRstXjf6996u2W2iOptr2K4q0UY11mAOfQ67heAOwBV
 QNXm7flQXIn+kz2oZ9qawdPA7e1WF8xtXqgazdC2uz45GRuSCf8fN2aNM3hqfhItsj
 CzdEu4kGzqYc/4FLSjg/lXZM=
Subject: Re: [PATCH] btrfs: disable zstd support for i386-pc
To: grub-devel@gnu.org
References: <20191105091949.29559-1-mchang@suse.com>
 <CAEaD8JOP8haYS3_ZatzNNGwfvKbHRq08kM1MmX2h4oSAMO_Wtg@mail.gmail.com>
 <20191107045504.GA4084@mazu>
 <CAEaD8JMMXS34MejD0QotKqUB98fzgODmn+Gs7xP5pc7NP+5EeA@mail.gmail.com>
From: Eli Schwartz <eschwartz@archlinux.org>
X-Clacks-Overhead: GNU Terry Pratchett
Message-ID: <fd0473e6-c0be-d927-10b0-1f1bfa7b1b82@archlinux.org>
Date: Thu, 11 Jun 2020 18:58:50 -0400
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.9.0
MIME-Version: 1.0
In-Reply-To: <CAEaD8JMMXS34MejD0QotKqUB98fzgODmn+Gs7xP5pc7NP+5EeA@mail.gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature";
 boundary="LC52fsOt2ggg4IiNW90B9WMmiGQmqJQW2"
Received-SPF: pass client-ip=2a01:4f8:160:6087::1;
 envelope-from=eschwartz@archlinux.org; helo=orion.archlinux.org
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
X-Spam_score_int: -53
X-Spam_score: -5.4
X-Spam_bar: -----
X-Spam_report: (-5.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 URIBL_BLOCKED=0.001 autolearn=_AUTOLEARN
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
X-List-Received-Date: Thu, 11 Jun 2020 23:05:09 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--LC52fsOt2ggg4IiNW90B9WMmiGQmqJQW2
Content-Type: multipart/mixed; boundary="llX2J4ttXv2HHFGPJJcctzsVRg3gPEGbm"

--llX2J4ttXv2HHFGPJJcctzsVRg3gPEGbm
Content-Type: text/plain; charset=utf-8
Content-Language: en-US-large
Content-Transfer-Encoding: quoted-printable

On 11/7/19 12:08 AM, Vladimir 'phcoder' Serbinenko wrote:
> On Wed, 6 Nov 2019, 20:55 Michael Chang, <MChang@suse.com> wrote:
>=20
>> On Wed, Nov 06, 2019 at 11:15:04AM -0800, Vladimir 'phcoder' Serbinenk=
o
>> wrote:
>>> Please don't do it this way. The right solution is to move it to sepa=
rate
>>> module and include zstd module when needed.
>>
>> I fully agree to work out a proper solution, but before that I think i=
t
>> is necessary to stop it from spread out going forward, as the running
>> system upgrading to new version could be affected and the consequence =
is
>> fatal - an unbootable system, qualified to be show stopper imho.
>>
> We don't do a release right now, so I don't think it's justified. Also
> increase in size can easily come from a compiler. If an increase in siz=
e
> can make system unbootable on upgrade, I'd rather be fixing this than j=
ust
> pepper over it.

Given grub 2.06 is on the horizon, is it time to re-evaluate this and
disable something known to be badly broken?

Failing that, is anyone working on making it a separate module? :)

--=20
Eli Schwartz
Arch Linux Bug Wrangler and Trusted User


--llX2J4ttXv2HHFGPJJcctzsVRg3gPEGbm--

--LC52fsOt2ggg4IiNW90B9WMmiGQmqJQW2
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEvSewel70XCra9w4EhIGKaBmvSpsFAl7ityoACgkQhIGKaBmv
SpsG1w//W25aS3x+7gvIzDgFCpa84K7RGsVzmQg0hBoFpz2/9rZeuGxKUnxZ5muJ
VUZUD0UssPY0Y6/dYBALfEpEMpu5ThfkESZ1YcG0Rf+zjJgq5YTNfTnghtGPgAMw
3L/E49xR2C7bAr6sPK/tsYDDsIQPwXvUXSaNMD0SmDvN8p71SbKNbbTiQU7v8yBf
tbQhTrUVKbBq623hXvUQR1UIUEC4Q8/t+mXaBF9R9Ku716c8pukKvmmI2EM2iQB3
38S55Po+fPe9094FhQDt57VK3cuaO4t6/vrFzWOieQtVYCj42B/AZo6LA0ATPmq2
JyBnJ3JvWkLs0H3a15zvow8gvywNWffD4iu5Ew9DqwIfe0iRefiZyDzpMjZQRd2o
DcGgJvpcKyuITBMAfXdjJtZKFGuqd04fmzFoeFP0vQPlBY7eHCi/oHDWZjnyMhAv
vfaC1BSI2bqxRded6sRsukHrlTYaECJDE4sQqfOhp/Un9Ie976tQqZ9gN7t+mMVs
JHodPllVMVhmSFnjCobLRDTg4ZpDEPosqlxKAbaL+g/UGsbxiuZ8/yJ3XdDycgU4
ohbNAZCHm/bmOWL1npxCsLnPgsH94vH+fSfK0DxHh5WjmxpyD8QGuUckde9t7eWe
EayavlhPVnDj2eTocEjAbDAGAMGSTziBSurxtFUVYZG6JHgiN6mJAjMEAQEKAB0W
IQRgQRMEwJ02YoNA7v/OsWfvtXIr1gUCXuK3KgAKCRDOsWfvtXIr1mKZEACvsZ/j
iUulzi9BURHJZHzWv6AavDqlmuCdgXqXopiSVEK4ACBHsySRun6o/UJItl1J4nQ7
kAgpa3ra+jzaP652uhxvRa77zXfUa+SqY2ZL+4AUvdeFj1QDhh105JJEH4wYDCKP
LRSuSGxjQ5kGppI799llOlM2ceFz7z7W/Sh0k3iAAugSgndhoxaHHjGCtxKRlzl7
uyXwJiEUdU+Vk19frgN7la4PyGKcEInVm9c2DSyZ3lgGIir0T2S+L/G6blxZEtW5
mnuQhsQARkE6px5hL3IbI0/QOlvk4vrUMBgHmal1pBQUVcwyqeHxsrkiJns3U9hF
zfzmACbpmSGmt5O1P0oEfnAqanW+1h3dGTC+Dh8BJpqpwqiHTJezA+IHGikCety6
c2Drv4vpCm7oFt79sAtPZbd99rq5ShW/ciqs0nLZSw4GEEg36Hhr2Wmb9gYb+i5f
UdZo7GAodTtWRGp42U411z/QlyQaqESjMEUeftPuI6qWa6ItqLx7bDeFLyfvoi6R
yidXmQAIskeeDTCAPRWXkOGbhEDa0jt9EK12sSRJEbyvij9SSiwB9TSGnHZpCtds
hiuwPFpQkj3vuDKwFYiYByadlLyYH6iy0lonZFcR0kKEX2Id4NYfuKNjeWw2HUqa
ijfciN/Zv9AYUN2S+2xB5VcMsd2O7eDD3Ja2nQ==
=W+WI
-----END PGP SIGNATURE-----

--LC52fsOt2ggg4IiNW90B9WMmiGQmqJQW2--

