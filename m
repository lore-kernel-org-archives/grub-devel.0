Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YRJeU-0002Ns-Ft
	for mharc-grub-devel@gnu.org; Fri, 27 Feb 2015 07:04:18 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39143)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fajar@fajar.net>) id 1YRJeS-0002LV-AJ
	for grub-devel@gnu.org; Fri, 27 Feb 2015 07:04:17 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fajar@fajar.net>) id 1YRJeM-0007v6-P6
	for grub-devel@gnu.org; Fri, 27 Feb 2015 07:04:16 -0500
Received: from mail-ie0-f174.google.com ([209.85.223.174]:46185)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fajar@fajar.net>) id 1YRJeM-0007ux-LV
	for grub-devel@gnu.org; Fri, 27 Feb 2015 07:04:10 -0500
Received: by iecvy18 with SMTP id vy18so29781049iec.13
	for <grub-devel@gnu.org>; Fri, 27 Feb 2015 04:04:10 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type:content-transfer-encoding;
	bh=bRZW5xWN1c/0vQEobRCneie+nyou0cpvpL7rVLP1ewE=;
	b=GpdBHQGxyRNXBnZ3K5DWLx+KpgRHc9UpgkFRfMAtkUP8RG1BuImrk/2NXmMYi/XvWG
	wE0E9YARoesqsDGaEHxwmirsGls2uIVllZ/Gv/ljn6eNsQO9x/EEmtpApU3pTCGT2XC2
	tqMLq11DCJdLa67xT3be5+8j4WYHLEtRXgbp0dMxjuA9fuhIxgex7qTZIkQGVsOBcz6b
	Af1JWO3X/Onr/naOmtkgdsfKhnfjDVc6QmvCG8G1hirOgprEcWZC8lKPfe2RZHZIsNgb
	8kw+xmxUyEJ67h/4i0JwK/slJGeYFOB3Nhju2vmP2N4CT7nCOSETHsQBfk82T+qRftv9
	AKEw==
X-Gm-Message-State: ALoCoQmL6gyH/8x0iewZqrTCs1v4MaU+JI5NtLabyHi2kJ83I89cw9P+XxwsJKE+HrDDXqx6v6yy
MIME-Version: 1.0
X-Received: by 10.43.126.196 with SMTP id gx4mr15115747icc.40.1425038649837;
	Fri, 27 Feb 2015 04:04:09 -0800 (PST)
Received: by 10.36.106.8 with HTTP; Fri, 27 Feb 2015 04:04:09 -0800 (PST)
In-Reply-To: <54F05B72.3060503@gmail.com>
References: <CAG1y0sfR63XLP5dxoZjiBxFLEnoqv+-6HKAh-0G40TF21=y_qA@mail.gmail.com>
	<54F05B72.3060503@gmail.com>
Date: Fri, 27 Feb 2015 19:04:09 +0700
Message-ID: <CAG1y0sdb1WRnY+H2oXsmr5KoML4rphvNwDLAGA_DM4HNNvhWrw@mail.gmail.com>
Subject: Re: [PATCH] grub-extras/lua: add fs label to grub.enum_device
From: "Fajar A. Nugraha" <list@fajar.net>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.223.174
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
X-List-Received-Date: Fri, 27 Feb 2015 12:04:17 -0000

On Fri, Feb 27, 2015 at 6:56 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> On 27.02.2015 12:47, Fajar A. Nugraha wrote:
>>
>> +  lua_pushstring (state, label);
>
> What happens if label is NULL?

On my test it doesn't throw any errors.

Note that the new code was mostly copy-paste from the original fs->uuid cod=
e

###
 if (! fs->uuid)
   lua_pushnil (state);
 else
   {
...
###

New code on my patch:
###
+  if (! fs->label)
+    lua_pushnil (state);
+  else
+    {
...
###

so if label is NULL then it should not reach lua_pushstring (state,
label), but rather run lua_pushnil (state).

--=20
Fajar

