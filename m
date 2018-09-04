Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fxIhM-0000xY-BH
	for mharc-grub-devel@gnu.org; Tue, 04 Sep 2018 17:17:20 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51824)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <scdbackup@gmx.net>) id 1fxIhJ-0000qq-R4
	for grub-devel@gnu.org; Tue, 04 Sep 2018 17:17:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <scdbackup@gmx.net>) id 1fxIhG-0007VD-Gq
	for grub-devel@gnu.org; Tue, 04 Sep 2018 17:17:17 -0400
Received: from mout.gmx.net ([212.227.17.20]:39475)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <scdbackup@gmx.net>) id 1fxIhG-0007Op-3J
	for grub-devel@gnu.org; Tue, 04 Sep 2018 17:17:14 -0400
Received: from scdbackup.webframe.org ([87.167.203.125]) by mail.gmx.com
	(mrgmx102 [212.227.17.168]) with ESMTPSA (Nemesis) id
	0McPvw-1gEpXt1ky8-00Hfg9 for <grub-devel@gnu.org>;
	Tue, 04 Sep 2018 23:17:05 +0200
Date: Tue, 04 Sep 2018 23:17:22 +0200
From: "Thomas Schmitt" <scdbackup@gmx.net>
To: grub-devel@gnu.org
Subject: Re: grub-mkrescue: Option --core-compress is in help text but not
	recognized
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
References: <14565791396931514793@scdbackup.webframe.org>
In-Reply-To: <14565791396931514793@scdbackup.webframe.org>
Message-Id: <10157791403870221410@scdbackup.webframe.org>
X-Provags-ID: V03:K1:WH2BVV0VWWW9VJ1qrU/mQKfcKXoZ2lQxNCvzSRYTRtAByc7Yi7w
	bwgtq1sZP/swvjfD0MpI948GReGYiVM0588lVqx5lBARi+bc9FeJRi14rQt74UwycokMejB
	rppVUhRvwoOTTJfOhJI8rFQOy71xTdhyB41MJtclhrK6wuXgcARYx9OH6qkXuXfR2qXH20w
	a4rP22JKjzOWoTNc0AuLg==
X-UI-Out-Filterresults: notjunk:1;V01:K0:RiwW0YkrSw4=:ftOrmQZZKi3AoemvOByitQ
	F7U21abf634ZVKkLbAIi+YfKWiaOsJuHeTKVlZDjdWBFRzY1djs93EjoJkAY60NfUvOw+JmNA
	PnVwHFOWTISwkrOr5gwCAFm9AWsoB3eiH4OGDayI9KKiwLATneLBvzfkgzeIYYwhMHfnb9647
	wpnPI0/I31FZwnsGI1TjVqix7GewpVFs2JP5GskIDnzgXdH42lG3a6Juyxo85CD5xU+uh7u2Q
	RjKn4O2+8TF5W6tz1B3h6wHlYaMJEFocbWnX9ZgYgbfxPcThaX3YTRS8T+LkZ09htgmyBL/0/
	Gw6Ybugt1dSdA5gaP7vMw6DEKDOmEn+kgxlFSCxoI98PThHfIha1PlPOwYMi9DvYKiaBKqk36
	+Htll1gIrtBkuGrje7gQ48sBiG/b1x4qgHhmnvxFHBw83uhkTIBLT1S+6a1DXVU6g59pb4QgU
	aA5wxxOE/aHb1jpxCK/UfWZrWzk3IuJ2LvJYl92fzCSzhCYhtsjale+nO3nIwM0udwpEbLrFm
	t/wfynkEMCpB8fnoAT9wvellvUy3cihn87iN2u2p00lwtUdSlyJrJQut1BrKShEobucaFtcwO
	o1JTotvbAaDUTH3gIIUmNfUgCZ9vu6HMhP3k/oEtYduSICiWgrC27WVMDwT7N3guVrr0ZUVD9
	iIzwFuIkwyQb1oDvewRhFshAp+t1z+yFwLUOBp/0PwUYyKAoxoqwtgOY+v4WUZX5+uzX2hKf6
	edu0LklXhiKX6dwiyaZ6IsozhTShz5pjEg6+Y6rAnpBEXEXCe99kIg7CBZZSbc3Kf2VHATxTX
	E2KTsXS
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 212.227.17.20
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 04 Sep 2018 21:17:18 -0000

Hi,

can it be that in commit f23bc65103d045f899f02ade6dd9d1f964cdb707
  "Transform -C option to grub-mkstandalone to --core-compress available"
it was forgotten to change the old 'C' to
GRUB_INSTALL_OPTIONS_INSTALL_CORE_COMPRESS in grub_install_parse() of
util/grub-install-common.c ?

At least the function understands the arguments of --core-compress but
only if key is 'C' rather than GRUB_INSTALL_OPTIONS_INSTALL_CORE_COMPRESS.
The function recognizes the other options by their long enum names.


Have a nice day :)

Thomas


