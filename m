Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KpI1E-0005CF-JN
	for mharc-grub-devel@gnu.org; Mon, 13 Oct 2008 03:39:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KpI1C-00059j-6E
	for grub-devel@gnu.org; Mon, 13 Oct 2008 03:39:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KpI19-00057U-KO
	for grub-devel@gnu.org; Mon, 13 Oct 2008 03:39:04 -0400
Received: from [199.232.76.173] (port=37142 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KpI19-00057I-Hu
	for grub-devel@gnu.org; Mon, 13 Oct 2008 03:39:03 -0400
Received: from mx20.gnu.org ([199.232.41.8]:46820)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <Christian.Franke@t-online.de>)
	id 1KpI19-0006th-2J
	for grub-devel@gnu.org; Mon, 13 Oct 2008 03:39:03 -0400
Received: from mailout08.t-online.de ([194.25.134.20])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <Christian.Franke@t-online.de>) id 1KpI17-0005nn-F3
	for grub-devel@gnu.org; Mon, 13 Oct 2008 03:39:01 -0400
Received: from fwd05.aul.t-online.de by mailout08.sul.t-online.de with smtp 
	id 1KpI15-0008TZ-03; Mon, 13 Oct 2008 09:38:59 +0200
Received: from localhost
	(JOt4u8ZYZhIqX49ebc9FSGOIS469Ge6LuI0SK6dzIj3OXPSjFy23KD5BtjQAku6ZaO@[172.20.101.250])
	by fwd05.aul.t-online.de
	with esmtp id 1KpI0t-0YWBe40; Mon, 13 Oct 2008 09:38:47 +0200
MIME-Version: 1.0
Received: from 194.45.13.131:35097 by cmpweb07.aul.t-online.de with HTTP/1.1
	(Kommunikationscenter V9-2-19 on API V3-3-11)
In-Reply-To: <20081013065639.GD2412@helfmeier.de>
References: <da3a2a260810121729w426ab386r1f6c4d1f320cee1f@mail.gmail.com>
	<da3a2a260810121808j3daf99c7mfdabb31f0d876c70@mail.gmail.com>
	<20081013065639.GD2412@helfmeier.de>
Date: Mon, 13 Oct 2008 09:38:47 +0200
To: "The development of GRUB 2" <grub-devel@gnu.org>
X-UMS: email
X-Mailer: TOI Kommunikationscenter V9-2-19
From: "Christian Franke" <Christian.Franke@t-online.de>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: 7bit
Message-ID: <1KpI0t-0YWBe40@fwd05.aul.t-online.de>
X-ID: JOt4u8ZYZhIqX49ebc9FSGOIS469Ge6LuI0SK6dzIj3OXPSjFy23KD5BtjQAku6ZaO@t-dialin.net
X-TOI-MSGID: e1bc13e1-f4d0-47b9-a9a1-8f2fd0fe780f
X-detected-kernel: by mx20.gnu.org: Linux 2.6 (newer, 3)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: Problem in configure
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
X-List-Received-Date: Mon, 13 Oct 2008 07:39:06 -0000

Clemens Helfmeier wrote:
> This is a shell thing. It just ensures that the evaluation does not
> result in if test = xno; then
> (in case the variable is empty) and thus throw an error. with "x" it
> its like this for an empty variable
> if test x = xno; then
> which would work fine for shells.
> 

BTW: This is not necessary if the expanded argument is quoted like in
the original example.

Instead of
  test "x$foo" = "xno"
it is OK to use:
  test "$foo" = "no"
or
  test "$foo" = no
which is IMO more easy to read. For an unset/empty variable, this
expands to
  test "" = no
which does not throw an error.

The leading 'x' was probably necessary for very ancient shells with
broken evaluation of quoted empty argument.

Even using the 'x' to avoid quoting is dangerous. It works for empty
variables, but throws an error if the variable contains spaces, e.g:
  foo="one two"
  test x$foo = xno
result:
  test xone two = xno
  bash: test: too many arguments

Regards,
Christian





