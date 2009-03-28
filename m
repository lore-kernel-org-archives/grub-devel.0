Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LnhOQ-0006eU-Du
	for mharc-grub-devel@gnu.org; Sat, 28 Mar 2009 18:52:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LnhOP-0006dy-BF
	for grub-devel@gnu.org; Sat, 28 Mar 2009 18:52:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LnhOO-0006dJ-LJ
	for grub-devel@gnu.org; Sat, 28 Mar 2009 18:52:44 -0400
Received: from [199.232.76.173] (port=40960 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LnhOO-0006dB-Bg
	for grub-devel@gnu.org; Sat, 28 Mar 2009 18:52:44 -0400
Received: from yw-out-1718.google.com ([74.125.46.155]:9425)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mrsteveman1@gmail.com>) id 1LnhOO-0005Mi-3U
	for grub-devel@gnu.org; Sat, 28 Mar 2009 18:52:44 -0400
Received: by yw-out-1718.google.com with SMTP id 9so1033296ywk.66
	for <grub-devel@gnu.org>; Sat, 28 Mar 2009 15:52:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=q5fQ0+Rk4OgXo/iEe+S4gxlKN++55WgN6yd4MSA2X34=;
	b=PkwNw+8MNc6sxGM/Zza0/0ORhCeWwuUgIEwdbrkyVVGTqroS8YXYEFfnD0857wPMMO
	yNVRm5f20VdVhayK+H6vVPt3IRUsWKv30N3pQ8uN32FakSDredVgc9gIhBFqyPSfAUVX
	janaP5CWb6C9FT9P62DdDShLA+r3etztw6cX0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=XC17U3MXvIOY3xVyGPYyAD0DIZubxOJtpzW8KXm7sMq7+ID11ZwoS90metKIjxNQMw
	8eExUOf18sDe20uo/Xv53J+PdW0JQdj455k0ztJQVTTDLPGxdnAmxIxqsKQPE8i87goh
	gwRLC7Lv9IMfeec+nfYY4aFWgsKz+g7HSFgSw=
MIME-Version: 1.0
Received: by 10.100.239.11 with SMTP id m11mr2807812anh.83.1238280763212; Sat, 
	28 Mar 2009 15:52:43 -0700 (PDT)
Date: Sat, 28 Mar 2009 18:52:43 -0400
Message-ID: <4b0e68160903281552w7fe1d761oecf885e51f9efe6b@mail.gmail.com>
From: steve <mrsteveman1@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=0016368e24fc0605c9046635b52e
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Current state of grub2 encryption support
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
X-List-Received-Date: Sat, 28 Mar 2009 22:52:45 -0000

--0016368e24fc0605c9046635b52e
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

I have been following the past conversations about support for cryptoroot
and LUKS in grub2, concerning various patches and licensing issues, and i
would like to know what is the current status of the development process? Is
there a separate development tree i should be pulling the code from for
testing? Or is support for things like LUKS due to be merged into the main
tree sometime soon?

If there is no separate tree, does someone have a patch that will apply
cleanly to either the current trunk, or the last release 1.96?

Thank you
Steve
Xerces Partners

--0016368e24fc0605c9046635b52e
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

I have been following the past conversations about support for cryptoroot a=
nd LUKS in grub2, concerning various patches and licensing issues, and i wo=
uld like to know what is the current status of the development process? Is =
there a separate development tree i should be pulling the code from for tes=
ting? Or is support for things like LUKS due to be merged into the main tre=
e sometime soon?<br>
<br>If there is no separate tree, does someone have a patch that will apply=
 cleanly to either the current trunk, or the last release 1.96?<br><br>Than=
k you<br>Steve <br>Xerces Partners<br>

--0016368e24fc0605c9046635b52e--


