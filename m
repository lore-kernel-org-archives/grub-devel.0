Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dmwZ4-0002ie-V3
	for mharc-grub-devel@gnu.org; Wed, 30 Aug 2017 02:33:26 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39013)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@suse.de>) id 1dmwZ3-0002iX-OO
	for grub-devel@gnu.org; Wed, 30 Aug 2017 02:33:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <agraf@suse.de>) id 1dmwYy-0002E5-1y
	for grub-devel@gnu.org; Wed, 30 Aug 2017 02:33:25 -0400
Received: from mx2.suse.de ([195.135.220.15]:59189 helo=mx1.suse.de)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <agraf@suse.de>) id 1dmwYx-0002Dh-Qz
	for grub-devel@gnu.org; Wed, 30 Aug 2017 02:33:19 -0400
X-Virus-Scanned: by amavisd-new at test-mx.suse.de
Received: from relay1.suse.de (charybdis-ext.suse.de [195.135.220.254])
	by mx1.suse.de (Postfix) with ESMTP id 3C6A1AE8D;
	Wed, 30 Aug 2017 06:33:18 +0000 (UTC)
Content-Type: text/plain;
	charset=us-ascii
Mime-Version: 1.0 (1.0)
Subject: Re: [PATCH v5 0/2] efi: Free memory on exit
From: Alexander Graf <agraf@suse.de>
X-Mailer: iPhone Mail (14G60)
In-Reply-To: <20170829220524.GA19370@router-fw-old.local.net-space.pl>
Date: Wed, 30 Aug 2017 08:33:17 +0200
Cc: grub-devel@gnu.org, elliott@hpe.com, mchang@suse.com, phcoder@gmail.com,
	Leif Lindholm <leif.lindholm@linaro.org>
Content-Transfer-Encoding: quoted-printable
Message-Id: <0CCE6352-D4AA-4758-9622-8EA9B26A1E08@suse.de>
References: <20170829192648.55830-1-agraf@suse.de>
	<20170829220524.GA19370@router-fw-old.local.net-space.pl>
To: Daniel Kiper <dkiper@net-space.pl>
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x (no
	timestamps) [generic] [fuzzy]
X-Received-From: 195.135.220.15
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
X-List-Received-Date: Wed, 30 Aug 2017 06:33:26 -0000



> Am 30.08.2017 um 00:05 schrieb Daniel Kiper <dkiper@net-space.pl>:
>=20
>> On Tue, Aug 29, 2017 at 09:26:46PM +0200, Alexander Graf wrote:
>> When exiting grub, we currently leave the heap allocated. This means that=
 if we
>> exit and rerun grub, after a few iterations we can run into memory shorta=
ge.
>=20
> Hmmm... Which one should I review? v3, v4, v5 or maybe I should wait for v=
6?

v5 is good, please review that one.

Alex

>=20
> Daniel


