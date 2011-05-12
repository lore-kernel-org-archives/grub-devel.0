Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QKWcx-0000cB-Rs
	for mharc-grub-devel@gnu.org; Thu, 12 May 2011 10:12:31 -0400
Received: from eggs.gnu.org ([140.186.70.92]:48772)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <vastone@gmail.com>) id 1QKWaf-0008Gs-DK
	for grub-devel@gnu.org; Thu, 12 May 2011 10:10:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <vastone@gmail.com>) id 1QKWab-0004l2-Az
	for grub-devel@gnu.org; Thu, 12 May 2011 10:10:09 -0400
Received: from mail-pz0-f41.google.com ([209.85.210.41]:33709)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <vastone@gmail.com>) id 1QKWab-0004jL-6E
	for grub-devel@gnu.org; Thu, 12 May 2011 10:10:05 -0400
Received: by pzk4 with SMTP id 4so1074242pzk.0
	for <grub-devel@gnu.org>; Thu, 12 May 2011 07:10:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:date:message-id:subject:from:to
	:content-type; bh=sxHdv5BmKy4op2ftUogjDJaTDXLCAdoEkI+AlUARzOQ=;
	b=CnJGLdXYMJijrMI0gae+V5bFDqG7O144rPTZmm9U1QuaYPGHIYS+fZBExbBmzNG5SP
	6ylmUzggCSnRnBi+6ql+1GSMXwG2sfcfYcsZfvuYTZwx7noDXG9Rwr+KavF86/eL28nF
	A9NyivIKqNAVJVM9pzQucpXjGDWvMflB1MGac=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=BqK89mEjq/sNCLjBpOkbqzaMpoIn1905rhQVJODe69jUFvvnlwaOoZBwp8TJmUCDaH
	gtK9jErbu+FWvNoZmpYNABDinuoHhLY+oIqS9Z/9hy8go9/LL9n7B/+KDyckJBmU59qb
	yUEmTrd5AF4gwxqrw+LL6sY038apcRUlzMbr0=
MIME-Version: 1.0
Received: by 10.68.12.132 with SMTP id y4mr344719pbb.296.1305209403682; Thu,
	12 May 2011 07:10:03 -0700 (PDT)
Received: by 10.68.57.6 with HTTP; Thu, 12 May 2011 07:10:03 -0700 (PDT)
Date: Thu, 12 May 2011 09:10:03 -0500
Message-ID: <BANLkTimQvy0=xZ78sEOFaY4=E4ejz+pM4g@mail.gmail.com>
Subject: Include os-prober in Grub2 builds
From: VastOne <vastone@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=bcaec5215f5bdd30db04a314be66
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.210.41
X-Mailman-Approved-At: Thu, 12 May 2011 10:12:30 -0400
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
X-List-Received-Date: Thu, 12 May 2011 14:10:14 -0000

--bcaec5215f5bdd30db04a314be66
Content-Type: text/plain; charset=ISO-8859-1

os-prober is a fork of the same in debian.  It is now included in Fedora
Repos ...

The Home page is listed here

http://kitenet.net/~joey/code/os-prober/

This is a critical piece of grub2 development that is needed to populate and
restore grub 2 when there are changes or issues.

I have tested it and confirm that it is as good as it's debian cousin

-- 
Thank you,

VastOne

--bcaec5215f5bdd30db04a314be66
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

os-prober is a fork of the same in debian.=A0 It is now included in Fedora =
Repos ...<br><br>The Home page is listed here<br><br><a href=3D"http://kite=
net.net/~joey/code/os-prober/">http://kitenet.net/~joey/code/os-prober/</a>=
<br>
<br>This is a critical piece of grub2 development that is needed to populat=
e and restore grub 2 when there are changes or issues.<br><br>I have tested=
 it and confirm that it is as good as it&#39;s debian cousin<br clear=3D"al=
l">
<br>-- <br>Thank you,<br><br>VastOne<br><br><br><br>

--bcaec5215f5bdd30db04a314be66--

