Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kUx4K-0006tA-6S
	for mharc-grub-devel@gnu.org; Tue, 20 Oct 2020 15:13:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:36322)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eschwartz@archlinux.org>)
 id 1kUx4I-0006ss-IF
 for grub-devel@gnu.org; Tue, 20 Oct 2020 15:13:10 -0400
Received: from orion.archlinux.org ([2a01:4f8:160:6087::1]:37342)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eschwartz@archlinux.org>)
 id 1kUx4F-0006P7-Kn
 for grub-devel@gnu.org; Tue, 20 Oct 2020 15:13:09 -0400
Received: from orion.archlinux.org (localhost [127.0.0.1])
 by orion.archlinux.org (Postfix) with ESMTP id F221E1D3ADCB77
 for <grub-devel@gnu.org>; Tue, 20 Oct 2020 19:12:59 +0000 (UTC)
X-Spam-BL-Results: 
Subject: Re: GRUB 2.06 release
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=archlinux.org;
 s=orion; t=1603221179;
 bh=URzSdWTyjnn+DWJmDryPh5w49I78e2iyKBwVE9KhLok=;
 h=Subject:To:References:From:Date:In-Reply-To;
 b=aegx1opf3pgwpww5o6EWXWs6mUInbq//H5V4arCWHhPp99aR9dlT3su5jN99uo2Q9
 tfHwQjHqawklGxdVH7uwGTBM/ivq/FRauL2RD/fNdeGzfyQ6DiHViYa/CGCkt70VGz
 v+80Z533ExN9X/IoYkhtWt3KxNgrnm57cLZfIa5Ggnoyg+iE0ODRmtvKH3DkpLfmU+
 drpm4m3pVHlHEw9wwDbZsfsfQrElzdBGAPw1HjRirkR7nMgjDHzqPYHdycRYiZrRLr
 52LhbLLDDmIm3QXAr2WhMwFHviZ070WIiGeGrwN1bBod6Z1vNQpyTSXERypQSy0fTM
 AOrcK9QNiTgH28ADeI+7Qrn7/1LHO6lKjfYIw3hSdB9pCbZcYjkzJwOYG7n8Ty4S4t
 ROW7CJsNNwNC6YfLsfw6PVjRvVmJXX6OMsagx0aHy1YiCEDr4ZqNMh5dSHOCSqfBI+
 ZOHbl8x0U3Qa4+OU4skoJRbG4bQvnBQVbkrLkwGvYO0gEeK4SBC4pw9khhngCjjNVP
 +LuUEu43r38UoyVzrh95HEGqY1aI9KsX70wL3j3yjgnJMR8nbDumqh3Ur6sqO6TiR0
 NpfcVu0uzjTmmef/LDwxmZUa9KZSzrhY5uweRmw7+1QdJCX6G2Am2Jvva06AsyDmTP
 giJ16hw5L02xn6vOBcFqn4KM=
To: grub-devel@gnu.org
References: <20200219150138.sq76t2oyed6xa62y@tomti.i.net-space.pl>
 <20200303172603.2dm67gmy7ga7hj6k@tomti.i.net-space.pl>
 <20200311104735.3kzh5pqtln5h5dxq@tomti.i.net-space.pl>
 <20200316164129.vd2ujvqim3bcnzjt@tomti.i.net-space.pl>
 <20200422102440.jtb2qmvw7zt6t42n@tomti.i.net-space.pl>
 <20200529120729.4qa7bonugkkuannp@tomti.i.net-space.pl>
 <20200729174643.mlv6ip6jcf4bpcde@tomti.i.net-space.pl>
 <1b09ca4d-af2a-ffc3-21e5-cf5ea21d8138@akeo.ie>
 <20201020190002.24mlo6bt5fiu5q5b@jak-t480s>
From: Eli Schwartz <eschwartz@archlinux.org>
X-Clacks-Overhead: GNU Terry Pratchett
Message-ID: <d9b199e3-e2ae-3e32-935c-61749f869900@archlinux.org>
Date: Tue, 20 Oct 2020 15:12:49 -0400
MIME-Version: 1.0
In-Reply-To: <20201020190002.24mlo6bt5fiu5q5b@jak-t480s>
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature";
 boundary="aQvx5OWIVScCvd7gZ2tpnDLQaiZmGsbgt"
Received-SPF: pass client-ip=2a01:4f8:160:6087::1;
 envelope-from=eschwartz@archlinux.org; helo=orion.archlinux.org
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 20 Oct 2020 19:13:10 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--aQvx5OWIVScCvd7gZ2tpnDLQaiZmGsbgt
Content-Type: multipart/mixed; boundary="SHJSfQbzg6IzCWOmtXz7XN4ufTmUCRiWk"

--SHJSfQbzg6IzCWOmtXz7XN4ufTmUCRiWk
Content-Type: text/plain; charset=utf-8
Content-Language: en-US-large
Content-Transfer-Encoding: quoted-printable

