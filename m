Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lAh25-0006Ac-F8
	for mharc-grub-devel@gnu.org; Fri, 12 Feb 2021 17:35:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:57356)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eschwartz@archlinux.org>)
 id 1lAh1z-0006AA-4M
 for grub-devel@gnu.org; Fri, 12 Feb 2021 17:35:23 -0500
Received: from mail.archlinux.org ([2a01:4f9:c010:3052::1]:56528)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eschwartz@archlinux.org>)
 id 1lAh1u-0003K8-JD
 for grub-devel@gnu.org; Fri, 12 Feb 2021 17:35:18 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Glenn Washburn <development@efficientek.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=archlinux.org;
 s=dkim-rsa; t=1613169310;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=5FVpTbTbm7kefUthlfhMolRqRSdLbdVLnORDMuIQols=;
 b=dQoPH1zKVRoHCKTTUKCEVGgog03flQo2IKe3Z2ZYSnVraPGk4XcbYmANfBJbT36F0VQfSr
 cDUs5gE379dZ52nDFV308hrXTxNuUykhTINbUm4cZw8+k+JlQWgr9nYHC7kb4HmJpxks+2
 fcOB5+DAwP1NEufYEgXc8zsHKEIUJbbovFJIbg3hjq6+ZnzGhfiaJsMYUnUBqN75WO3iwr
 EYZeNeZ2/ti39MahUZP9JqBIFU6XtKRoj6IzYMN2b4w0NwdNsXkBm0JJUmiqIQBwTjOZzJ
 mkhRlZ2oTEfBZpH0QCV0yKzmyB5sO/ES3RpBpMJ5oLJP3y+WFV3d+15Wn8CK5nVrTEFURG
 hyTWzG00hfwfspcxtGYueLxnh/dopPYHIFMzrHQNrViwa0yE64PZWKjVyz4LYLriD68YG7
 u3cEqqz7jyhEyeTwLmlPvz6JXGKb3XxfKUnS9TZUQIC53z1p2yymQhJRTb45O310xeSL//
 5pQxYwWt7lbLk4VLt0i0woBcyjp0TZHFF0IFA09D8EZ9eF3XoYc+1IS3S4qOA/a4D7ophn
 8vzD2fqZdm7ixmMlr6nR2YvNAIh2K5xmPZ8/Fr03p+V+GEXN2uFAsiO2SoiGN5+0bq4REi
 lTJdlZOL8+OMr78mfTNRbiJyHAPaWaLwsMY156EH6pjtKCQ1z14Y0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=archlinux.org;
 s=dkim-ed25519; t=1613169310;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=5FVpTbTbm7kefUthlfhMolRqRSdLbdVLnORDMuIQols=;
 b=tz3lLY6oxaz5ID/HP0VukDgByLKMpJyPaGxlh/272FdWcOgGxtu9oP/As6y6aMX+B3+WTV
 /Ee5oSvJic1yrCBA==
References: <20210211215337.7cccb180@crass-HP-ZBook-15-G2>
 <1c9fe7c9-5bb9-3c6d-5282-adb1b405c7f1@archlinux.org>
 <20210212155813.3e967df1@crass-HP-ZBook-15-G2>
From: Eli Schwartz <eschwartz@archlinux.org>
Subject: Re: RFC: Grub project management
X-Clacks-Overhead: GNU Terry Pratchett
Message-ID: <babe7ea8-599f-93f4-b253-edda80fc1cc6@archlinux.org>
Date: Fri, 12 Feb 2021 17:35:05 -0500
MIME-Version: 1.0
In-Reply-To: <20210212155813.3e967df1@crass-HP-ZBook-15-G2>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="dXef3q0Bu4ycXhz8BtcdWy6r9lx7xHjbB"
Authentication-Results: mail.archlinux.org;
 auth=pass smtp.auth=eschwartz smtp.mailfrom=eschwartz@archlinux.org
Received-SPF: pass client-ip=2a01:4f9:c010:3052::1;
 envelope-from=eschwartz@archlinux.org; helo=mail.archlinux.org
