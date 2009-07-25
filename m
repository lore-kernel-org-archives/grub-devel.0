Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MUpqV-0008IO-HS
	for mharc-grub-devel@gnu.org; Sat, 25 Jul 2009 18:36:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MUpqT-0008Hl-Eb
	for grub-devel@gnu.org; Sat, 25 Jul 2009 18:36:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MUpqP-0008H0-0Z
	for grub-devel@gnu.org; Sat, 25 Jul 2009 18:36:01 -0400
Received: from [199.232.76.173] (port=34168 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MUpqO-0008Gx-TF
	for grub-devel@gnu.org; Sat, 25 Jul 2009 18:35:56 -0400
Received: from mail-bw0-f217.google.com ([209.85.218.217]:36118)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MUpqO-0003Cs-Fg
	for grub-devel@gnu.org; Sat, 25 Jul 2009 18:35:56 -0400
Received: by bwz17 with SMTP id 17so1130184bwz.42
	for <grub-devel@gnu.org>; Sat, 25 Jul 2009 15:35:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=452RkC3lZFo7SQv732MFlYzNm/v7jY9xN7iwr1FvAqg=;
	b=nA5xUM+AU3uwlYr51HXeRDnAbZV/0f00rsB9nXE+s268aN7MkDt867U4rHCk3GUWS+
	m5fYlK/h5hKq3znWr5fgJdgDLurIF7BbLapGWVGADNuOO8/mUS2qk3OkFStmgb6F3t9+
	vSFYJngA/O0uwbHpYKWtOzFkCxTPp90sUmK8s=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=AHayaKdwGcRLKnnBAvFoOG6anSDNzTh2kgjsuSd7SFJXetpROTs1CkjOHff3N3JWG5
	ZavglQ+Nejc3kFKIQS6uclKQWpxs0LTYgOArsRlzL3wItpEl3FC9b815pXkN2WtoJGLy
	KNY4uFhdsp1zaTVbVgzplRBYpwYR1ftgSF9eo=
MIME-Version: 1.0
Received: by 10.204.76.199 with SMTP id d7mr1336891bkk.74.1248561354397; Sat, 
	25 Jul 2009 15:35:54 -0700 (PDT)
In-Reply-To: <1248559576.11389.33.camel@mj>
References: <1248454704.3510.67.camel@fz.local>
	<1248463471.3510.77.camel@fz.local> <20090725163636.GL12326@thorin>
	<d7ead6de0907250956j10e12acbl90c868c443bd6496@mail.gmail.com>
	<1248559576.11389.33.camel@mj>
Date: Sun, 26 Jul 2009 00:35:54 +0200
Message-ID: <d7ead6de0907251535v34e50f39w60149f89e3d1776b@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] fix an infinite loop with a corrupted pc partition table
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
X-List-Received-Date: Sat, 25 Jul 2009 22:36:01 -0000

> Links backwards between extended partition entries are more likely to be
> due to data corruption than due to buggy partitoning tools. =A0OK, if you
> want, let's support up to 10 backward links. =A0That's more than enough.
I remembered a compact algorithm for detecting loops of such kind I
will implement it and submit a patch and we'll see how really compact
it is

--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


