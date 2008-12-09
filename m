Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1L9sTw-0006XX-Kd
	for mharc-grub-devel@gnu.org; Mon, 08 Dec 2008 21:37:52 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1L9sTu-0006XJ-FC
	for grub-devel@gnu.org; Mon, 08 Dec 2008 21:37:50 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1L9sTs-0006X1-2t
	for grub-devel@gnu.org; Mon, 08 Dec 2008 21:37:49 -0500
Received: from [199.232.76.173] (port=36989 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1L9sTr-0006Wy-Sw
	for grub-devel@gnu.org; Mon, 08 Dec 2008 21:37:47 -0500
Received: from web31605.mail.mud.yahoo.com ([68.142.198.151]:22504)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <viswesh_vichu@yahoo.com>) id 1L9sTr-0001bu-Kh
	for grub-devel@gnu.org; Mon, 08 Dec 2008 21:37:47 -0500
Received: (qmail 25097 invoked by uid 60001); 9 Dec 2008 02:37:46 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=X-YMail-OSG:Received:X-Mailer:References:Date:From:Subject:To:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID;
	b=d+91cu6zqVf71EaXf4NdaNa/BCgl1wukZEFSi8JMQInXi7+gPmOo/jV94A9BpqhszadlxnfU5DEmI5tWZI4l1Cj2/uhLVAhp3KQToU05xSVAIsHHMW6k4lCUJ83ndyCOwvRuHrf6O/SyWp1/JWIbwB2E7EXBOBl7p2JgBFfhuz4=;
X-YMail-OSG: HEK7I74VM1kb3u_TOkD8gdkJk6rwoCnMpgCHi70VvQ7c.1gnfsuD6E3Ix_mSCeywCIpwzt4V7BUgsRVH9aSS9Hk7jM54nQnzFvOS2peie_JvD1Ot.la1NcY17WUPoOdQQGsUy_j__QYxO9Cdbi8xgXRMHmyB1N6.6J8axPD_9oijq.ggPK5fCxx5.xY-
Received: from [122.167.223.172] by web31605.mail.mud.yahoo.com via HTTP;
	Mon, 08 Dec 2008 18:37:46 PST
X-Mailer: YahooMailRC/1155.32 YahooMailWebService/0.7.260.1
References: <493d1565.4403be0a.0a23.ffffefb8@mx.google.com>
	<1228783956.18346.5.camel@dv>
Date: Mon, 8 Dec 2008 18:37:46 -0800 (PST)
From: Viswesh S <viswesh_vichu@yahoo.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: quoted-printable
Message-ID: <454781.23896.qm@web31605.mail.mud.yahoo.com>
X-detected-operating-system: by monty-python.gnu.org: FreeBSD 6.x (1)
Subject: Re: configure fail for grub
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
X-List-Received-Date: Tue, 09 Dec 2008 02:37:51 -0000

=0A=0A=0A=0A----- Original Message ----=0A> From: Pavel Roskin <proski@gnu.=
org>=0A> To: The development of GRUB 2 <grub-devel@gnu.org>=0A> Sent: Tuesd=
ay, 9 December, 2008 6:22:36 AM=0A> Subject: RE: configure fail for grub=0A=
> =0A> On Mon, 2008-12-08 at 07:39 -0500, James Shewey wrote:=0A> =0A> > Wh=
en I configure grub-1.96, I got following error message:=0A> > =0A> > confi=
gure: error: neither start nor _start is defined=0A> > =0A> > Could anybody=
 give me some ideas for it?=0A> =0A> This happens if tools for 32-bit compi=
lation are not available.=0A> Compiling on x86_64 defaults to 32-bit PC pla=
tform.=A0 It's possible to=0A> compile for 64-bit EFI platform by specifyin=
g:=0A> =0A> ./configure --with-platform=3Defi=0A> =0A> -- =0A> Regards,=0A>=
 Pavel Roskin=0A> =0A> =0A=0AHi,=0A=0AAs mentioned above, it is because of =
the 32 bit compilation tools not available.I have faced the same problem in=
 which my compiler was gcc-4.2.1 and to compile this I installed gcc-3.4.3 =
and made the CC point to the proper compiler and it worked.=0A=0AViswesh=0A=
=0A=0A      Connect with friends all over the world. Get Yahoo! India Messe=
nger at http://in.messenger.yahoo.com/?wm=3Dn/


