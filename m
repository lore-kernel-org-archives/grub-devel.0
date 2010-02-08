Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NeIcJ-0005ZL-QP
	for mharc-grub-devel@gnu.org; Sun, 07 Feb 2010 20:40:47 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NeIcI-0005ZG-QQ
	for grub-devel@gnu.org; Sun, 07 Feb 2010 20:40:46 -0500
Received: from [199.232.76.173] (port=42766 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NeIcI-0005Z8-EZ
	for grub-devel@gnu.org; Sun, 07 Feb 2010 20:40:46 -0500
Received: from Debian-exim by monty-python.gnu.org with spam-scanned (Exim
	4.60) (envelope-from <kinpaa@gmail.com>) id 1NeIcH-000793-PK
	for grub-devel@gnu.org; Sun, 07 Feb 2010 20:40:46 -0500
Received: from mail-iw0-f172.google.com ([209.85.223.172]:46605)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <kinpaa@gmail.com>) id 1NeIcH-00078r-Hy
	for grub-devel@gnu.org; Sun, 07 Feb 2010 20:40:45 -0500
Received: by iwn2 with SMTP id 2so2568228iwn.10
	for <grub-devel@gnu.org>; Sun, 07 Feb 2010 17:40:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=RTYGmYtIvU7RGAWW2lwPfWeHlm8tB0P5Pnd1QWS32zs=;
	b=CUiH/bjBlPhmyXvkStDcyXDQys92VrgaCsUfPAejppBucFdPNPY4X0EhJTOmIXHa2s
	Wkiwx66l+7AzSehkU717VFRdVFl7l5QL3gXb8iKY0yVPxV9xsotNYFlf3leAU4XzcVqV
	xvq/hDyiAdB7BTVqZOtTd2ATz1m4YfiE9L110=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=XCp30sRVdEDE4rD6T0akCvNauE3vXTWfUd6N48nCPy6cFQFPZ3fONUVtimK8bOxcnK
	0/HC0hJd5SAmP8xO32IXPCdmpdaPl5GuWf2QzzJ4xG2TRwvnYD+v2SnFj6esQ5zH7LcW
	Vll9kYn1bdUn4MkenGcBYb20UukXE0hQZHN60=
MIME-Version: 1.0
Received: by 10.231.155.18 with SMTP id q18mr3566511ibw.80.1265593244250; Sun, 
	07 Feb 2010 17:40:44 -0800 (PST)
Date: Mon, 8 Feb 2010 07:10:44 +0530
Message-ID: <97c3ddb11002071740p2e8c6cf3ucb4361fd3d0a91b7@mail.gmail.com>
From: kiran pawar <kinpaa@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=001636d34255c0f551047f0ce3bb
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: regarding dividing video RAM
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 08 Feb 2010 01:40:46 -0000

--001636d34255c0f551047f0ce3bb
Content-Type: text/plain; charset=ISO-8859-1

Hi all,
  I am working on grub-1.97~beta4. As part of my academic project, I have to
divide video RAM so that only half of screen can show the grub and kernel
booting display messages.
  On searching I found that there is parameter like  height = 25 and width =
80.
  But on changing height or width value, screen is not divided as I want.
 Is there any way by which I can divide video RAM(0xb800) ? Also display the
messages in only lower half of the laptop screen(15.4") ?

--001636d34255c0f551047f0ce3bb
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hi all,<div>=A0=A0I am working on grub-1.97~beta4. As part of my=A0academic=
 project, I have to divide video RAM so that only half of screen can show t=
he grub and kernel booting display=A0messages.</div><div>=A0=A0On searching=
 I found that there is parameter like =A0height =3D 25 and width =3D 80.=A0=
</div>
<div>=A0=A0But on changing height or width value, screen is not divided as =
I want.</div><div>=A0Is there any way by which I can divide video RAM(0xb80=
0) ? Also display the messages in only lower half of the laptop screen(15.4=
&quot;) ?=A0</div>
<div><div><br></div></div>

--001636d34255c0f551047f0ce3bb--


