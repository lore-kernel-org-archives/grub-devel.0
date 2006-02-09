Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1F7D1K-0007GF-I9
	for mharc-grub-devel@gnu.org; Thu, 09 Feb 2006 09:43:45 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1F7CKk-00006u-EC
	for grub-devel@gnu.org; Thu, 09 Feb 2006 08:59:43 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1F7C5F-0006MR-UF
	for grub-devel@gnu.org; Thu, 09 Feb 2006 08:43:50 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1F7BF8-0006Ng-Ck
	for grub-devel@gnu.org; Thu, 09 Feb 2006 07:49:51 -0500
Received: from [81.161.240.12] (helo=ALPHA.tu-sofia.bg)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1F7BIf-0007AW-AB
	for grub-devel@gnu.org; Thu, 09 Feb 2006 07:53:29 -0500
Received: (from root@localhost)
	by ALPHA.tu-sofia.bg (8.13.1/8.13.1) id k19CniDH011347
	for grub-devel@gnu.org; Thu, 9 Feb 2006 14:49:44 +0200
Received: from localhost (localhost.localdomain [127.0.0.1])
	by ALPHA.tu-sofia.bg (8.13.1/8.13.1) with ESMTP id k19Cneqr011275
	for <grub-devel@gnu.org>; Thu, 9 Feb 2006 14:49:41 +0200
Message-Id: <200602091249.k19Cneqr011275@ALPHA.tu-sofia.bg>
Date: Thu,  9 Feb 2006 14:49:40 +0200
X-Mailer: JAW::Mail jawmail-2.0.1
X-Originating-IP: 81.161.251.159
From: Kiril Paunov <kiril_paunov@tu-sofia.bg>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <200602042226.17904.okuji@enbug.org>
References: <200602031210.k13CAlbN013146@ALPHA.tu-sofia.bg>
	<200602042226.17904.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: QUOTED-PRINTABLE
Content-Disposition: inline
X-scanner: scanned by Inflex 1.0.12.7
Subject: Re: serial line - file interface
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
X-List-Received-Date: Thu, 09 Feb 2006 14:43:35 -0000


On Sun, 5 Feb 2006 at 04:52:40, Yoshinori K. Okuji wrote:

> I'd like to ask why you invented your own protocol. Why don't you use an=
=20
> existing protocol, for example, Kermit?

Invention saves a lot of time :-). I had to hurry!
But you are right the protocol shoud be standart and supported by the softu=
are
of many peopel. I tryed to do this by implementing the interfce to the devi=
ce
level and the file system abstraction but it got hard (on the file open
method... the net devices abstraction have seen a bit not finished). So... =
the
'invention' ;-).

> This should be handled by the network device layer. Actually, the purpose=
 of
> "net" devices in GRUB 2 is to support all non-disk devices.

I don't have very much free time but i'm interested on this and try to keep=
 in
tack with the development. I think the net interface may have not to be the=
 same
for all net devices. But i don't have a solution for this.
It may be that i'm seeing old source so if this is not on place - sorry.

Thanks again for the RE

Kiril Paunov
=0A=0A________________________=0Ahttp://mail.tu-sofia.bg/=0A


