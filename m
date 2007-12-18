Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J4hAa-0002PT-KI
	for mharc-grub-devel@gnu.org; Tue, 18 Dec 2007 13:27:56 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J4hAY-0002OR-Vo
	for grub-devel@gnu.org; Tue, 18 Dec 2007 13:27:55 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J4hAX-0002Mm-C1
	for grub-devel@gnu.org; Tue, 18 Dec 2007 13:27:54 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J4hAX-0002Mb-6S
	for grub-devel@gnu.org; Tue, 18 Dec 2007 13:27:53 -0500
Received: from pne-smtpout3-sn1.fre.skanova.net ([81.228.11.120])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <chaac@nic.fi>) id 1J4hAX-0004jR-1R
	for grub-devel@gnu.org; Tue, 18 Dec 2007 13:27:53 -0500
Received: from [127.0.0.1] (88.193.32.97) by pne-smtpout3-sn1.fre.skanova.net
	(7.3.129) id 474FCCB0000EFBA4 for grub-devel@gnu.org;
	Tue, 18 Dec 2007 19:27:06 +0100
Message-ID: <476811A8.4010007@nic.fi>
Date: Tue, 18 Dec 2007 20:30:00 +0200
From: =?UTF-8?B?VmVzYSBKw6TDpHNrZWzDpGluZW4=?= <chaac@nic.fi>
User-Agent: Thunderbird 2.0.0.9 (Windows/20071031)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1196963148.15804.44.camel@dv>
	<47670FF4.9070701@casema.nl>	<20071217202057.ygvk8pyyowsok04g@webmail.spamcop.net>	<200712180357.38552.okuji@enbug.org>
	<8763yww6mc.fsf@lab.ossystems.com.br>
In-Reply-To: <8763yww6mc.fsf@lab.ossystems.com.br>
X-Enigmail-Version: 0.95.5
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: Quoted-Printable
X-detected-kernel: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: Switching to git?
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
X-List-Received-Date: Tue, 18 Dec 2007 18:27:55 -0000

Otavio Salvador wrote:
> "Yoshinori K. Okuji" <okuji@enbug.org> writes:
>> Ok, now about the git. As Tom=C3=A1=C5=A1 pointed out, the lack of por=
tability is=20
>> regression from CVS. If you think, for example, grub4dos is important,=
 why=20
>> can you choose git?
>=20
> Agree on that too.
>=20
> It's not that bad[1] and users can use git with cygwin or via git-cvsps=
erver.
>=20
> 1. http://git.or.cz/gitwiki/WindowsInstall

Just leave cygwin out of the box... thank you!

cygwin is one of the worst pieces of software that just does not work
correctly. In my point-of-view portability means that you can use
software natively on some platform and it does not include installing
emulators or such to run software (like cygwin, wine).