On 10/20/20 3:00 PM, Julian Andres Klode wrote:
> On Mon, Oct 19, 2020 at 05:30:41PM +0100, Pete Batard wrote:
>> Just wanted to mention that the 2.06 release (btw, is GRUB jumping str=
aight
>> from 2.04 [1] to 2.06 then?) delay with the BootHole fixes is starting=
 to
>> create some issues as folks (e.g. Rescuezilla) have started to take up=
on
>> themselves to cherry pick from the BootHole patches and apply them to =
things
>> like GRUB 2.02, instead of simply upgrading to a new official release,=
 that
>> would include these fixes.
>=20
> That's a misunderstanding, nobody would upgrade existing OS to 2.06, yo=
u
> can't just upgrade the entire bootloader in a stable OS. You'd only
> upgrade the latest in-development version and cherry-pick fixes to old
> releases.

Well, only rolling release distros would.

I'd like to instead propose a third option though. grub could benefit
from a policy to fork off maintenance branches for CVE fixes, and all
distros would upgrade to 2.04.1 (or 2.02.1), then later on a couple of
rolling release distros would upgrade to 2.06 once it is released.


--=20
Eli Schwartz
Arch Linux Bug Wrangler and Trusted User


--SHJSfQbzg6IzCWOmtXz7XN4ufTmUCRiWk--

--aQvx5OWIVScCvd7gZ2tpnDLQaiZmGsbgt
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEvSewel70XCra9w4EhIGKaBmvSpsFAl+PNrEACgkQhIGKaBmv
Spt7dg/+JXhdwST8IMXJ2iCYbQy/xUcihHFg+uNcCuBGjA6xPK8yOpFMRpro7Jqj
18SszSQD6TVq6BdQzwhUIzMB9YxKqlqa5GqyhzwPO18PBdgo0/4o1aNpuKgL3d4g
DJhHOxJabhJxJwV6Xaxa2PFjF1tIrskSSHg27x9uzJKg+nX7LkxqKiyE9kOeRrWx
a3ZmJsbJamPWhONCpYbC6ldQBJr2EFd9rfVyTBexdy+gfPXlQkfkblTFJPBbT9OH
tzlQeGcgc3LR/zZCZ9DzbKUy4mIP4c3OLaFMnYjUTTd5+hD3ZrwOvaASFFIapPh4
qevZTxUk9w8++SlQwWPUWI0M0dnEnvMZP3wvgfx60ixP0zbxREzGFSnTGUs1jtWE
22kITc9ElrpCLDId9Rt0Td8AQ0Y52uYT6puFpsBbq/IFauGWtLCFm+RT3ukVWD/F
pxNDtZ2HKcb2/x7Mv57OSXk8EEEqWn6PJdsWmLH+8qHEr7Cui8NZfZdgs0OxpuZQ
CRU9/PTAhKTpiDd6f8Dk/2NQrBYP6vUGPZabh595RAxlWmr5j701Y+UGks/TuYZO
HnxsV9OxIyLEwoD8QWyzfDfuX6GO8eNluUoGRPffdspwXXuF2stHWwcLEW1lVJfx
e69aaJw1M6krCsnfFqp8ohI++bFr/URYZeUMv7WCv49TxGGDUIyJAjMEAQEKAB0W
IQRgQRMEwJ02YoNA7v/OsWfvtXIr1gUCX482sQAKCRDOsWfvtXIr1p53EACQh++l
TnvfcBsAJAoXiADmPVQJ+g5eiyS60ek0PwYZBSpFVcuZpiK5BWwol4bsmFmiZj97
kBvQX94BRHIRoKNXskSnDXRWGo7F3gPX3+hRh4AxrEgtbJl+qHbAKHy7L1JE3nrs
lCxHfS+lNhYli2IDJqD11wweWN3X8E1MO1NGpxG/0iuL8PukEw+AUj81DqUaDJEh
CyB6SbW5NfrIeVWSl0zmHHS1bXvYdZpBEzflIHVeGg5ROGhRT4oa1fICRAEmuq2i
kqxmeqiZcukOWNAV8DYtkTo0DZPuKpSEpbDh/fuk4NtGx3iyxkj5dAECH09q8P3D
RkBIr9cVqlBGMXIjSKSDtSakni3Hjk/dOP29BgOCttblix4hjqlod/bA9avQp+TQ
G/HRosE9jniphZSCmhLM45ApxPuXpPRjZDosatttpNNSoCuOTusCwxvxpmt7wErI
C5mZqmYW/Q1xaxFhQ7YBokt/yJ7vIf2dgiozPBLlVHl7jUXkg3iN78mT8itBVqDz
HGLiBQidAYfszgReJn+sC/zxnR8M0bb5gjeDVb38XPsZgNqaTaiQcdiKh86vh3w0
440hfUCX6OlFNJ4pZ76t2RJnwqYQzmPjY4T0vdV+Ntjt9lE7f7qcp8mfz+Q1HMsD
dp1qfTwr03wsH5ws8lkwa7KpCd4e6bNDDws+Cw==
=ipnl
-----END PGP SIGNATURE-----

--aQvx5OWIVScCvd7gZ2tpnDLQaiZmGsbgt--

