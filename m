Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZK9e5-0006hi-Uo
	for mharc-grub-devel@gnu.org; Tue, 28 Jul 2015 14:30:34 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35467)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZK9e3-0006hA-A1
	for grub-devel@gnu.org; Tue, 28 Jul 2015 14:30:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZK9e0-0000bq-4C
	for grub-devel@gnu.org; Tue, 28 Jul 2015 14:30:31 -0400
Received: from mail-lb0-x22e.google.com ([2a00:1450:4010:c04::22e]:34218)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZK9dz-0000bZ-Rd
	for grub-devel@gnu.org; Tue, 28 Jul 2015 14:30:28 -0400
Received: by lbbzr7 with SMTP id zr7so80602357lbb.1
	for <grub-devel@gnu.org>; Tue, 28 Jul 2015 11:30:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type:content-transfer-encoding;
	bh=ZMyfGvgh4iGoNYXZjAYlayOaN01ogGztQhNwaOf3vho=;
	b=V/tbLqZX1ABqtRvAjUBBSRi3tL/7I8hUpBArcLIt4ZxcBI0cdRPRfSxNhBEj+QduOH
	cRO2xeMpZvFo1v2L9ZQO1K6lLbWWWEVkET8AySABA5D/N8c5kBNE5IUFA0aKW605LdM1
	AG5S4Ha41UA7ceed0+7isk2f8aKdp9h0AB2Eh+OiN3DrhlQs1moWSYjDhI6VoMY/rJWJ
	31oyKiFP5lI+xVVl4vNpTx6NXhq5odgiWPWn+1M2iDCrLnG1N2cKGIpNg7dlzfb3sjLP
	7hjLXfIXPL4C0MqmItAN+6nILtIHuJjBH45SNwwoJm2lG3ZF9evdhGxyDf8Ww6PbJgj6
	zQjA==
X-Received: by 10.112.47.73 with SMTP id b9mr34274504lbn.46.1438108226995;
	Tue, 28 Jul 2015 11:30:26 -0700 (PDT)
Received: from opensuse.site (ppp91-76-6-204.pppoe.mtu-net.ru. [91.76.6.204])
	by smtp.gmail.com with ESMTPSA id
	lm12sm4773115lac.11.2015.07.28.11.30.26
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Tue, 28 Jul 2015 11:30:26 -0700 (PDT)
Date: Tue, 28 Jul 2015 21:30:24 +0300
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: Jeroen Oortwijn <oortwijn@gmail.com>
Subject: Re: Be File System identified as bfs
Message-ID: <20150728213024.21f27a1f@opensuse.site>
In-Reply-To: <CACRch+Y1Y5gAkwAZ62m9qWp84cxfwd8Y_3zmrc-18u5NUDTzLg@mail.gmail.com>
References: <CACRch+Y1Y5gAkwAZ62m9qWp84cxfwd8Y_3zmrc-18u5NUDTzLg@mail.gmail.com>
X-Mailer: Claws Mail 3.11.0 (GTK+ 2.24.28; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::22e
Cc: grub-devel@gnu.org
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
X-List-Received-Date: Tue, 28 Jul 2015 18:30:32 -0000

=D0=92 Tue, 28 Jul 2015 19:10:39 +0200
Jeroen Oortwijn <oortwijn@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:

> Hello,
>=20
> Currently Grub identifies the Be File System as 'bfs'.
> In Linux however, 'bfs' refers to the Boot File System [1] and 'befs'
> refers to the Be File System.
>=20
> As a result, the os-prober utility (which uses grub-probe)

where do you see it?

fs_type () {
        if (export PATH=3D"/lib/udev:$PATH"; type vol_id) >/dev/null 2>&1; =
then
                PATH=3D"/lib/udev:$PATH" vol_id --type "$1" 2>/dev/null
        elif type blkid >/dev/null 2>&1; then
                blkid -o value -s TYPE "$1" 2>/dev/null
        else
                return 0
        fi
}x	=09

>                                                             doesn't
> correctly recognize the Be File System. And because the grub-mkconfig uti=
lity
> uses os-prober to detect other operating systems, it will never add a Hai=
ku
> installation to the Grub menu.
>=20
> I see two ways of fixing this:
> 1) Modify Grub's Be File System module [2] to identify it as 'befs'.
> 2) Modify os-prober to assume 'befs' on Linux systems when grub-probe
> returns 'bfs'.
>=20
> I would prefer option 1, but what are your thoughts?
>=20
>=20
> Kind regards,
>=20
> Jeroen Oortwijn
>=20
> [1] https://en.wikipedia.org/wiki/Boot_File_System
> [2] http://git.savannah.gnu.org/cgit/grub.git/tree/grub-core/fs/bfs.c