X-Spam_score_int: -49
X-Spam_score: -5.0
X-Spam_bar: -----
X-Spam_report: (-5.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.569,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_PASS=-0.001,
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
X-List-Received-Date: Fri, 12 Feb 2021 22:35:23 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--dXef3q0Bu4ycXhz8BtcdWy6r9lx7xHjbB
Content-Type: multipart/mixed; boundary="OYpjfIjW86GivCpiNKvoZBV16zzZhoyfy";
 protected-headers="v1"
From: Eli Schwartz <eschwartz@archlinux.org>
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Glenn Washburn <development@efficientek.com>
Message-ID: <babe7ea8-599f-93f4-b253-edda80fc1cc6@archlinux.org>
Subject: Re: RFC: Grub project management
References: <20210211215337.7cccb180@crass-HP-ZBook-15-G2>
 <1c9fe7c9-5bb9-3c6d-5282-adb1b405c7f1@archlinux.org>
 <20210212155813.3e967df1@crass-HP-ZBook-15-G2>
In-Reply-To: <20210212155813.3e967df1@crass-HP-ZBook-15-G2>

--OYpjfIjW86GivCpiNKvoZBV16zzZhoyfy
Content-Type: text/plain; charset=utf-8
Content-Language: en-US-large
Content-Transfer-Encoding: quoted-printable

On 2/12/21 4:58 PM, Glenn Washburn wrote:
> There are two main parts to this work, the CI and the merge request
> automation. As I see it, your issue is not with the CI, but the merge
> requests.

Yes -- CI is indeed wonderful to have and should be implemented if
possible (which it always is, therefore it should always be implemented).=


> And you're right the merge request part is not ideal. There
> is redundancy, but I don't think its that big of a deal. There does
> come more confusion when determining what patch series version the merg=
e
> request is currently at and testing. This could be mitigated by having
> the title of the merge updated when the merge branch is updated or
> editing the merge request to use a new branch of the changes which has
> the version number in its name. Sure a few extra steps, but I don't see=

> it as too much to ask. Plus, we're putting the responsibility on the
> merge author and not project maintainers. And yes, someone can in bad
> faith abuse the system to waste maintainer time, but they'll quickly be=

> rooted out.
>=20
> Also, I was looking for a solution that didn't require me hosting
> anything and I don't know of a free hosted patchwork service. It looks
> like sourcehut fits the bill. Now I'm curious if there's a reason that
> GRUB isn't already using that service, even if unofficially. Perhaps,
> I'll look in to switching to that service.

https://libreplanet.org/wiki/FSF_2020_forge_evaluation

There are several interesting options for "we can do better than
savannah these days". Sourcehut is one of the software forges under revie=
w.

However as far as I know, there's no unified approach to this, so the
real question reduces back down to "why isn't there something,
regardless of what" -- and the answer is likely something along the
lines of "no one pushed for it, therefore inertia".

Aside: the evaluation is *very* critical of gitlab.com, though it
considers self-hosted gitlab CE should alleviate a bunch of the listed
concerns.

sourcehut and pagure are the likely contenders for a GNU/FSF endorsed
forge, and sourcehut is the only software forge I'm aware of *anywhere*
that considers mailing lists to be a/the core development workflow (and
therefore integrates a patchwork).

> I think a lot of the work done in my GitLab CI changes could be reused
> for other CI systems or we can use just the CI part of these changes.
> That GitLab repo should be setup already to trigger a CI pipeline
> whenever master changes (but only once the .gitlab-ci.yml file is in
> master).

Yeah, having a somewhat independent script to run CI builds is good, it
helps avoid getting locked into specific CI providers. :)

As we've seen from e.g.

https://www.theregister.com/2020/11/02/travis_ci_pricng/
https://news.ycombinator.com/item?id=3D25338983

Free CI is not guaranteed to stick around...

--=20
Eli Schwartz
Arch Linux Bug Wrangler and Trusted User


--OYpjfIjW86GivCpiNKvoZBV16zzZhoyfy--

--dXef3q0Bu4ycXhz8BtcdWy6r9lx7xHjbB
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature"

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEYEETBMCdNmKDQO7/zrFn77VyK9YFAmAnApkACgkQzrFn77Vy
K9YBZRAAlpR4gS9gO8wEFL2frYolPos6S12xbJevnVkAo4iVI95DO1JYTQj7j403
8z6mye+RAe5JqUWaCsj8sGgbHrZtbgzd5pkpg43K+S2q01Mc/G++MUFgsw9lW1Tg
fV6GH06TzNPSaV1YM657DHEHWfVsz04wLd/71mBc3xhnwpT2E7sSEfcSQ7m60404
e9E4R8BPeVErc1dmIsY4vpYC+5l5ttM6fnTctDHfM4ZZ5l4//fQDzpnTTI3spNo/
ybXo2YvC19dWtrm5XKfyrcN43w7HdC4jWGJUBK8jspLyGp5SLTSPNSwVQ+ziRtEB
r955B0mMIP12nFvHFnQ3rOeB+CenbgfgFy10PKobuheJ2vCAE/VwTC3DakyX43ip
esPnGFelSXKtfDyywtchCcDWXp6SeZoaIokJanwzzIVLAnOJzPdQB7paSJVINlSI
Tozbjo3WYw4EMpkDgsJnrXI4Yp1fjaML6hs0AAZzjIB/PeZJRAO11lRmqBkLCpCU
7RljvPfl4dxg4vFs0elB+iVBcWagpIuqurLTU5w1wSTT83ptBcfoB4ITX8fhkfya
+ig9/cdqyvKaOyEP8pWs4Q/s51ZKFZluR4sydeuHjZjuZEJcSA/gMNjTXMN+Ax2u
ldksNDEA0Ee4MVpO0jhgMCJy9SsGoLYYh0fqLxcVu+xtWTVD7OA=
=7rje
-----END PGP SIGNATURE-----

--dXef3q0Bu4ycXhz8BtcdWy6r9lx7xHjbB--

