Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pRY3m-00018o-3i
	for mharc-grub-devel@gnu.org; Mon, 13 Feb 2023 07:35:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1pRY3k-00017q-22
 for grub-devel@gnu.org; Mon, 13 Feb 2023 07:35:52 -0500
Received: from mout.gmx.net ([212.227.15.19])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1pRY3i-0005jq-2r
 for grub-devel@gnu.org; Mon, 13 Feb 2023 07:35:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net; s=s31663417;
 t=1676291745; bh=nQSegAUPzns+Om0+GPHMBizHqPhXd7Kv2S6Bnfr2gHs=;
 h=X-UI-Sender-Class:Date:From:To:Subject:References:In-Reply-To;
 b=C4qoK2+LCtqm1LmnbaqV1z2GbiD0b5NgnGXUTk7A0AG5Dqwq0u/j1vPfeJrGnJnkb
 H9YcrVC7vglTdTp0esOMgKJacD1CzkZ8SZWloVTd2cuXZECuskUNXiH8kvpOsxEfbm
 FPmi9gFKvCRFJzSW+OkThkPdAwfvm/VdLBEnbRXDSgC6/g3RGeiboDV3WhFYbIW87p
 tDOrBoA5kMidwRFBwhaSqL1jWuHhqIN45oIkyG1K9huM3xAX+cZp/gwZ45VDYDH/V4
 kaXRm6mxDJv/MYAyMyhO0zQfnLMLlodpiENlikmRyZFAJcrOoJi7Hk6WdKSDy8Tjh9
 Tm84gVabi2qAA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from scdbackup.webframe.org ([84.179.243.254]) by mail.gmx.net
 (mrgmx005 [212.227.17.190]) with ESMTPSA (Nemesis) id
 1N2E1M-1oQSVj0cko-013aRU for <grub-devel@gnu.org>; Mon, 13 Feb 2023 13:35:45
 +0100
Date: Mon, 13 Feb 2023 13:36:02 +0100
From: "Thomas Schmitt" <scdbackup@gmx.net>
To: grub-devel@gnu.org
Subject: Re: make check: grub-mkrescue fails missing unicode.pf2. Leftovers in
 /tmp
Content-Type: text/plain; charset="utf-8"
References: <2390390910396418887@scdbackup.webframe.org>
In-Reply-To: <2390390910396418887@scdbackup.webframe.org>
Message-Id: <5184391054734862635@scdbackup.webframe.org>
X-Provags-ID: V03:K1:afjgSxm92bpOafWPvXzl/ub55u0XD/bzXDFTAfiQiZH/j7o631g
 zek4VXTZrFdfEiS0hrQ/SZ93ekeweBlt5iOFQfYXOIcYWb6VizgqvTtyiCM/d6AThoarrGb
 sXJ6JD+6zIGY46XVem/tWamOeHgVpS3FdXkrI0U5opBnTgwPUxTdHwKokY8mOlrgPOgejP8
 2Xgv1LkZBc0zo+7NWIEAg==
UI-OutboundReport: notjunk:1;M01:P0:13IWACskGlM=;OanXqkhnvtpCYWTYND91zLrlxSW
 QTVwfw4zzS6oDJCtqujWe1q1cSZ+emEcoXcg/Lw5QlUjPx3pfR6hLCbH8riPPBp2m42eRk8hp
 QVpGvYPfCeJCs0hySVZXmh3jsj3QY5XklQ8CISvtjuKEWkt7HZ0JmjTT2Or12w2rA2lJl6uAa
 6oDwcKIj7ejkO9WzJBTjq+OSJM5OchJllAvIVh7J6UcG827SVc46v8mgEKFXB4uivGCkUEDHa
 pjYyMv24rg7zQhFCpyI/MEB9S4xQXjCP34R/O/8RrfFLc30kTrQnoZuKysBIe9wzeIhBRafrW
 3SPlQuanIxyvq/q39YtXnRF7pE9K6sYuMZQz60Vmew6UwrKVI8w8rqR10Yt+SDLFpUJyO1Sib
 YWCIH0Jah/t0K6QCSLO08tF6WP5YcvPWsqTDOzon5nstZ81CUq7NRwTb8VjtQx03hxFVyaGJA
 WtkymRdeza0KrLfD0Z2Bdm9atPSootB4s/iEAMKF2zczXKl3EKzeFqMqWx/5DmbC2Ynrtxuev
 MzBcN7CYM8tx6ajfsH3KX7Oao7EMvJ+C9TL/D3msnPBUIFNi85bvWU4yY5eDugPKrJ5/Vy2tg
 PXZDNiit9pzqtyKzyNOzNtMqspZrdDQoggnSx0kLJ2093wDVhZ3uNED0OyXR+Ow2LJPLghvZQ
 y4MHctH5DEnvsRSUJf5ivJ3Xc/LsgYTKr7RLdxON4S7hpNp+/6FTdtn9BiSEG/26DOUlBHxPe
 jMDVenotiJAl87OQX1/EBR3zq0db/bM4QG1u9TxtxnACtF9pqYqznxqV9eMWPi9t7GI4WrtYJ
 RRGIS2xAx+oSF1oG3FtlIOBQ6crzCDBSBRAUoHYIwMGxEX5gMwYi/lFeEdy7w7lbq+PwazI/L
 otkPz9DeiVXfu/2ebFQOLHBD4RwaktIHIPiYsLlmb5z/0Mhc8fiCXJmAuURebsrWQ4Ss0XE/e
 RccMRUYGg+Ght9X+78wLeQPkBis=
Received-SPF: pass client-ip=212.227.15.19; envelope-from=scdbackup@gmx.net;
 helo=mout.gmx.net
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 13 Feb 2023 12:35:52 -0000

Hi,

i have to correct a confused statement of mine:

> I suspect that ${files} comes from the "--files=" argument that is given
> to ./grub-shell by tests/util/grub-shell.in.

The "--files=" argument is given by tests/grub_func_test.in.


Meanwhile i verified that this argument is the origin of the wish for
file unicode.pf2 by changing it from
  --files="/boot/grub/fonts/unicode.pf2"="@builddir@/"unicode.pf2
to
  --files="/x=/home/thomas/x /boot/grub/fonts/unicode.pf2"="@builddir@/"unicode.pf2

This yields again the name of my existing /home/thomas/x before the
xorriso error message about unicode.pf2:

  Added to ISO image: file '/x'='/home/thomas/x'
  xorriso : FAILURE : Cannot determine attributes of source file '/home/thomas/projekte/grub_dir/grub/unicode.pf2' : No such file or directory


Have a nice day :)

Thomas


