Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ms5Qw-00076V-Lr
	for mharc-grub-devel@gnu.org; Sun, 27 Sep 2009 21:53:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ms5Qv-00076Q-N4
	for grub-devel@gnu.org; Sun, 27 Sep 2009 21:53:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ms5Qr-00076C-3U
	for grub-devel@gnu.org; Sun, 27 Sep 2009 21:53:45 -0400
Received: from [199.232.76.173] (port=33041 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ms5Qq-000769-Vi
	for grub-devel@gnu.org; Sun, 27 Sep 2009 21:53:41 -0400
Received: from mail-pz0-f192.google.com ([209.85.222.192]:40158)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bergwolf@gmail.com>) id 1Ms5Qq-0005VO-I5
	for grub-devel@gnu.org; Sun, 27 Sep 2009 21:53:40 -0400
Received: by pzk30 with SMTP id 30so1946682pzk.24
	for <grub-devel@gnu.org>; Sun, 27 Sep 2009 18:53:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	bh=wsU6YQMbBqAOAVYv7McXxk1FGbOOTr4QnuCrc48u31g=;
	b=biowfx/8miZb3t8VSPHYIZO3JzZhHAO6o6i735lWdBx6tzXC7ary1l3rQ8drqYapz5
	pWjFkrgOIFoHQrivs4Gi0HsBrR27V0Lhc7h/nJg8HQ3mGu2s93dpLwCQDkuMka3PumB5
	QoelfG/EF2Gfa5Uu/CXfk32ShcoUrAf0eorjU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	b=h5eyEM3rRx9mwxLgkeCCiVmvyvVqoOyq/dSwziwhmiyZG/lKPFzGhnbVwdzSlJAvBT
	ftPIcw9tDuZC+4Eo8S/QMVU6XpJfjXUUieXjDhp/PUW0+e/N7dLOtYdJardvpfaiCXhU
	n6SfGrLR5HeMYVRRXj+SfnDoZx5dn+aV3S3Cw=
MIME-Version: 1.0
Received: by 10.115.102.16 with SMTP id e16mr4809392wam.202.1254102789622; 
	Sun, 27 Sep 2009 18:53:09 -0700 (PDT)
In-Reply-To: <20090927101804.GA22642@thorin>
References: <4ABBC1F5.70808@redhat.com> <20090924202146.GA16412@thorin>
	<20090924223810.GA2638@brong.net> <20090925140951.GA6318@thorin>
	<20090925150136.GQ13423@riva.ucam.org>
	<6149e97b0909262029w30fe3adcq591515f0f2b156c4@mail.gmail.com>
	<20090927101804.GA22642@thorin>
Date: Mon, 28 Sep 2009 09:53:09 +0800
Message-ID: <6149e97b0909271853g1de7abcage5356490e5a1d847@mail.gmail.com>
From: Peng Tao <bergwolf@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: Colin Watson <cjwatson@ubuntu.com>, Bron Gondwana <brong@fastmail.fm>,
	Ric Wheeler <rwheeler@redhat.com>,
	The development of BTRFS <linux-btrfs@vger.kernel.org>,
	Chris Mason <chris.mason@oracle.com>
Subject: Re: grub-0.97: btrfs multidevice support [PATCH]
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 28 Sep 2009 01:53:45 -0000

On Sun, Sep 27, 2009 at 6:18 PM, Robert Millan <rmh@aybabtu.com> wrote:
> On Sun, Sep 27, 2009 at 11:29:11AM +0800, Peng Tao wrote:
>> >
>> > It would be great if somebody could take up Edward's work and port it =
to
>> > GRUB 2. If nobody else does then I'd be interested in doing so myself,
>> > although I will not be able to start for a month or two from now.
>> Is there any guild lines for porting GPLv2 code to GRUB2? I've looked
>> at the GRUB2 wiki but very few things are documented there
>> (http://grub.enbug.org/). I'd like to see what it would take to port
>> the patches. If I can afford it, I'd like to try.
>
> I assume you mean GPLv2-only code (as opposed to GPLv2-or-later). First
> step would be to contact the copyright holders and ask them to relicense
> under v3-compatible terms (e.g. GPLv2-or-later). =C2=A0Chances are they d=
idn't
> chose these terms as an act of hostility, but were simply being zealous
> about allowing something before they knew what it is.
>
> If that doesn't work, we'll always have Par^W clean room
> (http://en.wikipedia.org/wiki/Clean_room_design).
Edward's patch (stage2/fsys_btrfs.c) is declared GPLv2-or-later. But
stage2/btrfs.h (which is extracted from btrfs-progs) is GPLv2-only. At
the point, we only need a clean room for btrfs.h, right?
And I'm not sure what a clean room design in GRUB2 looks like. Is
there an example?
>
> --
> Robert Millan
>
> =C2=A0The DRM opt-in fallacy: "Your data belongs to us. We will decide wh=
en (and
> =C2=A0how) you may access your data; but nobody's threatening your freedo=
m: we
> =C2=A0still allow you to remove your data and not access it at all."
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Cheers,
Peng Tao
State Key Laboratory of Networking and Switching Technology
Beijing Univ. of Posts and Telecoms.


