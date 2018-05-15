Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fIi8o-0007Jh-Gr
	for mharc-grub-devel@gnu.org; Tue, 15 May 2018 18:09:54 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37729)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <chris@colorremedies.com>) id 1fIi8l-0007HQ-Je
	for grub-devel@gnu.org; Tue, 15 May 2018 18:09:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <chris@colorremedies.com>) id 1fIi8h-00037s-DM
	for grub-devel@gnu.org; Tue, 15 May 2018 18:09:51 -0400
Received: from mail-ot0-x22c.google.com ([2607:f8b0:4003:c0f::22c]:40810)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <chris@colorremedies.com>)
	id 1fIi8h-00030G-58
	for grub-devel@gnu.org; Tue, 15 May 2018 18:09:47 -0400
Received: by mail-ot0-x22c.google.com with SMTP id n1-v6so2064833otf.7
	for <grub-devel@gnu.org>; Tue, 15 May 2018 15:09:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=colorremedies-com.20150623.gappssmtp.com; s=20150623;
	h=mime-version:sender:in-reply-to:references:from:date:message-id
	:subject:to:cc;
	bh=Dug1SY5PIaq2T5GfjovY3zcTH//umfP++0m5Y9sLerU=;
	b=oyc6QpSpY2JesFGD9s4cTGsMYY3Hb7Ko0UO/PvGADyuAD3dkW+/qbScjw8GTZIsP4U
	T3zBI6Cje5v92gAnrGVztidVbFtCVnqbinRf933ZGYtl2h1qaphKfIXfHN/6m8l+MWfv
	He5BlHvmiuhBtqKtMXGelQm3QjSC1vtsb5CKMX79OAqge2sgcBwQrbf+kst3nx02JC8X
	EL8/fXXIcPfkMCnS3NmYJx5yIuDEPnEchF4MXkEfForCyWg9nKucRETyYPv2yMTG+QLD
	nDRLRh6CG6evn0TGbg/wo3skUi6lcQ46ifBh9ZXpYk9sz5DbJGSPZVq9GhioTpABvZix
	GQGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:sender:in-reply-to:references:from
	:date:message-id:subject:to:cc;
	bh=Dug1SY5PIaq2T5GfjovY3zcTH//umfP++0m5Y9sLerU=;
	b=MdkMRkccxSmpj8vTMYjkyvE1rdUm5OJA3K0ATdI3OnFvEpuNi8CFQEFPugNH3YKB4W
	SziQ2VObg0d7MfypYRHniYhM9aCyFZsqeL/I7xFPjoDtTTMpFcGyW9xkFQm0eLoyT1Tt
	jfy9YH+t45Uf0C7bzkGfI/ELMvtmuN3s3mYRtmscLESb2CydYp1G6UV/c0LMEL/T0/sA
	bDvqnbWXvhGTs6r1uUHCY91bqxjoeujsRUoVlysykG+Kc1Dw+ZioAmjIkN2U6qd0iWg9
	x1F6KyaMweyUWUUm7LQXPH92VU5a8KzLjjV2YMKDcbzxK6oCHVN+a1dhAJWi7CgHAHUu
	rkoQ==
X-Gm-Message-State: ALKqPwekSupyfqBwomWLCEw3qC1uK4t6LnxUlFxDm5AkdXeH7swPqjUd
	O6MejrptN6yv84jO4bIxe2N3i+/wUY1y3A4TlfehnwTCbIY=
X-Google-Smtp-Source: AB8JxZrdr4wcc4eOTH1vBaQc20HwtRoGks6CTu72zL/NH+qcjFLmFVmr9aaLVCuZmuBnF7LtNBfddd4xABSXuRfJhAc=
X-Received: by 2002:a9d:7390:: with SMTP id
	j16-v6mr11159091otk.169.1526422186045; 
	Tue, 15 May 2018 15:09:46 -0700 (PDT)
MIME-Version: 1.0
Sender: chris@colorremedies.com
Received: by 2002:a9d:3784:0:0:0:0:0 with HTTP; Tue, 15 May 2018 15:09:44
	-0700 (PDT)
X-Originating-IP: [69.7.113.20]
In-Reply-To: <20180515123301.GB16845@router-fw-old.local.net-space.pl>
References: <CAJCQCtQVdBXPi-xPeZnCLxZ4phKjcCEBQy4Yd2mGKVobELyjvA@mail.gmail.com>
	<20180515123301.GB16845@router-fw-old.local.net-space.pl>
From: Chris Murphy <lists@colorremedies.com>
Date: Tue, 15 May 2018 16:09:44 -0600
X-Google-Sender-Auth: qun3ow4MJCSpzncTMa9PacLWI40
Message-ID: <CAJCQCtTvtRD=K-b+p-Kwn+hWfaUF2+6xU4pR7r+5UibtUKotkQ@mail.gmail.com>
Subject: Re: xfsprogs 4.16.0 format change, GRUB error unknown filesystem
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Chris Murphy <lists@colorremedies.com>, 
	The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4003:c0f::22c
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
X-List-Received-Date: Tue, 15 May 2018 22:09:52 -0000

On Tue, May 15, 2018 at 6:33 AM, Daniel Kiper <dkiper@net-space.pl> wrote:
> Hi,
>
> On Mon, May 14, 2018 at 01:12:27PM -0600, Chris Murphy wrote:
>> Hi,
>>
>> xfsprogs 4.16.0 defaults to enabling "sparse inode" which is not
>> compatible with GRUB.
>>
>> Downstream bug in Fedora, grub-probe fails so grub-install can't work;
>> and on systems with an already properly installed core.img with XFS
>> support, it can't read an XFS file system with this feature set.
>> https://bugzilla.redhat.com/show_bug.cgi?id=1575797
>>
>> Make them default
>> https://www.spinics.net/lists/linux-xfs/msg16598.html
>>
>> Change description, page 48
>> https://mirrors.edge.kernel.org/pub/linux/utils/fs/xfs/docs/xfs_filesystem_structure.pdf
>>
>> It'd be helpful to know the approximate time frame for getting this
>> fixed, to know whether for Fedora 29 /boot on XFS should be inhibited
>> until a proper tested patch for GRUB exists.
>
> Sorry, I do not have resources right now to do that. However,
> if somebody will post the patches I am happy to review them.

OK thanks for the update.

We appear to have a near term work around for the installer: if /boot
is XFS, then format with '-i sparse=0' which will avoid the problem.
Meanwhile / or /home still use the new default of sparse=1.


-- 
Chris Murphy

