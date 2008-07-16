Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KIunB-0007Qz-9f
	for mharc-grub-devel@gnu.org; Tue, 15 Jul 2008 20:22:49 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KIun9-0007Ql-91
	for grub-devel@gnu.org; Tue, 15 Jul 2008 20:22:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KIun7-0007QV-Ob
	for grub-devel@gnu.org; Tue, 15 Jul 2008 20:22:46 -0400
Received: from [199.232.76.173] (port=60198 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KIun7-0007QL-K6
	for grub-devel@gnu.org; Tue, 15 Jul 2008 20:22:45 -0400
Received: from gw01.mail.saunalahti.fi ([195.197.172.115]:60769)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <chaac@nic.fi>) id 1KIun7-0007C7-Ab
	for grub-devel@gnu.org; Tue, 15 Jul 2008 20:22:45 -0400
Received: from capuccino.webmail.saunalahti.fi
	(capuccino.webmail.saunalahti.fi [195.197.55.114])
	by gw01.mail.saunalahti.fi (Postfix) with ESMTP id 322C0151982
	for <grub-devel@gnu.org>; Wed, 16 Jul 2008 03:22:40 +0300 (EEST)
Date: Wed, 16 Jul 2008 03:22:39 +0300 (EEST)
From: chaac@nic.fi
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <17353361.3151621216167760037.JavaMail.chaac@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain; Charset=iso-8859-1; Format=Flowed
Content-Transfer-Encoding: quoted-printable
X-Mailer: Saunalahti webmail - http://saunalahti.fi
X-Originating-IP: 220.98.90.220
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: Next release?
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
X-List-Received-Date: Wed, 16 Jul 2008 00:22:47 -0000

"Yoshinori K. Okuji" [okuji@enbug.org] kirjoitti:=20
> I think we have seen tons of examples with GRUB Legacy which may not be s=
olved=20
> automatically in all cases. If one digs into the archive of bug-grub, I g=
uess=20
> several cases would be found easily. With GRUB 2, we can avoid embedding =
BIOS=20
> drive numbers in many cases, using UUIDs or labels or files. But this doe=
s=20
> not always work, so I am afraid that we need to support device.map, even =
if=20
> it is an evil necessity.

Hi All,

Why not put those use cases that we want to support (eg. we are prepared fo=
r or otherwise are aware of) to wiki so we all can see the cases, we do not=
 forget them, and it is easier to talk about them.

In those use cases there should be good details of hardware/bios/partition/=
os configuration.

Thanks,
Vesa J=E4=E4skel=E4inen



