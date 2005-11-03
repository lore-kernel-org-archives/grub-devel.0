Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EXWRB-0002NJ-Ei
	for mharc-grub-devel@gnu.org; Wed, 02 Nov 2005 23:10:53 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EXWRA-0002N7-Fr
	for grub-devel@gnu.org; Wed, 02 Nov 2005 23:10:52 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EXWR9-0002Mk-Nn
	for grub-devel@gnu.org; Wed, 02 Nov 2005 23:10:52 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EXWR9-0002Mg-Gh
	for grub-devel@gnu.org; Wed, 02 Nov 2005 23:10:51 -0500
Received: from [64.233.184.195] (helo=wproxy.gmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EXWR9-0007ME-Ey
	for grub-devel@gnu.org; Wed, 02 Nov 2005 23:10:51 -0500
Received: by wproxy.gmail.com with SMTP id i28so128083wra
	for <grub-devel@gnu.org>; Wed, 02 Nov 2005 20:10:50 -0800 (PST)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:sender:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=KXOGSkw7HmQdEIGXe0exYWnmpCgNIZFoLjtLmvAEdAyRdYjhRpOgDnilBjDbtHg5o/vfsGcrvfvQ1JYzCFiDej0wBSEkpDqMtbsx0phBy2jv5245ummtpFXjfv9Eehp7hF6ymITOlMDUVXgpTC/X2i6fzQVQXP/jhozP6Fyakxg=
Received: by 10.65.193.17 with SMTP id v17mr292884qbp;
	Wed, 02 Nov 2005 20:10:50 -0800 (PST)
Received: by 10.65.38.11 with HTTP; Wed, 2 Nov 2005 20:10:50 -0800 (PST)
Message-ID: <815c8c330511022010w59a07f81j97eefa15fb3c820f@mail.gmail.com>
Date: Wed, 2 Nov 2005 20:10:50 -0800
From: Paul Tarjan <grub-devel@paulisageek.com>
Sender: ptarjan@gmail.com
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
Subject: singleboot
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
X-List-Received-Date: Thu, 03 Nov 2005 04:10:52 -0000

I've been wanting for quite some time a method to be in linux, and
reboot into windows for just this one time and keep linux as my
default boot. My only solution so far has been to have a boot disk
with one grub.conf with windows as the default and the other grub.conf
on the hard drive to have linux as the default. Then I push in the
disk to go to windows and pop it out to go to linux.

I have a two part questions. Is there something that I can write to
the grub.conf that will be acted upon once, and then removed? And if
not, is anyone opposed to me adding it? Something like a "singleboot =3D
#" directive that would override default and then be removed after
grub executes it?

Thanks

Paul Tarjan


