Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1F7KdG-0001YQ-Qw
	for mharc-grub-devel@gnu.org; Thu, 09 Feb 2006 17:51:23 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1F7KaM-0008Nr-MH
	for grub-devel@gnu.org; Thu, 09 Feb 2006 17:48:22 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1F7KaL-0008ND-0W
	for grub-devel@gnu.org; Thu, 09 Feb 2006 17:48:22 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1F7KaK-0008Mp-PX
	for grub-devel@gnu.org; Thu, 09 Feb 2006 17:48:20 -0500
Received: from [64.233.162.197] (helo=zproxy.gmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1F7Kdy-0007hb-AF
	for grub-devel@gnu.org; Thu, 09 Feb 2006 17:52:06 -0500
Received: by zproxy.gmail.com with SMTP id v1so336351nzb
	for <grub-devel@gnu.org>; Thu, 09 Feb 2006 14:48:19 -0800 (PST)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:reply-to:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=FEsKUGemgkBSU2ICOLS2ujS2y06xfr0N6lkzANLISMWuFHYLhlck6AMuiAH1e8x7VIt91PM63xxpe6dnRRWZ0SFQtrINwbijmE/aeGD2YyjnZfjv+IrQrvSUtA29GkJI3t8HCcPXk2oaQZrYJZ8nSegEGHQrvIlhaMiAWUzCf5A=
Received: by 10.64.209.15 with SMTP id h15mr2167486qbg;
	Thu, 09 Feb 2006 14:48:19 -0800 (PST)
Received: by 10.65.20.10 with HTTP; Thu, 9 Feb 2006 14:48:19 -0800 (PST)
Message-ID: <7f45d9390602091448m58887886s505584aa64e58d1d@mail.gmail.com>
Date: Thu, 9 Feb 2006 15:48:19 -0700
From: Shaun Jackman <sjackman@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
Subject: Using RPL to load grub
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
X-List-Received-Date: Thu, 09 Feb 2006 22:48:23 -0000

Hello,

I have a touchscreen computer that has a RPL (remote program load)
network boot ROM built into it. I was able to use the open source rpld
program to load grub/stage2 and reached a grub command prompt. I was
then able to use grub's DHCP and TFTP support to load an NFS root
Linux kernel and net booted my touch panel with the stock network boot
ROM. All is good.

Except, I'd rather like to eliminate the interactive step at grub's
command line, which is necessary because grub doesn't have a config
file. So, rpld let's one place an arbitrary file into an arbitrary
location in memory. If I were able to place the grub configuration
file somehwere in memory where grub new to look for it, life would be
happy indeed. Is there such a magical place?

For reference, the rpld configuration file looks as follows:

HOST {
=09ethernet =3D 00:d0:c9:99:05:9c;
=09FILE {
=09=09path =3D "/boot/grub/stage2";
=09=09load =3D 0x8000;
=09};
=09execute =3D 0x8000;
};

Many thanks!
Shaun


